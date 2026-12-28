# iOS3D v8 fresh-eyes judge

Media reviewed (literal pixels):
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/ios3d-v8-pasture.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/ios3d-v8-barn.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/ios3d-v8-ride.png`

## Per shot

| Shot | Mount | Weapons | Notes |
|------|-------|---------|-------|
| pasture | **FLOATING** | none | Clear air gap; figure above/behind horse, no saddle/pad contact. Dense individual grass blades. No debug text. Exterior barn with open doorway; some interior/ceiling plane visible from outside. |
| barn | **FLOATING** | none | Figure behind/above horse over stall post; no contact. Walls/stalls readable. Top of frame is black void — not a coherent modeled ceiling. No debug text. |
| ride | **FLOATING** | none | Seated pose but large vertical gap above horse back; no saddle/pad. Dense grass. No debug text. |

## Checklist vs v8 interim bar

| Criterion | Result |
|-----------|--------|
| Mounted (saddle/pad contact) | **FAIL** — all three FLOATING |
| No weapons | PASS |
| No debug text | PASS |
| Denser grass (pasture/ride) | PASS |
| Coherent barn attempt | PARTIAL — stalls/walls ok; ceiling is black void |

## Overall

**NO** — not good enough for v8 interim proof. Mount contact fails every shot.
