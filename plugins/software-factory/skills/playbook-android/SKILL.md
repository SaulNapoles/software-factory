---
name: playbook-android
description: Playbook for native Android apps in Kotlin - Jetpack Compose architecture, coroutines/Flow, Room, WorkManager, Hilt, adaptive layouts, R8, testing and Google Play target-API requirements. Use for native Android work.
disable-model-invocation: true
---

# Android playbook

## Toolchain
Android Studio/Gradle with the Android SDK; use Gradle **version catalogs** and the Kotlin DSL. CI: GitHub Actions + emulator runners or Firebase Test Lab/Gradle Managed Devices for instrumented tests.
Google Play requires new apps/updates to target **API 36 from 31 Aug 2026** (see `store-release-checklist`; re-verify, it moves yearly).

## Architecture (Google's recommended layers)
UI (Compose + Material 3) → ViewModel (`StateFlow`, immutable UI state, events) → domain (optional use cases) → data (repositories, Room, Retrofit/Ktor, DataStore). Single-activity navigation (Navigation Compose, type-safe routes). DI with Hilt (or Koin). Modularize by feature + core modules for build speed.

## Kotlin & concurrency
Coroutines + Flow; structured concurrency with `viewModelScope`; inject dispatchers; `collectAsStateWithLifecycle`; avoid `GlobalScope`; Turbine for Flow tests.

## Platform
- Background work: **WorkManager** for deferrable work; foreground services only with declared types and justification.
- Adaptive UI: window size classes, foldables, large screens; edge-to-edge; predictive back; per-app language; photo picker instead of broad storage permissions.
- Notifications: channels, runtime permission (Android 13+), FCM.
- Payments: Play Billing Library (consider RevenueCat).
- Security: Keystore-backed encryption, Credential Manager/passkeys, Play Integrity API for abuse-sensitive apps, network security config, no cleartext.

## Release engineering
Signed **AAB** with Play App Signing; **R8** shrinking with tested keep rules + mapping upload; baseline profiles/startup profiles; ABI/density splits via AAB; Data safety form accurate; staged rollout.

## Testing
JUnit + MockK, Compose UI tests, Espresso for views, screenshot tests (Paparazzi/Roborazzi), Maestro for cross-app flows; Macrobenchmark for startup/jank; StrictMode in debug; LeakCanary.

## Accessibility
TalkBack semantics, touch targets ≥ 48 dp, font scale up to 200%, contrast, focus order, content descriptions.
