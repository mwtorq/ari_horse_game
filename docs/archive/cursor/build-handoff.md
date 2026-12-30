<!-- Weekly copy of docs/build-handoff.md on the ongoing branch, Dec 30, 2026, 5:08 AM Central. Edit the original, not this. -->

> **About this file.** This is the user's build handoff, compiled Dec 18, 2026 from the earlier Cursor-based project and added to the repo verbatim except for two changes: the URLs of two private hosted apps are left out, and nothing here embeds reference images, licensed assets or secret values. Paths under `docs/`, `internal/` and `media/` below refer to the **old Cursor Project store**, not to this repo, unless they name a repo folder such as `unity/` or `HorseGame/`. The standing rules for agents are summarized in [`/CLAUDE.md`](../CLAUDE.md); where this file and a newer instruction from the user differ, the newer instruction wins. **Name update (Dec 19, 2026):** the user retired "Horse Game"; the game and the app are called **A Horse Chapter** everywhere. Mentions of the Horse Game display name below are history.

# A Horse Chapter: build handoff

This is the single handoff for building **A Horse Chapter**. The working display name is **Horse Game**. It collects every instruction, decision and rule from the user, the coordinator transcript, the Project store and the repo, so a new team or agent can start cold.

- **Compiled:** Dec 18, 2026, about 7:30 PM CST, by the handoff worker (`bc-cabda9fa-b29a-5794-b706-b9ca245018b5`).
- **Sources:** the coordinator transcript `bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8` (Nov 10 to Dec 18, 2026; 398 real user messages, all read); `preferences.md`; every file in `docs/`; key notes in `internal/`; and the repo `mwtorq/ari_horse_game` on `main`, `ongoing` and `cursor/unity-m1-ranch-ea5a`, as fetched Dec 18 at about 7:10 PM CST.
- **Conflicts:** the newest instruction wins. Superseded decisions are kept and marked **(superseded)**.
- **Times:** all times are America/Chicago (CST).
- **Names:** never address the user by a name. Older store docs credit requests to a nickname the coordinator once used for the user; read every such credit as "the user." The user corrected this on Nov 27 ("Don't worry about my name"), so never ask for a name either.
- **Secrets:** this file names secrets but never gives their values.

---

## 0. Read these first (canonical sources)

| File (Project store root `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/`) | What it holds |
|---|---|
| `preferences.md` | All standing rules from the user. Read the entire file. |
| `docs/request-backlog.md` | Every bug, request and ban, with B-IDs. It is mandatory context for every revision. |
| `docs/game-design-42.md` | The canonical 42-point design checklist. It is mandatory context for every revision. |
| `docs/world-map-guide.md` | The world layout, the compass, and the checklist of 14 elements that must stay. |
| `docs/engine-migration-assessment.md` | Why Unity was chosen, the milestone plan, and the kill criteria. |
| `docs/horse-rider-shortlist.md` | Horse and rider model candidates and their licenses. |
| `docs/central-accounts-plan.md`, `docs/ios-auth-hooks-plan.md` | The cloud accounts API (B7) and the iOS hooks for it. |
| `docs/ios-full-game-port-plan.md`, `docs/ios-parity-gaps.md` | The 100% iOS parity mandate and the P01–P25 parity table. |
| `docs/sidestore-ipa-ops.md` | IPA download policy and the fat-IPA size gate. |
| `docs/graphics-engine-rewrite-plan.md` | The web Three.js graphics rewrite plan (historical). |
| `internal/character-appearance-spec-3d.md` | The storyboard character and NPC look spec for 3D. |
| `internal/densify-data-format.md` | The densify shard format (JSON plus `.bin`). |

There is no `docs/project-context*` file in the store (see Gaps).

---

## 1. Product vision and v1 scope

- **Platform:** a native iOS game for iPhone and iPad. Initial brief (Nov 10): "We will be building an iOS game in this project." The user asked for "a highly interactive, highly graphical, custom-build type game. Choose the appropriate engine."
- **Fantasy (v1):** "ride/care/show/race - all of the above, plus quests."
- **Driver:** "the game will be character and horse driven."
- **Look:** at first, "graphics are realistic but also a little tiny bit cartoony" (Nov 10). This was later hardened into a REALISTIC ship gate (section 4).
- **Names:**
  - The display name is **Horse Game**, which "will change."
  - The working title is **"A Horse Chapter"** (pending).
  - The default farm name is **Emerald Pasture** and is shown on the profile.
- **Profiles:** profiles auto-save progress. Central cloud accounts are required (B7, section 9.5).
- **Full scope** is the 42 points in `docs/game-design-42.md`. In summary:
  - **Economy:** coins (common) and XP (harder to get), unlimited levels (up to 50 until Dec 25, 2026).
  - **Care:** feed, water, brush, wash, tack and clothes.
  - **Barn:** 5 empty stalls at the start, plus pasture turnout.
  - **Horses:** tame wild horses, breed them, or buy them.
  - **House:** on the same property; the player spawns there daily. 24 live minutes equal 24 game hours.
  - **Shows:** jumping, dressage, barrel racing and racing. Shows run weekly and on request from townsfolk.
  - **Town:** seven shops, run by Frank (gardener), Rosa (horses), Juan (breeder), Mary (treats), Gary (tack), Ray (clothes) and Mark (equipment).
  - **Neighbor farms:** Heather, the player and Liz (plus Willow on the map).
  - **Show hosts:** Bob, Abby, Hilary and Olivia.
  - **Stablehands:** Danny, Joe, Addie and Caroline.
  - **Gaits:** walk, trot, canter and gallop, plus the dressage moves passage, piaffe, pirouette, and collected walk, trot and canter.
  - **Map:** unlocks as you explore. Farming plots grow crops.
- **Overrides of the 42 points** (from the backlog):
  - **No apartments** (B82).
  - Start at **level 1**; don't auto-start everyone at level 3 (B59).
  - The town unlocks at L1. All places can be visited, but fast travel works only after discovery (B4).
  - Starting economy: 5 XP and 350 coins (B73).
- **Mandates repeated many times:**
  - **Vast world, not a vignette:** "The goal is for the ENTIRE GAME AND WORLD to be realistic. Don't solely focus." / "This is a vast world in this game." (Nov 27)
  - **Keep the full checklist in mind:** "Must keep that entire checklist in mind while making all revisions." / "And the request-backlog!" (Nov 27)

### World map (from the user's sketch, Nov 27; canonical in `docs/world-map-guide.md`)

- **Compass:** desert **SW**, tundra **SE**, busy city **NE**, underwater city **NW**. Coordinates: +X is east, +Z is south. The user caught a misread: "map was read wrong … make sure it was oriented correctly when it was read!"
- **Geography:**
  - Mainland, not an island: "it is a drive from New York City, after all."
  - Beaches on every coast except the busy city.
  - No labels on the map.
- **Scale:** **VAST**. "It should be a VAST, enormous game world." / "If the map needs to be multiple interlocked pieces, so be it."
  - The town hub stays its current size ("the town is actually a good size").
  - Venues must not dwarf the town: "Racetrack too big - it is larger than town!"
- **Landmarks:**
  - **Cave:** exactly one, nearest the ocean. It must not dominate the map ("too big").
  - **Mine:** near the city, and it must look different from the cave.
  - **Venues:** one dressage, one jumping, one barrel and one racetrack. The racetrack is grass, not desert. Dressage and jumping sit close together, as do barrel and racetrack.
  - **Desert:** irregular dunes ("Desert should just be...desert"), not a circle.
  - **Forests:** some forest cover between farms, town and paths. Normal forest and dark forest must look visibly different.
  - **Farm:** farther from the cave.
- **Keep every element:** "Every element of the prototype map that I originally shared needs to stay." / "KEEP EVERYTHING" / "keep all the requested elements and do not let them drop off."
  - The user has called out these losses before: desert, beaches, underwater, venues and farms.
- **Revisions:** minimal changes from the last accepted render. "Do not stray too much from the last image, though- it was pretty good."
  - **Accepted render:** `media/concept-art/world-map-render.png`. The user said "that is great. Now the world just needs to be similarly realistic," and later "Better."
  - **Whole-game style:** "The overall look and graphic styling is what the whole game should follow."
- **Mer systems** (B108–B112):
  - Scuba gear is sold at Mark's shop.
  - Mer-horses are tamable only underwater and gain trust from kelp. They are horse plus unicorn plus mermaid, **with four equine legs** ("add back legs"; reference `media/concept-art/mer-horse-example.png`).
  - Mary's mer treats appear only after the player owns a mer-horse ("they aren't visible before").
  - The cave is a secret passage to the underwater city, and the mer-city is "more hidden and mostly accessible by cave."
  - Underwater residents are merfolk (Marina, Nereus, Coralyn) and mer-horses only.
- **Web playable source of truth (historical):** `web-3d-game/src/game/world/layout.ts` with `WORLD_HALF = 3600`, interlocked `MAP_TILES`, and a town hub of `r: 64`. Don't enlarge the hub.

---

## 2. Onboarding and character and horse options

Order: design a **male or female** character, then a starting **Morgan**, then name both the player and the horse (Nov 10). Everything is **unlocked from the start**: "all outfits and colors and everything locked is supposed to be unlocked plus the unlocked ones at the beginning of the game" / "unlock all items" / "and horse colors should be unlocked."

| Category | Options (user's words, Nov 10) |
|---|---|
| Shirts | Red long-sleeve plaid; blue long-sleeve plaid; a tee with a rearing horse; a sweater with a horse |
| Pants | Western jeans; English jods; blue jean shorts |
| Shoes | Short English boots; long Western boots ("only have one heel") |
| Girl hair | Long (a little past the shoulders), short bob, wavy long, wavy bob, braid, pigtails, ponytail, bun |
| Boy hair | Pretty short; short ponytail. **No bald** ("delete bald") |
| Hair colors | Brown, black, blonde (a range) |
| Skin | White; black |
| Morgan colors | Tan, black, brown, white, bay, "etc." |
| Horse sex | Mare, stallion or gelding (B79) |
| Tack | Brown and black Western saddles; brown and black English saddles; brown and black Western and English bridles; brown and black leg boots for front and back. Choose Western or English at the start; once more tack is collected, either style can be used. |
| Starter English tack (web) | Saddle, bridle and martingale (B72) |

Concept-sheet decisions:
- **Accepted tack:** the **first** Western/English tack set (`*-accepted.jpg`).
- **Dropped sheets:** starter-tack-parts, tack-catalog, dedicated shoes-options, pants-shoes-options, generic hair-options and hair-options-all-on-person. Use the girls and boys hair sheets.
- **Composites:** prefer one composite for everything about people and one for everything about horses and tack.
- **Hair:** hair is shown on people, not horses ("make hair on people instead of horses").

---

## 3. Story opening

These are the user's words (Nov 10), with corrections:

> after designing your character and horse the story starts in new york city in the usa. your character is sitting on their couch with the bustling city outside. they are on their phone. phone is rubbery pastel pink looking. you are looking at the scene from over their shoulder. you are watching a video from when you were five years old of you riding a old lesson horse at your great grandma's farm. a text comes through. it says that your great grandma recently passed away and u gained her farm. the text shows a pictures of the farm. first of it 15 years ago then now when it is run down.

- **Corrections:**
  - "great grandma Nina died and mom sent the message." It is Mom, not an uncle; later docs say Mom calls or texts.
  - "in beat 1 opening turn the phone around so u see the screen."
- **Bugs fixed earlier:**
  - The phone video was upside down (B88).
  - The iOS opening was "all text; did not incorporate functionality from browser." It must be a full interactive prologue: apartment, phone, call, photos, and the drive to the farm (B10, B54).
  - B54 asks for better car-ride graphics.
- **Storyboards:** `media/concept-art/nyc-opening/`. The key frames are:
  - `00-nyc-opening-storyboard-overview.jpg`
  - `01-ots-couch-nyc-phone-screen-v12.jpg`
  - `02-pink-phone-childhood-video.jpg`
  - `02b-age-five-riding-lesson-horse.jpg`
  - `03-text-arrives-farm-inheritance.jpg`
  - `04a-farm-fifteen-years-ago.jpg`, which is the Unity Milestone 1 target
  - `04b-farm-rundown-now.jpg`
  - `04-farm-then-vs-now-v12.jpg`
- **Opening state:** the latest opening is the SceneKit 3D prologue (PRs #34 and #37 merged; polish in [PR #44](https://github.com/mwtorq/ari_horse_game/pull/44)). Unity port order puts the opening fourth (section 6).

---

## 4. Art direction

### Evolution (newest last)

1. **Nov 10 (superseded):** "realistic but also a little tiny bit cartoony," then "a little less realistic."
2. **Nov 10 (superseded):** "make the graphics look similar to the ones in the game Schleich horse club adventures on nintendo," then "too ai like," then "more realistic."
3. **Nov 12:** match **Horse Tales: Emerald Valley Ranch**. The user attached a photo: "make all graphics like the photo and horse options v8." The look is bright soft lighting, no harsh black outlines, vibrant saturated greens and sky blues, soft cool shadows, simplified clean textures, graceful stylized horses, semi-cartoon expressive humans, and chunky, charming environment assets.
4. **Nov 25:** **Barbie Horse Adventures: Ride and Rescue** is the reference for body **proportions** only. The user said "dont worry about the colors change more how they physically look," then "not chunky," then "connect body parts." Use ranch neutrals, **not** that game's pink theme.
5. **Nov 27:** **REALISTIC is a hard ship gate.** "REALISTIC" / "Drop bubbly / unrealistic prototypes too" / "That sounds definitive." / "It hasn't been."
   - The bare minimum is browser-equivalent quality. The target is lush realistic immersive 3D matching the storyboards plus Horse Tales plus the Ride and Rescue proportions.
   - "Spend real time." "SPEND TIME ON THIS."
6. **Nov 27, 11:03 PM:** the **world-map-render.png** look is the style for the **whole game**.
7. **Nov 29 (current):** the user chose "Our realistic concept art in the repo" as the judging reference. The Unity Milestone 1 target is `04a-farm-fifteen-years-ago.jpg`.

### Rejections (verbatim; what not to repeat)

- **Web, Nov 26:**
  - "Full art redo needed - that is whar was asked for"
  - "zero change to graphics"
  - "GRAPHICS ARE NO DIFFERENT" (twice)
  - Rule from this: a full rewrite is required, subtle polish fails, and every change needs before/after proof.
- **iOS, Nov 26–27:**
  - "ios graphics are substantially worse than browser. It is very blocky and Minecraft like."
  - "That's garbage and zero improvement."
  - "I TOLD YOU 3D FROM THE BEGINNING"
  - "iOS graphics are unacceptable. Complete letdown."
- **iOS SceneKit passes v2–v14:**
  - "still not at ALL realistic" / "ground is absurd" / "I told you NOT blocky/like Minecraft" / "now it looks like green water"
  - "Stall gates aren't even connected gates / Horse and rider are not at all realistic / Look at the storyboards again"
  - "You've been working for hours and hours and made negative progress"
  - "Images above are vastly insufficient. Not at all to scope. Not at all realistic. Too blocky / no realism."
- **Screenshots:**
  - "That screenshot is terrible" (Nov 27)
  - HT shots: "completely rejected as not quality at all" (Nov 28)
- **Nov 29:**
  - "Horse and rider is terrible and 0% to expectations."
  - "Build 1289 screen shots are horrible. 0% of expectations." This triggered the engine move.

### Standing bans (backlog B11–B15, B92–B94)

- No Minecraft or voxel lawns, prism grass, cuboid hero props, or faceted ground.
- No bubbly or blob trees, chibi props, or KayKit/Roblox mannequins.
- No pond-green or wet-looking ground. Use dry matte turf (roughness of at least 0.95).
- Stall gates must be **hinged, connected panels on posts**, not floating rails.
- The rider must sit astride: no T-pose, no standing, no floating limbs.
- Horse eyes must look natural: not huge blue "Barbie" eyes, but slightly bigger than the tiny version (B63).
- Longer manes (B58).

### Banned phrasing

- Never say **"Barbie Closet."** Say "**Ride and Rescue** proportions plus ranch neutrals." The user said: "remove references to Barbie Closet to avoid confusion - not sure where that even came from."
- Say "**rebublish**," not "republish," when talking about the concept gallery (section 10).
- Never call token estimates "Copilot credits" (section 11).

### References (store paths; don't embed)

- `media/concept-art/references/horse-tales-emerald-valley-ranch.jpg` and `horse-tales-user-attach-2026-11-12.jpg`. These are copyrighted game art: **private, never in a public repo**.
- `media/concept-art/references/barbie-person-and-horse.webp`, the proportion reference (also copyrighted, keep private).
- `media/concept-art/world-map-render.png` (`.jpg`), the whole-game style bar. `world-map-render-prev.*` is the previous version.
- `media/concept-art/world-map-guide.jpg`, the user's sketch.
- `media/concept-art/mer-horse-example.png`.
- `media/concept-art/people-options-all-v12.jpg` and `horse-options-all-v12.jpg`, the latest composites. v8 of the horse sheet was the style anchor on Nov 12.
- `media/concept-art/western-vs-english-tack-accepted.jpg` and `morgan-western-english-comparison-accepted.jpg`.
- `media/concept-art/nyc-opening/` (section 3).
- `media/unity-m1/`:
  - `concept-04a-farm-fifteen-years-ago.jpg`
  - `unity-ci-ranch-editor-run46330898368.png`
  - `side-by-side-concept-vs-unity-run46330898368.jpg`
  - `blender-preview-v2.png`
  - `side-by-side-concept-vs-blender-preview-v2.jpg`
- `media/horse-rider-candidates/`, the shortlist renders.
- **Historical** proofs:
  - `media/b9-v*-before-after.png` (SceneKit passes)
  - `media/concept-art/ht-ios3d-look-*` (hundreds of SceneKit look boards)
  - `media/sim-preview/<run-id>/`, simulator captures from CI runs 46308571453–46324609855
  - `media/art-redo/`, `media/art-v2/`, `media/discarded/` and `media/horse-game-qa/`

---

## 5. Platform and distribution

- **Primary:** native **iOS (iPhone and iPad)** via **SideStore** (unsigned IPA) and the **App Store** (signed). Nov 26: "We need to go back to the original plan - build this game for iOS and distribute on iPhone and iPad… build for both sidestore and app store."
- **Web is secondary:**
  - The browser Three.js build (`web-3d-game/`, private app `horse-3d-play`) was dropped as a play path because of lag.
  - "stop publishing web-based." Don't publish it unless the user asks again.
- **3D required:** "Game needs to be 3d, fully immersive, realistic iOS graphics" / "I TOLD YOU 3D FROM THE BEGINNING." 2D SpriteKit was a mistake.
- **100% parity:** "need the FULL GAME" / "100% all functionality must be ported to iOS." No cut-down demos. Track parity in `docs/ios-parity-gaps.md`.
- **Bundle ID:**
  - Current: **`com.timberwilde.ahorsechapter`**. On Nov 29 at 12:39 PM the user said: "Bundle id should now be com.timberwilde.ahorsechapter," after an "Invalid char in bundle identifier" failure.
  - Old: `com.timberwilde.horse_game` **(superseded)**. The underscore is invalid.
  - The `main` README and the App Store profile note still say the old ID. The Unity workflow enforces the new one.
- **Deployment target:** the product sets no floor ("No floor"). Pick a practical modern target; `main` uses iOS 17.0.
- **No Mac:** the user has no Mac ("Don't have a mac"). GitHub-hosted macOS runners are the only Apple build machines. A self-hosted Mac or a Mac VM was not available.
- **IPA expectations:**
  - "Ipa needs to be judgeable." / "I'm expecting a lot from the next copy I look at."
  - Every IPA handed over must show the latest work from all streams, never a stripped compile-only build.
  - SideStore only for packaging runs; "Sidestorr onlu." Don't run the App Store job.
  - Downloads go to `media/` in the store. Large IPAs are "too large to download in browser," so give a store path.
  - **Last delivered:** `media/ipa/combined-densify-sidestore.ipa` (SceneKit). The 1.2.0/190 IPA was the earlier `latest`.
- **Device bugs reported Nov 29 on the SceneKit IPA:**
  - "trying to create profile and game won't load - frozen"
  - "game immediately crashes"
  - These were fixed in later SceneKit runs (see `internal/run-1265-launch-crash-audit.md` and `internal/ranch-buildworld-freeze-463178.md`) but became moot with the Unity move.

---

## 6. Engine history and current direction

| When | Engine | Outcome |
|---|---|---|
| Nov 10 | **SpriteKit + Swift**, chosen by the coordinator after "Choose the appropriate engine" | Scaffold and IPA CI (#1–#5). **Superseded.** |
| Nov 25–26 | Web **Three.js + Rapier** (`web-3d-game/`), private app `horse-3d-play` | Deep systems slice and the 42 points. Dropped for lag on Nov 26. Still the parity reference. |
| Nov 26 | Native SpriteKit full port (#28, #29), then the "graphics engine" pass (#35) | Rejected as "blocky/Minecraft"; #35 closed. |
| Nov 26–29 | **SceneKit/Metal immersive 3D** (#36 merged Nov 28, #37 opening, then densify PRs #42–#49) | About 26 visual passes rejected; "0% of expectations." Root cause: procedural low-poly geometry with no editor, and every change needed a CI round trip. Apple also soft-deprecated SceneKit at WWDC 2025. |
| Nov 29, 5:58 PM onward | **Unity 6.3 LTS (`6000.3.29f1`) with URP**, Milestone 1 on [PR #50](https://github.com/mwtorq/ari_horse_game/pull/50) | **Current direction.** |

### Engine decision (Nov 29)

- **Choices:** the user picked `approach: engine` with reference `concept`, then `engine: unity`, `budget: free`, `densify: keep`. That means Unity 6, **free assets only** for the test (purchases decided after the user sees it), and keep the densify loops running. The later "Stop" overrode the densify choice.
- **Assessment:** `docs/engine-migration-assessment.md` ranks Unity 6 URP first, Godot 4 second (fallback), native RealityKit third, and Unreal 5 fourth (not viable without a Mac).
- **Milestone 1 goal:** prove that Unity builds an IPA on CI and shows the tacked Sleipner horse on a ranch matching `04a-farm-fifteen-years-ago.jpg`. It lives in a separate `unity/` folder, and the Swift app stays untouched.
  - Acceptance: a side-by-side judged by the user, at no more than about 25 macOS minutes per IPA.
- **Kill criteria:**
  1. game-ci license activation can't be automated, **or**
  2. the user judges the screenshot below about **70%** of expectations.
  - If either happens, fall back to **Godot 4** with the same scene recipe.
  - Criterion 1 is now passed: the license activated on run 46330898368. Criterion 2 is pending the user's judgment.
- **Port order after Milestone 1:**
  1. Accounts, profiles and saves (C# client for `accounts-api`, plus Keychain and Sign in with Apple plugins)
  2. Ranch care loop (day clock, quests, gaits, care, riding controller)
  3. Horse and rider appearance plus tack
  4. Opening story
  5. World map and town travel
  6. Densify importer (shard JSON to prefabs)
  7. Release hardening
  - After that, retire the Swift app.
- **Token estimate for the full migration:** about 12.8M input and 1.02M output, about $29.50 (range $18–60), plus $100–250 in assets if purchases are approved later.
- **Milestone 1 progress:**
  - First Unity render: about **40–50%** of the concept. Missing the path; the ground is washed out, the grass reads as reeds, the barn is flat and the trees are thin.
  - Six fixes were approved: exposure and saturation, a greener lawn, a wide dirt path as the leading line, shorter, softer grass, a deeper weathered barn red, and full canopies plus a hero tree and shrubs.
  - The local Blender preview v2 reached about **60–65%**.
  - Still off: faceted, cloned trees; spiky grass; no wildflowers; the sky is too deep a blue.
  - The v2 changes were **committed locally only, with `[skip ci]`, on the Unity worker's VM (`bc-4f4f2ee5-68ef-5264-b35b-4b58ac37ea5a`), and never pushed.** That worker was stopped on Nov 29 (see section 12).

### Densify (SceneKit-era content generation; paused)

- **What it is:** four streams generated "tips" and "washers" of scene detail:
  - HT realism (PR #42)
  - World map/mer (PR #43)
  - Opening polish (PR #44)
  - HT art match (PR #45)
- **Format change:** content moved from Swift source into bundled data shards (`HorseGame/DensifyData/`, mirrored in `internal/densify-shards/{ht,htart,opening,worldmap}`) because the Swift bloat broke IPA compiles. The user chose "data-files" on Nov 29.
- **Commit rules:** batch at least **250 tips per commit** ("Commit at 250+"; superseded "100+"). Reports must say "250+ tips/batch." "No idle does not mean constant commits." / "Why SO MANY commits?"
- **Unity use:** the shard JSON is engine-agnostic and slated for a Unity importer (port step 6).

---

## 7. Asset sources and licensing

- **Budget rule:** free assets only for Milestone 1. No purchases without the user's approval.
- **Sleipner Horse** (the chosen horse):
  - Source: [3d.sleipner.ai/library/horse](https://3d.sleipner.ai/library/horse), under the Sleipner Free Library Licence.
  - Allowed: commercial use inside the game build.
  - Not allowed: redistributing the model or textures as standalone files, **including in a public repository**, or using them to train AI.
  - The notice must stay with the files wherever they sit in shared source.
  - Tack (saddle, pad, girth, bridle, reins, stirrups) was added procedurally. Clips are trimmed to Idle and Walk.
  - Private copies:
    - `internal/licensed-assets-backup/unity/Assets/Ranch/Art/...`: `SleipnerHorse.fbx` and `sleipner_*` textures, plus `THIRD_PARTY_NOTICES.md`
    - `internal/horse-rider-assets/`: source GLB, converted USDZ, scripts and `_work.blend`
- **Rider:**
  - Stand-in: Quaternius "Casual," CC0.
  - Shortlist pick: AnimalDev Classic Horse pack, $44.99 on CGTrader. **Not bought.**
  - No downloadable free realistic rider was found. Mixamo or MakeHuman/MPFB2 are untested options.
  - The concept rider wears a helmet, puffer jacket, breeches and tall boots, and will need re-dressing or a custom model.
- **Other options:** Malbers Horse AnimSet Pro, $74.99 (or $37.49 on sale), is Unity-only; its terms for use outside Unity are unverified.
- **Unity environment** (`unity/THIRD_PARTY_NOTICES.md`):
  - Poly Haven CC0: island_tree_01 and island_tree_02, shrub_04, the kloofendal_48d_partly_cloudy_puresky HDRI, white_planks_clean, weathered_plank_siding, corrugated_iron, roof_slates_02, red_brick, stony_dirt_path, leafy_grass and grass_path_2.
  - Barn, house, fence, gate and grass meshes are original, generated by `unity/Tools/blender/build_env.py`.
  - park_dirt and Quaternius assets are CC0 and fine.
- **Private-only:** Horse Tales and Barbie reference images, and anything secret (`.ulf`, `.p12`, `.mobileprovision`, `.env` files and keys).
- **Unity horse supply:** the horse is now **supplied privately**. Per `unity/README.md`, copy it from the backup into `unity/Assets/Ranch/Art/...` before building; `.gitignore` keeps it out. CI needs the same files as a private artifact or secret before the Unity job can import the horse. **This is still unsolved** (section 12).

---

## 8. Repo, branches and PR flow

- **Repo:** [mwtorq/ari_horse_game](https://github.com/mwtorq/ari_horse_game). All game code lives here. It is **private** as of Dec 18, about 7:10 PM.
- **Branches:**
  - Default branch: `main`. Working branch: `ongoing`.
  - User (Nov 10): "Use main as the default branch; use ongoing as the working branch. All PR should be committed to ongoing to be merged to main."
- **Practice since Nov 26:**
  - From Nov 26 to Dec 18, agent feature branches (`cursor/<name>-<suffix>`) PR'd directly into `main` and `ongoing` went stale (its last merge was #7 on Nov 26).
  - **Dec 19, 2026: the user restored `ongoing` as the working branch.** It was synced to `main` with a merge commit (tree identical to `main`; the six ongoing-only Horse Tales v9 to v12 concept-sheet commits stay in history but were not carried forward). Open PRs #51 and #52 were retargeted to `ongoing`.
  - Open new work as a feature branch → `ongoing`; the user merges `ongoing` → `main`.
- **Top-level layout on `main`:**
  - `HorseGame/` (Swift/SceneKit app) and `HorseGame.xcodeproj`
  - `web-3d-game/` (Three.js)
  - `accounts-api/` (Next.js plus Postgres)
  - `concept-art-gallery/`
  - `scripts/`, `releases/`, `ExportOptions.plist`
  - `.github/workflows/build-ios-ipa.yml`
  - The Unity branch adds `unity/` and `.github/workflows/unity-ios.yml`.
- **No** `AGENTS.md`, `CLAUDE.md` or `.cursor/rules` exist on `main` or the Unity branch.
- **Merges:** the user merges. On Nov 28 the user said "Merge the open pr" / "All." Merging must never pause backlog work or densify; restack onto `main` and keep turning.
- **Public-repo plan (Dec 18; in progress):**
  - Request: "set GitHub repo to public but secure the branches to require me to approve all PR."
  - Choices: `license: scrub` and `approval: ruleset`.
  - The worker [Public repo hardening]([Cursor link removed]) is doing these steps:
    1. Audit all branches, tags and history for files that can't be public.
    2. Back them up to `internal/licensed-assets-backup/`.
    3. **Stop before going public** if any `refs/pull/N/head` contains them, and offer a GitHub Support purge or a fresh repo.
    4. Disable workflows during the `git filter-repo` force-pushes, then re-enable them.
    5. Add a **`main` ruleset:** PR required for every change, 0 required approvals (agent PRs are opened under the owner's account, and authors can't self-approve), no force-push or deletion, and only the admin can bypass or merge.
    6. On **`ongoing`:** block force-push and deletion only.
    7. Require approval for fork PR workflows from all outside contributors, and make the default `GITHUB_TOKEN` read-only.
    8. Then switch the repo to public.
  - A strict "1 approval" rule was rejected because it would block agent PRs.
  - Report path: `internal/public-repo-audit.md`. It **doesn't exist yet**.
  - The Unity branch was already force-updated at about 7:05 PM (new tip `73cffabbd4`, "Sleipner horse is supplied privately"). **Expect rewritten SHAs on every branch.** Old SHAs cited in store docs (for example `a26ff95438`) may no longer resolve.

---

## 9. CI/CD

### 9.1 `build-ios-ipa.yml` ("Build iOS (App Store IPA)"; native Swift app)

- **Origin:** mirrored from the `dog_show_results_app` workflow YAML that the user pasted into chat. Agents can't read that repo.
- **Triggers:**
  - Push to `main` or `ongoing`.
  - `pull_request` to `main`, `ongoing` or `cursor/ios-immersive-3d-74b3`.
  - `workflow_dispatch`, with input `skip_sidestore_ipa`.
  - Concurrency is per ref, with cancel-in-progress.
- **Jobs:**
  - `ios`: SideStore unsigned IPA on `macos-15` with Xcode 26.
  - App Store: signed, and **skips cleanly when signing secrets are missing**.
- **Behavior:**
  - On PRs, the SideStore job compiles only and skips the IPA zip, unless the repo variable `SIDESTORE_SKIP_IPA_PACKAGE` (0 or 1) or the dispatch input overrides it.
  - `scripts/assert-pbxproj-sane.sh` runs before `xcodebuild`.
  - `scripts/package-ios-sidestore.sh` **fails immersive trees whose IPA is under 50 MB**. `scripts/refresh-sidestore-latest.sh` refuses thin IPAs.
- **Unity guard:** on the Unity branch, both jobs carry `if: ${{ !startsWith(github.head_ref, 'cursor/unity-') }}` so Unity PRs don't burn macOS minutes. `paths-ignore` doesn't work for PRs because it is evaluated against the whole PR diff.
- **Superseded:** the early rule "SideStore IPA builds on every push" was replaced by the minutes rules below.
- **B117:** don't run the App Store job on packaging runs. The guard fix and PR-trigger removal were pending on the combined branch. **Unverified** whether they landed.
- **Example dispatch** used for the four-PR IPA run:

```bash
gh workflow run "Build iOS (App Store IPA)" --repo mwtorq/ari_horse_game --ref <branch> -f skip_sidestore_ipa=false
```

### 9.2 `unity-ios.yml` ("Unity iOS (SideStore IPA)"; Unity branch only)

- **Triggers:** push touching `unity/**`, and `workflow_dispatch`. Concurrency group `unity-ios`, with cancel-in-progress.
- **`export` job** (ubuntu-latest, Linux minutes):
  - Checks the secrets and frees disk space.
  - Caches `unity/Library`.
  - Runs `game-ci/unity-builder@v6` with image `unityci/editor:ubuntu-6000.3.29f1-ios-4` and build method `Ranch.EditorTools.RanchBuild.BuildIOS`. The scene is generated at build time into the git-ignored `Assets/Ranch/Generated/`.
  - Uploads the `ranch-screenshot` artifact (14 days) and `xcode-project.tgz` (**2-day retention**).
- **`ipa` job** (`macos-15`, Xcode 26):
  - Archives unsigned (`CODE_SIGNING_ALLOWED=NO`).
  - Checks that the bundle ID is `com.timberwilde.ahorsechapter`.
  - Zips `Payload/` into `AHorseChapter-<run>-unsigned.ipa`, uploaded as the `unity-sidestore-ipa` artifact (14 days).
- **Last run:** run [46330898368](https://github.com/mwtorq/ari_horse_game/actions/runs/46330898368). The license activated and the export succeeded. The IPA job never started because of the **GitHub billing lock**. The coordinator advised "Re-run failed jobs" before about 7 PM on Dec 1, when the Xcode artifact expired. **That window has passed**, so a full rerun is needed.

### 9.3 Secret names (never values)

- **App Store** (same Apple team and pattern as dog_show): `APP_STORE_CONNECT_API_KEY`, `APP_STORE_CONNECT_API_KEY_ID`, `APP_STORE_CONNECT_ISSUER_ID`, `BUILD_CERTIFICATE_BASE64`, `P12_PASSWORD` and `BUILD_PROVISION_PROFILE_BASE64`.
  - The profile must match the **current** bundle ID (`com.timberwilde.ahorsechapter`). The README still says the old ID.
- **Unity** (added by the user on Nov 29): `UNITY_LICENSE` (the whole Unity Personal `.ulf` file), `UNITY_EMAIL` and `UNITY_PASSWORD` (the Unity account password, not GitHub's).
  - `UNITY_PASSWORD` first arrived empty and was re-added.
  - Getting the `.ulf`: Unity Hub on Windows or a Linux Chromebook, then Preferences, Licenses, Add, "Get a free personal license." The file is `C:\ProgramData\Unity\Unity_lic.ulf` on Windows or `~/.local/share/unity3d/Unity/Unity_lic.ulf` on Linux.
- **Accounts app** (Cursor secure secrets form, not GitHub): `SMTP_HOST`, `SMTP_PORT`, `SMTP_USER`, `SMTP_PASS` (a Gmail App Password), `EMAIL_FROM`, `EMAIL_VERIFY_BASE_URL`, `MFA_ENCRYPTION_KEY`, `APPLE_CLIENT_ID` and `ACCOUNTS_CORS_ORIGINS`.
  - `DATABASE_URL` and `DATABASE_URL_UNPOOLED` are platform-managed.
  - `ALLOW_DEV_AUTH=1` is for dev only.
  - Resend was removed ("need some other resend method").
  - The user later declined three optional app secrets (Dec 18).

### 9.4 Actions-minutes rules (user, Nov 29; absolute)

- "STOP WASTING GH TOKENS" / "You keep queueing ipa then canceling" / "YOU KEEP QUEUEING IPA" / "You're pushing builds still!"
- Allow **one IPA run at a time**, and let it finish. No cancel and re-dispatch loops, and no flood of densify PR pushes.
- While a packaging IPA is in flight, development continues locally with **zero git pushes**: "Work. No ipa pushes. Very simple." Resume pushes after the IPA lands.
- The user's clearest statement: "Let me be very clear… Build one single ipa from all the latest code. Once that ipa build is in flight, resume ALL development work."
- Don't compile or refresh IPAs while visuals fail the realism gate: "Why do we keep compiling ipa when we don't even have visuals that meet spec?" (Nov 27). This was lifted when the user asked for an IPA on Nov 29.
- Use `[skip ci]` on work-in-progress commits. Run a pre-push audit before every CI push (`internal/pre-push-swift-cf-audit.md`; adapt it for C#). Before pushing again after a failure, report the exact error.
- macOS minutes on a private repo bill at 10 times the Linux rate. Export on Linux and keep macOS steps short.

### 9.5 Billing locks

- **Nov 28, about 8:25 AM:** a Cursor unpaid invoice blocked workers. The user said "Billing resolved."
- **Nov 29, about 7:05 PM (current):** **GitHub account locked due to a billing issue**, so macOS jobs can't start. Fix it at github.com/settings/billing (likely the payment method or spending limit).
  - The user was "resolving GitHub billing"; no confirmation appears in the transcript.
  - Making the repo public would make Actions free. The coordinator first advised against it because of the Sleipner license; the Dec 18 plan scrubs the files first.
  - Public-repo minutes may still not apply while the account is locked (unverified).
- **Nov 29:** Actions starts also hit `startup_failure` with 0 jobs at one point (`internal/combined-densify-ipa-blocked.md`).

---

## 10. Concept gallery and art review

- **Gallery:** the private app `horse-concept-gallery` (private URL, not recorded here) is built from `concept-art-gallery/` (branch `cursor/concept-art-gallery`, merged in #7).
- **Viewing device:** the user views on a **Chromebook**, where chat and store image artifacts fail ("failed to load artifact"). The user said: "I need these immediately available as you generate them, without having to jump through hoops."
- **Current loop (Nov 12, preferences):**
  1. Write images to the Project store at `media/concept-art/` (or the assigned `media/` subfolder).
  2. **Paste absolute Context paths** such as `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/<file>.jpg`. These open on the Chromebook.
  3. When the gallery is updated, also paste the direct HTTPS image URLs plus the gallery home.
  4. Optionally, use Try Live on the art worker's desktop (`latest-review.html` on port 8765).
- **Publishing the gallery:**
  - Call publish-app **only when the user asks to rebublish.** Never ask the user to say "rebublish."
  - In chat, write "**rebublish**" (the user: "say rebublish instead of republish").
  - History: the user asked for automatic publishing ("publish automatically without me saying so" / "i said dont ask!"), but the platform requires a confirm card. That is why the Context-path loop exists.
- **Visibility:** **never make the gallery public**, and don't upload art to public image hosts.
- **Versions:**
  - Keep older concept sheets and add new versions alongside them ("keep the other pictures but add the new ones" / "but keep old photos").
  - **Show only the latest** unless told otherwise ("only show me the latest versions unless i tell u otherwise").
- **Acceptance:** whenever graphics are requested or created, **show them in chat for acceptance**. Prove visual changes with **full-frame before/after** images. Strip proofs, old shots and composition-only renders must be labeled honestly.
  - The coordinator labeled the Blender preview "not a Unity screenshot."
  - The user asked "How old are those ht shots?"
- **Honesty:** give honest percentage judgments against the concept ("Appreciate honest take").
- **Open item:** AHG-11 / B38, the Horse Tales concept mix, still awaits the user's OK.

---

## 11. Working rules for agents

### From the user's global rules (apply to every agent)

1. **Token budget quote before any work**, in the first response and before tools. It applies to new work and follow-ups.
   - Give input and output tokens **by phase**, with **cached tokens shown as a subset of input** and the **assumed cached share** stated.
   - Give the **per-million rates** used (illustrative: $3 per million uncached input, $0.30 per million cached, $15 per million output), an **illustrative USD cost and low-to-high range**, and a task-specific total.
   - **Never call it "Copilot credits."** No daily, weekly or monthly forecasts unless asked.
2. **End every answer with a confidence footnote**, for example "(confidence: 70% ± 10%)". Don't invent it; widen the ± when unsure.
3. **No repo-wide search or grep**; it has been very slow. Read specific files, or use `git show`, `git log --all` and `git rev-list`.
4. **PRs go to the `dev` branch unless noted.** Here there is no `dev`; PRs go to `ongoing`, which merges to `main`.
5. **Propose alternatives before implementing** when there's a real choice. Propose commits and PRs when changes need merging.
6. **Be conservative with tokens**, but comprehensive: don't skip steps that cause rework.
7. **On Auto, never use Grok models.**
8. Be accurate and objective. Correct wrong assumptions. Don't do unnecessary double-checks. Use **American English**.

### Project process rules (preferences.md and backlog)

9. **Track every request:** log every new ask and bug **immediately** in `docs/request-backlog.md` **plus a tracked task**, and update rows as work progresses and completes.
   - "DO NOT LOSE TRACK."
   - "new ASKS PLUS as things are worked/completed."
   - Never drop open items when priority shifts.
   - Fill in the source, with agent links.
   - If two messages might be the same request, keep both with a cross-reference.
10. **Re-read the backlog and `game-design-42.md` every turn.** Stick to your assigned IDs, and show which agent owns each row. No vignette-only tunnel vision.
11. **No idle workers while backlog items are open** ("instruction: no idle as long as backlog items are open"; violated repeatedly and reaffirmed loudly).
    - Merges, CI, stand-downs and "workers quit" never pause work.
    - Never wait for a kick. Don't spin needlessly either ("Opening seq claims no work to do and is just needlessly spinning").
    - The coordinator ran a 10-minute liveness timer, which is now off.
12. **"No idle" does not mean constant commits.** Push only on batch boundaries (250+ tips for densify).
13. **Show graphics for acceptance** in chat (section 10).
14. **Don't re-ask decisions already made**, such as splitting the backlog across workers by track: "I just told you to" / "stop asking me again." Report what changed in the game, not which agents ran: "What are we actually progressing on, though? Telling me the agents doesn't help."
15. **"Stop" and "Pause everything" mean everything:** workers, loops and timers. Resume only on "Resume all" or an explicit request.
16. **Keep secrets out of chat.** Never ask the user to paste a secret into chat, and never print values. Agents can't invent provider passwords.
17. **No web publish** of `horse-3d-play` unless the user asks again.
18. **Prefer one worker per track.** There are four densify tracks (realism #42, world map/mer #43, opening #44, HT art #45), plus CI/IPA, accounts, Unity and repo ops. Don't fight another stream's exclusive files.
19. **Workers report to the coordinator**, and only the coordinator edits `preferences.md`, the backlog and tracker status. Write longer outputs to files in the Project store (`docs/` for user-facing documents, `internal/` for evidence).
20. **No Mac:** be meticulous about API and symbol correctness before any CI push.

---

## 12. Current state, open work and blockers (as of Dec 18, about 7:30 PM CST)

- **Everything stopped Nov 29 at 9:46 PM.** The user said "Stop." The coordinator:
  - stopped the opening, HT art match and Unity workers;
  - killed all four densify loops: HT realism (#42 worker `bc-4bf980ce-…`, tip about 378,916), world map (#43 worker `bc-7b897bf7-…`, about 132,500 soft tips), opening polish and HT art match;
  - turned off the 10-minute auto-kick timer.
  - Nothing restarts unless the user says so. These densify streams are paused, not canceled. They may become obsolete under Unity.
- **Unity Milestone 1:** [PR #50](https://github.com/mwtorq/ari_horse_game/pull/50), branch `cursor/unity-m1-ranch-ea5a`, now rewritten.
  - Pushed: the URP project, the generated scene, `unity-ios.yml` and the native-CI guard.
  - **Not pushed:** the v2 look fixes, committed locally with `[skip ci]` on the stopped worker's VM (`bc-4f4f2ee5-68ef-5264-b35b-4b58ac37ea5a`). Retrieve them before that VM is gone, or redo them from `media/unity-m1/blender-preview-v2.png` and the six-fix list in section 6.
  - The history rewrite means that commit must be rebased onto the new tip `73cffabbd4`.
  - Next: one push, then a real Unity screenshot and IPA, then the user's 70% go/no-go judgment.
- **IPA blocked on GitHub billing:** the Unity macOS job can't start until billing is fixed or the repo goes public and Actions minutes become free.
  - The Sleipner horse must also reach CI privately (artifact or secret) after the scrub, or the build will lack the horse.
- **Public repo hardening:** in progress ([Public repo hardening]([Cursor link removed])). The repo is still **private**. Watch for `internal/public-repo-audit.md` and a possible PR-ref stop (section 8).
- **Open PRs** (as of Dec 18):

| PR | Branch → base | Note |
|---|---|---|
| [#50](https://github.com/mwtorq/ari_horse_game/pull/50) | `cursor/unity-m1-ranch-ea5a` → `main` | Unity M1; current direction. **Merged Dec 19**; follow-up look pass is #52 → `ongoing` |
| [#49](https://github.com/mwtorq/ari_horse_game/pull/49) | `cursor/ranch-soft-stream-100-5cd5` → `cursor/combined-densify-ipa-now` | SceneKit ranch densify to 100% |
| [#48](https://github.com/mwtorq/ari_horse_game/pull/48) | `cursor/ranch-washer-soft-ready-5cd5` → combined | SceneKit fix |
| [#47](https://github.com/mwtorq/ari_horse_game/pull/47) | `cursor/ranch-buildworld-freeze-5cd5` → combined | SceneKit launch-freeze fix |
| [#46](https://github.com/mwtorq/ari_horse_game/pull/46) | `cursor/combined-densify-ipa-now` → `main` | WIP integration; "do not merge" |
| [#45](https://github.com/mwtorq/ari_horse_game/pull/45) | `cursor/ht-art-match-1982` → `main` | HT art match densify |
| [#44](https://github.com/mwtorq/ari_horse_game/pull/44) | `cursor/ios-opening-polish-7e28` → `main` | Opening polish (B10) |
| [#43](https://github.com/mwtorq/ari_horse_game/pull/43) | `cursor/world-map-mer-densify-26a6` → `main` | World map/mer densify (B106–B112) |
| [#42](https://github.com/mwtorq/ari_horse_game/pull/42) | `cursor/ht-densify-continue-74b3` → `main` | HT realism densify; B11 Dutch doors |

  The repo also carries unmerged branches with no PR: `cursor/opening-densify-wiring`, `cursor/worldmap-3d-densify`, `cursor/worldmap-ranch-opening-fix-5cd5` and `cursor/rebundle-ht-materials-5cd5`.
- **Decisions waiting on the user:**
  - Judge the real Unity screenshot against the 70% bar.
  - Fix GitHub billing, or confirm public-repo minutes.
  - Approve any asset purchases (the AnimalDev rider at $44.99, Malbers, environment packs).
  - Decide the fate of the SceneKit PRs #42–#49 if Unity passes.
  - OK the AHG-11 Horse Tales mix (B38).
- **Backlog items still open or awaiting confirmation:**
  - **Realism and visual items:** B9 realism/immersive 3D, B11 hinged gates, B12 horse and rider realism, B13 vast world, B14/B15 bans, B16 dual context.
  - **IPA and CI items:**
    - B17 SideStore IPA always downloadable
    - B113 combined IPA
    - B114/B115 the minutes rules
    - B116 backlog upkeep
    - B117 SideStore only
    - B118 data files
    - B119 a judgeable IPA
    - B120 densify in the opening and world map
    - B121 simulator screenshots
  - **World and opening items:** B106–B112 world and mer, B10 opening polish.
  - **Awaiting confirmation:** B1 seven gaits, B2 wash-room barn door, B3 girl hair, B18 main CI.
  - The backlog's own status text predates the Unity move and the "Stop." Update it rather than trusting it.
- **Accounts (B7/B8):** `accounts-api` merged (#32). It is live privately (URL not recorded here) with Gmail SMTP. The iOS login UI is not built (P3); the Unity port does it first.

---

## Appendix A. Key user prompts (verbatim, chronological)

**Kickoff, Nov 10, 5:32 PM**
> We will be building an iOS game in this project. Store the code in the ari_horse_game repo. Use main as the default branch; use ongoing as the working branch. All PR should be committed to ongoing to be merged to main. Look at dog_show_results_app and the GItHub Action for building iOS IPA, and reproduce that in this repo for building this game. The game bundleID should be com.timberwilde.horse_game. Ask any further questions necessary to get this started; otherwise, further requests will be entered to begin development work.

**Answers, Nov 10, 5:34–5:35 PM**
> 1. unsure. It will be a highly interactive, highly graphical, custom-build type game. Choose the appropriate engine. 2. Horse Game will be the display name for now; this will change. 3. No floor.
> 4. same team/etc. 5. ride/care/show/race - all of the above, plus quests

**Character and horse, Nov 10, 7:51 PM** (options list in section 2)
> the game is a game where you start by designing a character male or female. choose from a few shirts, pants, shoes, hair, skin then you design a horse. the beginning horse is a morgan. choose the color of the horse from a few colors like tan, brown, bay, black. you choose a name for you and your horse. graphics are realistic but also a little tiny bit cartoony.

**Tack, Nov 10, 7:54 PM**
> also be able to choose tack in the beginning western or english but once u collect more kinds and patterns of tack u can use either western or english

**Opening, Nov 10, 8:02 PM:** see section 3.

**Chromebook viewing, Nov 10, 9:21 PM**
> this constantly having to ask you to publish/republish/etc. is not feasible. I need a way to just look at the images immediately, on a Chromebook.

**Web 3D start, Nov 25, 10:23 PM to 11:08 PM**
> make the 3d game now available for me to play here. Make with proper game physics
> this needs to be a fully emersive game. take your time and build something that can be deeply explored and is a game that is highly detailed in its graphics and capabilities. fully realistic 3d game with proper physics

**Ride controls, Nov 25, 11:19 PM and 11:25 PM** (supersede the 10:43 PM canter-lead scheme)
> make it so the left and right arrow keys steer and the up key makes you go up a gait every time its pressed. halt-walk walk-trot trot-canter. the down key takes you down a gait. canter-trot trot-walk walk-halt
> do not use cusor to move horse only to look around. make the canter look like a canter. make space jump

**Graphics rewrite mandate, Nov 26, 3:22 PM**
> The gaits are now not working. You currently cannot trot/canter/gallop normally. The dressage gaits do not allow canter so do not allow pirouette. Also, instructed several times to overhaul the graphics. The graphics have not been changed in any significant way. You need to do a thorough analysis of how to upgrade the graphics as I've instructed. I expect this to take a while as it should be a complete rewrite of the graphics engine of the game. Once analyzed, implement a complete redesign of the graphics so that are not as blocky, not so Minecraft like, and more smoothed out and natural/realistic. Do it right this time. Take your time. Spawn subagents to parallelize the work. Oversee the work as coordinator and bring the work of the subagents together for review and auditing to ensure we are REWORKING THE GRAPHICS TO MATCH EXPECATIONS.

**iOS pivot, Nov 26, 6:27–6:36 PM**
> We need to rethink how this game is distributed. The browser-based graphics performance is suffering from serious lag. We need to go back to the original plan - build this game for iOS and distribute on iPhone and iPad. Recompile the entire app for iOS distribution. Use the existing iOS build workflow in the GH repo - build for both sidestore and app store. This should help with lag performance and also help dramatically change the type of graphics available to use. Overhaul the entire app for iOS.
> When distinct requests/bugs/etc. come in, track them all centrally so you don't lose track of what has been instructed. We will continue to tell you one-off bugs that need to be fixed one by one - DO NOT LOSE TRACK.
> need the FULL GAME
> 100% all functionality must be ported to iOS

**Accounts, Nov 26, 6:59 PM and 7:01 PM**
> begin researching how we can have centrally-managed logins/profiles/accounts for the app. Right now the profiles are machine-specific (was browser, will be iOS device-specific). We need a central db. Add a backlog item and begin working on this in an agent.
> with the profile db, implement a secure login creation/email validation/MFA method

**iOS graphics bar, Nov 26, 8:30 PM to Nov 27, 9:59 AM**
> at a bare minimum, we need graphics equivalent to the browser version. We really need graphics like the reference points, though - make use of the iOS graphical engine.
> iOS graphics are unacceptable. Complete letdown. Not any better than they were before. The graphics engine for iOS needs to be completely overhauled to match the original storyboards and the referenced games - implement this correctly this time, and take your time doing it so it is lush and REALISTIC.

**Backlog completeness, Nov 27, 4:10 PM**
> Request-backlog is incomplete. Must include every single addition/bug fix sent to this orchestrator or any subagent

**World map, Nov 27, 5:59 PM**
> Use the attached as a guide for the game world map. Not quite to scale as the town should be nicely sized to include all shops and not have everything on top of each other. Do not have the words on the map.
> - Make racetrack bigger and work better - more smooth
> - You can buy scuba gear (for underwater) at Mark's equipment shop
> - You can tame special mer-horses - only tamable underwater. You have to feed them special food like kelp to earn their trust and keep them healthy.
> - Beaches run all around the edges - except the big city
> - At the treat shop, once you have a mer-horse, treats for them appear (not just unlock - they aren't visible before) like kelp.
> - Cave is a secret passageway to the underwater city
> - Everyone underwater are mermaids and mermen, and mer-horses. Mer-horses look like a mix of a horse, a unicorn, and a mermaid

**No idle, Nov 27–28**
> YOU HAD INSTRUCTION - NO IDLE WITH OPEN BACKLOG ITEMS
> Why would you stop the backlog?? That was no idle.
> THE INSTRUCTION IS NO IDLE AS LONG AS THERE ARE BACKLOG ITEMS

**Commit batching, Nov 28**
> Why SO MANY commits? / Batch / No idle does not mean constant commits / 100+ / Commit at 250+

**IPA and minutes, Nov 29, 10:04–11:40 AM**
> Need an ipa compile to review functionality / All 4 / Compile using gh workflow then pull down ipa
> One single ipa build bringing it all together
> STOP WASTING GH TOKENS Build a single complete, updated ipa. That's what I asked for.
> Let me be very clear since you're being stupid. Build one single ipa from all the latest code. Once that ipa build is in flight, resume ALL development work.
> Work. No ipa pushes. Very simple.
> new ASKS PLUS as things are worked/completed
> Sidestorr onlu

**Judgeable IPA and bundle ID, Nov 29, 12:21–12:40 PM**
> Ipa needs to be judgeable / I'm expecting a lot from the next copy I look at
> Bundle id should now be com.timberwilde.ahorsechapter

**Rejection leading to the engine move, Nov 29, 4:36 PM and 5:51 PM**
> Horse and rider is terrible and 0% to expectations
> Build 1289 screen shots are horrible. 0% of expectations.

**Stop, Nov 29, 9:46 PM**
> Stop

**Public repo, Dec 18, 6:55 PM**
> set GitHub repo to public but secure the branches to require me to approve all PR

**This handoff, Dec 18, 7:07 PM**
> extract a markdown file with all instructions/prompts for how we are building this game EVERYTHING so it can be handed off

### Structured answers the user gave

| When | Question | Answer |
|---|---|---|
| Nov 29, 11:45 AM | Fix for the IPA build, densify meanwhile, and cancel #1257 | `data-files`, `continue`, `yes` |
| Nov 29, 12:25–12:26 PM | Preview before install; next IPA scope | `no-preview`; `wait-wire` (wire densify into the opening and a 3D world map first). The user then asked for GitHub Mac simulator screenshots anyway. |
| Nov 29, 4:59 PM | Horse and rider source and style | Skipped. The shortlist was run, then "Those images look good," which led to the Sleipner horse plus the free stand-in rider. |
| Nov 29, 5:52 PM | Approach; reference | `engine`; `concept` |
| Nov 29, 5:58 PM | Engine, budget, densify | `unity`, `free`, `keep` |
| Dec 18, 6:56 PM | Sleipner handling; main protection | `scrub`; `ruleset` |

## Appendix B. Worker kickoff prompts that define the process (verbatim excerpts)

**IPA CI setup (Nov 10; AHG-1).** The bundle ID was later superseded.
> Set up the ari_horse_game iOS repo for this Project. Goals: 1. Confirm `main` exists and is the default branch. Create `ongoing` from `main` if missing; all future feature PRs target `ongoing`, and `ongoing` merges to `main`. 2. Inspect https://github.com/mwtorq/dog_show_results_app … for its GitHub Action that builds an iOS IPA. Reproduce that Action pattern in ari_horse_game, adapted for this game. 3. Bundle ID must be `com.timberwilde.horse_game`. … Return: PR URL, what workflow/files you added, signing/secrets the Action expects (names only), and any blockers …

**Horse Tales art style (Nov 12; AHG-10)**
> Restyle horse game concept art to match the user's reference photo (Horse Tales: Emerald Valley Ranch cover style). … Style target: bright painterly stylized-3D horse game look — soft lighting, no harsh black outlines, vibrant saturated greens/sky blues, soft cool shadows, simplified clean textures, graceful slightly stylized horse anatomy, semi-cartoon humans with expressive features, chunky charming environment assets. NOT Schleich toy flat, NOT photoreal, NOT generic AI sludge. … call publish-app is NOT your job — coordinator does that. Reply with absolute Project-store paths of new images + commit SHA + HTTPS filenames …

**Playable 3D horse game (Nov 25; AHG-12).** Superseded by the iOS pivot.
> Build a browser-playable 3D horse riding game … with **proper game physics** (real rigid-body / character controller physics, not fake tween motion). … Web (Three.js + Rapier or Cannon-es) … Do not rebublish the concept gallery. Do not ask the user questions—ship the playable build.

**iOS immersive 3D (Nov 26)**
> [The user]: Game needs to be 3D, fully immersive, realistic iOS graphics. Prior SpriteKit 2D/atlas churn on #35 was rejected as garbage. Pivot HorseGame to immersive 3D on iOS (SceneKit/Metal or RealityKit as fits existing repo + CI). Match/exceed browser Three.js immersion; Horse Tales / Ride and Rescue proportions, ranch neutrals not pink. … Capture real 3D screenshots to `/cursor/stores/…/media/`. No web publish. Re-read preferences + request-backlog.

The bracketed text replaces the old nickname.

**Backlog rebuild (Nov 27)**
> Rebuild the COMPLETE request backlog … must include EVERY addition, bug fix, graphics complaint, feature, and requirement … sent to this Project orchestrator OR any child/subagent/worker — not a summary of recent ones. … Keep stable IDs (B1, B2, …) … Explicitly note items [the user] repeated (gates hinged, no Minecraft, no pond-green ground, vast world not vignette, SideStore, etc.) so none are lost. Prefer completeness over brevity. If uncertain whether two messages are the same request, keep both with a cross-ref rather than merging away detail.

**World map densify (Nov 28; AHG-49)**
> HARD BATCH RULE (user mandate, non-negotiable): Accumulate ≥250 tip edits locally before EVERY commit+push. Never push 30/50/100 tip batches. One commit + one push per ≥250 tips, then self-chain the next ≥250 batch (NO IDLE). Every status report must say "BATCH_SIZE=250+" with tip count and SHA. … Preserve WORLD_HALF=3600, town r:64 … No IPA builds, no PR body rewrites, do not gate on CI …

**Densify wiring under no-Mac rules (Nov 29)**
> Rules: create branch cursor/opening-densify-wiring from your base. Every commit message must include [skip ci]. Never trigger GitHub Actions, and open no PR. No Mac is available, so be meticulous: check every symbol you use exists …, and match the Swift and SceneKit APIs exactly. Push only [skip ci] commits to your branch. … Report only when done or blocked.

**Horse and rider shortlist (Nov 29)**
> The user says the in-game horse and rider are "terrible and 0% to expectations". … Task: produce a shortlist ONLY. Do not integrate, push or open a PR. 1. Find 4–6 horse and rider candidates: free CC0/CC-BY first, plus 2 paid options … rigged horse with at least walk/trot/canter/idle … convertible to USDZ … iOS-friendly poly/texture budget (≤100k tris each, textures ≤4096). 2. Download the free ones and render each with Blender … 4. Read every render yourself before reporting. … User rules: American English, conservative tokens, no repo-wide grep or search.

**Game engine migration (Nov 29)**
> … The user judged the current visuals "0% of expectations". The target look is the realistic concept art in the repo. The user chose to CONSIDER moving to a game engine. Produce an assessment only: no code changes, no pushes, no CI runs. Constraints: there is no Mac, and GitHub Actions macOS runners are the only build machines. Distribution is an unsigned IPA through SideStore (bundle ID com.timberwilde.ahorsechapter), with TestFlight/App Store optional later. Keep Actions minutes low. … Compare Unity 6, Unreal Engine 5, Godot 4, and a stay-native option … Give a ranked recommendation and a phased plan … Include token estimates per phase (input/output, about a 70% cached share, illustrative $3 per 1M input, $0.30 per 1M cached, $15 per 1M output).

**Build Unity Milestone 1 (coordinator to `bc-4f4f2ee5`, Nov 29, 5:59 PM)**
> The user approved Unity 6 for Milestone 1 with FREE assets only (CC0/free asset-store/Poly Haven). The densify loops keep running, so leave the Swift app untouched. 1) Start right away with the user secrets in parallel. Work out the exact game-ci activation flow for Unity Personal as of today … Report the precise steps and secret names the user must add, in plain language, as early as you have them. 2) Work on a new branch from main with a `unity/` folder: a URP mobile project and a ranch scene matching `04a-farm-fifteen-years-ago.jpg`. Include terrain, instanced grass, fences, a barn and trees from free sources with licenses recorded, plus the Sleipner horse with tack and idle/walk … (honor its license: no standalone redistribution, and add the notice). Add a fixed camera and color grading. 3) CI: a Linux game-ci export job plus a macOS unsigned-archive job producing the SideStore IPA (bundle ID com.timberwilde.ahorsechapter), and a simulator or editor screenshot of the ranch. Trigger only on paths under unity/** or by manual dispatch, and use [skip ci] until ready. Keep it to ONE run in flight, and do a pre-push audit each time … 4) Before reporting, inspect the screenshot side by side with the concept art yourself. Save both to …/media/unity-m1/. Report the PR, the run, the IPA size and the images.

**Unity follow-ups (Nov 29)**
> Approved: change build-ios-ipa.yml so it doesn't run for this Unity PR. Note that for pull_request events, paths-ignore is evaluated against the whole PR diff … A job-level `if` that skips when github.head_ref starts with 'cursor/unity-' (or similar) is safer. … put that change and the retry trigger in a single push.
> If activation fails, report the exact error and don't push again.
> Approved: apply all six fixes you proposed … Iterate with the local Blender preview until it reads close to the concept. Don't push. Commit locally with [skip ci]. Save the best preview as …/media/unity-m1/blender-preview-v2.png plus a side-by-side with the concept, then report with an honest percentage. The user is resolving GitHub billing; the CI push waits for my go.

**Stop (coordinator to each worker, Nov 29, 9:47 PM)**
> The user said Stop. Kill loop PID … and any child processes, don't restart, don't push. Reply with one line confirming it's stopped.

**Public repo hardening (Dec 18, 6:56 PM)**
> The user approved making it public after scrubbing licensed files, plus a protection ruleset. … Rules: use git commands (git log --all, git rev-list --objects --all) rather than slow repo-wide grep/search; American English; never print secret values. Steps: 1. Audit every branch, tag and past commit for files that can't be public … 2. Back up every file you'll remove to …/internal/licensed-assets-backup/ … 3. Check whether any GitHub PR ref (refs/pull/N/head, including closed/merged PRs) contains those files. … If any do, STOP before step 6 and report the options (GitHub Support purge, or a fresh public repo from cleaned history). 4. Temporarily disable the repo's Actions workflows … Rewrite history with git filter-repo … Keep the Unity branch buildable … 5. Protection, via gh api: On `main`: a ruleset requiring a pull request for every change (0 required approvals …), blocking force-push and deletion, with only the repo admin able to bypass/merge. On `ongoing`: block force-push and deletion only … Set fork PR workflows to require approval for all external contributors, and make the default GITHUB_TOKEN read-only. 6. If step 3 is clear: `gh repo edit --visibility public --accept-visibility-change-consequences`. If the token lacks admin rights for any step, don't work around it. Write exact GitHub UI click steps for the user instead.

---

## Gaps and uncertainties

- `docs/project-context*` doesn't exist in the store, so nothing came from it.
- Whether GitHub billing was fixed after Nov 29 isn't in the transcript.
- The Unity v2 look commit exists only on a stopped worker VM. It hasn't been verified as recoverable.
- `internal/public-repo-audit.md` isn't written yet, so the final scrub results, the ruleset state and the public status are unknown. SHAs are changing.
- The App Store profile and the `main` README still use the old bundle ID. Whether B117's App Store guard fix landed on any branch is unverified.
- There are 10 queued tracker tasks I couldn't list by key; the tracker view only shows tasks linked to this worker.
