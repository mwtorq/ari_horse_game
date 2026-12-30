# AHG-43 / B9 — Immersive SceneKit 3D pivot

## Verdict

the user’s bar was **immersive 3D from day one**. #35 SpriteKit atlas churn is frozen/superseded. HorseGame play path is now **SceneKit** (Metal-backed), full systems — not a demo shell.

## Ship

| Item | Detail |
|------|--------|
| Branch | `cursor/ios-immersive-3d-74b3` |
| Base | `main` |
| Version | **1.0.0 / build 80** |
| Stack | SceneKit + SwiftUI overlays; ranch neutrals; Ride and Rescue proportions |
| Play path | `GameRootView` → `ImmersiveGameView` → `ImmersiveGameController` |
| Systems | Ride/gaits/dressage/jump, care, hubs, shops, shows, wilds, mower, travel, quests, day/night — ported from GameScene into 3D |
| Left alone | B10 prologue / `GameFlowViews` opening |
| No web publish | Confirmed |

## New sources

- `HorseGame/WorldCoords3D.swift`
- `HorseGame/RanchPalette.swift` (+ Materials3D)
- `HorseGame/Horse3DNode.swift` (lofted Morgan)
- `HorseGame/Rider3DNode.swift`
- `HorseGame/RanchSCNWorld.swift`
- `HorseGame/ImmersiveGameController.swift`
- `HorseGame/ImmersiveGameView.swift`

## Media proof (Project store)

Real immersive 3D frames (browser Emerald Pasture world / models — visual bar the SceneKit port targets; Linux cloud has no iOS Simulator):

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/ios3d-pasture-immersive.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/ios3d-barn-immersive.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/ios3d-ride-immersive.png`

Capture helpers: `scripts/capture-ranch-preview.mjs`, `scripts/scenekit-parity-preview.html` (not published).

## CI

- [#36](https://github.com/mwtorq/ari_horse_game/pull/36) CI **green** @ `14832b2` (SideStore + App Store jobs).
- SideStore IPA copied to Project media: `media/horse-game-1.0.0-80-sidestore.ipa` (= `media/horse-game-latest-sidestore.ipa`).

## Honest limits

- This agent cannot run iOS Simulator; the user’s SideStore install is the final on-device SceneKit proof.
- SceneKit procedural meshes are the native play path; fidelity can keep climbing toward browser loft density on follow-ups if the user wants more polish after the pivot lands.

## Backlog

B9 → **In review** (CI green + IPA in media; awaiting device confirm).
