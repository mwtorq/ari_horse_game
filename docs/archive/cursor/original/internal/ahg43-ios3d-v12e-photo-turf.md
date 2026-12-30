# AHG-43 / B9 — ios3d-v12e CC0 photo turf

## the user reject of v12d
Stills still read green water (wavy/streaky liquid). Stop procedural streaky paint as hero ground.

## Fix
- Imported **CC0 ambientCG Grass001** + **Ground037**, baked `grass_dry_color.jpg` (soil mottling, desaturated)
- Hero ground = photo albedo, **MeshLambert** (no specular), opaque, no env/clearcoat/alpha
- UV tiling for turf under horse (not river scroll)
- No grass cards / flower decals; no long painted strokes
- iOS loads `Models/turf/grass_dry_color.jpg` + `dirt_color.jpg`
- Build **186**

## Self-check (opened stills)
- Wet/pond/ripple: **pass** (isotropic photo turf, no flow streaks)
- HT full-frame realism: **fail** — horse/rider/barn still short; **not the user-ready**

## Proofs
- `media/ios3d-v12e-{pasture,ride,barn}.png`
- `media/ios3d-v12e-meadow-albedo.png` (photo dump)
- Attribution: `HorseGame/Models/turf/ATTRIBUTION.md`

## Next
Full-frame realism: matte organic horse, fashion rider, HT light, barn. B9 stays **In progress**.
