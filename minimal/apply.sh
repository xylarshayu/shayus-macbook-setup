#!/bin/bash
# The short version: built-in settings only, no installs, no sudo.
# Same options as ../apply.sh, for example: ./minimal/apply.sh --dry-run
exec "$(cd "$(dirname "$0")/.." && pwd)/apply.sh" --minimal "$@"
