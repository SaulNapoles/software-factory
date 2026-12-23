---
name: threat-model
description: Create or update the threat model for the project or a specific feature/change, producing traceable SEC and PRIV requirements for the backlog.
argument-hint: "[feature, component or change; empty = whole system]"
disable-model-invocation: true
---

> **One agent by default.** Do the work yourself in this session. The roles named below are areas to cover, not agents to launch. Launch several only if the arguments include `--team` or the user agrees after you name each agent, what it adds, and that each one spends its own usage. Never swap in general-purpose agents to get around this.
> Skills in backticks are files: read `${CLAUDE_PLUGIN_ROOT}/skills/<name>/SKILL.md` only when a step needs one. Role details: `${CLAUDE_PLUGIN_ROOT}/agents/<name>.md`.

Target: `$ARGUMENTS` (empty = whole system).

1. Read `04-architecture.md`, ADRs and contracts if they exist; otherwise recover the data flow from the code.
2. Apply `threat-modeling`: trust boundaries, STRIDE per element, abuse cases, ratings, mitigations → `07-security/threat-model.md` (append a dated section for feature-level models). Add LINDDUN only if personal data flows are involved → `privacy/`.
3. Convert mitigations into SEC-xxx/PRIV-xxx requirements with acceptance criteria in `backlog.md`, each with the test or review that verifies it.
4. Report the top 5 risks and new requirements. Do not change code.
