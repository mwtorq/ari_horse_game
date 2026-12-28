<!-- Weekly copy of docs/world-map-guide.md on the ongoing branch, Dec 28, 2026, 3:40 PM Central. Edit the original, not this. -->

> **About this file.** Copied from the old Cursor Project store (Dec 2026). "the user" is an old nickname: read it as "the user." The sketch and the accepted render are in this repo at [`media/concept-art/world-map-guide.jpg`](../media/concept-art/world-map-guide.jpg) (photographed rotated; use the compass below, not the photo's edges) and [`media/concept-art/world-map-render.jpg`](../media/concept-art/world-map-render.jpg) (north is up; only the JPG exists here). Other image paths under `/cursor/stores/…` point to the old store.

# World map guide (canonical)

Source: the user sketch 2026-11-27 (orchestrator). Visual guide (no on-map labels in game): [world-map-guide.jpg](../media/concept-art/world-map-guide.jpg).  
**SHIP BAR (the user):** overall look/graphic styling of [world-map-render.png](../media/concept-art/world-map-render.jpg) is what the **WHOLE game** must follow (with HT realism). Not overview-only.

Unlabeled overview: [world-map-render.png](../media/concept-art/world-map-render.jpg) ([jpg](../media/concept-art/world-map-render.jpg)). Prior overs: `world-map-render-prev.png`.

**Art bar (the user 2026-11-27 23:03):** the overview’s look/graphic styling is what the **whole game** should follow (iOS 3D, opening, playable).

**Geography:** mainland contiguous land (drive from NYC) — **not** an island (the user 2026-11-27 23:13; reaffirmed 23:22).

**Held look (the user 2026-11-27 23:24 “Better”; 23:33 also OK’d #36):** current [world-map-render.png](../media/concept-art/world-map-render.jpg) — mainland, irregular SW dunes (not circle), grass racetrack smaller than town, beaches + underwater. **Hold this look**; no full overview regenerations (they restore a giant NW cave). Soft-edit NW mouth only if needed.

**Playable SoT:** `web-3d-game/src/game/world/layout.ts` — **`WORLD_HALF = 3600`**, interlocked **`MAP_TILES`**, town hub **`r: 64`** (do not enlarge). Overview must never omit checklist items when expanding or fixing camera.

**Compass:** desert **SW**, tundra **SE**, busy city **NE**, underwater **NW**. Coords: **+X east, +Z south**.

## the user checklist (all must stay visible)

| # | Element | Playable | Overview |
|---|---------|----------|----------|
| 1 | Town shops (hub) | `L.town` r64 | Small walled hub + fountain |
| 2 | Your farm + house | ranch origin + `L.house` / `L.barn` | West of town (closest) |
| 3 | 4 neighbor farms | Heather / the player / Liz / Willow | Far N / NE / S / SE spokes |
| 4 | Normal forest | `L.forest` NW — bright olive mixed canopy, open glades, rounder silhouettes | Bright olive/sage mass NW of hub; clearly lighter than dark forest |
| 5 | Dark forest | `L.darkForest` NE — near-black dense pine spires, tighter packing | Near-black dense canopy NE of hub; taller/narrower silhouette |
| 6 | Dressage + jumping (E, close) | `showGrounds.dressage` + `jump` | East pair — **one** jump only (the user 23:02) |
| 7 | Barrel + racetrack (W, close) | `barrel` + `racetrack` | West/SW — barrel must be present (not a second jump) |
| 8 | One cave (NW; see note below) | `L.caves` | North ridge mouth |
| 9 | Mine near NE city | `L.mines` | Timber headframe near city |
| 10 | Beaches except city | `beachEdgeK` / `L.beach` | Mainland coasts except NE city — must stay (the user 23:14: was lost) |
| 11 | Desert SW | `L.desert` | **Irregular** SW dunes — not a circle (the user 23:20); must stay every revision |
| 12 | Tundra SE | `L.tundra` | SE snow |
| 13 | Busy city NE | `L.busyCity` | Far NE skyline |
| 14 | Underwater NW + mer systems | `L.underwater` + kelp/merfolk/scuba | Cave-primary mer-city — must stay visible (the user 23:14: was lost) |

Do **not** drop any row when refreshing the overview or spreading tiles — the user reaffirmed 2026-11-27 23:08: **every** original prototype map element must stay. Prefer higher camera + meadow expanse over omitting landmarks. Between farms/town/paths: **some forest cover** (not bare open grass; not wall-to-wall). Cave farther from farm. Normal vs dark forest must read differently in playable + overview. Venue scale must not dwarf town.

**Cave location (clarified Dec 19, 2026 from the sketch):** the one secret cave sits in the **NW**, between the normal forest and the coast, right beside the underwater city it leads to. That is consistent with "nearest the ocean" (handoff) and "farther from the farm"; read "north ridge" above and "near pine forest" (B111) as this spot.

**Hidden underwater city (user, Dec 19, 2026):** "the world map cannot give away that the hidden ocean world is there - it needs to be discovered." Nothing about the underwater city may show from land, from the sea surface or on any in-game map or overview until the player discovers it through the NW cave: no glow, no buildings, no reef or shallows shape over it. The sea there is deep and opaque. (Backlog B151.) This overrides "must stay visible" for row 14 above: it must exist in the game, not show on the map.

## Systems

1. Racetrack — grass infield; **smaller vs town** hub (the user 23:20).  
2. Mark’s — scuba gear.  
3. Mer-horses — underwater-only; kelp/mer treats; four equine legs — [mer-horse-example.png](/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/mer-horse-example.png).  
4. Mary’s mer treats after owning a mer-horse.  
5. Cave ↔ underwater passage.  
6. Underwater NPCs: merfolk + mer-horses only.

Cross-ref: [game-design-42.md](./game-design-42.md), [request-backlog.md](./request-backlog.md) (B106–B112).


**#39 sync gate:** Do not sync #39 `beachEdgeK` perimeter (still island ring as of tip 66643a1). lushPreview stays mainland.
