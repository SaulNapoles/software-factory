#!/usr/bin/env bash
# PreToolUse(Bash): when Claude runs `git commit`, scan the staged changes for secrets with gitleaks.
# Blocks the commit on findings. If gitleaks is not installed, does nothing (the CI gate still applies).
set -u
. "$(dirname "$0")/lib.sh"

CMD="$(json_get .tool_input.command)"
echo "$CMD" | grep -Eq '(^|[;&|[:space:]])git([[:space:]]+-C[[:space:]]+[^[:space:]]+)?[[:space:]]+commit([[:space:]]|$)' || exit 0
command -v gitleaks >/dev/null 2>&1 || exit 0

ROOT="$(project_dir)"
cd "$ROOT" 2>/dev/null || exit 0
git rev-parse --is-inside-work-tree >/dev/null 2>&1 || exit 0

# gitleaks >= 8.19: `gitleaks git --pre-commit --staged`; older: `gitleaks protect --staged`.
OUT="$(gitleaks git --pre-commit --staged --redact --no-banner --exit-code 42 2>&1)"; RC=$?
if [ "$RC" -ne 0 ] && [ "$RC" -ne 42 ]; then
  OUT="$(gitleaks protect --staged --redact --no-banner --exit-code 42 2>&1)"; RC=$?
fi

if [ "$RC" -eq 42 ]; then
  echo "Blocked by software-factory guard: gitleaks found secrets in staged changes. Remove them, rotate any real credential, and use env vars / a secret manager." >&2
  printf '%s\n' "$OUT" | tail -n 25 >&2
  exit 2
fi
exit 0
