# Full iOS game port — working notes

User (Nov 26): need the **FULL GAME** on iOS, not pasture v0.2 demo. Port A Horse Chapter scope into SpriteKit. Keep SideStore + App Store CI. Stack PRs. Update backlog B5.

**B6 (Nov 26):** graphics proportions inspired by **Barbie Horse Adventures: Ride and Rescue** (connected parts); ranch neutrals, **not pink**.

## Plan (user-facing)

`/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/docs/ios-full-game-port-plan.md`

## Branches

- Foundation: `cursor/ios-native-overhaul-ee64` → PR #28 (CI green)
- Full-game + B6 graphics: `cursor/ios-full-game-ee64` stacked on #28 → PR #29

## v0.3 slice landed in repo

Title/creator/NYC opening, RanchWorld hubs, GameSave systems (care/shops/shows/wild/mower/auto-care/travel/day clock), PainterlySprites horse/rider. Gaps remain in `docs/ios-parity-gaps.md` (quests/audio/resources/plant loop/dressage moves…).
