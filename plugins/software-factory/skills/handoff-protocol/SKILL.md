---
name: handoff-protocol
description: How factory agents share state and hand work to each other - the .factory/ workspace layout, STATE.md format, brief and report templates, gates. Use whenever coordinating multiple agents or resuming a factory project.
disable-model-invocation: true
---

# Handoff protocol

Agents have separate contexts. Anything that must survive a handoff lives in files under `.factory/` in the **project root**. Pass **paths**, not pasted content.

## Workspace layout
```
.factory/
  STATE.md            # single source of truth: phase, gates, tasks, decisions, risks
  00-intake.md        # goal, users, platforms, constraints, mode, assumptions
  01-market.md        # market-analyst
  02-prd.md           # product-manager (stories US-001…)
  backlog.md
  03-ux.md  design/   # ux-designer (tokens, prototypes)
  04-architecture.md  adr/NNNN-*.md   # solution-architect
  05-plan.md          # tech-lead task DAG
  06-test-plan.md  reports/           # qa-engineer
  07-security/        # security guild
    profile.md  threat-model.md  requirements.md (SEC-xxx)  design-review.md   # security-architect
    exceptions.md  go-no-go.md                                                 # security-architect
    appsec/<slice>.md                                                          # appsec-engineer
    privacy/ (data-inventory, dpia, store-declarations, PRIV-xxx)              # privacy-engineer
    pentest/ (roe.md, report-<date>.md)                                        # penetration-tester
    ops/ (vuln-register, monitoring, ir-playbook, disclosure)                  # secops-engineer
  08-release.md       # release-manager
  proposal/           # proposal-writer (client mode)
  reviews/  incidents/  logs/activity.jsonl
  lessons.md          # retro output, reused by future projects
```
Add `.factory/logs/` to `.gitignore`; commit the rest (it is the project's living documentation).

## STATE.md format
```
# Project: <name>   Mode: client|personal   Updated: <date>
Phase: <0-7 name>     Next gate: G1|G2|G3 (status: pending|approved <date>)
Security profile: ASVS L1|L2|L3 (+MASVS) · regulations: <…> · open findings: C<n> H<n> M<n> L<n>
## Tasks
| id | task | owner | status | artifact/PR | notes |
## Decisions (link ADRs)
## Open risks / questions
## Assumptions
```

## Brief template (orchestrator/tech-lead → agent)
```
TASK <id>: <one-line goal>
CONTEXT: <file paths to read first>
CONTRACTS: <API/schema/interface paths>
ACCEPTANCE: <story ids + criteria>
CONSTRAINTS: <stack, versions, perf/a11y/security limits, files you may/may not touch>
DEFINITION OF DONE: see definition-of-done skill + <extras>
OUTPUT: <paths to write>; reply ≤250 words
```

## Report template (agent → caller)
```
STATUS: done | blocked | needs-decision
SUMMARY: <≤150 words>
ARTIFACTS: <paths, PR/branch>
EVIDENCE: <commands run + real results; list anything UNVERIFIED LOCALLY>
NEEDS: <role – reason> (optional)
RISKS: <…>
NEXT: <recommended next step>
```

## Gates (human approval)
- **G1** after PRD/scope (+ security profile) · **G2** after stack + architecture + threat model · **G3** before any production deploy, store submission, package publish or spend.
- Also human-approved: pentest rules of engagement, risk acceptances (`07-security/exceptions.md`), any security-incident decision that is destructive or customer-visible.
Record approvals in STATE.md with date and what exactly was approved.
