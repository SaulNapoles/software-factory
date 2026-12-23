---
name: build
description: Run plan and build phases from an approved architecture - tech-lead plan, DevSecOps pipeline first, parallel engineers, AppSec per slice, QA and review loops - up to a verified release candidate.
argument-hint: "[scope: all | slice name | task ids] [--team]"
disable-model-invocation: true
---

> **One agent by default.** Do the work yourself in this session. The roles named below are areas to cover, not agents to launch. Launch several only if the arguments include `--team` or the user agrees after you name each agent, what it adds, and that each one spends its own usage. Never swap in general-purpose agents to get around this.
> Skills in backticks are files: read `${CLAUDE_PLUGIN_ROOT}/skills/<name>/SKILL.md` only when a step needs one. Role details: `${CLAUDE_PLUGIN_ROOT}/agents/<name>.md`.

Run **Phases 3–5**. Scope: `$ARGUMENTS` (default: all).

1. Require G1 and G2 approved in `.factory/STATE.md`; otherwise stop and say which gate is missing.
2. Write a short `05-plan.md` of vertical slices, with the pipeline and its security gates in the first one, and build the walking skeleton. Then build **one slice at a time in this session**, with its tests. With `--team`: `tech-lead` plans and dispatches engineers in parallel (`isolation: "worktree"` for overlapping files), and `qa-engineer` writes `06-test-plan.md` and tests.
3. After each slice: tests, types and build green, commit, and tell the user to run `/clear` before the next one. Offer one `code-reviewer` for slices with auth, saved data, payments or permissions. Max 3 attempts per defect, then ask the user.
4. When all must-have stories and SEC/PRIV requirements are done: one full pass of the main flows and `security-checklist`. If the security profile requires it, prepare the pentest RoE and ask the human to approve before spawning `penetration-tester` against staging. Resolve Critical/High findings.
5. Verify evidence yourself: build, lint, tests and security scans pass (real output). List anything **UNVERIFIED LOCALLY** and the CI job that covers it.
6. Report: release-candidate status, test and security summary (open findings by severity), open risks, next step `/software-factory:release`. Do not release.

Present results and any gate using the `plain-language` approval template, adapted to experience level `${user_config.experience_level}`; respect cost mode `${user_config.cost_mode}` (see orchestrator "Cost control").
