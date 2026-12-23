---
name: security-audit
description: Run a full security assessment of the current project - profile, threat model, AppSec code review, secrets in history, dependency and IaC scans, pipeline hardening, privacy, optional authorized pentest - with a prioritized findings report.
argument-hint: "[scope or focus] [--pentest]"
disable-model-invocation: true
---

Security assessment. Scope: `$ARGUMENTS`

1. Ensure `.factory/` exists (`init` steps). Inventory what's available locally: gitleaks, semgrep, osv-scanner, trivy, checkov, hadolint, zap. List missing tools and use what exists (don't install without asking).
2. `security-architect`: security profile and threat model (create or refresh) → `07-security/`.
3. In parallel: `appsec-engineer` (secure code review prioritized by the threat model, SAST/SCA triage, **secrets across full git history**) · `devsecops-engineer` (CI/CD hardening, IaC/cloud config, containers, branch protection, supply chain) · `privacy-engineer` if personal data is processed.
4. With `--pentest`: `penetration-tester` writes `pentest/roe.md` (local/staging only). **Ask the human to approve the RoE before any active test.** Then test and report.
5. `security-architect` consolidates into `07-security/assessment-<date>.md`: executive summary, scorecard against the target ASVS/MASVS level, findings by severity with owners and SLAs, quick wins, 30/60/90-day plan. Seed `ops/vuln-register.md`.
6. Do not change code. If a live secret is found, tell the user immediately to rotate it. In client mode, offer `proposal-writer` for a remediation/security-retainer quote.
