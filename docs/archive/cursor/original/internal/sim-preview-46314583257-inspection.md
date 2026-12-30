# Sim preview inspection — 46314583257 (`ceb7368e9c`)

**Run:** https://github.com/mwtorq/ari_horse_game/actions/runs/46314583257 — **success**  
**Prior run 46314171087 (`c34a`):** cancelled by concurrency.  
**Sim job:** ~7m (21:53–22:00 UTC). SideStore IPA green.  
**PNG store:** `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/sim-preview/46314583257/`

## Freeze fix

Launch no longer hangs. All six captures completed (`simctl launch rc=0` within 20s). Deferring ~9MB `rider.usdz` off `didFinishLaunching` worked.

## Per-shot verdicts (looked at each PNG)

| Shot | Path | Verdict |
|------|------|---------|
| opening | `…/opening.png` | **Still blowout** — near-white/yellow wash; dark spiky mesh (likely deferred rider/hair) intrudes lower-left. Cards OK. |
| opening-densifyoff | `…/opening-densifyoff.png` | **Still bright** — table + pink phone visible; same high-key wash. Isolation: **not densify washers**. |
| ranch | `…/ranch.png` | **FAIL** — large white blades; rider metallic/shard geometry + black helmet; **Soft tips… ~45%** still on screen. Log: densify wait **timed out at 45s**. |
| ranch-densifyoff | `…/ranch-densifyoff.png` | **FAIL same white blades + broken rider**, no Soft tips bar. Isolation: **white blades = base grass, not Soft densify**. Rider broken **without densify**. |
| worldmap | `…/worldmap.png` | **OK** — `45000 tips · 146000 washers · LOD clumps`. |
| worldmap-densifyoff | `…/worldmap-densifyoff.png` | Status line still shows tip/washer counts (HUD string); map readable. No white-blade issue at this zoom. |

### Lower-band white fraction (rough)

- ranch / ranch-densifyoff: ~0.37 (matches white blades)
- opening / opening-densifyoff: ~0.26 (bright plate)
- worldmap both: ~0.006

## Isolation conclusions (no guessing)

1. **Ranch white blades persist with `-DensifyOff`** → base grass path, not Soft densify. a20b Float-UV on `taperedBlade` did not clear the field (wrong geo path and/or materials still white).
2. **Rider still broken with `-DensifyOff`** → USDZ/material path, not densify. Looks metallic/iridescent shards (not the old bark skeleton); albedo force-apply insufficient or polish race after deferred attach.
3. **Opening still near-white with `-DensifyOff`** → background/lights/exposure, not apartment densify. Prior mute (solid UIColor, dim lights) not enough for cityIntro frame.
4. **Normal ranch densify wait insufficient** — `sim-densify-done-any` never arrived in 45s; shot taken mid Soft tips @ ~45% progress base. Does not change (1): DensifyOff already proves base grass.

## Next fix levers (evidence-backed, not yet pushed)

- Ranch grass: find the actual blade/material source used in `RanchSCNWorld` (not only `GeometryKit3D.taperedBlade`).
- Rider: verify USDZ materials after deferred attach; may need strip embedded maps + force `rider_albedo`, or fall back to a non-degenerate mesh.
- Opening: further kill window/sky contribution in cityIntro (camera already room-biased; plate still dominates).
- Ranch densify wait: only mark densify-done on `DensifyLoadingState.end()`, and/or wait until Soft tips overlay gone — separate from white-blade root cause.
