---
name: retro
description: Post-project or post-release retrospective that records lessons, estimate-vs-actual and factory improvements in .factory/lessons.md.
disable-model-invocation: true
---

1. Read `.factory/STATE.md`, `05-plan.md`, `reviews/`, `incidents/`, `reports/`, `logs/activity.jsonl` and git history for the period.
2. Compute: estimate vs actual per epic (client mode: margin and scope-change history), defects found per phase (where they should have been caught), review/QA loop counts, blocked-time causes, rework hot spots.
3. Write `.factory/lessons.md`: what worked, what hurt, root causes, concrete changes (to agent prompts, skills, templates, checklists, hooks, estimates). Keep it short and specific.
4. Identify modules or scopes worth turning into a reusable **starter kit or module** (see `starter-kits`) — reuse is the main profitability lever. Propose edits to the factory plugin (which file, what change). Do not edit plugin files without user approval.
5. Update STATE.md phase to 7 (operate) with the handover status.
