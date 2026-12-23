#!/usr/bin/env bash
# SessionStart: if the project has a .factory/ workspace, re-inject its state so the
# orchestrator can resume (also fires after /compact and on resume).
set -u
. "$(dirname "$0")/lib.sh"

DIR="$(project_dir)/.factory"
[ -f "$DIR/STATE.md" ] || exit 0

echo "## Software Factory — project state (from .factory/STATE.md)"
head -n 60 "$DIR/STATE.md"
echo
echo "Resume protocol: read the artifacts listed above before acting; continue from the current phase; do not skip human gates."
exit 0
