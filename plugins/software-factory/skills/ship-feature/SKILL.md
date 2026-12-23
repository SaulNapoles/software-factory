---
name: ship-feature
description: Add one feature to an existing project - scope, build, test, verify. One agent by default; --team for large or sensitive features.
argument-hint: "<feature description> [--team]"
disable-model-invocation: true
---

> **One agent by default.** Do the work yourself in this session. The roles named below are areas to cover, not agents to launch. Launch several only if the arguments include `--team` or the user agrees after you name each agent, what it adds, and that each one spends its own usage. Never swap in general-purpose agents to get around this.
> Skills in backticks are files: read `${CLAUDE_PLUGIN_ROOT}/skills/<name>/SKILL.md` only when a step needs one. Role details: `${CLAUDE_PLUGIN_ROOT}/agents/<name>.md`.

Deliver a **single feature**: `$ARGUMENTS`

1. Read `CLAUDE.md`, `.factory/STATE.md` if present, and only the code the feature touches. Do not launch an audit first.
2. **Agree the scope:** 3 to 7 testable acceptance criteria and what is out of scope. If the request already has them, use them and do not ask again. Ask only when an answer changes what gets built.
3. **Threat check, in one line:** does it add an entry point, role, personal data, integration, payment, permission or AI capability? If not, write "no new attack surface" and move on. If so, apply `security-checklist` to that surface and tell the user a specialist review (`appsec-engineer`) is worth its cost.
4. Implement in small steps with tests for each criterion, following the project's conventions.
5. **Verify with real output:** tests, types, build, and a check of the actual behavior (browser at phone size for UI).
6. **Independent review:** offer one `code-reviewer` on the diff. Recommend it for money, saved data, auth or large diffs; recommend skipping it for the rest.
7. Summarize: criteria met, how each was checked, what was not verified. Offer the commit and PR following `git-conventions`; no push or merge without approval.

**With `--team`:** `tech-lead` plans and dispatches only the engineers that the platforms need, then `qa-engineer` and `code-reviewer`; add `ux-designer`, `solution-architect`, `security-architect` or `privacy-engineer` only when this feature needs that decision.
