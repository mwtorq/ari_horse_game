> **About this file.** Copied from the old Cursor Project store (Dec 2026). "Steve" in Source and Detail columns is an old nickname; read each credit as "the user," and never address the user by a name. Links to `bc-…` agents, `internal/` and `media/` paths, `preferences.md` and `world-map-guide.md` point to the old store and are not in this repo. **Cleaned up Dec 19, 2026:** reused IDs renumbered (B221 to B224, each row says which ID it had); standing rules, superseded SceneKit-era rows and user-confirmed Unity rows moved to their own sections; every older web and SceneKit ask checked against the Unity game in "Unity coverage of older asks" near the end. Statuses older than that pass may still lag; update rows rather than trusting them.

# Request & bug backlog

Central list of **every** addition, bug fix, graphics complaint, feature, and requirement Steve (or the user) sent to this Project orchestrator or any child/subagent/worker. Tracker tasks link here; do not drop one-offs when priority shifts.

## Mandatory context for every revision

**Steve requires that every revision keep both of these in mind — not vignette-only work:**

1. **This file** (`docs/request-backlog.md`) — all open bugs, graphics bars, distribution rules, and one-offs.
2. **[game-design-42.md](./game-design-42.md)** — the full 42-point design checklist (economy, care, shows, town, map, daily schedule, townsfolk, gaits).

Do **not** ship a pass that only fixes one prop/character vignette while ignoring the rest of the world or the checklist. Re-read both documents at the start of each turn.

Coverage proof for this rebuild: [`internal/backlog-rebuild-coverage.md`](../internal/backlog-rebuild-coverage.md).

---

## Graphics / realism mandate (current bar)

Standing bar for iOS + web playable graphics. **Repeated by Steve many times** — none of these may be dropped:

| Mandate | Detail | Repeated |
|---------|--------|----------|
| Immersive **3D** on iOS | SceneKit/Metal/RealityKit — **not** SpriteKit 2D. “I TOLD YOU 3D FROM THE BEGINNING.” | Orchestrator + [iOS immersive 3D](bc-4bf980ce-08f5-52c7-8b70-e0270ae574b3) |
| Lush **REALISTIC** Horse Tales / storyboard quality | **Hard ship gate** (Steve: “It hasn't been” definitive — enforce). Match HT emerald valley + storyboards. Soft painterly light, vibrant greens/sky. No prototype pass counts as progress. | Many rejections v2–v14 |
| **world-map-render.png style = whole game** | Steve: overall look/graphic styling of concept-art `world-map-render.png` is what the WHOLE game should follow. Ship bar with HT hard gate. | Steve 2026-11-27 23:03 |
| **Ride and Rescue** proportions | Connected graceful horse/rider; **not chunky**; ranch neutrals — **not pink**; never say “Barbie Closet.” | Orchestrator + Playable 3D |
| **Vast world, not vignette** | Entire ranch/barn/meadow/trails/town-path/lighting realistic end-to-end. “This is a vast world in this game.” | 2026-11-27 |
| **Full game-design-42 every revision** | Keep entire checklist in mind; no vignette-only scope. | 2026-11-27 + this rebuild |
| **This backlog every revision** | Mandatory context alongside game-design-42. | Steve / coordinator 2026-11-27 |
| **Hinged connected stall gates** | Real door panels on posts (open/closed) — not floating rails. | Steve direct → iOS 3D |
| **Horse + rider match storyboards** | Re-open concept-art before editing; not mannequins / Roblox / KayKit chibi. | Steve direct |
| **No Minecraft / blocky** | Ban rectangular grass, cuboid props as hero look, voxel lawn, chunky faceted ground. | Repeated |
| **No bubbly / cartoon prototypes** | Ban sphere-blob trees, soft plastic/chibi props, unrealistic stylized cute as hero look. | Steve 2026-11-27 |
| **No pond-green / green-water ground** | Dry matte turf; no glossy/wet/streaky meadow; no shiny pond green. | Repeated (“ground is absurd”, “green water”) |
| Bare minimum = **browser web-3d look**; target = HT + storyboards | Port web HorseModel/Avatar as hero meshes; then upgrade env/materials. | iOS 3D v11+ |
| Prove with **full-frame screenshots** + refresh **SideStore IPA** | Project store `media/`; no strip proofs; CI green. | Ongoing |
| **No web publish** unless Steve asks again | Primary distribution = native iOS (SideStore + App Store). | 2026-11-26+ |
| **No idle** while Open backlog rows exist | Workers chain turns continuously until Done / user confirm. Violated again 2026-11-27 ~30–45+ min — never wait for a kick. | Steve |
| Spend real time — **no shallow passes** | Rejected: lighting tweaks, atlas strips, primitive SceneKit polish. | Repeated |

The current graphics bar is carried by the Unity game (B12, B124, B144, B150). The SceneKit owner row B9 is superseded.

---

## Design scope pointer

Canonical numbered design (do **not** duplicate each of the 42 as separate backlog rows unless also filed later as a bug/addition):

→ **[docs/game-design-42.md](./game-design-42.md)**  
World layout + mer-horse/scuba rules: **[docs/world-map-guide.md](./world-map-guide.md)** + sketch `media/concept-art/world-map-guide.jpg`.  
Abbreviated systems note: `internal/web-3d-game-feature-list.md`, `internal/emerald-pasture-deep-systems.md`.  
Appearance/storyboard catalog: `internal/character-appearance-spec-3d.md`, `preferences.md`.

---

## Open

| ID | Title | Status | Source | Date | Detail | Related |
|----|-------|--------|--------|------|--------|---------|
| B241 | Rosa's Horse Sales: buy horses in town (design points 8 and 31; older asks B46, B81) | built (backlog thread), awaiting check build and device check | Backlog thread, from the user's "backlog work" | 2026-12-19 | "Shop" at Rosa's Horse Sales opens her list: five horses that change every three game days, always one quiet beginner horse for 275 coins, the rest breeds from Breeds/breeds.json near their catalog price (dearer breeds need level 3, 6 or 10); for a creator profile without the farm's Paint, the Paint is offered for 1,200. Rosa brings the horse to the lowest free stall (refused when the barn is full). A bought horse is a copy of a herd horse of the same breed, so it shares that horse's meshes and textures (almost no extra memory on the 3 GB iPad); kept per profile and back in its stall at every start. Code `unity/Assets/Backlog/Scripts/HorseDealer.cs`; hooks RanchShop.OpenSpecial, RanchHorse.Roster. Not yet: horses standing at Rosa's barn to look at; prices in XP (B81 "EXP horses") are done as level limits instead. | B46 · B81 · B226 · B162 |
| B242 | Free grain bin in the barn; carry at most 5 hay or grain (design point 13; older asks B48, D3) | built (backlog thread), awaiting check build and device check | Backlog thread, from the user's "backlog work" | 2026-12-19 | "Take grain" at the lidded feed barrels at the back of the barn; each press of Take hay or Take grain adds one, up to 5 in all; Feed grain (fills more) or Feed hay uses one. Hay still tames wild horses. Code in RanchPlayer (care) and a "grain" station prop in layout.json. | B48 · D3 · B138 · B199 |
| B234 | Creator: rider and horse not visible while designing | fix built (PR pending), awaiting user confirm | User → coordinator (device, run 50530635479) | 2026-12-19 | “when designing your rider or horse, you need to be able to see what you're designing (profile screen)”. Cause: the creator camera aimed to the wrong side, so the rider and horse sat under the option panel. Fix: aim corrected; the creator has its own camera (game camera off while it shows); the rider stands where the player stands; the starter horse is brought alongside on the Horse page and put back after. CI stills `creator-screen-*.png`. | B225 · B233 |
| B225 | Character creator: design your rider and the one starter horse | in ongoing (PR 104, check run 50505289203 green); awaiting user confirm on device | User → coordinator | 2026-12-19 | “Need to scope/build functionality to design your character”. Creator screens (`unity/Assets/Creator`): You (girl or boy, skin, hair, hair color, shirt, pants, boots), Horse (one starter Morgan, user chose “One starter”: color bay, tan, black, brown, chestnut, white; mare, gelding or stallion; Western or English, brown or black leather), Names (you, Nana's horse, farm). Live 3D view of the real rider and horse, drag to turn. Runs on first run, new game and new profile; Menu > Change look later. Picks saved per profile (RanchStore `look_*`). All unlocked. Starter uses the Akhal-Teke body until a Morgan model exists; English saddle model not yet made (style is saved). | B22 · B23 · B79 · B104 |
| B140 | Prep realistic sound driven by ground, actions and environment | first set live (PRs 54, 56, 61; run 50453268861); user: "sounds is good for now" (Dec 19). Still to add: tack, drinking, gate and pump sounds, breathing loops, a clean wind, night and other regions | User → coordinator | 2026-12-19 | “prep for realistic sounds based on textures/actions/environment/ground”. Sound system in `unity/Assets/Sound/`: surface detection from terrain layers, materials and tags; hoof beats timed by the animation with real gait rhythms; player footsteps; action sounds (gate, pump, hay, brush, mount); ambient zones per region with day and night beds, wind, barn echo and underwater muffling. Also covers design point 42-list B66 (locale-varying sound). Free CC0/CC-BY sources only. | B66 · `unity/Assets/Sound/README.md` |
| B141 | Horse sounds too | first set live (PRs 54, 56, 61; run 50453268861); user: "sounds is good for now" (Dec 19). Still to add: tack, drinking, gate and pump sounds, breathing loops, a clean wind, night and other regions | User → coordinator | 2026-12-19 | “horse sounds, too”. Whinny, nicker, snort, blow after work, breathing that rises with gait and one breath per stride at canter and gallop, chewing, grazing, drinking, bit jingle, saddle creak, mount and dismount. | B140 |
| B134 | People in the game: player riders + townsfolk | built and in the download (PRs 53, 55, 59); user saw the rider on device; townsfolk in town (B158) and the 11 more people (B159) not yet confirmed | User → coordinator → people thread | 2026-12-19 | “where are the people?” Free realistic rigged humans: MakeHuman/MPFB2 (CC0) riders F/M with onboarding outfits + hair, seated-astride RideSit; 7 shopkeepers (incl. Ray, Mark); Rocketbox (MIT) background people. Unity/Assets/People + Tools/people. | people-candidates/ · B135 |
| B11 | Hinged connected stall gates | done in Unity, awaiting device check: all six barn stalls have hinged gates on posts (B161); the SceneKit Dutch doors are superseded | Steve → orchestrator → iOS 3D | 2026-11-27 | “Stall gates aren't even connected gates.” Real hinged door panels on posts, not floating rails. Cross-ref B9. #42: Dutch stall/pasture/barn top leaf + race paddock + jump in-gate hinged. Needs Steve live confirm. Unity, Dec 19 overnight: each of the six barn stalls has a hinged gate on its post that swings into the stall when you or a horse come up to it and shuts behind (`StallGate` model, `RanchGate`). Awaiting device check. | #36 · [#42](https://github.com/mwtorq/ari_horse_game/pull/42) · `ios3d-v14-gate.png` |
| B12 | Horse + rider match storyboards / realism | in progress in Unity: MakeHuman riders seated astride (B134, B142), paint horse and Akhal-Teke (B131, B132); open parts are gaits (B144), jumping (B145), faces and eyes (B147, B200) | Steve → orchestrator → iOS 3D | 2026-11-27 | “Horse and rider are not at all realistic. Look at the storyboards again.” Fashion/Ride-and-Rescue proportions; seated astride; web HorseModel/Avatar product line. Cross-ref B9. | #36 · concept-art/ |
| B106 | World map layout from Steve sketch | in Unity as B150: 7.8 km world from the sketch and render, passes 1 to 3 built, world map screen with fog (B197). Web version (no labels, town for shops, beaches except the busy NE city) landed Nov 27 on `cursor/world-map-mer-horse-26a6` | Steve orchestrator + [world-map-guide.jpg](../media/concept-art/world-map-guide.jpg) | 2026-11-27 | Hub-and-spoke; compass SW/SE/NE/NW; beaches except busy city; **VAST** (`WORLD_HALF` 3600 + interlocked tiles). #39 merged; continue densify playable map toward [world-map-render.png](../media/concept-art/world-map-render.jpg) look (hold overview). Spec: [world-map-guide.md](./world-map-guide.md). | AHG-49 · B107–B112 · [#39](https://github.com/mwtorq/ari_horse_game/pull/39) merged |
| B107 | Bigger, smoother racetrack | done in Unity, awaiting device check: racetrack in the world with a timed race lap (B187), in the current download | Steve orchestrator 2026-11-27 | 2026-11-27 | Larger oval (rx78/rz40), wider dirt ribbon, denser rails, smoother lap tracking. Landed in #39; keep polishing until user OK. | world-map-guide.md · AHG-49 |
| B108 | Scuba gear at Mark’s equipment shop | still wanted in Unity: not built yet (no scuba at Mark's; deeper swimming waits on B173). Web version landed Nov 27 | Steve orchestrator 2026-11-27 | 2026-11-27 | Scuba at Mark’s; enables deeper underwater swimming. Landed in #39; densify mer/beach until user OK. | Mark · B106 · AHG-49 |
| B109 | Mer-horses: underwater-only + kelp trust | still wanted in Unity: no mer-horses yet (four equine legs, horn and fluke, not a hippocampus). Web version landed Nov 27 | Steve orchestrator 2026-11-27 | 2026-11-27 | Mer-horses spawn/tame underwater only; kelp/mer treats; horse+unicorn+mermaid with **four equine legs** (not hippocampus) — [mer-horse-example.png](/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/mer-horse-example.png). | B106 · B110 · AHG-49 · #39 merged |
| B110 | Treat shop: mer treats only after owning mer-horse | still wanted in Unity: waits on mer-horses (B109) and the treat shop stock (B169). Web version landed Nov 27 | Steve orchestrator 2026-11-27 | 2026-11-27 | Mary’s kelp/mer treats hidden until player owns a mer-horse. Landed in #39; keep until user OK. | Mary · B109 · AHG-49 |
| B111 | Secret cave passageway → underwater city | built in Unity, awaiting device check: the NW cave leads to the hidden sea city and back (B151). Web version landed Nov 27 | Steve orchestrator 2026-11-27 + sketch | 2026-11-27 | Cave near pine forest teleports to underwater city (and back). Landed in #39; densify cave/NW until user OK. | B106 · AHG-49 |
| B112 | Underwater NPCs: merfolk + mer-horses only | open (in progress): Unity merfolk models Marina, Nereus, Coralyn built (people thread, Dec 19: MakeHuman CC0 top, original scaled tail and fluke, Idle/Swim, MerWander); placement waits for the underwater city (world pass 3); mer-horses not started | Steve orchestrator 2026-11-27 | 2026-11-27 | Marina / Nereus / Coralyn + mer-horse herds; no land townsfolk residents. Landed in #39; densify lagoon until user OK. | B106 · B109 · AHG-49 |
| B124 | Unity M1 look pass toward concept 04a: lane, leafy trees, soft grass, wildflowers, barn battens, white paint, lighter sky | in progress as the realism work: trees (B167), matte ground (B189), walk-in barn (B161), country-town restyle (B198); judged against concept 04a and the 70% bar | User → coordinator | 2026-12-19 | Move the Unity ranch toward `04a-farm-fifteen-years-ago.jpg`. Judge with full-frame side-by-sides against the 70% bar. | [#52](https://github.com/mwtorq/ari_horse_game/pull/52) · PR 50 · B9 |
| B125 | Unity-only changes must not trigger the Swift macOS build | done in the repo: the Swift workflow now runs only when started by hand (user Dec 19: "Yes, turn off") | User → coordinator | 2026-12-19 | Saves macOS minutes: changes only under `unity/` must not run `build-ios-ipa.yml`. | [#52](https://github.com/mwtorq/ari_horse_game/pull/52) · B114 · B117 |
| B129 | Walking controls rework: look drag not intuitive, walking too slow | awaiting confirm: user said "mobility and speed is better" (run 5) | User → coordinator | 2026-12-19 | “controls are mediocre”, “the look/drag isn't intuitive”, “walking speed is a bit slow”. Run 5: faster pace, eased starts. User: “mobility and speed is better”. | [#52](https://github.com/mwtorq/ari_horse_game/pull/52) |
| B130 | One finger moves, two fingers change the camera; remove the on-screen circle | built (run 6 on), in the current download; awaiting confirm | User → coordinator | 2026-12-19 | “single finger should move you around, double finger on the screen should allow changing camera”; “also remove the little circle arrow thing when moving around”. In Unity run 6. | [#52](https://github.com/mwtorq/ari_horse_game/pull/52) |
| B222 | Jumping while riding (was B135, a reused ID) | built; follow-ups are B145 (realism) and B224 (timing bar and falling rails) | User → coordinator | 2026-12-19 | “add jumping”. Jump button from a trot or faster, jump clip on the paint horse, two practice jumps in the paddock. Timing bar and falling rails (design 11, B45) still to do. | [#52](https://github.com/mwtorq/ari_horse_game/pull/52) |
| B136 | Akhal-Teke gait looks weird, hunched up | fix in run 8, awaiting confirm | User → coordinator | 2026-12-19 | “the akhal-teke gait looks weird” / “hunched up”. Cause: the derived walk pulled the legs toward their average pose, leaving them half bent and the body crouched. Legs now keep full reach. | [#52](https://github.com/mwtorq/ari_horse_game/pull/52) |
| B137 | Fell off a cliff into oblivion while riding | fix in run 8, awaiting confirm | User → coordinator | 2026-12-19 | Horses had no world bounds. Now turned back at 240 m from the ranch, and anything below the land respawns on the last good ground. Bounds to grow with the world map work. | [#52](https://github.com/mwtorq/ari_horse_game/pull/52) |
| B138 | Care loop first pass: feed hay, pump water, brush; needs that run down | built and in the download; hay, trough and pump moved into the barn (B199) | User → coordinator | 2026-12-19 | From design points 3, 13 and 27. Hay stack, hand pump, trough, Fed / Water / Coat levels saved on device, thirsty horse drinks by itself, unfit horse will not gallop. | [#52](https://github.com/mwtorq/ari_horse_game/pull/52) |
| B139 | Include the people in the build: rider in the saddle, townsfolk and background people on the ranch | built, user saw the rider on device Dec 19 (PR #55); fit issues are B142, B143 | User → coordinator | 2026-12-19 | Rider figure appears on the horse while riding (on foot stays first person). Seven named townsfolk and six background people stand on the ranch for now; shopkeepers move to town when the town exists. Wired from the people assets of PR #53. | branch claude/project-thread-ldgvdj |
| B143 | Rider does not move with the horse | built; user: "legs and rider are better now" (Dec 19); posting trot built as B160 | User → coordinator | 2026-12-19 | Seat now follows the horse's spine bone; upper body leans with pace and gives with the back. Posting trot still to do. | branch claude/project-thread-ldgvdj |
| B144 | Horse gait of both horses is not realistic enough | in progress | User → coordinator | 2026-12-19 | Needs real animation work: one clip per gait with no cross-gait blending, hoof speed locked to ground speed, true three-beat canter, clean transitions. Check free redistributable animation sets first. | |
| B145 | Jumping is unrealistic | in progress | User → coordinator | 2026-12-19 | Needs approach, takeoff, bascule, landing and recovery; today it is a run clip plus a physics hop. Follows B222. |  |
| B147 | Akhal-Teke facial features are frightening | in progress | User → coordinator | 2026-12-19 | Cause: the model's face morphs were dropped (gaping mouth with teeth) and even thinning crumpled the head. Morphs now baked, head thinned gently. Natural eyes per B63. | branch claude/project-thread-ldgvdj |
| B148 | Saddle on the Akhal-Teke | built, awaiting device check | User → coordinator | 2026-12-19 | Paint horse's saddle refitted to its back and bound to the spine. Bridle added Dec 19: the paint horse's headstall carried onto the Akhal head by landmarks (poll, eyes, muzzle) and bound to the nearest coat weights; sits a median 1.2 cm off the coat in the Blender check. | branch claude/project-thread-ldgvdj |
| B149 | Cache the Mac side of the build | measured: no saving found | User → coordinator | 2026-12-19 | User picked only this from the speed-up options. Needs a compiler cache (generated code gets new timestamps every export). Report time saved with run IDs. Compiler cache around the Xcode archive got 1 hit in 49 calls and no real saving; the slow part is the generated-code compile inside the Xcode step. Second attempt pending. |  Result (Dec 19): four tries measured. ccache through CC/CXX/CPLUSPLUS sees only 54 files because the generated code is compiled by a script phase with its own builder. Keeping that builder's object folder between runs (1.2 GB restored), also with content-derived file times, left the Xcode archive at 359 to 363 s (runs 50482257256, 50485184900, 50489907160). The object cache was removed again; the Mac job stays about 8 minutes of a 24 to 26 minute run, and the Linux export (11 to 18 min) is the larger part. |
| B153 | Feed and water drain too fast ("probably can't get to town") | built, not yet confirmed | User → coordinator | 2026-12-19 | Hunger now empties in 36 real minutes at rest, thirst in 30 (was far faster); work adds up to 60%. Horses start the day at 80%. | branch claude/project-thread-ldgvdj |
| B154 | Brushing need should drain the slowest | built, not yet confirmed | User → coordinator | 2026-12-19 | Coat now empties in 96 minutes (four game days), slowest of the three. | branch claude/project-thread-ldgvdj |
| B155 | Horse walking in pasture is choppy, twitches and comes off the ground unrealistically | built, not yet confirmed | User → coordinator | 2026-12-19 | Cause found by measurement: the body pitch solve in gait_synth.py used atan2 with a negative span, pinning pitch at plus or minus 5 degrees, so the body rocked and the fore hooves hovered 6 to 13 cm in the walk. Fixed; fore hooves now within 1 cm of the ground, canter leveled to the floor. Also: animator follows commanded pace (not noisy measured speed), loose horses steer and change pace gently. Paint horse jump rebuilt from its gallop (the old clip was only a landing). Part of B144/B145. | branch claude/project-thread-ldgvdj |
| B156 | Wild tameable horses in herds, placed at random a short distance from the ranch; not in town, not near establishments | built, not yet confirmed | User → coordinator | 2026-12-19 | "wild horses that can be tamed need to be randomly distributed (some small distance from the ranch)", "not in town", "not near establishments", "wild horses gather in herds". Builds on B35 (5 to 10 per herd), B36 (pet, feed, mount), B37 (adopt to a stall), design item 8. Both models, varied coats; herd keeps together behind a lead mare. Built: three herds (5, 7, 6; mostly the paint model, no saddle or shoes until tamed), random open ground 110 to 215 m from the ranch (160 to 460 m once the world map is in), rejected near buildings, fences, people, stations; the world map can veto spots through World.WorldZones.WildOk. Lead mare with followers in loose spacing; rushing them sends the herd off at a canter. Tame: pet to half trust, hay for the rest, then ride; ridden to the ranch it is kept in later games. Not yet: stall assignment UI (B37). | branch claude/project-thread-ldgvdj |
| B132 | Second horse: Akhal-Teke stallion (Animal Animator, CC BY 4.0) | built and in the download since run 7; follow-ups B136, B147, B148 | User → coordinator | 2026-12-19 | “incorporate this horse, too”. Needs decimation from about 160k triangles, a walk clip, credit; no tack. | [#52](https://github.com/mwtorq/ari_horse_game/pull/52) |
| B150 | Vast world map in Unity, from the detailed render with the drawn sketch as the anchor | in progress (world map thread) | User → coordinator | 2026-12-19 | “yes” to starting the world map now, in parallel with the ranch; “use the detailed image I provided, with the drawn sketch as an anchor”. 7.8 km mainland of 600 m terrain tiles around the ranch tile; all 14 checklist elements in three passes (land and regions; town, farms, venues; city, mine, cave, underwater city). Code in `unity/Assets/World/` and `unity/Tools/world/`. | B106 · [world-map-guide.md](./world-map-guide.md) |
| B151 | Underwater city stays hidden until the player finds it through the cave | built, awaiting check build (world map thread): mer-city on the sea floor 35 m down at (-2300, 2500), reached only by walking to the back of the NW cave; nothing shows at the surface (water is opaque below 2 m); return passage in the city's own cave | User → coordinator | 2026-12-19 | “the world map cannot give away that the hidden ocean world is there - it needs to be discovered”. No surface hint from land or sea (no glow, reef shapes, buildings or shallows over it), not on any in-game map or overview until discovered via the NW cave. | B111 · B112 · B150 |
| B152 | Riding out from the ranch reaches no landmarks, only trees: build the town, farms and venues, add signposts at road forks and horizon landmarks; nearest ones reachable in a short ride | in progress (world map thread, pass 2) | User → coordinator | 2026-12-19 | “not reaching any adjacent landmarks besides more trees even after moving for a long time” |
| B159 | Keep expanding the game: more people with idle and walk behavior | in progress (people thread) | User → coordinator | 2026-12-19 | “continue with expanding things, adding features, and making improvements” (after B157/B158). 11 new MakeHuman CC0 people from game-design-42 items 37-39: farm owners Heather, Arianna, Liz; show hosts Bob (racetrack), Abby (dressage), Hilary (jumping), Olivia (barrels); stablehands Danny, Joe, Addie, Caroline (sexes guessed from names). PersonWander idle/stroll on every townsfolk and background prefab; CastPlacer puts farm owners and hosts at their places from People/Data/cast_spots.json. Merfolk Marina, Nereus, Coralyn (PR 74). People textures capped at 1024 color / 512 normal for iPad memory (PR 77). LODGroup distance cull on NPCs. 8 more Rocketbox town plaza extras (2 children) placed around the fountain by CastPlacer (PR 80). 12 Rocketbox people on the NE city sidewalks and the 3 merfolk swimming in the hidden sea city (CastPlacer, places "city" and "mercity"). | B134 · B158 |
| B164 | Profiles, new games from the beginning, and saved progress (Unity) | in progress (saves thread) | User → coordinator | 2026-12-19 | “incorporate profiles, starting new games from the beginning, saving games/progress”. On-device first (Assets/Save): title menu (Continue, New game, Profiles), rider and farm name per profile (default Emerald Pasture), new game with confirm, delete profile, in-game Menu button, autosave every 10 s plus on pause; saves the player's spot, horse needs, troughs and wild horses brought home; older progress moves into the first profile. PR 69 merged (first logged as B160, which the ranch thread also used). Follow-up: tamed horses not yet home stay tamed and wait where left; new games and new profiles play the opening story (B10). Cloud sync to accounts-api is next. | B7 · B10 · B34 · B127 · B138 |
| B157 | A stone blocks the way into town at the gate | fix built, awaiting user check (world map thread): gate sunk so its sill is under the street, archway collider opened, towers moved clear | User → coordinator | 2026-12-19 | “there is a stone in the way to enter town from the "gate"” |
| B158 | Townsfolk still stand at the ranch; move them into the town | fix built, awaiting user check (world map thread): 7 shopkeepers at their shop doors, 6 background people on the plaza | User → coordinator | 2026-12-19 | “townsfolk still at the ranch” |
| B224 | Jump timing bar and rails that fall (design 11, B45) (was B159, a reused ID) | built, not yet confirmed | Ranch thread, from the user's "continue with expanding things, adding features, and making improvements" | 2026-12-19 | Coming at a jump a bar shows the takeoff window; Jump pressed in the green is clean, outside it (or left to the horse, which takes off late) the top rail falls and is reset after 12 s. Ranch jumps are now standards plus two loose poles. | branch claude/project-thread-ldgvdj |
| B160 | Posting trot | built, not yet confirmed | Ranch thread (open part of B143) | 2026-12-19 | Rider rises on every other beat of the trot, hips and knees open so the feet stay put, quieter upper body. | branch claude/project-thread-ldgvdj |
| B161 | Barn needs to be accessible | built, not yet confirmed | User → coordinator | 2026-12-19 | "barn needs to be accessible". The barn is now a shell: open doorway with the sliding doors stood open, ramp, center aisle, six stalls with plank partitions, bars and hinged gates (open), two lamps; walk or ride in. Covers B11 visually (gates do not swing yet). Dec 19 overnight: interior detail added (straw bedding and a hung water bucket per stall, tie beams, back storage bay with bales, feed barrels, tack board, fork and broom). | branch claude/project-thread-ldgvdj |
| B162 | Stall choice for horses (B37) | built, not yet confirmed | Ranch thread | 2026-12-19 | Ride a horse into a stall and get off: the stall is its own, saved per profile, and it starts later games there. A stall that has an owner is refused. A tamed wild horse left in a stall counts as brought home. | branch claude/project-thread-ldgvdj |
| B165 | App icon: blue background with the paint horse | built, awaiting device check | User → coordinator | 2026-12-19 | "update app icon to be blue and an image of the paint horse", "blue background". Rendered in Blender from our CC BY paint horse model (natural colors) over a blue gradient; `unity/Assets/Ranch/Icon/app_icon.png`, set as the default icon in RanchBuild. First version "looks a little weird"; user picked option C of three reworks (no tack, smooth shading, softer blue). | branch claude/project-thread-ldgvdj |
| B166 | Build crashes at launch on iPad (fine on iPhone) | fix built, not yet confirmed | User → coordinator | 2026-12-19 | Run 50459208362 closed at launch on the iPad before anything showed; run 50457494323 worked. Suspected memory: 11 more people plus an iPad's larger screen. Ranch fix: screens above 3.1 million pixels render at a reduced scale with 2x MSAA, and devices with 4 GB or less load textures at half size (`RanchBootstrap`). Saves thread hardened its start-up in PR 75. | branch claude/project-thread-ldgvdj |
| B167 | Trees look like round balls on sticks (realism pass, "improve the realism") | built, awaiting device check | Ranch thread, from user realism steer | 2026-12-19 | Tree generator rebuilt around limbs: trunk and leader, limbs at different heights and directions, flattened leaf masses at limb ends with bare undersides, per-mass shading. Same textures, similar triangle counts (3,100 to 7,800 near, about 950 far). Before/after Blender preview in project files. | branch claude/project-thread-ldgvdj |
| B168 | Going into the water is an underwater "land" walk, not realistic (movement side) | built, awaiting device check | User → coordinator → world thread | 2026-12-19 | "going in the water currently results in an underwater 'land' experience - not realistic". Split with the world thread (sea look, haze, depth API `World.WorldSea.DepthAt`). Ranch side: walker and horses slow down when wading (from 0.35 m), and from 1.25 m they float at the surface and swim at 1.6 m/s instead of following the sea bed (`RanchWater`, `RanchPlayer`, `RanchHorse`). No swim animation yet: a slowed gait with a bob. | branch claude/project-thread-ldgvdj |
| B169 | Coins, XP and levels; buying at town shops (design points 2, 4, 12, 21) | first part built, awaiting device check | Design checklist; "continue with expanding things, adding features" | 2026-12-19 | Coins and XP saved per profile through RanchStore (`RanchWallet`), levels to 50, shown top center. Earned by clean jumps, feeding, brushing a coat clean, taming and bringing a wild horse home. On foot near a shop door a Shop button opens that shop: Mary's Treats (horse treats, trail snack), Frank's Garden Center (carrots), Gary's Tack Shop (soft brush). Treats feed a horse or win over a wild one. The other four shops say they open later. Daily tasks (design point 1): three a day by calendar date, with coin and XP rewards, under a Tasks button at the top (`RanchTasks`). Not yet: outfits, tack, ranch upgrades, per-townsperson quests. | branch claude/project-thread-ldgvdj |
| B181 | Each townsperson has one daily favor for a reward (design point 20) | built, awaiting build and device check | Design checklist; "continue with expanding things, adding features" | 2026-12-19 | On foot beside any named person (shopkeepers, farm owners, show hosts, stablehands, merfolk) a "Talk to <name>" button opens their request for the day: brush, feed, jump, water, treats, stroke a wild horse, swim, or bring three treats. Do it, come back and talk again for coins and XP. One per person per day, picked by name and date, saved per profile (`RanchQuests`). |
| B182 | Lead a horse on foot (design point 3, "(L) lead") and turn it out to grass (points 14, 28) | built, awaiting build and device check | Design checklist; "continue with expanding things, adding features" | 2026-12-19 | Beside one of your horses a Lead button puts it on a lead: it walks behind you, trots to keep up when you run, and stops a step behind. "Let go" in a stall gives it that stall; anywhere else it is turned out and grazes around that spot. The rope slips if you get more than 28 m ahead. |
| B184 | Jumping show at the jump ring (design points 10, 11, 19) | built, awaiting build and device check | Design checklist; "continue with expanding things, adding features" | 2026-12-19 | Ride up to Hilary at the jump ring and "Start jumping round" begins a 90 second round: clean jumps 10 points, a rail down 2. Ribbons at 30, 60 and 90 points; coins and XP by score (full pay for the first round of a day, a quarter of the coins after), best score kept per profile (`RanchShow`). Also fixed: clean jumps now count toward a townsperson's jump favor. Dressage, barrels and racing are still to do. |
| B185 | Akhal-Teke looks starved (every rib carved, glossy) and the barn aisle is still dark (realism pass, "improve the realism then!") | fix built, awaiting build screenshot and device check | Ranch thread, from build screenshots of run 50482257256 | 2026-12-19 | Coat normal map at half strength and a duller coat (materials.json `normalScale`, new field); barn lamps from 4.5 to 8. That alone barely changed the build screenshot (run 50485343328): the ribs are painted into the color texture, and the lamps never lit because extra lights were off in the render settings. Second pass: `Tools/blender/soften_coat.py` fades the rib streaks from the coat texture by smoothing brightness over the mesh surface, and lamps are now lit per pixel (two per object, no shadows). |
| B186 | Horse talents: speed and jumping per horse (design point 16, first part) | built, awaiting build and device check | Design checklist; "continue with expanding things, adding features" | 2026-12-19 | Each horse starts with its own speed and jumping level (from its name, the same every game), shown as two blue bars under Fed, Water and Coat. Galloping builds speed (up to 12 percent faster canter and gallop), clean jumps build jumping (a wider clean-takeoff window on the timing bar). Saved per horse. Turn, obedience and calmness are still to do. |
| B187 | Race lap at the racetrack and barrel round at the barrel pen (design points 10, 19) | built, awaiting build and device check | Design checklist; "continue with expanding things, adding features" | 2026-12-19 | Ride to the racetrack finish line for "Start race lap" (one timed lap the way the line faces; cutting across the infield does not count) or to the barrel pen gate for "Start barrel round" (turn once around each of three barrels, then back to the gate). Ribbons by time, coins and XP (full for the first run of a day), best time kept per profile (`RanchRace`, on the world thread's markers RaceStart, RaceCenter, BarrelStart, Barrel 1 to 3). Dressage and the fast-turn button (point 41) are still to do. |
| B188 | "Horses need to be able to sprint" / "Energy drains as you sprint but then recharges if you stop" | built, awaiting build and device check | User → coordinator (device feedback) | 2026-12-19 | A Sprint button while riding: the horse goes to a gallop and then 30 percent faster, with a quicker stride. An energy bar under the button drains in about 12 seconds of sprinting; at empty the horse drops back to a gallop by itself. Energy comes back in about 10 seconds standing or walking, 22 at a trot, and a minute if you keep galloping. Tap "Ease up" to stop early. No sprint in water or on a horse too hungry or thirsty to gallop. |
| B189 | "Some grassy areas texture is weird looking - the color is gray?" | built, unconfirmed on device | User → coordinator (device feedback) | 2026-12-19 | Cause found by the world thread: the ranch terrain textures had no alpha, so iOS rendered the ground fully glossy and it mirrored the sky. Ranch terrain now uses matte RGBA textures (PR 98). |
| B190 | "The ranch being rundown and needing repairs hasn't been scoped or worked" (story: great-grandma Nina's farm is inherited run-down) | in ongoing build 50507479573 (PR 103), awaiting device check; user approved Unity shots: "Barn is good", "house is good"; house dialed back to lived-in but worn after "House is too run down now - it was being lived in" (no boarded or broken windows; tired paint, sagging gutter, a few slates, loose porch boards) | User → coordinator | 2026-12-19 | Ranch starts worn: broken fence runs and gate, broken stall gates and roof holes in the barn, seized pump and leaky trough, house with tired paint, a sagging gutter and loose porch boards (lived in until recently), weeds and junk piles. Each spot is fixed with coins and materials (boards, nails, paint) and a short hold-to-fix action; the ranch looks like the "15 years ago" photo when done. Should match the opening's "farm now" photo. | |
| B191 | "House entry and design needs to be scoped/done" (walk-in ranch house; design point 9: house on the property, wake there daily, 24 live minutes = 24 game hours) | in ongoing (PR 106, ongoing build run 50510755346 passed); light-fix follow-up PR pending; awaiting device check | User → coordinator → house thread | 2026-12-19 | User chose "House plus day clock". House rebuilt by `Tools/blender/build_house.py`: real walls with see-through windows, front door that swings open on foot (stays shut for horses), kitchen side door toward the barn with steps (B49), hall with stairs, living room with a brick fireplace, farm kitchen with sink, stove and dining table, mudroom in the wing; upstairs your bedroom, great-grandma Nina's room (dusty rose walls, day bed, rocking chair) and a bathroom. 29 Poly Haven CC0 furniture and clutter pieces. Feedback Dec 19: "Toilet is not a Toilet! Make sure all elements are realistic" → new modeled close-coupled toilet, clawfoot tub with claw feet and pedestal sink (`build_house_fixtures.py`); "House needs to be a bit more rundown" then "House is too run down now - it was being lived in" → inside kept lived in and just old (light grime by doors, stove and fireplace; no stains, cobwebs, broken plaster or peeling paper). After the first Unity stills (run 50510755346): flush-mount ceiling lights replace the bare glare spots, lamps shine down and run low in daylight, the red bedroom rug is now the plaid rug; exterior wear is B190's. Camera near plane comes in indoors; furniture hidden far away. Day clock (RanchClock): sun east to west, moon and dark sky at night, time shown under Look, saved per profile; Sleep at your bed after 6 PM wakes you at 6:30 AM next day beside the bed, horses hungrier overnight. Windows and porch are separate pieces for the repairs work (B190). Cross-ref B49, B55, B84. |
| B236 | "can't go all the way up the steps in the ranch house" | fix built (Blender check), awaiting ongoing build and device check | User → coordinator (device feedback) | 2026-12-19 | Cause: the stair hole in the upstairs floor began 0.5 m past the first step, so about the fourth step the player's head (1.75 m capsule) hit the ceiling edge at 3.1 m and stopped. The hole now starts before the first step; a capsule sweep up the stairs in Blender is clear all the way. Part of the walk-in house (B191). Swimming ("swimming not working") is with the ranch thread. |
| B199 | "Are hay, trough, pump, etc. in the barn now or still outside?  Should be in barn" | built, not yet confirmed on device: trough and pump stand at the back end of the barn aisle, the hay station is the stacked bales in the back bay; loose horses go to the trough through the doorway | User → coordinator | 2026-12-19 | Check build run 50500002247. |
| B200 | "The eyes and mouth of the horse in the icon look a little weird" / "Eyes look worse" / "Option 2 but needs improvement still" / "Eye looks too chocolatey" / "Horse icon looks better" / "Yes, once settled, update horse in game" | built, unconfirmed on device | User → coordinator | 2026-12-19 | Icon: option 2 pose, eye opened, hair cards cleared from the eye, eye patch a neutral dark brown. Game: build_horse.py clears the hair cards near the eyes, warms the eye patch in the coat texture and darkens the eye material. The half-closed lid in the game is left as is. |
| B205 | "Make the opening story 3D, engaging, realistic, with sounds, etc." | in progress; car ride: user chose "Find a brandless free car", then the generic car pack (Dec 19); drive built, awaiting device check (opening thread, branch claude/project-thread-ii8sec) | User → coordinator | 2026-12-19 | Replaces the painted panels with a 3D New York apartment at dusk (Tools/opening/build_apartment.py: brick window wall, radiator, curtains, modern couch, Poly Haven CC0 furniture, three moving boxes, city view from a CC0 HDRI). The player's own rider sits on the couch (RideSit clip plus IK) holding a modeled pastel-pink phone; the phone UI is drawn on the 3D phone over the shoulder. Camera shots: window, wide, over the shoulder, phone close-up, face. Mom's then/now photos are rendered live from the ranch (repaired vs rundown, via RanchRepairs.ForceLook from B190). CC0 sounds: ringtone, vibration, message chime, distant sirens and horn through the window, shimmer. User follow-up (one starter horse): Mom says "And Nana's horse, [name], is still there in the barn. Waiting for you." and Nina's video line names the horse too; the name comes from the starter horse the character creator makes. Painted panels stay as the fallback. Car ride (B54): the flight in now comes down behind a sage-green SUV (Comrade1280 generic car pack, CC-BY 4.0, Tools/opening/build_car.py) on the lane from the town road, follows it round the bend onto the ranch drive, then watches from the yard as it pulls up at the house; farm name, car door, play. CC0 arrive-and-stop and door sounds. Plays in the painted (3 GB iPad) version too. | B10 · B25 · B54 · B95 |
| B206 | "Include in the opening story something about the town being...magical or like another world" | in progress (opening thread) | User → coordinator | 2026-12-19 | Mom recalls Nina saying the town was like stepping into another world (strange lights some nights, horses that seem to understand every word, the land keeps its secrets). On the flight in, motes of light drift past with a soft shimmer and the line "Even the air out here felt different, like another world." The hidden sea city is not revealed. | B205 |
| B227 | "the photo from the opening story and the actual barn do not match - they should match" / "barn/ranch" | built (PR 113), awaiting ongoing build | User → coordinator | 2026-12-19 | Seen on the old painted opening. The 3D opening (PR 107) renders both photos live from the ranch; PR 113 frames them on the real barn and house (then = all repairs shown fixed, now = run down). Check: opening-photo-then/now.png on ci-screenshots. |
| B231 | "opening scene is jittery and phone doesn't render correctly" | fix built (PR 119), awaiting ongoing build | User → coordinator (device feedback, run 50510755346) | 2026-12-19 | Set was 9000 m from the origin (float precision shimmer, screen z-fighting the case); moved to (0, 900, 0) with a 60 m far clip. Phone UI now drawn into the 3D screen's own texture instead of an overlay. |
| B232 | "opening scene doesn't work" / "camera goes through character's head" / "fingers show over phone without the image on the phone" | fix built (PR pending), awaiting ongoing build | User → coordinator (device feedback) | 2026-12-19 | Over-the-shoulder and phone close-up cameras now framed from the real head position and kept 30 cm from the head in every move. Phone picture drawn over the screen on the display again (the screen texture did not show on device). Hands hold the sides and bottom, thumbs on the edges. |
| B233 | "ipad crashes after profile info" / "after Nana's horse naming also" (9th-gen iPad, 3 GB) | fix in progress | User → coordinator (device feedback, likely run 50515083164) | 2026-12-19 | Closes right after Start on the creator's Names step, which is when the 3D opening loads (apartment set, 63 textures and a 5 MB model, a copy of the rider) on top of the whole world, then renders two 1280x960 farm photos of the world with post-processing. Fine on iPhone and no crash report, so most likely the iPad running out of memory (same pattern as B166). Plan: crash breadcrumb in the save system, lighter opening on low-memory or iPad devices (opening thread, PR 124). |
| B207 | "Wild horse colors should be randomized but still realistic - not all the same as initial two horses" | built, unconfirmed on device | User → coordinator | 2026-12-19 | Nine paint-model coats (pinto, dark pinto, black pinto, bay, dark bay, chestnut, black, buckskin, dun) and six Akhal coats (bay, dark bay, black, chestnut, palomino, gray), textures from Tools/blender/coat_variants.py; each wild horse draws one at random per new game and keeps it. |
| B208 | "Horses can be named, including initial two" | built, unconfirmed on device | User → coordinator | 2026-12-19 | Name button on the horse panel for any horse of yours; saved per profile through RanchStore. |
| B209 | "Add a couple barn cats" | built, unconfirmed on device | User → coordinator | 2026-12-19 | Two cats in the barn (gray on the hay bales, ginger on a feed barrel), each washing a paw. Model: "Animated cat" by xman, CC BY 4.0, supplied by the user; `Tools/blender/build_cat.py`. They sit in place; no walking clip exists. |
| B210 | "Update github readme to current" | done in PR, awaiting merge | User (project thread) | 2026-12-19 | Root README.md rewritten for the Unity game, naming it A Horse Chapter throughout (user follow-ups: "Readme me should refer to game as A Horse Chapter", "All references should be A Horse Chapter"). The Unity app already shows A Horse Chapter under the icon and on the title screen; CLAUDE.md, preferences and the handoff note now say so too: what it is, where to download the dev IPA (unity-dev-latest), current features (marked in progress where not done), repo layout with SceneKit and web marked legacy, how CI builds work, branch flow. |
| B211 | "each full build should generate release notes in gh artifacts" | built, takes effect with the next build | User → coordinator | 2026-12-19 | Every Unity build writes release notes (run, commit, pull requests merged and commits since the build the download last held), saves them as the run artifact `release-notes` and puts them on the download page (`unity-dev-latest`). A hand-started build of `ongoing` now also replaces the download. |
| B212 | "I can't go in the places in town" | fix built, awaiting check build (world map thread): the door probe in run 50512189648 shows all seven shop doorways clear, and run 50515439883 shows all 20 homes clear too; the user was on foot and "could not open door", which fits the 20 houses (closed doors that did nothing). The houses are now enterable homes: open door, porch, furnished room (table, chairs, bed, wardrobe, hearth), solid furniture, a lamp. Clock tower still closed | User (project thread) | 2026-12-19 | Root README.md rewritten for the Unity game, naming it A Horse Chapter throughout (user follow-ups: "Readme me should refer to game as A Horse Chapter", "All references should be A Horse Chapter"). The Unity app already shows A Horse Chapter under the icon and on the title screen; CLAUDE.md, preferences and the handoff note now say so too: what it is, where to download the dev IPA (unity-dev-latest), current features (marked in progress where not done), repo layout with SceneKit and web marked legacy, how CI builds work, branch flow. |
| B171 | Keep expanding the world, adding features and improving it (after the gate and townsfolk fixes) | in progress (world map thread): pass 3 first landmarks built (gem mine with timber headframe on the city road, cave mouth in the NW with a walk-in tunnel, NE city of 214 buildings on a street grid), plaza cobbles fixed (were culled), open ground color matched to the grass; hidden underwater city and cave interior still to do | User → world map thread | 2026-12-19 | "continue with expanding things, adding features, and making improvements" / "but fix the first two things first" | branch claude/project-thread-1uj8tj |
| B172 | Shops in town cannot be entered | fix built, awaiting check build (world map thread): the 7 shops are now hollow rooms with an open doorway, see-through shop windows, plank floor, counter with till, shelves stocked by trade, a lamp, and the shopkeeper behind the counter; buying is not wired yet (no shop hook exists) | User → coordinator | 2026-12-19 | "can't enter shops in town" | branch claude/project-thread-1uj8tj |
| B173 | Going into the water gives an underwater "land" experience (walking on the sea bed); make water realistic | in progress: sea side built by the world map thread (World.WorldSea: depth at any point, wade from 0.35 m, swim from 1.25 m; underwater haze, no sky and blue light when the camera goes under); wading, swimming at the surface and splashes are the ranch thread's (horse and rider movement) and not built yet | User → coordinator | 2026-12-19 | "Going in the water currently results in n underwater \"land\" experience - not realistic" | branch claude/project-thread-1uj8tj; movement on the ranch branch |
| B175 | Landmarks are too spread out: it takes too long to ride from the ranch to town, the barrel pen, the beach and the rest | fix built, awaiting check build (world map thread): town now 140 m from the east gate (was 260 m), show grounds 350 m, racetrack 90 m from the west gate, barrel pen 130 m from the south gate, beach 390 m from the south gate (was about 1,000 m), farms about 500 m from town; the coast was pulled in south-west of the ranch; signposts, lanes and herd keep-clear zones follow; the wilderness and far regions are unchanged |
| B180 | People walk very oddly, with weird arm and leg motions | fix built, not yet confirmed | User → coordinator | 2026-12-19 | “People walk very oddly and have weird arm and leg motions”. Three causes found in Blender: the Rocketbox clip files rest on their first frame (mid-stride), so Unity took that as the reference pose; the walk's forward travel was baked into the pose (body strode ahead and snapped back every 1.2 s); and the MakeHuman rest pose has a 39° elbow and slight knee bend, which retargeting turned into a crouch with arms pushed forward. Fix: clips re-exported with a proper rest (fix_rb_clips.py), clips rebuilt on the MakeHuman skeleton (retarget_mh.py, knees and elbows within 1° of the source), travel left as dropped root motion, walk speed scaled by hip height, eased first and last steps, slower turns. Board: project files people-candidates/walk-fix-before-after.jpg (Blender). | B159 |
| B183 | Townsfolk notice the player: stop, turn and say hello up close; heads follow the player nearby | built, not yet confirmed | People thread, from the user's "continue with expanding things, adding features, and making improvements" | 2026-12-19 | PersonWander greets within 3.2 m (talk gesture, at most every 25 s) and looks at the player within 9 m with Animator look-at IK. | B159 |
| B230 | Stablehands should be in town, not on the ranch at the start | fix built (people thread), ranch scene must stop placing them | User → coordinator | 2026-12-19 | “who are all the people on the ranch when you start?” / “the stablehands should be in town”. Danny, Joe, Addie and Caroline now stand on the town ring next to Mark's Equipment (where they are hired, design point 39), from People/Data/cast_spots.json place "town". | B39 · B158 |
| B1 | Seven gaits work (walk/trot/canter/gallop/piaffe/passage/pirouette) | still wanted in Unity: walk, trot, canter and gallop (plus sprint, B188) are built; piaffe, passage and pirouette are not | Steve → [Playable 3D](bc-93542873-8f05-56a1-8f43-c3ead97e1fb9); rejected D5 | 2026-11-26 | Gaits must work in free play; dressage must not break working gaits; collected any gait; pirouette at canter. | AHG-30 / #26 → main (also #17, #23) |
| B196 | Remove the walls surrounding town | built, check build 50496389609 passed and screenshot confirms, awaiting merge and device check (world map thread): the stone wall ring, its four gates and the towers are gone; the town is open and its streets meet the roads directly |
| B197 | "A button to see the world map? Maybe with some things obscured at first til discovered?" | built, awaiting check build (world map thread): World.WorldMap screen with a painted map, cloud that clears within about 260 m of where the player has been, place names once uncovered, sea city shown only after it is entered (B151); HUD Map button to come from the ranch thread | User → coordinator | 2026-12-19 | |
| B198 | "Town should look less medieval" | built, awaiting check build (world map thread): houses, the seven shops and the clock tower restyled as a small country town (painted lap siding in five colors, white trim, brick footings and chimneys, shop porches, brick clock tower); no half-timber; user on the preview: "Town looks better" | User → coordinator | 2026-12-19 | |
| B226 | "Add American Saddlebreds", then "Add varied breeds in fact" | built, check build pending | User (project thread) | 2026-12-19 | Ten breeds made by reshaping the two rigged horses (so every breed rides, keeps its gaits and tack): Saddlebred (high upright neck and tail, longer legs, chestnut/bay/black with blaze and stockings, and the rack in place of the trot, ridden sitting), Arabian, Thoroughbred, Morgan, Friesian (long mane), Clydesdale (heavy, blaze, white stockings), Quarter Horse, Appaloosa (spotted blanket), Mustang (dun, grulla) and Shetland pony. Data in unity/Assets/Breeds/Resources/Breeds/breeds.json; body blend shapes and bone carriage by Assets/Breeds (HorseBreed, BreedSetup); coats by Tools/blender/breed_coats.py. The wild herds now hold all ten breeds. Still to do: breeds for sale, a breed pick in the creator, Clydesdale leg feathering. Blender preview: project files breeds/. | branch claude/project-thread-wli9i1 |
| B235 | "add notice board in town that announces every 2-5 days a championship at one of the show events, shows the time - you can compete, if you win you get gems/coins" | built, check build pending | User (project thread) | 2026-12-19 | User: "game days". A roofed notice board on the town plaza (west entrance) with a printed poster whose live lines give the event, game day and hours. Every 2 to 5 game days a championship at the jump ring, racetrack or barrel pen opens between 9 AM and 1 PM for 6 game hours; any normal round there counts as the entry against three rival riders (Heather, Arianna, Liz or Willow). 1st: 250 coins + 5 gems, 2nd: 100 coins + 1 gem, 3rd: 40 coins, paid once per championship. Gems are a new currency (RanchWallet.Gems), shown beside the coins. Dressage joins once a dressage show exists. Files: Ranch/Scripts/RanchChampionship.cs, RanchNoticeBoard.cs, Editor/RanchSceneBuilder.Championship.cs. | B10 · B19 |
| B243 | (was B236, a reused ID) "swimming not working" / "can't get back out of the water, either - need a button to \"exit water\" or something" (sea, on foot and riding) | built, unconfirmed on device | User → coordinator | 2026-12-19 | "Exit water" button while wading or swimming (on foot or riding) puts you on the nearest shore; steep banks no longer trap a swimmer or a horse (slope limit 80 degrees in water); swimming 2.4 m/s (was 1.6); water depth falls back to terrain height if the world hook fails. What exactly failed in swimming is not yet known from the device. |

---

## Awaiting live confirm

Rows that are built and waiting for a device check stay in Open with that status. The five rows that were here (B1, B2, B3, B10, B18) moved on Dec 19, 2026: B1 to Open, the rest to Superseded.

---

## Standing rules and bans

These never close. Each one is also in CLAUDE.md or docs/preferences.md.

| ID | Title | Status | Source | Date | Detail | Related |
|----|-------|--------|--------|------|--------|---------|
| B13 | Vast-world realism (not vignette-only) | standing rule (CLAUDE.md) | Steve orchestrator | 2026-11-27 | Entire game world realistic (pasture, barn, trails, town path, lighting). Cross-ref game-design-42 + B9. | #36 |
| B14 | No Minecraft / blocky / rectangular grass | standing ban (CLAUDE.md) | Steve orchestrator + iOS 3D | 2026-11-26→27 | Hard ban: Minecraft/Roblox lawn, prism grass, cuboid hero props, voxel ground. Repeated. | B9 proofs |
| B15 | No pond-green / green-water ground | standing ban (CLAUDE.md) | Steve orchestrator + iOS 3D | 2026-11-27 | “Ground is absurd”; “looks like green water.” Dry matte photo turf; roughness ≥0.95; no wet streaks. | B9 · `ios3d-v12e-*` |
| B16 | Keep full game-design-42 + this backlog on every revision | standing rule (CLAUDE.md) | Steve orchestrator | 2026-11-27 | Mandatory dual context; not vignette-only. See header. | game-design-42.md |
| B17 | SideStore IPA always downloadable for Steve | standing: the newest dev IPA is the `unity-dev-latest` release (B133), from `ongoing` builds only; feature branches go to `unity-dev-preview` | Orchestrator + [CI/SideStore ops](bc-f1cb7f34-c334-5735-972b-aedffb02da5e) (was [SideStore IPA download](bc-f7f66bc9-5aa2-5607-b29f-69620d4751f8)) | 2026-11-26+ | Keep `media/horse-game-latest-sidestore.ipa` from green **immersive** CI; **event-driven**. | AHG-40; latest **1.2.0 / 190**; refresh gate + CI fail thin IPAs when Models present; see [sidestore-ipa-ops.md](./sidestore-ipa-ops.md) |
| B114 | Stop queuing / cancel-looping IPA Actions | standing rule (CLAUDE.md): one IPA run at a time, no cancel-and-redispatch | Steve → orchestrator | 2026-11-29 | “STOP WASTING GH TOKENS” / “stop queueing IPA” / “You’re pushing builds still.” One packaging run; densify PR syncs trigger same workflow — no push flood while packaging in flight. | prefs · AHG-51 |
| B116 | Keep request-backlog current: new asks + progress/completions | standing rule (CLAUDE.md) | Steve → orchestrator | 2026-11-29 | “new ASKS PLUS as things are worked/completed” — log every new ask immediately; update rows when worked/done. | prefs · this file |
| B117 | IPA packaging: SideStore only, no App Store job | standing rule (CLAUDE.md): SideStore unsigned IPA only; the Unity workflow builds only that | Steve → orchestrator | 2026-11-29 | “Sidestore only.” #1259 (push) skipped App Store correctly. #1260 (pull_request twin) ran it, because the guard checked `ref_name`, which is `46/merge` on PR events (it was a no-op skip with no compile). Hardened guards plus removal of the PR trigger ship with the next push. | prefs · AHG-51 |
| B119 | Next IPA must be judgeable: shows densify work from all four streams, not a stripped build | standing rule (CLAUDE.md): every IPA handed over carries the latest work from every stream | Steve → orchestrator | 2026-11-29 | “Ipa needs to be judgeable” / “I'm expecting a lot from the next copy I look at.” Loaders stay on; all four streams' local shards are copied via the store into the combined branch; a pre-push content manifest is required; stop and ask before dropping visible content. | AHG-51 · AHG-52 · prefs |
| B127 | Gameplay first: walk the ranch, then care loop and riding, before accounts and saves | decision, in effect: gameplay came first; saves followed as B164 | User → coordinator | 2026-12-19 | After the first IPA: “so yeah, the build is just an image” then “gameplay, yes”. Changes the handoff port order. Walkable ranch shipped in Unity run 4. | [#52](https://github.com/mwtorq/ari_horse_game/pull/52) |
| B128 | Threads monitor CI and IPA runs themselves and report unprompted | standing rule | User → coordinator | 2026-12-19 | “building ipa - you need to monitor this yourself”. Check every minute near the expected finish; report before the user notices. | [#52](https://github.com/mwtorq/ari_horse_game/pull/52) |

---

## Superseded (kept for history)

Asks that the engine move or a later decision replaced. Their wording is kept; nothing here is still wanted unless a newer row says so.

| ID | Title | Source | Date | Why superseded |
|----|-------|--------|------|----------------|
| B9 | iOS immersive 3D / lush realism overhaul | Orchestrator + [iOS immersive 3D](bc-4bf980ce-08f5-52c7-8b70-e0270ae574b3) | 2026-11-27 | Engine moved to Unity (PR 50). The realism bar lives on in B12 to B15 and B124. |
| B38 | AHG-11 Horse Tales concept-art mix still awaiting Steve OK | [Horse Tales art style](bc-9bd7de00-652f-5a7e-a1ed-38fbc6cdc630) | 2026-11-12+ | Concept target is now the "farm fifteen years ago" frame (04a, B124). |
| B120 | Wire densify into the NYC opening and a 3D world map before the next IPA | Steve → orchestrator | 2026-11-29 | SceneKit work. Unity has its own 3D opening (B205) and world map screen (B197). |
| B121 | Simulator screenshots from the GitHub Mac runner now | Steve → orchestrator | 2026-11-29 | SceneKit work. Unity CI pushes screenshots to the `ci-screenshots` branch on every build. |
| B113 | One combined SideStore IPA from all latest densify tips | Steve → orchestrator | 2026-11-29 | SceneKit IPA. Unity IPAs come from `unity-ios.yml` (B133). |
| B118 | Move generated densify content out of Swift into bundled data files so the IPA compiles | Steve → orchestrator | 2026-11-29 | SceneKit-only packaging fix. |
| B115 | Work / densify without IPA pushes | Steve → orchestrator | 2026-11-29 | Temporary push hold from Nov 29; replaced by the one-run-at-a-time rule (B114). |
| B2 | Barn door bars — back door by wash room | Steve → Playable 3D; clarified wash-room back door | 2026-11-26 | The Unity barn is a new open shell (B161); there is no wash room yet (see B51, B89). |
| B3 | Girl hair glitchy / wrong — make normal | Steve → Playable 3D; rejected D6 | 2026-11-26 | Riders are now MakeHuman models (B134). |
| B10 | iOS opening sequence — full interactive prologue | Steve → orchestrator → [iOS opening](bc-38cddcc0-bbc9-56a2-9787-80cfffb27e28) | 2026-11-26 | SceneKit prologue. Unity opening is B205 (in progress); car ride is B54. |
| B18 | Fix main CI / SideStore after merges | Orchestrator → [CI build failures](bc-f1cb7f34-c334-5735-972b-aedffb02da5e) | 2026-11-26 | SceneKit CI on `main`; Unity builds use `unity-ios.yml`. |

---

## Done (brief)

### Unity port (Dec 2026), confirmed by the user

| ID | Title | How it was confirmed | Source | Date |
|----|-------|----------------------|--------|------|
| B131 | Ridable paint horse with a physics body (henrysteve973 “Horse”, CC BY 4.0) | user: "riding works" (Dec 19) | User → coordinator | 2026-12-19 |
| B221 | Ridden horse would not move (run 6) (was B134, a reused ID) | fixed in run 7; user: "riding works" | User → coordinator | 2026-12-19 |
| B142 | Rider's legs go into the horse | user: "legs and rider are better now" | User → coordinator | 2026-12-19 |
| B126 | GitHub Actions jobs don't start: account locked due to a billing issue, even with the repo public | user fixed billing Dec 19 | User → coordinator | 2026-12-19 |
| B135 | Approve MakeHuman (player + named townsfolk) + Rocketbox (background) | user said "yes" to the combination | User → coordinator | 2026-12-19 |
| B133 | Stable download address for the newest dev IPA | `unity-dev-latest` release | User → coordinator | 2026-12-19 |
| B146 | Give the GitHub run ID with every build time | rule in CLAUDE.md | User → coordinator | 2026-12-19 |
| B163 | Estimates as limit percentages, not dollars | rule in CLAUDE.md and preferences | User → coordinator | 2026-12-19 |
| B123 | Drop the Sleipner horse; pick a free horse that may be published in a public repo | paint horse (B131) and Akhal-Teke (B132), both CC BY 4.0, credited in THIRD_PARTY_NOTICES; Sleipner git-ignored | User → coordinator | 2026-12-19 |
| B122 | Restore `ongoing` as the working branch (feature → `ongoing` → `main`) | `ongoing` in daily use as the working branch since Dec 19 | User → coordinator | 2026-12-19 |

### Distribution / infra

| ID | Title | Landed | Source | Date |
|----|-------|--------|--------|------|
| B19 | Repo on `ari_horse_game`; `main`/`ongoing`; IPA CI from dog_show | #1–#5 | Orchestrator + [IPA CI setup](bc-c8bf3f08-80ca-56e6-8259-380a63a5db09) | 2026-11-10/11 |
| B20 | SideStore IPA on every push; App Store when secrets present | #3/#4 | Steve “every push” + IPA CI | 2026-11-11 |
| B21 | Bundle ID `com.timberwilde.horse_game`; display name Horse Game | superseded: bundle ID is `com.timberwilde.ahorsechapter`, and the name is A Horse Chapter everywhere (B210, Dec 19, 2026) | Orchestrator | 2026-11-10 |
| B5 | Full native iOS game — 100% feature parity | #28 + #29 | Steve “FULL GAME” / “100%” → [iOS distribution](bc-959b6a72-75a2-579b-ae8f-fb703e20ee64) | 2026-11-26 |
| B223 | Sounds grainy/mono, then airy hiss, then engine drone, then white noise (was B142, a reused ID) | PR #61 (v2 to v5: modern CC0 one-shots, no continuous beds, sparse gated bird calls); run 50453268861 | User → coordinator; user: "sounds is good for now" | 2026-12-19 |
| B6 | iOS graphics overhaul (R&R proportions, ranch neutrals, HT) | #29 | Orchestrator | 2026-11-26 |
| B40 | Provide SideStore IPA download into media/ | AHG-40 | [SideStore IPA download](bc-f7f66bc9-5aa2-5607-b29f-69620d4751f8) | 2026-11-26 |
| B41 | Stop publishing web horse-3d-play unless asked | prefs | Steve “stop publishing web-based” | 2026-11-26 |
| B7 | Central accounts/profiles DB (SMTP/MFA/Apple hooks) | #32 → main | Steve → [Central accounts](bc-e578550f-ac93-5540-a1d6-a721af9da823) | 2026-11-26 |
| B8 | horse-accounts deploy (Gmail SMTP + EMAIL_VERIFY_BASE_URL) | Live (private URL, not recorded here) | AHG-37/AHG-39 | 2026-11-26 |
| B42 | Central backlog tracking process (“DO NOT LOSE TRACK”) | this file + AHG-33 | Steve orchestrator | 2026-11-26 |
| B43 | Workers must re-read backlog; show agent link per row; no idle | prefs/rules | Steve | 2026-11-26 |
| B44 | Remove “Barbie Closet” phrasing; say Ride and Rescue + ranch neutrals | prefs | Steve | 2026-11-26 |

### Concept art / onboarding (early)

| ID | Title | Landed | Source | Date |
|----|-------|--------|--------|------|
| B22 | Character + horse creator (male/female, Morgan, names, tack W/E) | concept + game | Orchestrator + [Character horse concepts](bc-ba3fe518-bc70-5b8d-8026-83a31b2cada8) | 2026-11-11 |
| B23 | Unlock all outfits/colors/tack/Morgan at start | prefs | Steve repeated “unlock” | 2026-11-11 |
| B24 | Hair/clothes composites; drop shoes-options, starter-tack, tack-catalog, bald | prefs + workers | Steve + [Shoes options removal](bc-a8ab322a-d366-5344-9e1c-69bfb1a3c984) | 2026-11-11 |
| B25 | NYC opening storyboards (couch, pink phone, age-5 video, Mom/Nina farm) | concept + B10 port | Steve; Mom calls (not Uncle Hal) | 2026-11-11; corr. Nov 26 |
| B26 | Chromebook: gallery HTTPS / Context paths; “rebublish” spelling; no public gallery | gallery live | Steve + [Concept art gallery](bc-c5e0c2a0-e480-5d39-a474-b201d0bf828c) | 2026-11-11/12 |
| B27 | Art direction → Horse Tales Emerald Valley Ranch (from Schleich / “more realistic”) | #7 + AHG-10/11 | Steve photo + [Horse Tales art](bc-9bd7de00-652f-5a7e-a1ed-38fbc6cdc630) + [Realistic concept art](bc-818d8e36-76d5-5e5e-85be-6aa80d0605ae) | 2026-11-12 |
| B28 | Keep old concept sheets when adding new; show latest unless told | prefs | Steve | 2026-11-12 |
| B29 | Address coordinator as Steve | prefs | “your name is now steve” | 2026-11-11 |

### Web 3D playable — systems & early requests

| ID | Title | Landed | Source | Date |
|----|-------|--------|--------|------|
| B30 | Browser-playable immersive 3D with proper physics + private publish URL | horse-3d-play + #8 | Steve → [Playable 3D](bc-93542873-8f05-56a1-8f43-c3ead97e1fb9) | 2026-11-25 |
| B31 | Ride controls: ←→ steer; ↑↓ gaits halt→gallop; mouse look only; Space jump; canter feel | live web | Steve | 2026-11-25 |
| B32 | Ride and Rescue body proportions (not chunky; ignore pink theme) | multiple PRs | Steve + Barbie person/horse photo | 2026-11-25/26 |
| B33 | Full 42-point design list implemented as deep systems slice | emerald-pasture systems | Steve → Playable 3D (msg listing) | 2026-11-26 |
| B34 | Farm name on profile (default Emerald Pasture); title “A Horse Chapter” pending | web profiles | Playable 3D / prefs | 2026-11-26 |
| B35 | Wild herd size ~5–10 randomized | web | Steve | 2026-11-26 |
| B36 | Tame binds: E pet, F feed, M mount, D dismount | web | Steve | 2026-11-26 |
| B37 | Barn adopt-tamed sign + stall assign; tack room / bareback | #13 area | Steve | 2026-11-26 |
| B45 | Jumping: rails fall on hit; improve jump feel | shows | Steve | 2026-11-26 |
| B46 | Rosa shop: auto-open door + horses in stalls | web | Steve | 2026-11-26 |
| B47 | Enter stores; talk to NPCs; tips; farther neighbor farms | web | Steve | 2026-11-26 |
| B48 | Open stall doors; food room grab/feed; hose→trough; map/stats/quests cycle | web | Steve | 2026-11-26 |
| B49 | Stall backs; house→barn path end door; pasture fenced; pasture sign in barn | web | Steve bug list | 2026-11-26 |
| B50 | Water only in contained ponds/beaches — no overflow | web | Steve (repeated) | 2026-11-26 |
| B51 | Hay with food; old hay room → wash rack bath | web | Steve | 2026-11-26 |
| B52 | Town closer; stores look different; fix turn-while-riding; L3 open shop; 24m=24h | web | Steve bug list | 2026-11-26 |
| B53 | Wheelbarrow less glitchy; watering can + well for crops; remove garden signs | web | Steve | 2026-11-26 |
| B54 | Car ride to farm needs much better graphics | opening/travel | Steve | 2026-11-26 |
| B55 | Human must move realistically; house more realistic | web | Steve | 2026-11-26 |
| B56 | Gate on path to town / arena; level-unlock teleports | #13 | Steve | 2026-11-26 |
| B57 | See food in trough when filled; trough fill/deplete with drink | web | Steve | 2026-11-26 |
| B58 | Longer mane; graphics more like R&R photo | web | Steve | 2026-11-26 |
| B59 | Start at level 1 — do **not** auto level-3 everyone | #10 follow-up | Steve correction | 2026-11-26 |
| B60 | Full art redo (not polish); “GRAPHICS ARE NO DIFFERENT” until obvious | #12/#19 engine | Steve repeated | 2026-11-26 |
| B61 | Watering horse broken — fix trough/hose | web | Steve | 2026-11-26 |
| B62 | Dressage moves in free play; collected any gait; pirouette at canter | #14/#15/#17 | Steve | 2026-11-26 |
| B63 | Natural horse eyes (not huge blue Barbie); then slightly bigger | #14/#16 | Steve | 2026-11-26 |
| B64 | How to mow? Add mower; grass grows | #18 | Steve | 2026-11-26 |
| D1 | Mower costs **10 coins** | #18 | Steve | 2026-11-26 |
| D2 | Yard trough water stays inside basin | #20 | Steve | 2026-11-26 |
| D3 | Hay/grain hold max **5** | #21 | Steve | 2026-11-26 |
| D4 | Stall auto-care machine at Mark’s — L3 / **225 coins** | #22 | Steve → [Stall auto care](bc-3b3afb56-5654-5308-8f74-562601c4e219) | 2026-11-26 |
| D5 | Smooth seven gaits (first pass) | #23 — **rejected** → B1 | Steve | 2026-11-26 |
| D6 | Hair fix (first pass) | #24 — **rejected** → B3 | Steve | 2026-11-26 |
| D7 | Barn door bars remove (first pass) | #25 — **rejected** → B2 | Steve | 2026-11-26 |
| B4 | Town unlocks at L1; visit all; fast travel after discovery | #27 → main | Steve → [Town unlock](bc-bdadddfd-a1e9-5a4a-ac66-8bf45392d5f6) | 2026-11-26 |
| B65 | Less glitchy overall / smoother run | ongoing passes | Steve “make less glitchy” | 2026-11-25/26 |
| B66 | Locale-varying sound | systems | Steve 42-list | 2026-11-26 |
| B70 | Windows HTTPS play link (not localhost / Try Live only) | horse-3d-play URL | Steve → Playable 3D | 2026-11-25 |
| B71 | Chromebook on-screen controls matching gait/steer | web | Steve / Playable 3D | 2026-11-25 |
| B72 | English starter tack: saddle + bridle + martingale | web | Steve early | 2026-11-25 |
| B73 | Starting economy: 5 XP; coins 50→100→**350** | web; Unity: RanchWallet.Begin gives 350 coins and 5 XP to each new profile and new game (built, not yet confirmed) | Steve | 2026-11-26 |
| B74 | Clickable expandable map; shops look like real shops (not boxes); horse-selling shop = barn | web | Steve | 2026-11-26 |
| B75 | Dismounted: run/jump; near-horse mount/brush/lead; grain grab→feed; E interact; faster character | web | Steve | 2026-11-26 |
| B76 | More clothes at Ray’s (normal + show clothes) | web | Steve | 2026-11-26 |
| B77 | People stats then revise: delete human energy; stamina drains if run too long (still walk/jump) | web | Steve | 2026-11-26 |
| B78 | Seasons start spring; auto-sleep at midnight | web | Steve | 2026-11-26 |
| B79 | First horse sex: mare / stallion / gelding | creator | Steve | 2026-11-26 |
| B80 | Sell plants/resources to shop owners; backpack inventory tab | web | Steve | 2026-11-26 |
| B81 | Rosa: beginner horse 275 coins; 5–10 for sale rotate ~3d; EXP horses 55–300 EXP rotate ~5d | web | Steve | 2026-11-26 |
| B82 | Farm stand closed sign when closed; **no apartments** (overrides 42-list apartments) | web | Steve | 2026-11-26 |
| B83 | Outdoor arena corner skew fix; easier exit from water; show grounds farther from home | web | Steve | 2026-11-26 |
| B84 | Fix pathways (edges/gaps); fix house steps / enter house | web | Steve | 2026-11-26 |
| B85 | Barrel racing broken → T=fast-turn in barrels only; race countdown from 3; bigger track | #9 area | Steve → Playable 3D | 2026-11-26 |
| B86 | Junk-to-find requirement lowered to **4** | quests | Steve | 2026-11-26 |
| B87 | Don’t require completing all quests for L3 — keep quests; still start L1 (cross-ref B59) | progression | Steve | 2026-11-26 |
| B88 | Opening phone video was upside-down — fix | opening | Steve → Playable 3D | 2026-11-26 |
| B89 | Wash-rack bathe visuals / mane-tail change / stuck-after-bath; “bathe” button then cancelled | care | Steve (partial cancel) | 2026-11-26 |
| B90 | Stall horses may move inside but cannot leave | barn AI | Steve | 2026-11-26 |
| B91 | Barn signs straight | barn | Steve | 2026-11-26 |

### iOS graphics engine path (superseded / canceled)

| ID | Title | Landed | Source | Date |
|----|-------|--------|--------|------|
| B67 | iOS graphics substantially worse than browser — blocky/Minecraft; enhance engine | #35 then **canceled** → B9 3D pivot | Steve → [iOS graphics engine](bc-e7d7857a-fff2-5d0b-a8ae-b09c9128d3f2) · AHG-41 | 2026-11-26/27 |
| B68 | Bare minimum = browser graphics; target = refs; SPEND TIME; screenshots | into B9 | Steve | 2026-11-27 |
| B69 | Rejected IPA 1.0.0 / #36 early look — “complete letdown”; full rewrite | B9 continues | Steve | 2026-11-27 |
| B92 | iOS 3D rejection series v2–v14 (blob bushes→Minecraft lawn→green water→gates/storyboards); **v14 Steve: “vastly insufficient / not at all to scope / not at all realistic / too blocky”** | under B9 | [iOS immersive 3D](bc-4bf980ce-08f5-52c7-8b70-e0270ae574b3) | 2026-11-27 |
| B93 | Port web HorseModel + fashion Avatar (plaid/helmet) as iOS hero; ban KayKit/chibi | under B9 | iOS 3D v11+ | 2026-11-27 |
| B94 | Seated-astride mount required (no standing/T-pose/swords/floating limbs) | under B9 | iOS 3D v7–v10 | 2026-11-27 |

### Orchestrator inventory merge (concept / infra detail)

| ID | Title | Landed | Source | Date |
|----|-------|--------|--------|------|
| B95 | Opening beat 1: turn phone so screen faces camera | storyboards / B10 | Steve orchestrator | 2026-11-11 |
| B96 | Long Western boots: **one heel only** | prefs / concept | Steve | 2026-11-11 |
| B97 | Schleich Horse Club Adventures look → later “too AI-like” → Horse Tales (cross-ref B27) | concept iterations | Steve | 2026-11-11/12 |
| B98 | Secure login + email validation + **MFA** on central profiles | accounts (#32 / horse-accounts) | Steve (beyond B7 scaffold) | 2026-11-26 |
| B99 | Generate app secrets; SMTP/Gmail values; Resend (or other) email path; app-password help | B8 / secrets | Steve | 2026-11-26 |
| B100 | PR #32 merge conflicts + “backlog isn’t updated” ops | resolved | Steve | 2026-11-26 |
| B101 | No product iOS version floor; same Apple team/secrets pattern as dog_show | prefs / CI | Steve | 2026-11-10 |
| B102 | Core fantasy: ride/care/show/race + quests; character- and horse-driven | prefs / design | Steve | 2026-11-10/11 |
| B103 | Gallery: auto-rebublish / latest-only / publish-dialog friction on Chromebook | gallery prefs | Steve (cross-ref B26) | 2026-11-11 |
| B104 | Boy hair: pretty short + short ponytail (**no bald**) | prefs / B24 | Steve | 2026-11-11 |
| B105 | Rebuild complete request-backlog from all chats (this file) | AHG-44 | Steve: “Request-backlog is incomplete…” | 2026-11-27 |

### World map + mer-horse (Steve sketch 2026-11-27)

The web versions of B106 to B112 landed on web-3d branch `cursor/world-map-mer-horse-26a6` (Nov 27, 2026). Those rows now live once, in Open, with their Unity status. B196 to B198, once filed here, moved to Open.

Cross-ref only (same complaints, kept for audit — do not merge away): B14↔B67 Minecraft; B15↔ground water / B50 overflow; B11/B12↔Steve stall-gate + storyboard quotes; B1↔D5; B2↔D7; B3↔D6; B85↔AHG-13; B70–B91 Playable 3D; B92–B94 iOS workers; B95–B105 orchestrator inventory ([Mine orchestrator user requests](bc-38c2746a-c790-539e-858e-f990656ca713)); B106–B112 world map / mer-horse ([world-map-guide.md](./world-map-guide.md)). Game-design-42 items D-001–D-042 remain pointer-only in [game-design-42.md](./game-design-42.md) — not duplicated as Open B-rows.

---

## Unity coverage of older asks (Dec 19, 2026 audit)

Every web and SceneKit-era ask in the Done tables above, checked against the Unity game on `ongoing` (code and backlog rows, not a device test). The rows above keep their original wording. **Verdicts:** *done in Unity* (built; still needs your device check), *partly*, *in progress*, *still wanted* (not in the Unity game yet), *superseded*, *rule* (carried as a standing rule), *history* (process or web-only, nothing to build).

### Still wanted or partly built

| ID | Ask | In the Unity game today | Verdict |
|----|-----|-------------------------|---------|
| B4 | Town open at level 1; fast travel after discovery | Town is open from the start; world map clears as you travel (B197); fast travel to discovered places is B240 (world map thread) | done in Unity (B240) |
| B22 | Character and horse creator (male/female, Morgan, names, tack) | Rider and farm names per profile (B164); no look, sex or horse choice screen | partly |
| B23 | All outfits, colors, tack and the Morgan unlocked at start | Waits on the creator (B22) | still wanted |
| B24, B104 | Hair and clothes options; boy hair short with short ponytail, no bald | Riders are MakeHuman models with set outfits and hair (B134) | partly |
| B37 | Adopt-tamed sign, stall assignment, tack room, bareback | Stall choice by riding in (B162); tamed horse kept (B156); no tack room or bareback choice | partly |
| B46, B81 | Rosa's horse shop: door, horses in stalls, beginner horse 275 coins, rotating stock | Buying horses built as B241 (no horses on show at her barn yet) | partly (B241) |
| B48 | Food room grab and feed, hose to trough, stats and quests screens | Hay at the barn bales and pump to trough (B199); daily tasks (RanchTasks) and favors (B181); no food room or hose | partly |
| B49 | Stall backs, house back door to the barn path, fenced pasture, pasture sign | Walk-in barn with stalls (B161); house back door is part of B191 (in progress) | in progress |
| B51, B89 | Wash rack bath (the "bathe" button itself was cancelled) | No wash rack yet | still wanted |
| B53 | Wheelbarrow; watering can and well for crops | No crops or garden tools yet | still wanted |
| B54 | Car ride to the farm with much better graphics | Built in the Unity opening (B205): SUV from the CC-BY generic car pack drives up the lane to the house; awaiting device check | in progress |
| B56 | Gate on the path to town and arena; level-unlock teleports | Open world, no level gates or teleports | still wanted (decide with progression) |
| B57 | Food visible in the trough; trough fills and empties | Trough fills from the pump and drains as horses drink (B138); visible food not checked | partly |
| B90 | Horses in stalls can move but not leave | Stall gates swing for a horse and shut behind it (B11, B161); staying inside not checked | partly |
| D2 | Trough water stays inside the basin | Trough built (B138); not checked on device | partly |
| B62 | Dressage moves in free play; collected gaits; pirouette at canter | Not built (see B1 in Open) | still wanted |
| B64, D1 | Mower for 10 coins; grass grows | Not built | still wanted |
| D3 | Carry at most 5 hay or grain | Built as B242 | done in Unity (B242) |
| D4 | Stall auto-care machine at Mark's, level 3, 225 coins | Not built | still wanted |
| B72 | English starter tack: saddle, bridle, martingale | Saddle and bridle on both horses (B148); no martingale | partly |
| B73 | Start with 5 XP and 350 coins | Built: RanchWallet.Begin gives 350 coins and 5 XP to each new profile and new game (rechecked Dec 19) | done in Unity |
| B74 | Clickable map; shops look like shops; horse shop is a barn | Map screen (B197); shops are real rooms (B172); no horse shop | partly |
| B75 | On foot: run, jump, mount, brush, lead, grab grain | Run, mount, brush and lead (B182) built; jumping on foot and grain not checked | partly |
| B76 | More clothes at Ray's, everyday and show | Not built | still wanted |
| B77 | No human energy; stamina drains if you run too long | Horse stamina only (B188); none for the rider | still wanted |
| B78 | Seasons start in spring; sleep at midnight | Day clock and bed sleep are part of B191 (in progress); no seasons | partly |
| B79 | First horse is a mare, stallion or gelding | Not built | still wanted |
| B80 | Sell plants and resources; backpack inventory | Not built | still wanted |
| B82 | Farm stand closed sign; no apartments | No apartments in town (kept as a rule); no farm stand | partly |
| B84 | Pathways without gaps; house steps; enter the house | House entry is B191 (in progress) | in progress |
| B85 | Barrel fast-turn, race countdown from 3, bigger track | Barrel round and race lap built (B187); countdown and fast turn not checked | partly |
| B86 | Junk to find lowered to 4 | Junk piles are part of the rundown ranch repairs (B190, in progress); count not set | in progress |
| B98, B99, B7, B8 | Cloud accounts with login, email check and MFA | Saves are on the device only (B164); the accounts API is not connected to Unity | still wanted (later, per B127) |
| B25, B88, B95 | NYC opening storyboards; phone video the right way up; phone turned to the camera | 3D opening in progress (B205, B206) | in progress |
| B55 | People move realistically; house more realistic | Walk fix (B180); house B191 in progress | in progress |
| B63 | Natural horse eyes, then slightly bigger | Eye fix built (B200); Akhal face (B147) | in progress |

### Done in the Unity game (awaiting your device check)

| ID | Ask | In the Unity game today |
|----|-----|-------------------------|
| B34 | Farm name on the profile; title A Horse Chapter | Farm name per profile (B164); name A Horse Chapter (B210) |
| B35 | Wild herds of about 5 to 10 | Herds of 5, 7 and 6 (B156) |
| B36 | Tame by pet, feed, mount | Pet to half trust, hay for the rest, then ride (B156); touch buttons instead of keys |
| B45 | Rails fall when hit; better jump feel | Timing bar and falling rails (B224); jump realism is B145 |
| B47 | Enter stores, talk to people, farther neighbor farms | Shops enterable (B172), talk and daily favors (B181), greetings (B183), neighbor farms with owners (B159) |
| B50 | Water only in ponds and at the coast, no overflow | Sea held by the coast (B173) |
| B52 | Town closer; stores look different; 24 minutes a day | Town 140 m from the gate (B175); shops differ by trade and style (B172, B198); 24-minute day is in B191 |
| B59, B87 | Start at level 1; levels do not need every quest | Levels come from XP and start at 1 (`RanchWallet`) |
| B61 | Watering the horse works | Pump fills the trough, horses drink (B138) |
| B66 | Sound changes by place | Ambient zones per region (B140) |
| B83 | Show grounds farther from home; easy to leave the water | Show grounds 350 m out (B175); wade and swim (B173) |
| B94 | Rider seated astride | MakeHuman rider in a riding pose (B142) |

### Superseded, rules and history

| ID | Ask | Verdict |
|----|-----|---------|
| B5, B102 | Full game, 100% parity; ride, care, show, race and quests | rule (CLAUDE.md) |
| B32, B44, B96 | Ride and Rescue proportions; that wording; Western boots with one heel | rule (art direction) |
| B65 | Less glitchy overall | rule (every pass) |
| B6, B60, B67, B68, B69, B92, B93 | SceneKit and web graphics passes and rejections | superseded by the Unity move |
| B58 | Longer mane; look like the R&R photo | superseded: horses are the free CC BY models (B131, B132) |
| B1 to B3, D5 to D7 | First-pass gait, hair and barn door fixes | B1 is in Open; the rest are in Superseded |
| B30, B31, B70, B71 | Browser play link, keyboard and Chromebook controls | superseded: web is not published; touch controls are B130 |
| B33 | Full 42-point design | in progress in Unity; see game-design-42.md |
| B91 | Barn signs straight | superseded: new Unity barn (B161) |
| B19 to B21, B26 to B29, B40 to B43, B97, B100, B101, B103, B105 | Repo, CI, gallery, concept and process history | history (B21 is updated by B210; B29 is replaced by "never address the user by a name") |

---

## Rules

- Every new one-off bug/request: add a row here **and** a tracked task before starting other work.
- **New asks + progress:** add rows for new asks immediately; update Status/Detail as work proceeds and when completed (Steve 2026-11-29).
- Fill **Source** with who asked (for example "User → coordinator" or the thread that filed it). Old `bc-…` agent links are history only.
- **IDs are never reused.** Take the next number above the highest ID in this file and on open branches. If two rows ever share an ID, renumber the later one and note "was Bnnn" in its title.
- **Every worker must re-read this file and [game-design-42.md](./game-design-42.md)** at the start of each turn.
- **No idle** while any Open row is assigned to you — keep working until Done / awaiting confirm.
- Priority shifts do not cancel open rows unless Steve says cancel.
- When fixed and Steve confirms live, move to Done.
- Prefer completeness: if two messages might be the same request, keep both with a cross-ref rather than merging away detail.
- Do **not** re-list all 42 design points as separate Open rows; point to game-design-42.md unless Steve filed them again as bugs/additions (then give them B-ids as above).
