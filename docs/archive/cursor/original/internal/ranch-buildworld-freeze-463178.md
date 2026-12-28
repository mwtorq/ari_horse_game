# Ranch buildWorld freeze — root cause and fix

## Evidence

| Item | Value |
|------|-------|
| Green ranch ready | [46314583257](https://github.com/mwtorq/ari_horse_game/actions/runs/46314583257) @ `ceb7368e9c` |
| Ready timeout / white hang | [46317894991](https://github.com/mwtorq/ari_horse_game/actions/runs/46317894991) @ `99276229d1` (includes `6ac6f3f385`) |
| Timing probe (READY 120) | [46318651524](https://github.com/mwtorq/ari_horse_game/actions/runs/46318651524) @ `04476872e2` |

### Sample (`46317894991` ranch)

- Launch `22:32:19Z`, sample `22:33:04Z` (~45s into hang).
- Main thread: 2801/2801 samples in `C3DTransactionFlush` → `_pthread_rwlock_lock_wait`.
- Render thread: `newRenderPipelineStateWithDesc` / `libraryForProgramDesc` + `renderResourceForMeshSource` (Metal pipeline compile + mesh upload for thousands of draw elements).
- Footprint ~1.9–2.3G.

### Regressor

`6ac6f3f385` changed `GeometryKit3D.taperedBlade` to:

1. `SCNGeometrySource(textureCoordinates:)` (CGFloat/Double UVs on 64-bit).
2. Per-call material mutation: `lightingModel = .lambert`, `metalness`, `reflective = nil`, **`emission.contents = UIColor.black`**.

Combined with sync `addGrassTuft` × **5620** tufts (each creating unique turf/alpha/blade materials + 3–5 unique blade geometries) inside `RanchSCNWorld.build` → first scene flush compiles ~20k unique pipelines while main waits on the SceneKit transaction lock → **>40s freeze** (device watchdog territory). Raising READY to 120s only hid this.

`99276229d1` densify-done changes arm **after** first render — not the ready hang.

## Fix

1. Restore Float texcoord buffer in `taperedBlade`; stop mutating caller materials (no emission channel).
2. Shared turf/alpha/blade materials + clone unit blade prototypes in `RanchSCNWorld.SharedGrassKit`.
3. Defer 5.6k pasture tufts + flower dots until after first `didRenderScene` (ready marker fires first).
4. `READY_TIMEOUT_SEC` default restored to **40**.

Solid meadow blade diffuse (matrix BaseGrassOff) kept via shared `bladeMats`.

| | |
|--|--|
| Densify tip commit | `63640c6781` on `cursor/combined-densify-ipa-now` |
| Stacked PR | https://github.com/mwtorq/ari_horse_game/pull/47 |
| Verify CI | https://github.com/mwtorq/ari_horse_game/actions/runs/46319241319 (success) |

## Verify results (46319241319, America/Chicago)

| Scene | Ready wait | Notes |
|-------|------------|-------|
| opening | ~1s | OK, not blown out |
| ranch | **~27s** (22:46:57→22:47:24Z) | Within READY 40s — freeze fix confirmed |
| ranch DensifyOff | ~20s | Ready OK |
| worldmap | ~4s | 45000 tips / 146000 washers visible |

Ranch densify stream **did not** reach 100%: waited full **240s** then timed out (`timeout waiting for densify done (ranch) after 240s`). Shot still shows Soft tips ~45% + chrome rider. No tip/washer 100% log. Screenshots: `media/sim-preview/46319241319/`.
