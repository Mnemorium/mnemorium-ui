#!/usr/bin/env bash
# Run the Flutter test suite with coverage and enforce the per-layer targets
# defined in PLAN.md § 4.5.
#
# Usage:
#   script/check_coverage.sh [--no-enforce]
#
# --no-enforce reports the per-layer coverage without failing when a target is
# missed. The tests and the report itself must still succeed.
#
# Layers with no instrumented files are reported as "skipped" rather than
# failing, so the gate starts enforcing as soon as a layer gains code under
# test.
set -euo pipefail

enforce=1
for arg in "$@"; do
	case "$arg" in
	--no-enforce) enforce=0 ;;
	-h | --help)
		printf 'Usage: %s [--no-enforce]\n' "$0"
		exit 0
		;;
	*)
		printf 'error: unknown option: %s\n' "$arg" >&2
		exit 64
		;;
	esac
done

lcov_file="coverage/lcov.info"

if ! command -v flutter >/dev/null 2>&1; then
	echo "flutter is not on PATH" >&2
	exit 2
fi

flutter test --coverage

if [[ ! -f ${lcov_file} ]]; then
	echo "coverage file not found: ${lcov_file}" >&2
	exit 2
fi

failed=0
output="$(
	awk -v enforce="${enforce}" '
    BEGIN {
      n = 4
      label[1] = "lib/domain"
      pattern[1] = "^lib/domain/"
      target[1] = 90

      label[2] = "lib/data"
      pattern[2] = "^lib/data/"
      target[2] = 85

      label[3] = "lib/ui/*/view_models"
      pattern[3] = "^lib/ui/[^/]+/view_models/"
      target[3] = 80

      label[4] = "lib/ui/*/widgets"
      pattern[4] = "^lib/ui/[^/]+/widgets/"
      target[4] = 50

      print "| Layer | Covered | Total | Coverage | Target | Status |"
      print "| --- | ---: | ---: | ---: | ---: | --- |"
    }
    /^SF:/ {
      file = substr($0, 4)
      current = file
      lh[file] = 0
      lf[file] = 0
      next
    }
    /^LH:/ {
      if (current != "") lh[current] = substr($0, 4) + 0
      next
    }
    /^LF:/ {
      if (current != "") lf[current] = substr($0, 4) + 0
      next
    }
    END {
      failed = 0
      for (i = 1; i <= n; i++) {
        covered = 0
        total = 0
        for (f in lh) {
          # Generated API models are the OpenAPI contract, not hand-written code.
          if (f ~ "^lib/data/generated_api/") continue
          if (f ~ pattern[i]) {
            covered += lh[f]
            total += lf[f]
          }
        }
        if (total == 0) {
          printf "| `%s` | 0 | 0 | n/a | %d%% | skipped |\n", label[i], target[i]
          continue
        }
        pct = 100 * covered / total
        status = (pct >= target[i]) ? "pass" : "**fail**"
        if (pct < target[i]) failed = 1
        printf "| `%s` | %d | %d | %.1f%% | %d%% | %s |\n", \
          label[i], covered, total, pct, target[i], status
      }

      overall_covered = 0
      overall_total = 0
      for (f in lh) {
        if (f ~ "^lib/data/generated_api/") continue
        overall_covered += lh[f]
        overall_total += lf[f]
      }
      overall = (overall_total == 0) ? 0 : 100 * overall_covered / overall_total
      printf "| overall | %d | %d | %.1f%% | n/a | report |\n", \
        overall_covered, overall_total, overall
      # In report-only mode a missed target is informational, not an error.
      exit (failed && enforce == 1) ? 1 : 0
    }
  ' "${lcov_file}"
)" || failed=1

printf "%s\n" "${output}"

if [[ -n ${GITHUB_STEP_SUMMARY:-} ]]; then
	{
		printf "## Coverage by layer\n\n"
		printf "%s\n" "${output}"
		printf "\n"
	} >>"${GITHUB_STEP_SUMMARY}"
fi

exit "${failed}"
