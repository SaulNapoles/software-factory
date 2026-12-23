---
name: discover
description: Run only the discovery phase - market research, PRD and UX - for an idea, stopping at gate G1 for approval.
argument-hint: "<idea or brief> [--mode client|personal] [--team]"
disable-model-invocation: true
---

> **One agent by default.** Do the work yourself in this session. The roles named below are areas to cover, not agents to launch. Launch several only if the arguments include `--team` or the user agrees after you name each agent, what it adds, and that each one spends its own usage. Never swap in general-purpose agents to get around this.
> Skills in backticks are files: read `${CLAUDE_PLUGIN_ROOT}/skills/<name>/SKILL.md` only when a step needs one. Role details: `${CLAUDE_PLUGIN_ROOT}/agents/<name>.md`.

Run **Phase 1 only**. Brief: `$ARGUMENTS`

1. Ensure `.factory/` exists (run `init` steps if not) and `00-intake.md` captures goal, users, platforms, constraints, mode, assumptions (ask ≤4 questions only if answers change scope).
2. Cover in order: product (`product-manager` → `02-prd.md`, `backlog.md`), then UX for the main flow (`ux-designer` → `03-ux.md`). Market (`market-analyst` → `01-market.md`) and proposal (`proposal-writer`) only in client mode or if asked. With `--team`, spawn those roles.
3. Reconcile conflicts between market findings and PRD scope; trim the MVP to the riskiest-assumption test.
4. **STOP at Gate G1**: present a one-screen summary — problem, target user, MVP scope, platform matrix, top risks, effort/price range — and ask for approval or changes. Record the decision in STATE.md.

Present results and any gate using the `plain-language` approval template, adapted to experience level `${user_config.experience_level}`; respect cost mode `${user_config.cost_mode}` (see orchestrator "Cost control").
