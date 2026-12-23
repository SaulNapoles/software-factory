---
name: hotfix
description: Fast path for production bugs and security incidents - reproduce, root-cause, minimal fix with regression test, review, incident response when security-relevant, and a release-ready patch.
argument-hint: "<bug description, error message, CVE, or incident link>"
disable-model-invocation: true
---

Incident: `$ARGUMENTS`

1. **Classify**: is this security-relevant (data exposure, auth bypass, leaked secret, exploited dependency/CVE, malicious package)? If yes, spawn `secops-engineer` first to run the IR playbook (contain reversibly, preserve evidence, assess customer/regulatory notification duties — e.g. EU CRA 24 h early warning for actively exploited vulnerabilities in scope — and escalate decisions to the human). Leaked secrets: rotate before anything else.
2. Spawn `debugger`: reproduce, root-cause, minimal fix + regression test (fails before, passes after) → `.factory/incidents/<id>.md`.
3. Spawn `code-reviewer` on the fix (blast radius, rollback safety) and, for security issues, `appsec-engineer` to verify the fix and look for the same pattern elsewhere.
4. `qa-engineer` runs the relevant smoke/regression subset; pipeline security gates must pass.
5. `release-manager` prepares the patch: version bump, changelog/advisory, expedited-review notes if applicable, rollout/rollback plan.
6. **Gate G3**: present fix, evidence, rollout plan and any disclosure plan; deploy/publish only after explicit approval.
7. Afterwards: blameless postmortem (timeline, root cause, detection gap, prevention actions). Security incidents feed new requirements to `security-architect` and new detections to `secops-engineer`.
