# AHG-43 / B9 — iOS 3D v9 pass

**Status:** B9 **In progress**. **Not the user-ready** (Horse Tales family + Ride and Rescue proportions still fail).

**Build:** 1.2.0 / **160** on `cursor/ios-immersive-3d-74b3` (PR #36).

## Mandate vs v8

v8 “CONTACT” was rejected: rider was an upright sphere+box on the spine. v9 requires a clear **seated astride** silhouette.

## What changed

| Item | v9 |
| --- | --- |
| Rider | Procedural **astride**: hips sunk in saddle, thighs angled down flanks, shins to stirrups, torso lean-forward, hands on reins |
| Horse | Realtime Rancher CC0 kept |
| Grass | Thinned (~14k blades, clear ring around horse) so legs/stirrups read |
| Lighting | Softer Horse Tales key/fill + warm rim; brighter barn aisle |
| Barn | Warm fill lights; seated rider in aisle |
| iOS | `Rider3DNode` procedural astride rebuild (KayKit GLB retained for future bake) |

## Proofs (visually gate-checked)

Opened each PNG / tight crop before accept — **rejected** earlier standing iterations.

- `media/ios3d-v9-pasture.png` — ASTRIDE
- `media/ios3d-v9-barn.png` — ASTRIDE
- `media/ios3d-v9-ride.png` — ASTRIDE

Tight crops under `/opt/cursor/artifacts/v9-{p,b,r}-tight.png` also judged ASTRIDE (legs below spine ridge).

## Still not the user-ready

- Box procedural rider ≠ Horse Tales / Ride and Rescue authored character
- Need Mixamo-retargeted or baked seated CC0 human next
- Coat/lighting/world still short of HT family bar
