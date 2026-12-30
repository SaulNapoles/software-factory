#!/usr/bin/env bash
# PreToolUse(Bash, tersa run/run_batch): on `git commit`, scan what is about to be committed for secrets.
# Runs BEFORE the command, so for `git add … && git commit` or `commit -a` the index is still
# old: in that case the working tree and untracked files are scanned too.
# Built-in patterns always run; gitleaks adds its full rule set when installed.
set -u
. "$(dirname "$0")/lib.sh"

CMDS="$(shell_commands)"
COMMIT="(^|[;&|([:space:]])${GIT}[[:space:]]+commit([;&|)[:space:]]|\$)"
printf '%s\n' "$CMDS" | grep -Eq "$COMMIT" || exit 0

block() {
  echo "Blocked by software-factory guard: $1. Remove it from the commit, rotate any real credential, and use env vars / a secret manager. For a verified false positive add a gitleaks:allow comment on that line." >&2
  exit 2
}

WIDE=0
printf '%s\n' "$CMDS" | grep -Eq "${GIT}[[:space:]]+(add|stage)[[:space:]]|commit[[:space:]]([^;&|]*[[:space:]])?(-[a-z]*a[a-z]*|--all)([[:space:]]|\$)" && WIDE=1

names() {
  git -c core.quotepath=off diff --cached --name-only --diff-filter=d
  if [ "$WIDE" = 1 ]; then
    git -c core.quotepath=off diff --name-only --diff-filter=d
    git -c core.quotepath=off ls-files --others --exclude-standard
  fi
}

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

# scan <dir>: check what a commit made in that repository would include.
scan() {
  local root f KIND OUT RC
  root="$(git -C "$1" rev-parse --show-toplevel 2>/dev/null)" || return 0
  cd "$root" || return 0
  while IFS= read -r f; do
    [ -n "$f" ] && secret_file "$f" && block "secret-bearing file about to be committed ($f)"
  done <<EOS
$(names)
EOS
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
}

# resolve <base> <dir as written>: absolute path, or nothing when it does not exist.
resolve() {
  local d; d="$(printf '%s' "$2" | tr -d "\"'")"
  # shellcheck disable=SC2088  # literal ~ typed in the command
  case "$d" in '~'|'~/'*) d="$HOME${d#\~}" ;; '$HOME'*) d="$HOME${d#\$HOME}" ;; esac
  (cd "$1" 2>/dev/null && cd -- "$d" 2>/dev/null && pwd)
}

# Each command may commit in its own repository: honour `git -C dir` and a leading `cd dir`.
# A batch may or may not keep the `cd` of an earlier command, so both places are checked.
BASE="$(shell_cwd)"; KEPT=""
while IFS= read -r c; do
  here="$BASE"; prev="$KEPT"
  T="$(printf '%s\n' "$c" | sed -nE 's/^[[:space:]]*cd[[:space:]]+([^;&|]*[^;&|[:space:]])[[:space:]]*((&&|;).*)?$/\1/p')"
  if [ -n "$T" ]; then
    D="$(resolve "$BASE" "$T")"; [ -n "$D" ] && here="$D"
    [ -n "$prev" ] && prev="$(resolve "$prev" "$T")"
    KEPT="${prev:-$here}"
  fi
  while IFS= read -r g; do
    [ -n "$g" ] || continue
    T="$(printf '%s\n' "$g" | sed -nE "s/^.*${GIT}[[:space:]]+-C[[:space:]]+(${_VAL}).*\$/\6/p")"
    for from in "$here" "$prev"; do
      [ -n "$from" ] || continue
      D="$from"; [ -n "$T" ] && D="$(resolve "$from" "$T")"
      scan "${D:-$from}"
    done
  done <<EOG
$(printf '%s\n' "$c" | grep -Eo "$COMMIT")
EOG
done <<EOC
$CMDS
EOC
exit 0
