---
name: playbook-backend
description: Practical playbook for APIs and backend services - language/framework choice, REST/GraphQL/gRPC design, auth, validation, reliability, observability, background jobs and testing. Use when building or reviewing server-side code.
disable-model-invocation: true
---

# Backend playbook

## Choose
- **TypeScript (NestJS/Fastify/Hono)** — shared types with web/mobile-RN, fast to ship. **Python (FastAPI/Django)** — AI/data adjacency, rapid CRUD (Django admin). **Go** — simple ops, high concurrency. **Java/Kotlin (Spring Boot)** and **.NET** — enterprise integration. **Rust (Axum)** — max performance/safety. **Rails/Laravel** — batteries-included MVPs.
- **Monolith first** (modular monolith). Split services only for independent scaling/ownership with evidence.
- **BaaS (Supabase/Firebase)** for MVPs and solo projects; own API when compliance, lock-in or complex domain logic matter.

## API design
Contract-first: OpenAPI (REST), SDL (GraphQL), Protobuf (gRPC/internal). Resource-oriented URLs, consistent errors (RFC 9457 problem+json), pagination (cursor), filtering, versioning policy, idempotency keys for POST that must be retry-safe, ETags/conditional requests, rate-limit headers. Generate typed clients for web/mobile/TV/wearable from the contract.

## Security (see `security-checklist`)
Deny-by-default authZ with object-level checks; OIDC/OAuth 2.1 or a managed identity provider; hashed passwords (Argon2id); short-lived tokens; secrets from env/manager; validate every input; parameterized queries; SSRF and file-upload protections; audit logs.

## Reliability
Timeouts everywhere, retries with exponential backoff + jitter (only for idempotent calls), circuit breakers for flaky dependencies, graceful shutdown, health/readiness probes, back-pressure, queue-based work for slow tasks (BullMQ/Celery/Sidekiq/SQS) with dead-letter queues and idempotent handlers, transactional outbox for reliable events.

## Data
Transactions around invariants; avoid N+1 (batch/join/dataloader); migrations versioned and zero-downtime (see `playbook-database`); money in integer minor units; UTC timestamps; soft limits on payload sizes.

## Observability
Structured JSON logs with request/trace ids, OpenTelemetry traces + metrics (RED: rate, errors, duration), SLOs and alerts, error tracking. No PII/secrets in logs.

## Config & deploy
12-factor config; one container image per service; migrations run as a separate release step; blue/green or rolling deploy with rollback; feature flags.

## Testing
Unit (pure logic) → integration with real DB via Testcontainers → contract tests (Schemathesis/Pact) → load test (k6) on staging before launch.
