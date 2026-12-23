---
name: ci-cd-playbook
description: CI/CD, environments, infrastructure as code, observability and mobile/desktop release pipeline patterns (GitHub Actions, Fastlane, EAS, Codemagic, Xcode Cloud, Terraform/OpenTofu). Use when building or reviewing delivery pipelines.
disable-model-invocation: true
---

# CI/CD playbook

Security gates, supply-chain controls and gate policy live in `devsecops-pipeline` (and starter files in `${CLAUDE_PLUGIN_ROOT}/templates/devsecops/`); this playbook covers delivery mechanics. Both apply to every pipeline.

## Branching & commits
Trunk-based development, short-lived branches, PR required, Conventional Commits → automated changelog and SemVer (see `git-conventions`).

## Pipeline stages (GitHub Actions by default)
1. **PR checks**: install (cached, lockfile-frozen) → lint/format check → type-check → unit tests → build → integration tests (service containers) → security gates (secrets, SAST, SCA, IaC — see `devsecops-pipeline`).
2. **Main**: all PR checks + E2E smoke → build artifacts/images (immutable, tagged with commit SHA) → deploy to **staging** automatically.
3. **Release**: tag → promote the *same* artifact to production after **human approval (Gate G3)** via protected environments/required reviewers.

## Hardening
- Pin third-party actions by commit SHA; least-privilege `permissions:`; OIDC to cloud instead of stored keys; separate secrets per environment; no secrets in PRs from forks.
- Lint workflows with actionlint. Cache dependencies and build outputs.

## Environments & IaC
dev (local/containers) → staging (prod-like, anonymized data) → prod. Infrastructure as code (Terraform/OpenTofu/Pulumi), plan on PR, apply only on approval. Remote state with locking. Tag resources for cost allocation; budget alerts.

## Deploy patterns
Rolling or blue/green with automated health checks and one-command rollback; database changes via expand/contract migrations; feature flags for risky releases.

## Mobile
- Android: Gradle build → signed AAB (Play App Signing) → Fastlane `supply` or Gradle Play Publisher → internal → closed → staged production.
- iOS: needs macOS runners (GitHub macOS, Xcode Cloud, Codemagic, Bitrise) → Fastlane `match` for signing → TestFlight → staged release. Keep signing assets in a private encrypted store, never in the app repo.
- React Native/Expo: EAS Build/Submit/Update; Flutter: Codemagic or Fastlane. OTA updates must respect store policies (no change of core purpose).
- Always: version/build-number bump automation, symbol/mapping upload (dSYM, ProGuard/R8) to crash reporting.

## Desktop
Matrix build per OS; Windows code signing, macOS signing + notarization, Linux packages; signed auto-update feed; publish artifacts to a draft release, promote after approval.

## Observability
Structured logs, metrics, traces (OpenTelemetry), error tracking (e.g. Sentry), uptime checks, alerts tied to SLOs and routed to an owner; dashboards for DORA metrics and crash-free sessions.

## Backups & DR
Automated backups, **restore drills**, documented RTO/RPO, runbooks in repo.
