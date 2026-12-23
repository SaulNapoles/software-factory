#!/usr/bin/env bash
# SubagentStop: append one JSON line per finished subagent to .factory/logs/activity.jsonl (if the project uses .factory/).
set -u
. "$(dirname "$0")/lib.sh"

DIR="$(project_dir)/.factory"
[ -d "$DIR" ] || exit 0
mkdir -p "$DIR/logs" 2>/dev/null || exit 0

AGENT="$(json_get .agent_type)"
[ -n "$AGENT" ] || AGENT="$(json_get .subagent_type)"
[ -n "$AGENT" ] || exit 0   # internal helpers have no type; logging them only adds noise
TS="$(date -u +%Y-%m-%dT%H:%M:%SZ)"

printf '{"ts":"%s","event":"subagent_stop","agent":"%s"}\n' "$TS" "$AGENT" >> "$DIR/logs/activity.jsonl" 2>/dev/null
exit 0
