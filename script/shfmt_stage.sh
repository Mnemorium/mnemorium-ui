#!/usr/bin/env bash
# Format the staged shell files and stage the result, so the commit carries the
# formatted content instead of failing with "files were modified by this hook".
set -euo pipefail

files=()
for file in "$@"; do
	[ -f "$file" ] || continue
	case "$file" in
	*.sh | *.bash) ;;
	*)
		# `prek` selects shell files by shebang when the extension is absent.
		interpreter="$(head -n 1 "$file" | sed -E 's/^#![[:space:]]*//; s/.*[[:space:]]//')"
		case "$interpreter" in
		sh | bash | dash | ksh | zsh) ;;
		*) continue ;;
		esac
		;;
	esac
	files+=("$file")
done

if [ "${#files[@]}" -eq 0 ]; then
	exit 0
fi

shfmt -w -l -ln auto -s -- "${files[@]}"
git add -- "${files[@]}"
