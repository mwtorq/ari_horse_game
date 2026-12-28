# AHG-43 / #36 — ios3d-v14 vast-world pass

**Status:** In progress — **not the user-ready**. Dual-context ship against rebuilt backlog + design-42.

## Mandatory context re-read (this ship)

- [`docs/request-backlog.md`](../docs/request-backlog.md) — rebuilt B1–B69; Open B9 + B11–B17 + standing graphics mandates
- [`docs/game-design-42.md`](../docs/game-design-42.md) — full 42 checklist (not vignette-only)

## Open + B92–B94 this pass (re-read before ship)

| ID | Intent in v14 |
|----|----------------|
| B9 | Immersive 3D realism overhaul — ranch expanse + barn + hero (still below HT bar) |
| B11 | Hinged connected stall gates (iOS + web lushPreview); gate aisle proof fixed after black-wall clip |
| B12 | Plaid + helmet HorseModel/Avatar (not cowgirl); soft satin coat |
| B13 | Vast-world framing: house, trails, multi-arena, town shops, beach hint, hills |
| B14/B15 | Keep dry CC0 photo turf; no Minecraft cards / pond-green |
| B16 | Explicit dual-doc process; design-42 landmarks called out in lushPreview |
| B17 | IPA refresh pending CI green for **1.2.0 / 190** |
| B92 | Rejection series v2–v14 kept in mind — **do not claim the user-ready** |
| B93 | Web HorseModel + fashion Avatar plaid/helmet hero (KayKit/chibi banned) |
| B94 | Seated-astride mount in barn/ride/character proofs (no T-pose / floating limbs) |

## design-42 landmarks touched (proxy + iOS)

| # | Item | v14 |
|---|------|-----|
| 5 | Care/wash area | Barn rear wash niche + back bars (web proxy; B2 still awaiting confirm on main) |
| 7 | 5 empty stalls | Web + iOS both 5 hinged stalls |
| 9 | House on same property | Farmhouse + house↔barn trail |
| 10 | Shows / arenas | Home + dressage + barrel rings + race oval hint |
| 12 | Path to town + shops | West road + 7 shop silhouettes + plaza |
| 14 | Pasture turnout | Fence ring + meadow carpet |
| 24 | Map expanse | Larger ground plane, hills, beach strip hint |

## Proofs (Project media)

- `media/ios3d-v14-pasture.png` — wide ranch (barn + town shops + horse)
- `media/ios3d-v14-barn.png` — aisle / plaid helmet
- `media/ios3d-v14-ride.png` — ride frame with depth
- `media/ios3d-v14-gate.png` — hinged connected panels (aisle cam fixed)
- `media/ios3d-v14-character.png` — storyboard hero closeup

Artifacts mirror: `/opt/cursor/artifacts/ios3d-v14-*.png`

## Honest gaps (still open under B9)

- HT / storyboard painterly quality not met (trees/sky/turf still prototype vs refs)
- Rider still reads somewhat doll-like at distance
- Town shops are silhouettes, not enterable interiors
- SideStore IPA still **188** until 190 CI uploads
- Do **not** mark B9 Done

## Build

- Marketing **1.2.0** / `CURRENT_PROJECT_VERSION` **190**
- Branch: `cursor/ios-immersive-3d-74b3` · PR [#36](https://github.com/mwtorq/ari_horse_game/pull/36)
