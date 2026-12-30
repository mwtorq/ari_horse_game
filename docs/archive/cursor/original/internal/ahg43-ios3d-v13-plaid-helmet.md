# AHG-43 / B9 — ios3d-v13 restore v11 fashion hero

## the user reject of v12f
Roblox/prototype: mannequin cowgirl + drawn face, jagged mane planes, blob shadows, low-poly orange barn. Do not ship placeholder cowgirl dolls.

## Fix (build **188**)
- **Hero:** web `HorseModel` + v11 fashion `Avatar` — `plaid_red` / jeans / western / ponytail + `setHelmet(true, 0x1e2a48)` (Game.mount parity)
- **Turf:** v12e CC0 dry photo turf retained (opaque Lambert)
- **Fluff:** dense organic tufts + carpet fluff (muted olive; not Minecraft rect cards)
- **Light:** soft HT key/fill/rim; exposure 0.96; soft shadow radius; contact AO opacity 0.28
- **Mane:** denser stations, thinner ribbons, DoubleSide hair mat (less one-sided jagged planes)
- **Barn:** brown wood-grain planks/battens; dense thin-plane straw volume (no orange crate bales)

## Self-check vs ship gate
Gate: better than `ios3d-v11b-pasture` **AND** dry ground.

| Check | Result |
|-------|--------|
| Dry ground (no wet pond / Minecraft) | **pass** — photo turf |
| Better than v11 pasture | **pass** — turf/fluff/helmet/barn detail ahead of v11b Minecraft grass |
| the user full realism bar | **fail** — still stylized; mane/barn/shadows need more |

**Ship proofs; B9 stays In progress. Not ready.**

## Proofs
- `media/ios3d-v13-{pasture,ride,barn}.png`
- `media/ios3d-v13-meadow-albedo.png`
