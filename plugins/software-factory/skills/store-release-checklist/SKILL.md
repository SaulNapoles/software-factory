---
name: store-release-checklist
description: Store and registry readiness checklists with dated platform requirements (Apple App Store, Google Play, Wear OS, TV stores, Microsoft Store, macOS notarization, desktop signing, Garmin). Use before building for or submitting to any store; always re-verify dates on official pages.
disable-model-invocation: true
---

# Store release checklist

**Policies change every year. Re-verify each item on the official page and cite the date in `.factory/08-release.md`.** Facts below were verified in Nov 2026.

## Apple (iOS, iPadOS, tvOS, watchOS, visionOS, macOS)
- Since **28 Apr 2026**, uploads to App Store Connect must be built with **Xcode 26 or later** using the **26-series SDKs** (iOS/iPadOS/tvOS/visionOS/watchOS 26). Deployment target can stay lower. [Apple: Upcoming Requirements]
- Updated **age-rating questions** apply (ratings re-mapped since 31 Jan 2026): answer them in App Store Connect.
- Privacy: App Privacy "nutrition labels", Privacy Manifest and required-reason API declarations, third-party SDK manifests/signatures, ATT only if tracking.
- Review guidelines to check per app: payments/IAP (3.1.x), login options (4.8), user-generated content moderation, kids category, health data, minimum functionality (4.2), accurate metadata, demo account for reviewers.
- Builds require macOS/Xcode: plan CI (Xcode Cloud / macOS runners / Codemagic). TestFlight internal → external → phased release.

## Google Play (Android, Wear OS, TV, Automotive, XR)
- From **31 Aug 2026**, new apps and updates must target **Android 16 (API 36)**; extensions may be requested through Play Console. Existing apps must target **API 35+** to remain available to new users on newer Android versions. Per form factor minimums differ: Wear OS and Automotive API 35, Android TV and XR API 34 (per Google's page as of mid-Jul 2026). Google moves this yearly: check the target-API page.
- Play App Signing + AAB; content rating questionnaire required; **Data safety** form must match real data practices; permissions declarations (e.g. background location, SMS/call log restricted); account deletion requirements; developer account verification and registration requirements evolve: check the current Play Console policy center.
- New personal developer accounts may need closed testing before production access: verify current numbers.
- Release track flow: internal → closed → open → staged production rollout.

## Other stores
- **Microsoft Store**: MSIX/packaged apps, certification, age ratings. · **macOS outside the Mac App Store**: Developer ID signing + **notarization** + hardened runtime. · **Windows direct distribution**: Authenticode code signing (reputation/SmartScreen). · **Linux**: Flatpak/Snap/deb/rpm/AppImage per audience.
- **Samsung Galaxy Store, Amazon Appstore/Fire TV, Roku Channel Store, LG Content Store, Garmin Connect IQ Store**: each has its own certification checklist and review time; read the current publishing guide before estimating the schedule.
- **Package registries** (npm, PyPI, crates.io, Maven Central): provenance, 2FA, signed releases; publishing is a Gate G3 action.

## Always
- [ ] Privacy policy URL, support URL, terms where required; account deletion path if accounts exist
- [ ] Screenshots/video per device class, localized metadata, release notes
- [ ] Reviewer instructions + test credentials (never real user data)
- [ ] Staged rollout plan, abort criteria (crash-free rate, ANR, error rate, key funnel), rollback/hotfix path
- [ ] Review-time buffer in the schedule (hours to several days; resubmissions happen)
