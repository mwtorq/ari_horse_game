# iOS 3D v3 screenshot visual audit

Sources (1280×720 PNG):
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/ios3d-v3-pasture.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/ios3d-v3-barn.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/ios3d-v3-ride.png`

Reference glanced after the three (contrast only):
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/references/horse-tales-emerald-valley-ranch.jpg`

---

## (A) Factual descriptions

### 1. `ios3d-v3-pasture.png` — outdoor pasture / barn exterior

**Camera:** High-angle, slightly isometric overlook of a paddock with a dirt path and barn.

**Geometry style:** Explicit low-poly primitives — boxes, cylinders, planes — with hard edges and no organic silhouette softening.

**Barn:** Large gabled box. Exterior walls read as dark reddish-brown vertical wood-plank texture on flat planes. Roof is a flat matte brown. Front opening framed with cream trim; three stall bays visible as dark brown partitions. Interior reads dim: a small yellow patch (straw stand-in), a black rectangular block, and one small white sphere as a ceiling light. No loft machinery, tack racks, or volumetric straw piles readable from outside.

**Horse:** Chestnut-brown body with black mane/tail and white lower-leg markings. Body is stiff and blocky; neck is a thick straight segment; legs are thin cylinders. No visible muscle volume, joint bulbs, or hoof cups — primitive articulated-looking assembly at best, not organic mesh.

**Rider:** Small seated figure: blue helmet, red jacket, tan pants. Limbs are thin unjointed sticks; no hands, no feet, no facial features — peg-doll / mannequin silhouette.

**Vegetation:** Flat dark-green ground with mottled fill. Sparse bright-green vertical needle/tuft grass. Occasional three-leaf flat plant clusters. Far left: a simple spherical green canopy (sphere bush/tree). No layered meadow density, no wildflower understory, no multi-height foliage beds.

**Fencing / path:** Dark posts with two white horizontal rails, many segments around the paddock. Long rectangular dirt-textured path away from the barn.

**Lighting / sky:** Flat solid vibrant blue sky — no clouds, no horizon gradient. Single directional key from upper-left casting soft-ish simple ground shadows. No clear fill or rim separation on horse/rider.

**Materials:** Mostly solid fills or single repeating textures (wood wrap, mottled green, dirt noise). Little albedo variation, wear, or roughness contrast.

---

### 2. `ios3d-v3-barn.png` — barn interior

**Camera:** Interior looking along stall row / open bay; loft plane above.

**Geometry style:** Same primitive vocabulary — rectangular wall/floor/ceiling planes, cylindrical posts, strip bars.

**Barn detail:** Dark vertical wood-grain image-wrap on walls (flat, not beveled boards). Floor is a flat dark brown plane with no straw scatter texture. Dark stall partitions with white horizontal bar strips. Raised dark loft plane holds three yellow rectangular blocks (hay-bale stand-ins). Right wall: three brown torus/ring shapes as wall mounts. Two floating white spheres near the ceiling as lights. Background through opening: green sphere on brown cylinder “tree.” Space reads largely empty — no saddles, bridles, pitchforks, feed buckets, or warm tungsten pools.

**Horse:** Center-left; brown cylindrical torso, smaller cylindrical neck, blocky rectangular head; thin straight cylindrical legs without joints/hooves. Rigid non-articulated primitive build.

**Rider:** Peg-doll on horseback — sphere head (no face), cylindrical torso, tube limbs; red-and-black checkered shirt, blue helmet. No hands/feet.

**Vegetation (interior):** Identical bright-green needle tufts scattered on the barn floor — same asset repeated, no height/color variation.

**Lighting:** Flat glow from the white spheres; unnatural, not window-shaft warm key. Shadows weak/simple.

**Materials:** Solid colors + simple wood wrap; yellow solid bale blocks; no PBR wear or material breakup.

---

### 3. `ios3d-v3-ride.png` — third-person ride down dirt path

**Camera:** Behind-the-horse chase cam down a straight brown dirt path toward a distant building and tree.

**Horse (rear):** Hindquarters resolve as a large, highly specular brown sphere (plastic gloss). Tail = thick rigid black tube strands. Legs = thin dark cylinders ending in simple blocks. No muscle flow or joint articulation from this angle — sphere + cylinders dominate.

**Rider (rear):** Peg-doll upright: black hemispherical helmet, red-and-black plaid shirt, thick brown vertical hair strands. No hands visible; no articulated shoulder/elbow/wrist.

**Building:** Featureless white-walled gabled box (two brown roof planes). No windows, doors, trim, or wood texture.

**Vegetation:** One stylized tree = stacked green cones on brown cylinder trunk. Grass = scattered bright-green flat rectangular planes standing vertically from a dark green untextured ground. No meadow layering.

**Fencing:** Thin brown posts + white horizontal bars (sharp rectangles).

**Lighting / sky:** Solid vibrant blue sky again. Harsh directional light from the right → long sharp black shadows left. No soft fill, no rim, no AO readable.

**Materials:** Path = repeating brown noise. Horse rump = high specular plastic. Most other surfaces solid color / basic shader.

---

## (B) Criteria pass/fail (evidence from the three shots)

| Criterion | Verdict | Evidence |
|-----------|---------|----------|
| Horse organic articulated vs cylinder/primitive | **FAIL** | Pasture: cylinder legs + blocky body/neck. Barn: cylindrical torso/neck, block head, stick legs. Ride: **spherical glossy rump**, tube legs/tail. |
| Rider fashion proportions with real limbs/hands/face vs peg doll | **FAIL** | All three: sphere/helmet head without face; tube limbs; no hands/feet. Clothing is color blocks (jacket/plaid/helmet) not tailored fashion mesh. |
| Vegetation layered meadow (no sphere bushes, not needle-only grass) | **FAIL** | Pasture: needle tufts + sphere tree. Barn: needle tufts on floor + sphere tree. Ride: vertical flat-plane grass + cone-stack tree. No layered meadow. |
| Soft key+fill+rim lighting, sky gradient not blown white | **FAIL** | Sky is solid saturated blue (not gradient; also not blown white). Lighting is single-source flat (pasture/barn) or harsh directional with hard black shadows (ride). No rim on horse/rider. |
| Barn textured wood/straw/bars/loft/tack/warm light vs empty grey corridor | **FAIL** | Exterior wood wrap exists; interior has loft + yellow blocks + white bar strips + wood wrap — but floor empty, no tack, no straw bed, lights are white spheres not warm shafts. Reads as sparse primitive set, not dressed barn. |
| Materials with variation vs solid colors | **FAIL** | Dominated by solid fills and single wraps; horse gloss is uniform plastic; no multi-map wear/variation across wood/coat/fabric/ground. |

**Score: 0 / 6 pass.**

---

## (C) Top 5 concrete visual fixes (side-by-side vs Horse Tales reference)

Reference (after the three): painterly semi-real ranch — organic horse musculature/joints, fashion-proportion rider with face/hands/boots, layered grass + wildflowers + leaf-cluster bushes, soft warm key with soft ground shadows and blue→pale horizon sky, textured irregular wood fence, distinct rock/water materials.

Highest-leverage fixes for the current shots:

1. **Replace horse primitives with an organic articulated mesh** — kill the spherical glossy rump and cylinder legs; add joint landmarks (knee/hock/fetlock), muscle volume, mane/tail as soft strands (not rigid tubes), coat albedo with subtle value variation.

2. **Replace peg-doll rider with fashion-proportion human** — real limb volumes, hands on reins, face/hair silhouette, riding kit (helmet + polo/jacket + breeches + boots) as fitted meshes, not colored cylinders.

3. **Rebuild vegetation as a layered meadow** — ban sphere bushes and needle-only / flat-card grass; use multi-height grass clumps, wildflower accents, and leaf-cluster shrubs/trees with irregular canopy silhouettes (not cones-on-stick or green spheres).

4. **Dress the barn as a warm working space** — volumetric straw on floor, stall bars with thickness, loft hay with texture, tack (saddle/bridle racks), remove floating white light orbs; drive warm key from doorway/windows with soft fill inside.

5. **Lighting + materials pass** — sky gradient (blue zenith → pale horizon) instead of flat fill; soft key + fill + subtle rim on horse; reduce plastic specular; add roughness/albedo variation on wood, dirt, coat, and fabric so surfaces don’t read as solid toy plastic.

---

## Files read

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/ios3d-v3-pasture.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/ios3d-v3-barn.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/ios3d-v3-ride.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/references/horse-tales-emerald-valley-ranch.jpg`
