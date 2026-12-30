# AHG-43 / B9 — ios3d-v12b meadow pass

## the user ban (hard)
NOT Minecraft: no rectangular grass, cuboid hero props, voxel lawn, chunky faceted ground. Soft organic meadow + dirt blend only. Self-reject frames that still read Minecraft / empty green void.

## Shipped this pass (build 183 pending CI)
- High-res 2048 meadow albedo with greens/yellows/browns, blade strokes, clover + flower mottling, midtone lift
- Soft feathered dirt *ribbon* (grain/pebbles) instead of hard circle stamps
- Lean organic alpha tufts (curved silhouettes, nearly flat — not upright rectangular cards)
- Horse-shaped contact AO (body ellipse + hoof pads)
- iOS `TextureFactory3D` / `RanchSCNWorld` / `Horse3DNode` mirrored
- Proofs: `media/ios3d-v12b-{pasture,ride,barn}.png` + albedo dump `ios3d-v12b-meadow-albedo.png`

## Honest self-check (not the user-ready)
- Albedo dump itself looks Horse Tales meadow; ranch stills still compress detail at distance
- Dirt ribbon can still read soft/beige vs packed earth
- Contact AO readable but more oval+pads than full horse silhouette
- Matte coat / fashion limbs / HT barn still pending
- B9 / AHG-43 stays **In progress**

## Next
1. Tighten dirt grit + grass fluff until stills pass HT-casual bar without smear/void
2. Matte-satin coat (plastic specular kill) after ground clears the user bar
3. Refresh SideStore IPA after CI green on 183
