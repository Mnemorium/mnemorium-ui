#!/usr/bin/env bash
# Build the RPM package for the host architecture.
#
# Usage:
#   script/build_rpm.sh [--version VERSION] [--build-number N]
#                       [--output DIR] [--arch x86_64|aarch64]
#
# VERSION defaults to the pubspec version; the build number defaults to the
# pubspec build number (1 when absent). fastforge, Flutter, rpmbuild and
# patchelf must be on PATH: devenv.nix provides them locally and the linux
# workflow installs rpm and patchelf on the runners.
#
# The artifact is flattened to
# DIR/mnemorium-ui-VERSION-RELEASE.RPMARCH.rpm, verified with rpm, and written
# next to a sha256sum file.
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
readonly SCRIPT_DIR
REPO_ROOT="$(cd -- "${SCRIPT_DIR}/.." && pwd)"
readonly REPO_ROOT
readonly APP_NAME="mnemorium-ui"
readonly APP_ID="io.github.mnemorium.ui"
readonly BINARY_NAME="mnemorium-ui"

usage() {
	cat <<'EOF'
Usage:
  script/build_rpm.sh [--version VERSION] [--build-number N]
                      [--output DIR] [--arch x86_64|aarch64]
EOF
}

die() {
	printf 'error: %s\n' "$*" >&2
	exit 1
}

version=""
build_number=""
output="dist"
arch=""

while [[ $# -gt 0 ]]; do
	case "$1" in
	--version)
		[[ $# -ge 2 ]] || die "--version needs a value"
		version="$2"
		shift 2
		;;
	--build-number)
		[[ $# -ge 2 ]] || die "--build-number needs a value"
		build_number="$2"
		shift 2
		;;
	--output)
		[[ $# -ge 2 ]] || die "--output needs a value"
		output="$2"
		shift 2
		;;
	--arch)
		[[ $# -ge 2 ]] || die "--arch needs a value"
		arch="$2"
		shift 2
		;;
	-h | --help)
		usage
		exit 0
		;;
	*)
		die "unknown argument: $1"
		;;
	esac
done

cd "${REPO_ROOT}"

if [[ -z ${version} ]]; then
	version="$(script/version.sh get)"
fi
if [[ -z ${build_number} ]]; then
	build_number="${version#*+}"
	if [[ ${build_number} == "${version}" ]]; then
		pubspec_version="$(script/version.sh get)"
		build_number="${pubspec_version#*+}"
		[[ ${build_number} == "${pubspec_version}" ]] && build_number=1
	fi
fi
version="${version#v}"
version="${version%%+*}"
[[ -n ${version} ]] || die "the version is empty"
[[ ${build_number} =~ ^[0-9]+$ ]] || die "the build number must be numeric, got ${build_number}"

if [[ -z ${arch} ]]; then
	case "$(uname -m)" in
	x86_64 | amd64) arch="x86_64" ;;
	aarch64 | arm64) arch="aarch64" ;;
	*) die "unsupported host architecture: $(uname -m)" ;;
	esac
fi
case "${arch}" in
x86_64 | amd64) arch="x86_64" ;;
aarch64 | arm64) arch="aarch64" ;;
*) die "unsupported architecture: ${arch}" ;;
esac

# The package metadata comes from the host architecture, so refuse to put a
# name on it that does not match what fastforge will build.
case "$(uname -m)" in
x86_64 | amd64) host_arch="x86_64" ;;
aarch64 | arm64) host_arch="aarch64" ;;
*) die "unsupported host architecture: $(uname -m)" ;;
esac
[[ ${arch} == "${host_arch}" ]] || die "--arch ${arch} does not match the host (${host_arch})"

for tool in fastforge flutter patchelf rpm rpmbuild; do
	command -v "${tool}" >/dev/null 2>&1 || die "${tool} is not on PATH"
done

mkdir -p "${output}"
find "${output}" -type f \( -iname '*.rpm' -o -iname '*.rpm.sha256' \) -delete

flutter pub get

artifact="${output}/${APP_NAME}-${version}-${build_number}.${arch}.rpm"
fastforge package \
	--platform linux \
	--targets rpm \
	--flutter-build-args "build-name=${version},build-number=${build_number}" \
	--artifact-name "$(basename "${artifact}")" \
	--output "${output}"

mapfile -t built < <(find "${output}" -type f -iname '*.rpm' -print)
if [[ ${#built[@]} -ne 1 ]]; then
	die "expected exactly one rpm under ${output}, found ${#built[@]}"
fi
mv "${built[0]}" "${artifact}"
find "${output}" -mindepth 1 -type d -empty -delete

# rpm opens its database even for a file query; point it at an empty one so the
# check does not warn on systems without /var/lib/rpm.
rpm_db="$(mktemp -d)"
trap 'rm -rf "${rpm_db}"' EXIT
name_field="$(rpm --dbpath "${rpm_db}" -qp --qf '%{NAME}' "${artifact}")"
version_field="$(rpm --dbpath "${rpm_db}" -qp --qf '%{VERSION}' "${artifact}")"
release_field="$(rpm --dbpath "${rpm_db}" -qp --qf '%{RELEASE}' "${artifact}")"
arch_field="$(rpm --dbpath "${rpm_db}" -qp --qf '%{ARCH}' "${artifact}")"
[[ ${name_field} == "${APP_NAME}" ]] || die "unexpected package name: ${name_field}"
[[ ${version_field} == "${version//-/\~}" ]] || die "unexpected package version: ${version_field}"
[[ ${release_field} == "${build_number}" ]] || die "unexpected package release: ${release_field}"
[[ ${arch_field} == "${arch}" ]] || die "unexpected package architecture: ${arch_field}"

files="$(rpm --dbpath "${rpm_db}" -qlp "${artifact}")"
grep -qx "/opt/${BINARY_NAME}/${BINARY_NAME}" <<<"${files}" ||
	die "the package has no /opt/${BINARY_NAME}/${BINARY_NAME}"
grep -qx "/usr/bin/${BINARY_NAME}" <<<"${files}" ||
	die "the package has no /usr/bin/${BINARY_NAME}"
grep -qx "/usr/share/applications/${APP_ID}.desktop" <<<"${files}" ||
	die "the package has no ${APP_ID}.desktop"

(
	cd "${output}"
	sha256sum "$(basename "${artifact}")" >"$(basename "${artifact}").sha256"
)

printf 'artifact=%s\n' "${artifact}"
printf 'checksum=%s\n' "${artifact}.sha256"
if [[ -n ${GITHUB_OUTPUT:-} ]]; then
	{
		printf 'artifact=%s\n' "${artifact}"
		printf 'checksum=%s\n' "${artifact}.sha256"
	} >>"${GITHUB_OUTPUT}"
fi
