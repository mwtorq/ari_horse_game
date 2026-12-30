# Obvious soft organic ranch world

**Branch:** `cursor/obvious-graphics-pass-1fb9`  
**Commit:** `9170d31617a3b1976eae1e1960618c8697f4ac76`  
**Message:** `graphics(obvious): soft organic ranch world`  
**Scope:** `web-3d-game/src/game/world/**` + `materials.ts` grass/dirt textures only  
**Left alone:** parallel `avatar.ts` WIP (unstaged); no horseModel/preview edits

## Blatant visual deltas

1. **Walls no longer AABB slabs** — `wallWithOpenings` uses heavy `beveledBoxGeo` panels; dense half-round board battens on every exterior face
2. **Barn/house corners fat + round** — thicker tapered posts with sphere caps; terracotta barn red (`0xa84838`) not pink; stronger roof bevels/fascia
3. **Fences unmistakable** — fat flared round posts + wood caps; **3** tapered soft rails per span (was 2); cream rails / brown posts
4. **Nature fills empty green** — grass 36k→52k + denser cross; tufts 2.2k→6.4k + 4.2k micro layer; bushes 480→1100; golden HSL blades
5. **Terrain painterly ranch** — ochre/sage/cream vertex washes + cream material tint; grass canvas ochre-based (not lime); warm hemi ground

`npx tsc --noEmit` clean.
