#!/usr/bin/env bash
# Pin the backend OpenAPI contract and regenerate the Dart models from it.
#
# Modes:
#   sync   fetch (or read) one document, verify it, pin it under backend/, then
#          regenerate lib/data/generated_api from it (default)
#   check  regenerate from the pinned document and fail on any drift, and verify
#          that the manifest still describes the committed document
#
# sync inputs:
#   --tag TAG            release tag, for example v0.40.8
#   --version VERSION    document version; defaults to info.version
#   --url URL            document URL; defaults to the release asset of TAG
#   --file PATH          local document instead of a download
#   --sha256 HEX         expected SHA-256 of the document bytes
#   --backend-sha SHA    backend commit; fetched from the tag when omitted
#   --repo OWNER/NAME    backend repository (default: Mnemorium/mnemorium)
#   --force              pin even when the version is not newer than the pin
#   --summary PATH       write a Markdown change summary
#
# check inputs:
#   --summary is ignored; any sync input is rejected.
#
# Env:
#   BACKEND_REPOSITORY   backend repository when --repo is omitted
#   GITHUB_SERVER_URL    server used to derive the release asset URL
#
# The document is the contract of a released backend version. The script never
# edits the document: it verifies the download, pretty-prints it, records both
# digests in backend/contract.json, and generates the Dart models only.
#
# The generator is pinned twice: the wrapper by WRAPPER_VERSION and the jar by
# openapitools.json. A warning means the generated models may not express the
# document; the version that introduced it must be reviewed before the pin moves.

set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
readonly SCRIPT_DIR
REPO_ROOT="$(cd -- "${SCRIPT_DIR}/.." && pwd)"
readonly REPO_ROOT

readonly WRAPPER_VERSION="2.44.0"
readonly GENERATOR_TARGET="dart-dio"
readonly GENERATOR_PACKAGE="@openapitools/openapi-generator-cli"
readonly SPEC_PATH="backend/openapi.json"
readonly MANIFEST_PATH="backend/contract.json"
readonly GENERATED_DIR="lib/data/generated_api"
readonly GENERATOR_PROPERTIES="pubName=ui,sourceFolder=data/generated_api,serializationLibrary=json_serializable,enumUnknownDefaultCase=true,dateLibrary=core"
readonly GENERATOR_SELECTORS="models,modelDocs=false,modelTests=false"

MODE="sync"
TAG=""
VERSION=""
URL=""
FILE=""
EXPECTED_SHA=""
BACKEND_SHA=""
BACKEND_REPOSITORY="${BACKEND_REPOSITORY:-Mnemorium/mnemorium}"
FORCE=0
SUMMARY=""
TMP=""
RAW_DOC=""
SOURCE_URL=""

log() {
	printf '==> %s\n' "$*" >&2
}

die() {
	printf 'error: %s\n' "$*" >&2
	exit 1
}

usage() {
	cat <<'EOF'
Usage:
  script/sync_api_contract.sh sync --tag TAG [options]
  script/sync_api_contract.sh sync --file PATH [options]
  script/sync_api_contract.sh check

  sync pins a released contract and regenerates lib/data/generated_api.
  check regenerates from the pinned contract and fails on any drift.

Options for sync:
  --tag TAG            release tag, for example v0.40.8
  --version VERSION    document version; defaults to info.version
  --url URL            document URL; defaults to the release asset of TAG
  --file PATH          local document instead of a download
  --sha256 HEX         expected SHA-256 of the document bytes
  --backend-sha SHA    backend commit; fetched from the tag when omitted
  --repo OWNER/NAME    backend repository (default: Mnemorium/mnemorium)
  --force              pin even when the version is not newer than the pin
  --summary PATH       write a Markdown change summary

Environment:
  BACKEND_REPOSITORY   backend repository when --repo is omitted
  GITHUB_SERVER_URL    server used to derive the release asset URL
EOF
}

cleanup() {
	if [[ -n ${TMP} ]]; then
		rm -rf -- "${TMP}"
	fi
}
trap cleanup EXIT

require_tool() {
	command -v "$1" >/dev/null 2>&1 || die "required tool not found: $1"
}

# value_of <flag> <argc> <value> — read a flag's value or fail instead of shifting past it.
value_of() {
	local flag="$1" argc="$2" value="$3"
	[[ ${argc} -ge 2 ]] || die "${flag} needs a value"
	printf '%s' "${value}"
}

parse_args() {
	if [[ $# -gt 0 && $1 != --* ]]; then
		MODE="$1"
		shift
	fi

	case "${MODE}" in
	sync | check) ;;
	help | --help | -h)
		usage
		exit 0
		;;
	*) die "unknown mode '${MODE}'; use sync or check" ;;
	esac

	while [[ $# -gt 0 ]]; do
		case "$1" in
		--tag)
			TAG="$(value_of "$1" "$#" "${2:-}")"
			shift 2
			;;
		--version)
			VERSION="$(value_of "$1" "$#" "${2:-}")"
			shift 2
			;;
		--url)
			URL="$(value_of "$1" "$#" "${2:-}")"
			shift 2
			;;
		--file)
			FILE="$(value_of "$1" "$#" "${2:-}")"
			shift 2
			;;
		--sha256)
			EXPECTED_SHA="$(value_of "$1" "$#" "${2:-}")"
			shift 2
			;;
		--backend-sha)
			BACKEND_SHA="$(value_of "$1" "$#" "${2:-}")"
			shift 2
			;;
		--repo)
			BACKEND_REPOSITORY="$(value_of "$1" "$#" "${2:-}")"
			shift 2
			;;
		--summary)
			SUMMARY="$(value_of "$1" "$#" "${2:-}")"
			shift 2
			;;
		--force)
			FORCE=1
			shift
			;;
		--help | -h)
			usage
			exit 0
			;;
		*) die "unknown option '${1}'" ;;
		esac
	done
}

validate_common() {
	require_tool jq
	require_tool sha256sum
	[[ ${BACKEND_REPOSITORY} =~ ^[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+$ ]] ||
		die "the backend repository must hold owner/name, got '${BACKEND_REPOSITORY}'"

	if [[ -n ${TAG} && ! ${TAG} =~ ^v[0-9]+\.[0-9]+\.[0-9]+(-[0-9A-Za-z.]+)?$ ]]; then
		die "'${TAG}' is not a release tag of the form v<major>.<minor>.<patch>"
	fi
	if [[ -n ${EXPECTED_SHA} && ! ${EXPECTED_SHA} =~ ^[0-9a-f]{64}$ ]]; then
		die "the expected SHA-256 must be 64 lowercase hexadecimal characters"
	fi
	if [[ -n ${VERSION} && ! ${VERSION} =~ ^[0-9]+\.[0-9]+\.[0-9]+(-[0-9A-Za-z.]+)?$ ]]; then
		die "'${VERSION}' is not a version of the form <major>.<minor>.<patch>"
	fi

	if [[ ${MODE} == sync ]]; then
		[[ -n ${FILE} || -n ${URL} || -n ${TAG} ]] ||
			die "sync needs --file, --url or --tag"
		[[ -z ${FILE} || -z ${URL} ]] || die "--file and --url are mutually exclusive"
		if [[ -n ${FILE} ]]; then
			[[ -f ${FILE} && -r ${FILE} ]] || die "cannot read '${FILE}'"
		fi
	else
		[[ -z ${TAG} && -z ${VERSION} && -z ${URL} && -z ${FILE} && -z ${EXPECTED_SHA} && -z ${BACKEND_SHA} && ${FORCE} -eq 0 ]] ||
			die "check accepts no sync inputs"
	fi
}

# version_gt <a> <b> — true when a is strictly newer than b in version order.
version_gt() {
	local a="$1" b="$2"
	[[ ${a} != "${b}" ]] || return 1
	[[ "$(printf '%s\n%s\n' "${a}" "${b}" | sort -V | tail -n 1)" == "${a}" ]]
}

# resolve_source — download or copy the document and record RAW_DOC and SOURCE_URL.
resolve_source() {
	if [[ -n ${FILE} ]]; then
		cp -- "${FILE}" "${RAW_DOC}"
		return 0
	fi

	if [[ -n ${URL} ]]; then
		SOURCE_URL="${URL}"
	else
		local server="${GITHUB_SERVER_URL:-https://github.com}"
		SOURCE_URL="${server%/}/${BACKEND_REPOSITORY}/releases/download/${TAG}/openapi.json"
	fi
	log "downloading ${SOURCE_URL}"
	if ! curl -fsSL --retry 3 --retry-delay 2 -o "${RAW_DOC}" "${SOURCE_URL}"; then
		die "cannot download the document at ${SOURCE_URL}; run the backend contract workflow for ${TAG} first"
	fi
}

# require_document <file> <label> — fail unless the file is the OpenAPI 3.1 document.
require_document() {
	local raw="$1" label="$2" openapi
	jq -e 'type == "object" and (.openapi | type) == "string" and (.info.version | type) == "string" and (.paths | type) == "object"' \
		"${raw}" >/dev/null || die "${label} carries no OpenAPI document"
	openapi="$(jq -r '.openapi' "${raw}")"
	[[ ${openapi} == 3.1.* ]] ||
		die "the document declares OpenAPI ${openapi}; the pinned generator supports 3.1.x"
}

# write_manifest <version> <tag> <backend-sha> <openapi-url> <release-sha> <spec-sha>
write_manifest() {
	local version="$1" tag="$2" backend_sha="$3" openapi_url="$4"
	local release_sha="$5" spec_sha="$6" openapi_version jar_version
	openapi_version="$(jq -r '.openapi' "${SPEC_PATH}")"
	jar_version="$(jq -r '."generator-cli".version' "${REPO_ROOT}/openapitools.json")"

	jq -n \
		--arg version "${version}" \
		--arg tag "${tag}" \
		--arg backend_sha "${backend_sha}" \
		--arg openapi_url "${openapi_url}" \
		--arg release_sha256 "${release_sha}" \
		--arg spec_sha256 "${spec_sha}" \
		--arg openapi_version "${openapi_version}" \
		--arg generator_version "${jar_version}" \
		--arg generator_target "${GENERATOR_TARGET}" \
		'{
			openapi_version: $openapi_version,
			version: $version,
			tag: (if $tag == "" then null else $tag end),
			backend_sha: (if $backend_sha == "" then null else $backend_sha end),
			openapi_url: (if $openapi_url == "" then null else $openapi_url end),
			release_sha256: $release_sha256,
			spec_sha256: $spec_sha256,
			generator: {
				name: "openapi-generator-cli",
				version: $generator_version,
				target: $generator_target
			}
		}' >"${MANIFEST_PATH}"
}

# generate_models — regenerate the Dart models from the pinned document.
generate_models() {
	require_tool npx
	require_tool flutter
	require_tool dart
	[[ -f ${REPO_ROOT}/openapitools.json ]] ||
		die "missing openapitools.json; it pins the generator the models are built with"

	local out="${TMP}/generator"
	log "generating the ${GENERATOR_TARGET} models"
	if ! npx --yes "${GENERATOR_PACKAGE}@${WRAPPER_VERSION}" generate \
		-i "${SPEC_PATH}" \
		-g "${GENERATOR_TARGET}" \
		-o "${out}" \
		-p "${GENERATOR_PROPERTIES}" \
		--global-property "${GENERATOR_SELECTORS}" \
		>"${TMP}/generator.log" 2>&1; then
		cat "${TMP}/generator.log" >&2
		die "the generator failed; its log is above"
	fi
	if [[ ! -d ${out}/${GENERATED_DIR}/model ]]; then
		cat "${TMP}/generator.log" >&2
		die "the generator wrote no ${GENERATED_DIR}/model"
	fi
	if grep -qi 'warn' "${TMP}/generator.log"; then
		grep -i 'warn' "${TMP}/generator.log" >&2 || true
	fi

	rm -rf -- "${GENERATED_DIR}"
	mkdir -p -- "${GENERATED_DIR}"
	cp -R -- "${out}/${GENERATED_DIR}/." "${GENERATED_DIR}/"

	log "resolving dependencies"
	flutter pub get >&2
	log "running build_runner"
	dart run build_runner build --delete-conflicting-outputs >&2
	log "formatting the generated models"
	dart format "${GENERATED_DIR}" >&2
}

# list_delta <old-spec> <new-spec> <jq filter> — added and removed keys, prefixed + or -.
list_delta() {
	local old="$1" new="$2" filter="$3" added removed
	added="$(comm -13 \
		<(jq -r "${filter} | keys[]" "${old}" 2>/dev/null | sort || true) \
		<(jq -r "${filter} | keys[]" "${new}" 2>/dev/null | sort || true) || true)"
	removed="$(comm -23 \
		<(jq -r "${filter} | keys[]" "${old}" 2>/dev/null | sort || true) \
		<(jq -r "${filter} | keys[]" "${new}" 2>/dev/null | sort || true) || true)"
	[[ -z ${added} ]] || printf '%s\n' "${added}" | sed 's/^/+ /'
	[[ -z ${removed} ]] || printf '%s\n' "${removed}" | sed 's/^/- /'
}

# write_summary <path> <previous-version> <previous-spec> <new-spec> <version> <tag>
#   <backend-sha> <release-sha>
write_summary() {
	local path="$1" previous_version="$2" previous_spec="$3" new_spec="$4"
	local version="$5" tag="$6" backend_sha="$7" release_sha="$8"
	local paths="" schemas="" models

	if [[ -n ${previous_version} && -s ${previous_spec} ]]; then
		paths="$(list_delta "${previous_spec}" "${new_spec}" '.paths // {}')"
		schemas="$(list_delta "${previous_spec}" "${new_spec}" '.components.schemas // {}')"
	fi
	models="$(find "${GENERATED_DIR}/model" -type f -name '*.dart' ! -name '*.g.dart' | wc -l | tr -d ' ')"

	{
		printf '### Contract\n\n'
		printf '| Field | Value |\n| --- | --- |\n'
		if [[ -n ${previous_version} ]]; then
			printf '| Version | %s → %s |\n' "${previous_version}" "${version}"
		else
			printf '| Version | %s (initial pin) |\n' "${version}"
		fi
		printf '| Tag | %s |\n' "${tag:--}"
		printf '| Backend commit | %s |\n' "${backend_sha:--}"
		printf '| Release digest | %s |\n' "${release_sha}"
		printf '| Generated models | %s |\n' "${models}"

		printf '\n### API surface\n\n'
		if [[ -z ${previous_version} ]]; then
			printf 'Initial pin: the whole document is new.\n\n'
		elif [[ -z ${paths} && -z ${schemas} ]]; then
			printf 'No path or schema set changed.\n\n'
		else
			if [[ -n ${paths} ]]; then
				printf 'Paths:\n\n~~~\n%s\n~~~\n\n' "${paths}"
			fi
			if [[ -n ${schemas} ]]; then
				printf 'Schemas:\n\n~~~\n%s\n~~~\n\n' "${schemas}"
			fi
			if grep -q '^- ' <<<"${paths}${schemas}"; then
				printf '> [!WARNING]\n> A removed path or schema can break a client; review those before merging.\n\n'
			fi
		fi
	} >"${path}"
}

sync() {
	local release_sha spec_sha previous_version="" previous_spec="${TMP}/previous.json"
	local tag="${TAG}" backend_sha="${BACKEND_SHA}" version="${VERSION}"

	: >"${previous_spec}"
	resolve_source
	require_document "${RAW_DOC}" "the downloaded document"

	release_sha="$(sha256sum "${RAW_DOC}" | cut -d' ' -f1)"
	if [[ -n ${EXPECTED_SHA} && ${release_sha} != "${EXPECTED_SHA}" ]]; then
		die "the document SHA-256 is ${release_sha}, expected ${EXPECTED_SHA}"
	fi

	local document_version
	document_version="$(jq -r '.info.version' "${RAW_DOC}")"
	if [[ -n ${version} && ${version} != "${document_version}" ]]; then
		die "the document reports ${document_version}, but the requested version is ${version}"
	fi
	version="${version:-${document_version}}"
	if [[ -n ${tag} && ${version} != "${tag#v}" ]]; then
		die "the document reports ${version}, but the tag is ${tag}"
	fi

	if [[ -z ${backend_sha} && -n ${tag} ]]; then
		if command -v gh >/dev/null 2>&1; then
			backend_sha="$(gh api "repos/${BACKEND_REPOSITORY}/commits/${tag}" --jq '.sha' 2>/dev/null || true)"
		fi
	fi

	if [[ -f ${MANIFEST_PATH} ]]; then
		[[ -f ${SPEC_PATH} ]] ||
			die "${MANIFEST_PATH} exists without ${SPEC_PATH}; restore the spec or remove the manifest"
		previous_version="$(jq -r '.version // empty' "${MANIFEST_PATH}")"
		if [[ ${FORCE} -eq 0 && -n ${previous_version} ]]; then
			if ! version_gt "${version}" "${previous_version}"; then
				[[ ${version} == "${previous_version}" ]] ||
					die "the document is ${version}, older than the pinned ${previous_version}; use --force to move backwards"
				local pinned_sha
				pinned_sha="$(jq -r '.release_sha256 // empty' "${MANIFEST_PATH}")"
				if [[ ${release_sha} == "${pinned_sha}" ]]; then
					log "the contract is already pinned to ${version} (${release_sha:0:12})"
					return 0
				fi
				log "the release re-published ${version}; updating the pin"
			fi
		fi
	fi

	if git -C "${REPO_ROOT}" cat-file -e "HEAD:${SPEC_PATH}" 2>/dev/null; then
		git -C "${REPO_ROOT}" show "HEAD:${SPEC_PATH}" >"${previous_spec}"
	fi

	log "pinning ${version} into ${SPEC_PATH}"
	jq . "${RAW_DOC}" >"${SPEC_PATH}.tmp"
	mv -- "${SPEC_PATH}.tmp" "${SPEC_PATH}"
	spec_sha="$(sha256sum "${SPEC_PATH}" | cut -d' ' -f1)"
	write_manifest "${version}" "${tag}" "${backend_sha}" "${SOURCE_URL}" "${release_sha}" "${spec_sha}"

	generate_models

	if [[ -n ${SUMMARY} ]]; then
		write_summary "${SUMMARY}" "${previous_version}" "${previous_spec}" "${SPEC_PATH}" \
			"${version}" "${tag}" "${backend_sha}" "${release_sha}"
	fi

	log "pinned ${version} (release ${release_sha:0:12}, spec ${spec_sha:0:12})"
}

check() {
	[[ -f ${SPEC_PATH} ]] || die "missing ${SPEC_PATH}; run sync first"
	[[ -f ${MANIFEST_PATH} ]] || die "missing ${MANIFEST_PATH}; run sync first"
	require_document "${SPEC_PATH}" "the pinned document"

	local spec_sha manifest_sha version openapi_version manifest_version manifest_openapi
	spec_sha="$(sha256sum "${SPEC_PATH}" | cut -d' ' -f1)"
	manifest_sha="$(jq -r '.spec_sha256 // empty' "${MANIFEST_PATH}")"
	[[ -n ${manifest_sha} ]] || die "${MANIFEST_PATH} carries no spec_sha256"
	[[ ${spec_sha} == "${manifest_sha}" ]] ||
		die "the pinned document is not the one the manifest describes; regenerate it with sync"

	version="$(jq -r '.info.version' "${SPEC_PATH}")"
	openapi_version="$(jq -r '.openapi' "${SPEC_PATH}")"
	manifest_version="$(jq -r '.version // empty' "${MANIFEST_PATH}")"
	manifest_openapi="$(jq -r '.openapi_version // empty' "${MANIFEST_PATH}")"
	[[ ${version} == "${manifest_version}" ]] ||
		die "the manifest version ${manifest_version} does not match the document's ${version}"
	[[ ${openapi_version} == "${manifest_openapi}" ]] ||
		die "the manifest OpenAPI version ${manifest_openapi} does not match the document's ${openapi_version}"

	generate_models

	if [[ -n "$(git -C "${REPO_ROOT}" status --porcelain -- "${GENERATED_DIR}")" ]]; then
		git -C "${REPO_ROOT}" --no-pager diff --stat -- "${GENERATED_DIR}" >&2 || true
		die "the committed models are stale; run script/sync_api_contract.sh and commit the result"
	fi

	log "the models match ${SPEC_PATH} (${version})"
}

parse_args "$@"
cd -- "${REPO_ROOT}"
TMP="$(mktemp -d "${TMPDIR:-/tmp}/mnemorium-contract.XXXXXX")"
RAW_DOC="${TMP}/openapi.release.json"
mkdir -p -- "$(dirname -- "${SPEC_PATH}")"
mkdir -p -- "$(dirname -- "${MANIFEST_PATH}")"

validate_common
case "${MODE}" in
sync) sync ;;
check) check ;;
esac
