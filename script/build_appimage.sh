#!/usr/bin/env bash
# Build the Linux AppImage for the host architecture.
#
# Usage:
#   script/build_appimage.sh [--version VERSION] [--build-number N]
#                            [--output DIR] [--arch x86_64|aarch64]
#
# VERSION defaults to the pubspec version; the build number defaults to the
# pubspec build number (1 when absent). fastforge, appimagetool and Flutter must
# be on PATH: devenv.nix provides all three locally and the linux workflow
# installs the pinned releases on the runners.
#
# The artifact is flattened to DIR/mnemorium-ui-VERSION-ARCH.AppImage, verified
# by extracting it, and written next to a sha256sum file.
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
  script/build_appimage.sh [--version VERSION] [--build-number N]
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

if [[ -z ${arch} ]]; then
	case "$(uname -m)" in
	x86_64 | amd64) arch="x86_64" ;;
	aarch64 | arm64) arch="aarch64" ;;
	*) die "unsupported host architecture: $(uname -m)" ;;
	esac
fi
case "${arch}" in
x86_64 | aarch64) ;;
*) die "unsupported architecture: ${arch}" ;;
esac

[[ ${build_number} =~ ^[0-9]+$ ]] || die "the build number must be numeric, got ${build_number}"

for tool in appimagetool fastforge flutter file ldd; do
	command -v "${tool}" >/dev/null 2>&1 || die "${tool} is not on PATH"
done

# appimagetool is itself an AppImage, and the runner images ship no FUSE.
export APPIMAGE_EXTRACT_AND_RUN=1

mkdir -p "${output}"
find "${output}" -type f \( -iname '*.appimage' -o -iname '*.appimage.sha256' \) -delete
find "${output}" -type d -name '*.AppImage' -prune -exec rm -rf {} +

flutter pub get

# The artifact name must stay lowercase here: fastforge derives the staging
# directory from it by replacing ".appimage" with "_appimage". A capital
# ".AppImage" leaves the staging directory equal to the output file, and
# appimagetool then refuses to write over a directory.
fastforge package \
	--platform linux \
	--targets appimage \
	--flutter-build-args "build-name=${version},build-number=${build_number}" \
	--artifact-name "${APP_NAME}-${version}-${arch}.appimage" \
	--output "${output}"

mapfile -t built < <(find "${output}" -type f -iname '*.appimage' -print)
if [[ ${#built[@]} -ne 1 ]]; then
	die "expected exactly one AppImage under ${output}, found ${#built[@]}"
fi

artifact="${output}/${APP_NAME}-${version}-${arch}.AppImage"
mv "${built[0]}" "${artifact}"
chmod 0755 "${artifact}"
find "${output}" -mindepth 1 -type d -empty -delete

verify_dir="$(mktemp -d)"
cleanup() {
	rm -rf "${verify_dir}"
}
trap cleanup EXIT

(
	cd "${verify_dir}"
	"${REPO_ROOT}/${artifact}" --appimage-extract >/dev/null
)
root="${verify_dir}/squashfs-root"
[[ -f "${root}/AppRun" ]] || die "the AppImage has no AppRun"
[[ -x "${root}/${BINARY_NAME}" ]] || die "the AppImage has no ${BINARY_NAME} executable"
[[ -f "${root}/${APP_ID}.desktop" ]] || die "the AppImage has no ${APP_ID}.desktop"
grep -q "^Exec=${BINARY_NAME} " "${root}/${APP_ID}.desktop" ||
	die "the desktop entry does not exec ${BINARY_NAME}"
grep -q "^Icon=${APP_ID}$" "${root}/${APP_ID}.desktop" ||
	die "the desktop entry does not use the ${APP_ID} icon"
[[ -f "${root}/${APP_ID}.svg" || -f "${root}/${APP_ID}.png" ]] ||
	die "the AppImage has no ${APP_ID} icon"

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
