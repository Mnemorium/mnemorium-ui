#!/usr/bin/env bash
# Format the staged Markdown files and stage the result, so the commit carries
# the formatted content instead of failing with "files were modified by this
# hook". The hook also runs for the Prettier config files; those are left to
# their own formatting and skipped here.
set -euo pipefail

files=()
for file in "$@"; do
	[ -f "$file" ] || continue
	case "$file" in
	*.md) files+=("$file") ;;
	*) continue ;;
	esac
done

if [ "${#files[@]}" -eq 0 ]; then
	exit 0
fi

prettier --write "${files[@]}"
git add -- "${files[@]}"
