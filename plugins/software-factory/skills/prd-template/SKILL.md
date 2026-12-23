---
name: prd-template
description: PRD structure with user stories, Gherkin acceptance criteria, NFRs and platform matrix for .factory/02-prd.md. Use when writing or reviewing product requirements.
disable-model-invocation: true
---

# PRD template (`.factory/02-prd.md`)

```markdown
# <Product> — PRD
Version · Date · Owner · Mode (client|personal)

## 1. Problem & opportunity
Who hurts, how much, current alternatives, evidence (link 01-market.md).

## 2. Users & jobs-to-be-done
Personas (2–3 max), top jobs, contexts of use (device, connectivity, accessibility needs).

## 3. Goals, non-goals, success metrics
Goals (outcomes, not features) · Non-goals (explicit) · Metrics: baseline → target → how measured.

## 4. Scope (MoSCoW) and MVP
Must / Should / Could / Won't (this release). MVP = thinnest slice testing the riskiest assumption.

## 5. User stories
### US-001 <title>   [Must] [Platforms: web, iOS]
As a <user> I want <capability> so that <outcome>.
Acceptance criteria:
- Given <context> When <action> Then <observable result>
- Given <error/edge> When <action> Then <behavior>
Notes: analytics events · permissions · content/copy · dependencies

## 6. Non-functional requirements (with numbers)
Performance (p95 latency, startup time) · Availability · Security/privacy · Accessibility (WCAG 2.2 AA) · i18n/l10n · Offline · Compliance · Browser/OS/device support.

## 7. Platform matrix
Feature × platform table, noting platform-specific behavior and store policy impact.

## 8. Assumptions, dependencies, risks, open questions

## 9. Release plan
Milestones, rollout, support model, rollback criteria.
```

Rules: every story has ≥1 testable criterion and an id; no vague words ("fast", "easy", "intuitive") without a number or test; cut scope rather than add filler stories.
