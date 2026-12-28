# Densify `worldmap` stream → 3D world map anchors

Addendum to [densify-data-format.md](densify-data-format.md) (format v1, unchanged). It defines how the SceneKit world map
(`WorldMap3DView`, branch `cursor/worldmap-3d-densify`) applies the `worldmap` stream. Implementation:
`HorseGame/DensifyWorldMapRuntime.swift`. Python mirror and preview: `scripts/worldmap_densify_preview.py`.

## Inputs

- `DensifyData/soft_tips.worldmap*.json` (any `pNN` shards, sorted by name) and `DensifyData/ranch_washers.worldmap.bin`.
  The bundle root is also checked.
- The map has its own tolerant decoder:
  - Missing layout keys (`cols`, `y`, `ox0`, …) and missing part fields get defaults.
  - Unknown places are counted as unresolved and skipped.
  - Duplicate tip ids are deduped by FNV-1a of `id|prefix`. The ranch's prefix-group dedupe is not used.
- Layout offsets follow the ranch rule exactly: a 4-column grid when `cols == 4`, a step is nonzero and `count > 1`; else a line when a step is nonzero; else a single point. A missing `cols` means 1.

## Record → map anchor (region)

Records stay ranch-authored: `place` / `place_id` uses the v1 table (0–22 = `WorldPlace.allCases`, 23–31 aliases).
Each place resolves to a map scatter region:

| place / place_id | region | center (x, z) m | annulus m | acceptance |
|---|---|---|---|---|
| `beach` (18) | seaBeaches | whole west coast | — | 4 < sea distance < 110, x < 400, not city or tundra (west coast, Silver Bay, NW basin rim) |
| `wildMeadow` (17) | prairie | (1150, 1250) | 0–650 | land, outside the farm and venue keep-outs |
| `townPlaza` and the 7 shops, `town`, `plaza`, `rosaStable`, `juanStable`, `frankStable` | townOutskirts | (118, 12) | 80–480 | land, outside the town wall (r 76) and the ranch and venues |
| `house`, `barn`, `pasture`, `washRack`, `lawn`, `orchard`, `gardenPlots`, `well`, `garden` | homeRanch | (0, 0) | 60–220 | land |
| `forest` | normalForest | (-180, -1280) | 0–380 | forest mask > 0.35 |
| `cave` | caveRidge | (40, -2200) | 30–160 | land |
| `jumpArena`, `dressageArena`, `jumpCourse`, `oliviaStable` | showsEast | (736, -36) | 30–140 | land |
| `barrelArena`, `raceTrack` | trackWest | (-160, 580) | 70–200 | land |

Every land region also rejects water (signed distance ≤ 12 m), desert, tundra and city.

## Placement (deterministic)

1. Each region has a pool of up to 2048 accepted points. They are drawn with `WorldMapRNG(seed: (region index + 1) × 104729)`, uniform over the annulus area.
2. The record key is FNV-1a 64 of `id|prefix` for tips and `washer|<place_id>|<record index>` for washers. The base point is `pool[key % count]`, plus jitter: angle from `(key >> 20) & 0xFFFF`, radius up to 14 m from `(key >> 40) & 0xFFFF`.
3. Offsets are multiplied by 30 (`offsetScale`). If the result lands within 2 m of water, the record falls back to its base point.
4. Sizes are multiplied by 30 for tips and 20 for washers.
5. Blobs rest on the terrain: y = `WorldMapTerrain.height` + 0.55 × the vertical radius. Washers also add `oy` × 3.
6. Washer colors follow the v1 palette mapped to `RanchPalette`; `mat_kind` 5 renders as hay. A torus (`pipe > 0`) becomes a flat disc blob with radius ring + pipe.

## Level of detail

Each blob is a 6-vertex octahedron. All blobs merge into two vertex-colored meshes, `worldmapDensifySoft` and `worldmapDensifyWashers`, so there are two draw calls.

The tip budget is 160,000 blobs. The first level that fits is used:

1. every layout instance
2. one blob per (tip, part channel): centroid offset, footprint radius × √count
3. one clump per tip: count-weighted centroid, radius and color, footprint × √total / 2.2
4. clumps with stride sampling

Washers have a separate budget of 140,000, with stride sampling above it.

The HUD caption shows `Densify worldmap · <tips> tips · <washers> washers · LOD <level>`.

## Current store stream (checked with the preview)

`internal/densify-shards/worldmap/` has p01–p04 and the washer bin:

- 56,500 tips with 2,373,000 instances, so the clump level applies (56,500 blobs).
- 113,000 washers, all rendered.
- Places: `beach`, `wildMeadow`, `townPlaza`; washer place_ids 5, 17, 18.

The preview is [worldmap-densify-preview.png](worldmap-densify-preview.png), with densify blobs in magenta.

## Caveats for producers and integrators

- The worldmap shards omit `cols` on non-grid layouts. The ranch decoder (`DensifySoftRuntime.Tip.Layout.cols: Int`) fails on the whole shard, and asserts in Debug builds, if these shards are bundled.
- The ranch loaders also glob every stream, so a decode that succeeded would add about 2.4M ranch nodes.
- So before the stream is copied into `HorseGame/DensifyData`, one of two things must happen:
  - the ranch loaders exclude `worldmap`, or
  - producers emit `cols`.
- The shards are not in the repo yet. Packaging must copy them from the store.
