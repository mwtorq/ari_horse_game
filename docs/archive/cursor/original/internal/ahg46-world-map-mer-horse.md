# AHG-46 — World map + mer-horse (B106–B112)

Web-3d-game systems on new branch `cursor/world-map-mer-horse-26a6` from `main`. Did not touch iOS realism `#36`.

## Landed

| ID | Implementation |
|----|----------------|
| B106 | Hub-and-spoke `layout.ts`: town hub east of ranch; **compass fix** desert SW, tundra SE, busy city NE, underwater NW; forests/mine/cave/shows/race; beaches all edges except busy city NE; removed floating farm/region/mine labels |
| B107 | Racetrack `rx:78 rz:40`, wider ribbon, denser rails/segs, smoother lap `da` tolerance |
| B108 | `scuba_gear` at Mark’s; deeper swim when owned |
| B109 | `createMerHorse` + underwater spawn/tame; kelp trust; `applyMerForm` keeps **all four legs**, gold horn + trailing fluke (the user example — not hippocampus) |
| B110 | Mary mer treats gated by `ownsMerHorse()` |
| B111 | Cave portal interactable ↔ underwater city |
| B112 | Merfolk NPCs Marina/Nereus/Coralyn + mer herds; underwater build props |

## Backlog

B106–B112 → `awaiting confirm (PR)` in `docs/request-backlog.md`. No further Open polish for these IDs until the user merge/feedback.

## Status (America/Chicago)

- PR [#39](https://github.com/mwtorq/ari_horse_game/pull/39) · head `c1b6916` (expanse + far city + farms/forests; town size kept)
- CI green on `c1b6916`
- Spec + B106/B109 + overview render in store
- Left iOS realism `#36` alone

## Files (repo)

Primarily under `web-3d-game/src/game/world/*`, `systems/{shops,horses,types,playerState,npcs,appearance}.ts`, `Game.ts`, `menus.ts`, `horseModel.ts`, `showRuntime.ts`, `courses.ts`.
