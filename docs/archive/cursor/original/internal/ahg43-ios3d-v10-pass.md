# AHG-43 / B9 — iOS 3D v10 pass

**Status:** B9 **In progress**. **Not the user-ready** (Horse Tales family test would still fail: KayKit chibi proportions ≠ Ride and Rescue; saddle/leg fit still short of the user bar).

**Build:** 1.2.0 / **170** on `cursor/ios-immersive-3d-74b3` (PR #36).

## Mandate vs v9

v9 astride gate passed, but the user rejected a featureless sphere-head / box-doll rider with a waist plank. v10 requires an **authored CC0 human** (seated/astride), ranch clothes, thin saddle under the rider, Realtime Rancher horse + HT lighting + coherent barn.

## What changed

| Item | v10 |
| --- | --- |
| Rider | **KayKit Rogue** (CC0) — `Sit_Chair_Pose` + astride widen, skin **baked** to static `rider.glb` / OBJ; weapons/cape stripped; ranch albedo recolor (warm plaid / jeans) |
| Mount | Pelvis-at-origin; seat lowered to withers; hips sunk into thin leather pad (no waist plank); Z-scale for flanks |
| Saddle | Thin pad + small pommel under rider (iOS `Horse3DNode.attachSaddle` + lushPreview) |
| Horse / light / barn | Realtime Rancher kept; Horse Tales soft key/fill; coherent barn unchanged |
| iOS | `Rider3DNode` prefers bundled authored rider; procedural astride is fallback only |
| Docs | `HorseGame/Models/ATTRIBUTION.md` updated; bake via `scripts/bake-v10-riding-rider.mjs` |

## Proofs

- `media/ios3d-v10-pasture.png`
- `media/ios3d-v10-barn.png`
- `media/ios3d-v10-ride.png`
- `media/ios3d-v10-rider-solo.png` — connected seated human (face, hair, clothes); **not** green box + sphere

Mount gate (lushPreview): `authored: true`, `astrideOK: true`, `footDrop ≈ 0.40`.

Self-check: green-box pixel counts ≈ 0 on pasture/ride crops. Solo render shows authored KayKit seated mesh.

## Still not the user-ready

- KayKit Adventurers = stylized / chibi vs Ride and Rescue proportions
- Legs still short vs horse barrel; some flank clip risk remains
- Mixamo Xbot bake attempt was **rejected** (torn waist from bad skin bake) — kept connected KayKit
- Do **not** claim the user-ready until HT family test would pass

## Next (if continuing)

Higher-fidelity Mixamo/CC0 human with correct skin bake + ranch clothes; tighter thigh–flank fit; optional authored saddle mesh.
