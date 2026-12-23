---
name: playbook-tv
description: Playbook for TV apps - tvOS, Android TV/Google TV, Fire TV, Samsung Tizen, LG webOS, Roku - covering focus navigation, 10-foot UI, video streaming/DRM, performance on low-end devices and store certification. Use for remote-controlled big-screen apps.
disable-model-invocation: true
---

# TV playbook

## Pick platforms by audience
Check the client's audience share first (e.g. smart-TV OS mix, streaming sticks). Typical order of effort: **Android TV/Google TV** (Compose for TV, also covers many OEM TVs and Fire TV with adjustments) → **tvOS** → **Samsung Tizen** and **LG webOS** (web tech: HTML/JS) → **Roku** (BrightScript/SceneGraph, separate stack). Fire TV is Android-based (newer Fire devices may use Amazon's Vega OS with React Native: verify current Amazon docs).
Cross-platform: React Native for TV or a shared web app for Tizen/webOS can share logic; UI almost always needs per-platform work.

## UX rules
- **Focus is the UI**: every interactive element reachable by D-pad, always one clearly visible focused element, predictable movement, no focus traps, **Back** always goes somewhere sensible.
- 10-foot design: large type (≥ 24–28 sp equivalent), high contrast, safe margins/overscan, minimal text input (voice/QR/companion-phone login).
- Content rows/carousels with fast scrolling and image pre-fetching; skeletons instead of spinners.

## Streaming & media
HLS/DASH adaptive bitrate; DRM per platform (Widevine, FairPlay, PlayReady) with license server integration; captions/subtitles and audio description; resume position sync; deep links and voice search/content catalog integration where supported (e.g. Google TV, Apple TV app integration).

## Performance
Low-end sticks have little RAM and slow CPUs: keep memory small, lazy-load, limit animations, test on the weakest target device, watch startup time (certification may enforce limits).

## Platform specifics
- **tvOS**: SwiftUI focus engine, TVUIKit, top shelf extension, Game Controller; built with the current Xcode/tvOS SDK (26 SDK since Apr 2026).
- **Android TV**: leanback-compatible manifest declarations, `LEANBACK_LAUNCHER`, banners, Compose for TV; Play target API for TV differs from phones (API 34 as of Jul 2026): verify.
- **Tizen / webOS**: web app packaged with vendor CLI/IDE; remote-key handling via platform key codes; test on real TVs where possible.
- **Roku**: SceneGraph XML + BrightScript, channel certification checklist.

## Testing
Emulators/simulators for flows, **real-device** testing for performance, DRM and remote behavior; scripted D-pad traversal test of every screen; store certification checklist per platform with buffer time for resubmissions.
