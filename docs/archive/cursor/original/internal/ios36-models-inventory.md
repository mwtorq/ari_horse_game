# #36 tip — `HorseGame/Models` inventory

**When:** 2026-11-28 00:00 CT (America/Chicago)  
**Tip:** `ab419ba` on `cursor/ios-immersive-3d-74b3` ([PR #36](https://github.com/mwtorq/ari_horse_game/pull/36))  
**Related:** [ios36-asset-health.md](./ios36-asset-health.md)  
**Scope:** tree listing + suspect flags for immersive worker. **No** store IPA write. **#33 / #40** untouched.

## Summary

| Metric | Value |
|--------|-------|
| Tracked paths | **53** |
| Total blob bytes | **~188.4 MB** (git blobs; mostly morgan/rider meshes + turf JPGs) |
| Subdirs | `(root)` 22 · `barn_kit/` 26 · `turf/` 5 |
| Named capsule/placeholder/stub files | **0** |
| `manifest.json` primary art | `web-parity-bake` — models: morgan, rider, meadow_clump, tree, cloud_puff |

## Suspect rubric (for this inventory)

| Flag | Meaning |
|------|---------|
| **OK / hero** | Large authored bake; intended playable hero |
| **kit / low-poly** | Intentional modular/CC0 kit — low poly by design, not a missing bake |
| **env stylized** | Small–mid env mesh; OK if used as prop, not as horse/rider |
| **runtime risk** | Not in `Models/` — SceneKit primitives in Swift (note for immersive; HT may still look “capsule-y” even with good Models) |
| **tiny sidecar** | `.mtl` / tiny json — not placeholders |

## Full file list (bytes = git blob size)

### Root — heroes & env

| Bytes | Path | Flag |
|------:|------|------|
| 1722 | `ATTRIBUTION.md` | docs |
| 341 | `manifest.json` | docs (v12 terrain-first; hard-ban rectangular grass) |
| 317 | `seat_anchor.json` | sidecar (mount seat) |
| 13914356 | `morgan.glb` | **OK / hero** |
| 130 | `morgan.mtl` | tiny sidecar |
| 76456833 | `morgan.obj` | **OK / hero** (huge; OBJ companion) |
| 43197708 | `morgan.usdz` | **OK / hero** (preferred SceneKit load) |
| 1399788 | `morgan_albedo.png` | **OK / hero** tex |
| 2411935 | `morgan_hair.png` | **OK / hero** tex |
| 3085616 | `rider.glb` | **OK / hero** |
| 131 | `rider.mtl` | tiny sidecar |
| 17009462 | `rider.obj` | **OK / hero** |
| 9272062 | `rider.usdz` | **OK / hero** |
| 14170 | `rider_albedo.png` | **OK / hero** tex (small atlas — check runtime UV coverage if rider looks flat) |
| 57072 | `meadow_clump.glb` | **env stylized** |
| 266635 | `meadow_clump.obj` | **env stylized** |
| 32940 | `tree.glb` | **env stylized / low-poly** (small mesh) |
| 350 | `tree.mtl` | tiny sidecar |
| 25204 | `tree.obj` | **env stylized / low-poly** |
| 78604 | `cloud_puff.glb` | **env stylized** |
| 361383 | `cloud_puff.obj` | **env stylized** |
| 23250 | `grass_blade_atlas.png` | env tex (blade atlas — verify used vs turf JPGs) |

### `barn_kit/` — Kenney / modular (26 files)

All pairs `.glb` + `.obj`; sizes ~4.8–34 KB each. **Flag: kit / low-poly** (ATTRIBUTION: CC0 filler props; not hero).

| Piece | glb | obj |
|-------|----:|----:|
| fence | 7724 | 13891 |
| planks | 11144 | 22685 |
| planks-half | 10256 | 22202 |
| planks-opening | 16360 | 34453 |
| roof | 9400 | 18716 |
| roof-gable | 7696 | 15952 |
| stall | 11452 | 23262 |
| stall-bench | 14168 | 31789 |
| wall-wood | 4824 | 6975 |
| wall-wood-half | 4844 | 6956 |
| wall-wood-block | 8584 | 16303 |
| wall-wood-corner | 6764 | 10899 |
| wall-wood-doorway-square | 8696 | 17095 |

### `turf/` — photo ground (5 files)

| Bytes | Path | Flag |
|------:|------|------|
| 199 | `turf/ATTRIBUTION.md` | docs (ambientCG CC0) |
| 8674228 | `turf/dirt_color.jpg` | **OK** albedo |
| 6953345 | `turf/grass_color.jpg` | **OK** albedo |
| 1555609 | `turf/grass_dry_color.jpg` | **OK** albedo |
| 3286058 | `turf/grass_roughness.jpg` | **OK** roughness |

## Capsule / placeholder / low-poly callouts

### Inside `Models/` (this folder)

1. **No files** named capsule / placeholder / stub / proxy / dummy / debug.
2. **Heroes (`morgan*`, `rider*`)** — not placeholders; web-parity bake + USDZ. Do not treat as low-poly suspects.
3. **`barn_kit/*`** — **intentional low-poly kit**. Fine for stalls/fences; if HT still looks “toy block barn,” prefer kit swap or lofted barn, not missing Models.
4. **`tree.*` / `meadow_clump.*` / `cloud_puff.*`** — **stylized / relatively light** meshes. Tree especially small (~25–33 KB). Suspect for “low-poly shrub” look if close-up; not a missing file.
5. **`rider_albedo.png` (~14 KB)** — unusually small vs morgan textures; **suspect for washed/flat rider** if USDZ vertex color path fails and albedo is fallback.
6. Tiny `.mtl` files — **not** placeholders (OBJ material stubs).

### Outside `Models/` but relevant to “capsule” HT complaints

From tip Swift (not inventory files, but immersive should know):

- `GeometryKit3D` documents **soft capsule only for secondary bits**; primary volumes should be subdivided geometry / authored mesh.
- `Horse3DNode` prefers `Models/morgan` with **procedural loft fallback**; still uses some `SCNSphere` / `SCNBox` / `SCNPlane` for small bits (hoof, pad, AO plane).
- `RanchSCNWorld` builds much of the ranch from **SCNBox / SCNSphere / SCNPlane / SCNCylinder** (walls, roof, hills, lawn planes, stem/leaf). **Runtime primitives can dominate HT even when Models heroes are fat.**

→ If HT fails on “capsule / Lego” look: audit **RanchSCNWorld / fallback paths** before blaming missing `Models/` files.

## Loader preference (tip)

`BundledModel3D`: usdz → obj → scn under `Models/` (+ `barn_kit`). **`.glb` present but not in preferred `node(named:)` ext list** — glb may be bake source / unused at runtime unless another path loads it.

## Ops

- No agent store IPA refresh.
- #33 `324c340` / #40 `dabd12c` untouched.
- Wake on CI **failure** only.
