# Emerald Pasture — Graphics Engine Rewrite Plan

**Goal:** Replace the current blocky / Minecraft-adjacent look with a **Barbie-shape, natural ranch** visual language — sculpted organic forms, soft satin materials, ranch neutrals (no pink theme), readable at paddock distance and close-up.

**Status:** In progress. Live tip at plan start: `main@b81c8b1` (gaits fixed). Before baselines: `/opt/cursor/artifacts/gfx_before_horse.png`, `gfx_before_ride.png`.

---

## 1. Why prior passes failed

| Attempt | What changed | Why it still read “unchanged / blocky” |
|--------|----------------|----------------------------------------|
| Color / palette swaps | Grass gold, roof terracotta, eye tint | Silhouette & mesh density unchanged — still reads as toy primitives |
| “Obvious art v2” | Huge blue eyes, bold blaze, doll head scale | Cartoon overlay on same blocky body; user rejected Barbie-*eyes*, not Barbie-*shape* |
| Micro eye/radius tweaks | Local R/scale edits | Invisible at ranch camera distance |
| Canvas material polish | Soft blobs on existing boxes | Materials can’t hide low-poly boxes, fence posts, barn slabs |

**Root cause:** The world and characters are still assembled from **low-segment boxes, cylinders, and sparse lofts**. A full rewrite must change **geometry density + silhouette + lighting**, not just hex colors.

---

## 2. Target look (acceptance)

**Barbie-shape natural ranch** means:

1. **Organic silhouettes** — horse/rider read as continuous curves (no box limbs, no slab barns).
2. **Soft satin coat / fabric** — MeshStandard with controlled roughness, subtle vertex shade, soft AO via shade fns — not flat unlit plastic.
3. **Ranch neutrals** — bay/chestnut/black coats; sage, ochre, cream, weathered wood, terracotta; **no pink / no purple glow**.
4. **Readable distance** — at camDist ~5–9m, muscle masses, mane volume, and roof edges are obvious vs today’s before shots.
5. **Not photoreal AAA** — still stylized fashion-doll proportions + painterly textures; just **not voxel/Minecraft**.

### Measurable visual deltas (pass/fail)

| Check | Before (fail) | After (pass) |
|------|----------------|--------------|
| Horse body | Visible faceted barrel / tube legs | Continuous lofted skin; shoulder/haunch masses read in 3/4 view |
| Horse mane/tail | Sparse ribbon sticks | Dense lock volume, soft fall |
| Eyes | Either Barbie-blue orbs or tiny marbles | Natural dark almond, mid-size, recessed |
| Rider | Boxy torso / stick limbs | Soft capsule limbs, fashion proportions, fabric shade |
| Barn / house | Axis-aligned boxes | Beveled eaves, board rhythm, soft trim — no pink |
| Terrain / grass | Flat green plane + sparse props | Layered ground tex, denser soft foliage clumps |
| Fences / rails | Single cylinders / boxes | Rounded posts, rail taper, soft wood grain |
| Lighting | Flat hemisphere | Soft sun + fill; gentle contact shadow; ACES kept |

**Proof required:** side-by-side before/after for horse, ride, ranch wide, barn. Ship only after audit.

---

## 3. Architecture approach

Keep **Three.js + procedural canvas textures + loft/ribbon kit** (no GLTF dependency for v1 rewrite). Upgrade the *generators*, not the engine brand.

### Layers

1. **`dollKit` / geometry kit** — higher default radial/subdiv; beveled boxes; softCapsule everywhere limbs/props allow; optional crease-free merge.
2. **Horse (`horseModel.ts`)** — denser BODY/HEAD rings; richer muscle bumps; mane/tail lock count ↑; natural eyes (already mid-size); coat shade + satin.
3. **Rider / NPCs (`avatar.ts`)** — soft limbs, denser hair strands, clothing loft/drape instead of box sheets where cheap.
4. **World (`world/*`, `nature.ts`, `barn.ts`, `house.ts`, `terrain.ts`, `builders.ts`)** — replace slab buildings with beveled / lofted shells; denser foliage; path/dirt apron polish.
5. **Materials / renderer (`materials.ts` + Game renderer setup)** — ranch palette tokens; better anisotropy; soft fog; shadow bias tune; optional contact-ish ground darken.

### Non-goals (this rewrite)

- Pink Barbie theme, bloom/glow stacks, Inter/default UI restyle
- Photoreal PBR asset packs / paid stores
- Breaking gameplay, physics colliders (keep approx bounds; visual mesh can be denser)

---

## 4. Phases

### Phase 0 — Baseline & branch
- Capture before screenshots (done: `gfx_before_*`)
- Branch `cursor/graphics-engine-rewrite-1fb9` from `main`
- Freeze gait/dressage behavior (no regression)

### Phase 1 — Materials & renderer pass (foundation)
- Ranch CSS-less palette constants in `materials.ts`
- Soften ground, wood, metal; reduce hard albedo banding
- Renderer: shadow map quality, tone mapping exposure, mild fog
- **Delta:** same meshes look less plastic / less Minecraft flat

### Phase 2 — Horse sculpt rewrite
- Increase loft radial (e.g. 64→96 body where needed), denser BODY_CTRL
- Stronger but smooth muscle bumps; continuous points fade
- Mane/tail: more locks, softer ribbon width falloff
- Eyes: keep natural dark; ensure readable at mid camera
- **Delta:** horse no longer reads as tubes + spheres

### Phase 3 — Rider / avatar rewrite
- SoftCapsule limbs, denser hair, clothing with shade + slight puff
- Hands/face: less flat discs; soft eye/lip like fashion doll (not blue Barbie horse eyes)
- **Delta:** rider matches horse polish level

### Phase 4 — World / architecture rewrite
- Barn, house, arenas: beveled plates, corrugated/board UVs, soft roof thickness
- Fences, troughs, jumps: rounded profiles
- Nature: denser soft trees/bushes; golden grass tufts; path blending
- **Delta:** ranch stops reading as Minecraft build

### Phase 5 — Integrate, audit, ship
- Merge subagent work; resolve conflicts; `tsc`
- After shots vs before; reject if deltas weak
- Commit, push, PR → `ongoing`/`main`, propose `horse-3d-play` publish

---

## 5. Parallel workstreams (subagents)

| Stream | Owner files | Deliverable |
|--------|-------------|-------------|
| **Horse** | `horseModel.ts`, eye/mane bits | Sculpt + mane/tail + coat readability |
| **Rider** | `avatar.ts`, appearance hooks | Soft fashion-doll body/clothes/hair |
| **World** | `world/*`, `nature.ts`, builders | Buildings, fences, foliage, paths |
| **Materials/renderer** | `materials.ts`, Game renderer init | Palette, fog, shadows, shared mats |

Integrator (this agent): merge order Materials → Horse → Rider → World, audit screenshots, publish.

---

## 6. Risk & perf

- Higher segment counts → watch draw calls; merge geos where already patterned
- Keep Rapier colliders on simple proxies
- Cap particle/foliage instances; prefer merged ribbon batches

---

## 7. Done definition

- [x] Plan published (this doc)
- [x] Four streams landed on rewrite branch (`d0d0956` materials, `30b879b` rider, `f50bb35` world, `418a1d7` horse + `de40507` integrate)
- [x] Before/after proof in `/opt/cursor/artifacts/gfx_before_*.png` / `gfx_after_*.png`
- [x] `tsc` clean; gaits still work (untouched in rewrite)
- [x] Merged to `main` @ `de40507`; `horse-3d-play` publish proposed

**Ship gate:** geometry + materials rewrite (not color-only). Further polish (fur maps, world in-game wide shots) can follow as incremental passes.
