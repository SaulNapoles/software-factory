---
name: security-checklist
description: Security and privacy checklist for web, API, mobile, desktop, IoT and LLM features (OWASP ASVS/API Top 10/MASVS aligned), plus supply-chain and data-protection items. Use when designing, building or auditing anything that handles users, data or secrets.
disable-model-invocation: true
---

# Security & privacy checklist

Not legal advice. Flag compliance questions for counsel. Process and ownership: `secure-sdlc`; pipeline: `devsecops-pipeline`; threats: `threat-modeling`.

## OWASP Top 10:2025 (web) — review every change against these
A01 Broken Access Control (now includes SSRF) · A02 Security Misconfiguration · A03 Software Supply Chain Failures · A04 Cryptographic Failures · A05 Injection · A06 Insecure Design · A07 Authentication Failures · A08 Software or Data Integrity Failures · A09 Logging & Alerting Failures · A10 Mishandling of Exceptional Conditions (fail closed, no leaking errors). Also use OWASP API Security Top 10, MASVS (mobile) and the OWASP Top 10 for LLM Applications for AI features. Requirement levels: ASVS 5 L1/L2/L3.

## Always
- [ ] Threat model before building (STRIDE: assets, trust boundaries, abuse cases)
- [ ] AuthN: standard protocol (OIDC/OAuth 2.1, passkeys/WebAuthn), MFA option, secure session/token storage, short-lived tokens + rotation
- [ ] AuthZ: deny by default, checked server-side on every request, object-level checks (no IDOR)
- [ ] Input validation/output encoding; parameterized queries; safe file upload (type, size, storage outside web root, scanning)
- [ ] Secrets: never in repo/logs/client bundles; env/secret manager; rotation plan; secret scanning in CI
- [ ] Transport: TLS everywhere; HSTS; certificate pinning only with a rotation plan
- [ ] Crypto: vetted libraries, modern algorithms, no custom crypto; passwords with Argon2id/bcrypt/scrypt
- [ ] Rate limiting, lockouts, bot/abuse controls; CORS/CSRF correct; security headers (CSP etc.)
- [ ] Logging/audit trail without PII or secrets; alerting on auth anomalies
- [ ] Supply chain: lockfiles, SCA in CI (osv-scanner / npm audit / pip-audit), pinned CI actions by SHA, base images by digest, SBOM per release, signed artifacts
- [ ] Errors fail closed; exceptions don't leak stack traces or secrets; timeouts and resource limits on every external call
- [ ] Backups encrypted, restore tested; least-privilege cloud roles, no long-lived keys

## By platform
- **Mobile (MASVS)**: Keychain/Keystore for secrets, no sensitive data in logs/screenshots/backups, minimal permissions, root/jailbreak handling proportional to risk, deep-link/intent validation, WebView hardening.
- **Desktop**: Electron context isolation, no `nodeIntegration` in renderers, strict IPC allowlist, CSP; Tauri minimal capability permissions; signed auto-updates only.
- **IoT/firmware**: per-device identity, secure boot where available, signed rollback-capable OTA, no default passwords, debug interfaces disabled in production.
- **LLM features**: treat retrieved/user content as untrusted (prompt injection), least-privilege tools, human confirmation for irreversible actions, output validation, PII redaction, per-user budgets.
- **TV/wearables**: tokens scoped to device, pairing flows resistant to phishing, health data minimized and consented.

## Privacy
- [ ] Data inventory + classification; collect the minimum; document purpose and retention
- [ ] Consent and preference management where required; honor deletion/export requests
- [ ] Processors/SDKs reviewed; cross-border transfers considered; children's data rules (COPPA/GDPR-K)
- [ ] Store declarations (App Privacy labels, Play Data safety) match real behavior
- [ ] Regional laws considered per client market (GDPR, CCPA/CPRA, Mexico LFPDPPP, LGPD, etc.) — confirm with counsel
- [ ] Products with digital elements sold in the EU: Cyber Resilience Act reporting duties (from 11 Sep 2026) and secure-by-design obligations (from 11 Dec 2027) assessed — see `secure-sdlc`

## Severity & release rule
Critical/High block release unless the human accepts the risk in writing (record in STATE.md).
