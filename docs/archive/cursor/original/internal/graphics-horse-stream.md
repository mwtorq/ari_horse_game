# Horse stream — graphics engine rewrite

**Branch:** `cursor/graphics-engine-rewrite-1fb9`  
**Commit:** `418a1d7` — `graphics(horse): denser organic loft, muscle masses, richer mane/tail`  
**File:** only `web-3d-game/src/game/horseModel.ts`  
**Check:** `npx tsc --noEmit` clean (with horse-only change)

## Geometric deltas

| Area | Before | After |
|------|--------|-------|
| Body control rings | 19 sparse | 27 organic (chest flare, barrel, haunch) |
| Dense Hermite stations | 52 | 72 + lateral swell + deeper belly sag |
| Body loft | radial 64, subdiv 6, n≈2.08 | radial **96**, subdiv **8**, n≈2.02 |
| Muscle bumps | ~0.028–0.036 peak | ~0.048–0.055 shoulder/haunch/stifle + chest/barrel |
| Neck | 8 ctrl, radial 56 | 10 ctrl, smoothRings×8, radial **72** |
| Head sections | 15 | 19; loft radial **72**, subdiv 7 |
| Eyes | R=0.024 almond dark | R=**0.027**, scale 1.28×0.82, head scale **1.0** |
| Natural mane | 38 stations × 7 layers, 10 groups | **52** × **10** layers, 12 groups; softer 5-step fall |
| Forelock | 9 locks | 13 locks |
| Tail | 7 segs × 15–20 locks | **8** segs × **22–28** locks; dock cover 14 |
| Legs | radial 44/36 | radial **52/42**, fuller muscle profiles |

Ranch palette ribbons unchanged (no pink). Coat shade/satin via existing `coatMaterial` + richer `shadeFn`.

## Screenshots

- `/opt/cursor/artifacts/gfx_after_horse.png`
- `/opt/cursor/artifacts/gfx_after_horse_side.png`
- `/opt/cursor/artifacts/gfx_after_eye.png`
- `/opt/cursor/artifacts/gfx_after_ride.png`
- copies under store `media/`

## Notes

Did not edit `avatar.ts`, `materials.ts`, or `world/*`. Did not merge/publish.

Follow-up on same branch: `de40507` integrator pass buried doll knee balls and raised coat roughness (matte) on top of this horse sculpt.
