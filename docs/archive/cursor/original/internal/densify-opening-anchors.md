# Densify `nyc` stream → NYC apartment anchors (spec addendum)

Addendum to [densify-data-format.md](/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/internal/densify-data-format.md) (owned by another worker; intended as its **§7**). Code: `HorseGame/OpeningScene3D.swift` (`OpeningAnchor`, `OpeningDensify3D`), branch `cursor/opening-densify-wiring`.

## Routing rule

- New stream id **`nyc`** (owned by the NYC apartment opening). Files: `soft_tips.nyc.pNN.json` (≤40 MB each) and `ranch_washers.nyc.bin`. Both loaders list `nyc` in `streamIds`.
- **Ranch** (`DensifySoftRuntime.applyAll`, `DensifyRanchRuntime.applyWashers`) loads every shard **except** `nyc`. The existing `opening` stream (ranch accents keyed to ranch places) renders on the ranch exactly as before.
- **NYC apartment** (`OpeningApartment3D`) loads **only** `nyc`, via `DensifySoftRuntime.tips(stream:)` and `DensifyRanchRuntime.records(stream:)`. It never reads `opening` or any other stream.
- Stream id = second dot-component of the file name (`soft_tips.nyc.p00.json` → `nyc`). Formats are unchanged (v1).

## Anchors

Apartment space: floor y = 0, window wall z = −2.6, the camera looks toward −z through the window, street y = −12.
A record's layout or offset is in **anchor units**. Meters = units × `scale`. The anchor half extents (in meters) clamp x and z; y is not clamped.
Washer ring and pipe radii are also multiplied by `scale`.

| `place` (tip) | `place_id` (washer) | origin (x, y, z) m | scale | half X / Z m | what it is |
|---|---|---|---|---|---|
| `windowSill` | 32 | (0, 0.93, −2.47) | 0.4 | 2.05 / 0.12 | two sill planter boxes |
| `coffeeTable` | 33 | (0, 0.445, −0.75) | 0.3 | 0.5 / 0.22 | table top (bouquet, stones) |
| `sideTable` | 34 | (1.35, 0.62, 0.5) | 0.3 | 0.2 / 0.2 | side table by couch |
| `floorCorner` | 35 | (−2.45, 0.36, −2.05) | 0.9 | 0.4 / 0.4 | big floor pot (fig) |
| `wallShelf` | 36 | (−2.86, 1.215, −0.6) | 0.25 | 0.08 / 0.6 | left-wall shelf (negative y = trailing) |
| `kitchenCounter` | 37 | (2.62, 0.92, 1.0) | 0.3 | 0.22 / 0.7 | herb pots |
| `fireEscape` | 38 | (0.9, 0.64, −3.3) | 0.55 | 1.15 / 0.4 | planters outside the window |
| `rooftopGarden` | 39 | (−3, −0.98, −33.5) | 1.4 | 6 / 3 | brownstone roof across avenue |
| `avenue` | 40 | (0, −12, −27.5) | 1.6 | 40 / 1.5 | far sidewalk (tree crowns need oy ≈ 5) |
| `skylineTerrace` | 41 | (16, 14.02, −64) | 2.4 | 8 / 2.5 | mid-rise podium terrace |

`place_id` = 32 + `OpeningAnchor.allCases` index. There is **no aliasing**: a `nyc` tip's `place` must be one of the anchor names above, and a washer's `place_id` must be 32–41. Anything else (including ranch ids 0–31 and `WorldPlace` names) is skipped and counted in `OpeningDensify3D.Summary.unmapped`.

## Rendering

Per anchor, all tips and washers are collected under one node. The node shares identical materials, lowers sphere and torus segment counts, and is baked with `flattenedClone()` into `openingDensify.<anchor>` under `openingAnchor.<anchor>`.

## Worker rules (`nyc` stream)

- Write only `soft_tips.nyc.pNN.json` and `ranch_washers.nyc.bin`, and author `place` / `place_id` from the anchor table above. Never write `opening` shards for apartment content.
- Seed: `scripts/seed_nyc_densify.py` overwrites `soft_tips.nyc.p00.json` (260 tips) and `ranch_washers.nyc.bin` (319 records). Later batches should append (new `pNN` parts, or appended records plus an updated header count), per the main spec.
