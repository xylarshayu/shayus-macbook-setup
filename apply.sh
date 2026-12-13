#!/bin/bash
# Make this Mac match the recorded setup.
#   ./apply.sh --dry-run            show what would change, change nothing
#   ./apply.sh keyboard trackpad    only those sections
#   ./apply.sh --profile work       built-in settings only (see profiles/work.md)
# Says so before any step that needs sudo and asks first. Never restarts anything without asking.

. "$(cd "$(dirname "$0")" && pwd)/lib/engine.sh"
. "$ROOT/lib/items.sh"

MODE="apply"
parse_args "$@"

if [ "$DRY_RUN" -eq 1 ]; then
  echo "Dry run for profile '$PROFILE': nothing will be changed."
else
  echo "Applying profile '$PROFILE'. Steps that need sudo are announced first and ask. Nothing restarts without asking."
fi
run_sections
finish
