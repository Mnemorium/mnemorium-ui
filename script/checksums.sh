#!/usr/bin/env bash
# Write a sha256sum-compatible .sha256 beside every artifact in DIR.
#
# Usage:
#   script/checksums.sh DIR
#
# Git for Windows ships shasum but not always sha256sum, so the checksum falls
# back to the former. An empty directory is an error: it means the packaging
# step was skipped and an empty checksum set must not look like success.
set -euo pipefail

dir="${1:?usage: script/checksums.sh DIR}"
[[ -d ${dir} ]] || {
	printf 'error: %s is not a directory\n' "${dir}" >&2
	exit 1
}

cd "${dir}"

shopt -s nullglob
files=()
for file in *; do
	[[ -f ${file} && ${file} != *.sha256 ]] && files+=("${file}")
done
[[ ${#files[@]} -gt 0 ]] || {
	printf 'error: no artifacts in %s\n' "${dir}" >&2
	exit 1
}

for file in "${files[@]}"; do
	if command -v sha256sum >/dev/null 2>&1; then
		sha256sum "${file}" >"${file}.sha256"
	else
		shasum -a 256 "${file}" >"${file}.sha256"
	fi
done
