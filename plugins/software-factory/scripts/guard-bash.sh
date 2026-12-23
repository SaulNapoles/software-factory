#!/usr/bin/env bash
# PreToolUse(Bash): deny catastrophic commands, ask before release/production-affecting ones.
# Safety net, not a sandbox: a determined command can still evade pattern matching.
set -uf   # -f: never expand globs from the inspected command
. "$(dirname "$0")/lib.sh"

RAW="$(json_get .tool_input.command)"
[ -n "$RAW" ] || exit 0

deny() { echo "Blocked by software-factory guard: $1" >&2; exit 2; }
# Reasons are fixed strings without quotes, so the JSON needs no jq.
ASK=""
ask() { [ -n "$ASK" ] || ASK="$1"; }

# Blank commit/PR messages (when they hold no $ or backtick) so prose is not read as commands,
# then drop quotes so "$HOME" and $HOME look the same.
SQ="'"
CMD="$(printf '%s' "$RAW" | tr '\n' ';' \
  | sed -E "s/(-[a-z]*m|--message|--title|--body|--notes)([ =]+)(\"[^\"\$\`]*\"|$SQ[^$SQ]*$SQ)/\1 MSG/g" \
  | tr -d "\"$SQ")"
has()  { printf '%s\n' "$CMD" | grep -Eq -- "$1"; }
hasi() { printf '%s\n' "$CMD" | grep -Eiq -- "$1"; }
W='(^|[;&|([:space:]])'   # start of a word/command
E='([;&|)[:space:]]|$)'   # end of a word

# --- Hard denies -----------------------------------------------------------
has "${W}(mkfs(\.[a-z0-9]+)?[[:space:]]|dd[[:space:]].*of=/dev/(sd|nvme|disk|rdisk|hd))" && deny "disk-destroying command"
has ':\(\)[[:space:]]*\{[[:space:]]*:[[:space:]]*\|[[:space:]]*:' && deny "fork bomb"
has 'chmod[[:space:]]+(-R|--recursive)[[:space:]]+0?777' && deny "chmod -R 777"
hasi "(curl|wget)[^|;]*\|[[:space:]]*(sudo[[:space:]]+)?(ba|z|da)?sh${E}" && deny "piping a remote script into a shell; download, inspect, then run"
hasi '(ba|z)?sh[[:space:]]+(-c[[:space:]]+)?[<$]\((curl|wget)' && deny "running a remote script; download, inspect, then run"
hasi "${W}(psql|mysql|mariadb|sqlcmd|docker|supabase)[[:space:]].*drop[[:space:]]+(database|schema)" && deny "DROP DATABASE/SCHEMA"

# Whole-target patterns for a recursive delete: root, home (any spelling), system folders, bare wildcard, cwd.
DANGER='^(/+\*?|~/?\*?|\$\{?HOME\}?/?\*?|\*|\.\.?/?\*?|/(Users|home)(/[^/]+)?/?\*?|/(etc|usr|var|bin|sbin|lib|opt|root|System|Library|Applications)/?\*?)$'

current_branch() {
  local d; d="$(json_get .cwd)"; [ -d "$d" ] || d="$(project_dir)"
  git -C "$d" symbolic-ref --short -q HEAD 2>/dev/null || true
}

while IFS= read -r seg; do
  # --- rm -----------------------------------------------------------------
  if printf '%s\n' "$seg" | grep -Eq '(^|[[:space:](])rm[[:space:]]'; then
    args="$(printf '%s\n' "$seg" | sed -E 's/^(.*[[:space:](])?rm[[:space:]]+//')"
    if printf ' %s ' "$args" | grep -Eq '[[:space:]](-[a-zA-Z]*[rR][a-zA-Z]*|--recursive)[[:space:]]'; then
      for a in $(set -f; printf '%s ' $args); do
        printf '%s\n' "$a" | grep -Eq "$DANGER" && deny "recursive delete of root/home/system/current directory"
      done
    fi
  fi
  # --- git push -----------------------------------------------------------
  if printf '%s\n' "$seg" | grep -Eq '(^|[[:space:](])git[[:space:]]+(-C[[:space:]]+[^[:space:]]+[[:space:]]+)?push([[:space:]]|$)'; then
    args=" $(printf '%s\n' "$seg" | sed -E 's/^.*[[:space:]]push([[:space:]]+|$)//') "
    pos=0; main=0; force=0
    for a in $(set -f; printf '%s ' $args); do
      case "$a" in
        --force|--mirror) force=1 ;;
        --force-with-lease*) ask "force-with-lease push rewrites remote history" ;;
        --*) ;;
        -*f*) force=1 ;;
        -*) ;;
        *) pos=$((pos+1))
           case "$a" in +*) force=1 ;; esac
           case "$a" in main|master|+main|+master|*:main|*:master|*/main|*/master) main=1 ;; esac ;;
      esac
    done
    if [ "$pos" -lt 2 ]; then case "$(current_branch)" in main|master) main=1 ;; esac; fi
    [ "$main" = 1 ] && [ "$force" = 1 ] && deny "force-push to main/master"
    [ "$main" = 1 ] && ask "direct push to main/master"
  fi
  # --- offensive tooling: needs an approved RoE unless every target is local --
  if printf '%s\n' "$seg" | grep -Eq '(^|[[:space:]/])(nmap|masscan|sqlmap|nuclei|nikto|hydra|medusa|wfuzz|ffuf|gobuster|dirb|feroxbuster|zap-baseline\.py|zap-full-scan\.py|zap-api-scan\.py|msfconsole|wpscan|commix)([[:space:]]|$)'; then
    s="$(printf '%s\n' "$seg" | sed -E 's/[[:space:]]#.*$//; s/zap-[a-z-]*\.py//g; s/ghcr\.io[^[:space:]]*//g')"
    rest="$(printf '%s\n' "$s" | sed -E 's/(localhost|127\.0\.0\.1|0\.0\.0\.0|\[::1\]|host\.docker\.internal)//g')"
    if [ "$s" = "$rest" ] || printf '%s\n' "$rest" | grep -Eq '[A-Za-z0-9-]+\.[A-Za-z0-9]{1,}'; then
      ask "offensive security tool that may reach a non-local target; confirm it is in the approved pentest scope (RoE)"
    fi
  fi
done <<EOS
$(printf '%s\n' "$CMD" | tr ';&|' '\n\n\n')
EOS

# --- Ask-before (production / publishing) ------------------------------------
has "${W}((npm|pnpm|yarn|bun|cargo|poetry|uv)[[:space:]]+publish|twine[[:space:]]+upload|(dart|flutter)[[:space:]]+pub[[:space:]]+publish|gem[[:space:]]+push|docker[[:space:]]+push)" && ask "package or image publish"
has "${W}((terraform|tofu)[[:space:]].*(apply|destroy)|pulumi[[:space:]]+(up|destroy))" && ask "infrastructure apply/destroy"
has 'kubectl[[:space:]].*(apply|delete|rollout|scale)' && ask "Kubernetes change"
has "${W}helm[[:space:]]+(install|upgrade|uninstall)" && ask "Helm change"
has 'fastlane[[:space:]]+[a-z_: ]*(release|deploy|production|submit|upload_to)|eas[[:space:]]+(submit|update)|firebase[[:space:]].*deploy|(vercel|netlify)[[:space:]].*--prod|wrangler[[:space:]]+([a-z0-9]+[[:space:]]+)?(deploy|publish|delete)|(flyctl|fly)[[:space:]]+deploy|railway[[:space:]]+up' && ask "deploy/store submission"
has 'wrangler[[:space:]]+d1[[:space:]].*--remote|supabase[[:space:]]+(db[[:space:]]+push|functions[[:space:]]+deploy|secrets[[:space:]]+set)|supabase[[:space:]]+db[[:space:]]+reset[[:space:]].*(--linked|--db-url)|prisma[[:space:]]+migrate[[:space:]]+(deploy|reset)' && ask "change to a remote database or backend"
has "${W}gh[[:space:]]+(release[[:space:]]+create|pr[[:space:]]+merge|repo[[:space:]]+(delete|edit|archive|rename)|secret[[:space:]]+(set|delete))" && ask "GitHub release/merge/repository change"

if [ -n "$ASK" ]; then
  printf '{"hookSpecificOutput":{"hookEventName":"PreToolUse","permissionDecision":"ask","permissionDecisionReason":"software-factory guard: %s. Confirm this is an approved action."}}\n' "$ASK"
fi
exit 0
