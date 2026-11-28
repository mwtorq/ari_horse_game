# 3D Model Attribution (v8)

All hero and environment meshes below are **CC0 / public domain** (or equivalent) and clearly redistributable.

## Horse — `morgan.glb` (v8)

| Field | Value |
| --- | --- |
| Asset | Horse from **Realtime Rancher's 3D Model Pack** |
| Author | OpenGameArt contributor (LD pack) |
| License | [CC0 1.0](https://creativecommons.org/publicdomain/zero/1.0/) |
| Source URL | https://opengameart.org/content/realtime-ranchers-3d-model-pack |
| Notes | Higher-detail textured horse vs Quaternius low-poly interim. Retargeted to ~2.1m length, +X forward, matte coat. `seatAnchor` via withers fallback in `Horse3DNode`. |

## Rider — `rider.glb` (v8)

| Field | Value |
| --- | --- |
| Asset | **Rogue** from KayKit Character Pack — Adventurers |
| Author | Kay Lousberg / KayKit |
| License | CC0 1.0 |
| Source URL | https://github.com/KayKit-Game-Assets/KayKit-Character-Pack-Adventurers |
| Notes | Weapons/cape removed; seated bone pose stored in GLB. **Runtime proofs / iOS currently prefer a procedural seated ranch figure** (pelvis-at-origin, legs astride) because KayKit skinning often reads as bind-pose/unmounted in WebGL/SceneKit. GLB retained for a future baked-seat import. |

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
| Notes | v8 barn shell is coherently assembled (walls meet pitched roof). Kit pieces used for grounded stall props when available — not as floating wedges. |

## Clouds / grass atlas

Project-authored soft multi-lobe cloud volume + soft alpha grass atlas.

## Fallback

`scripts/bake-ios-models.mjs` remains **fallback only**. Primary art: CC0 import (`scripts/import-cc0-models.mjs` / `prepare-v8-models.mjs`).
