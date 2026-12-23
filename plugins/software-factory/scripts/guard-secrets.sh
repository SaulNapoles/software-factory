#!/usr/bin/env bash
# PreToolUse(Write|Edit|NotebookEdit): block writing secrets or secret-bearing files into the repo.
set -u
. "$(dirname "$0")/lib.sh"

FILE="$(json_get .tool_input.file_path)"
BODY="$(json_get .tool_input.content)"
[ -n "$BODY" ] || BODY="$(json_get .tool_input.new_string)"
[ -n "$BODY" ] || BODY="$(json_get .tool_input.new_source)"

block() {
  echo "Blocked by software-factory guard: $1. Use environment variables / a secret manager and commit only .env.example." >&2
  exit 2
}

secret_file "$FILE" && block "writing a secret-bearing file ($(basename -- "$FILE"))"
[ -n "$BODY" ] || exit 0
KIND="$(printf '%s\n' "$BODY" | secret_kind)"
[ -n "$KIND" ] && block "$KIND in content"
exit 0
