# IPA next — pre-push densify content manifest

**Status: STOPPED before push** (user gate: do not ship if removals / missing streams materially drop visible densify).

**Working tip (unpushed):** based on `ce63022d09` + local fixes (RanchSCNWorld CGFloat casts, `feedSack(index:)` stub, FeedBin call restored). **No new push yet.**

**Last CI:** #1261 failed — https://github.com/mwtorq/ari_horse_game/actions/runs/46294455023  
Root cause of #1261: densify RanchSCNWorld `Float`→`CGFloat` geometry args + `feedSack(index:)` removed while FeedBin still called it (26 errors).

---

## 1) Bundled DensifyData (what would ship *right now*)

| stream | soft tips file | tip count | washer file | washer count | loader |
|--------|----------------|-----------|-------------|--------------|--------|
| **ht** | `soft_tips.ht.json` | **10137** | `ranch_washers.ht.bin` | **131599** | Soft: `DensifySoftRuntime.applyAll` · Washers: `DensifyRanchRuntime.applyWashers` |
| **worldmap** | — | **0 (MISSING)** | — | **0 (MISSING)** | same loaders (would union if present) |
| **opening** | — | **0 (MISSING)** | — | **0 (MISSING)** | same |
| **htart** | — | **0 (MISSING)** | — | **0 (MISSING)** | same |

Also present but **not read** by loader: `soft_tips.ht.json.gz` (gzip path removed).

**Loader apply sites (current):**

| Call | File | When visible |
|------|------|----------------|
| `DensifyRanchRuntime.applyWashers(to: root)` | `RanchSCNWorld.build` (~L1553) | Immersive 3D ranch (`ImmersiveGameController` → `RanchSCNWorld.build`) |
| `DensifySoftRuntime.applyAll(on: ranchRoot)` | `HorseTalesLook3D.applyFullLook` (~L692) | Same immersive ranch, after build |

**First-look gap:** NYC **opening** UI (`GameFlowViews`) and **world map** are not SCN ranch hosts — densify loaders do **not** run there. Soft tips + washers appear when the user enters the **immersive ranch** (the 3D world behind opening / map entry). They are **not** painted onto the opening phone/UI or a separate world-map SCN scene.

---

## 2) Worker shard inbox (`internal/densify-shards/`)

| stream | file | status | count / note |
|--------|------|--------|----------------|
| ht | `soft_tips.ht.json` | unusable | `[]` (0 tips) — keep bundled 10137 |
| ht | `ranch_washers.ht.bin` | unusable | magic `WDTH` (not `HTDW`) — keep bundled 131599 |
| worldmap | `soft_tips.worldmap.json` | **corrupt / truncated** | JSON parse fail @ ~87.7MB |
| worldmap | `ranch_washers.worldmap.bin` | **valid** | **91500** washers — ready to copy |
| opening | `soft_tips.opening.json.partial` | **incomplete** | parse fail @ ~91.2MB |
| opening | `ranch_washers.opening.bin` | **valid** | **43824** washers — ready to copy |
| htart | `soft_tips.htart.json` | **valid** | **30916** tips — ready to copy |
| htart | washers | missing | — |

---

## 3) Hand-written files reverted

| File | Action | Why |
|------|--------|-----|
| *(none for this gate)* | — | Brief mistaken checkout of main `RanchSCNWorld` was **undone**; densify Ranch (~28k lines) restored from `ce63022d09`. |
| `Theme.swift` | kept tip fix | SKColor→direct `UIColor` assign (hand-written, compile) |
| `GameFlowViews.swift` | kept tip split | type-check timeout (hand-written) |
| `TextureFactory.swift` / `Rider3DNode.swift` | kept 1-line fixes | hand-written compile |

**Not reverted to main:** `RanchSCNWorld.swift`, `GeometryKit3D.swift`, Look3D tree, loaders — densify must remain judgeable.

---

## 4) Densify removed or not converted (material)

### Deleted files (not converted to data)

| Item | Converted? | Notes |
|------|------------|-------|
| `HorseTalesBeehiveExpandLook3D.swift` | **No** | No BeehiveExpand tips in `soft_tips.ht.json`. **Visible drop.** |
| `HorseTalesIronweedSpikeLook3D.swift` | **Partial** | Soft tips still have 8× `Ironweed*` ids via Soft loader; Spike Look3D accent path gone. |

### RanchSCNWorld densify Extra deleted without washer conversion (`ce63022`)

- ~**56** private densify funcs + ~**168** call sites removed for invalid `WorldPlace` (`.jumpCourse`/`.town`/`.plaza`) and missing `RanchPalette` (`.clay`/`.skySoft`/`.leaf`/`.rock`).
- ~**1027** lines vs `f5dee4e4c4`. **Not converted** to `ranch_washers.*.bin`. **Visible drop** of those Extra props (jump-course / town / plaza / clay-palette densify).

### GeometryKit members deleted (`ce63022`, #1259 error set)

Fully removed (callers stubbed or unused):  
`beeSkepBand`, `birdBathExpandRipple`, `bubbleTrayBubble`, `bubbleTrayTowel`, `carouselCanopy`, `creekSteppingRipple`, `dewPondRipple`, `gardenHoseCoil`, `hedgeSection`, `lemonadeStandCanopy`, `marketAwningCanopy`, `picnicTableExpandUmbrella`, `pumpkinCartPumpkin`, `ropeCoilRing`, `sandboxUmbrella`, `smokehouseExpandPuff`, `steppingStonesRipple`, `steppingStonesStone`, `vineRow`, `windChimeTube`, `windSockStripe`, `xcBrushFence`  
(+ duplicate overloads kept first copy where applicable; `feedSack(index:)` **restored** as thin wrapper).

~20 Look3D files had those calls replaced with `SCNNode()` — **those accents invisible**. **Not converted** to Soft tips / washers.

### Pond stepping stones

- `HorseTalesPondLook3D.addSteppingStones` deleted (Float/`chunkyRock`). Soft tips still have Stepping* MossCrest tips. **Prop path dropped.**

### Kept / still visible densify (ht)

- **10137** Soft tips via `DensifySoftRuntime` on immersive ranch.
- **131599** ranch washers via `DensifyRanchRuntime` on immersive ranch.
- Remaining densify Swift Extra in `RanchSCNWorld` / Look3D / GeometryKit that still compiles.

---

## 5) Gate decision

**STOP — do not push yet.** Reasons:

1. **Streams:** worldmap + opening soft tips not ready; htart + non-ht washers not copied into `HorseGame/DensifyData/`. Shipping now = **ht-only** Soft/washer data → material miss for worldmap / opening / htart.
2. **Removals:** BeehiveExpand Look3D, Ranch place/palette Extra, and GK→`SCNNode()` stubs were **not** converted to data — material visible densify loss beyond Soft/washer catalogs.
3. **First-look scenes:** loaders only hit immersive ranch; opening UI / world map do not run Densify* (may be acceptable if “first 3D look” = immersive ranch — confirm).

### Unblock checklist (before the one push)

1. Wait for valid `soft_tips.worldmap.json` + `soft_tips.opening.json` (complete JSON arrays).
2. Copy all four streams into `HorseGame/DensifyData/` (prefer worker shards when valid; keep current ht soft+washers).
3. Convert or explicitly waive: BeehiveExpand, Ranch place/palette Extra → washers where torus/sphere-fit; list non-convertible.
4. Confirm product intent: immersive ranch = judge surface for Soft/washers (or wire loaders into any opening/world-map 3D hosts if they exist).
5. Grep removed symbols once more; then **one** push.

---

## 6) Local compile fixes ready (held)

- RanchSCNWorld: `Float`→`CGFloat` at #1261 geometry sites; cairn `y += Float(r) * 0.9`.
- `GeometryKit3D.feedSack(index:)` thin wrapper restored.
- `HorseTalesFeedBinLook3D.applyAll` call restored.
- Loaders **on** (not stripped).
