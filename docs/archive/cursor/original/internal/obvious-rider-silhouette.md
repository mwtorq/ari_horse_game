# Obvious rider silhouette pass

**Commit:** `86188f5f73bb38784d756e4e87c619d50c93d9c3`  
**Branch:** `cursor/obvious-graphics-pass-1fb9`  
**File:** `/agent/repos/ari_horse_game/web-3d-game/src/game/avatar.ts` only  
**Checks:** `npx tsc --noEmit` clean in `web-3d-game`. Horse/preview WIP left untouched.

## Obvious silhouette deltas

1. **No peg-doll joint balls** — shoulder/elbow/knee/hip/ankle `SphereGeometry` balls removed; replaced with short `softCapsule` `jointFill` that matches limb radius (continuous flesh/cloth).
2. **Barbie-SHAPE proportions** — female hipY `0.96→1.06`, thigh `0.46→0.53`, shin `0.42→0.49`; waist cinched to `~0.048` vs hip flare `0.152`; taller `AVATAR_HEIGHT` `1.68→1.78`.
3. **Hair mass** — crown `0.112→0.138` + second crown shell + side shell; long-hair fall loft wider/longer; ribbon layers `3×18→4×24`; bangs denser (`15→22`).
4. **Fabric puff** — default puff `0.004→0.012`, torso/pelvis bump + shell scale (`~1.05`) so clothes read soft, not cardboard.
5. **Face** — hazel/brown iris hexes; almond painted eyes unchanged in approach (not block discs).

Ranch neutrals already in `appearance.ts`; no appearance edit needed.
