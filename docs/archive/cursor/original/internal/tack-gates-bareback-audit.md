# Tack assignment, bareback, tack room, town/arena gates — audit

Scope: `/agent/repos/ari_horse_game/web-3d-game` (requested files + supporting systems).

---

## 1) Relevant file paths + line ranges

### Tack ownership & global assignment

| Path | Lines | Role |
|------|-------|------|
| `/agent/repos/ari_horse_game/web-3d-game/src/game/systems/playerState.ts` | 48–49, 116, 123, 146–147 | `tackId` + `ownedTack[]` on `PlayerState`; new-game seeds all 4 starter sets |
| `/agent/repos/ari_horse_game/web-3d-game/src/game/systems/types.ts` | 38–66 | `HorseRecord` — **no** per-horse tack field |
| `/agent/repos/ari_horse_game/web-3d-game/src/game/systems/appearance.ts` | 255–273 | `TACK` defs, `STARTER_TACK`, `tackDef()` |
| `/agent/repos/ari_horse_game/web-3d-game/src/game/systems/shops.ts` | 18–28 | Gary shop catalog (4 free starters + 4 paid sport sets + tools) |
| `/agent/repos/ari_horse_game/web-3d-game/src/game/opening.ts` | 124, 141, 212–233 | Opening picks starter tack → `createNewPlayer({ tack })` |
| `/agent/repos/ari_horse_game/web-3d-game/src/game/menus.ts` | 56–57, 93–109, 486–508 | `tack_rack` → Tack Room modal; shop buy appends to `ownedTack` |
| `/agent/repos/ari_horse_game/web-3d-game/src/game/Game.ts` | 300–302, 344–345, 866–882 | Active horse alone gets `p.tackId`; mount applies tack / wild bareback |
| `/agent/repos/ari_horse_game/web-3d-game/src/game/horseModel.ts` | 343–376, 1217–1240, 1641–1642 | `setTack(id \| null)` builds/clears saddle+bridle+boots |

### Bareback

| Path | Lines | Role |
|------|-------|------|
| `/agent/repos/ari_horse_game/web-3d-game/src/game/Game.ts` | 873–878, 928, 1384 | Wild mount/dismount/adopt force `setTack(null)` |
| `/agent/repos/ari_horse_game/web-3d-game/src/game/horseModel.ts` | 1219–1227 | `setTack(null)` clears all tack meshes (visual bareback) |

### Tack room UI / barn interactions

| Path | Lines | Role |
|------|-------|------|
| `/agent/repos/ari_horse_game/web-3d-game/src/game/world/layout.ts` | 20–27 | `L.tackRack`, wash/hay/grain spots |
| `/agent/repos/ari_horse_game/web-3d-game/src/game/world/barn.ts` | 720, 791–847 | Decorative saddles/bridles; interactable `tack_rack` |
| `/agent/repos/ari_horse_game/web-3d-game/src/game/world/builders.ts` | 27 | `tack_rack` kind |
| `/agent/repos/ari_horse_game/web-3d-game/src/game/menus.ts` | 48–57, 486–508 | Opens “Tack Room” — pick one set for active horse |
| `/agent/repos/ari_horse_game/web-3d-game/src/game/Game.ts` | 1462–1469 | `tack_rack` is foot-only interactable |
| `/agent/repos/ari_horse_game/web-3d-game/src/game/ui.ts` | 244–271 | Generic `modal()` used by Tack Room (no tack-specific UI) |
| `/agent/repos/ari_horse_game/web-3d-game/src/game/systems/npcs.ts` | 160–176 | Gary tip: switch tack at barn rack |

### Town / arena gates, teleports, level unlocks

| Path | Lines | Role |
|------|-------|------|
| `/agent/repos/ari_horse_game/web-3d-game/src/game/world/layout.ts` | 143–211, 251–283 | `REGIONS` (level gates) + `FAST_TRAVEL` spots |
| `/agent/repos/ari_horse_game/web-3d-game/src/game/world/nature.ts` | 734–759 | `buildGates()` — pink barrier + “closed” sign per region |
| `/agent/repos/ari_horse_game/web-3d-game/src/game/world/places.ts` | 29–30, 125–208, 926 | West **ranch town gate** (manual open/close, not level-locked) |
| `/agent/repos/ari_horse_game/web-3d-game/src/game/world/world.ts` | 206–216, 389 | Home `railArena` gap; `buildGates` |
| `/agent/repos/ari_horse_game/web-3d-game/src/game/world/courses.ts` | 117–149 | `railArena` — permanent fence gap (not an unlock gate) |
| `/agent/repos/ari_horse_game/web-3d-game/src/game/Game.ts` | 286–297, 1530–1535, 2614–2645 | `regionOpen`, ranch_gate toggle, `fastTravel` / `travelUnlocked` |
| `/agent/repos/ari_horse_game/web-3d-game/src/game/menus.ts` | 773–799, 924–943, 961–969 | Trailer haul teleports; map Fast travel UI + locked region overlay |
| `/agent/repos/ari_horse_game/web-3d-game/src/game/systems/playerState.ts` | 42–43, 391–393 | Quest `grants` unlock regions early |
| `/agent/repos/ari_horse_game/web-3d-game/src/game/systems/npcs.ts` | 91, 155, 176, 219 | Quests granting `north_farms`, `beach`, `show_grounds`, `forest` |

---

## 2) Current behavior summary

### Tack assignment

- **Global, not per-horse.** `PlayerState.tackId` is the single equipped set; `ownedTack` is the inventory of sets.
- **Only the active horse** renders that set (`Game.makeActor` / `syncHorses`). Other owned horses show **no tack** (`null`).
- **Tack Room** (`menus.tack`): lists `ownedTack`, sets `p.tackId`, calls `activeActor()?.model.setTack(id)`, saves. Copy says “active horse” but state is still global — switching active horse later reuses the same `tackId`.
- **Buy flow:** Gary’s shop pushes id into `ownedTack`; does **not** auto-equip.
- **Mount (owned):** forces `setTack(this.p.tackId)`.
- **Opening:** player picks one of 4 starters; all 4 are still granted in `ownedTack`.
- Shop copy claims sport bonuses (“Jumping +3”) but **showRuntime has no tack lookups** — bonuses are flavor text only today.

### Bareback

- **Supported visually:** `HorseModel.setTack(null)` strips saddle/bridle/boots.
- **Gameplay use:** wild horses only — mount/dismount keep `null`; adopt also leaves newly owned horse without tack mesh until they become active and get `p.tackId`.
- **No UI** to ride an owned horse bareback (Tack Room has no “None” / “Bareback” row).

### Tack room

- Barn west-back room: decorative wall racks + interactable labeled “Change tack / grab brushes”.
- Interaction opens modal only for **choosing among owned sets**. Brushes/grooming are separate (`wash` / brush key), despite the label.
- Foot-only; cannot open while riding.

### Town / arena gates & teleports

**Town road gate (ranch):**
- Manual swing gate on west ranch fence (`ranch_gate` / `toggleTownGate`). Closed by default; E toggles collider `ranch_gate_town`.
- **Not** level-gated. Town itself is **not** in `REGIONS` — reach by riding west once the gate is open; discover → fast travel.

**Home arena:**
- Always-open rail gap (`railArena(..., "n")`). Not an unlock/teleport.

**Level / quest region gates (`REGIONS`):**

| id | level | also via quest grant |
|----|-------|----------------------|
| show_grounds | 2 | Gary “Clean Tack Day” |
| beach | 3 | Mary apple quest |
| north_farms | 4 | Frank harvest quest |
| racetrack | 5 | — |
| forest | 6 | Mark firewood quest |
| caves | 9 | — |
| mines | 12 | — |

`regionOpen` = `level >= r.level || grants.includes(id)`. On open: gate mesh hidden, collider tag disabled.

**Fast travel / teleports:**
- Map (N) → Fast travel list from `FAST_TRAVEL`. Need explore (or starter) **and** region open if `spot.region` set.
- `fastTravel`: dismount if riding, teleport player (+ led horse); blocked mid-show / moving.
- Town is discover-only (no `region`). Trailer hauls to far showgrounds / home (upgrade required, not level gates).
- No dedicated “arena gate teleport” — show_grounds FT lands near courses after unlock+discover.

---

## 3) Gaps vs desired features

### A) Assign owned tack to a horse

**Gap: per-horse equip does not exist.**

- Need `HorseRecord.tackId` (or map) + UI to pick horse + set (or equip-on-active that persists when switching horses).
- Today switching active horses via `focusHorse` updates `activeHorseId` only — **does not** call `syncHorses`/`setTack`, so mesh can lag until mount/`takeOut`/`syncHorses`.
- Tack Room cannot assign set X to horse A and set Y to horse B; one global `tackId`.
- Non-active horses always look bareback even if “equipped” conceptually.

### B) Ride bareback

**Gap: no player-controlled bareback for owned horses.**

- Model supports it; only wild path uses it.
- Missing: Tack Room “Bareback” / unequip; mount path that allows `null` for owned; optional persistence (`tackId: null` on player or horse).
- Adopted wilds briefly look bareback then jump to global tack when focused/mounted — no intentional bareback choice.

### C) Town / arena gates with level-unlock teleports

**Partial / mismatched:**

| Expectation | Current |
|-------------|---------|
| Town gate level-unlock + teleport | Manual ranch gate only; town unlocked by discovery; FT after explore — **no level requirement** |
| Arena gate level-unlock + teleport | Home arena always open; **Show Grounds** is the gated “arena” (Lv2 / quest) with FT after unlock+explore |
| Level-unlock teleports at gates | Unlocks remove **physical barriers**; teleports are **map Fast travel**, not gate interactions |
| Interact-at-gate → teleport when unlocked | No `Interactable` on region gates — only fence+sign; no gate teleport prompt |

**To close the gap:** gate interactables that check `regionOpen` / level, toast when locked, and call `fastTravel` (or dedicated teleport) when open; optionally level-lock town FT and/or replace manual ranch gate with level logic if town should be gated.

---

## Supporting notes (requested files)

- **`ui.ts`:** shell only (`modal`, HUD, minimap canvas) — no tack/gate logic.
- **`layout.ts`:** authority for `L.tackRack`, `REGIONS`, `FAST_TRAVEL`, ranch gaps.
- **`places.ts`:** town shops (Gary’s Tack building), ranch town gate; not region gates.
- **`barn.ts`:** tack room props + `tack_rack` interactable only.
