---
name: playbook-game
description: Playbook for games and real-time graphics - engine choice (Unity, Godot, Unreal, web), core-loop prototyping, performance budgets, data-driven design, input, saves, monetization compliance and platform builds. Use for game projects.
disable-model-invocation: true
---

# Game playbook

## Engine choice
- **Unity (C#)**: mobile/cross-platform 2D/3D, large asset store and talent pool; check current licensing/runtime-fee terms.
- **Godot (GDScript/C#)**: open-source, lightweight, strong 2D, growing 3D; no royalties.
- **Unreal (C++/Blueprints)**: high-fidelity 3D, larger teams and hardware.
- **Web (Phaser, Three.js, PlayCanvas, Babylon.js)**: instant distribution, small scope, share via URL.
Choose from the target platforms, team skills and art style, not hype. Verify current versions, LTS status and licenses.

## Process
1. **Prototype the core loop first** (a day to a week); decide if it's fun before building content.
2. Vertical slice → content production → polish → certification.
3. Define **budgets** per target device: frame time (16.6 ms @ 60 fps), memory, draw calls, download/build size, battery.
4. Profile early and often on the weakest device; fix with pooling, batching, LODs, atlases, async loading.

## Code & data
Data-driven design (configs, ScriptableObjects/Resources); separate simulation from presentation; deterministic simulation for multiplayer/replays; input abstraction (touch, gamepad, keyboard, remote); localization from day one; versioned save files with migration; analytics events for funnel and balance.

## Multiplayer
Pick authority model early (client-authoritative vs server-authoritative); latency compensation; anti-cheat proportional to stakes; backend via Nakama/PlayFab/Photon/own; test with simulated packet loss.

## Monetization & compliance
IAP via platform billing; ads SDK consent and age gating; children's privacy (COPPA/GDPR-K), loot-box regulations and rating questionnaires; accurate store data declarations.

## Builds & CI
Automated builds per platform (Unity Build Automation/GameCI, Godot export presets), signing, store-specific packaging (AAB, IPA), console certification requirements handled by the studio's platform accounts.

## Testing
Engine play-mode/edit-mode tests for logic, deterministic simulation tests, automated smoke runs, soak tests for memory leaks, device-farm or manual device matrix, **playtests** for feel (cannot be automated).
