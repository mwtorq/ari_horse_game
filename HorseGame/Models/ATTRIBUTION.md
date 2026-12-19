# 3D Model Attribution (v11 — web parity)

Hero horse and rider are **the same procedural builders** as the playable `web-3d-game` (`HorseModel` + `Avatar` in `dollKit` loft style). Baked to GLB/OBJ for SceneKit via `scripts/bake-v11-web-parity.mjs`.

## Horse — `morgan.glb` / `morgan.obj` (v11)

| Field | Value |
| --- | --- |
| Asset | In-repo `HorseModel` (lofted Morgan, western tack) |
| Source | `web-3d-game/src/game/horseModel.ts` |
| License | Project code (same as game) |
| Notes | Coat `morgan_bay`, tack `western_brown`. Seat from `seat_anchor.json`. Replaces Realtime Rancher / KayKit as the iOS hero. |

## Rider — `rider.glb` / `rider.obj` (v11)

| Field | Value |
| --- | --- |
| Asset | In-repo fashion `Avatar` (ride pose) |
| Source | `web-3d-game/src/game/avatar.ts` |
| License | Project code (same as game) |
| Notes | Default ranch look: red plaid, jeans, western boots, ponytail. Mount: parent to seat at `(0, -hipY, 0)` per `Game.mount`. **Not** KayKit Adventurers. |

## Environment (optional kit meshes)

Quaternius meadow/trees and Kenney barn kit remain CC0 for filler props where used. Web proofs use `buildWorld` from the playable game.

## Bake

`scripts/bake-v11-web-parity.mjs` + `web-3d-game/bake-export.html` export the live builders. Do not reintroduce KayKit as the hero rider.


## v11b — SceneKit textured load

- `morgan.usdz` / `rider.usdz` generated from the same GLB bake via `scripts/glb-to-usdz.mjs` (Three.js `USDZExporter`).
- SceneKit loads USDZ first so vertex colors and baseColor maps survive (OBJ dropped both).
- Lush environment pass: richer meadow carpet, softer sky (not blown white), warmer barn interior.
- Do not reintroduce KayKit as the hero rider.
