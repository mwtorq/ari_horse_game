# Art overhaul + level-1 start

## PR
https://github.com/mwtorq/ari_horse_game/pull/10 — `cursor/art-overhaul-1fb9` (bases on barrel-racing-fix / stacks toward #9)

## Level correction (user)
Reverted `f55f7a6` forced start/migrate:
- `createNewPlayer`: `level: 1`, `xp: 30`
- Removed hydrate bump of saves `< 3` → 3
- Restored steep `xpForLevel`
- Quest `m_level3` blurb restored to “Reach level 3…”
Quests remain available; nothing auto-grants level 3.

## Art (this ship)
See also `graphics-overhaul-plan.md`.
- Horse denser lofts / mane ribbons / larger eyes / coat-blended joints
- Rider Barbie proportions + navy helmet
- World de-pink → sage/wood/cream; denser tree canopies

## Artifacts
- `/opt/cursor/artifacts/art_ride_closeup.png`
- `/opt/cursor/artifacts/art_view_horse_ang_0_4.png`
- `/opt/cursor/artifacts/art_view_ride_ang_0_55.png`

## Publish
Preview from this branch for `horse-3d-play` — merge then republish for live.
