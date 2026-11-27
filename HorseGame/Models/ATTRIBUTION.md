# 3D Model Attribution (v10)

All hero and environment meshes below are **CC0 / public domain** (or equivalent) and clearly redistributable.

## Horse — `morgan.glb` (v8+)

| Field | Value |
| --- | --- |
| Asset | Horse from **Realtime Rancher's 3D Model Pack** |
| Author | OpenGameArt contributor (LD pack) |
| License | [CC0 1.0](https://creativecommons.org/publicdomain/zero/1.0/) |
| Source URL | https://opengameart.org/content/realtime-ranchers-3d-model-pack |
| Notes | Higher-detail textured horse. Retargeted to ~2.1m length, +X forward, matte coat. `seatAnchor` via withers fallback in `Horse3DNode`. |

## Rider — `rider.glb` (v10)

| Field | Value |
| --- | --- |
| Asset | **Rogue** from KayKit Character Pack — Adventurers |
| Author | Kay Lousberg / KayKit |
| License | CC0 1.0 |
| Source URL | https://github.com/KayKit-Game-Assets/KayKit-Character-Pack-Adventurers |
| Notes | Weapons/cape stripped. **Sit_Chair_Pose** applied, legs widened for astride, skin baked to a static mesh. Albedo recolored toward ranch neutrals (warm plaid / jeans). Pelvis at origin for `seatAnchor`. Baked via `scripts/bake-v10-riding-rider.mjs`. OBJ+MTL for SceneKit ModelIO. |

## Meadow / trees — `meadow_clump.glb`, `tree.glb`

| Field | Value |
| --- | --- |
| Asset | Grass + Tree from **Nature pack vol.3** |
| Author | Quaternius |
| License | CC0 1.0 |
| Source URL | https://opengameart.org/content/lowpoly-nature-pack |

## Barn kit — `barn_kit/*.glb` (optional detail)

| Field | Value |
| --- | --- |
| Asset | Fantasy Town Kit 2.0 wood pieces |
| Author | Kenney |
| License | CC0 1.0 |
| Source URL | https://opengameart.org/content/fantasy-town-kit |

## Clouds / grass atlas

Project-authored soft multi-lobe cloud volume + soft alpha grass atlas.

## Fallback

`scripts/bake-ios-models.mjs` remains **fallback only**. Primary rider bake: `scripts/bake-v10-riding-rider.mjs`.
