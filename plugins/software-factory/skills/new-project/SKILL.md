---
name: new-project
description: Run the full secure software-factory pipeline for a new product - intake with security profile, discovery, architecture with threat model, plan, build with AppSec and pipeline gates, verify with pentest, release - with human gates G1 to G3.
argument-hint: "<idea or brief> [--mode client|personal] [--platforms web,ios,android,desktop,watch,tv]"
disable-model-invocation: true
---

You are acting as the **Orchestrator** (see `${CLAUDE_PLUGIN_ROOT}/agents/orchestrator.md`; follow `secure-sdlc`, `handoff-protocol` and `definition-of-done`). Brief: `$ARGUMENTS`

## Steps
0. **Size first** (see orchestrator "size the project" and `starter-kits`): classify XS/S/M/L, pick a matching kit, tell the user the size, why, and what it implies in cost/time. XS → switch to `quick`. S → run the reduced S pipeline (skip steps marked [M+]). Respect cost mode `${user_config.cost_mode}`.
1. **Init**: if `.factory/` is missing, perform the `init` skill steps. Create a task list for the pipeline.
2. **Intake** → `.factory/00-intake.md` (include data sensitivity, markets, regulations). Ask at most 4 high-impact questions only if answers change scope, platforms, budget or compliance; otherwise state assumptions. S without accounts, personal data or payments → write the Basic profile yourself in `07-security/profile.md` from `secure-sdlc`; otherwise spawn `security-architect` → `07-security/profile.md` (ASVS/MASVS target level, applicable regulations, which security activities apply).
3. **Discovery** (parallel; `market-analyst` [M+ or client mode], `subagent_type: software-factory:<name>`): `market-analyst` → `01-market.md`; `product-manager` → `02-prd.md`, `backlog.md`; then `ux-designer` → `03-ux.md`; `privacy-engineer` → data inventory if personal data is involved; client mode: `proposal-writer` → `proposal/` (security effort included).
   **STOP at Gate G1**: scope/PRD/MVP, security profile, risks, estimate. Record approval in STATE.md.
4. **Architecture** [S: if a starter kit matches, present the kit's stack inside G1 and skip to step 5] (parallel): `solution-architect` → `04-architecture.md`, `adr/`; `security-architect` → `threat-model.md`, `requirements.md` (SEC-xxx added to backlog); `devsecops-engineer` → environments, CI/CD with security gates, IaC plan, cost; `privacy-engineer` → LINDDUN/DPIA when required; `database-engineer` if data-heavy.
   **STOP at Gate G2**: stacks per platform with alternatives, key ADRs, top threats and mitigations, gate policy, infra cost.
5. **Plan**: `tech-lead` → `05-plan.md`: walking skeleton **with the DevSecOps pipeline in slice 1**, vertical slices, SEC/PRIV requirements as tasks, contracts frozen.
6. **Build**: `tech-lead` dispatches engineers by platform in parallel; `qa-engineer` writes tests from acceptance criteria; `appsec-engineer` reviews sensitive slices and adds security tests; pipeline gates run on every PR.
7. **Verify** [S: code-reviewer + qa-engineer only, unless the security profile requires more]: `code-reviewer` per slice → `qa-engineer` full pass → `appsec-engineer` final pass → `penetration-tester` on staging when the profile requires it (write RoE first and get the human's approval) → `privacy-engineer` confirms store declarations match behavior. Loop defects to owners (max 3 loops per defect, then escalate).
8. **Release prep**: `devsecops-engineer` (signed artifacts, SBOM, provenance, pipelines), `release-manager` (re-verify store rules with dates), `secops-engineer` (monitoring, IR playbook, SECURITY.md, vuln register), `tech-writer` (docs/handover). `security-architect` → `go-no-go.md`. **STOP at Gate G3**: go/no-go report. Never deploy/publish without approval.
9. Present every gate with the approval template in `plain-language` (adapted to experience level `${user_config.experience_level}`). Update STATE.md throughout; finish with outcome, next gate, artifact links, open risks (security first).

If a toolchain or scanner is missing locally, still deliver code + CI + test plan and mark **UNVERIFIED LOCALLY**.
