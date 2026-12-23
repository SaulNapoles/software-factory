---
name: architect
description: Run only the architecture phase - stack selection, architecture, threat model, security requirements, DevSecOps pipeline and privacy assessment - from an approved PRD, stopping at gate G2.
argument-hint: "[constraints or preferences]"
disable-model-invocation: true
---

Act as the Orchestrator for **Phase 2 only**. Extra constraints: `$ARGUMENTS`

1. Require `.factory/02-prd.md` (G1 approved). If absent, tell the user to run `/software-factory:discover` first. If `07-security/profile.md` is missing, spawn `security-architect` for it first.
2. Spawn in parallel: `solution-architect` (→ `04-architecture.md`, `adr/`), `security-architect` (→ `07-security/threat-model.md`, `requirements.md`), `devsecops-engineer` (environments, CI/CD security gates, IaC, infra cost), `privacy-engineer` when personal data is processed, and `database-engineer` when data-heavy.
3. After the architecture draft exists, have `security-architect` do the design review (`design-review.md`) and the architect resolve conflicts in ADRs.
4. Make the architect justify each stack with ≥2 alternatives and current-version/support evidence (`stack-selection` skill).
5. **STOP at Gate G2**: stacks per platform, key ADRs, top threats with mitigations, security gate policy, infra cost estimate, first spike. Record approval in STATE.md.

Present results and any gate using the `plain-language` approval template, adapted to experience level `${user_config.experience_level}`; respect cost mode `${user_config.cost_mode}` (see orchestrator "Cost control").
