#!/usr/bin/env bash
# PreToolUse(Write|Edit|MultiEdit): block writing secrets or secret-bearing files into the repo.
set -u
. "$(dirname "$0")/lib.sh"

FILE="$(json_get .tool_input.file_path)"
BODY="$(json_get .tool_input.content)"
[ -n "$BODY" ] || BODY="$(json_get .tool_input.new_string)"

block() {
  echo "Blocked by software-factory guard: $1. Use environment variables / a secret manager and commit only .env.example." >&2
  exit 2
}

base="$(basename -- "${FILE:-}")"
case "$base" in
  .env.example|.env.sample|.env.template|.env.dist) ;;
  .env|.env.*) block "writing a real .env file ($base)" ;;
  *.pem|*.p12|*.pfx|*.jks|*.keystore|id_rsa|id_ed25519|*.mobileprovision) block "writing a key/certificate file ($base)" ;;
esac

[ -n "$BODY" ] || exit 0

printf '%s' "$BODY" | grep -Eq 'AKIA[0-9A-Z]{16}' && block "AWS access key pattern in content"
printf '%s' "$BODY" | grep -Eq -- '-----BEGIN ([A-Z]+ )?PRIVATE KEY-----' && block "private key material in content"
printf '%s' "$BODY" | grep -Eq 'gh[pousr]_[A-Za-z0-9]{36,}' && block "GitHub token pattern in content"
printf '%s' "$BODY" | grep -Eq 'xox[baprs]-[A-Za-z0-9-]{10,}' && block "Slack token pattern in content"
printf '%s' "$BODY" | grep -Eq '(sk|rk)_live_[0-9a-zA-Z]{20,}' && block "Stripe live key pattern in content"
printf '%s' "$BODY" | grep -Eq 'sk-ant-[A-Za-z0-9_-]{20,}' && block "Anthropic API key pattern in content"
printf '%s' "$BODY" | grep -Eq 'AIza[0-9A-Za-z_-]{35}' && block "Google API key pattern in content"
printf '%s' "$BODY" | grep -Eq 'npm_[A-Za-z0-9]{36}' && block "npm token pattern in content"

exit 0
