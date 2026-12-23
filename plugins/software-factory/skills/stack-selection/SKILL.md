---
name: stack-selection
description: Decision framework and defaults for choosing technology stacks per platform (web, backend, mobile native and cross-platform, desktop, wearables, TV, games, AI, data, IoT), with a dated market snapshot. Use when picking or defending a stack.
disable-model-invocation: true
---

# Stack selection

## Procedure
1. List hard constraints: platforms and store rules, offline needs, performance budgets, regulatory/data residency, client's existing systems, who maintains it after delivery, budget and deadline.
2. For each platform pick a **default**, then test it against ≥1 alternative on: fit to constraints, team skill/maintainer availability, ecosystem health (release cadence, backing, issue velocity), hiring pool, lock-in, total cost.
3. Prefer **one language across layers** only when it removes real cost (e.g. TypeScript web + API + shared validation). Never force a cross-platform tool onto a platform where the native experience *is* the product (deep OS integration, watch, TV, heavy graphics).
4. Prototype the riskiest integration first (spike ≤1–2 days). Record the decision as an ADR with a revisit trigger.
5. **Re-verify versions, support status and store rules on official sources before pinning.** Market numbers below drift.

## Defaults (change only with a reason)
| Platform | Default | Strong alternatives — pick when… |
|---|---|---|
| Web app | TypeScript + React/Next.js | Vue/Nuxt or Svelte/SvelteKit (team preference, lighter apps); Angular (large enterprise teams); Astro (content-heavy/marketing); plain HTML/CSS for tiny landings |
| API/backend | TypeScript (NestJS/Fastify/Hono) or Python (FastAPI) | Go (high concurrency, ops simplicity); Java/Kotlin Spring (enterprise); .NET (Microsoft shops); Rust (max performance/safety); Rails/Laravel/Django (rapid CRUD, batteries included) |
| Database | PostgreSQL | SQLite/Turso (embedded/edge); MySQL (existing ecosystem); MongoDB (truly document-shaped); Redis (cache/queues); DuckDB/ClickHouse/BigQuery (analytics) |
| BaaS for MVPs | Supabase (Postgres) | Firebase (mobile realtime/auth, Google ecosystem); custom API when lock-in or compliance matters |
| Mobile (iOS+Android) | Flutter or React Native (Expo) | Kotlin Multiplatform (share logic, native UI; Android/Kotlin-heavy teams); native Swift + Kotlin (platform-defining UX, deep OS APIs); Capacitor (existing web app → store) |
| iOS only | Swift + SwiftUI | UIKit for legacy or special cases |
| Android only | Kotlin + Jetpack Compose | — |
| Desktop | Tauri 2 (small, secure defaults, web UI) | Electron (mature ecosystem, consistent Chromium, large existing web codebase); .NET WPF/WinUI/Avalonia (Windows business apps); Flutter/Compose Multiplatform (shared UI with mobile); Qt (industrial/embedded-heavy); native Swift for macOS-only |
| Watch | watchOS SwiftUI; Wear OS Compose | Garmin Connect IQ (Monkey C) for Garmin devices |
| TV | tvOS SwiftUI; Android/Google TV Compose for TV | Fire TV (Android-based), Tizen/webOS (web tech), Roku (BrightScript/SceneGraph) per audience share |
| Games | Unity (mobile/cross-platform 2D/3D) | Godot (open-source, lightweight 2D/3D); Unreal (AAA-grade 3D); Phaser/Three.js (web) |
| AI features | Claude API/Agent SDK + schema-validated outputs | Other providers or local models for data residency/cost; pgvector before a dedicated vector DB |
| IoT/embedded | ESP32 + ESP-IDF/PlatformIO, Linux edge on Raspberry Pi | Zephyr/FreeRTOS for RTOS needs; Rust embedded for safety-critical |
| Infra | Managed PaaS (Vercel/Cloudflare/Fly/Railway/Render) + GitHub Actions | AWS/GCP/Azure + Terraform/OpenTofu when scale, compliance or client mandates require it |

## Market snapshot (verified Nov 2026 — re-check before relying)
- Stack Overflow Developer Survey 2025: JavaScript most used language (~66%), Python ~58% (+7 pts YoY), PostgreSQL most used and most admired database (~56%), Docker top tool (~71%), Node.js and React lead web technologies.
- TypeScript became the most used language on GitHub in Aug 2025 (GitHub Octoverse), attributed partly to typed languages working better with AI coding agents.
- Cross-platform mobile: Flutter and React Native together dominate cross-platform; published share figures vary widely by source (Flutter ≈46% vs React Native ≈35–42% in some surveys) and methodologies are weak → **Low confidence on exact shares**, high confidence that both are mainstream. Kotlin Multiplatform is growing in enterprise (logic sharing with native UI).
- Desktop: Electron remains the mature default; Tauri 2 (stable since late 2024, with mobile targets) is a credible default for new lightweight apps — dramatically smaller bundles, smaller ecosystem, Rust required for native logic.
- Store rules move yearly (see `store-release-checklist`): they affect minimum SDK/API targets and therefore tool versions.

Cite sources and dates in the ADR when a market claim drives a decision.
