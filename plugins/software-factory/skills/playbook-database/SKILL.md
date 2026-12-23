---
name: playbook-database
description: Practical playbook for data modeling, PostgreSQL by default, migrations, indexing, query tuning, caching, search, multi-tenancy and backups. Use for schema design or database performance work.
disable-model-invocation: true
---

# Database playbook

## Default: PostgreSQL
Most-used and most-admired database in the Stack Overflow 2025 survey; strong constraints, JSONB, full-text search, extensions (pgvector, PostGIS), row-level security. Choose others deliberately: SQLite/Turso (embedded/edge/offline), MySQL (existing ecosystem), MongoDB (genuinely document-shaped data), Redis (cache, rate limits, queues), DuckDB/ClickHouse/BigQuery (analytics).

## Modeling
- Start from entities, invariants and access patterns; normalize first, denormalize with measurements.
- Primary keys: `bigint identity` or UUIDv7 (time-ordered); never expose sequential ids when enumeration matters.
- Enforce rules in the database: `NOT NULL`, `CHECK`, `UNIQUE`, foreign keys with deliberate `ON DELETE`.
- `timestamptz` in UTC; money as integer minor units or `numeric`; enums via lookup tables or `CHECK` for easy evolution; audit columns (`created_at`, `updated_at`, `created_by`).
- Multi-tenancy: shared schema with `tenant_id` + RLS (default), schema-per-tenant or DB-per-tenant only for isolation/compliance needs.

## Migrations (expand → migrate → contract)
Versioned tool (Prisma/Drizzle/Alembic/Flyway/Atlas/Liquibase). Never edit applied migrations. Add nullable column → backfill in batches → switch code → add constraint → drop old. Create indexes `CONCURRENTLY`. Test up/down on a copy of realistic data.

## Performance
Index for real queries (composite order = equality, then range/sort), partial and covering indexes where useful; read `EXPLAIN (ANALYZE, BUFFERS)`; kill N+1; keyset pagination over `OFFSET`; connection pooling (PgBouncer/managed pooler); `VACUUM`/autovacuum health; monitor slow query log (`pg_stat_statements`).

## Caching & search
Cache only measured hot paths; define TTL + invalidation owner; stampede protection. Search: Postgres FTS/trigram first; Meilisearch/Typesense/OpenSearch when relevance/scale demands. Vectors: pgvector before a dedicated vector DB.

## Operations
Automated backups + point-in-time recovery; **restore drills**; encryption at rest/in transit; least-privilege roles (app vs migration vs read-only); retention and deletion policies for personal data; separate staging data (anonymized).
