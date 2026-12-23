---
name: discover
description: Run only the discovery phase - market research, PRD and UX - for an idea, stopping at gate G1 for approval.
argument-hint: "<idea or brief> [--mode client|personal]"
disable-model-invocation: true
---

Act as the Orchestrator for **Phase 1 only**. Brief: `$ARGUMENTS`

1. Ensure `.factory/` exists (run `init` steps if not) and `00-intake.md` captures goal, users, platforms, constraints, mode, assumptions (ask ≤4 questions only if answers change scope).
2. Spawn in parallel: `market-analyst` (→ `01-market.md`) and `product-manager` (→ `02-prd.md`, `backlog.md`). Then `ux-designer` (→ `03-ux.md`). In client mode also `proposal-writer`.
3. Reconcile conflicts between market findings and PRD scope; trim the MVP to the riskiest-assumption test.
4. **STOP at Gate G1**: present a one-screen summary — problem, target user, MVP scope, platform matrix, top risks, effort/price range — and ask for approval or changes. Record the decision in STATE.md.

Present results and any gate using the `plain-language` approval template, adapted to experience level `${user_config.experience_level}`; respect cost mode `${user_config.cost_mode}` (see orchestrator "Cost control").
