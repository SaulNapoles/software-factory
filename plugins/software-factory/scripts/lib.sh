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

# shell_commands: the command(s) a shell tool is about to run, one per line (inner newlines become ";").
# Reads .tool_input.command (Bash, tersa run) or .tool_input.commands[] (tersa run_batch).
shell_commands() {
  if command -v jq >/dev/null 2>&1; then
    printf '%s' "$INPUT" | jq -r '.tool_input | [.command, .commands] | flatten | .[] | strings | split("\n") | join(";")' 2>/dev/null
  elif command -v python3 >/dev/null 2>&1; then
    printf '%s' "$INPUT" | python3 -c '
import sys, json
try:
    t = json.load(sys.stdin)["tool_input"]
    many = t.get("commands") or []
    for c in [t.get("command")] + (many if isinstance(many, list) else [many]):
        if isinstance(c, str):
            print(c.replace("\n", ";"))
except Exception:
    pass
'
  fi
}

# shell_cwd: where the command starts. A tool-level cwd (tersa) wins over the session one.
shell_cwd() {
  local base own
  base="$(json_get .cwd)"; [ -d "$base" ] || base="$(project_dir)"
  own="$(json_get .tool_input.cwd)"
  case "$own" in ''|/*) ;; *) own="$base/$own" ;; esac
  if [ -n "$own" ] && [ -d "$own" ]; then printf '%s' "$own"; else printf '%s' "$base"; fi
}

# git followed by any global options (-c k=v, -C dir, --no-pager…). Append the subcommand.
# Groups: 5 in total, so the next one in a sed expression is \6.
_VAL="([^[:space:]\"']|\"[^\"]*\"|'[^']*')+"
# shellcheck disable=SC2034  # used by the guards that source this file
GIT="git([[:space:]]+(-[cC][[:space:]]+$_VAL|--(git-dir|work-tree|namespace)[[:space:]]+$_VAL|--?[^[:space:]]+))*"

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
  elif _hit 'sk-(proj|svcacct|admin)-[A-Za-z0-9_-]{20,}|sk-[A-Za-z0-9]{20}T3BlbkFJ[A-Za-z0-9]{20}'; then echo "OpenAI API key"
  elif _hit 'whsec_[A-Za-z0-9+/]{24,}'; then echo "webhook signing secret"
  elif _hit 'SG\.[A-Za-z0-9_-]{22}\.[A-Za-z0-9_-]{43}'; then echo "SendGrid API key"
  elif _hit '(^|[^0-9A-Za-z])[0-9]{8,10}:AA[A-Za-z0-9_-]{33}'; then echo "Telegram bot token"
  # JWT whose payload holds "service_role" (base64 at its three alignments). The anon key is public.
  elif _hit 'eyJ[A-Za-z0-9_-]+\.[A-Za-z0-9_-]*(c2VydmljZV9yb2xl|NlcnZpY2Vfcm9sZ|zZXJ2aWNlX3JvbG)[A-Za-z0-9_-]*\.[A-Za-z0-9_-]+'; then echo "Supabase service_role key"
  elif printf '%s\n' "$text" | _db_url; then echo "database URL with password"
  elif _hit 'sb_secret_[A-Za-z0-9_-]{20,}'; then echo "Supabase secret key"
  elif _hit 'AIza[0-9A-Za-z_-]{35}'; then echo "Google API key"
  elif _hit 'npm_[A-Za-z0-9]{36}'; then echo "npm token"
  fi
}

# _db_url: true when stdin has a connection string with a real-looking password for a remote host.
# Variables, placeholders, example domains and hosts without a dot (localhost, compose services) are fine.
_db_url() {
  grep -Eio '(postgres(ql)?|mysql|mariadb|mongodb(\+srv)?|rediss?|amqps?)(\+[a-z0-9]+)?://[^:/@[:space:]]*:[^]@/[:space:]$<{[*%][^@/[:space:]]*@[a-z0-9-]+(\.[a-z0-9-]+)+' \
    | grep -Eivq ':(password|passwd|pass|pwd|secret|postgres|root|changeme|x+|your[a-z_-]*)@|@(127\.|0\.0\.0\.0|([^@]*\.)?example\.(com|org|net)$)'
}

# secret_file <path>: true when the file name itself is secret-bearing.
secret_file() {
  case "$(basename -- "${1:-}")" in
    .env.example|.env.sample|.env.template|.env.dist|.dev.vars.example|*.example.json|*.sample.json) return 1 ;;
    .env|.env.*|.dev.vars|.dev.vars.*|service-account*.json|service_account*.json|serviceAccount*.json|*.p8|*.pem|*.p12|*.pfx|*.jks|*.keystore|id_rsa|id_ed25519|*.mobileprovision) return 0 ;;
  esac
  return 1
}
