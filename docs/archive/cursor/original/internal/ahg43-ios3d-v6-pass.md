# AHG-43 / B9 — iOS 3D v6 authored mesh pass

**Branch:** `cursor/ios-immersive-3d-74b3`  
**Build:** 1.2.0 / **130**  
**PR:** https://github.com/mwtorq/ari_horse_game/pull/36  
**B9:** stays **In progress** — **not ready for the user**

## Assets landed (`HorseGame/Models/` + `web-3d-game/public/models/`)

| File | Role |
|------|------|
| `morgan.glb` / `.obj` (~1MB / ~4MB) | Dense lofted body+neck+head, ribbon mane/tail strands, tapered legs |
| `rider.glb` / `.obj` | Fashion-ish seated rider, thighs baked outside barrel, fingers |
| `meadow_clump.glb` / `.obj` | Authored grass clump for instancing |
| `tree.glb` / `.obj` | Leaf-card tree |
| `cloud_puff.glb` / `.obj` | Soft multi-sphere cloud volume |
| `grass_blade_atlas.png` | Soft alpha grass billboard atlas |
| `manifest.json` | Bake metadata |

**Bake script:** `scripts/bake-ios-models.mjs` (Three.js loft → GLB + OBJ; USDZ attempted, exporter unstable on Node — OBJ is the iOS Model I/O path).

## iOS load path

- `BundledModel3D.swift` — Model I/O load of `Models/*.usdz|obj`
- `Horse3DNode` / `Rider3DNode` prefer bundled mesh; procedural loft fallback
- Rider parents to `horse.seatAnchor`
- `RanchSCNWorld` uses `meadow_clump` + `cloud_puff` + grass atlas when present
- Xcode: `Models` folder resource + `ModelIO.framework` + build **130**

## Proofs

- `media/ios3d-v6-{pasture,barn,ride}.png`
- **Linux cannot run SceneKit** — proofs are `lushPreview` loading the **same GLBs** as the iOS bundle (`/models/*.glb`). Stated gap: device/Simulator capture still needed for true SceneKit frames.

## Remaining gaps (family test still fails)

1. Baked Morgan still reads tubular at mid-distance vs Horse Tales painterly cover  
2. Rider clip risk remains depending on camera; thighs improved but not cover-grade  
3. Mane ribbons still strip-like outdoors  
4. Meadow clumps + atlas still sparse vs dense carpet  
5. Barn still mostly SCNBox + flakes (no full barn GLB set)  
6. USDZ bake not reliable in this Node environment — ship OBJ for Model I/O  

**Do not mark review / do not tell the user done** until side-by-side with `horse-tales-emerald-valley-ranch.jpg` passes without apology.
