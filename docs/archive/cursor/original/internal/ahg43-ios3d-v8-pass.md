# AHG-43 / B9 — iOS 3D v8 pass

**Status:** B9 **In progress**. **Not the user-ready** (Horse Tales family test would still fail).

**Build:** 1.2.0 / **150** on `cursor/ios-immersive-3d-74b3` (PR #36).

## What v8 fixed vs rejected v7

| Issue | v7 | v8 |
| --- | --- | --- |
| Rider | Standing behind, T-pose, swords | Mounted on saddle pad; weapons removed; ranch sage clothing |
| Barn | Floating Kenney roofs/planks | Coherent shell: walls + plank bands + pitched roof + ceiling fill; grounded stalls |
| Horse | Quaternius low-poly hero | **Realtime Rancher** CC0 horse (textured); denser meadow kept |
| Debug | Floating text bars | Removed |
| CI | `SCNNode(mdlObject:)` fail | `import SceneKit.ModelIO` |

## Proofs (Project media)

- `media/ios3d-v8-pasture.png` — pasture, mounted ride, dense grass
- `media/ios3d-v8-barn.png` — stall aisle, horse+rider inside
- `media/ios3d-v8-ride.png` — follow-cam

Linux cannot run SceneKit; proofs are `lush-preview.html` using the same GLBs / seating math as the iOS path. Pixel contact check on tight crops: rider pelvis/saddle **CONTACT** on all three.

## Art notes

- Horse: Realtime Rancher CC0 (`morgan.glb` + OBJ/MTL + 1k albedo/hair). Still below Horse Tales polish; interim OK if scene coherent.
- Rider proofs: procedural seated ranch figure (KayKit skin pose was unreliable in WebGL). iOS `Rider3DNode` uses procedural seated fallback; KayKit GLB kept in Models for a future baked seat.
- Barn: authored coherent assembly (not floating kit wedges).
- Web ref `[private link removed] returns an auth/profile gate in this environment — could not pixel-match live playable 3D; aim remains match/beat that web look, not greybox Kenney dump.

## Still failing family bar

- Horse Tales side-by-side would still fail (coat/lighting/character fidelity).
- Procedural rider is interim; need authored seated CC0 rider.
- Barn interior lighting/ceiling still short of HT reference.
- Do **not** claim the user-ready.
