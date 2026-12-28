# Emerald Pasture world graphics pass (working tree only, not committed)

Files: `web-3d-game/src/game/world/nature.ts`, `web-3d-game/src/game/materials.ts`. `npx tsc --noEmit` exits 0. Not visually screenshotted (no browser tooling in the repo).
All exports are preserved: windUniform, buildSky, SkyRig, buildTerrain, buildWater, buildGrass, buildTrees, buildRocks, buildGates, currentSeason.

## Trees
| | before | after |
|---|---|---|
| Deciduous lumps per tree | 3 | near 7, mid 5, far 3 |
| Crown sphere segs | near 32x20, far 20x14 | near 44x30, mid 32x22, far 24x16 (LOD by distance from the ranch core: <=170, <=300, beyond) |
| Crown noise | 1 seed | 3 seeds plus an extra high-frequency term |
| Per-lump jitter | none | position jitter, random yaw, random squash |
| Lump color | random | lighter on top lumps and deeper green low, plus per-tree hue jitter |
| Leaf material | flat color | `Textures.leaf` map on top of the instance color, for a dappled canopy |
| Pine tiers | 4, cone 24x1 near and 16x1 far | 5 near and 4 mid/far; cone 36x10 near, 28x6 mid, 20x3 far, with a scalloped bell skirt, random yaw, lighter toward the top |
| Trunks | cylinder radial 16, wood texture | radial 24 (3 height segs) near, 20 far; bark texture |
| Far crown shadows | cast | none (far trees are never inside the 80m shadow frustum anyway) |

Near-tree vertex cost is roughly 1.9k per lump, so about 13k per deciduous tree. LOD keeps the 520 core trees as the only expensive ones. Mid and far trees are cheaper than near trees.

## Grass
- Primary blades 28000 -> 36000; crossed layer 15400 -> 18000 (total 43.4k -> 54k).
- About 55% of samples fall in the inner 42% square around the ranch, so the yard is much thicker.
- Blade is 17cm wide with 9 height segs (was 7). Its tip is now a rounded curve with a minimum 10% width, so there are no needle tips.
- Shader: the tip fade is smoother, and color darkens at the base and brightens toward the tip (0.6 -> 1.14). `windUniform` is kept.
- Instance color range is slightly wider.

## Wildflowers
- 1400 -> 3200 heads, placed in patches of 6-19 flowers within a 2.4m radius, mostly one or two colors per patch.
- Each flower now has a thin stem (3200 instanced cylinders).
- Palette: buttercup yellow, white, lavender and light lilac, sky blue, golden, cream, orange, and a rare poppy red. Pink 0xff8ab8 and salmon 0xff9a70 are removed.
- Head sphere is 16x12 (was 14x12), flattened.

## Lighting
- `sun.shadow.mapSize` is 4096 by default (was 4096 only on 8GB+/8-core hosts, otherwise 2048). It drops to 2048 only when `deviceMemory <= 2`.
- Shadow radius 5 -> 6, blurSamples 16.
- `PCFSoftShadowMap` ignores radius (the renderer lives in main.ts, which I did not touch).
- Hemi (0xe8f2ff sky, 0x90c878 ground), warm sun (0xfff4e4) and the cool fill are unchanged; no pink.

## materials.ts (grass, dirt, wood, stone, bark, leaf were already 512 with softBlob/tileBlob washes)
- Grass: +18 golden-warm washes, +16 cool shaded hollows, +70 small bright blotches, +14 clover/buttercup specks; blade strokes 700 -> 900.
- Dirt: +14 warm and +12 olive-gray soft washes, +36 pebble specks.
- Wood: +12 warm and +10 cool-gray vertical washes; grain lines 150 -> 210.
- Stone: +14 moss washes and +10 pale lichen washes.
- Canvas size unchanged at 512.

## Chromebook notes
- The deciduous-lump increase is limited to the core (near) tiles. The far ring is only 24x16 x 3 lumps.
- Grass is +24% instances. Flowers are +2.3x but tiny.
- If perf is a problem, the quickest levers are: `CANOPY_NEAR` length, the `crownLod[0]` segs, `count` in `buildGrass`, and the 4096 shadow.
