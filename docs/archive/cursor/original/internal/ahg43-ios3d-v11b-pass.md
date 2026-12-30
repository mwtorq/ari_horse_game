# AHG-43 / B9 — iOS 3D v11b (textures + lush)

**Status:** In progress — not the user-ready. v11 web-parity product line kept.

## Done this pass

1. **CI / IPA (build 180):** SideStore job green on `0414655` (run `46063626126`). IPA copied to:
   - `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/horse-game-latest-sidestore.ipa`
   - `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/horse-game-1.2.0-180-sidestore.ipa`
2. **Textured SceneKit load:** Root cause was (a) OBJ bake dropped vertex colors / maps, (b) `Horse3DNode.apply` overwrote bundled materials with flat satin. Fixed by:
   - `morgan.usdz` / `rider.usdz` from GLB via `scripts/glb-to-usdz.mjs` (Three `USDZExporter`)
   - `BundledModel3D` prefers USDZ + forces PBR lighting
   - Bundled horse materials preserved (same as rider)
3. **Lush pass:** richer meadow carpet + grass albedo kept on floor; softer sky (not blown white); warmer amber barn lamps; `lushPreview` exposure/sky/meadow/barn tuned.
4. **Proofs:** `ios3d-v11b-{pasture,barn,ride}.png` in Project media + artifacts.

## Build

Code bump to **1.2.0 / 181** for the USDZ+lush commit (180 IPA remains the last green SideStore until CI rebuilds).

## Not the user-ready

Device still needs the user eyes beside web. No KayKit. B9 stays In progress.
