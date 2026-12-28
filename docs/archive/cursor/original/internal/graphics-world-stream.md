# Graphics WORLD stream — ranch scenery de-Minecraft

**Branch:** `cursor/graphics-engine-rewrite-1fb9`  
**Commit:** `f50bb357fc37309aea47b66fde576c02ef2d1f9f`  
**Message:** `graphics(world): beveled ranch buildings, soft fences, denser foliage`  
**Scope:** only `web-3d-game/src/game/world/**` (horse/avatar/materials/Game untouched)

## What changed

| Area | Change |
|------|--------|
| `worldGeo.ts` (new) | `beveledBoxGeo`, `taperedPostGeo`, `softRailGeo`, `addBoardRhythm` |
| `builders.ts` | Re-export helpers; rounded/tapered fence posts + soft rails; feathered path strips/discs; tapered sign posts |
| `barn.ts` | Board battens, soft corner posts, beveled gambrel + fascia, rounded troughs, tapered well/wash posts |
| `house.ts` | Board rhythm, soft roof/eaves/soffit, tapered porch posts/round rails, terracotta mailbox, ranch bloom colors |
| `courses.ts` | Soft jump standards/rails/boxes; cream dressage rail; sage letter bushes |
| `nature.ts` | Golden-sage terrain; soft dirt apron falloff; grass tufts + fence-line bushes |
| `places.ts` | Soft gate posts/rails; dirt apron discs; terracotta/cream stand awning |
| `world.ts` | Soft weed tufts; tapered pasture shelter |

## Verification

- `npx tsc --noEmit` — pass (world-only; parallel avatar edits restored before commit)
- Gameplay layouts / interact positions unchanged

## Screenshots

Not captured this pass (no headless harness run). Prior art baselines remain under `/opt/cursor/artifacts/`.
