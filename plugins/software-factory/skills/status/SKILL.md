---
name: status
description: Show the current factory project status - phase, gates, task table, open risks and next action - from .factory/STATE.md.
disable-model-invocation: true
---

Read `.factory/STATE.md` (and `.factory/logs/activity.jsonl` tail if present). If missing, say the project is not initialized and suggest `/software-factory:init`.

Reply with, in under 15 lines: current phase and next gate with status; tasks done/in-progress/blocked counts and the blocked ones with reasons; top 3 open risks; last 3 agent activities; the single recommended next action. Do not modify files.
