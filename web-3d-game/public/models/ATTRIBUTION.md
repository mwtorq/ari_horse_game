# 3D Model Attribution (v7)

All hero and environment meshes below are **CC0 / public domain** (or equivalent dedication) and clearly redistributable for a commercial kids horse game. Sources were downloaded for this bundle; credit is optional under CC0 but recorded here for provenance.

## Horse — `morgan.glb`

| Field | Value |
| --- | --- |
| Asset | Horse from **Farm Animals Pack** |
| Author | **Quaternius** |
| License | [CC0 1.0 Universal](https://creativecommons.org/publicdomain/zero/1.0/) |
| Source URL | https://opengameart.org/content/lowpoly-animated-farm-animal-pack |
| Pack download | https://opengameart.org/sites/default/files/Farm%20Animals%20by%20%40Quaternius.zip |
| Author site | https://quaternius.com / https://www.patreon.com/quaternius |
| Notes | Retargeted (scale/orientation), ranch-neutral bay tint, `seatAnchor` added for rider parenting. |

## Rider — `rider.glb`

| Field | Value |
| --- | --- |
| Asset | **Rogue** from KayKit Character Pack — Adventurers |
| Author | **Kay Lousberg / KayKit** |
| License | CC0 1.0 (KayKit Game Assets) |
| Source URL | https://github.com/KayKit-Game-Assets/KayKit-Character-Pack-Adventurers |
| Notes | Single connected / skinned character mesh (not detached limb capsules). Materials re-tinted to ranch neutrals (no pink/Barbie). Scaled to seat on `seatAnchor`. |

## Meadow / trees — `meadow_clump.glb`, `tree.glb`

| Field | Value |
| --- | --- |
| Asset | Grass + Tree from **Nature pack vol.3** |
| Author | **Quaternius** |
| License | [CC0 1.0](https://creativecommons.org/publicdomain/zero/1.0/) |
| Source URL | https://opengameart.org/content/lowpoly-nature-pack |
| Pack download | https://opengameart.org/sites/default/files/Nature%20pack%20vol.3.zip |

## Barn kit — `barn_kit/*.glb`

| Field | Value |
| --- | --- |
| Asset | Wood walls, planks, stall, roof, fence from **Fantasy Town Kit 2.0** |
| Author | **Kenney** (www.kenney.nl) |
| License | [CC0 1.0](https://creativecommons.org/publicdomain/zero/1.0/) |
| Source URL | https://opengameart.org/content/fantasy-town-kit |
| Pack download | https://opengameart.org/sites/default/files/kenney_fantasy-town-kit_2.0.zip |
| Notes | Authored wood-plank / stall modular pieces — not a single flat wall. |

## Clouds — `cloud_puff.glb`

Soft multi-lobe volume authored for this project (procedural, no third-party mesh). Matte translucent lobes; not a single white smear slab.

## Grass atlas — `grass_blade_atlas.png`

Project-authored soft alpha blade atlas used with dense instancing on top of Quaternius clumps.

## Fallback generator

`scripts/bake-ios-models.mjs` remains available as a **fallback** loft/bake generator only. **v7 primary art is this CC0 import path** (`scripts/import-cc0-models.mjs`). Do not ship capsule/loft prototypes as the hero horse or rider.
