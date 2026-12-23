---
name: playbook-mobile-cross
description: Playbook for cross-platform mobile - choosing Flutter vs React Native/Expo vs Kotlin Multiplatform vs Capacitor, architecture, offline, push, payments, deep links, OTA updates, testing and store builds. Use when one codebase must target iOS and Android.
disable-model-invocation: true
---

# Cross-platform mobile playbook

## Choose (state the reason in an ADR)
| Pick | When | Watch out |
|---|---|---|
| **Flutter** (Dart) | pixel-consistent custom UI, rich animation, one UI codebase incl. desktop/web | own rendering → platform-feel work; Dart skill; larger binary |
| **React Native + Expo** (TypeScript) | team already in React/TS, share code/types with web, fast iteration, OTA | native-module quality varies; follow the New Architecture and Expo's supported SDK |
| **Kotlin Multiplatform** | share business logic, keep **native UI** (SwiftUI + Compose) or use Compose Multiplatform | iOS interop learning curve; more UI work |
| **Capacitor/Ionic** | an existing web app must ship to stores | performance ceiling, platform-feel; store review for "web wrapper" apps |
| **Native ×2** | platform-defining UX, heavy OS integration | two codebases, two skills |
Market context: Flutter and React Native lead cross-platform; KMP is rising in enterprises. Verify current data (see `stack-selection`).

## Architecture
Feature-first modules; layered: UI → state (Riverpod/Bloc | Zustand/Redux Toolkit/TanStack Query | ViewModel) → repository → data sources (remote + local). Typed API client generated from the OpenAPI/GraphQL contract. Dependency injection; no business logic in widgets/components.

## Cross-cutting
- **Offline-first** when connectivity is unreliable: local DB (Drift/SQLite, WatermelonDB, Room via KMP/SQLDelight), sync queue, conflict policy, optimistic UI.
- **Auth**: OIDC with PKCE via system browser; tokens in Keychain/Keystore (secure storage), refresh handling; biometrics as local unlock only.
- **Push**: FCM (Android) + APNs (iOS) via FCM/Expo/OneSignal; permission prompt in context; channels/categories; background handling limits.
- **Deep links**: Universal Links / App Links with verified domains; route table; deferred deep links if needed.
- **Payments**: digital goods must use StoreKit/Play Billing (RevenueCat simplifies); physical goods/services can use Stripe etc. Check current store rules.
- **Updates**: store releases for native changes; OTA (EAS Update, Shorebird) only for JS/Dart code within store policy.
- **Observability**: crash reporting (Sentry/Crashlytics), analytics behind consent, performance traces; upload symbols/maps.
- **Accessibility**: screen-reader labels, dynamic type/font scale, touch targets ≥ 44–48 dp, reduced motion, contrast.
- **Performance**: measure cold start, frame times on a low-end device, list virtualization, image caching, avoid main-thread blocking.

## Testing & CI
Unit + widget/component tests; E2E with Maestro, Detox or Flutter `integration_test`/patrol; EAS/Codemagic/Fastlane builds; iOS requires macOS runners. Device matrix: oldest supported OS, small screen, large/foldable, low-RAM Android.
