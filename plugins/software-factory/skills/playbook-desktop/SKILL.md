---
name: playbook-desktop
description: Playbook for desktop apps - Tauri vs Electron vs Flutter/Compose vs .NET vs Qt vs native, IPC security, auto-update, code signing, notarization and installers per OS. Use for installable Windows/macOS/Linux software.
disable-model-invocation: true
---

# Desktop playbook

## Choose
| Pick | When | Trade-offs |
|---|---|---|
| **Tauri 2** (Rust core + web UI) | new lightweight app, security-conscious, small installers, optional mobile targets | uses the OS webview (rendering differences), Rust needed for native logic, smaller ecosystem |
| **Electron** (Chromium + Node) | mature ecosystem, identical rendering everywhere, large existing web/Node codebase, many native-module needs | bigger bundles and memory, security discipline required |
| **Flutter desktop / Compose Multiplatform** | share UI with mobile | desktop conventions need extra care |
| **.NET** (WPF, WinUI 3, Avalonia, MAUI) | Windows line-of-business, rich native controls; Avalonia for cross-platform XAML | WPF/WinUI are Windows-only |
| **Qt (C++/QML)** | industrial, embedded-adjacent, performance-critical | licensing (LGPL/commercial), C++ cost |
| **Native** (Swift/AppKit/SwiftUI for macOS) | macOS-first, deep OS integration | one platform per codebase |
Published comparisons show Tauri bundles are a fraction of Electron's size; exact figures vary by test, so benchmark your own app.

## Architecture
Separate UI from core logic (testable library); typed IPC contract; long work off the UI thread; file/DB access in the core; settings and data in OS-standard directories; single-instance lock; crash and log capture with consent.

## Security
- **Electron**: `contextIsolation: true`, `nodeIntegration: false`, `sandbox: true`, strict CSP, preload exposes a minimal allowlisted API, validate every IPC message, never load remote content with Node access, keep Electron updated.
- **Tauri**: minimal capability permissions per window, restrict filesystem/shell scopes, CSP, validate command inputs in Rust.
- Auto-update only over HTTPS from a **signed** feed, verifying signatures; no arbitrary-code update channels.

## Packaging & distribution
- **Windows**: MSIX/MSI/NSIS; Authenticode code signing (certificate or cloud signing service) to avoid SmartScreen friction; Microsoft Store optional.
- **macOS**: Developer ID signing + hardened runtime + **notarization** + stapling; DMG/PKG; Mac App Store needs sandboxing.
- **Linux**: AppImage, `.deb`/`.rpm`, Flatpak/Snap; test on Ubuntu LTS and Fedora.
- CI matrix builds per OS/arch (x64, arm64); artifacts to a draft release; signing secrets only in CI secret stores.

## UX & quality
Native feel: menus, keyboard shortcuts, drag-and-drop, file associations, dark mode, high-DPI, accessibility APIs, localization. Test installers, upgrades from previous versions, and offline behavior; Playwright for webview UIs.
