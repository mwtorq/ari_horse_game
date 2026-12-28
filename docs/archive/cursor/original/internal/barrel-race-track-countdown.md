# Barrel / race track updates

## PR
https://github.com/mwtorq/ari_horse_game/pull/9 — branch `cursor/barrel-racing-fix-1fb9` → `cursor/web-3d-horse-ride-1fb9`

## Shipped on branch
- Barrel racing: timer-line start/finish, per-barrel engage reset, direction-aware circles
- Bob’s racetrack enlarged to **rx 56 / rz 28** (was 30/13), wider dirt ribbon, larger grandstand + region pad
- Race start **3 → 2 → 1 → Go!** hold (flat race on enter; barrel after timer-line cross)
- **T** fast-turn only while barrel or flat race is `running`

## Evidence
- `/opt/cursor/artifacts/race_countdown_go.png` — HUD “Starting in 3” + “T — fast turn” at the gate
- `/opt/cursor/artifacts/racetrack_bigger.png` — minimap shows enlarged oval around show grounds

## Publish
Preview built from this branch for `horse-3d-play`. Live update needs merge into default then republish.

## Still open (AHG-12)
Tack room assign/bareback; town/arena gates + level teleports polish.
