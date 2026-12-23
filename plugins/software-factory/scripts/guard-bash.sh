#!/usr/bin/env bash
# PreToolUse(Bash): deny catastrophic commands, ask for confirmation on release/production-affecting ones.
set -u
. "$(dirname "$0")/lib.sh"

CMD="$(json_get .tool_input.command)"
[ -n "$CMD" ] || exit 0

deny() {
  echo "Blocked by software-factory guard: $1" >&2
  exit 2
}

ask() {
  # Ask the human instead of silently running a production-affecting command.
  if command -v jq >/dev/null 2>&1; then
    jq -n --arg r "software-factory guard: $1. Confirm this is an approved release/production action." \
      '{hookSpecificOutput:{hookEventName:"PreToolUse",permissionDecision:"ask",permissionDecisionReason:$r}}'
  fi
  exit 0
}

# --- Hard denies -----------------------------------------------------------
echo "$CMD" | grep -Eq 'rm[[:space:]]+(-[a-zA-Z]*r[a-zA-Z]*f|-[a-zA-Z]*f[a-zA-Z]*r)[a-zA-Z]*[[:space:]]+(/|~|\$HOME|/\*|\*)([[:space:]]|$)' && deny "recursive delete of root/home/wildcard"
echo "$CMD" | grep -Eq '(^|[;&|[:space:]])(mkfs(\.[a-z0-9]+)?|dd[[:space:]]+if=.*of=/dev/)' && deny "disk-destroying command"
echo "$CMD" | grep -Eq ':\(\)[[:space:]]*\{[[:space:]]*:\|:&' && deny "fork bomb"
echo "$CMD" | grep -Eq 'chmod[[:space:]]+-R[[:space:]]+0?777' && deny "chmod -R 777"
echo "$CMD" | grep -Eiq '(curl|wget)[^|;]*\|[[:space:]]*(sudo[[:space:]]+)?(ba)?sh' && deny "piping remote script into a shell; download, inspect, then run"
echo "$CMD" | grep -Eiq 'git[[:space:]]+push[^;&|]*(--force([^-]|$)|[[:space:]]-f([[:space:]]|$))[^;&|]*(main|master)' && deny "force-push to main/master"
echo "$CMD" | grep -Eiq 'drop[[:space:]]+database' && deny "DROP DATABASE"

# --- Ask-before (production / publishing) ------------------------------------
echo "$CMD" | grep -Eq '(^|[;&|[:space:]])(npm|pnpm|yarn)[[:space:]]+publish' && ask "package publish"
echo "$CMD" | grep -Eq '(^|[;&|[:space:]])terraform[[:space:]]+(apply|destroy)|(^|[;&|[:space:]])tofu[[:space:]]+(apply|destroy)|pulumi[[:space:]]+(up|destroy)' && ask "infrastructure apply/destroy"
echo "$CMD" | grep -Eq 'kubectl[[:space:]]+(apply|delete|rollout)' && ask "Kubernetes change"
echo "$CMD" | grep -Eq 'fastlane[[:space:]]+[a-z_:]*(release|deploy|production|submit|upload_to)|eas[[:space:]]+submit|gh[[:space:]]+release[[:space:]]+create|firebase[[:space:]]+deploy|vercel[[:space:]].*--prod|wrangler[[:space:]]+(deploy|publish)|flyctl[[:space:]]+deploy|fly[[:space:]]+deploy' && ask "deploy/store submission"
echo "$CMD" | grep -Eq 'git[[:space:]]+push[^;&|]*[[:space:]](origin[[:space:]]+)?(main|master)([[:space:]]|$)' && ask "direct push to main/master"

# --- Ask-before (offensive security tooling) ------------------------------------
# Active scanning/exploitation needs an approved rules-of-engagement (.factory/07-security/pentest/roe.md).
if echo "$CMD" | grep -Eq '(^|[;&|[:space:]/])(nmap|masscan|sqlmap|nuclei|nikto|hydra|medusa|wfuzz|ffuf|gobuster|dirb|feroxbuster|zap-baseline\.py|zap-full-scan\.py|zap-api-scan\.py|msfconsole|wpscan|commix)([[:space:]]|$)'; then
  if echo "$CMD" | grep -Eq '(localhost|127\.0\.0\.1|0\.0\.0\.0|\[::1\]|host\.docker\.internal)'; then :; else
    ask "offensive security tool against a non-local target; confirm it is in the approved pentest scope (RoE) and not production or third-party"
  fi
fi

exit 0
