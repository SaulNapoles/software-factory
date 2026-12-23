---
name: hotfix
description: Fast path for production bugs and security incidents - reproduce, root-cause, minimal fix with regression test, review, incident response when security-relevant, and a release-ready patch.
argument-hint: "<bug description, error message, CVE, or incident link>"
disable-model-invocation: true
---

> **One agent by default.** Do the work yourself in this session. The roles named below are areas to cover, not agents to launch. Launch several only if the arguments include `--team` or the user agrees after you name each agent, what it adds, and that each one spends its own usage. Never swap in general-purpose agents to get around this.
> Skills in backticks are files: read `${CLAUDE_PLUGIN_ROOT}/skills/<name>/SKILL.md` only when a step needs one. Role details: `${CLAUDE_PLUGIN_ROOT}/agents/<name>.md`.

Incident: `$ARGUMENTS`

1. **Classify**: is this security-relevant (data exposure, auth bypass, leaked secret, exploited dependency/CVE, malicious package)? If yes, run the `incident-response` playbook first (recommend `secops-engineer` when customer data is exposed) (contain reversibly, preserve evidence, assess customer/regulatory notification duties — e.g. EU CRA 24 h early warning for actively exploited vulnerabilities in scope — and escalate decisions to the human). Leaked secrets: rotate before anything else.
2. As `debugger`: reproduce, root-cause, minimal fix + regression test (fails before, passes after) → `.factory/incidents/<id>.md`.
3. Offer one `code-reviewer` on the fix (blast radius, rollback safety). For security issues, also look for the same pattern elsewhere.
4. Run the relevant smoke/regression subset; pipeline security gates must pass.
5. Prepare the patch: version bump, changelog/advisory, expedited-review notes if applicable, rollout/rollback plan.
6. **Gate G3**: present fix, evidence, rollout plan and any disclosure plan; deploy/publish only after explicit approval.
7. Afterwards: blameless postmortem (timeline, root cause, detection gap, prevention actions). For security incidents, add the new requirements and detections to the backlog.
