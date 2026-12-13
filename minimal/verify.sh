#!/bin/bash
# Check the short version. Read-only.
exec "$(cd "$(dirname "$0")/.." && pwd)/verify.sh" --minimal "$@"
