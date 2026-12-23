---
name: proposal-template
description: Structure and pricing guidance for client software proposals, estimates and SOWs (three-point estimating, commercial options, change control). Use in client mode when quoting or scoping paid work.
disable-model-invocation: true
---

# Proposal, estimate and SOW

Not legal or tax advice: contracts, IP clauses, data-protection terms and local invoicing/tax (e.g. CFDI/IVA in Mexico, VAT elsewhere) need a lawyer/accountant.

## Proposal outline
1. Executive summary (their problem, outcome, timeline, investment range)
2. Understanding of the need and success criteria
3. Proposed solution and platforms (plain language), what is **not** included
4. Approach and team (factory roles map to deliverables), working agreement, communication cadence
5. Timeline: phases, milestones, client dependencies and review windows
6. Investment: options table + payment schedule tied to accepted milestones
7. Assumptions, risks and mitigations
8. Warranty (bug-fix window), support/maintenance tiers, hosting/third-party costs passed through
9. Change control: how new requests are estimated, approved and scheduled
10. Next steps and validity date

## Estimating
- Bottom-up from the backlog (`.factory/backlog.md`), per epic and role: **O / M / P** (optimistic, most likely, pessimistic); expected = (O + 4M + P) / 6; report the range, not a false-precision number.
- Add explicit lines for: discovery/design, QA, security, DevOps, project coordination, store review cycles, client feedback rounds, documentation/handover.
- Contingency 15–30% depending on unknowns; state it. Cap unknown-heavy items with a paid discovery spike.
- Platforms multiply cost: each extra platform adds design, QA, release and store work even with shared code.

## Commercial options
| Option | Best when | Risk sits with |
|---|---|---|
| Fixed price per milestone | scope is clear, client wants certainty | provider (mitigate with tight scope + change control) |
| Time & materials with cap | scope will evolve | client (mitigate with cap + weekly burn report) |
| Monthly retainer / dedicated capacity | ongoing product work | balanced |
| Paid discovery then quote | high uncertainty | low for both |

Price on outcome and risk transferred, with market benchmarks as a sanity check (see `docs/market-analysis.md` for dated rate ranges). Avoid pricing purely as "hours saved by AI": buyers compare against agency rates and judge delivery quality, methodology and accountability.

## Guardrails
Never promise dates/prices the plan cannot support. Show assumptions beside every number. Put acceptance criteria on every milestone.
