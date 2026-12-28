# World map densify: “3500 tips · 0 washers”

## Verdict

| Symptom | Cause |
|---------|--------|
| **3500 tips** | **Bundle cap** — packaging HTDS packer set `CAPS['worldmap']=3500` (manifest). Store has ~67–73k tips across `soft_tips.worldmap.p01–p05.json`. Loader is fine; it only sees what was packed. |
| **0 washers** | **Bundle omission, not a loader bug** — store has `ranch_washers.worldmap.bin` (4.67 MB, **146 000** HTDW records). File was never copied into `HorseGame/DensifyData/`. `DensifyWorldMapRuntime.washerShardURL()` correctly looks for `ranch_washers.worldmap.bin`; missing → empty array → UI “0 washers”. |

## Runtime capacity (already OK)

- `blobBudget = 160_000`, `washerBudget = 140_000` — full washer shard fits (stride 2 if counting slightly over).
- Soft tips LOD: instances → channels → clumps/stride when over budget; first-look mesh stays bounded.

## Size budget proposal (next push if needed)

Current DensifyData ~16 MB; SideStore IPA ~82 MB; headroom to 150 MB ≈ 68 MB.

| Item | Size |
|------|------|
| Full `ranch_washers.worldmap.bin` | +4.7 MB |
| Raise worldmap soft tips **3500 → 18000** | +~13 MB HTDS |
| Combined densify after raise | ~34 MB |
| Est. IPA | ~100 MB (under 150) |

First-look ≤ ~5 s: worldmap densify is one merged mesh off-main; washer LOD already capped. Prefer 18k tips + full washers; if sim first frame lags, drop tip cap to 12k (still far above 3500).

## Gate

Wait for run **46308571453**. Include this raise **only** if that run still needs a ranch/opening follow-up; otherwise report and hold.

## Follow-through (approved raise)

Packaging prepared for next push after `46308571453`:
- Ship full `ranch_washers.worldmap.bin` (146000 washers, 4.67 MB)
- Worldmap tip cap **45000** (≥18000; est IPA ~142 MB under 150)
- Also fixed ht washer under-bundle (full 604539) and refreshed opening washers
- Manifest records tip caps + washer policies for every stream
- Audit: `internal/stream-store-bundle-audit.md`
