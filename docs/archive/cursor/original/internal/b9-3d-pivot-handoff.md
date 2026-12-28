# B9 → immersive 3D handoff

## Ownership

- **AHG-41 canceled.** B9 / #35 2D worker stood down.
- Immersive 3D: agent `bc-4bf980ce-08f5-52c7-8b70-e0270ae574b3` / **AHG-43**.

## For immersive-3D worker (AHG-43)

- the user wants **fully immersive realistic iOS 3D**, not 2D painterly atlases.
- Do **not** continue `painterly-*-vN` bumps on `PainterlySprites.swift` / `TextureFactory.swift`.
- Own 3D stack (SceneKit/RealityKit/Metal/models) freely; B9 worker will not contend on those files.
- Historical 2D engine: PR #35 branch `cursor/ios-graphics-engine-d3f2` @ `5ab4496` (0.8.30). Prefer stacked PR off that or `main` as coordinator directs.
- Refs: `concept-art-gallery/` art-direction sheets; browser `web-3d-game/`; Horse Tales + Ride and Rescue proportions.
- Proof the user accepts: **real in-game** pasture / barn / ride frames (device or simulator) — not synthetic strips.
- Capture audit ([Find screenshot capture approach](bc-f1e08f71-947e-5812-86de-ed13f9b5a08d)): `internal/b9-screenshot-capture-audit.md` — no iOS sim on this Linux agent; CI has no screenshot step; `b9-v*-before-after.png` are not gameplay.
- No web publish. Leave B10 prologue alone.

## What B9 worker stopped

- Discarded uncommitted 0.8.31 atlas WIP (jump/arena/horse).
- Will not push further 2D version bumps.
- Docs updated: `internal/b9-ios-graphics-engine.md`, `docs/ios-parity-gaps.md` P25.
