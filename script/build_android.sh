#!/usr/bin/env bash
# Build the universal Android APK for a release.
#
# Usage:
#   script/build_android.sh [--version VERSION] [--build-number N] [--output DIR]
#
# VERSION defaults to the pubspec version; the build number defaults to the
# pubspec build number (1 when absent). Flutter, a JDK and the Android SDK
# (aapt2, apksigner, zipalign) must be available: devenv.nix provides them
# locally and the android workflow installs the SDK on the runner.
#
# The APK is flattened to DIR/mnemorium-ui-VERSION.apk, signed with apksigner
# from build-tools 34.0.0 (the version whose signature blocks F-Droid's
# verification tooling can read), verified for package id, version, ABIs,
# certificate and 16 KB page alignment, and written next to a sha256sum file.
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
readonly SCRIPT_DIR
REPO_ROOT="$(cd -- "${SCRIPT_DIR}/.." && pwd)"
readonly REPO_ROOT
readonly APP_NAME="mnemorium-ui"
readonly APP_ID="io.github.mnemorium.ui"
readonly SIGNING_BUILD_TOOLS="34.0.0"
readonly KEY_PROPERTIES="android/key.properties"

usage() {
	cat <<'EOF'
Usage:
  script/build_android.sh [--version VERSION] [--build-number N] [--output DIR]
EOF
}

die() {
	printf 'error: %s\n' "$*" >&2
	exit 1
}

version=""
build_number=""
output="dist"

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

[[ -f ${KEY_PROPERTIES} ]] ||
	die "missing ${KEY_PROPERTIES}; see docs/development/Release.md for the release keystore"

property() {
	sed -n "s/^$1=//p" "${KEY_PROPERTIES}" | head -n 1
}

store_file="$(property storeFile)"
store_password="$(property storePassword)"
key_alias="$(property keyAlias)"
key_password="$(property keyPassword)"
[[ -n ${store_file} ]] || die "${KEY_PROPERTIES} has no storeFile"
[[ -n ${store_password} ]] || die "${KEY_PROPERTIES} has no storePassword"
[[ -n ${key_alias} ]] || die "${KEY_PROPERTIES} has no keyAlias"
[[ -n ${key_password} ]] || die "${KEY_PROPERTIES} has no keyPassword"
# Gradle's file() resolves a relative storeFile against android/app.
if [[ ${store_file} != /* ]]; then
	store_file="${REPO_ROOT}/android/app/${store_file}"
fi
[[ -f ${store_file} ]] || die "the keystore ${store_file} does not exist"

for tool in flutter keytool unzip sha256sum; do
	command -v "${tool}" >/dev/null 2>&1 || die "${tool} is not on PATH"
done

sdk="${ANDROID_HOME:-${ANDROID_SDK_ROOT:-}}"
[[ -n ${sdk} && -d ${sdk} ]] || die "ANDROID_HOME is not set"
readonly build_tools_root="${sdk}/build-tools"
[[ -d ${build_tools_root} ]] || die "no build-tools under ${sdk}"

latest_build_tools="$(
	find "${build_tools_root}" -mindepth 1 -maxdepth 1 \( -type d -o -type l \) |
		sort -V | tail -n 1
)"
signing_build_tools="${build_tools_root}/${SIGNING_BUILD_TOOLS}"
if [[ ! -x ${signing_build_tools}/apksigner ]]; then
	# F-Droid's apksigcopier cannot read the signature blocks written by
	# build-tools 35+, so a release must be signed with 34. A local build may
	# fall back to the newest tooling, with the consequence that F-Droid will
	# reject its reproduction.
	[[ -z ${GITHUB_ACTIONS:-} ]] ||
		die "build-tools ${SIGNING_BUILD_TOOLS} is not installed; the release APK must be signed with it"
	printf 'warning: build-tools %s is not installed; signing with %s\n' \
		"${SIGNING_BUILD_TOOLS}" "$(basename "${latest_build_tools}")" >&2
	signing_build_tools="${latest_build_tools}"
fi
readonly signing_build_tools
readonly aapt2="${latest_build_tools}/aapt2"
readonly zipalign="${latest_build_tools}/zipalign"
[[ -x ${aapt2} ]] || die "aapt2 is not in ${latest_build_tools}"
[[ -x ${zipalign} ]] || die "zipalign is not in ${latest_build_tools}"

mkdir -p "${output}"
find "${output}" -maxdepth 1 -type f \( -name '*.apk' -o -name '*.apk.sha256' \) -delete

flutter pub get
flutter build apk \
	--release \
	--build-name="${version}" \
	--build-number="${build_number}"

built="build/app/outputs/flutter-apk/app-release.apk"
[[ -f ${built} ]] || die "flutter build apk produced no ${built}"

artifact="${output}/${APP_NAME}-${version}.apk"
cp "${built}" "${artifact}"

# Re-sign with the pinned apksigner. The APK is already signed by Gradle; the
# signer replaces those signatures, so the artifact F-Droid verifies carries
# exactly the signature blocks its tooling understands.
export ANDROID_KEYSTORE_PASSWORD="${store_password}"
export ANDROID_KEY_PASSWORD="${key_password}"
"${signing_build_tools}/apksigner" sign \
	--ks "${store_file}" \
	--ks-key-alias "${key_alias}" \
	--ks-pass env:ANDROID_KEYSTORE_PASSWORD \
	--key-pass env:ANDROID_KEY_PASSWORD \
	--out "${artifact}.signed" \
	"${artifact}"
mv "${artifact}.signed" "${artifact}"

badging="$("${aapt2}" dump badging "${artifact}")"
package_id="$(sed -n "s/^package: name='\([^']*\)'.*/\1/p" <<<"${badging}")"
version_code="$(sed -n "s/^package: .*versionCode='\([^']*\)'.*/\1/p" <<<"${badging}")"
version_name="$(sed -n "s/^package: .*versionName='\([^']*\)'.*/\1/p" <<<"${badging}")"
[[ ${package_id} == "${APP_ID}" ]] || die "unexpected package id: ${package_id}"
[[ ${version_code} == "${build_number}" ]] || die "unexpected version code: ${version_code}"
[[ ${version_name} == "${version}" ]] || die "unexpected version name: ${version_name}"

entries="$(unzip -Z1 "${artifact}")"
for abi in arm64-v8a armeabi-v7a x86_64; do
	grep -q "^lib/${abi}/" <<<"${entries}" || die "the APK has no ${abi} libraries"
done

certificate="$("${signing_build_tools}/apksigner" verify --print-certs "${artifact}" |
	sed -n 's/.*certificate SHA-256 digest: //p' | head -n 1 | tr 'A-F' 'a-f')"
[[ -n ${certificate} ]] || die "the APK has no signing certificate"
if [[ -n ${ANDROID_CERT_SHA256:-} ]]; then
	expected_certificate="${ANDROID_CERT_SHA256,,}"
	[[ ${certificate} == "${expected_certificate}" ]] ||
		die "the APK is signed with ${certificate}, expected ${expected_certificate}"
else
	expected_certificate="$(
		keytool -exportcert \
			-alias "${key_alias}" \
			-keystore "${store_file}" \
			-storepass "${store_password}" 2>/dev/null |
			sha256sum | cut -d' ' -f1
	)"
	[[ ${certificate} == "${expected_certificate}" ]] ||
		die "the APK is signed with ${certificate}, but the keystore holds ${expected_certificate}"
fi

if ! "${zipalign}" -c -P 16 -v 4 "${artifact}" >/dev/null 2>&1; then
	# -P exists from build-tools 35; on 35+ a failure is real misalignment.
	if [[ $(printf '%s\n' "35.0.0" "$(basename "${latest_build_tools}")" | sort -V | head -n 1) == "35.0.0" ]]; then
		die "the APK is not 16 KB page aligned"
	fi
	"${zipalign}" -c -v 4 "${artifact}" >/dev/null 2>&1 ||
		die "the APK is not zip-aligned"
	printf 'warning: %s cannot check 16 KB page alignment\n' "$(basename "${zipalign}")" >&2
fi

(
	cd "${output}"
	sha256sum "$(basename "${artifact}")" >"$(basename "${artifact}").sha256"
)

printf 'artifact=%s\n' "${artifact}"
printf 'checksum=%s\n' "${artifact}.sha256"
printf 'version-code=%s\n' "${version_code}"
if [[ -n ${GITHUB_OUTPUT:-} ]]; then
	{
		printf 'artifact=%s\n' "${artifact}"
		printf 'checksum=%s\n' "${artifact}.sha256"
		printf 'version-code=%s\n' "${version_code}"
	} >>"${GITHUB_OUTPUT}"
fi
