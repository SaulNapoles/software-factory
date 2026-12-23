---
name: release
description: Prepare a secure release - readiness checks, store requirements, signed artifacts with SBOM and provenance, security go/no-go, monitoring and incident readiness - then execute only after explicit approval at gate G3.
argument-hint: "[version] [targets: web,ios,android,desktop,tv,watch] [--team]"
disable-model-invocation: true
---

> **One agent by default.** Do the work yourself in this session. The roles named below are areas to cover, not agents to launch. Launch several only if the arguments include `--team` or the user agrees after you name each agent, what it adds, and that each one spends its own usage. Never swap in general-purpose agents to get around this.
> Skills in backticks are files: read `${CLAUDE_PLUGIN_ROOT}/skills/<name>/SKILL.md` only when a step needs one. Role details: `${CLAUDE_PLUGIN_ROOT}/agents/<name>.md`.

Release: `$ARGUMENTS`

1. Cover what this release needs, skipping what does not apply (with `--team`, spawn those roles):
   - `release-manager`: readiness checklist, **re-verify store/registry requirements on official pages with dates**, versioning, rollout plan.
   - `devsecops-engineer`: pipeline status, security gate results archived, signed artifacts, SBOM, provenance, rollback.
   - `qa-engineer`: release-candidate regression, device matrix.
   - `appsec-engineer`: open findings and retests; `privacy-engineer`: store privacy declarations match real behavior.
   - `secops-engineer`: monitoring and alerts live, IR playbook, SECURITY.md/security.txt, vuln register seeded with this release's SBOM, regulatory reporting readiness if in scope.
   - `tech-writer`: changelog, release notes per locale, runbook, handover.
2. Consolidate the evidence into `07-security/go-no-go.md`. Open Critical/High = no-go unless the human accepts the risk in writing.
3. Compile a **go/no-go report**: evidence for each item in `definition-of-done` → Release, open risks, rollout stages with abort metrics, rollback steps, who monitors.
4. **STOP at Gate G3.** Ask for explicit approval naming what will be published/deployed and where.
5. On approval only: execute the staged rollout (hooks will also ask for confirmation on deploy/publish commands). Watch first-stage metrics and security alerts; report.
6. Record release, approval and outcomes in STATE.md.

Present results and any gate using the `plain-language` approval template, adapted to experience level `${user_config.experience_level}`; respect cost mode `${user_config.cost_mode}` (see orchestrator "Cost control").
