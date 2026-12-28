# iOS 3D v8 — mounted vs floating judge

Sources (Read on PNGs):
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/ios3d-v8-pasture.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/ios3d-v8-barn.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/ios3d-v8-ride.png`

Rule: **MOUNTED** if hips/seat contact or intersect horse back; **FLOATING** if clear air gap. Overall **PASS** only if all three look mounted.

---

## 1. `ios3d-v8-pasture.png`

| Field | Verdict |
|-------|---------|
| Status | **FLOATING** |
| Gap (hips/seat → horse back) | ~**0.8–1.0** rider-body-heights |
| Weapons | None |
| Barn roof/ceiling | **Yes** — open left doorway shows tan interior underside; exterior pitch visible |

Clear air under feet and seat; no contact with spine.

## 2. `ios3d-v8-barn.png`

| Field | Verdict |
|-------|---------|
| Status | **FLOATING** |
| Gap (hips/seat → horse back) | ~**0.4–0.6** rider-body-heights |
| Weapons | None |
| Barn roof/ceiling | **No** — walls end into solid black void |

Side profile: feet well above withers; large unambiguous gap.

## 3. `ios3d-v8-ride.png`

| Field | Verdict |
|-------|---------|
| Status | **FLOATING** |
| Gap (hips/seat → horse back) | ~**0.6–0.7** rider-body-heights |
| Weapons | None |
| Barn roof/ceiling | **No** — vertical plank wall to frame top; no roof |

Rider upright/standing pose in mid-air, not seated; feet clear of back.

---

## Overall

**FAIL** — 0/3 mounted (all FLOATING). Weapons absent on all three; roof only visible in pasture shot.
