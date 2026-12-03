#!/usr/bin/env bash
# Format the staged Dart files and stage the result, so the commit carries the
# formatted content instead of failing on the rewrite.
set -euo pipefail

files=()
for file in "$@"; do
	[ -f "$file" ] || continue
	case "$file" in
	*.dart) files+=("$file") ;;
	*) continue ;;
	esac
done

if [ "${#files[@]}" -eq 0 ]; then
	exit 0
fi

dart format "${files[@]}"
git add -- "${files[@]}"
