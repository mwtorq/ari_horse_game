# Rider avatar smooth pass

**File:** `/agent/repos/ari_horse_game/web-3d-game/src/game/avatar.ts` only  
**Checks:** `npx tsc --noEmit` clean. No commit/push (per assignment).

## What got smoother

- **Body lofts:** pelvis/torso radial 32, subdiv 4; neck radial 20; head sphere 56×40.
- **Limbs:** arms/legs radial ~20–24 with soft shoulder/hip/elbow/knee blend spheres; hands 22×16.
- **Hair:** denser crown/back/bangs; long fall radial 28 + `strand` ribbon locks; pony/pig/bun/braid segments raised; uses `hairMaterial` / `strand` from dollKit (read-only).
- **Accessories:** buckle → cylinder+torus; show collar → loft; apron → loft; heel/lace → cylinders. Phone body still BoxGeometry.

## APIs kept

`Dress`, `dressFromLook`, `Avatar`, `update`, `makeAvatar`, `setHelmet`, `attachPhone`, `AVATAR_HEIGHT`.
