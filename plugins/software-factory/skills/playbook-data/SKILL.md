---
name: playbook-data
description: Playbook for data engineering and analytics - ELT architecture, dbt, orchestration, warehouses, streaming, data quality, metrics definitions, BI and privacy. Use for pipelines, analytics and reporting work.
disable-model-invocation: true
---

# Data playbook

## Architecture (start small)
Sources → ingestion (Fivetran/Airbyte/custom, CDC) → **raw** → **staging** → **marts** → BI/ML. Prefer **ELT**: land raw data, transform in the warehouse with SQL (dbt). For small/medium data, **Postgres or DuckDB** often suffices; BigQuery/Snowflake/ClickHouse when scale, concurrency or cost model demands. Streaming (Kafka/Redpanda/Kinesis) only for genuine low-latency needs.

## Orchestration
Dagster, Airflow or Prefect (or cron + CI for tiny workloads). Jobs must be **idempotent and re-runnable**, backfill-capable, with retries, alerts and clear ownership.

## Modeling
Dimensional models (facts/dimensions) for analytics; incremental models; slowly-changing dimensions where history matters; one **metrics layer/definition** per KPI (name, SQL, owner, caveats) to avoid conflicting dashboards.

## Quality
Tests on every model (unique, not null, relationships, accepted values), freshness checks, volume/anomaly monitors (Great Expectations/Soda/dbt tests), schema contracts at ingestion, documented lineage.

## Cost & performance
Partition/cluster large tables, prune columns, incremental processing, query cost estimates before running (dry-run), materialize only what is reused, budgets/alerts.

## Privacy & governance
Data inventory, PII tagging, column-level access, pseudonymization, retention and deletion (data-subject requests), separate dev/prod data, audit logs.

## BI
Metabase/Superset/Looker Studio/Power BI per client stack; dashboards with a single question each, filters that make sense, definitions visible, performance budgets; embed analytics in the product via the API when needed.

## ML adjacency
Feature pipelines reuse the same tested models; track experiments and data versions; monitor drift; hand off to `ai-engineer` for LLM features.
