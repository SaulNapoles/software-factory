---
name: playbook-wearables
description: Playbook for smartwatch and wearable apps - watchOS, Wear OS (Tiles, complications, Health Services), Garmin Connect IQ, companion sync, battery and glanceable design. Use for anything worn on the wrist.
disable-model-invocation: true
---

# Wearables playbook

## Design principles
Meaningful interactions take **seconds**. Surface order: **watch face complications/tiles → notifications → app**. Large touch targets, minimal text, no deep navigation, handle round and square screens, always consider battery.

## Apple Watch (watchOS)
- SwiftUI; **standalone** (independent networking) vs **companion** (relies on iPhone): decide explicitly. Complications via WidgetKit; Smart Stack relevance.
- Sync: WatchConnectivity (messages, application context, file transfer) or CloudKit/own backend.
- Health: HealthKit workouts/sensors with explicit permissions; background runtime rules (workout sessions, background tasks) are strict.
- Build/submit with the current Xcode and watchOS SDK (26 SDK required for uploads since Apr 2026); requires macOS.

## Wear OS
- Kotlin + **Compose for Wear OS** (its own Material and navigation libraries, not the phone ones); **Tiles** (glanceable, declarative), **Complications**, notifications (bridged from the phone by default), Health Services API, Data Layer API for phone sync, Ongoing Activity for long tasks.
- Grow in phases: improve phone notifications → tiles + complications → full standalone app.
- Google Play target API for Wear OS differs from phones (API 35 as of Jul 2026): verify.
- Watch faces: Watch Face Format / Watch Face Studio (declarative, no code).

## Garmin
Connect IQ SDK, Monkey C, device-specific constraints (memory, display types), Connect IQ Store review. Separate toolchain: plan extra time and real-device testing.

## Cross-cutting
Battery: batch network, avoid polling and wake locks, prefer push/data-layer; Offline: cache and queue, reconcile on reconnect; Privacy: health/location data minimal, consented, never logged; Testing: unit-test logic on host, emulator for UI, **real-device** passes for sensors, battery drain and connectivity handoff.

Cross-platform watch frameworks are immature: prefer native per watch platform and share logic via the backend or KMP.
