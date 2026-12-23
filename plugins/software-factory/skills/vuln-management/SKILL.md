---
name: vuln-management
description: Vulnerability management process - intake sources, triage, prioritization (CVSS, EPSS, CISA KEV, reachability), remediation SLAs, exceptions, and tracking in the vulnerability register. Use when handling scanner findings, pentest results, CVEs or bug reports with security impact.
disable-model-invocation: true
---

# Vulnerability management

## Sources
Pipeline scanners (SAST, SCA, IaC, container, DAST) · AppSec reviews · pentests · bug reports and the disclosure channel (`SECURITY.md`) · advisories against released SBOMs · cloud/security alerts.

## Triage (within 1 business day for High+)
1. Valid? (true/false positive, with evidence) 2. Reachable/exploitable in our context? (code path used, exposure, preconditions) 3. Severity = CVSS base adjusted by context; for dependencies weigh **EPSS** probability and whether it's in **CISA KEV** (known exploited) — KEV or active exploitation jumps to the top. 4. Owner and fix path (upgrade, patch, config, compensating control).

## Remediation SLAs (defaults; tighten for High profile or client contracts)
| Severity | Released/production | Not yet released |
|---|---|---|
| Critical / actively exploited | 24–72 h (mitigate within 24 h) | before merge |
| High | 7 days | before release |
| Medium | 30 days | before release or ticketed |
| Low / Info | 90 days or next maintenance | backlog |
Actively exploited vulnerabilities in products sold in the EU may trigger **CRA reporting** (24 h early warning) — involve `secops-engineer` and counsel.

## Exceptions
Only with: finding id, reason, compensating control, risk owner (human), expiry date ≤ 90 days, recorded in `.factory/07-security/exceptions.md`. Expired exceptions block the next release.

## Register (`07-security/ops/vuln-register.md`)
```
| ID | Source | Component/location | Severity | EPSS/KEV | Status | Owner | Found | Due | Fixed in | Evidence |
```

## Metrics
Mean time to remediate by severity, SLA breaches, open findings trend, % of releases with zero open High+, false-positive rate per scanner. Report them in retros and (client mode) in monthly maintenance reports.
