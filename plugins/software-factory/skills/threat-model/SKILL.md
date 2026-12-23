---
name: threat-model
description: Create or update the threat model for the project or a specific feature/change, producing traceable SEC and PRIV requirements for the backlog.
argument-hint: "[feature, component or change; empty = whole system]"
disable-model-invocation: true
---

Target: `$ARGUMENTS` (empty = whole system).

1. Read `04-architecture.md`, ADRs, contracts and the relevant code; if no architecture doc exists, recover a data-flow view from the code first.
2. Spawn `security-architect` to apply `threat-modeling`: DFD with trust boundaries, STRIDE per element, abuse cases, ratings, mitigations → `07-security/threat-model.md` (append a dated section for feature-level models).
3. If personal data flows are involved, spawn `privacy-engineer` in parallel for LINDDUN → `privacy/`.
4. Convert mitigations into SEC-xxx/PRIV-xxx requirements with acceptance criteria, add them to `backlog.md`, and list which tests or reviews will verify each.
5. Report the top 5 risks, new requirements and owners. Do not change code.
