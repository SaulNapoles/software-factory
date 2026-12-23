---
name: definition-of-done
description: The factory's definition of done for tasks, features and releases - quality and security criteria agents must satisfy with evidence before reporting done. Use before marking any work complete or reviewing completion claims.
disable-model-invocation: true
---

# Definition of Done

## Task / slice (every engineer)
- [ ] Acceptance criteria (US ids) and linked security/privacy requirements (SEC/PRIV ids) met — each mapped to a test or a stated manual check
- [ ] Build, type-check/analyzer and lint pass (real output cited)
- [ ] Unit/integration tests added or updated; all pass; no skipped tests without a ticket
- [ ] **Pipeline security gates green**: secrets scan, SAST, SCA (no new Critical/High without an approved exception)
- [ ] No secrets, tokens or personal data in code, logs, fixtures or commits
- [ ] Inputs validated; authZ checked server-side on every new path; errors fail closed; user-visible states designed (loading, empty, error, offline)
- [ ] New dependencies justified, license-compatible, maintained, pinned in the lockfile
- [ ] Accessibility and i18n respected for UI changes
- [ ] Docs/comments updated where behavior or setup changed; `.env.example` updated
- [ ] Diff is small, focused, follows `git-conventions`; no unrelated refactors
- [ ] Anything not runnable locally is flagged **UNVERIFIED LOCALLY** with the CI job that will verify it

## Feature
- [ ] Code review by `code-reviewer`: no BLOCKER/MAJOR open
- [ ] Threat model updated if the feature added attack surface; `appsec-engineer` review + security tests for sensitive surface
- [ ] Privacy impact checked if personal data, analytics or SDKs changed
- [ ] QA pass on acceptance criteria and key edge cases
- [ ] Observability and security logging for the feature (events, audit logs, alerts)
- [ ] Feature flag / rollout plan if risky

## Release
- [ ] Gates G1–G2 recorded in STATE.md; G3 approved by the human
- [ ] Security go/no-go issued by `security-architect`; no open Critical/High (or written risk acceptance with owner and expiry)
- [ ] Pentest done and retested when the security profile requires it
- [ ] Artifacts signed; SBOM generated and archived; provenance attached where applicable
- [ ] Store privacy declarations match real behavior
- [ ] Migrations tested forward and back on a copy; rollback plan written
- [ ] Store/registry requirements re-verified on official pages with dates
- [ ] Changelog, release notes, runbook, handover docs ready; SECURITY.md / disclosure channel in place
- [ ] Monitoring, security alerts, IR playbook and an on-call/watch owner set for the rollout window
