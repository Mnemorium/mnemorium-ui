#!/bin/bash
set -u -o pipefail

# Verify the numbered rules declared in docs/development/TechnicalDesign.md.
#
# The scanner contract: a check never invokes ast-grep itself. It extracts
# through `scan_short <ID> <root> [--globs ...]` or `scan_json <ID> <root>
# [--globs ...]`, which share one batched `ast-grep scan` per distinct argument
# tuple (the root plus its globs) and slice the stream by rule id. So a new
# check adds a rule file and a registry line, not a scanner process.

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
readonly SCRIPT_DIR
REPO_ROOT="$(cd -- "$SCRIPT_DIR/.." && pwd)"
readonly REPO_ROOT

readonly RULEBOOK="docs/development/TechnicalDesign.md"
readonly CONFIG="rule_enforcer.yaml"
readonly SGCONFIG="sgconfig.yaml"

# Verbose mode: set by `-v`/`--verbose` with `check`; lists every check, pass or fail, instead of only the failures.
VERBOSE=0

# The whole configuration document as compact JSON, loaded once (see load_config); empty when the file is absent or empty.
CONFIG_JSON=""

# The batch workspace (`check` only) and the ast-grep `--filter` alternation shared by every batch.
ENFORCER_TMP=""
BATCH_FILTER=""

# --- Registry ---------------------------------------------------------------
#
# Every check is one line, `<ID>:<function>`, in declaration order. The function
# returns 0 when the rule holds and non-zero when it is violated; it may print a
# diagnostic on stdout, which the runner indents under the failure. The ID must
# name a row in the rulebook (see read_rulebook), and the function must be
# defined in this file.
#
RULES=(
	"STY-DART-001:check_sty_dart_001"
	"STY-DART-002:check_sty_dart_002"
	"STY-DART-003:check_sty_dart_003"
)

# --- Rulebook ---------------------------------------------------------------

declare -A RULE_SECTION=()
declare -A RULE_TEXT=()

die() {
	printf 'error: %s\n' "$*" >&2
	exit 1
}

die_code() {
	local code="$1"
	shift
	printf 'error: %s\n' "$*" >&2
	exit "$code"
}

usage() {
	cat <<'EOF'
Usage:
  script/rule_enforcer.sh [check [ID...]]  Run every registered check (default), or only the named ones.
  script/rule_enforcer.sh uncovered        List rulebook rules with no check.
  script/rule_enforcer.sh list             List registered rules.
  script/rule_enforcer.sh help             Show this help.

  script/rule_enforcer.sh check STY-DART-001   Run one rule.
  script/rule_enforcer.sh STY-DART-001         The same, without the `check` command.

  -v, --verbose   With `check`, list every check that passed, not only failures.

A check is registered in this file as `<ID>:<function>` and reads its own
configuration block from rule_enforcer.yaml through `rule_config <ID>`.
EOF
}

# read_rulebook — parse every rule row of the rulebook into RULE_SECTION and RULE_TEXT.
# A normative section is a `##` heading other than the two preamble sections.
read_rulebook() {
	[ -f "$RULEBOOK" ] || die "missing $RULEBOOK"

	local id section rule
	while IFS=$'\t' read -r id section rule; do
		if [ -n "${RULE_TEXT[$id]+set}" ]; then
			die "duplicate rule id in $RULEBOOK: $id"
		fi
		RULE_SECTION["$id"]="$section"
		RULE_TEXT["$id"]="$rule"
	done < <(awk '
		function trim(s) { gsub(/^[[:space:]]+|[[:space:]]+$/, "", s); return s }

		# The preamble carries process material, not rules; its example row would
		# otherwise duplicate a normative rule.
		BEGIN { preamble["Purpose"] = 1; preamble["How this document is extended"] = 1 }

		/^## / {
			heading = trim(substr($0, 4))
			normative = !(heading in preamble)
			next
		}

		/^\|/ {
			if (!normative) next
			n = split($0, c, "|")
			if (n < 5) next
			id = trim(c[2])
			if (id !~ /^`[A-Z][A-Z-]*-[0-9]+`$/) next
			gsub(/`/, "", id)
			section = trim(c[3])
			# Column four is the Rule; the trailing More info and Enforced by
			# columns are reference data, not part of the statement.
			rule = trim(c[4])
			gsub(/[[:space:]]+/, " ", rule)
			printf "%s\t%s\t%s\n", id, section, trim(rule)
		}
	' "$RULEBOOK")

	[ "${#RULE_TEXT[@]}" -gt 0 ] || die "no rule rows parsed from $RULEBOOK"
}

# print_rule <id> — the shared `ID (Section) — Rule` format for failures, the registered list and the uncovered list.
print_rule() {
	printf '%s (%s) — %s\n' "$1" "${RULE_SECTION[$1]}" "${RULE_TEXT[$1]}"
}

# --- Configuration ----------------------------------------------------------

# require_yq — the harness reads the YAML config through yq, which the dev shell provides.
require_yq() {
	command -v yq >/dev/null 2>&1
}

# load_config — read the whole configuration once into CONFIG_JSON; this is the only yq call.
load_config() {
	CONFIG_JSON=""
	[ -f "$CONFIG" ] && [ -s "$CONFIG" ] || return 0
	if ! require_yq; then
		die_code 2 "required tool not found: yq (run inside the dev shell: devenv shell)"
	fi
	CONFIG_JSON="$(yq -c '.' "$CONFIG")" || {
		CONFIG_JSON=""
		die_code 2 "malformed config: $CONFIG"
	}
}

# rule_config <id> — print the rule's block from rule_enforcer.yaml as compact JSON, or `{}` when the file, the `rules:` map or the block is absent.
rule_config() {
	local id="${1:-}"
	if [ -z "$id" ]; then
		printf 'error: rule_config needs a rule id\n' >&2
		return 2
	fi

	if [ -z "$CONFIG_JSON" ]; then
		printf '{}\n'
		return 0
	fi

	local block
	block="$(jq -c --arg id "$id" '.rules[$id] // {}' <<<"$CONFIG_JSON")" || return 2
	[ -n "$block" ] || block='{}'
	printf '%s\n' "$block"
}

# validate_config — hard-fail on a malformed file; a missing or empty file is valid (all blocks are then `{}`).
# load_config performs the one parse; this publishes the same document to every check.
validate_config() {
	load_config
}

# warn_unknown_config_rules — a `rules:` key absent from the rulebook is a warning, not a failure: the config may lead the registry during development.
warn_unknown_config_rules() {
	[ -n "$CONFIG_JSON" ] || return 0
	local key
	while IFS= read -r key; do
		[ -n "$key" ] || continue
		if [ -z "${RULE_TEXT[$key]+set}" ]; then
			printf 'warning: config references unknown rule id: %s\n' "$key" >&2
		fi
	done < <(jq -r '.rules // {} | keys[]' <<<"$CONFIG_JSON" 2>/dev/null)
}

# --- Helpers -----------------------------------------------------------------

# need_dir / need_file — report a missing path as the check's failure.
need_dir() {
	local id="$1" path="$2"
	[ -d "$path" ] && return 0
	printf 'error: %s: missing %s\n' "$id" "$path" >&2
	return 1
}

need_file() {
	local id="$1" path="$2"
	[ -f "$path" ] && return 0
	printf 'error: %s: missing %s\n' "$id" "$path" >&2
	return 1
}

# scan_short — print the rule's short report on violation; shares the batched ast-grep pass.
scan_short() {
	local id="$1"
	shift
	local key="$*" dir short_file severity
	dir="$(scan_dir "$key")"
	short_file="$dir/${id,,}.short"
	if ! batch_done "$dir"; then
		batch_build "$key" "$@"
	fi
	if [ -f "$dir/.failed" ]; then
		scan_short_raw "$id" "$@"
		return
	fi
	if [ ! -f "$short_file" ]; then
		severity=""
		if [ -f "$dir/${id,,}.sev" ]; then
			severity="$(<"$dir/${id,,}.sev")"
		fi
		if [ -s "$dir/${id,,}.jsonl" ] && [ "$severity" = "error" ]; then
			jq -r '"\(.file):\(.range.start.line + 1):\(.range.start.column + 1): error[\(.ruleId)]: \(.message // "" | gsub("\\s+"; " "))"' \
				"$dir/${id,,}.jsonl" >"$short_file"
		else
			: >"$short_file"
		fi
	fi
	if [ -s "$short_file" ]; then
		printf '%s\n' "$(<"$short_file")"
		return 1
	fi
	return 0
}

# scan_json — print the rule's JSON match stream; print the tool error and fail on a scan error.
scan_json() {
	local id="$1"
	shift
	local key="$*" dir severity
	dir="$(scan_dir "$key")"
	if ! batch_done "$dir"; then
		batch_build "$key" "$@"
	fi
	if [ -f "$dir/.failed" ]; then
		scan_json_raw "$id" "$@"
		return
	fi
	if [ -s "$dir/${id,,}.jsonl" ]; then
		severity="$(<"$dir/${id,,}.sev")"
		if [ "$severity" = "error" ]; then
			printf '%s\n' "$(<"$dir/${id,,}.jsonl")" >&2
			return 1
		fi
		printf '%s' "$(<"$dir/${id,,}.jsonl")"
		return 0
	fi
	return 0
}

# scan_short_filtered <id> <exclude-regex> <root> <exclusion-glob>... — a scan_short whose output
# drops the lines an `--globs !<file>` exclusion would have hidden. This lets the check share the
# root's batch instead of paying for a second near-identical scan. The exclusion globs are replayed
# when the batch fails and the per-rule fallback runs.
scan_short_filtered() {
	local id="$1"
	local exclude="$2"
	local root="$3"
	shift 3
	local output dir
	local -a fallback=()
	local glob
	for glob in "$@"; do
		fallback+=(--globs "$glob")
	done
	dir="$(scan_dir "$root")"
	if ! batch_done "$dir"; then
		batch_build "$root" "$root"
	fi
	if [ -f "$dir/.failed" ]; then
		if output="$(scan_short_raw "$id" "${fallback[@]}" "$root")"; then
			return 0
		fi
	else
		if output="$(scan_short "$id" "$root")"; then
			return 0
		fi
	fi
	output="$(printf '%s\n' "$output" | grep -vE -- "$exclude" || true)"
	[ -n "$output" ] || return 0
	printf '%s\n' "$output"
	return 1
}

# scan_dir <key> — the deterministic slice directory for one ast-grep argument tuple.
scan_dir() {
	local key="$1"
	printf '%s/batch/%s' "$ENFORCER_TMP" "${key//[^[:alnum:]]/_}"
}

# batch_done <dir> — the slices for this directory are built, or the build already failed.
batch_done() {
	[ -f "$1/.done" ] || [ -f "$1/.failed" ]
}

# batch_build <key> <args...> — one ast-grep pass over the argument tuple, split by rule id into
# `<id>.jsonl` (the raw matches, one per line) and `<id>.sev` (the match severity). The first
# caller builds under `flock`; the rest wait and then read. A failed pass leaves `.failed`, so
# every caller falls back to the per-rule command it used before batching.
batch_build() {
	local key="$1"
	shift
	local dir scan_rc split_rc
	dir="$(scan_dir "$key")"
	mkdir -p "$dir"
	(
		flock 9 || exit 0
		if batch_done "$dir"; then
			exit 0
		fi
		ast-grep scan --config "$SGCONFIG" --filter "$BATCH_FILTER" --json=stream "$@" \
			>"$dir/.stream" 2>"$dir/.err"
		scan_rc=$?
		split_rc=1
		if [ "$scan_rc" -le 1 ]; then
			# jq reads the parsed record ids; `paste` puts each raw line back beside its id,
			# so the JSON is never re-serialised. ast-grep exits 1 when error-severity
			# diagnostics are found, which is a successful scan.
			if jq -r '[.ruleId, .severity] | @tsv' "$dir/.stream" >"$dir/.ids"; then
				if paste -d'\t' "$dir/.ids" "$dir/.stream" |
					awk -F'\t' -v dir="$dir" '
						{
							id = $1
							print $3 >> (dir "/" id ".jsonl")
							if (!(id in seen)) { print $2 > (dir "/" id ".sev"); seen[id] = 1 }
						}
					'; then
					split_rc=0
				fi
			fi
		fi
		rm -f "$dir/.stream" "$dir/.ids"
		if [ "$scan_rc" -le 1 ] && [ "$split_rc" -eq 0 ]; then
			: >"$dir/.done"
		else
			rm -f "$dir"/*.jsonl "$dir"/*.sev
			printf '%s\n' "$scan_rc" >"$dir/.failed"
		fi
		exit 0
	) 9>"$dir/.lock"
}

# scan_short_raw — the per-rule fallback: one rule in short report mode; print ast-grep's output on failure.
scan_short_raw() {
	local id="$1"
	shift
	local output
	if output="$(ast-grep scan --config "$SGCONFIG" --filter "${id,,}" \
		--report-style=short --color=never "$@" 2>&1)"; then
		return 0
	fi
	printf '%s\n' "$output"
	return 1
}

# scan_json_raw — the per-rule fallback: print the rule's JSON match stream; print the tool error and fail on a scan error.
scan_json_raw() {
	local id="$1"
	shift
	local output
	if ! output="$(ast-grep scan --config "$SGCONFIG" --filter "${id,,}" \
		--json=stream "$@" 2>&1)"; then
		printf '%s\n' "$output" >&2
		return 1
	fi
	printf '%s' "$output"
}

# config_list — load a YAML string list into the named array; an absent or empty list is an error.
config_list() {
	local id="$1" key="$2" config
	local -n out="$3"
	config="$(rule_config "$id")" || return 2
	mapfile -t out < <(jq -r --arg key "$key" '.[$key][]?' <<<"$config")
	[ "${#out[@]}" -gt 0 ] && return 0
	printf 'error: %s: rule_enforcer.yaml declares no %s\n' "$id" "$key" >&2
	return 2
}

# require_matches <id> <label> <matches> — fail when a positive rule extracted nothing.
require_matches() {
	[ -n "$3" ] && return 0
	printf 'error: %s: extracted no %s\n' "$1" "$2" >&2
	return 1
}
# --- Comment checks ---------------------------------------------------------

# dart_sources — every Dart source file the comment rules govern, in a stable order. The generated
# API directory is exempt (TechnicalDesign.md, "Comments and file headers"): its comments are the
# generator's output, not hand-written prose.
dart_sources() {
	find lib test testing -type f -name '*.dart' \
		-not -path 'lib/data/model/api/*' 2>/dev/null | sort
}

# doc_sources — every hand-written Markdown document the repository naming rule governs.
doc_sources() {
	{
		find docs -type f -name '*.md' 2>/dev/null
		printf '%s\n' AGENTS.md README.md PLAN.md
	} | while IFS= read -r file; do
		[ -f "$file" ] && printf '%s\n' "$file"
	done | sort -u
}

# has_code <file> — the file carries at least one line that is neither blank nor a comment. A
# scaffold file that holds only the template comment block is not code source: its prose is the
# placeholder itself, not a comment inside code, so the comment rules leave it alone.
has_code() {
	grep -qvE '^[[:space:]]*(//|$)' "$1"
}

# check_sty_dart_001 — a Dart comment is one of the allowlisted forms
# STY-DART-001: the `///` file header and documentation comments, a `// proves:` line, an AAA
# marker, a `// TODO` or a `// important:` note, or a licence header line. A plain `//` line that
# continues an `important:` or `TODO` note is allowed here, because the note's first line is the
# one the extraction rule matches and a continuation belongs to it.
check_sty_dart_001() {
	local id="STY-DART-001"
	local matches file line text allowed result=0
	local -a roots=(lib test)

	need_dir "$id" lib || return 1
	need_dir "$id" test || return 1
	[ -d testing ] && roots+=(testing)

	matches="$(scan_json "$id" "${roots[@]}")" || return 1
	[ -n "$matches" ] || return 0

	while IFS=$'\t' read -r file line text; do
		[ -n "$file" ] || continue
		# The generated API models are the generator's prose, not hand-written comments;
		# TechnicalDesign.md exempts the directory, so its allowlist does not apply.
		case "$file" in
		lib/data/model/api/*) continue ;;
		esac
		has_code "$file" || continue
		allowed="$(awk -v target="$line" '
			{ line[NR] = $0 }
			END {
				start = target
				while (start > 1 && line[start - 1] ~ /^[[:space:]]*\/\// && line[start - 1] !~ /^[[:space:]]*\/\/(!|\/)/) start--
				allowed = 0
				for (j = start; j <= target; j++) {
					if (line[j] ~ /^[[:space:]]*\/\/[[:space:]]*(important:|TODO(\([^)]*\))?:)/) allowed = 1
					else if (line[j] ~ /^[[:space:]]*\/\/[[:space:]]*(Arrange|Act|Assert)([[:space:]]|$)/) allowed = 0
					else if (line[j] ~ /^[[:space:]]*\/\/[[:space:]]*proves:/) allowed = 0
				}
				print allowed
			}' "$file")"
		if [ "$allowed" != "1" ]; then
			printf 'error: %s: %s:%s: comment is not in the allowlist: %s\n' \
				"$id" "$file" "$line" "$text" >&2
			result=1
		fi
	done < <(printf '%s\n' "$matches" |
		jq -r '[.file, ((.range.start.line + 1) | tostring), (.text | gsub("\\s+"; " "))] | @tsv')

	return "$result"
}

# check_sty_dart_002 — every Dart file that carries code opens with one brief `///` header that
# names no rule STY-DART-002. A missing header and a header that cites a rule ID
# are both errors; a licence header above the file header is allowed.
check_sty_dart_002() {
	local id="STY-DART-002"
	local file header result=0
	local -a roots=(test)

	need_dir "$id" lib || return 1
	need_dir "$id" test || return 1
	[ -d testing ] && roots+=(testing)

	while IFS= read -r file; do
		[ -n "$file" ] || continue
		has_code "$file" || continue
		header="$(awk '
			/^[[:space:]]*$/ { next }
			/^[[:space:]]*\/\/ (Copyright|Use of this source code is governed by|found in the LICENSE file|SPDX-License-Identifier:)/ { next }
			{ print; exit }
		' "$file")"
		if [[ $header != '///'* ]]; then
			printf 'error: %s: %s: missing a /// file header before the first declaration\n' \
				"$id" "$file" >&2
			result=1
		fi
	done < <(dart_sources)

	# A generated model's `///` doc comments come from the OpenAPI descriptions; a
	# description that names a rule is not a hand-written header citing one.
	local output
	if ! output="$(scan_short_filtered "$id" '^lib/data/model/api/' lib '!lib/data/model/api/**')"; then
		printf '%s\n' "$output" >&2
		result=1
	fi
	if ! output="$(scan_short "$id" "${roots[@]}")"; then
		printf '%s\n' "$output" >&2
		result=1
	fi

	return "$result"
}

# --- Repository checks ------------------------------------------------------

# check_sty_dart_003 — a concrete repository is never `<Contract>Impl`: the suffix names
# no data source. An HTTP API adapter is `<Contract>Api` in `<contract>_api.dart`; tests,
# DI, docs and comments name the concrete class (STY-DART-003).
check_sty_dart_003() {
	local id="STY-DART-003"
	local matches file line text result=0
	local -a roots=(lib test)

	need_dir "$id" lib || return 1
	need_dir "$id" test || return 1
	[ -d testing ] && roots+=(testing)

	while IFS= read -r file; do
		[ -n "$file" ] || continue
		printf 'error: %s: %s: a repository implementation file uses the Impl suffix; name the file for its data source\n' \
			"$id" "$file" >&2
		result=1
	done < <(find "${roots[@]}" -type f -name '*_impl.dart' \
		-not -path 'lib/data/model/api/*' 2>/dev/null | sort)

	matches="$(scan_json "$id" "${roots[@]}" --globs '!lib/data/model/api/**')" || return 1
	if [ -n "$matches" ]; then
		while IFS=$'\t' read -r file line text; do
			[ -n "$file" ] || continue
			has_code "$file" || continue
			printf 'error: %s: %s:%s: an implementation is never named <Contract>Impl; name the repository for its data source: %s\n' \
				"$id" "$file" "$line" "$text" >&2
			result=1
		done < <(printf '%s\n' "$matches" |
			jq -r '[.file, ((.range.start.line + 1) | tostring), (.text | gsub("\\s+"; " "))] | @tsv')
	fi

	while IFS= read -r file; do
		[ -n "$file" ] || continue
		while IFS=: read -r line text; do
			[ -n "$line" ] || continue
			printf 'error: %s: %s:%s: documentation names an implementation-suffixed repository: %s\n' \
				"$id" "$file" "$line" "$text" >&2
			result=1
		done < <(grep -nE -- '\b[A-Z][A-Za-z0-9_]*Impl\b|_impl\.dart\b' "$file" 2>/dev/null || true)
	done < <(doc_sources)

	return "$result"
}
# --- Runner -----------------------------------------------------------------

# SELECTED — the registry entries a `check` invocation selected, in argument order; empty means every registered check (filled by select_rules).
SELECTED=()

# build_batch_filter — the anchored alternation of the rule ids this invocation may request:
# the selected ids when the CLI names rules, otherwise every registered id. Anchor both ends so
# an id never selects a prefix of another.
build_batch_filter() {
	local entry
	local -a ids=()
	if [ "${#SELECTED[@]}" -gt 0 ]; then
		for entry in "${SELECTED[@]}"; do
			ids+=("${entry%%:*}")
		done
	else
		for entry in "${RULES[@]}"; do
			ids+=("${entry%%:*}")
		done
	fi
	local IFS='|'
	BATCH_FILTER="^(${ids[*],,})$"
}

# cleanup_scan_env — remove the per-invocation batch workspace.
cleanup_scan_env() {
	if [ -n "$ENFORCER_TMP" ] && [ -d "$ENFORCER_TMP" ]; then
		rm -rf -- "$ENFORCER_TMP"
	fi
}

# init_scan_env — create the batch workspace and the filter shared by every batched scan.
init_scan_env() {
	ENFORCER_TMP="$(mktemp -d "${TMPDIR:-/tmp}/rule-enforcer.XXXXXX")" ||
		die "cannot create a temporary workspace"
	trap cleanup_scan_env EXIT
	trap 'exit 130' INT
	trap 'exit 143' TERM
	build_batch_filter
}

# validate_rule_files — load every rule once, before any check runs, so a malformed rule/<id>.yml
# is reported once instead of by every check that shares its batch. ast-grep exits 1 for
# error-severity diagnostics and 3 when the filter selects no rule; both mean the files parsed.
validate_rule_files() {
	local probe output status
	probe="$ENFORCER_TMP/probe.dart"
	printf 'void main() {}\n' >"$probe"
	output="$(ast-grep scan --config "$SGCONFIG" --filter "$BATCH_FILTER" --json=stream "$probe" 2>&1)"
	status=$?
	if [ "$status" -eq 0 ] || [ "$status" -eq 1 ] || [ "$status" -eq 3 ]; then
		return 0
	fi
	printf '%s\n' "$output" >&2
	die_code 2 "malformed ast-grep rule under rule/"
}

# validate_registry — every entry names a known rule and a defined function, and no ID is registered twice.
validate_registry() {
	local entry id fn
	local -A seen=()
	for entry in "${RULES[@]}"; do
		id="${entry%%:*}"
		fn="${entry#*:}"
		if [ -n "${seen[$id]+set}" ]; then
			die "duplicate rule in registry: $id"
		fi
		seen["$id"]=1
		if [ -z "${RULE_TEXT[$id]+set}" ]; then
			die "registry rule $id has no row in $RULEBOOK"
		fi
		if ! declare -F "$fn" >/dev/null; then
			die "registry function is not defined: $fn"
		fi
	done
}

# select_rules — resolve the rule IDs named on the command line into SELECTED, keeping argument order and ignoring a repeated ID; an unknown ID or a rulebook rule with no registered check is a usage error.
select_rules() {
	local id entry
	local -A registered=()
	local -A seen=()

	for entry in "${RULES[@]}"; do
		registered["${entry%%:*}"]="$entry"
	done
	for id in "$@"; do
		if [ -z "${RULE_TEXT[$id]+set}" ]; then
			die_code 64 "unknown rule id: $id (run script/rule_enforcer.sh list for the registered rules)"
		fi
		if [ -z "${registered[$id]+set}" ]; then
			die_code 64 "rule $id has no registered check (run script/rule_enforcer.sh uncovered)"
		fi
		if [ -n "${seen[$id]+set}" ]; then
			continue
		fi
		seen["$id"]=1
		SELECTED+=("${registered[$id]}")
	done
}

# run_checks — run every registered check, or every selected one, in receipt order through a bounded
# pool, then replay the results in registry order: each failure as `FAIL <ID> (<Section>) — <Rule>`
# with the check's output indented below, then a tally.
run_checks() {
	local entry id fn rc failed=0 total=0 max running=0 outdir
	local -a entries=("${RULES[@]}")

	if [ "${#SELECTED[@]}" -gt 0 ]; then
		entries=("${SELECTED[@]}")
	fi

	max="${RULE_ENFORCER_JOBS:-}"
	if ! [[ $max =~ ^[1-9][0-9]*$ ]]; then
		max="$(nproc 2>/dev/null || printf '4')"
	fi
	[ "$max" -gt 8 ] && max=8

	outdir="$ENFORCER_TMP/out"
	mkdir -p "$outdir"

	for entry in "${entries[@]}"; do
		id="${entry%%:*}"
		fn="${entry#*:}"
		total=$((total + 1))

		while [ "$running" -ge "$max" ]; do
			wait -n || true
			running=$((running - 1))
		done
		(
			"$fn" >"$outdir/$id" 2>&1
			printf '%s\n' "$?" >"$outdir/$id.rc"
		) &
		running=$((running + 1))
	done
	wait

	for entry in "${entries[@]}"; do
		id="${entry%%:*}"
		rc="$(<"$outdir/$id.rc")"
		rc="${rc:-1}"

		if [ "$rc" -eq 0 ] && [ "$VERBOSE" -eq 1 ]; then
			printf 'ok   %s (%s)\n' "$id" "${RULE_SECTION[$id]}"
		fi

		if [ "$rc" -ne 0 ]; then
			failed=$((failed + 1))
			printf 'FAIL %s (%s) — %s\n' "$id" "${RULE_SECTION[$id]}" "${RULE_TEXT[$id]}"
			if [ -s "$outdir/$id" ]; then
				sed 's/^/    /' "$outdir/$id"
			fi
		fi
	done

	if [ "${#SELECTED[@]}" -gt 0 ]; then
		printf '%s rulebook rule(s), %s registered, %s selected, %s failed\n' \
			"${#RULE_TEXT[@]}" "${#RULES[@]}" "$total" "$failed"
	else
		printf '%s rulebook rule(s), %s registered, %s failed\n' \
			"${#RULE_TEXT[@]}" "$total" "$failed"
	fi
	[ "$failed" -eq 0 ]
}

cmd_uncovered() {
	local entry id
	local -A registered=()
	for entry in "${RULES[@]}"; do
		registered["${entry%%:*}"]=1
	done

	while IFS= read -r id; do
		[ -n "$id" ] || continue
		if [ -z "${registered[$id]+set}" ]; then
			print_rule "$id"
		fi
	done < <(printf '%s\n' "${!RULE_TEXT[@]}" | sort)
	return 0
}

cmd_list() {
	local entry
	for entry in "${RULES[@]}"; do
		print_rule "${entry%%:*}"
	done
	return 0
}

main() {
	local cmd="check" arg
	local -a ids=()
	while [ "$#" -gt 0 ]; do
		arg="$1"
		shift
		case "$arg" in
		-v | --verbose)
			VERBOSE=1
			;;
		check | uncovered | list)
			cmd="$arg"
			;;
		help | -h | --help)
			cmd="help"
			;;
		*)
			if [[ $arg =~ ^[A-Z][A-Z0-9]*(-[A-Z0-9]+)*-[0-9]+$ ]]; then
				ids+=("$arg")
			else
				usage >&2
				return 64
			fi
			;;
		esac
	done

	if [ "${#ids[@]}" -gt 0 ] && [ "$cmd" != "check" ]; then
		usage >&2
		return 64
	fi

	case "$cmd" in
	check)
		cd -- "$REPO_ROOT" || die "cannot enter $REPO_ROOT"
		read_rulebook
		validate_config
		warn_unknown_config_rules
		validate_registry
		if [ "${#ids[@]}" -gt 0 ]; then
			select_rules "${ids[@]}"
		fi
		init_scan_env
		validate_rule_files
		run_checks
		;;
	uncovered)
		cd -- "$REPO_ROOT" || die "cannot enter $REPO_ROOT"
		read_rulebook
		cmd_uncovered
		;;
	list)
		cd -- "$REPO_ROOT" || die "cannot enter $REPO_ROOT"
		read_rulebook
		cmd_list
		;;
	help)
		usage
		return 0
		;;
	esac
}

main "$@"
