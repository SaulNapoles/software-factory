#!/usr/bin/env bash
# Shared helpers for Software Factory hooks. Source this file; it reads the hook JSON from stdin.
# Must run on macOS's bash 3.2 and BSD tools.

INPUT="$(cat 2>/dev/null || true)"

have_json() { command -v jq >/dev/null 2>&1 || command -v python3 >/dev/null 2>&1; }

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

# secret_kind: reads text on stdin, prints the kind of the first secret found (nothing if clean).
# Lines carrying "gitleaks:allow" are ignored, same convention as gitleaks.
secret_kind() {
  local text; text="$(grep -v 'gitleaks:allow' || true)"
  _hit() { printf '%s\n' "$text" | grep -Eq -- "$1"; }
  if   _hit 'AKIA[0-9A-Z]{16}'; then echo "AWS access key"
  elif _hit '-----BEGIN ([A-Z]+ )*PRIVATE KEY-----'; then echo "private key"
  elif _hit 'gh[pousr]_[A-Za-z0-9]{36,}|github_pat_[A-Za-z0-9_]{50,}'; then echo "GitHub token"
  elif _hit 'xox[baprs]-[A-Za-z0-9-]{10,}'; then echo "Slack token"
  elif _hit '(sk|rk)_live_[0-9a-zA-Z]{20,}'; then echo "Stripe live key"
  elif _hit 'sk-ant-[A-Za-z0-9_-]{20,}'; then echo "Anthropic API key"
  elif _hit 'sb_secret_[A-Za-z0-9_-]{20,}'; then echo "Supabase secret key"
  elif _hit 'AIza[0-9A-Za-z_-]{35}'; then echo "Google API key"
  elif _hit 'npm_[A-Za-z0-9]{36}'; then echo "npm token"
  fi
}

# secret_file <path>: true when the file name itself is secret-bearing.
secret_file() {
  case "$(basename -- "${1:-}")" in
    .env.example|.env.sample|.env.template|.env.dist) return 1 ;;
    .env|.env.*|*.pem|*.p12|*.pfx|*.jks|*.keystore|id_rsa|id_ed25519|*.mobileprovision) return 0 ;;
  esac
  return 1
}
