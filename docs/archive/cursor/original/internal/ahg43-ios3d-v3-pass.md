# AHG-43 / B9 — iOS 3D v3 pass (in progress)

## Status
- **Do not mark B9 In review** — the user's Horse Tales bar not yet cleared for embarrassment-free side-by-side.
- PR: https://github.com/mwtorq/ari_horse_game/pull/36
- Branch: `cursor/ios-immersive-3d-74b3`
- SHA: `757f512b800e39531fbd94fb6799f7dd411225b8`
- Version: **1.2.0 / build 101**

## Delivered this pass
- SceneKit: leaf-card trees/shrubs (sphere canopies banned), denser grass tufts, lofted horse head, rider fingers/face, dressed barn stalls/straw/loft/tack
- Proof scene: `web-3d-game/lush-preview.html` + `src/lushPreview.ts`
- Screenshots overwritten:
  - `media/ios3d-v3-pasture.png`
  - `media/ios3d-v3-barn.png`
  - `media/ios3d-v3-ride.png`
- Also mirrored under `/opt/cursor/artifacts/`

## Honest visual gap vs Horse Tales ref
- Pasture/barn scorecard improved (organic horse + dressed barn + leaf vegetation in unbiased audit)
- Sky gradient still weak in frames; coat can still read glossy/capsule at some angles
- Not storyboard-paintable yet — keep iterating on B9

## CI
- IPA workflow running on SHA 757f512 (await terminal result before claiming green / refreshing SideStore IPA)
