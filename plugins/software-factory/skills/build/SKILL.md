---
name: build
description: Run plan and build phases from an approved architecture - tech-lead plan, DevSecOps pipeline first, parallel engineers, AppSec per slice, QA and review loops - up to a verified release candidate.
argument-hint: "[scope: all | slice name | task ids]"
disable-model-invocation: true
---

Act as the Orchestrator for **Phases 3–5**. Scope: `$ARGUMENTS` (default: all).

1. Require G1 and G2 approved in `.factory/STATE.md`; otherwise stop and say which gate is missing.
2. Spawn `tech-lead` with the paths of PRD, UX, architecture, ADRs and `07-security/requirements.md`. It scaffolds the repo, has `devsecops-engineer` set up the pipeline with security gates in the first slice, builds the walking skeleton, writes `05-plan.md` and dispatches engineers (parallel lanes, `isolation: "worktree"` for overlapping files). Concurrently spawn `qa-engineer` for `06-test-plan.md` and automated tests.
3. After each slice: `code-reviewer`, plus `appsec-engineer` when the slice touches auth, data, input handling, payments, permissions, new dependencies or AI features. Fix loop through the owning engineer (max 3 loops per defect, then ask the user).
4. When all must-have stories and SEC/PRIV requirements are done: `qa-engineer` full pass + `appsec-engineer` final pass. If the security profile requires it, prepare the pentest RoE and ask the human to approve before spawning `penetration-tester` against staging. Resolve Critical/High findings.
5. Verify evidence yourself: build, lint, tests and security scans pass (real output). List anything **UNVERIFIED LOCALLY** and the CI job that covers it.
6. Report: release-candidate status, test and security summary (open findings by severity), open risks, next step `/software-factory:release`. Do not release.

Present results and any gate using the `plain-language` approval template, adapted to experience level `${user_config.experience_level}`; respect cost mode `${user_config.cost_mode}` (see orchestrator "Cost control").
