#!/bin/bash
# Compare this Mac with the recorded setup. Changes nothing.
#   ./verify.sh                 every section
#   ./verify.sh keyboard power  only those sections
# Prints, per setting: expected, actual, and OK or DIFF. Exit status 1 when anything differs.

. "$(cd "$(dirname "$0")" && pwd)/lib/engine.sh"
. "$ROOT/lib/items.sh"

MODE="verify"
parse_args "$@"

echo "Checking profile '$PROFILE'. Read-only."
run_sections
finish
