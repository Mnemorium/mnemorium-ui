#!/usr/bin/env bash
# Write the F-Droid changelog for the version being released.
#
# Usage:
#   script/release_notes.sh VERSION
#
# Reads the top `VERSION` section of CHANGELOG.md and writes it as plain text to
# fastlane/metadata/android/en-US/changelogs/<versionCode>.txt. The versionCode
# is the build number in pubspec.yaml, which script/version.sh has just written;
# F-Droid reads the changelog from the tagged commit, so semantic-release calls
# this from prepareCmd, before the release commit is tagged. The file is capped
# at 500 characters, the limit F-Droid and Google Play share.
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
readonly SCRIPT_DIR
REPO_ROOT="$(cd -- "${SCRIPT_DIR}/.." && pwd)"
readonly REPO_ROOT
readonly NOTES_DIR="fastlane/metadata/android/en-US/changelogs"
readonly LIMIT=500

die() {
	printf 'error: %s\n' "$*" >&2
	exit 1
}

if [[ $# -ne 1 ]]; then
	printf 'usage: script/release_notes.sh VERSION\n' >&2
	exit 2
fi

version="${1#v}"
version="${version%%+*}"
[[ -n ${version} ]] || die "the version is empty"

cd "${REPO_ROOT}"

build="$(script/version.sh get)"
build="${build#*+}"
[[ ${build} =~ ^[0-9]+$ ]] || die "the pubspec build number is not numeric: ${build}"

[[ -f CHANGELOG.md ]] || die "CHANGELOG.md does not exist"

mkdir -p "${NOTES_DIR}"
notes="${NOTES_DIR}/${build}.txt"
tmp="$(mktemp)"
trap 'rm -f "${tmp}"' EXIT

# Take the section for this version, up to the next version heading.
awk -v heading="## [${version}]" '
	index($0, heading) == 1 { found = 1; next }
	found && /^## / { exit }
	found { print }
' CHANGELOG.md >"${tmp}"

# Markdown to the plain text F-Droid shows: keep link labels, drop emphasis and
# the category headings, normalise the bullets, drop blank lines.
sed -E \
	-e 's/\[([^]]*)\]\([^)]*\)/\1/g' \
	-e 's/\*\*([^*]*)\*\*/\1/g' \
	-e 's/^### //' \
	-e 's/^\* /- /' \
	-e 's/[[:space:]]+$//' \
	"${tmp}" | awk 'NF' >"${tmp}.clean"

# Cap at the limit without cutting a line when the first lines fit.
awk -v limit="${LIMIT}" '
	{
		if (length(out) + length($0) + (out == "" ? 0 : 1) > limit) exit
		out = out (out == "" ? "" : "\n") $0
	}
	END { print out }
' "${tmp}.clean" >"${tmp}.final"
rm -f "${tmp}.clean"

if [[ ! -s ${tmp}.final ]]; then
	printf 'See the release notes on GitHub.\n' >"${tmp}.final"
fi

# A single very long line still has to fit.
head -c "${LIMIT}" "${tmp}.final" >"${notes}"
printf '\n' >>"${notes}"

printf 'changelog=%s\n' "${notes}"
if [[ -n ${GITHUB_OUTPUT:-} ]]; then
	printf 'changelog=%s\n' "${notes}" >>"${GITHUB_OUTPUT}"
fi
