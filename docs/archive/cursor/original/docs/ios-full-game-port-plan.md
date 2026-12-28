# Native iOS full-game port — “A Horse Chapter”

**Goal:** Full SpriteKit + Swift game on iPhone/iPad (`com.timberwilde.horse_game`), SideStore + App Store CI. Browser/WebGL is secondary (lag).

**Sources:** `preferences.md`, `internal/web-3d-game-feature-list.md`, `internal/emerald-pasture-deep-systems.md`, `internal/character-appearance-spec-3d.md`, web `systems/*`.

## Stacked PRs

| PR | Branch | Delivers |
|----|--------|----------|
| #28 | `cursor/ios-native-overhaul-ee64` | Metal SpriteKit shell, SideStore/App Store CI, pasture ride v0.2 |
| **#29 (this)** | `cursor/ios-full-game-ee64` | Full-game **architecture + playable loop**: title, full creator, NYC opening, multi-hub ranch, care, shops, shows stubs, wild horses, mower, auto-care, discovery/fast travel, day clock, save |
| Later | stacked | Deeper show physics, farming plots fidelity, audio beds, quest graph parity, ranch upgrades art |

Base for #29: stack on #28 (`cursor/ios-native-overhaul-ee64` → then both → `main`).

## Systems parity map (web → iOS)

| Web | Native (SpriteKit) |
|-----|--------------------|
| `opening.ts` NYC + Mom call + inheritance | `OpeningNYCView` + story beats |
| `appearance` / creator | `AppearanceCatalog` + `CreatorView` (all unlocked) |
| `playerState` / profiles | `GameSave` + UserDefaults |
| `dayClock` | `DayClock` (24 min = 24 h) |
| horses / needs / stalls | `HorseRecord` + barn 5 stalls + care actions |
| shops / NPCs | town hubs + shop sheets (Mary, Gary, Ray, Mark, Frank, Rosa, Juan) |
| shows | Jump / Dressage / Barrel / Race entry + simplified run |
| wild horses / tame | meadow spawn + bond/tame |
| mower | lawn interact (10 coins) |
| Mark auto-care L3/225 | hireable stablehand flag |
| discovery / fast travel | `explored[]`; travel only after visit |
| quests / economy | coins, XP, level, daily trail stubs |

## Hard requirements (user)

- **100% feature parity** — no demos, no cut scope. Track every gap in `docs/ios-parity-gaps.md` until Done.
- **Graphics (B6)** — full visual rewrite quality (subtle polish fails); proportions inspired by **Barbie Horse Adventures: Ride and Rescue**; ranch neutrals — **not** that game’s pink theme; Horse Tales Emerald Valley painterly look; before/after proof for visual milestones.

## Explicitly deferred only while tracked as Missing

Rows marked Missing in `ios-parity-gaps.md` (e.g. P19 quests, P22 audio) remain open work — not cancelled. Web-only bugs B1–B4 stay on the web track in parallel.
