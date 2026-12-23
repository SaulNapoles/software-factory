---
name: audit-project
description: Take over an existing codebase - inventory, architecture recovery, code quality, security (code, dependencies, secrets in history, pipeline, infra), privacy, tests and delivery health, with a prioritized remediation plan and effort estimate.
argument-hint: "[focus areas]"
disable-model-invocation: true
---

Audit the current repository. Focus: `$ARGUMENTS`

1. Ensure `.factory/` exists (`init` steps). Inventory: languages, frameworks and versions (EOL?), platforms, build/test/CI status, size, dependency health, docs, git activity and bus factor.
2. In parallel (read-only unless told otherwise):
   - `solution-architect`: recover architecture, C4 diagrams, tech-debt map → `04-architecture.md`
   - `security-architect`: retroactive security profile and threat model → `07-security/`
   - `appsec-engineer`: secure code review of risky modules, SAST/SCA, **secrets in git history** (gitleaks over full history) → `07-security/appsec/audit.md`
   - `devsecops-engineer`: CI/CD hardening, IaC and cloud config, container images, observability, backups → `reports/devsecops.md`
   - `privacy-engineer` when personal data is processed: data inventory and gaps
   - `qa-engineer`: coverage and quality, flaky areas → `reports/`
   - `code-reviewer` on the riskiest modules
3. Run the build, tests and available scanners yourself and report real output. List what could not be run.
4. Produce `.factory/audit.md`: health scorecard (A–F per area incl. security and privacy), top risks, quick wins (<1 day: e.g. rotate leaked secrets, enable Dependabot, branch protection), 30/60/90-day remediation plan, upgrade paths (EOL runtimes, store target-API deadlines), effort range. In client mode, hand findings to `proposal-writer` for a modernization/security retainer proposal.
5. Do not change code in this workflow. If a live secret is found, tell the user immediately to rotate it.
