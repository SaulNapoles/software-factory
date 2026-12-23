---
name: devsecops-pipeline
description: Concrete DevSecOps pipeline - security gates per stage, recommended open-source tools (gitleaks, semgrep, osv-scanner, trivy, checkov, ZAP, syft, cosign), supply-chain controls (SBOM, signing, SLSA provenance), CI hardening and gate policy, with starter templates. Use when building or reviewing CI/CD security.
disable-model-invocation: true
---

# DevSecOps pipeline

Starter files (copy and adapt): `${CLAUDE_PLUGIN_ROOT}/templates/devsecops/` — `.github/workflows/security.yml`, `.pre-commit-config.yaml`, `.github/dependabot.yml`, `SECURITY.md`, `.gitleaks.toml`. **Re-check tool versions and action SHAs before pinning.**

## Stages and gates
| Stage | Checks | Tools (open-source defaults) | Gate |
|---|---|---|---|
| Developer machine | secrets, formatting, lint | pre-commit + gitleaks; the plugin hook also scans staged changes on `git commit` | block commit on verified secret |
| Pull request | secrets (diff), SAST, SCA + licenses, IaC, Dockerfile lint, unit/integration tests | gitleaks, semgrep (or CodeQL), osv-scanner / npm audit / pip-audit, trivy fs, checkov/tfsec, hadolint | block on Critical/High per policy |
| Main / build | container image scan, SBOM, integration + E2E smoke | trivy image / grype, syft (CycloneDX/SPDX) | block on Critical with fix available |
| Staging | DAST baseline + API scan, authZ matrix tests | OWASP ZAP baseline/API scan, Schemathesis, nuclei (safe templates) | block on High confirmed |
| Release | sign artifacts and images, attach provenance and SBOM, verify before deploy | cosign (keyless Sigstore), SLSA GitHub generator / artifact attestations | deploy requires valid signature |
| Production | runtime monitoring, CVE watch on released SBOMs, WAF | logging/alerting stack, Dependency-Track or OSV for SBOM monitoring | alerts → secops-engineer |

Mobile: MobSF static scan of APK/IPA in CI, signing keys in isolated jobs/HSM/cloud signing, Play App Signing. Desktop: signed auto-update feed, notarization, signature verification in the updater. Containers: distroless/minimal base pinned by digest, non-root user, read-only filesystem. Kubernetes (only if used): admission policies (Kyverno/OPA), network policies, Pod Security Standards.

## Supply-chain controls
Lockfiles enforced (`npm ci`, `pip install --require-hashes` where practical) · Dependabot/Renovate grouped updates with auto-merge only for patch + green tests · private registry or allowlist · typosquat checks on new deps · pin GitHub Actions by commit SHA · SBOM per release archived · artifact signing + provenance · verify signatures at deploy.

## CI hardening (GitHub Actions)
- `permissions: {}` at top level; grant per job (`contents: read`, `id-token: write` only for OIDC, `security-events: write` for SARIF upload).
- OIDC to cloud, no long-lived keys; environment protection rules with required reviewers for production.
- No secrets exposed to `pull_request` from forks; avoid `pull_request_target` with checkout of PR code.
- Treat untrusted inputs (`github.event.*.title`, branch names) as data: never interpolate into `run:` directly; pass via env.
- `actionlint` and `zizmor` (workflow security linter) on workflow changes.
- Branch protection: required checks, required review, signed commits optional, no force-push.

## Gate policy (default; security-architect can tighten)
Block: verified secrets · Critical/High SAST confirmed · Critical SCA with available fix (High after 7 days) · High IaC misconfig · unsigned release artifact. Warn + ticket: everything else, with SLA from `vuln-management`. Exceptions: `.factory/07-security/exceptions.md` (finding, reason, compensating control, owner, expiry). Results uploaded as SARIF so they show in code scanning and are archived per release as evidence.

## Noise management
Baseline existing findings on adoption (don't block legacy debt on day one; burn it down with SLAs), tune rules, suppress only inline with justification, measure false-positive rate. A pipeline that cries wolf gets bypassed.
