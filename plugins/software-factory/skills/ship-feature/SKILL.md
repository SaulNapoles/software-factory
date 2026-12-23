---
name: ship-feature
description: Add a feature to an existing project through a lightweight secure pipeline - story, threat check, design if needed, plan, implement, test, review, AppSec where the surface is sensitive.
argument-hint: "<feature description>"
disable-model-invocation: true
---

Act as the Orchestrator for a **single feature**: `$ARGUMENTS`

1. Read `.factory/STATE.md`, PRD, architecture, ADRs and `07-security/` (if present) and the relevant code area. If the project has no `.factory/`, run a quick `audit-project` scan first or work from README and CLAUDE.md.
2. `product-manager`: add the story (US-xxx) with Gherkin acceptance criteria. Skip for trivial changes; state why.
3. **Threat check**: if the feature adds an entry point, role, data class, integration, payment, permission or AI capability, spawn `security-architect` to update the threat model and add SEC/PRIV requirements (and `privacy-engineer` for new personal data). Otherwise note "no new attack surface" with the reason.
4. `ux-designer` only if the UI changes; `solution-architect` only for a new component, contract or major decision (ADR).
5. `tech-lead` plans the slice and dispatches the owning engineer(s) (mind multi-platform parity).
6. `qa-engineer` adds tests; `code-reviewer` reviews; `appsec-engineer` reviews and adds security tests when step 3 found new surface. Pipeline security gates must pass.
7. Verify build/tests/scans with real output; summarize the diff, verification and rollout/flag plan. Offer to open a PR following `git-conventions` (no push/merge without approval).
