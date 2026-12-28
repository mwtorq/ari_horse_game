# AHG-43 / B9 — ios3d-v12d dry matte turf

## the user ask
Ground “looks like green water.” Kill glossy/wet/streaky meadow. Dry matte grass+dirt (high roughness, no env), opaque turf with grit/blade detail. Proofs `ios3d-v12d-*.png`. B9 In progress.

## Changes
- Meadow albedo: muted olive/sage + brown grit; desaturated; no lime wet radials / midtone pond lift
- Ground planes: `MeshStandardMaterial` roughness **1**, metalness **0**, `envMapIntensity` **0** (not Basic)
- Dirt path same matte Standard; denser short blade strokes; higher UV grit at horse distance
- Also: horse-shaped AO silhouette, denser fluff, warmer barn (from prior pass)
- Build **185** (IPA **184** already refreshed from prior CI green)

## Proofs
- `media/ios3d-v12d-{pasture,ride,barn}.png`
- `media/ios3d-v12d-meadow-albedo.png`

## IPA
- `media/horse-game-latest-sidestore.ipa` = **1.2.0/184**
- Refresh again after **185** CI green

## Status
B9 / #36 **In progress** — not the user-ready (HT full-frame bar still open).
