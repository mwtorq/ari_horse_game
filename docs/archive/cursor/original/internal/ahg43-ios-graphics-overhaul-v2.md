# AHG-43 / B9 — Lush SceneKit graphics overhaul (v2)

## Why

the user rejected IPA **1.0.0 / build 80** and the first SceneKit primitives pass as unacceptable / “not any better.” Required: complete engine rewrite — lush, realistic, Horse Tales + Ride and Rescue proportions, ranch neutrals.

## What changed vs rejected v1

| Area | Rejected (1.0.0/80) | Overhaul (1.1.0/90) |
|------|---------------------|---------------------|
| Horse | Capsule/sphere toy parts | Dense loft (56×40) + muscle masses, mane/tail lock volume, blaze, almond eyes, English tack |
| Rider | Minimal capsules | Fashion proportions, helmet, ponytail locks, soft limbs |
| Materials | Flat UIColor only | Procedural painterly textures (grass, wood, siding, shingles, coat noise, sky) + PBR satin |
| Lighting | Basic directional | Soft warm key, cool ambient, ground bounce, soft cool shadow tint, HDR/bloom camera |
| Terrain | Flat floor + few hills | Sky dome, rolling mounds, dense grass tufts, dirt path, bushes, pines/deciduous trees |
| Barn | Empty box + fake stalls | Open aisle, 5 stalls with hay/trough/plates, loft bales, interior lamp, cupola, peaked shingles |
| Atmosphere | Flat fog color | Sky texture, cooler fog, richer greens |

## Ship

- Branch: `cursor/ios-immersive-3d-74b3`
- PR: https://github.com/mwtorq/ari_horse_game/pull/36
- Version: **1.1.0 / build 90**
- Full feature path retained (not a demo)
- No web publish

## Proof screenshots (verified on disk)

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/ios3d-v2-pasture.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/ios3d-v2-barn.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/ios3d-v2-ride.png`

## New sources

- `HorseGame/TextureFactory3D.swift`
- `HorseGame/GeometryKit3D.swift`
- Rewrites: `Horse3DNode`, `Rider3DNode`, `RanchSCNWorld`, `RanchPalette`/`Materials3D`, camera in `ImmersiveGameController`
