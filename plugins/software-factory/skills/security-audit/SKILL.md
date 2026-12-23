---
name: security-audit
description: Security assessment sized to the real attack surface. One agent by default; --team for Standard/High profiles, --pentest for an authorized pentest.
argument-hint: "[scope or focus] [--team] [--pentest]"
disable-model-invocation: true
---

> **One agent by default.** Do the work yourself in this session. The roles named below are areas to cover, not agents to launch. Launch several only if the arguments include `--team` or the user agrees after you name each agent, what it adds, and that each one spends its own usage. Never swap in general-purpose agents to get around this.
> Skills in backticks are files: read `${CLAUDE_PLUGIN_ROOT}/skills/<name>/SKILL.md` only when a step needs one. Role details: `${CLAUDE_PLUGIN_ROOT}/agents/<name>.md`.

Security assessment. Scope: `$ARGUMENTS`

1. Inventory attack surface (entry points, data, accounts, payments, third parties) and the scanners already installed (gitleaks, semgrep, osv-scanner, trivy, checkov, hadolint, zap). Use what exists; do not install without asking.
2. State the target level from `secure-sdlc` (Basic, Standard, High) and why. With no server, accounts, payments or uploads, stay at Basic: dependencies, secrets, headers and validation of stored data.
3. In one pass: short threat list, secure review of the exposed code with `security-checklist`, scanner triage, **secrets across full git history**, and pipeline or infrastructure if they exist.
4. With `--pentest`: write `pentest/roe.md` first (local/staging only) and **get the human's approval before any active test**.
5. Write one report, `.factory/07-security/assessment-<date>.md`: scope, findings by severity with evidence, fix and owner, quick wins, what was not tested.
6. Do not change code. If a live secret is found, tell the user immediately to rotate it.

**With `--team`:** for Standard or High only: `security-architect` (threat model, consolidation), `appsec-engineer` (code), and when they apply `devsecops-engineer`, `privacy-engineer`, `penetration-tester`.
