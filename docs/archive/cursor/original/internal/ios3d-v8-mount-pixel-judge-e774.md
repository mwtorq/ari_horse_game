# iOS3D v8 rider/horse pixel judge (fresh)

Sources opened directly:
- `/opt/cursor/artifacts/ios3d-v8-ride-crop.png`
- `/opt/cursor/artifacts/ios3d-v8-barn-crop.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/ios3d-v8-pasture.png`

Context note only (not used as the verdict): seat `backY` sampled at `0.56` on a `1.39`-tall horse.

## 1) Ride crop

- Green torso sits on a dark brown rectangular seat; green pixels do **not** paint over the horse’s mottled back.
- Between green torso bottom and horse back: seat + brown lower-body parts fill the space — **no barn-wall / sky band**.
- Seat slab and brown thigh/leg volumes sit **through** the horse’s top ridge (seat bottom below spine silhouette).
- **Verdict: EMBEDDED**

## 2) Barn crop

- Green torso stays above the horse; no green-on-horse-back overlap.
- Dark seat + brown leg/post sit on/through the low-poly back ridge — **no background band** between lowest rider parts and horse top.
- Seat bottom / leg capsule clearly below the horse’s uppermost back pixels (clipping).
- **Verdict: EMBEDDED**

## 3) Pasture

- Green torso again above the horse (seat under it); green does not overlap horse fur.
- Central seat/leg stack merges into the spine area — **no clean air gap** of barn/sky between lowest rider assembly and horse top at the contact column.
- Side flanks can show barn/grass beside the horse, but the mount contact itself is sunk, not hovering.
- **Verdict: EMBEDDED**

## Summary

| Frame | Green overlaps horse back? | BG band under lowest rider? | Call |
|-------|----------------------------|-----------------------------|------|
| ride-crop | No (seat between) | No | **EMBEDDED** |
| barn-crop | No (seat between) | No | **EMBEDDED** |
| pasture | No (seat between) | No at contact | **EMBEDDED** |

All three: rider assembly too low / clipping into the horse mesh, consistent with `backY=0.56` on a `1.39` horse being undershot for a surface sit.
