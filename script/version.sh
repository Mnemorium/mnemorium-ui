#!/usr/bin/env bash
# Read, write and verify the version recorded in pubspec.yaml.
#
# Usage:
#   script/version.sh get
#   script/version.sh set VERSION [--build N]
#   script/version.sh check TAG
#
# `get` prints the full version, build number included. `set` writes
# VERSION+N, where N is --build or GITHUB_RUN_NUMBER (1 outside CI); it is the
# entry point semantic-release calls from the release workflow. `check` fails
# unless TAG's version matches the pubspec's, ignoring the build number, so the
# Linux pipeline cannot build a tag that was cut from a different commit.
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
readonly SCRIPT_DIR
REPO_ROOT="$(cd -- "${SCRIPT_DIR}/.." && pwd)"
readonly REPO_ROOT
readonly PUBSPEC="${REPO_ROOT}/pubspec.yaml"
readonly VERSION_PATTERN='^[0-9]+\.[0-9]+\.[0-9]+(-[0-9A-Za-z.]+)?$'
readonly BUILD_PATTERN='^[0-9]+$'

usage() {
	cat <<'EOF'
Usage:
  script/version.sh get
  script/version.sh set VERSION [--build N]
  script/version.sh check TAG
EOF
}

# Prints the `version:` value from pubspec.yaml, build number included.
get_version() {
	local line
	if ! line="$(grep -m 1 '^version:[[:space:]]' "${PUBSPEC}")"; then
		printf 'error: %s has no version line\n' "${PUBSPEC}" >&2
		return 1
	fi
	printf '%s\n' "${line#version:}" | sed 's/^[[:space:]]*//; s/[[:space:]]*$//'
}

# Writes VERSION+N, replacing the single top-level version line.
set_version() {
	local version="$1" build="$2" tmp
	if [[ ! ${version} =~ ${VERSION_PATTERN} ]]; then
		printf 'error: %s is not a semantic version\n' "${version}" >&2
		return 1
	fi
	if [[ ! ${build} =~ ${BUILD_PATTERN} ]]; then
		printf 'error: %s is not a build number\n' "${build}" >&2
		return 1
	fi
	tmp="$(mktemp)"
	awk -v version="${version}+${build}" '
		/^version:[[:space:]]/ && !done {
			print "version: " version
			done = 1
			next
		}
		{ print }
		END { exit done ? 0 : 1 }
	' "${PUBSPEC}" >"${tmp}" || {
		rm -f "${tmp}"
		printf 'error: could not rewrite the version in %s\n' "${PUBSPEC}" >&2
		return 1
	}
	chmod 0644 "${tmp}"
	mv "${tmp}" "${PUBSPEC}"
}

# Fails unless TAG's version matches the pubspec's, build number ignored.
check_version() {
	local tag="${1#v}" current
	tag="${tag%%+*}"
	current="$(get_version)"
	current="${current%%+*}"
	if [[ ${tag} != "${current}" ]]; then
		printf 'error: tag %s does not match pubspec version %s\n' "${1}" "${current}" >&2
		return 1
	fi
}

main() {
	if [[ $# -eq 0 ]]; then
		usage >&2
		return 2
	fi

	local command="$1" version build
	shift

	case "${command}" in
	get)
		if [[ $# -ne 0 ]]; then
			printf 'error: get takes no arguments\n' >&2
			return 2
		fi
		get_version
		;;
	set)
		version=""
		build="${GITHUB_RUN_NUMBER:-1}"
		while [[ $# -gt 0 ]]; do
			case "$1" in
			--build)
				if [[ $# -lt 2 ]]; then
					printf 'error: --build needs a number\n' >&2
					return 2
				fi
				build="$2"
				shift 2
				;;
			-*)
				printf 'error: unknown option %s\n' "$1" >&2
				return 2
				;;
			*)
				version="$1"
				shift
				;;
			esac
		done
		if [[ -z ${version} ]]; then
			printf 'error: set needs a version\n' >&2
			return 2
		fi
		set_version "${version}" "${build}"
		;;
	check)
		if [[ $# -ne 1 ]]; then
			printf 'error: check needs one tag\n' >&2
			return 2
		fi
		check_version "$1"
		;;
	-h | --help | help)
		usage
		;;
	*)
		printf 'error: unknown command %s\n' "${command}" >&2
		usage >&2
		return 2
		;;
	esac
}

main "$@"
