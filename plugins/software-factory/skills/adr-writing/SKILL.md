---
name: adr-writing
description: Template and rules for Architecture Decision Records (ADRs) in .factory/adr/. Use whenever a significant technical decision is made or changed.
disable-model-invocation: true
---

# ADR writing

One decision per file: `.factory/adr/NNNN-short-title.md` (zero-padded, never renumber; supersede instead of editing history).

```markdown
# NNNN. <Decision title>
Date: YYYY-MM-DD   Status: proposed | accepted | superseded by NNNN | deprecated
Deciders: <role/person>

## Context
Forces at play: requirements, constraints, quality attributes (with numbers), deadlines, team skills.

## Options considered
1. <Option A> — pros / cons
2. <Option B> — pros / cons
3. <Option C> — pros / cons

## Decision
We choose <X> because <the 2–3 reasons that decided it>.

## Consequences
Positive · Negative/costs · Risks and mitigations · What becomes harder later.

## Revisit when
<Concrete trigger: e.g. >50k MAU, vendor pricing change, team grows past N, a store policy change.>

## Evidence
<Links with dates: benchmarks, docs, market data, spike results.>
```

Rules: record rejected options (future-you will ask), cite dated sources for market claims, keep to one page, link ADRs from `04-architecture.md`.
