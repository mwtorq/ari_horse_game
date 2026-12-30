# Emerald Pasture world detail pass

Files: `web-3d-game/src/game/world/nature.ts`, `web-3d-game/src/game/materials.ts`. `npx tsc --noEmit` is clean. I did not commit or push. Someone else committed the tree while I worked, and `git status` was clean at the end.

## Collision with another worker
Worker `bc-db378c1a` (see `internal/graphics-world-pass.md`) edited `nature.ts` at the same time, and a commit or checkout also dropped my first draft of the grass, tree and rock code. I redid only the parts it hadn't covered, on top of its version. Its grass, wildflowers, multi-lump canopies, LOD tiers and 4096 shadow map are kept as they were.

I did change one of its choices: near crowns went from 44x30 segments (about 13k tris per tree, with 7 lumps) to 36x26. That keeps the near trees smooth and costs about 30% less on a Chromebook. Mid and far crowns are 28x20 and 24x16.

## materials.ts
- All canvas textures default to 512 px. The rug, quilt, shingle, plank and brick pixel sizes were scaled to match.
- grass, dirt, sand, wood and stone are rebuilt from wrapped soft blobs (`tileBlob`) and wrapped strokes (`tileStroke`).
  - The old linear-gradient bases did not tile, so repeated patches left visible seams; the new ones tile.
  - grass: broad value drifts plus very faint blade strokes.
  - dirt: pebbles and fine cracks.
  - sand: wind ripples.
  - wood: long vertical grain lines plus a few knots with soft growth rings.
  - stone: mottling, rust and lichen stains, thin veins.
- New `Textures.bark` (vertical fissures) and `Textures.leaf` (near-white mottled canopy dapple). The leaf texture is meant to be multiplied by the per-instance leaf color.
- Textures are still plain `CanvasTexture` sRGB maps, so they stay MeshStandard-friendly. The wood and bark bases were lightened after a test showed trunks rendering near-black once multiplied by a material tint.

## nature.ts (what I added)
- Sky: stronger layered sun bloom plus a faint horizon haze band.
- Clouds: 26 clouds (was 30), each merged into one mesh from 8-13 puffs (was 5-9) at 28-32 segments.
  - Puffs are tapered toward the ends of the cloud.
  - Draw calls stay at about one per cloud.
- Terrain vertex colors: low-frequency dry-grass patches plus fine value variation.
- Trunks: `bentTrunk` gives a root flare, a slight bend and a gentle taper. It is 24 radial x 6 height segments near and 14 x 3 far, with the bark texture. The trunk tint is now `0xc2a07c`.
- Rocks: `stoneGeo` builds the stones.
  - The icosahedron has its vertices merged before the normals are computed, so shading is smooth instead of faceted.
  - Detail is 5 near the ranch and 3 beyond it, chosen per tile.
  - Lumps come from low-frequency noise, each rock gets a non-uniform scale, and there is a planar UV map.
  - The stone texture is multiplied by a per-instance tint (warm or cool grey, light value).
- Pines and grass are the other worker's versions.

## Verification
- `tsc` passes.
- I took headless swiftshader screenshots with a throwaway harness, since removed. The first two showed the sky, clouds, grass and trees rendering without errors.
  - The first run showed the near-black trunks and dark rocks.
  - I then lightened the bark and wood bases and the rock instance tint.
  - My last screenshot attempt timed out, so those lightening tweaks have not been re-checked in an image.
- Worth a quick in-game look at trunk and rock brightness.
