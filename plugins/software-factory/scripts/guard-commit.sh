#!/usr/bin/env bash
# PreToolUse(Bash): on `git commit`, scan what is about to be committed for secrets.
# Runs BEFORE the command, so for `git add … && git commit` or `commit -a` the index is still
# old: in that case the working tree and untracked files are scanned too.
# Built-in patterns always run; gitleaks adds its full rule set when installed.
set -u
. "$(dirname "$0")/lib.sh"

CMD="$(json_get .tool_input.command | tr '\n' ';')"
printf '%s\n' "$CMD" | grep -Eq '(^|[;&|([:space:]])git([[:space:]]+-C[[:space:]]+[^[:space:]]+)?[[:space:]]+commit([[:space:]]|$)' || exit 0

DIR="$(json_get .cwd)"; [ -d "$DIR" ] || DIR="$(project_dir)"
cd "$DIR" 2>/dev/null || exit 0
# Honour `git -C dir` and a leading `cd dir &&`.
T="$(printf '%s\n' "$CMD" | sed -nE 's/^.*git[[:space:]]+-C[[:space:]]+([^[:space:]]+)[[:space:]]+commit.*$/\1/p')"
[ -n "$T" ] || T="$(printf '%s\n' "$CMD" | sed -nE 's/^[[:space:]]*cd[[:space:]]+([^;&|]+[^;&|[:space:]])[[:space:]]*(&&|;).*$/\1/p')"
T="$(printf '%s' "$T" | tr -d "\"'")"
[ -n "$T" ] && [ -d "$T" ] && cd "$T"
ROOT="$(git rev-parse --show-toplevel 2>/dev/null)" || exit 0
cd "$ROOT" || exit 0

block() {
  echo "Blocked by software-factory guard: $1. Remove it from the commit, rotate any real credential, and use env vars / a secret manager. For a verified false positive add a gitleaks:allow comment on that line." >&2
  exit 2
}

WIDE=0
printf '%s\n' "$CMD" | grep -Eq 'git([[:space:]]+-C[[:space:]]+[^[:space:]]+)?[[:space:]]+(add|stage)[[:space:]]|commit[[:space:]]([^;&|]*[[:space:]])?(-[a-z]*a[a-z]*|--all)([[:space:]]|$)' && WIDE=1

names() {
  git -c core.quotepath=off diff --cached --name-only --diff-filter=d
  if [ "$WIDE" = 1 ]; then
    git -c core.quotepath=off diff --name-only --diff-filter=d
    git -c core.quotepath=off ls-files --others --exclude-standard
  fi
}
while IFS= read -r f; do
  [ -n "$f" ] && secret_file "$f" && block "secret-bearing file about to be committed ($f)"
done <<EOS
$(names)
EOS

added() {
  git diff --cached --no-color -U0 | grep '^+' || true
  if [ "$WIDE" = 1 ]; then
    git diff --no-color -U0 | grep '^+' || true
    git ls-files -z --others --exclude-standard | while IFS= read -r -d '' f; do
      # Skip big files (>1 MB) and binaries.
      [ -f "$f" ] && [ "$(wc -c < "$f")" -le 1048576 ] && grep -I '' "$f" 2>/dev/null
    done
  fi
}
KIND="$(added | secret_kind)"
[ -n "$KIND" ] && block "$KIND found in the changes to commit"

if command -v gitleaks >/dev/null 2>&1; then
  OUT="$(added | gitleaks stdin --redact --no-banner --exit-code 42 2>&1)"; RC=$?
  if [ "$RC" -ne 0 ] && [ "$RC" -ne 42 ]; then
    OUT="$(gitleaks protect --staged --redact --no-banner --exit-code 42 2>&1)"; RC=$?
  fi
  if [ "$RC" -eq 42 ]; then
    printf '%s\n' "$OUT" | tail -n 25 >&2
    block "gitleaks found secrets"
  fi
fi
exit 0
