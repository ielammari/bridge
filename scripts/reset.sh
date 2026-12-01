#!/usr/bin/env bash
# Starts the demo as start.sh does, on an emptied database reloaded with the
# example data, dated from today.
set -euo pipefail
BRIDGE_DEMO_RESET=true exec "$(dirname "$0")/start.sh" "$@"
