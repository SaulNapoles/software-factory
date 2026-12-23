#!/usr/bin/env bash
# PostToolUse(Write|Edit|MultiEdit): run the project's formatter on the touched file when one is available.
# Never blocks: any failure is swallowed.
set -u
. "$(dirname "$0")/lib.sh"

FILE="$(json_get .tool_input.file_path)"
[ -n "$FILE" ] && [ -f "$FILE" ] || exit 0

ROOT="$(project_dir)"
have() { command -v "$1" >/dev/null 2>&1; }
local_bin() { [ -x "$ROOT/node_modules/.bin/$1" ] && printf '%s' "$ROOT/node_modules/.bin/$1"; }

case "$FILE" in
  *.ts|*.tsx|*.js|*.jsx|*.mjs|*.cjs|*.json|*.css|*.scss|*.html|*.vue|*.svelte|*.md|*.mdx|*.yaml|*.yml)
    P="$(local_bin prettier || true)"
    [ -n "$P" ] && "$P" --write "$FILE" >/dev/null 2>&1 ;;
  *.py)
    if have ruff; then ruff format "$FILE" >/dev/null 2>&1
    elif have black; then black -q "$FILE" >/dev/null 2>&1; fi ;;
  *.go)     have gofmt && gofmt -w "$FILE" >/dev/null 2>&1 ;;
  *.rs)     have rustfmt && rustfmt --edition 2021 "$FILE" >/dev/null 2>&1 ;;
  *.dart)   have dart && dart format "$FILE" >/dev/null 2>&1 ;;
  *.kt|*.kts) have ktlint && ktlint -F "$FILE" >/dev/null 2>&1 ;;
  *.swift)  have swiftformat && swiftformat "$FILE" >/dev/null 2>&1 ;;
esac
exit 0
