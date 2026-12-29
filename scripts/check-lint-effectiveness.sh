#!/bin/sh
# Verify that each linter still detects known violations.
#
# lint-fixtures/violations.md intentionally breaks one rule per linter. The
# regular `lint:docs` run only reads docs/, so a clean result there cannot tell
# "no violations" apart from "rules disabled". This script fails when a linter
# stops reporting its expected rule on the fixture.
set -u

fixture="lint-fixtures/violations.md"
status=0

# expect <name> <pattern> <command...>: command must exit non-zero and print pattern.
expect() {
  name=$1
  pattern=$2
  shift 2
  output=$("$@" 2>&1)
  code=$?
  if [ "$code" -ne 0 ] && printf '%s\n' "$output" | grep -q -- "$pattern"; then
    echo "ok   $name detected $pattern"
  else
    echo "FAIL $name did not report $pattern on $fixture (exit $code)"
    printf '%s\n' "$output"
    status=1
  fi
}

expect typos 'recieve' typos "$fixture"
expect markdownlint 'MD004/ul-style' bunx markdownlint-cli2 "$fixture"
expect textlint-prh 'prh' bunx textlint "$fixture"
expect textlint-preset 'ja-technical-writing/ja-no-mixed-period' bunx textlint "$fixture"

exit "$status"
