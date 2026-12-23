---
name: playbook-ios
description: Playbook for native Apple apps in Swift - SwiftUI architecture, concurrency, persistence, networking, widgets/App Intents, StoreKit, privacy manifests, testing and App Store requirements. Use for iOS/iPadOS/macOS native work.
disable-model-invocation: true
---

# iOS / Apple platforms playbook

## Toolchain reality
Xcode + macOS are required to build, sign and submit. In a Linux sandbox you can write SwiftPM packages and unit-test pure Swift logic if a toolchain exists; everything else goes to macOS CI (Xcode Cloud, GitHub macOS runners, Codemagic, Bitrise). Mark it **UNVERIFIED LOCALLY** until CI is green.
Since 28 Apr 2026, App Store uploads need Xcode 26+ and the 26 SDKs (see `store-release-checklist`).

## Architecture
SwiftUI-first, UIKit via representables for gaps. Modularize with Swift Packages (Core, Networking, Features, DesignSystem). State: `@Observable` models (Observation) or TCA for large apps; unidirectional data flow; navigation with `NavigationStack` + typed routes. Dependency injection through protocols/environment. Keep view code declarative and small.

## Swift 6 concurrency
`async/await`, structured concurrency, actors for shared mutable state, `@MainActor` for UI, `Sendable` correctness; avoid detached tasks and unbounded task groups; cancellation-aware code.

## Data & networking
SwiftData (new apps) or Core Data (complex/legacy/CloudKit sync needs); `URLSession` + `Codable` (or a generated client from OpenAPI); Keychain for tokens; background `URLSession` for transfers; CloudKit for Apple-only sync.

## Platform features
Widgets (WidgetKit), Live Activities, App Intents/Shortcuts/Siri, push (APNs), background tasks (BGTaskScheduler), Sign in with Apple, StoreKit 2 (IAP/subscriptions, server notifications), HealthKit/WatchConnectivity for watch companions, universal links, Share/Action extensions.

## Privacy & policy
Privacy Manifest + required-reason API usage, App Privacy labels, ATT only if tracking, permission strings that explain real use, account deletion in-app if you create accounts, review-guideline checks (payments, login, UGC, kids).

## UX
Follow the Human Interface Guidelines; Dynamic Type, VoiceOver, Reduce Motion, dark mode, localization, iPad multitasking/size classes, Liquid Glass design adoption when building with the current SDK (verify behavior on the minimum supported OS).

## Testing
Swift Testing/XCTest for logic, snapshot tests for components, XCUITest for key journeys; Instruments (Time Profiler, Allocations, Energy) for performance; TestFlight for beta.
