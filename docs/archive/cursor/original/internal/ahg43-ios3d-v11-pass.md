# AHG-43 / B9 — iOS 3D v11 pass (web parity)

**Status:** B9 **In progress**. **Not the user-ready** until device SceneKit frames sit beside the web game without apology (Linux proofs = web builders; IPA still needs the user eyes).

**Build:** 1.2.0 / **180** on `cursor/ios-immersive-3d-74b3` (PR #36).

## Mandate vs v10

v10 KayKit Adventurers hero **rejected** (chibi, style clash with Rancher, half-buried). v11: **stop KayKit**; port the **exact playable web** `HorseModel` + `Avatar` system.

## What changed

| Item | v11 |
| --- | --- |
| Horse | Baked from `web-3d-game` `HorseModel` (`morgan_bay` + `western_brown` tack) → `morgan.glb` / `.obj` |
| Rider | Baked from fashion `Avatar` ride pose (plaid/jeans) → `rider.glb` / `.obj`; mount `(0, -hipY, 0)` per `Game.mount` |
| Seat | `seat_anchor.json` from live `HorseModel.seat` |
| Proofs | Captured from **local** `model-preview.html` (`ridefield` / `barninterior` / `ride`) — same product as web |
| iOS | `Horse3DNode` / `Rider3DNode` load web-parity bundles; KayKit no longer hero |
| Bake | `scripts/bake-v11-web-parity.mjs` + `bake-export.html` |
| Docs | `ATTRIBUTION.md` rewritten for web parity |

## Proofs

- `media/ios3d-v11-pasture.png` (+ `ios3d-v11-web-ref-pasture.png`)
- `media/ios3d-v11-barn.png` (+ `ios3d-v11-web-ref-barn.png`)
- `media/ios3d-v11-ride.png` (+ `ios3d-v11-web-ref-ride.png`)

Pasture/`ridefield` reads as the playable ranch: fashion rider, western tack, dense meadow/flowers, soft HT light.

## the user-ready?

**Not yet claimed.** Proofs are the web builders (correct product). Device SceneKit material fidelity (OBJ vs textured GLB) and IPA still need the user’s side-by-side. Flag the user-ready only after IPA matches these frames.

## Note

KayKit / Realtime Rancher are **out** as hero rider/horse. Do not reintroduce Adventurers kits.
