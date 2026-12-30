# AHG-43 / B9 — iOS 3D v5 deep pass

**Branch:** `cursor/ios-immersive-3d-74b3`  
**Build:** 1.2.0 / **121**  
**PR:** https://github.com/mwtorq/ari_horse_game/pull/36  
**B9 status:** stays **In progress** (not ready for the user)

## Deliverables

- `media/ios3d-v5-pasture.png`, `ios3d-v5-barn.png`, `ios3d-v5-ride.png` (store + `/opt/cursor/artifacts/`)
- Scorecard: `internal/ios3d-v5-literal-scorecard.md` → **2/7** (B clouds outdoor, D matte); **H=No**

## Code touched

- `web-3d-game/src/lushPreview.ts` — dense carpet attempt, soft path, camera-relative clouds, seat force, barn volume
- `HorseGame/RanchSCNWorld.swift` — denser tufts, soft path edges, cloud cards, straw volume
- `HorseGame/Horse3DNode.swift` — multi-layer thin mane/tail ribbons
- `HorseGame/Rider3DNode.swift` — wrap/seat
- `HorseGame/TextureFactory3D.swift` — stronger wood/barnSiding/sky clouds
- Build bump 121 + README

## Outcome

Not the same product family as Horse Tales cover. Procedural ceiling called in scorecard — need authored GLB/USDZ (horse/rider/mane) + soft grass atlases before another “ready for the user” claim.
