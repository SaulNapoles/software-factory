---
name: architect
description: Run only the architecture phase - stack selection, architecture, threat model, security requirements, DevSecOps pipeline and privacy assessment - from an approved PRD, stopping at gate G2.
argument-hint: "[constraints or preferences] [--team]"
disable-model-invocation: true
---

> **One agent by default.** Do the work yourself in this session. The roles named below are areas to cover, not agents to launch. Launch several only if the arguments include `--team` or the user agrees after you name each agent, what it adds, and that each one spends its own usage. Never swap in general-purpose agents to get around this.
> Skills in backticks are files: read `${CLAUDE_PLUGIN_ROOT}/skills/<name>/SKILL.md` only when a step needs one. Role details: `${CLAUDE_PLUGIN_ROOT}/agents/<name>.md`.

Run **Phase 2 only**. Extra constraints: `$ARGUMENTS`

1. Require `.factory/02-prd.md` (G1 approved). If absent, tell the user to run `/software-factory:discover` first. If `07-security/profile.md` is missing, write it first from `secure-sdlc`.
2. Cover, as far as the project needs each (with `--team`, spawn those roles): `solution-architect` (→ `04-architecture.md`, `adr/`), `security-architect` (→ `07-security/threat-model.md`, `requirements.md`), `devsecops-engineer` (environments, CI/CD security gates, IaC, infra cost), `privacy-engineer` when personal data is processed, and `database-engineer` when data-heavy.
3. Check the draft against the threat model and record conflicts and decisions in ADRs.
4. Justify each stack with ≥2 alternatives and current-version/support evidence (`stack-selection` skill).
5. **STOP at Gate G2**: stacks per platform, key ADRs, top threats with mitigations, security gate policy, infra cost estimate, first spike. Record approval in STATE.md.

Present results and any gate using the `plain-language` approval template, adapted to experience level `${user_config.experience_level}`; respect cost mode `${user_config.cost_mode}` (see orchestrator "Cost control").
