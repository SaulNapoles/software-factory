---
name: estimate-proposal
description: Client mode - turn a client brief into a quick scoped estimate and proposal with options, risks and a price range, grounded in market research.
argument-hint: "<client brief> [--region MX|US|EU|LATAM] [--currency USD|MXN]"
disable-model-invocation: true
---

Client brief: `$ARGUMENTS`. Mode = client.

1. Ensure `.factory/` exists (`init` steps) and write `00-intake.md` (client, goal, platforms, constraints, deadline, budget signal, decision-maker, integrations, compliance).
2. In parallel: `market-analyst` (competitors, going rates for comparable services in the client's region with dated sources, platform/store constraints) and `product-manager` (rough PRD: epics, MVP, platform matrix, assumptions).
3. Check `starter-kits` first: a matching kit lowers the estimate and risk — say so in the proposal. Then `solution-architect` produces a **sizing-level** architecture (stacks per platform, major risks, infra costs, spikes needed) — not the full G2 deliverable.
4. `proposal-writer` builds `proposal/proposal.md`, `estimate.md` (three-point per epic and role, contingency stated), `sow.md` with 2–3 commercial options, milestones, change control, warranty and exclusions (`proposal-template`).
5. Present to the user: summary, price range per option, assumptions to confirm with the client, items for a lawyer/accountant. Do not send anything to the client.
