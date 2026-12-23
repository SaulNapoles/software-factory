---
name: threat-modeling
description: Lightweight, repeatable threat modeling - data-flow diagram, trust boundaries, STRIDE for security and LINDDUN for privacy, abuse cases, risk rating and traceable mitigations (SEC-xxx). Use at architecture time and whenever a change adds attack surface.
disable-model-invocation: true
---

# Threat modeling

Answer four questions (Threat Modeling Manifesto): **What are we building? What can go wrong? What are we going to do about it? Did we do a good job?** Time-box: 1–2 hours of agent work for Standard profile; revisit on change.

## 1. Model the system
Mermaid data-flow diagram with external entities, processes, data stores, data flows and **trust boundaries** (internet ↔ edge, app ↔ DB, tenant ↔ tenant, device ↔ cloud, CI ↔ production, app ↔ LLM provider). List assets (data, credentials, money, reputation, availability) and entry points.

## 2. Find threats
- **STRIDE** per element: Spoofing, Tampering, Repudiation, Information disclosure, Denial of service, Elevation of privilege.
- **LINDDUN** for personal data flows (with privacy-engineer).
- Always consider: broken access control/IDOR and tenant isolation; account takeover (reset, MFA, session); injection; SSRF; insecure file handling; secrets and key management; supply chain and CI/CD compromise; admin/back-office paths; third-party integrations and webhooks (signature validation, replay); mobile local storage and deep links; desktop IPC/update channel; IoT provisioning/OTA; **LLM**: prompt injection (direct and via retrieved content), excessive tool agency, data leakage, insecure output handling; abuse of business logic (coupons, refunds, rate limits).
- Write **abuse cases** next to user stories: "As an attacker I want to … so that …".

## 3. Rate and decide
Likelihood × impact (High/Med/Low) with one-line rationale; for each threat choose **mitigate / eliminate / transfer / accept** (accept only with a human-approved exception).

## 4. Trace
```
| ID | Element | STRIDE/LINDDUN | Threat | L | I | Risk | Mitigation | Requirement | Owner | Verified by |
| T-01 | API /orders | E | user reads another tenant's orders (IDOR) | H | H | High | object-level authZ middleware + tenant scoping in queries | SEC-004 | backend-engineer | authZ matrix test, pentest |
```
Each mitigation becomes a **SEC-xxx** requirement with acceptance criteria in `07-security/requirements.md` and a backlog task.

## 5. Validate
Mitigations verified by tests, AppSec review or pentest; residual risks listed in `go-no-go.md`. Re-open the model when entry points, roles, data classes, integrations or platforms change.
