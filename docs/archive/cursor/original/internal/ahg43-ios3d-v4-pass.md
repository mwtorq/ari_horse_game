# AHG-43 / B9 — iOS 3D v4 mesh pass (In progress)

## Status
- **Do not mark B9 In review. Do not ship IPA as done.**
- PR: https://github.com/mwtorq/ari_horse_game/pull/36
- SHA: `35ed5a2e98ee3fe8ef8a9954c9fa1dd16ff48c3d`
- Version: **1.2.0 / build 110**

## Approach change
- Dense lofted SCNGeometry / ported HorseModel loft (not runtime box stacks for primary volumes)
- Matte coat: killed MeshPhysical clearcoat plastic; SceneKit coat roughness 0.68
- Tapered blade-card grass (cuboids banned); leaf-card trees/shrubs (sphere bushes banned)
- Soft sky + cloud billboards; barn wood + straw flakes

## Proof
- `media/ios3d-v4-pasture.png`
- `media/ios3d-v4-barn.png`
- `media/ios3d-v4-ride.png`

## Honest bar
Unbiased re-score after matte/blade fixes reached **6/7** (clouds were the remaining miss; billboards added in same SHA). Still **not** claiming Horse Tales storyboard side-by-side pass — B9 stays In progress pending the user/coordinator judgment.

## Related
- Scorecard: `internal/ios3d-v4-literal-scorecard.md`
