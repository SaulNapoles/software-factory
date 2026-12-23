#!/usr/bin/env bash
# PreToolUse(Agent): each request may launch a few factory agents; past the limit, ask the user.
# Every agent has its own context and spends its own usage, so the cost must be a decision.
# Limit per request: 1, or 3 with cost_mode "calidad". SOFTWARE_FACTORY_MAX_AGENTS overrides it.
set -u
. "$(dirname "$0")/lib.sh"

AGENT="$(json_get .tool_input.subagent_type | tr -cd 'a-z:-')"
case "$AGENT" in software-factory:*) ;; *) exit 0 ;; esac

LIMIT=1
[ "${CLAUDE_PLUGIN_OPTION_COST_MODE:-}" = "calidad" ] && LIMIT=3
case "${SOFTWARE_FACTORY_MAX_AGENTS:-}" in ''|*[!0-9]*) ;; *) LIMIT="$SOFTWARE_FACTORY_MAX_AGENTS" ;; esac

DIR="${CLAUDE_PLUGIN_DATA:-${TMPDIR:-/tmp}/software-factory}/agents"
mkdir -p "$DIR" 2>/dev/null
KEY="$(printf '%s_%s' "$(json_get .session_id)" "$(json_get .prompt_id)" | tr -cd 'A-Za-z0-9_-')"
find "$DIR" -type f -mtime +2 -delete 2>/dev/null
# One appended line per launch: safe when several agents start at the same time.
echo "$AGENT" >> "$DIR/$KEY" 2>/dev/null
N="$(wc -l < "$DIR/$KEY" 2>/dev/null | tr -cd '0-9')"

# If the count cannot be kept, ask instead of letting everything through.
if [ -z "$N" ] || [ "$N" -gt "$LIMIT" ]; then
  printf '{"hookSpecificOutput":{"hookEventName":"PreToolUse","permissionDecision":"ask","permissionDecisionReason":"software-factory: agente %s de esta solicitud (%s). El limite sin preguntar es %s. Cada agente gasta uso aparte. Si lo rechazas, el trabajo sigue en esta sesion."}}\n' "${N:-extra}" "${AGENT#software-factory:}" "$LIMIT"
fi
exit 0
