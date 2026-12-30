#!/usr/bin/env bash
# PreToolUse(Bash, tersa run/run_batch): deny catastrophic commands, ask before release/production-affecting ones.
# Safety net, not a sandbox: a determined command can still evade pattern matching.
set -uf   # -f: never expand globs from the inspected command
. "$(dirname "$0")/lib.sh"

RAW="$(shell_commands)"
[ -n "$RAW" ] || exit 0

deny() { echo "Blocked by software-factory guard: $1" >&2; exit 2; }
# Reasons are fixed strings without quotes, so the JSON needs no jq.
ASK=""
ask() { [ -n "$ASK" ] || ASK="$1"; }

# Blank commit/PR messages (when they hold no $ or backtick) so prose is not read as commands,
# and quoted git -c/-C values (they may hold spaces),
# then drop quotes so "$HOME" and $HOME look the same.
SQ="'"
CMD="$(printf '%s' "$RAW" | tr '\n' ';' \
  | sed -E "s/(-[a-z]*m|--message|--title|--body|--notes)([ =]+)(\"[^\"\$\`]*\"|${SQ}[^$SQ]*$SQ)/\1 MSG/g" \
  | sed -E -e ':a' -e "s/(git[[:space:]]([^;&|]*[[:space:]])?-[cC][[:space:]]+)[^[:space:]\"$SQ]*(\"[^\"!\$\`]*\"|${SQ}[^$SQ!]*$SQ)/\1VALUE/" -e 'ta' \
  | tr -d "\"$SQ")"
has()  { printf '%s\n' "$CMD" | grep -Eq -- "$1"; }
hasi() { printf '%s\n' "$CMD" | grep -Eiq -- "$1"; }
W='(^|[;&|([:space:]])'   # start of a word/command
E='([;&|)[:space:]]|$)'   # end of a word

# --- Hard denies -----------------------------------------------------------
has "${W}(mkfs(\.[a-z0-9]+)?[[:space:]]|dd[[:space:]].*of=/dev/(sd|nvme|disk|rdisk|hd))" && deny "disk-destroying command"
has ':\(\)[[:space:]]*\{[[:space:]]*:[[:space:]]*\|[[:space:]]*:' && deny "fork bomb"
has 'chmod[[:space:]]+(-R|--recursive)[[:space:]]+0?777' && deny "chmod -R 777"
# Any later stage of the pipe counts. python3 -m json.tool, node -e … only read data, so they pass.
PIPED='(curl|wget)[^|;]*(\|[^|;]+)*\|[[:space:]]*(sudo([[:space:]]+-[a-z]+)*[[:space:]]+)?([^[:space:]|;]*/)?(env[[:space:]]+)?([^[:space:]|;]*/)?'
hasi "${PIPED}(python[0-9.]*|node|perl|ruby|php|osascript)([[:space:]]+-([[:space:]]|\$)|[[:space:]]*([;&|)]|\$))" && deny "piping a remote script into an interpreter; download, inspect, then run"
hasi "${PIPED}(ba|z|da|k|fi)?sh${E}" && deny "piping a remote script into a shell; download, inspect, then run"
hasi '(ba|z)?sh[[:space:]]+(-c[[:space:]]+)?[<$]\((curl|wget)' && deny "running a remote script; download, inspect, then run"
hasi "${W}(psql|mysql|mariadb|sqlcmd|docker|supabase)[[:space:]].*drop[[:space:]]+(database|schema)" && deny "DROP DATABASE/SCHEMA"

# Whole-target patterns for a recursive delete: root, home (any spelling) and its main folders,
# system folders, bare wildcard, cwd or a parent, and the repository's own .git.
HOMEDIR='(~|\$\{?HOME\}?|/(Users|home)/[^/]+)'
CWD='(\$\{?PWD\}?|\$\(pwd\))'
DANGER='^(/+\*?|~/?\*?|\$\{?HOME\}?/?\*?|\*|(\.\.?/)*\.\.?/?\*?|/(Users|home)(/[^/]+)?/?\*?|/(etc|usr|var|bin|sbin|lib|opt|root|System|Library|Applications)/?\*?'
DANGER="$DANGER|$CWD/?\*?|(\./|$CWD/)?\.git/?\*?"
DANGER="$DANGER|$HOMEDIR/(Documents|Desktop|Downloads|Library|Pictures|Movies|Music|Videos|(Documents/)?Projects|\.ssh|\.aws|\.gnupg|\.config|\.claude)/?\*?)\$"

current_branch() {
  git -C "$(shell_cwd)" symbolic-ref --short -q HEAD 2>/dev/null || true
}

while IFS= read -r seg; do
  # Cheap filter: most segments (e.g. the text of a heredoc) need none of the checks below.
  case "$seg" in *rm*|*push*|*find*|*map*|*scan*|*nuclei*|*nikto*|*hydra*|*medusa*|*fuzz*|*ffuf*|*buster*|*dirb*|*zap*|*msf*|*commix*) ;; *) continue ;; esac
  # --- rm -----------------------------------------------------------------
  if printf '%s\n' "$seg" | grep -Eq '(^|[[:space:](])rm[[:space:]]'; then
    args="$(printf '%s\n' "$seg" | sed -E 's/^(.*[[:space:](])?rm[[:space:]]+//')"
    if printf ' %s ' "$args" | grep -Eq '[[:space:]](-[a-zA-Z]*[rR][a-zA-Z]*|--recursive)[[:space:]]'; then
      for a in $(set -f; printf '%s ' $args); do
        printf '%s\n' "$a" | grep -Eq "$DANGER" && deny "recursive delete of root, home, a main home folder, system, .git or the current directory"
      done
    fi
  fi
  # --- find … -delete / -exec rm without any filter ------------------------
  if printf '%s\n' "$seg" | grep -Eq '(^|[[:space:](])find[[:space:]](.*[[:space:]])?(-delete|-exec(dir)?[[:space:]]+(sudo[[:space:]]+)?([^[:space:]]*/)?rm)([[:space:]]|$)' \
     && ! printf '%s\n' "$seg" | grep -Eq '[[:space:]]-(i?name|i?path|i?wholename|i?regex|empty|size|[acm]time|[acm]min|newer[a-zA-Z]*|user|group|perm|inum)[[:space:]]'; then
    start=0
    for a in $(printf '%s\n' "$seg" | sed -E 's/^(.*[[:space:](])?find[[:space:]]+//'); do
      case "$a" in
        -[HLPEXdsx]) ;;
        -*|'('|'\('|'!') [ "$start" = 0 ] && deny "unfiltered find delete in the current directory"; break ;;
        *) start=1; printf '%s\n' "$a" | grep -Eq "$DANGER" && deny "unfiltered find delete of root, home, system or the current directory" ;;
      esac
    done
  fi
  # --- git push -----------------------------------------------------------
  if printf '%s\n' "$seg" | grep -Eq "(^|[[:space:](])${GIT}[[:space:]]+push([[:space:]]|\$)"; then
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
