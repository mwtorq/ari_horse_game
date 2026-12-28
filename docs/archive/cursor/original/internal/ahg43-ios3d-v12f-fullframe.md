# AHG-43 / B9 — ios3d-v12f full-frame realism

## After v12e
the user: overall still not at ALL realistic. Turf dry-photo done; next was full-frame (matte organic horse, fashion rider, HT light, barn).

## Changes (build **187**)
- **Coat:** dapple grain map; roughness ~0.98; clearcoat/env killed; iOS `coatSatin` → Lambert 0.96
- **Rider:** fashion cowgirl (`suede_fringe` + jeans + cowboy boots); cloth roughness up
- **HT light:** golden key, cooler fill, stronger rim; filmic exposure 1.05; warmer barn omni/spot
- **Barn:** plank-mapped terracotta siding, board rhythm, joists, rectangular hay bales (no spheres), loft stack, open-front cam
- **Frame:** pulled cameras back — full horse + rider + fence/barn/sky; soft organic tufts near contact only
- Photo turf from v12e retained (no wet paint)

## Self-check (opened stills)
- Wet/pond turf: **pass** (photo turf kept)
- Full-frame composition: **pass** (pasture/ride show horse+barn+fence)
- Barn interior readable: **pass** (after cam fix; was wall-clipped once)
- HT / the user realism bar: **fail** — still stylized GameModel horse/rider; not photo-real

## Proofs
- `media/ios3d-v12f-{pasture,ride,barn}.png`
- `media/ios3d-v12f-meadow-albedo.png`

## Status
**B9 / #36 stays In progress. Do not mark ready.**
