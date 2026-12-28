# AHG-43 / B9 — ios3d-v12c texel-density pass

## Ask
v12b albedo dump looked HT-adjacent; ranch stills crushed detail. Fix scale/tiling for horse-distance density, denser soft fluff, dirt less beige smear, finish matte coat. Proofs `ios3d-v12c-*.png`. Bump build; IPA on CI green. B9 In progress.

## Changes
- World meadow UV `repeat 9.5`; **hero** 14×14 patch + **fore** 8×6 ultra-near strip for camera frustum density
- Dense overlapping carpet fluff (`paintMeadowCarpetFluff`) — flat irregular patches, not upright Minecraft cards
- Dirt ribbon darker packed core + denser grit; narrower path
- Matte coat: roughness↑, clearcoat 0, envMap↓ (coat/hair/vinyl)
- Build **1.2.0 / 184**

## Proofs
- `media/ios3d-v12c-{pasture,ride,barn}.png`
- `media/ios3d-v12c-meadow-albedo.png`

## Honest
- Still not the user-ready: vision judges can still call foreground streaky / fluff soft / dirt soft
- IPA refresh after CI green on 184 (182/183 may still be latest artifact until then)
- B9 remains **In progress**
