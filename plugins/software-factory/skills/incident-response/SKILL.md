---
name: incident-response
description: Security incident response playbook - severity levels, roles, the prepare-detect-contain-eradicate-recover-learn loop, scenario runbooks (leaked secret, account takeover, data exposure, compromised dependency, malicious package, infra compromise), evidence handling and notification duties. Use during any security incident or when preparing IR readiness for a release.
disable-model-invocation: true
---

# Incident response

Not legal advice: notification duties (GDPR 72 h to authority, EU CRA 24 h/72 h for in-scope products, contracts, sector regulators, Mexico LFPDPPP) must be confirmed with counsel per client.

## Severity
SEV1: active exploitation, data breach, production down for many users · SEV2: confirmed vulnerability exposed in production, limited impact · SEV3: suspicious activity, contained issue.

## Roles
Incident lead (decides) · technical responders (owners of affected systems) · communications (customers/client/regulators) · scribe (timeline). The **human** approves destructive or customer-visible actions.

## Loop (NIST SP 800-61 style)
1. **Detect & triage**: confirm, scope, severity, open the incident file `.factory/incidents/<id>.md` with a UTC timeline.
2. **Contain** (reversible first): revoke/rotate credentials, disable affected feature via flag, block IPs/accounts, isolate hosts, pause pipelines.
3. **Preserve evidence**: logs, snapshots, artifact hashes; never wipe before capture.
4. **Eradicate**: fix root cause (`debugger`), remove persistence, patch dependencies.
5. **Recover**: redeploy signed artifacts, monitor closely, restore from verified backups if needed.
6. **Notify** per obligations and contracts; customer communication drafted with the human.
7. **Learn**: blameless postmortem, new detections, new SEC requirements, update this playbook.

## Scenario runbooks
- **Leaked secret** (repo, log, chat): revoke/rotate immediately → find all uses → audit provider logs for misuse → purge from history only after rotation (history rewrite does not un-leak) → add detection rule.
- **Account takeover**: lock account, invalidate sessions/tokens, reset credentials, check for changes made, notify user, review reset/MFA flows.
- **Data exposure** (misconfigured bucket/endpoint): close exposure, determine what/when/who accessed via logs, assess notification duty.
- **Compromised or malicious dependency**: pin to known-good version, check whether the malicious version was installed in CI/production (lockfiles, SBOMs, build logs), rotate secrets exposed to CI, rebuild from clean runners.
- **CI/CD compromise**: revoke tokens/OIDC trust, audit workflow changes and runs, verify artifact signatures and provenance, rebuild.
- **Infrastructure compromise / ransomware**: isolate, engage cloud provider support, restore from immutable backups, rotate everything.

## Readiness (before go-live)
Contacts list, access to logs and provider consoles, tested backup restore, alert routing, one tabletop exercise for High profile, `SECURITY.md` + `/.well-known/security.txt` published.
