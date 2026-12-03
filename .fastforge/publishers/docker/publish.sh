#!/usr/bin/env bash
# Build and push the multi-arch web image from the bundle fastforge packaged.
#
# fastforge publish --targets custom sets ARTIFACT_PATH and, from --app-version,
# PUBLISH_ARG_APP_VERSION. The image is built from the temporary directory
# holding the unzipped bundle and nginx.conf, so the Dockerfile stays outside
# the build context.
set -euo pipefail

readonly IMAGE="wpelletier/mnemorium-ui"
script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
readonly script_dir

artifact="${ARTIFACT_PATH:?ARTIFACT_PATH is not set}"
app_version="${PUBLISH_ARG_APP_VERSION:-}"
version="${app_version%%+*}"
[[ -n ${version} ]] || {
	printf 'error: no app version to tag the image with\n' >&2
	exit 1
}

work="$(mktemp -d)"
trap 'rm -rf "${work}"' EXIT

unzip -q "${artifact}" -d "${work}/web"
cp "${script_dir}/nginx.conf" "${work}/nginx.conf"

docker buildx build \
	--platform linux/amd64,linux/arm64 \
	--provenance=false \
	--file "${script_dir}/Dockerfile" \
	--tag "${IMAGE}:${version}" \
	--tag "${IMAGE}:latest" \
	--push \
	"${work}"
