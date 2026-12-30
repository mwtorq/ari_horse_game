# Ranch judgeability — washers, Soft tips stall, blades, ready

Baseline shot: `media/sim-preview/46319241319/ranch.png` (CI [46319241319](https://github.com/mwtorq/ari_horse_game/actions/runs/46319241319)).

## 1) Giant torus washers

HTDW (`ranch_washers.*.bin`) records are **ground-cover accents** (ring/pipe radii ≈ pebble splat size). Worldmap already instanced them as octahedron blobs with a budget (`DensifyWorldMapRuntime.washerBudget`).

Ranch wrongly called `SCNTorus` per record. Bundled ranch streams (`ht`+`opening`) = **~670,011** washers → pasture covered in multicolored donuts.

**Fix:** shared flat-sphere pebble prototypes by palette; `ranchWasherBudget = 14_000` with stride subsample; no `SCNTorus`.

## 2) Soft tips stuck ~45% — stall RCA + rate

Progress mapping: washers `0…0.45`, soft tips `0.45…1.0`. Soft tips label at ~45% means soft phase **just started** (`done≈0`).

Measured on 46319241319:

| Phase | Timing |
|-------|--------|
| Ranch ready | ~27s |
| Wait for ranch densify 100% | **240s full timeout** |
| Soft tips UI | stayed ~45% the whole wait |
| Soft phase progress rate | **≈ 0 chunks/s** (never left base 0.45) |
| `sim-densify-ranch-100.txt` | absent |

**Root cause of stall (not the wait):** main thread saturated attaching ~670k `SCNTorus` washer chunks (`perFrame: 1`, 350 tori/chunk). Soft `attachBatch` interleaved but could not advance; washers never finished → `markRanchStream100` never fired.

**Fix:** washer budget + cheap clones; higher washer `perFrame`; soft batch leaner; soft armed right after ready; `[densify] … rate=N chunks/s` logs for next CI.

## 3) White densify-off blades

Textured turf/clump maps + meadow_clump still sampled white. **Fix:** solid carpet+blade mats only; skip clump meshes in tufts; sync near-field 160 solid tufts for densify-off first paint.

## 4) Ready ~27s main-thread freeze

`HorseTalesLook3D.applyFullLook` ran **471** sync `HorseTales*Look3D.applyAll` (+ env polish) before first frame — same class of watchdog freeze as buildWorld grass.

**Fix:** sync path = lighting + camera + characters only; `scheduleDeferredAccents` runs the encyclopedia 6 jobs/turn after first `didRenderScene`.

## Rider/horse

No look changes (separate worker).

## Verify CI 46321458338 @ `93e4aa1bb0` (America/Chicago)

| Metric | Result |
|--------|--------|
| Ranch ready | **~13s** (23:10:21→23:10:34Z), was ~27s |
| Ranch densify 100% | **timeout 240s** again |
| Soft tips UI | still ~45% at shot |
| Soft phase rate | still effectively **0 chunks/s after first-look** (no 100% marker; `[densify] rate=` not in CI log capture) |
| DensifyOff ranch | **no giant tori**; mostly green grass; some white blade cards remain |
| Normal ranch | translucent pink/purple/blue rings remain under Soft tips overlay → Soft tip first-look geometry, not washer SCNTorus |
| Opening | OK |
| Worldmap | 45000 tips / 146000 washers |

Screenshots: `media/sim-preview/46321458338/`.

### Next stall hypothesis
Deferred HT accents (471 jobs) + deferred grass still share the main queue with Soft `attachBatch`, so Soft never leaves the 0.45 base after first-look. Remaining “tori” are Soft tip layouts, not HTDW washers.
