# iOS 3D v5 PNG literal scorecard (deep pass vs Horse Tales)

Sources (1280×720 RGB), build **1.2.0 / 121**:
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/ios3d-v5-pasture.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/ios3d-v5-barn.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/ios3d-v5-ride.png`

Reference:
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/references/horse-tales-emerald-valley-ranch.jpg`

Linux cannot capture SceneKit; proofs are Three.js `lushPreview.ts` (target SceneKit mirror). SceneKit sources also densified (grass tufts, cloud cards, ribbon mane, straw volume, wood grain textures, build 121).

---

## What changed in this deep pass

- Painted meadow carpet albedo + shorter InstancedMesh accents; soft alpha path texture
- Camera-relative cloud puffs with `toneMapped: false` (outdoor frames now have `RGB≥245` mass)
- Hide `maneRidge`; extra ribbon cards; matte coat (clearcoat 0)
- Forced seat wrap (thigh Z ±0.42, raised hips) — still clips in screenshots
- Barn: brighter wood map, board battens, volumetric straw flakes + hay piles, god-ray planes + spot
- SceneKit: denser tufts, soft path edge discs, cloud cards, more mane/tail ribbons, rider wrap, build **121**

---

## Literal per-shot notes

### `ios3d-v5-pasture.png`
Bay horse + plaid rider; barn behind. **Cloud:** elongated near-white card above rider (`RGB≥245` ≈ 54k). **Grass:** still sparse upright triangular/rect cards on flat green — painted carpet does not read as dense overlapping meadow; ground plane still visible between cards. **Mane:** thick blocky black mass. **Rider right leg clips through barrel.** Path not a soft Horse Tales edge (bottom p99 ΔRGB ≈ 125, max ≈ 542). Coat matte.

### `ios3d-v5-barn.png`
Interior aisle. Wood grain on walls more readable than v4 but still flat/repetitive. Straw = flat yellow cards + pad (not volumetric strands). God-ray = stacked translucent planes (readable intent, geometric). Mane = many stiff vertical strips (ribbon attempt). **Leg still clips into flank.** Floor grass cards bleed into aisle.

### `ios3d-v5-ride.png`
Same outdoor failures: sparse card grass, block mane, **limb clip**, flat barn slabs, one cloud card upper-right (`RGB≥245` ≈ 52k). Matte coat holds.

### Reference
Dense painterly meadow, soft sky with near-white cloud mass, soft path blend, flowing lock manes, legs outside barrel, weathered wood — cohesive product family illustration.

---

## Scorecard (A–H)

| # | Criterion | Score | Evidence |
|---|-----------|-------|----------|
| A | Dense meadow carpet (not sparse tufts on flat green) | **No** | All three: discrete card blades; base plane visible between. |
| B | Soft sky gradient + visible clouds | **Yes*** | Outdoor: gradient + near-white cloud masses (`w245` 52–54k). Barn: N/A interior. *Clouds still flat cards, not wispy painterly, but criterion “visible clouds” met outdoors. |
| C | Soft dirt path edge blend | **No** | Hard adjacent ΔRGB (max 500+; p99 125–151). |
| D | Horse matte coat (no plastic hotspot) | **Yes** | No hard white specular on brown coat. |
| E | Rider seated without limb clipping | **No** | Pasture/barn/ride: leg through barrel in all three. |
| F | Mane as many thin ribbons (not one block) | **No** | Outdoor = block mass. Barn = stiff strip cluster, not flowing locks. |
| G | Barn wood grain + volumetric straw | **No** | Grain improved but slab-like; straw still flat cards/pad. |
| H | Same product family as Horse Tales cover? | **No** | Still reads prototype/Roblox vs painterly family cover. |

---

## Verdict

| Scope | Result |
|-------|--------|
| **A–G pass count** | **2 / 7** (B*, D) |
| **H (family feel)** | **No** |
| **Ready for the user?** | **No** |

---

## Procedural ceiling (explicit)

Exhausted dense procedural mesh + materials for this pass (48k→painted carpet + short accents, ribbon mane extras, seat forcing, barn flakes/god-ray, SceneKit densify). **Hard ceiling without authored assets:**

1. **Morgan + tack + ribbon mane/tail as GLB/USDZ** (or equivalent authored curves) — merged procedural ribbons + crest always silhouette as a block outdoors; loft body still reads tubular at mid-distance.
2. **Fashion rider with ride skinning / authored bind** — capsule limb + joint fill cannot stay outside barrel under camera without clip; ball/peg reads persist.
3. **Meadow:** soft **alpha grass atlases** / terrain blend shaders (not opaque PlaneGeometry cards). Card grass will keep failing the “dense carpet” family test.
4. **Barn set:** authored wood trim, volumetric straw clumps, props — SCNBox + plane flakes remain pad-like.

SceneKit on-device capture still unavailable on this Linux agent; next proof after authored assets should be device/Simulator frames, not only `lushPreview`.
