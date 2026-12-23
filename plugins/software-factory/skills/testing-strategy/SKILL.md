---
name: testing-strategy
description: Test pyramid, tooling per platform, determinism rules, quality gates and bug-report format for the factory. Use when planning, writing or reviewing tests.
disable-model-invocation: true
---

# Testing strategy

## Shape
Many fast **unit** tests → fewer **integration/contract** tests (real DB/container, API contracts) → a thin layer of **E2E** on critical user journeys → targeted **non-functional** checks.

## Tooling by platform (verify current versions)
| Area | Tools |
|---|---|
| Web unit/component | Vitest/Jest + Testing Library |
| Web E2E, Electron/Tauri webviews | Playwright (traces, retries off in CI except diagnosed) |
| API | framework test client + Testcontainers; Schemathesis or Pact for contracts |
| Mobile cross-platform | Flutter `integration_test`/patrol; React Native Jest + Maestro/Detox; KMP shared tests |
| iOS | Swift Testing/XCTest, XCUITest, snapshot tests |
| Android | JUnit, Turbine, Compose UI tests, Espresso, Maestro |
| Desktop native | framework test runners + UI automation per OS |
| TV | emulator/simulator suites + manual D-pad/focus test script on real devices |
| Wearables | unit-test logic on host; emulator smoke; real-device battery/sensor checklist |
| Games | engine play-mode/edit-mode tests, deterministic simulation tests, profiling captures |
| AI | eval set (golden cases, adversarial cases), regression on every prompt/model change |
| Data | schema + data-quality tests (unique, not null, relationships, freshness) |
| Load | k6 / Locust against staging with realistic data |
| Accessibility | axe in CI + manual screen-reader pass on key flows |

## Rules
- Trace each acceptance criterion to a test; list uncovered criteria explicitly.
- **Deterministic**: seeded data, fake clocks, no sleeps, hermetic network; isolate state per test.
- A test must fail without the fix (prove it for regressions).
- Quarantine flaky tests with owner + ticket + deadline; never silently delete.
- Prefer meaningful assertions over coverage %. Use coverage to find untested risk, not as a target.
- Contract tests protect parallel client work (web, mobile, TV, wearable) from API drift.
- Test migrations forward and backward, and upgrades from the previous released version.

## Gates
PR: lint + unit + integration + security scan. Merge to main: + E2E smoke. Release candidate: full E2E, device matrix, performance and accessibility checks.

## Bug report
Title · environment/version · steps · expected vs actual · evidence (logs/screens/trace) · severity (impact) and priority (urgency) · owner.
