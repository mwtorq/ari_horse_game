# Lawn mow mechanic

## Answer for the user

**Previously:** no mow action. Ranch grass was decorative `InstancedMesh` blades only (weeds hide when debris is cleared; that is cleanup, not mowing).

**Now (PR #18, `cursor/lawn-mow-1fb9`):**

1. Buy **Push Mower** at Mark’s Equipment in town (**10 coins**).
2. On foot in the ranch yard, press **E** when prompted (“Mow the grass”).
3. Blades shorten via `grassHeightUniform` / `PlayerState.lawnHeight`; you get **Cut Grass** (feed as hay or sell to Mark).
4. Lawn grows back overnight (+0.38 per day roll, capped at 1.0).

Publish: proposed update for `horse-3d-play` from this branch — **preview only** until merged to default; then **Merge → Republish**.

## Graphics parallel

- PR #19 `cursor/obvious-graphics-pass-1fb9` — continuous horse/rider + soft ranch world.
- Before/after artifacts: `/opt/cursor/artifacts/gfx_obvious_*.png`.
- Independent of mow; do not block mow on graphics.

## Key files (mow)

- `web-3d-game/src/game/systems/shops.ts` — `lawn_mower`, `cut_grass`, Mark buyer
- `web-3d-game/src/game/systems/playerState.ts` — `lawnHeight`
- `web-3d-game/src/game/world/nature.ts` — `grassHeightUniform` in blade shader
- `web-3d-game/src/game/Game.ts` — `canMow` / `doMow`, E target, overnight grow
- `web-3d-game/src/game/menus.ts` — Controls help line
