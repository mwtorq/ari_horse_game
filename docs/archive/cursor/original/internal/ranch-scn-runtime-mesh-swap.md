# RanchSCNWorld runtime mesh swap

**When:** 2026-11-28 ~00:05 CT  
**Trigger:** [ios36-models-inventory.md](./ios36-models-inventory.md) — HT FAIL from runtime primitives, not missing Models.

## Changes
- `HorseGame/RanchSCNWorld.swift`: `addTree` uses `BundledModel3D.node(named: "tree")` + turf-mapped foliage; understory `meadow_clump`
- `addGrassTuft`: photo `Materials3D.grass()` carpet + alpha clump; periodic meadow_clump (removed untextured egg mounds as primary)
- `addShrub`: meadow_clump first
- `TextureFactory3D.grass`: prefer `Models/turf/grass_color.jpg`
- `Materials3D.foliage`: photo grass map + lambert

## Gate
Still **no IPA**, **no FAIL shots to user**. Need honest HT + world-map-render pass on device/proxy before sharing.


## Canopy thicken + lighting (2026-11-28 ~00:05 CT follow-up)
- Dense pasture ring + more forest/orchard spots
- `addCanopyLobes` photo-turf SCNSphere volumes + offset leaf-mesh clones on Models/tree
- Softer afternoon key (720), higher fill/bounce, shadowRadius 16, fog pushed out
- Still **no IPA / no FAIL shots** until honest HT + world-map-render pass


## CI fix `396d027`
SideStore on `2af6795` failed: `RanchSCNWorld.swift` `SCNMatrix4MakeScale` got `CGFloat` (needs `Float`). Fixed + canopy thicken/lighting pushed. No store IPA. Waiting SideStore green before more HT.


## SideStore red `396d027` → Float cast push
See `ios36-ci-red-396d027.md`: lines 865/867 `yScale` inferred Double. Fixed `yScale: Float`, `Float.pi`, `max(Float(0.01),…)`. Also canopy ribbons. No store IPA. Unblocks stacked #37 tip CI once #36 head greens.


## Tip `6dfa94f` green → canopy densify `a05c8a4` (2026-11-28 ~00:11 CT)
- `6dfa94f` SideStore + App Store **success**
- Pushed `a05c8a4`: pasture double ring (18+10), more forest/orchard/house/meadow spots, taller crowns (5.8/5.0), 5 leaf clones + 6 understory clumps, 14/12 lobes, 36/24 tapered+ribbon blades, softer sun (620) / higher fill (520) / env 0.24
- Awaiting SideStore on `a05c8a4`. **No IPA / no FAIL shots.**


## `412c4aa` green → horse eyes/mane + round rails (2026-11-28 ~00:13 CT)
- Barn round posts/rails + packed-earth aisle + fog already on tip `412c4aa` (green).
- Next push: `Horse3DNode` eye accents + crest mane from `Models/morgan_tex` (coat bake untouched); pasture/arena round rails; `BundledModel3D.texture` morgan_tex lookup.
- Still **no IPA / no FAIL shots.**


## `c1acca8` green → turf/rider/coat AO `c346a28` (2026-11-28 ~00:16 CT)
- Tufts: meadow_clump every ~4th + vertical tapered blades
- Rider: ponytail/fringe hair accents (bake clothes untouched)
- Morgan: soft AO + normal from morgan_tex (no diffuse replace)
- Awaiting SideStore on `c346a28`. **No IPA / no FAIL shots.**


## `c346a28` green → trails/cam `d250a84` (2026-11-28 ~00:18 CT)
- Feathered dirt trails house↔barn↔pasture↔lawn
- Homestead windows; softer FOV/bloom/vignette cam
- Awaiting SideStore on `d250a84`. **No IPA / no FAIL shots.**


## `d250a84` green → town/beach `0b8867a` (2026-11-28 ~00:19 CT)
- Pitched town shops + awnings; soft beach lobes; round troughs; softer barn glow; mounted follow cam
- Awaiting SideStore on `0b8867a`. **No IPA / no FAIL shots.**


## `0b8867a` green → arena/plaza/pond `78d854f` (2026-11-28 ~00:20 CT)
- Arena end-rails + dirt lip stamps; plaza cobble mottling; pond irregular rocks + reed blades
- Awaiting SideStore on `78d854f`. **No IPA / no FAIL shots.**


## `78d854f` green → arena props `6b5eec6` (2026-11-28 ~00:21 CT)
- Jump standards/rails, barrel cloverleaf, dressage A/C/E/B, race start beam
- Awaiting SideStore on `6b5eec6`. **No IPA / no FAIL shots.**
