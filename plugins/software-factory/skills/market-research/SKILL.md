---
name: market-research
description: Standalone, source-cited market and technology research for a niche, product idea or stack decision, with confidence levels and a recommendation.
argument-hint: "<niche, idea, or question> [--region ...] [--team]"
disable-model-invocation: true
---

> **One agent by default.** Do the work yourself in this session. The roles named below are areas to cover, not agents to launch. Launch several only if the arguments include `--team` or the user agrees after you name each agent, what it adds, and that each one spends its own usage. Never swap in general-purpose agents to get around this.
> Skills in backticks are files: read `${CLAUDE_PLUGIN_ROOT}/skills/<name>/SKILL.md` only when a step needs one. Role details: `${CLAUDE_PLUGIN_ROOT}/agents/<name>.md`.

Research question: `$ARGUMENTS`

1. State in one sentence the decision this supports, and the regions or segments in scope.
2. Search per competitor, option or segment, in this session. With `--team`, split distinct parts among `market-analyst` agents.
3. One report in `.factory/research/<topic>.md`: dated findings, competitor/option matrix, demand and pricing signals, risks, a clear recommendation and a **sources list**. Separate facts from inference; at least 2 sources for key claims.
4. Flag stale or conflicting data and what would change the recommendation.
