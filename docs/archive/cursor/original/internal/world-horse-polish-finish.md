````markdown
---
cursor:
  subagentId: "bc-b9cc8572-b240-5a4c-baa9-150fc431723c"
---

# World + horse polish finish

Owned files only; **no commit / no push** per assignment.

## Upgrades landed

### `nature.ts` — natural daylight + smoother foliage
- Sky/horizon/fog/lights de-pinked: cool blue hemi (`0xe8f2ff`), warm white ambient, soft cool fill; spring tint meadow green (`0xe8f4dc`) not pink.
- Sky sphere `96×48`; clouds `24×18` segs.
- Grass: blade `0.16×0.58` with **7** height segs; **28k** primary + **55%** cross layer; softer tip alpha.
- Trees: crowns `32/20` near, `20/14` far; pine cones `24` / `16`; trunks radial `16`.
- Rocks: dodecahedron detail `3`.

### `dollKit.ts`
- Loft defaults `radial 28` / `subdiv 5`.
- Limb / softCapsule default radial `22`.
- `strand()` denser profile (14 pts), default radial `26`, smoother wave.

### `horseModel.ts`
- Body loft radial `40`; legs/joints/hooves/ears bumped (typically 18–28).
- Mane/tail already multi-`strand` locks; radials raised (mane ~16–18, tail bundles **18**).
- Thin tack straps lofted to 10–12.
- `setCondition` uses roughness/metalness only (MeshStandard — no clearcoat/sheen).

### `materials.ts`
- Softer painterly wood + stone washes (softBlob, less hard strokes).

### `main.ts` / `Game.ts`
- Left at PCFSoftShadowMap + pixel cap **2** (already present).

## `tsc`
```
cd web-3d-game && npx tsc --noEmit
→ exit 0
```

## Still open (out of scope / residual)
- Places/avatar/menus not touched.
- Far LOD trees still lower-poly by design.
- Chromebook adaptive pixel drop can still soften edges under load.
- Decorative braids/rosettes still sphere-bead based (not strand locks).
````
