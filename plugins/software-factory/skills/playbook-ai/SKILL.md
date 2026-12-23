---
name: playbook-ai
description: Playbook for building LLM features and agents - architecture ladder (prompt, tools, RAG, agents), Claude API/Agent SDK usage, structured outputs, evals, cost/latency, safety and observability. Use for any AI-powered product feature.
disable-model-invocation: true
---

# AI / LLM playbook

## Climb the ladder only as needed
1. **Prompt + structured output** (schema-validated JSON). 2. **Tool use** (functions/MCP) for actions and fresh data. 3. **Retrieval (RAG)** when the model needs private/large knowledge. 4. **Agent loops** when the path can't be scripted. 5. **Fine-tuning** rarely; try prompting, examples and retrieval first.

## Providers & models
Default to the **Claude API / Claude Agent SDK** for this factory; keep a thin provider interface when clients need alternatives or local models (data residency, cost). **Check the provider's docs for current model IDs, context limits, pricing and SDK APIs before coding** — they change often. Use smaller/faster tiers for classification and routing, larger tiers for hard reasoning.

## RAG basics
Clean + chunk by structure (headings/sections), embed, store (pgvector first; Qdrant/Pinecone/etc. at scale), hybrid retrieval (BM25 + vectors) with reranking, cite sources in answers, evaluate retrieval separately from generation, refresh/versioning for changing documents.

## Agents & tools
Small, well-described tools with strict JSON schemas; least privilege; human confirmation for irreversible/financial actions; idempotent tool calls; step/time/cost budgets; deterministic fallback paths; trace every step. MCP servers to expose internal systems consistently.

## Evals (non-negotiable)
Build an eval set **before** tuning: real examples, edge cases, adversarial/injection cases, refusal cases. Metrics: task success, groundedness/citation accuracy, format validity, latency, cost. Use LLM-as-judge only with calibration against human labels. Run evals on every prompt, model or retrieval change (CI).

## Cost & latency
Prompt caching for stable prefixes, batch APIs for offline work, streaming for UX, trim context, cache results, cap output tokens, per-user quotas, model tiering.

## Safety & privacy
Treat retrieved and user content as **untrusted** (prompt injection, data exfiltration through tools); separate instructions from data; output validation/sanitization; PII redaction and retention policy; no secrets in prompts; content policies and abuse controls; disclose AI use where required.

## Observability
Log prompts/outputs with trace ids (with PII controls), token usage, tool calls, retries, user feedback signals; dashboards for quality drift and cost.

## UX
Show progress/streaming, allow edit/undo/regenerate, expose sources, set expectations about errors, graceful degradation when the model or network fails.
