# AHG-43 / B9 — v12 terrain-first (Minecraft ban)

**Status:** In progress — not the user-ready. v11/v11b rejected as “not at ALL realistic.”

## the user mandate

Hard ban rectangular/prism grass, cuboid hero props, voxel lawn. Soft organic meadow + dirt blend first.

## Shipped this delta (build **182**)

### Terrain (priority)
- **Web proofs (`lushPreview`)**: removed InstancedMesh/standing grass cards; `PlaneGeometry` meadow with painted soft greens/browns; soft alpha dirt stamps (no cuboid path); hoof contact AO disc.
- **iOS (`RanchSCNWorld` / `TextureFactory3D`)**: soft painted grass albedo; soft flat alpha `grassClump` decals (no meadow_clump / tapered prism blades); dirt path as overlapping soft discs only; hoof AO on `Horse3DNode`.

### Still short of Horse Tales bar
- Coat still reads shiny/plastic in stills (matte path started: roughness↑, clearcoat 0, softer key).
- Rider mannequin joints / face readability not done.
- Barn still simple cuboids + straw volume incomplete.
- Proofs `ios3d-v12-{pasture,barn,ride}.png` show **no Minecraft prism lawn**, but ground is still a soft painted carpet (not yet HT-rich meadow). Self-score: terrain ban met; realism bar not met.

## IPA
- Refresh `horse-game-latest-sidestore.ipa` when CI greens **182**.
- 181 already refreshed earlier this turn.

## Product line
Keep web HorseModel/Avatar topology. No KayKit. B9 stays In progress.
