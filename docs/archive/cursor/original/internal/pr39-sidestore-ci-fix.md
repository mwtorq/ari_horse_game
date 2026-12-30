# PR #39 SideStore CI fix

## Cause
Pre-existing `HorseGame.xcodeproj` damage from #32 (same as B18 / [#33](https://github.com/mwtorq/ari_horse_game/pull/33)): nested Cloud `PBXFileReference` objects inside `Products` children → xcodebuild exit 74.

Not caused by web-3d B106–B112 diffs.

## Fix on `cursor/world-map-mer-horse-26a6`
Commit `914606d` — restore Products children to `HorseGame.app` only (matches #33 head `c251eb9` for that file).

## Status
**CI green** on `914606d` (both SideStore + App Store checks success). AHG-46 For Review — awaiting the user merge of [#39](https://github.com/mwtorq/ari_horse_game/pull/39).
