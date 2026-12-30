# Rider / avatar graphics rewrite

**Commit:** `30b879bd52b88f03410a8410822e65c6e6291c98` — `graphics(rider): soft fashion-doll limbs, denser hair, fabric shade`  
**Branch:** `cursor/graphics-engine-rewrite-1fb9` (ancestor of tip; tip later includes horse/world commits)

## Files
- `/agent/repos/ari_horse_game/web-3d-game/src/game/avatar.ts`
- `/agent/repos/ari_horse_game/web-3d-game/src/game/systems/appearance.ts` (ranch neutrals only)

## Delivered
1. **Limbs** — `smoothProfile` + denser lathe radial (36–44); short sleeves / shorts / boots via `softCapsule`; softer shoulder/elbow/knee blends.
2. **Clothing** — `fabricShade` + `fabricPuff` on pelvis/torso lofts (radial 56); slight shell scale puff; separate `shirtCloth`/`pantsCloth` vertex-color mats.
3. **Hair** — denser crown/back spheres; long hair 3×18 locks; denser bangs/pony/bob/pigtails/short/elder.
4. **Face** — soft almond brown/hazel painted eyes (not blue Barbie orbs); softer 3D lids/lips.
5. **Appearance** — pink catalog hexes → dusty rose / mocha / cream / sage / oatmeal / tan ranch neutrals.

## Checks
- `npx tsc --noEmit` clean (web-3d-game)
- Screenshots: `/opt/cursor/artifacts/gfx_after_rider_face.png`, `gfx_after_rider_people.png`, `gfx_after_rider_ride.png`

## Note
Working-tree edits were wiped once by parallel stream activity before commit; final patch was applied atomically and committed immediately. Only exclusive rider files were committed.
