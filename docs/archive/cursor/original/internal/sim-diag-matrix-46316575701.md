# Diagnostic matrix — 46316575701 (`c50baf3173`)

**Run:** https://github.com/mwtorq/ari_horse_game/actions/runs/46316575701 — success  
**PNGs:** `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/sim-preview/46316575701/`

## Variant → artifact (inspected each PNG)

| Variant | white_frac (lower band) | Clears? |
|---------|-------------------------|---------|
| ranch-densifyoff (baseline) | 0.350 | chrome rider + white blades present |
| **ranch-diag-grassoff** | **0.017** | **white blades CLEARED** (green ground). Chrome rider remains. |
| **ranch-diag-ridercapsule** | 0.348 | **chrome CLEARED** (brown capsules). White blades remain. |
| ranch-diag-riderblinn | 0.329 | chrome **NOT** cleared (USDZ attach raced after blinn; polish left metalness maps) |
| opening-densifyoff | 0.261 | blowout present |
| opening-diag-noibl | 0.260 | no change (IBL already nil) |
| opening-diag-nohdr | 0.260 | no change (HDR already off) |
| opening-diag-nobg | 0.260 | no change (solid bg already) |
| **opening-diag-dimlights** | **0.035** | **blowout CLEARED** (room readable; lights ×0.1 in log) |

## Root causes (from matrix + logs)

1. **White blades** = base `addGrassTuft` / `taperedBlade` path (not densify). Texture UVs on custom geo still sampling white; solid meadow diffuse + official `textureCoordinates` API.
2. **Chrome rider** = USDZ metalness **textures** kept by `polishCharacterMaterials` (only clamped NSNumber) + sky IBL. Capsule proves USDZ-specific; Blinn flag raced before deferred attach.
3. **Opening blowout** = light intensities too high (sun 140, lamp 240, ambient 35, …). DimLights ×0.1 fixed it; noIBL/noHDR/noBg did not.
4. **Densify Soft tips ~45% timeout** = `DensifyLoadingState.end()` only after **full** soft stream; Soft tips progress base is 0.45 so overlay sits at ~45% while washers finish and soft first-look barely starts; 45s wait expires mid-stream.

## Fix commit (next push)

Product fixes from above + densify first-look `end()`; matrix mode off.
