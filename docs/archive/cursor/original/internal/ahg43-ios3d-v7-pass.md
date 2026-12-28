# AHG-43 / B9 — iOS immersive 3D v7 pass

**Build:** 1.2.0 / **140**  
**Branch:** `cursor/ios-immersive-3d-74b3`  
**PR:** https://github.com/mwtorq/ari_horse_game/pull/36  
**Status:** B9 **In progress** — not the user-ready / not Horse Tales family-pass yet.

## Mandate

Stop shipping loft-bake capsule heroes. Import CC0 game-ready horse + connected rider; densify meadow; modular barn wood; proofs `ios3d-v7-{pasture,barn,ride}.png`.

## What landed

### Primary art path (CC0 import)

- New `scripts/import-cc0-models.mjs` — **primary** hero/env art pipeline.
- `scripts/bake-ios-models.mjs` marked **fallback only** (not hero).
- Attribution: `HorseGame/Models/ATTRIBUTION.md` (+ web copy).

| Asset | Source | License |
| --- | --- | --- |
| `morgan.glb` | Quaternius Farm Animals (Horse) via OGA | CC0 |
| `rider.glb` | KayKit Adventurers — Rogue | CC0 |
| `meadow_clump.glb` / grass | Quaternius Nature pack vol.3 | CC0 |
| `tree.glb` | Quaternius Nature pack vol.3 (+ trunk helper in preview) | CC0 |
| `barn_kit/*` | Kenney Fantasy Town Kit 2.0 | CC0 |
| `cloud_puff.glb` | Project multi-lobe volume | — |

### Integration

- Retarget: horse length on +X, `seatAnchor` at withers; rider scaled to seat; ranch-neutral material tint (no pink).
- Rider is a **single connected/skinned** KayKit mesh (weapons hidden in lush preview).
- iOS: `BundledModel3D` supports `barn_kit/` subdirectory; `Horse3DNode` reads baked `seatAnchor`.
- Meadow density ~6–8× prior clump counts + dense grass-atlas instancing in web proof.
- Barn: Kenney wood walls / planks / stall / doorway + pitched plank roof sheets (not one flat wall).

### Proofs

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/ios3d-v7-pasture.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/ios3d-v7-barn.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/ios3d-v7-ride.png`
- Also copied under `/opt/cursor/artifacts/`

Capture: `scripts/capture-ios3d-v7.mjs` (Three.js lushPreview proxy — Linux cannot run SceneKit).

### CI / loader

- Prior build 130 Model I/O crash fixed (`SCNNode(mdlObject:)` path retained).
- Build bumped **130 → 140**.

## Honest visual gaps (why not the user-ready)

- Quaternius horse is still clearly low-poly / faceted vs Horse Tales organic Morgan.
- KayKit rogue reads as fantasy adventurer (even with weapons hidden) vs fashion ranch kid.
- Barn kit assembly is modular wood panels but still reads blocky vs authored Horse Tales barn interior.
- Rider seating improved on pasture; barn/ride framing still needs device SceneKit validation.
- Family test vs Horse Tales Emerald Valley / Ride & Rescue would **not** pass yet.

## Do not claim

- the user-ready  
- B9 Review  
- B10 work  
- Web publish
