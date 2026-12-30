# iOS 3D v8 — literal mount pixel judge

Sources read as PNGs:
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/ios3d-v8-pasture.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/ios3d-v8-barn.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/ios3d-v8-ride.png`

Rule: **MOUNTED** only if hips/seat contact horse back; **FLOATING** if clear air/background gap. Overall **PASS** only if all three are MOUNTED.

| Image | Verdict | Literal note |
|-------|---------|--------------|
| `ios3d-v8-pasture.png` | **FLOATING** | Green-shirt figure above horse; clear barn-wall pixels between feet/hips and horse spine. |
| `ios3d-v8-barn.png` | **FLOATING** | Figure behind/above horse; background wall visible between hips and horse back; no contact. |
| `ios3d-v8-ride.png` | **FLOATING** | Sitting pose but elevated; wide gap of barn wall between torso/hips (and feet) and horse back. |

## Overall: **FAIL**
