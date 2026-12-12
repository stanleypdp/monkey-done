#!/bin/sh
# monkey-done: prints the monkey puppet when Claude Code or Codex finishes a turn.
# Turn it off for one shell with:  export MONKEY_DONE=off
[ "${MONKEY_DONE:-on}" = "off" ] && exit 0
cat >/dev/null 2>&1   # drain the hook's JSON input
DIR="$(cd "$(dirname "$0")/.." && pwd)"
cat "$DIR/assets/monkey.json"
