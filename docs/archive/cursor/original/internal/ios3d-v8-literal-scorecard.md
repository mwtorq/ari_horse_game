# iOS 3D v8 PNG literal scorecard

Sources inspected pixel-by-pixel (Read tool on actual PNGs):
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/ios3d-v8-pasture.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/ios3d-v8-barn.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/ios3d-v8-ride.png`

Acceptance criteria under test:
1. Rider mounted in saddle (hips on horse back), no weapons
2. Coherent barn (walls meet roof, grounded, stalls; horse+rider inside)
3. No debug floaters
4. Playable-looking shots

---

## Per-image verdicts

### 1. `ios3d-v8-pasture.png`

| Check | Result | Evidence |
|-------|--------|----------|
| Horse visible? | **Yes** | Brown bay horse, left profile, center-left. Coat has mottled/dappled texture (photographic wrap). Mesh still reads faceted on flank/hindquarters — textured low-poly, not organic. |
| Rider? Mounted? | **FAIL** | Stylized head + upper torso only (green scarf, orange/red top) floats in mid-air above the horse back / against barn wall. No legs, no hips on saddle. Disconnected asset, not seated. |
| Weapons? | **PASS (none)** | No sword, crossbow, or knife visible on the floating torso. |
| Meadow grass dense? | **Weak** | Many upright flat bright-green polygon blades cover foreground, but still sparse card/billboard look — base plane readable between blades; not a dense naturalistic carpet. |
| Debug floaters? | **PASS (none)** | No FPS/text overlay bars. |
| Playable screenshot? | **No** | Floating incomplete rider + primitive grass + block barn wall = debug/dev frame, not a shippable game shot. |

**Shot verdict: FAIL** (rider not mounted; not playable-looking)

---

### 2. `ios3d-v8-barn.png`

| Check | Result | Evidence |
|-------|--------|----------|
| Horse visible? | **Yes** | Dark brown horse, left profile, aisle center. Sharp polygonal facets clearly visible on neck, flank, legs. Photographic coat wrap on low-poly mesh. No saddle/tack. |
| Rider? Mounted? | **FAIL** | Full chibi-style character (large brown hair, green tunic, brown pants/belt) floats several feet above the horse’s back. Upright standing pose, arms at sides — not a riding pose, not hips-on-back. |
| Weapons? | **PASS (none)** | No weapons on character or in scene. |
| Coherent barn? | **FAIL** | Dark horizontal wood-plank walls + stall partitions with light tan floor pads — reads as aisle intent and is grounded. **But top of frame is a solid black void; walls do not meet a roof.** Incomplete enclosure. |
| Horse+rider inside barn? | **Partial** | Horse is clearly in the aisle. Rider is floating above the horse inside the aisle volume, not seated. |
| Debug floaters? | **PASS (none)** | No debug text. |
| Playable screenshot? | **No** | Floating rider + open black void roof + faceted horse = engine placement test, not playable UI. |

**Shot verdict: FAIL** (rider floating; barn roof missing / incoherent)

---

### 3. `ios3d-v8-ride.png`

| Check | Result | Evidence |
|-------|--------|----------|
| Horse visible? | **Yes** | Brown horse, left profile, centered. Faceted low-poly geometry sharp on back/hindquarters; textured coat; blocky mane/tail. |
| Rider? Mounted? | **FAIL** | Only lower torso visible (green tunic, brown belt with buckle, pant tops) floating high above the horse’s back, clipped by the top of the frame. Hips are well above any saddle plane. No saddle visible. |
| Weapons? | **PASS (none)** | No weapons on the visible torso portion. |
| Meadow grass dense? | **Weak** | Flat angular bright-green blades around horse; coverage present but billboard/particle look, not dense meadow carpet. |
| Debug floaters? | **PASS (none)** | No debug text bars. |
| Playable screenshot? | **No** | Rider cut off / floating; dark flat wood wall backdrop; unfinished framing. |

**Shot verdict: FAIL** (rider not mounted; not playable-looking)

---

## Acceptance criteria rollup

| Criterion | Pasture | Barn | Ride | Overall |
|-----------|---------|------|------|---------|
| Rider mounted in saddle | FAIL | FAIL | FAIL | **FAIL** |
| No weapons on rider | PASS | PASS | PASS | **PASS** |
| Coherent barn | N/A | FAIL (no roof / black void) | N/A | **FAIL** |
| No debug floaters | PASS | PASS | PASS | **PASS** |
| Playable-looking shots | FAIL | FAIL | FAIL | **FAIL** |

---

## Overall v8 verdict: **FAIL**

Brutal summary: all three frames show a horse with a photographic coat on a clearly faceted mesh, and a KayKit-style rider **floating above the horse** (not hips-on-saddle). Weapons are correctly absent and there are no debug text overlays — those two checks pass. Barn aisle has stalls and plank walls but **does not close to a roof** (black void). None of the three shots look like a playable game screenshot.

Must-fix before re-proof:
1. Seat rider: hips on withers/saddle plane, connected lower body, riding pose (not floating torso).
2. Barn: pitched/coherent roof so walls meet ceiling; keep stalls/aisle grounded.
3. Re-capture pasture/barn/ride after seat + barn roof fixes; grass densify still secondary to mount correctness.
