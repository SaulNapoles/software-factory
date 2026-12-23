---
name: market-research
description: Standalone, source-cited market and technology research for a niche, product idea or stack decision, with confidence levels and a recommendation.
argument-hint: "<niche, idea, or question> [--region ...]"
disable-model-invocation: true
---

Research question: `$ARGUMENTS`

1. Define the decision this research supports and the regions/segments in scope. State it in one sentence.
2. Plan separate searches per competitor/option/segment; spawn several `market-analyst` agents in parallel when the question has distinct parts (e.g. competitors, pricing benchmarks, platform/store constraints, technology/talent trends), each writing to `.factory/research/<topic>.md`.
3. Synthesize into one report: key findings with dates, competitor/option matrix, demand and pricing signals, risks/unknowns, a clear recommendation, and a **sources list**. Facts vs inference separated; confidence labeled; ≥2 sources for key claims.
4. Flag stale or conflicting data and what would change the recommendation.
