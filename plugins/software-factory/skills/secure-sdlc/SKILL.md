---
name: secure-sdlc
description: The factory's secure software development lifecycle - which security activity happens in each phase, who owns it, which artifact it produces, and how to scale it by risk profile (aligned with NIST SSDF, OWASP SAMM, ASVS/MASVS). Use when planning any project or deciding which security work applies.
disable-model-invocation: true
---

# Secure SDLC (shift left, keep watching right)

Security is not a phase; it's a set of activities attached to every phase, owned by named roles, producing artifacts the next phase consumes. Frameworks this maps to: **NIST SP 800-218 SSDF** (Prepare, Protect, Produce, Respond), **OWASP SAMM** (governance, design, implementation, verification, operations), **OWASP ASVS 5 / MASVS** (requirement levels).

## Activities by phase
| Phase | Activity | Owner | Artifact |
|---|---|---|---|
| 0 Intake | Security profile: data sensitivity, exposure, markets/regulations, target ASVS/MASVS level | security-architect | `07-security/profile.md` |
| 1 Discovery | Data inventory; abuse cases next to user stories; security effort in the estimate | privacy-engineer, product-manager, proposal-writer | `privacy/data-inventory.md`, backlog |
| 2 Architecture | Threat model (STRIDE + LINDDUN), security requirements SEC-xxx, design review, DevSecOps pipeline and IaC design, gate policy | security-architect, devsecops-engineer, privacy-engineer | `threat-model.md`, `requirements.md`, `design-review.md` |
| 3 Plan | SEC/PRIV requirements as tasks; pipeline in slice 1 | tech-lead | `05-plan.md` |
| 4 Build | Secure coding; pre-commit secrets scan; PR gates (SAST, SCA, IaC, secrets); AppSec review of sensitive slices; security unit/abuse tests | engineers, appsec-engineer, devsecops-engineer | PRs, `appsec/*.md`, CI results |
| 5 Verify | DAST baseline on staging; authZ matrix tests; pentest per profile; privacy behavior vs declarations | qa-engineer, appsec-engineer, penetration-tester, privacy-engineer | `pentest/report-*.md` |
| 6 Release | Signed artifacts, SBOM, provenance; security go/no-go; disclosure channel; monitoring + IR ready | devsecops-engineer, security-architect, secops-engineer | `go-no-go.md`, SBOM, `ops/*` |
| 7 Operate | CVE monitoring of shipped SBOMs; alerts; incident response; vuln SLAs; lessons back into requirements | secops-engineer | `ops/vuln-register.md`, postmortems |

## Scale by profile (proportionality)
| Profile | Typical project | Minimum security work |
|---|---|---|
| **Basic** | static site, internal prototype, personal tool without accounts | secrets + SCA scanning, security headers/TLS, dependency updates, no PII in logs |
| **Standard (default)** — ASVS L2 | apps with accounts, PII, business data, mobile apps | everything in Basic + threat model, SEC requirements, SAST, IaC/container scan, AppSec review of sensitive slices, authZ tests, DAST baseline, SBOM, privacy inventory, IR playbook |
| **High** — ASVS L3 (+MASVS-R) | payments, health, finance, critical infra, large user bases, regulated clients | Standard + pentest every major release, DPIA, signed provenance (SLSA), stricter gate policy, security logging with alerting SLAs, tabletop exercises |

## Regulatory hooks to check per client (verify with counsel)
- **EU Cyber Resilience Act** — products with digital elements sold in the EU: reporting of actively exploited vulnerabilities and severe incidents applies from **11 Sep 2026** (24 h early warning, 72 h notification via ENISA's Single Reporting Platform); most other obligations (secure-by-design, vulnerability handling, SBOM-related duties) from **11 Dec 2027**.
- **GDPR / CCPA-CPRA / Mexico LFPDPPP / LGPD** — privacy by design, rights, breach notification.
- **PCI DSS** for card data (prefer tokenized payment providers to stay out of scope), **HIPAA** for US health data, sector rules for fintech.
- Client contracts often require SOC 2/ISO 27001-style evidence: archive gate results per release.

## Principles
Secure defaults · least privilege · fail closed · defense in depth · minimize data · automate checks, review exceptions · findings have owners and SLAs · never trade a gate for a deadline silently.
