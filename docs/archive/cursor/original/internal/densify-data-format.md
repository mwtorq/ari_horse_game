````markdown
---
cursor:
  subagentId: "bc-cae50465-4f3a-5725-8922-d53c11fb5cd5"
---

# Densify data format (Swift → bundled resources)

## Why

Combined tip `565d923` shipped densify as compiled Swift: ~10.6k Soft `*Look3D.swift` files, ~122k `GeometryKit3D.soft*Part` factories, and ~77.5k `RanchSCNWorld` washer helpers (~179 MB Swift). SideStore `xcodebuild` hung (#1243 / #1257). Generated content moves into **bundle data**; a small Swift loader rebuilds the same SceneKit nodes at runtime. Hand-written Swift stays in source.

**Merge rule:** streams #42–#45 must **not** write the same binary/JSON path. Each stream owns a **shard** file. Loaders union every shard they find. Do not hand-merge catalogs on the combined branch.

## Streams

| stream id | typical PR / theme |
|-----------|--------------------|
| `ht` | Horse Tales Soft / HT densify |
| `worldmap` | world-map densify |
| `opening` | opening / prologue densify (ranch places) |
| `htart` | HT art densify |
| `nyc` | NYC apartment opening densify (apartment anchors only) |

Exact lowercase ids: `ht`, `worldmap`, `opening`, `htart`, `nyc`.

**`nyc` routing:** ranch loaders skip `nyc`; the NYC apartment scene loads **only** `nyc`. Spec addendum: [densify-opening-anchors.md](densify-opening-anchors.md) (§7 below).

**`worldmap` routing:** ranch loaders skip `worldmap`; the 3D world map loads **only** `worldmap`. Spec addendum: [densify-worldmap-anchors.md](densify-worldmap-anchors.md).

## Bundle layout (sharded)

```
HorseGame/DensifyData/                 # folder ref in Xcode target (like Models/)
  soft_tips.ht.json
  soft_tips.worldmap.json
  soft_tips.opening.json
  soft_tips.htart.json
  soft_tips.nyc.p00.json               # multi-part OK (≤40MB each)
  ranch_washers.ht.bin
  ranch_washers.worldmap.bin
  ranch_washers.opening.bin
  ranch_washers.htart.bin
  ranch_washers.nyc.bin
  # optional package-time only (NOT written by densify workers):
  # manifest.json
```

**Workers still write plain JSON** (`soft_tips.<stream>.json` / `.pNN.json`). `DensifySoftRuntime` does **not** read `.json.gz`.

**Packaging (combined IPA tip):** CI/pack may convert store shards into compact **`soft_tips.<stream>.bin` (HTDS v1)** and write `DensifyData/manifest.json` with any priority caps. Runtime prefers `.bin` over JSON for the same stream. See caps in the manifest when present.

**Legacy unsharded names** (`soft_tips.json`, `ranch_washers.bin`) are obsolete for workers. Loaders may still accept them as a single anonymous shard during migration. Legacy `soft_tips.json.gz` / `soft_tips.<stream>.json.gz` are **not** loaded.

Loader types: `DensifySoftRuntime`, `DensifyRanchRuntime` (and `GeometryKit3D.densifySoftPart` factory). Registered via the `DensifyData` folder resource.

## Exact per-stream file names (workers write ONLY these)

### Soft tips (multi-part plain JSON, ≤40 MB each)

Workers write `HorseGame/DensifyData/soft_tips.<stream>.p<NN>.json` (NN = 00, 01, …), each part a JSON **array** of tip objects, each file **≤40 MB**. Loader unions every `soft_tips.*.json` in DensifyData (parts + optional unpartitioned `soft_tips.<stream>.json`). Do **not** write `.json.gz` (GitHub/store 100 MB limit; gzip path removed).

### Soft tips

| stream | plain JSON catalog (**required write**) |
|--------|-----------------------------------------|
| `ht` | `HorseGame/DensifyData/soft_tips.ht.json` |
| `worldmap` | `HorseGame/DensifyData/soft_tips.worldmap.json` |
| `opening` | `HorseGame/DensifyData/soft_tips.opening.json` |
| `htart` | `HorseGame/DensifyData/soft_tips.htart.json` |

Do **not** write `soft_tips.<stream>.json.gz` or unsharded `soft_tips.json` / `soft_tips.json.gz`.

### Ranch washers

| stream | binary shard (required write) |
|--------|-------------------------------|
| `ht` | `HorseGame/DensifyData/ranch_washers.ht.bin` |
| `worldmap` | `HorseGame/DensifyData/ranch_washers.worldmap.bin` |
| `opening` | `HorseGame/DensifyData/ranch_washers.opening.bin` |
| `htart` | `HorseGame/DensifyData/ranch_washers.htart.bin` |

### Manifest

**Workers must not write or merge `manifest.json`.**  
If a packaging / CI step wants counts, it may **generate** `manifest.json` by scanning shards (sum tip arrays + sum washer `count` headers). Combined-branch merges never touch a shared manifest.

## Format version

Record / JSON object shape = **formatVersion 1** (same payload as before).  
Shard naming is a packaging convention on top of v1; bump to v2 only if record layouts change. Loaders refuse unknown major versions inside a shard header / future wrapper.

---

## 1. Soft tip shard — `soft_tips.<stream>.json`

Plain JSON **array** (UTF-8, no gzip). One object per Soft tip owned by that stream (replaces that stream’s `HorseTalesSoft*Look3D.swift` + its twelve `GeometryKit3D.soft…{Bloom|Stem|…}` factories).

```json
{
  "id": "AIGunBarnMossCrest",
  "place": "lawn",
  "prefix": "GFF",
  "parts": {
    "bloom":  { "name": "htPebBloom", "rgba": [0.45, 0.40, 0.28, 1], "roughness": 0.72, "radius": 0.05, "scale": [1.2, 0.55, 1.2] },
    "stem":   { "...": "same shape" },
    "leaf":   {},
    "bee":    {},
    "dew":    {},
    "grass":  {},
    "butterfly": {},
    "stone":  {},
    "soil":   {},
    "cloth":  {},
    "base":   {},
    "shadow": {}
  },
  "layout": {
    "blooms":     { "count": 8, "y": 0.38, "ox0": -0.35, "oxStep": 0.12, "oz0": 0.62, "ozStep": 0.12, "cols": 4 },
    "stems":      { "count": 8, "y": 0.19, "ox0": -0.35, "oxStep": 0.12, "oz0": 0.62, "ozStep": 0.12, "cols": 4 },
    "leaves":     { "count": 5, "y": 0.41, "ox0": -0.4,  "oxStep": 0.12, "oz0": 0.57, "ozStep": 0 },
    "bees":       { "count": 3, "y": 0.48, "ox0": -0.25, "oxStep": 0.12, "oz0": 0.72, "ozStep": 0 },
    "dew":        { "count": 4, "y": 0.2,  "ox0": -0.3,  "oxStep": 0.08, "oz0": 0.67, "ozStep": 0 },
    "grass":      { "count": 5, "y": 0.4,  "ox0": -0.45, "oxStep": 0.1,  "oz0": 0.52, "ozStep": 0 },
    "butterfly":  { "count": 2, "y": 0.54, "ox0": -0.2,  "oxStep": 0.2,  "oz0": 0.77, "ozStep": 0 },
    "stone":      { "count": 3, "y": 0.05, "ox0": -0.5,  "oxStep": 0.18, "oz0": 0.77, "ozStep": 0 },
    "soil":       { "count": 1, "y": 0.03, "ox0": -0.2,  "oxStep": 0,    "oz0": 0.67, "ozStep": 0 },
    "cloth":      { "count": 1, "y": 0.04, "ox0": -0.2,  "oxStep": 0,    "oz0": 0.67, "ozStep": 0 },
    "base":       { "count": 1, "y": 0.01, "ox0": -0.2,  "oxStep": 0,    "oz0": 0.67, "ozStep": 0 },
    "shadow":     { "count": 1, "y": 0.005,"ox0": -0.2,  "oxStep": 0,    "oz0": 0.67, "ozStep": 0 }
  }
}
```

**Runtime:** `DensifySoftRuntime.applyAll(on:)` discovers every `soft_tips.<stream>.json` in `DensifyData` (plus legacy unsharded `soft_tips.json` if present), decodes each array, concatenates, then builds the same group nodes / part meshes / PBR polish as the Soft Swift enums. **`.json.gz` shards are ignored.**

**Worker append rule:** rewrite **only your stream’s** plain JSON file (read → append tip(s) → write UTF-8 JSON array). Never open another stream’s shard. Tip `id` values should stay unique within a stream; across streams, loaders apply all tips (duplicate `id` = both apply; avoid collisions).

**`place`:** `WorldPlace` raw value when possible.

---

## 2. Ranch washer shard — `ranch_washers.<stream>.bin`

Same little-endian layout as before, **one file per stream**. Magic `HTDW`, `u16 version=1`, `u32 count`, then `count` × **32-byte** records:

| Offset | Type | Field |
|--------|------|--------|
| 0 | u8 | `place_id` (see table) |
| 1 | u8 | `mat_kind` (1=satin, 2=matte, 3=wood, 4=foliage, 5=hay) |
| 2 | u8 | `palette_id` (see table) |
| 3 | u8 | `flags` bit0 = `castsShadow` |
| 4 | f32 | roughness |
| 8 | f32 | metalness (ignored for matte/wood) |
| 12 | f32 | torus `ringRadius` (sphere: ring=radius, pipe=0) |
| 16 | f32 | torus `pipeRadius` |
| 20 | f32 | offset X from place |
| 24 | f32 | offset Y |
| 28 | f32 | offset Z |

Multi-instance washer funcs expand to one record per instance at convert/generate time.

### place_id table (v1)

| id | name | notes |
|----|------|--------|
| 0–22 | `WorldPlace.allCases` order | house…well |
| 23 | `town` | alias → `townPlaza` |
| 24 | `plaza` | alias → `townPlaza` |
| 25 | `garden` | alias → `gardenPlots` |
| 26 | `jumpCourse` | alias → `jumpArena` |
| 27 | `oliviaStable` | alias → `dressageArena` |
| 28 | `rosaStable` | alias → `rosaHorses` |
| 29 | `juanStable` | alias → `juanBreeding` |
| 30 | `frankStable` | alias → `frankGarden` |
| 31 | `cave` | alias → `forest` |

### palette_id table (v1)

| id | `RanchPalette` |
|----|----------------|
| 0 | stone |
| 1 | bark |
| 2 | ochre |
| 3 | dirt |
| 4 | terracotta |
| 5 | cream |
| 6 | sageDeep |
| 7 | woodLight |
| 8 | sage |
| 9 | meadow |
| 10 | wood |
| 11 | sand |
| 12 | rock → loader maps to `stone` (no `RanchPalette.rock`) |

**Runtime:** `DensifyRanchRuntime.applyWashers(to:)` loads **every** `ranch_washers.*.bin` (and legacy `ranch_washers.bin` if present) and applies all records.

**Worker append rule:** append records to **only** `ranch_washers.<your-stream>.bin` and rewrite that file’s `count` header. Never rewrite another stream’s bin.

**Not in v1 bin:** Ranch “Extra” densify (~939 funcs) may stay Swift for now.

---

## 3. GeometryKit

All `soft…{Bloom|Stem|Leaf|Bee|Dew|Grass|Butterfly|Stone|Soil|Cloth|Base|Shadow}` factories are **deleted** from `GeometryKit3D.swift`. Part meshes go through:

```swift
GeometryKit3D.densifySoftPart(name:rgba:roughness:radius:scale:index:)
```

Hand-written helpers stay in Swift.

---

## 4. Call-site rewires

| Site | Change |
|------|--------|
| `HorseTalesLook3D.applyFullLook` | Soft applyAll lines → `DensifySoftRuntime.applyAll(on: ranchRoot)` once |
| `RanchSCNWorld.build` | `add*Washer` calls → `DensifyRanchRuntime.applyWashers(to: root)` once |
| Soft `*Look3D.swift` | Delete (content lives in stream soft_tips shards) |
| Xcode | `DensifyData` folder in Resources (like `Models`) |

---

## 5. Generator change for densify workers

**Stop appending Swift. Stop writing shared unsharded paths. Stop writing `.json.gz` soft tips.**

```python
STREAM = "ht"  # or worldmap | opening | htart — fixed per worker/branch

# Soft tip batch — plain JSON only (loader ignores .gz)
path = f"HorseGame/DensifyData/soft_tips.{STREAM}.json"
tips = load_json_array(path)  # [] if missing
tips.append(tip_object)
write_json_array(path, tips)  # UTF-8 JSON array, no gzip
# Do NOT write soft_tips.<stream>.json.gz
# Do NOT write soft_tips.json.gz / soft_tips.json
# Do NOT write HorseTalesSoft*.swift or GeometryKit soft* factories
# Do NOT write manifest.json

# Washer batch
path = f"HorseGame/DensifyData/ranch_washers.{STREAM}.bin"
recs = load_washer_bin(path)  # [] if missing
recs.extend(new_records)
write_washer_bin(path, recs)  # magic HTDW, version 1, count, records
# Do NOT write ranch_washers.bin
# Do NOT append add*Washer Swift or build() call sites
```

### Combining branches

Git merges shards by **filename**. Four streams → up to eight shard files, no binary conflict. The combined tip keeps every shard; loaders union them. No manifest merge step.

### One-shot migration (combined tip)

```bash
python3 scripts/densify_swift_to_data.py \
  --repo . \
  --stream ht \
  --out HorseGame/DensifyData
# (or split by provenance into ht/worldmap/opening/htart when known)
```

### CI / packaging

Push packaging only after conversion. App Store job is skipped on `cursor/combined-densify-ipa-now` for every event type; that tip has no `pull_request` workflow trigger (push only). Expected SideStore build ≈ 30–90s when compile-clean.

Optional CI: generate `manifest.json` by scanning shards (informative only).

---

## 6. Parity checklist

- Soft tips: union of all `soft_tips.<stream>.json` tip counts matches former Soft Swift files for that content.
- Washers: sum of shard `count` headers ≥ former `add*Washer` count (multi-instance may be higher).
- Loaders only read `DensifyData` from the app bundle; **every** matching shard.
- No shared `soft_tips.json.gz` / `ranch_washers.bin` / hand-merged `manifest.json` from workers; no per-stream `.json.gz` soft tips.
- No `HorseTalesSoft*Look3D.swift` left in Sources after migration.
- `GeometryKit3D.swift` / `RanchSCNWorld.swift` are a few MB at most.

---

## 7. NYC apartment stream (`nyc`)

Full routing, anchors, washer `place_id` table, and bake rules live in the addendum:

→ **[densify-opening-anchors.md](/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/internal/densify-opening-anchors.md)**

Summary: `OpeningDensify3D` / `OpeningApartment3D` load only `soft_tips.nyc*.json` + `ranch_washers.nyc.bin` onto apartment anchors. Ranch `applyAll` / `applyWashers` never touch `nyc`.

### Runtime streaming (ranch + NYC)

To keep first frame interactive:

- Parse Soft JSON / washer bins on a **background queue** (`DensifyStreamer`); never block the main thread on catalog IO.
- Attach **flattened spatial chunks** (`flattenedClone` per ~16 m cell), not one `SCNNode` per washer/tip.
- **First-look** chunks near the camera/pasture (or apartment anchors for NYC) attach within a few seconds; remaining chunks stream in.
- Distance LOD hides chunks beyond a live radius as the rider moves.
- Launch argument **`-DensifyOff`** skips Soft + washer densify on ranch and NYC for isolation.
- Visible loading progress via `DensifyLoadingState`.
````
