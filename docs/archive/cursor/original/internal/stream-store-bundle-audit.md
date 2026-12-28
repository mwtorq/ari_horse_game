# Stream store→bundle audit (worldmap raise push)

DensifyData after pack: **73.39 MB**. Est SideStore IPA ≈ **142 MB** (raw densify delta; prior IPA ~85 MB / densify ~16 MB). Budget: IPA ≤ ~150 MB, first look ≤ ~5 s, worldmap tips ≥ 18000.

## Soft tips

| stream | store source | bundled | status |
|--------|-------------:|--------:|--------|
| ht | 50000 | 2800 | deliberate tip cap 2800 (hub-priority) in manifest |
| opening | 65472 | 2200 | deliberate tip cap 2200 |
| htart | 90052 | 2200 | deliberate tip cap 2200 |
| worldmap | 72750 | 45000 | deliberate tip cap 45000 (round-robin-places); raised for judgeable IPA |
| nyc | 260 | 260 | full (uncapped) |

## Washers

| stream | store | bundled | status |
|--------|------:|--------:|--------|
| ht | 604539 | 604539 | **fixed omission** — was ~131k bundled vs ~604k store with no washer cap; now full-store |
| opening | 65472 | 65472 | refreshed full-store |
| worldmap | 146000 | 146000 | **fixed omission** — was missing from DensifyData; full bin shipped |
| htart | 0 | 0 | intentional absent — no store washer shard |
| nyc | (none in store) | 319 | keep DensifyData seed; no store shard |

## First-look note

WorldMapRuntime `blobBudget=160000` / `washerBudget=140000` LOD keeps mesh instance count bounded regardless of tip/washer source size. Full worldmap washers (146k) use stride 2 under washerBudget.
