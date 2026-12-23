#!/usr/bin/env bash
# Shared helpers for Software Factory hooks. Source this file; it reads the hook JSON from stdin.
# Never fail the session because of tooling problems: hooks must degrade gracefully.

INPUT="$(cat 2>/dev/null || true)"

# json_get <jq-style path>  e.g. json_get .tool_input.command
json_get() {
  if command -v jq >/dev/null 2>&1; then
    printf '%s' "$INPUT" | jq -r "$1 // empty" 2>/dev/null
  elif command -v python3 >/dev/null 2>&1; then
    printf '%s' "$INPUT" | python3 -c '
import sys, json
path = sys.argv[1].lstrip(".").split(".")
try:
    d = json.load(sys.stdin)
    for p in path:
        d = d[p]
    print(d if isinstance(d, str) else json.dumps(d))
except Exception:
    pass
' "$1"
  fi
}

project_dir() {
  printf '%s' "${CLAUDE_PROJECT_DIR:-$PWD}"
}
