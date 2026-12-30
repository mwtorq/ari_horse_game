# Sim preview inspection — run 46309330087 (`20ea4c0717`)

IPA: **107 MB** (`ipa_bytes=111851872`) — under 150 MB budget.

Screenshots: `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/sim-preview/46309330087/`

## worldmap.png — PASS (raise)

Footer: **`Densify worldmap · 45000 tips · 146000 washers · LOD clumps`**. Full washer bin + tip raise landed. Terrain/clumps visible; no white-blade/blowout.

## ranch.png — FAIL (unchanged)

- Soft tips overlay at **~45%** (soft-tip phase *start* after washers — not mid soft tips).
- Large white ground blades still present → present before soft tips attach → **base grass** (`taperedBlade` UV bug: CGFloat texcoords).
- Rider still bark/skeletal → **`rider.obj` degenerate** (all verts identical); prefer `rider.usdz` + albedo; skip fabricNoise polish on authored rider.

Also inspected **46308571453** (prior HT rebundle): same ranch white blades + opening blowout — those fixes did not clear either issue.

## opening.png — FAIL (unchanged)

3D apartment still near-white behind UI cards. cityIntro camera faces window; bright dawn plate as `scene.background` fills the frame. Fixed by muted solid background, lower lights/exposure, camera bias into room, darker plaster.

## Follow-up push

Dual-capture (`*-densifyoff.png`) + densify-complete wait + root-cause fixes above in one packaging push.
