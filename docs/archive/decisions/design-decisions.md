<!-- Weekly copy of docs/design-decisions.md on the ongoing branch, Jan 2, 2027, 5:08 AM Central. Edit the original, not this. -->

# A Horse Chapter: design decisions record

Every design decision made for **A Horse Chapter**, from the first Cursor-era prompt (Nov 10, 2026) to now, grouped by area.
Each line gives the date, the decision and, where it helps, the user's own words and the backlog ID (B-number in [`request-backlog.md`](request-backlog.md)).

- **Times** are America/Chicago (CST).
  Dates before Dec 18, 2026 come from the old Cursor project, through [`build-handoff.md`](build-handoff.md), [`preferences.md`](preferences.md), [`game-design-42.md`](game-design-42.md) and [`world-map-guide.md`](world-map-guide.md).
- **Status** at the end of a line comes from the backlog rows it names: *planned*, *in progress*, *built, awaiting your check* (merged, not yet confirmed by you on a device) or *confirmed by you*.
  Lines with no backlog ID carry no status.
- **Superseded** decisions are kept and marked ~~struck through~~ with what replaced them.
  The newest decision wins.
- **"Thread's reading"** marks a choice a build thread made to fill a gap the user left open.
  The user can overrule it at any time.
- **Upkeep:** every thread adds each new user decision here, in the same PR as the work (rule in [`CLAUDE.md`](../CLAUDE.md)).
  A new decision that replaces an old one strikes the old line and points to the new one.
  The same record is published as a page for the user.

Last updated: Dec 23, 2026, 3:10 PM CST (backlog through B661).

## Contents

1. [Product and scope](#1-product-and-scope)
2. [Names](#2-names)
3. [Platform, engine and distribution](#3-platform-engine-and-distribution)
4. [Art direction and look](#4-art-direction-and-look)
5. [World map and places](#5-world-map-and-places)
6. [Ranch, barn and house](#6-ranch-barn-and-house)
7. [Horses: models, breeds and looks](#7-horses-models-breeds-and-looks)
8. [Riding, controls and screen layout](#8-riding-controls-and-screen-layout)
9. [Horse care and needs](#9-horse-care-and-needs)
10. [Taming, buying, selling, breeding and training](#10-taming-buying-selling-breeding-and-training)
11. [Shows, championships and prizes](#11-shows-championships-and-prizes)
12. [Economy, shops and goods](#12-economy-shops-and-goods)
13. [Rider, character creator and clothes](#13-rider-character-creator-and-clothes)
14. [Townsfolk and people](#14-townsfolk-and-people)
15. [Opening story](#15-opening-story)
16. [Time, seasons, sleep and staying out](#16-time-seasons-sleep-and-staying-out)
17. [Sound](#17-sound)
18. [Camera](#18-camera)
19. [Device memory and performance](#19-device-memory-and-performance)
20. [Profiles, saves and accounts](#20-profiles-saves-and-accounts)
21. [Builds, CI and repository](#21-builds-ci-and-repository)
22. [Assets, licenses and secrets](#22-assets-licenses-and-secrets)
23. [How the user wants the work run](#23-how-the-user-wants-the-work-run)
24. [Decisions still open](#24-decisions-still-open)

---

## 1. Product and scope

- **Nov 10:** a native iOS game, "highly interactive, highly graphical, custom-build."
  Core fantasy: "ride/care/show/race - all of the above, plus quests."
- **Nov 11:** gameplay is character and horse driven.
- **Nov 26:** the canonical scope is the 42-point design ([`game-design-42.md`](game-design-42.md)) plus the request backlog.
  Both are mandatory context for every revision; no vignette-only work (Nov 27: "Must keep that entire checklist in mind...
  And the request-backlog!").
- **Nov 26:** **100% feature parity**, never a cut-down demo ("need the FULL GAME", "100% all functionality must be ported to iOS").
- **Nov 26 (B82):** no apartments in town, overriding design point 24.
  _(Status: confirmed by you)_
- **Nov 26 (B59, B87):** players start at level 1; no auto-start at level 3, and level 3 doesn't need every quest done.
  _(Status: confirmed by you)_
- **Nov 26 (B4):** the town is open from level 1; every place can be visited; fast travel only after a place is found.
  _(Status: confirmed by you)_
- **Nov 26 (B86):** the "find junk" requirement is 4 items.
  _(Status: confirmed by you)_
- ~~**Design point 21:** up to 50 levels.~~ Levels are unlimited since Dec 25 (B1617).
- **Dec 18, 8:22 PM:** gameplay first (walk the ranch, care loop, riding) before accounts and saves in the Unity port order (B127).
  _(Status: standing rule)_
- **Dec 19, 8:31 AM (B190):** the inherited farm starts run down and the player repairs it.
  _(Status: built, awaiting your check)_
- **Dec 22, 3:57 PM:** "this is still in alpha testing, so ALL features should be in ALL versions."
  No preview-only or branch-only features.
- **Dec 22, 8:15 PM:** "do everything I've asked" and "no, proceed": build every open ask without pausing.
- **Dec 23, 12:41 PM:** an Android copy of the game with exact iOS parity, kept at 100% parity going forward (threads start at 2:40 PM CST Dec 23).
- **Dec 25, 11:55 PM (B1617):** "Previously we said game levels up to 50.
  Make this unlimited."
  Levels never run out; each costs 50 XP more than the last.
  Replaces "Design point 21: up to 50 levels".
  _(Status: built, awaiting your check)_

## 2. Names

- ~~**Nov 10:** display name "Horse Game" "for now; this will change."~~ Replaced Dec 19.
- **Nov 26:** working title "A Horse Chapter"; default farm name **Emerald Pasture**, shown on the profile.
- **Dec 19, 9:02 AM:** the game and app are **A Horse Chapter** everywhere: app name, title screen, docs, README and replies ("All references should be A Horse Chapter").
- **Nov 27:** never address the user by a name and never ask for one ("Don't worry about my name").
  "the user" in old docs is a retired nickname.
- **Nov 26 (B44):** never say "Barbie Closet."
  Say "Ride and Rescue proportions plus ranch neutrals."
  _(Status: confirmed by you)_
- **Nov 11:** say "rebublish" (not "republish") when talking about the concept gallery.
- Never call usage estimates "Copilot credits."
- **Dec 26, 3:14 PM:** "stop using British terms - use American terms. ex.
  "lift" instead of elevator" (B1733).
  Every word the player sees, every sign and every doc uses the American term, such as elevator and never lift.
  This is a standing rule for all new text.
- **Dec 27, 1:04 AM:** players can name and rename their profile, their horses, tamed wild horses and their ranch: "Fix all", "Also to rename your ranch" (B1774).
- **Dec 29, 2:37 PM:** "Proper apostrophes": a name ending in s takes only an apostrophe ("Alexis’ Farm"), and game text and signs use the curly ’ (B1925).

## 3. Platform, engine and distribution

- ~~**Nov 10:** SpriteKit + Swift, chosen by the coordinator.~~ Rejected Nov 26 ("I TOLD YOU 3D FROM THE BEGINNING").
- ~~**Nov 25:** browser 3D game (Three.js + Rapier), private app.~~ Dropped Nov 26 for lag; kept only as a parity reference.
  **Never publish the web build** unless the user asks again (B41).
- **Nov 26:** back to native iOS for iPhone and iPad, "build for both sidestore and app store"; immersive 3D required.
- ~~**Nov 26-29:** SceneKit/Metal immersive 3D.~~ About 26 visual passes rejected ("0% of expectations"); replaced Nov 29.
- **Nov 29, 5:58 PM:** move to a game engine: **Unity 6.3 LTS (`6000.3.29f1`) with URP**, free assets only for the test.
  Kill criteria: if license activation can't be automated, or the user judges the look below about 70%, fall back to **Godot 4**.
  Unreal ruled out (needs a Mac).
- **Nov 29 (Unity port order):** accounts/saves, ranch care loop, horse/rider and tack, opening, world map and travel, densify importer, release hardening; then retire the Swift app.
  Changed Dec 18: gameplay first.
- **Dec 2026:** the Swift/SceneKit app in `HorseGame/` stays the shipping app until Unity passes the user's 70% judgment; the Swift workflow runs only by hand (B125).
  _(Status: confirmed by you)_
- **No Mac:** GitHub-hosted macOS runners are the only Apple build machines; check every API and symbol before a CI push.
- ~~**Nov 10:** bundle ID `com.timberwilde.horse_game`.~~ Invalid underscore; replaced Nov 29.
- **Nov 29, 12:39 PM:** bundle ID **`com.timberwilde.ahorsechapter`** for new work.
- **Nov 10:** no minimum iOS version from the product side; pick a practical modern target.
- ~~**Nov 11:** SideStore IPA builds on every push.~~ Replaced Nov 29.
- **Nov 29 (B117):** packaging runs build the **SideStore unsigned IPA only**; don't run the App Store job unless asked.
  _(Status: standing rule)_
- **Nov 29 (B119):** every IPA handed over must be judgeable and carry the latest work from every stream.
  _(Status: standing rule)_
- **Dec 19 (B133):** the newest dev IPA is always at the `unity-dev-latest` release; feature-branch builds go to `unity-dev-preview`.
  _(Status: confirmed by you)_
- **Dec 19 (B211):** each full build writes release notes into the GitHub release.
  _(Status: built, awaiting your check)_
- **Dec 19:** no run ID label inside the game itself.
- **Dec 19:** app icon option C: the paint horse on blue, no tack (B164, B165); eye fixed through three rounds, v3 accepted ("Horse icon looks better", B200).
  _(Status: built, awaiting your check)_
- **Dec 22, 3:57 PM:** every feature goes into `ongoing` and every download.
- **Dec 23, 12:41 PM:** Android copy with exact parity (section 1).
- **Dec 23, 2:41 PM (B660):** the Android copy is built from the same Unity project as the iPhone and iPad game (one code base, one generated scene, the same settings), as an APK to install by hand, package name `com.timberwilde.ahorsechapter`, never published to a store.
  *Thread's reading of "an exact representation of the iOS version".*
  _(Status: built, awaiting your check)_
- **Dec 23, 2:41 PM (B661):** from now on every feature, fix, look and save ships on iOS and Android in the same PR; platform-only code needs its match for the other platform.
  Rule in `CLAUDE.md`.
  _(Status: built, awaiting your check)_
- **Dec 23 (B660, thread's choice):** the APK is signed with one key that is the same in every build (derived in CI from the Unity license secret, stored nowhere), so a new APK installs over the old one and keeps its saves.
  The APK sits beside the IPA on `unity-dev-latest` as `AHorseChapter-dev.apk`.
  _(Status: built, awaiting your check)_
- **Dec 26, 11:47 AM:** a Windows PC version, from the same Unity project as iPhone, iPad and Android: "question: could we add a port to pc?", then "start it!"
  (B1701).
- **Dec 26, 1:53 PM:** "on Windows, arrow keys for movement!": on a Windows PC, the arrow keys move you (B1719).
- **Dec 26, 3:18 PM:** "show latest Windows download at top of builds page, too" (B1734).
- **Dec 27, 4:24 PM:** "yes" to a separate test build with Xcode 27 and the iOS 27 and iPadOS 27 SDK ("reqd apr 2027"); ~~the normal downloads stay on Xcode 26.3 until the test is judged~~ (replaced Dec 27, 5:42 PM: the normal builds move to Xcode 27, B1798).
- **Dec 27, 5:42 PM:** "yes, move to 27 now": the normal iPhone and iPad builds use Xcode 27 and the iOS 27 and iPadOS 27 SDK; this replaces staying on Xcode 26.3 (B1798).
- **Dec 27, 5:42 PM:** on an iPad set to Windowed Apps, iPadOS 27 opens the game in a window, and three test builds found no setting in the game that changes that; with Full Screen Apps, "now the ipad app opens full".
  The game refits its picture when its window changes size (B1798).
- **Dec 27, 5:51 PM:** "add brief instructions to the ipad for parents artifact on how to adjust from windowed mode to full screen": the parents' iPad setup page says to choose Full Screen Apps under Settings > Multitasking & Gestures, then close and reopen the game (B1787, B1798).
- **Dec 27, 6:26 PM:** the game gets its own privacy policy, modeled on another policy of the user's and published on its own Google Site, https://sites.google.com/view/a-horse-chapter-privacy-policy (B1803).
- **Dec 28, 10:51 AM (B1845):** "I want every build to go to Firebase, but do not want to email testers every time necessarily": every build is shared with a Firebase group that has only the user in it; testers get a build, and its email, only with the `notify testers` label (B1790).
- **Dec 28, 1:39 PM:** the game keeps supporting iOS 16; the minimum is not raised to iOS 17, and the harmless Xcode warning about it stays (B1851).
- **Dec 29, 12:14 PM:** the parents' setup guide says "iPad/iPhone" and speaks as "I", not "we", and points to the App Distribution bookmark for updates (B1898).

## 4. Art direction and look

### Evolution (newest last)

1. ~~**Nov 10:** "realistic but also a little tiny bit cartoony," then "a little less realistic."~~
2. ~~**Nov 10:** like Schleich Horse Club Adventures, then "too ai like," then "more realistic."~~
3. **Nov 12:** match the overall look of **Horse Tales: Emerald Valley Ranch** (bright soft light, no harsh outlines, saturated greens and sky blues, soft cool shadows, clean textures, graceful horses).
4. **Nov 25 (B32):** **Barbie Horse Adventures: Ride and Rescue** for body **proportions** only: connected parts, "not chunky"; ranch neutrals, not its pink theme.
5. **Nov 26 (B60):** a graphics upgrade must be a full rewrite with before/after proof; subtle polish fails ("GRAPHICS ARE NO DIFFERENT").
6. **Nov 27:** **REALISTIC is a hard ship gate** ("It hasn't been").
   Bare minimum is browser-build quality; target is lush realistic 3D matching the storyboards.
7. **Nov 27, 11:03 PM:** the accepted world-map render's look is the style for the **whole game**.
8. **Nov 29:** judge against "our realistic concept art in the repo"; Unity Milestone 1 target is the storyboard frame "farm fifteen years ago."
9. **Dec 21, 7:55 PM (B440):** "Need to test out overhauling graphics... more like Horse Tales Emerald Valley Ranch (Nintendo Switch) and Barbie Horse Ride and Rescue (iOS)...
   Horse/people shouldn't look just like those two games - just the overall graphics."
   Built as a **prototype behind a Style switch**, with the realism gate standing until the user decides.
   User: "Good idea."
10. **Dec 21 (B442):** "Keep working on the graphics overhaul" / "Reach 100%."
11. **Dec 22, 3:56 PM (B448):** the Style switch goes into **all downloads** ("Style: new / classic" on the three-dot list, new by default, remembered on the device).
12. **Dec 22, ~6 PM (B449):** "it just changes colors, it doesn't actually change the graphics" and "proceed": a real five-step overhaul (drawn shading, trees, grass, sky and water, textures).
    Base it on real screenshots of the two reference games, looked at only, never stored.
13. **Dec 23, 8:30 AM:** on the drawn-style stills: "Looks pretty good."
    Later: "The work is only 70ish% though": keep going.

### Standing bans and must-haves

- **Nov 26-27 (B14, B15, B92-B94):** never blocky, voxel or Minecraft-like; no cuboid hero props, prism grass or faceted ground; no bubbly blob trees, chibi props or KayKit/Roblox mannequins; no pond-green or wet-looking ground (dry matte turf).
  _(Status: confirmed by you)_
- **Nov 27 (B11):** stall gates are hinged, connected panels on posts.
  _(Status: built, awaiting your check)_
- **Nov 27 (B94):** the rider sits astride: no T-pose, standing or floating limbs.
  _(Status: confirmed by you)_
- **Nov 26 (B63):** natural horse eyes, not huge blue "Barbie" eyes, but slightly bigger than the tiny first version.
  _(Status: confirmed by you)_
- **Nov 26 (B58):** longer manes.
  _(Status: confirmed by you)_
- **Nov 12:** prefer the first Western/English tack concept set.
- **Dec 19 (B189, rule from the cause):** every terrain or ground texture must be RGBA with a low alpha, so iOS never turns the ground into a mirror (gray grass Dec 19; white fall and winter ground Dec 23, B435, B624).
  _(Status: built, awaiting your check)_
- **Dec 23, 11:30 AM:** white ground is fine only if it clearly reads as snow; the user said yes to real winter snow, which is in progress.
- **Dec 23, 1:16 PM:** "Winter snow" covers the new drawn Style too: winter ground is snow with soft drifts and blue shade, and grass tufts are frosted.
- **Dec 21 (B441):** painted textures must stay sharp and detailed ("too blurry", "still blurry"; drawn-from-flat ground "too basic/bland").
  _(Status: built, awaiting your check)_
- **Dec 22:** in the new style, horse and people models, textures and colors stay unchanged; only their light is softened (B445).
  _(Status: built, awaiting your check)_
- **Dec 23 (B990, B575):** rider faces and hands must look natural: no red strip behind parted lips, soft brown brows, slim real fingers ("Typical AI that can't get fingers right").
  _(Status: built, awaiting your check)_

### Review rules for art

- **Nov 11:** show every new graphic in chat for acceptance, with full-frame before/after images and honest percentage judgments; label previews honestly ("Blender preview, not a Unity screenshot").
- **Nov 12:** keep older concept sheets beside new ones; show only the latest unless told otherwise.
- **Nov 12:** the concept gallery stays private; republish ("rebublish") only when asked.
- **Dec 22:** "images don't help me assess turning": motion is judged on the device, not from stills.
- **Dec 24, 5:23 PM CST (B1190):** "Vary font and design of all shop and business signs", "Outside and inside signs": every shop and business sign has its own lettering and paint that suit its trade, outside and inside, and no two shops share a font and paint;
  this replaces Signika on shop signs (B700),
  while menus, buttons, HUD text and road, place and street signs stay in Signika.
- Dec 24, 7:22 PM CST (B1190, B1193): shop, business and landmark signs use only distinctive display fonts that suit each trade (western wood type, storefront, script, deco, enamel),
  never a plain, generic or typewriter-like face such as Courier (user: "fonts being used on signage are not good - should not be things like Courier, should be more unique fonts only");
  all stay free (SIL OFL or Apache 2.0).
- **Dec 24, 10:06 PM (B1432):** Asked whether city interiors should match each place's real budget instead of oak, brass and velvet, the user said "no": interiors keep the polished look.
- **Dec 24, 10:15 PM (B1434):** "make a rule for this" (clerks hovering in stone): nothing in the game floats, sinks into or clips through anything, and every person and animal stands on a floor or the ground.
- **Dec 30, 9:41 PM (B1984):** "Make it 85%" / "Move anything below 85% to at leaat 85% realism": every part of the game must read at least 85% for realism; anything below that is reworked.
- **Dec 31, 2026, 6:34 AM CST:** The 18 named townsfolk (Frank, Rosa, Gary and the rest) are rebuilt on the city people's photo-scanned models (Microsoft Rocketbox, free, MIT license),
  a different model for each person, keeping each one's name, role, place and hours;
  some clothes change with the models.
  The user picked "Rebuild them on city models" on the choice card, after the current models stopped near 80% against the 85% bar.
  The rider keeps its own model, since the character creator needs its options.
  (B1984)
- **Dec 31, 2026, 7:57 AM CST:** The rider stays the customizable figure of the character creator, and the merfolk keep their own models, even though both stop near 80% realism instead of the 85% bar;
  they are not replaced by ready-made photo-scanned characters, which have no separate hair, riding clothes, hats or tails.
  The user picked "Keep the customizable rider" on the choice card.
  (B1984)

## 5. World map and places

### Layout

- **Nov 27:** the user's sketch is the map guide ([`world-map-guide.md`](world-map-guide.md)); no words on the map.
  Compass: **desert SW, tundra SE, busy city NE, underwater city NW**.
- **Nov 27:** **mainland**, not an island ("it is a drive from New York City, after all").
- **Nov 27:** a **vast** world, made of interlocked pieces if needed; the town hub keeps its size ("the town is actually a good size").
- **Nov 27:** keep every element of the original map, every revision ("KEEP EVERYTHING"): town, your farm and house, 4 neighbor farms, normal forest, dark forest, dressage + jumping, barrel + racetrack, one cave, mine near the city, beaches except at the city, desert, tundra, city, underwater city.
- **Nov 27:** venues must not dwarf the town; the racetrack is grass, not desert sand; the desert is irregular dunes, not a circle; normal and dark forest look clearly different; some forest cover between farms, town and paths.
- **Nov 27:** one dressage arena, one jumping ring, one barrel pen, one racetrack (not two jumps).
- **Nov 27 (B107):** a bigger, smoother racetrack.
  _(Status: built, awaiting your check)_
- **Nov 27:** the cave must not dominate the overview; the farm sits farther from the cave.
- **Dec 18:** the secret cave sits in the **NW**, between the normal forest and the coast, right beside the underwater city.
- **Dec 19 (B151):** "the world map cannot give away that the hidden ocean world is there - it needs to be discovered": nothing shows from land, sea surface or any map until found through the cave.
  _(Status: built, awaiting your check)_
- **Dec 19 (B175):** landmarks were too spread out; town, show venues and beach moved closer to the ranch.
  _(Status: built, awaiting your check)_
- **Dec 19 (B196):** remove the walls around town.
  _(Status: built, awaiting your check)_
- **Dec 19 (B198):** the town should look less medieval; the American country town style was accepted ("Town looks better").
  _(Status: built, awaiting your check)_
- **Dec 20 (B342, B292):** beaches look like beaches, with real shallows, not forest that turns into water.
  _(Status: built, awaiting your check)_
- **Dec 20 (B343):** more caves, but only one leads to the underwater city.
  _(Status: built, awaiting your check)_
- ~~**Dec 20 (B345):** show caves on the map with names, without saying which leads to the sea city.~~ Replaced by B403.
- **Dec 21 (B400):** shops look like shops, not houses.
  _(Status: built, awaiting your check)_
- **Dec 21 (B401):** all show arenas sit together like a show grounds (now east of town).
  _(Status: built, awaiting your check)_
- **Dec 22 (B403):** the map shows landmarks (such as the arenas) as unnamed markers from the start, "to encourage exploring"; names and travel only once found.
  _(Status: built, awaiting your check)_
- **Dec 22 (B406):** homesteads scattered around the map where people live; pay 5-15 coins to stay the night.
  _(Status: built, awaiting your check)_
- **Dec 22 (B407-B409):** more towns: a winter village and a desert village; the city "will be very important" (clothing, tack, horse feed, people's food that quietly makes the rider run faster as an elixir without saying so); drive the car to the city.
  B510: "need many more options in the city than that."
  _(Status: built, awaiting your check)_
- **Dec 23 (B519):** city shops line a real shopping street with sidewalks, not random spots.
  _(Status: built, awaiting your check)_
- **Dec 23 (B520):** the town becomes a real town with small streets ("This should be a big change"), with a town square where the streets meet.
  User: "Town layout seems better."
  _(Status: built, awaiting your check)_
- **Dec 23 (B522):** road signs such as "horse crossing" in town.
  **Dec 20 (B291):** road signs more legible.
  _(Status: in progress)_
- **Dec 23 (B523):** more small towns scattered around the world (five built).
  _(Status: in progress)_
- **Dec 23 (B517):** caves are built into rolling hills and small cliffs, never so steep a horse can't cross them.
  _(Status: built, awaiting your check)_
- **Dec 23 (B524):** caves are fully explorable, with random side branches and gems.
  _(Status: in progress)_
- **Dec 23 (B525):** distances in **miles**, not km.
  _(Status: in progress)_
- **Dec 23 (B674):** the city is about six times bigger and fills the north-east corner ("city should be 6x bigger than it is, taking up NE corner").
  Its landmarks are labeled on the World map page, and in the game they appear only once found.
  _(Status: in progress)_
- **Dec 23 (B674):** the city needs "substantially more landmarks" ("it is a CITY"): at least 25 distinct landmark buildings, each with its own look.
  The City Horse Market sits on the city's southwest edge, by the road in.
  _(Status: in progress)_
- **Dec 24 (B760):** every city landmark can be entered and explored to some extent ("all landmarks in the city can be entered and explored to some extent"): all 54 on the World map page, with working doorways and at least a few rooms or areas each.
  Open-air landmarks get parts to go into, and the districts (Central Park, Downtown, Old Town) get an enterable building each.
  _(Status: in progress)_
- **Dec 23 (B685):** the World map page shows the world's size in square miles, in miles only, with no km anywhere.
  _(Status: built, awaiting your check)_
- **Dec 23 (B677-B682):** the empty south and east get a river valley, rolling hill country, canyon and mesa land, a pine forest with a logging camp, more homesteads with two small towns, and event grounds (user picked ideas 1, 3, 4, 5, 7 and 8).
  _(Status: built, awaiting your check)_
- **Dec 23 (B683, B684):** the north and northwest, away from the city, get a lighthouse headland, a fishing village, castle ruins and a marsh, with the sea a bit smaller; the mountain pass goes near the tundra.
  _(Status: built, awaiting your check)_
- **Dec 23 (B676):** the Dark Forest is more substantial and clearly different from the normal forest.
  _(Status: built, awaiting your check)_
- **Dec 23 (B688):** the world grows to about **5.6 miles a side** (about 31 sq mi; first asked as 6 mi and 36 sq mi, then "5.6ish miles each side instead").
  The ranch, town and nearby farms stay put; the city, gem mine, desert, tundra and both villages move out with the new corners, and the new land gets the places already chosen (B676-B684).
  _(Status: in progress)_
- **Dec 23 (B689):** Old Town sits by the City Horse Market, on the side toward the ranch and country towns, and Westgate Mall takes Old Town's old spot in the far northeast ("old town should be closer to the horse market/the ranch towns/country area").
  _(Status: built, awaiting your check)_
- **Dec 23 (B676-B684, B688):** the bigger world's new land is filled with the places already picked: lighthouse headland, Gull Harbor fishing village, saltmarsh and castle ruins in the northwest with the sea a bit smaller;
  a bigger old-growth Dark Forest;
  a river across the south with a covered bridge and fords;
  hill country with an orchard and lookout;
  Red Rock Canyon's mesas;
  pine woods with a logging camp;
  Eastfield and Juniper Junction (rail stop);
  the county fairground with a cross-country course;
  four more homesteads;
  and the mountain pass with a hut, next to the tundra.
  _(Status: in progress)_
- **Dec 23 (B711):** the north and north-center are filled too ("north hasn't been filled out yet?"): a north road from Pine Hollow along the foothills to the city, Fernhill, Mirror Lake, the castle ruins moved onto a foothill there, two homesteads and fields;
  under the north rim an old quarry and a ranger station (thread's picks, offered to the user).
  _(Status: built, awaiting your check)_
- **Dec 23 (B750):** "Add more to desert, mesa, and tundra.
  Least added to desert due to its nature": the mesa gets the most (stone arch, rock spires, canyon camp, overlook, hidden falls, the town of Sagebrush), the tundra a trail with an igloo camp, a lookout, a frozen lake and a trapper's cabin, the desert only an oasis and an old well.
  _(Status: built, awaiting your check)_
- **Dec 23 (B751):** "Move desert more to the southwest corner so more landmarks/etc can be added to the east of it, towards the mesa": the desert, its village and the Canyon Cave move about 0.5 mi south-west; the land between is dry scrub with the mesa road.
  _(Status: built, awaiting your check)_
- **Dec 23 (B752):** "And more things to the NE of the new desert location, towards the southern part of the sea": a coast road with Windmill Ridge, Seabreeze Farm and Driftwood Cove.
  _(Status: built, awaiting your check)_

### Map screen and travel

- **Dec 19 (B197):** a world map button, with areas hidden until discovered.
  _(Status: built, awaiting your check)_
- **Dec 19 (B240):** fast travel to found places; the horse comes along.
  Confirmed: "fast travel worked."
  _(Status: confirmed by you)_
- **Dec 22 (B456):** the horse teleports with you.
  _(Status: built, awaiting your check)_
- **Dec 23 (B513):** every farm and place, once found, can be traveled to from the map where space allows.
  _(Status: built, awaiting your check)_
- **Dec 22 (B404):** close place names must not pile up; each stays tappable.
  _(Status: built, awaiting your check)_
- **Dec 23 (B675):** one discovery rule everywhere: a place is found within **165 ft (50 m) when it is in view**; a region (forest, desert, tundra, city, beach) is found when you step inside it.
  Replaces the old 32 m, 110 m, 170 m and 300 m distances.
  _(Status: in progress)_
- **Dec 23 (B685):** the full labeled world map is kept as a page and updated with every layout change.
  _(Status: built, awaiting your check)_

### Underwater city and mer systems (Nov 27, B108-B112)

- Scuba gear is sold at Mark's Equipment.
- Mer-horses are tamable only underwater and gain trust from kelp; they look like a mix of horse, unicorn and mermaid, **with four equine legs**.
- Mary's mer treats appear only once you own a mer-horse ("they aren't visible before").
- The cave is a secret passage to the underwater city, which is "more hidden and mostly accessible by cave."
- Everyone underwater is merfolk or a mer-horse.
- **Dec 23 (B632):** horse and rider must look like they swim in the sea city, on foot and on horseback.
  _(Status: built, awaiting your check)_
- **Dec 23 (B528, B529):** "All buildings in sea city should be enterable", and the sea city gets more places to visit.
  Also Dec 23: "Not all towns should have square/fountain", with "random other features instead" (small towns each have a different middle).
  _(Status: in progress)_
- **Dec 23 (B573):** merfolk come within talking reach.
  _(Status: built, awaiting your check)_
- **Dec 23, 8:17 PM (B760):** every city landmark can be entered and explored to some extent.
  _(Status: in progress)_
- **Dec 23, 7:54 PM:** the desert moves into the south-west corner, and new places fill the land between it and the mesa.
- **Dec 23, 4:48 PM:** the City Horse Market sits on the city's south-west edge.
- **Dec 24, 7:55 AM (B1010):** "Western map, south of sea, needs to be filled out", "North of desert": the west between the sea and the desert gets Westport (a fishing town with a pier and fish market),
  West Range Ranch (stay the night),
  Heron Marsh with a boardwalk, the Old Mission ruins at the desert's edge and two homesteads, on a new west coast road from Seabreeze Farm.
- **Dec 24 (B1020):** "Between Timber Pond and Hilltop Lookout needs some landmarks": Hillside Chapel (white country chapel with a churchyard),
  Ridge Vineyard (vine rows on the slope with a winery barn) and the Standing Stones (an old stone ring on the hilltop),
  on a lane from the east road to the logging camp.
- 2026-12-24: No camping inside the city; riders stay at the Grand Hotel, the Crown Hotel or the City Horse Market's bunk room instead (user: "cannot camp in the city - need to stay at hotels/horse markets/etc.").
- 2026-12-24: The Canal Bridge stands over a real canal three blocks long, which runs under the cross streets and ends in culverts at both sides (user: "Canal Bridge should go over a canal").
- **Dec 24 (B1090):** "In general, businesses in the city should be more substantial than those in town.
  It is the city, after all.
  Should be appropriate to the business.": city stores are city buildings sized to their trade (a supermarket, a feed warehouse, an animal hospital, a full diner, four- to six-story shop buildings and an eight-story hotel),
  wall to wall along Main Street, each with a full walk-in shop floor;
  town shops keep their country-town look.
  _(Status: built, awaiting your check)_
- **Dec 24, 8:52 AM (B1080):** "city horse market needs to be MUCH bigger and more substantial": the City Horse Market is market grounds on four city blocks at the southwest corner where the country road comes in, with a gate, sale hall and auction ring, two stable barns, paddocks, a try-out arena, round pen, farrier shed, hay barn, wash racks, bunkhouse and trailers;
  the dealer's store stays inside the gate as the market office, and its 16 horses for sale stand around the grounds.
- **Dec 24, 9:17 AM (B1110):** the sea shrinks from about 6.3 to about 2 sq mi ("the sea doesn't really do anything (the sea city is under it), it shouldn't take up so much map space").
  It is a gulf of the open ocean that runs off the map's west edge, not a closed bay ("sea looks more like a lake right now. make it more sea-like but same size"), and the hidden sea city stays deep under it.
- **Dec 24, 9:17 AM (B1111, B1112):** places tied to the sea move to the new shore (Point Lookout Light, Gull Harbor, Saltmarsh, Driftwood Cove, Westport and its harbor, Heron Marsh), and so does the Beach ("beach is good"), now about 1.4 mi from the ranch by a beach lane.
  The old sea bed becomes land, to hold the twelve approved landmarks ("new landmarks are good").
- **Dec 24, 11:47 AM (B1082):** "teleport to city horse market should take you to the front of the market": map travel to the City Horse Market lands outside its front gate, facing in.
- 2026-12-24: A hidden unlock opens every place on the world map: tap the map's title row seven times quickly; it also clears the fog, and the sea city stays secret (user: "need a secret code/button sequence/something to unlock all world map landmarks").
- 2026-12-24: The secret world map unlock is a toggle: seven quick taps on the title show every place, seven more show only the places really found, and real finds are kept the whole time (user: "still keep track of discovered landmarks. if you click 7 times again, revert to only discovered landmarks"),
  and it replaces the 2026-12-24 line "A hidden unlock opens every place on the world map".
- **Dec 24, 3:05 PM (B1073):** "Make sure all city building steps work", "Adjacent pillars too": every city building's steps and pillars must stand on the ground and lead to its door;
  `unity/Tools/world/check_floating.py` checks the landmark and shop models (floating stone pieces, and an on-foot walk map from the street with the player's 0.35 m step) before their FBX change.
- **Dec 24, 11:05 PM (B1438):** "all landmarks should be enterable": every landmark in the world, not only in the city, can be entered, and the build checks it.
- **Dec 25, 9:33 AM (B1454):** the Gem Mine is a large walk-in mine you go into and mine for gems.
- **Dec 25, 9:34 AM (B1455):** mining for gems needs a pickaxe.
- **Dec 25, 12:36 PM (B1476):** the World map page's places summary is bullets and sub-bullets instead of a wall of text, with no content lost.
- **Dec 25, 1:17 PM (B1477):** "Rule: when teleporting, you should land facing the landmark so you don't have to look around to find it": every map travel and passage arrival faces the landmark (a city landmark's door, or the place's map point),
  on foot and riding, with the camera behind;
  a standing rule in CLAUDE.md.
- **Dec 25, 1:42 PM (B1478):** "Main town should be called Wild Oaks now" / "Labels on maps signs etc.": the main town is **Wild Oaks** on the map, the road signs and in all game text; its data name stays "Town".
- **Dec 25, 1:41 PM (B1479):** "Desert village is a circle?
  Make organized like a small town like the main town": the desert village is a main street with a cross street and lots facing the streets, like Wild Oaks, not a ring around a square.
- **Dec 25, 2026:** Every trip on the map lands; "No clear ground to arrive on there" is never shown (user: "This is a message that should never happen"; B1510).
- **Dec 25, 5:57 PM:** The World map page (not the in-game map) lists the city landmarks in three columns, under a larger city map (B1511).
- **Dec 25, 6:16 PM:** The city's Lantern District must live up to its name instead of being one small gate on an empty block (B1512).
- **Dec 25, 7:18 PM (B1534):** "Can't teleport to kelp stables": map travel to a sea city landmark arrives on the sea bed beside it, facing it; a trip to Sea City itself still arrives at the passage.
- **Dec 25, 7:03 PM:** Nobody can walk in the city canal, and no tree stands in it (B1530).
- **Dec 25, 7:05 PM:** On foot, going out into the sea means swimming, not walking (B1531).
- **Dec 25, 7:15 PM:** The sunken ship is a much more interesting place to explore, and you can collect currency gems, coins and other materials from it (B1536).
- **Dec 25, 7:21 PM:** Diving from the sea takes you to the sea city once you have found it through the Mossy Cave; before that, it isn't there for divers (B1543).
- **Dec 25, 7:30 PM:** The TV Tower and the Observation Tower look clearly different from each other, and neither looks like the Seattle Space Needle (B1542).
- **Dec 25, 7:44 PM:** The player can get on a city bus and ride it from place to place in the city (B1547).
- **Dec 25, 7:41 PM:** The University's pillars are an original design and don't look like the University of Missouri's columns (B1546).
- **Dec 25, 7:57 PM:** The player gets a warning when nearing the edge of the game world (B1553).
  The natural boundary and gentle stop there are the coordinator's reading.
- **Dec 25, 6:52 PM (B1520):** "Need to be able to go to top of observation tower and see much of the world from up there", with "Vague looks of the whole world": the Observation Tower's elevator goes to an open viewing deck, and from it you see the whole world, not only the land near the tower.
  ~~The world shows softly through distance haze.~~ Replaced on Dec 26 by fine detail (B1731).
- **Dec 25, 7:53 PM (B1551):** "Castle Ruins has floating objects": no stone in any town or landmark model may hang in the air; every piece reaches the ground or touches one that does, and the build fails otherwise.
- **Dec 25, 9:24 PM:** The sea city has more merpeople than before (B1574).
- **Dec 25, 9:50 PM:** The player can't jump off the Observation Tower deck (B1590).
- **Dec 25, 9:19 PM (B1570):** "make the Observation Tower the tallest landmark in the game, to ensure it makes sense to be able to see the hazy world from it": it stands 240 m tall with its deck at 212 m, above every other roof, and the build fails if any building is taller.
- Dec 25: Everything that belongs to the Equestrian Center (jumps, hay, rails, the tied horses, lessons) stays inside its own grounds, never on the sidewalk (B1586).
- Dec 25: What belongs to a city landmark stands on its own grounds, never on the sidewalk or in the street; shops on a shop row keep their hitching rail and goods in front (B1586).
- **Dec 26, 10:02 AM:** no lights stand on the soccer stadium's field: "why are there lights ON the pitch at futbol stadium?"
  (B1662).
- **Dec 26, 10:17 AM:** "Gull Harbor should be arranged like a tiny town not a circle like we originally did for towns", "Fix all towns not yet fixed in this way": every town is laid out on streets like a small town, never in a ring (B1669).
- **Dec 26, 10:25 AM:** at Westport Harbor you don't just fall in the water from the dock: it has proper edges, "or let you dive into the water properly from the dock if you move to the water" (B1677).
- **Dec 26, 10:28 AM:** "can go in Old Quarry - like a mine, etc.": the Old Quarry is a place you can go into and explore, like the Gem Mine (B1679).
- **Dec 26, 10:33 AM:** "Add materials you can gather in Old Quarry": the Old Quarry has materials to gather (B1682).
- **Dec 26, 10:42 AM:** "Yes, both, plus some associated buildings there": Ridge Vineyard gets grape picking to sell, a seasonal harvest job, and buildings that belong with it (B1685).
- **Dec 26, 10:48 AM:** "Aurora Lookout shows Aurora Borealis on some nights - certain times": the northern lights show over Aurora Lookout only on some nights, at certain times (B1689).
- **Dec 26, 10:52 AM:** "Can collect copper at random spots in Copper Pond" (B1691).
- **Dec 26, 10:53 AM:** "Some sort of "magic" at Standing Stones, like Stonehenge": the Standing Stones have some magic; the kind is still to be picked (B1692).
- **Dec 26, 10:57 AM:** The magic at the Standing Stones is "Sunrise with horses of mist": the sunrise lines up through the stones, carvings glow, and pale horses of mist circle the ring and fade (B1692).
- **Dec 26 (B1666):** without the scuba set a swimmer can dive about 20 feet on one breath; the set is still what takes you to the sea bed and its finds.
- **Dec 26 (B1671):** merpeople never come over to you at the Kelp Stables, and elsewhere they stay beside your way and visit only for a short while.
- **Dec 26, 11:15 AM (B1685):** Ridge Vineyard follows the year, chosen while building it (easy to change): grapes are ripe in summer and fall, the harvest job runs only in fall, the vines are bare in winter, and the farm shop sells juice, jelly and cheese boards.
- **Dec 26, 11:15 AM (B1692):** The sunrise at the stones starts at 6:30 AM at the earliest, because that is when you wake, and lasts about an hour and three quarters of game time so there is time to travel there (set while building it, easy to change).
- **Dec 26, 10:25 AM (B1677):** docks have rope rails along the sides and an open far end to dive from, with a ladder to climb out; this covers both of the user's suggestions.
- **Dec 26, 12:18 PM (B1679):** "deeper": the Old Quarry's pit is 72 ft (22 m) deep instead of 26 ft, and wider, about 260 ft across, so the ramp down stays easy to ride: two turns around the wall, past a bench half way.
- **Dec 26, 1:05 PM (B1715):** "make a silly short film you can watch at the city Cinema", "horse related", then "actually two different ones - one for each screen in the cinema": the Majestic Cinema has two halls, each with its own original horse cartoon that starts when you walk in.
- **Dec 26, 1:13 PM:** "todo: create a middle floor on the Observation Tower that explains how this game was made": the Observation Tower gets a middle floor with an exhibit on how this game was made (B1717).
- **Dec 26 (B1705, the coordinator's go-ahead):** the timber lookout towers have real stairs up to an open deck with a roofed bench, and a railing with an unseen guard above it, so nobody can jump off; the Aurora Lookout's deck is open to the north, where the northern lights show.
- **Dec 26, 1:18 PM:** "add a Pet Adoption Center in the city": the city has a Pet Adoption Center where you can adopt dogs and cats, as puppies, kittens or adults, and they live in your ranch house with you (B1718).
  The dogs are Corgi, German Shepherd, Jack Russell, Yorkie, Great Dane, Dalmatian, Bernese Mountain dog and Border Collie, each in different colors that suit its breed.
  The cats are black, tabby, calico, Siamese, British shorthair, Russian blue and white.
- **Dec 26, 2:30 PM (thread's reading, B1720):** adopting costs 25 coins for a grown pet and 40 for a puppy or kitten, up to six pets live in the ranch house, new animals come to the center every game day;
  ~~a pet stays the age it was adopted at~~ (replaced Dec 27, 3:30 PM: puppies and kittens grow up, B1793).
- **Dec 26, 3:57 PM (B1736):** Closed shops and businesses can't be entered anywhere in town or the city (repeats B1070).
  Open day and night: Union Station, the Bus Terminal, hospital, police, fire, hotels, apartments, the parking garage, the horse boarding barns and open-air places (our choice, for travel, lodging and emergencies; say if any should close).
- **Dec 26, 3:06 PM:** "more detail of the surrounding countryside from the Observation Tower", "finer detail - not the limited view detail previously instructed": from the Observation Tower the surrounding countryside shows in fine detail, not the vague, limited view asked for on Dec 25 (B1731).
  This replaces the "Vague looks of the whole world" part of B1520.
- **Dec 26, 5:18 PM:** "pet adoption - this is the order of adoption": the Adopt button takes you to the animal's kennel, which has toys (balls and cat toys); you play with it to build a bond, then feed and water it "to make sure you know how to", and then it goes to your house (B1742, B1743).
- **Dec 26, 5:18 PM:** "they can ride in the car/trailer with you": pets ride along in the car and the trailer (B1744).
- **Dec 26, 5:18 PM:** "cat can sit in a pouch on the horse's saddle (or small dogs)" (B1745).
- **Dec 26, 5:18 PM:** "dogs can run beside your horse while you're riding - hit a button to summon them" (B1746).
- **Dec 26, 3:49 PM:** "when taking the elevator, you choose if you want to go to the exhibit floor or the observation deck": the Observation Tower's elevator asks which floor you want (B1717).
- **Dec 26, 3:51 PM:** "good" to the exhibit floor plan (B1717).
  It is a round museum room about 300 ft up, with wall panels on the engine, the models, the motion, the world map, sound and builds, and a timeline from Nov 10 to today that wraps around the elevator.
  Its exhibits are a relief model of the world, a horse shown from wire frame to finished coat, a frozen gallop, a developer's desk you can sit at, and devices running the game.
- **Dec 27 (B1763, the thread's pick):** the four neighbors' farmhouses have the same rooms and furniture as your house, with the wall colors dealt out differently; you can't sleep in their beds.
- **Dec 27, 10:12 AM:** "Dogs were out with me.
  When I went back to ranch , they “headed home” and I had to call them with me again": pets that are out stay with you, on trips and after reopening the game, until you send them home; Send home on the riding button takes a second tap (B1786; the second tap is the thread's reading).
- **Dec 27, 6:49 PM:** "at ice rink, you can't rent skates": the City Ice Rink's hut rents skates (B1808).
- **Dec 27, 6:50 PM:** "city pool - can't go down slide properly, walking on water": pools count as water too, so you swim in the City Pool, and its slide carries you down into the water (B1809).
- **Dec 27, 8:53 PM and 8:54 PM:** the City Wheel turns and sells tickets to ride it, and "Carousel should also sell tickets and spin and be able to get on" (B1816).
- **Dec 28, 10:16 PM:** Wild Oaks is on the map from the start of a game (B1887), a button at the bottom of the map takes you straight to your ranch (B1891), and herds show on the map in the areas you have explored, with no travel to them (B1892).
- **Dec 28, 10:16 PM:** minerals and crystals in the Gem Mine and the Old Quarry "should be randomly placed each time they are generated" (B1890).
- **Dec 28, 10:16 PM:** the Observation Tower exhibit says the game "was created by a 10 year old and her dad, from inspiration and ideas she came up with!"
  (B1888).
- **Dec 29, 2:13 PM:** the town clock tower can be entered and climbed by stairs to the top, but not on horseback: you get off first (B1912, B1913).
- **Dec 29, 2:14 PM:** in fall, leaves "gather randomly on the ground" (B1915).
- **Dec 29, 2:28 PM:** wild herds on the map are marked by "just the horseshoes", with no label (B1922).
- **Dec 30, 9:37 PM (B1982):** the Majestic Cinema has six silly horse movies of 1 to 2 minutes each and shows a random two of them at any given time ("Create 4 more 1-2 min silly movies, and randomly rotate which 2 of the 6 total show at the Majestic Cinema at any given time", "Silly horse movies");
  our pick: a new pair every ten minutes by the real clock, never swapped while you are in a hall.
- **Dec 31, 2:21 PM:** The Equestrian Center's stables get real box stalls in the same style as the City Horse Market's: solid wood lower half, framed barred top, hinged doors with latches, straw, buckets and hay nets (user: "So like the horse market stables?", after "What kind of stalls are these supposed to be?";
  B2014).
- **Dec 31, 2:52 PM:** Everyone who moves on their own stops short of walls and solid things: townsfolk, hired hands, farm people, merfolk and loose or wild horses (user: "Apply to everyone?", after Danny walked into the barn wall; B2015).
  City walkers and pets are included too, steering around walls instead of freezing (user, 3:04 PM: "Fix it all in new pr").
- **Dec 31, 3:46 PM:** The City Pool is open in spring and summer and closed in fall and winter, under a cover, and its gate says it is closed for the season (user: "Pool should also open/close seasonally", "Open spring"; B2025).
- **Dec 31, 3:46 PM:** The City Pool gets the sea's Down and Up buttons so you can swim to the bottom (user; B2024).
- **Dec 31, 3:49 PM:** Sitting at the bandshell piano plays real piano music, from free classical piano recordings (user: "You can sit at piano and play proper piano music"; recordings are the thread's reading; B2026).
- **Dec 31, 3:42 PM:** Every city stable (Equestrian Center, City Arena, City Horse Market) shares one box-stall design, and its stall doors open like the ranch barn's so you can walk in (user: "And the stalls don't open", "Same in horse market stables", "Stables at city arena also not right", "Should be the same";
  B2018).

## 6. Ranch, barn and house

- **Design point 7:** the barn starts with 5 empty stalls (the Unity barn has six walk-in stalls).
- **Design point 9:** the house is on the same property as the barn; you wake there each day.
- **Nov 26 (B49, B90, B91):** stall backs, a path from house to barn, a fenced pasture with a sign in the barn; stalled horses may move inside but can't leave; barn signs hang straight.
  _(Status: confirmed by you)_
- **Nov 26 (B50, D2):** water stays inside ponds, troughs and beaches.
  _(Status: confirmed by you)_
- **Dec 19 (B161, B162):** the barn is walk-in; you choose each horse's stall.
  _(Status: built, awaiting your check)_
- **Dec 19 (B199):** hay, trough and pump are inside the barn.
  _(Status: built, awaiting your check)_
- **Dec 19 (B190):** the ranch starts run down: "Barn needs more rundown," then "Barn is good."
  The house was first too damaged: "House is too run down now - it was being lived in"; keep it lightly worn ("House is better", "house is good").
  _(Status: built, awaiting your check)_
- **Dec 19 (B191):** a walk-in ranch house; user chose "House plus day clock."
  "Toilet is not a Toilet!
  Make sure all elements are realistic."
  Every stair needs head room.
  _(Status: built, awaiting your check)_
- **Dec 19 (B209):** a couple of barn cats.
  **Dec 23 (B572):** they should walk around.
  _(Status: built, awaiting your check)_
- **Dec 21 (B411):** horses can enter stalls.
  **Dec 22 (B454):** you can lead or ride a horse out of a stall and back up.
  _(Status: built, awaiting your check)_
- **Dec 22 (B479):** a three-dot menu button puts every horse in its stall at once.
  _(Status: built, awaiting your check)_
- **Dec 22 (B480):** a door from the food room out to the stable.
  _(Status: built, awaiting your check)_
- **Dec 22 (B485):** "whole fence should work well, just look old."
  _(Status: built, awaiting your check)_
- **Dec 23 (B628):** stall doors are not broken, "just look old."
  _(Status: built, awaiting your check)_
- **Dec 22 (B486):** next to the ranch barn is pasture with no jumps; beside it a mini outdoor practice arena where you put up jumps and barrels (bought at the store) with buttons.
  _(Status: built, awaiting your check)_
- **Dec 23 (B571):** the barn holds 32 hay bales, and the stack visibly shrinks as you take hay.
  _(Status: built, awaiting your check)_
- **Dec 23 (B536):** on waking, a button takes you straight out to the front porch.
  _(Status: built, awaiting your check)_
- **Dec 19 (B334):** the family car from the opening stays parked in the driveway and can be driven.
  _(Status: built, awaiting your check)_
- **Design point 25 (B247):** a kitchen garden where seeds grow.
  _(Status: built, awaiting your check)_
- **Dec 23 (B633):** tack-room hay is warm straw in both styles (the pink was a bug, now fixed).
  _(Status: confirmed by you)_
- **Dec 25 (B1217):** "when you go to bed, all horses should go to their stalls": bedtime puts every horse of yours in its stall, pasture horses included, except the horse with you when you sleep away from home.
- **Dec 25 (B1211):** "if in the pasture, they should not self-enter the barn": a horse turned out in the home pasture stays out;
  it no longer takes itself to its stall in the evening (B411 still applies to horses let go elsewhere near the barn) or into the barn to drink, and a thirsty one waits by the pasture gate to be brought in.
- **Dec 24, 7:46 PM (B1218):** you can turn horses out from their stalls to the pasture, one at a time or all together.
- **Dec 25 (B1218):** "need to be able to let horses out from stalls to pasture": a horse can be turned out from its stall ("To pasture") or all at once ("Turn out all"); it stays out (B1211) until bedtime (B1217).
- **Dec 25 (B1331):** the home pasture has its own always-full water trough (a float valve), so turned-out horses drink outside; the barn trough still needs the pump or hose.
- **Dec 25 (B1332):** a horse let out into the home pasture bucks and canters two short legs across the field before it settles to graze.
- **Dec 25 (B1439):** on foot you can sit on any chair, bench, stool, sofa or pew with a Sit button; you face out from the seat and get up with Stand up or by walking off.
- **Dec 25 (B1444):** "need to be able to sit on all such things": every seat in the game can be sat on, including seats built into bigger models (hotel sofas, market benches and stands, theater rows, pews, stools);
  a theater seat with someone in it is taken;
  a bench or stool with no back can be sat on facing either way.
  Rule in CLAUDE.md, backed by a build check.
- **Dec 26, 10:49 PM:** "Put horse names on stable stalls": each stall shows the name of the horse that lives in it (B1759).
  Thread's picks: a brass plate on the fixed boards beside the gate, so it can be read with the gate open; a young foal's name goes under its mother's; an empty stall shows its number.
- **Dec 27, 1:32 PM:** "when you let out horses, they should not be able to come back into barn on their own": every horse you let out stays out of the barn until it is brought back in (B1211); this replaces the evening walk to the stall (B411) for horses outside the barn.
  Bedtime still stables every horse (B1217).
- **Dec 27, 3:30 PM:** "yes, grow up": puppies and kittens you adopt grow into adults; this replaces staying the age they were adopted at (B1720).
  It takes 5 game days, in one step when the day begins (B1793; the number of days is the thread's pick).
- **Dec 27, 3:32 PM:** "make kittens/cats walk faster" (B1794).
- **Dec 27, 3:44 PM:** "when you use those and play with pets, you bond more - make bond levels.  up to level 5 they learn a new trick - level appropriate and animal (dog/cat)/breed appropriate.": pets have bond levels 1 to 5, raised by playing and by using toys, food and treats, and each level teaches a trick that suits the level, a dog or a cat, and the breed (B1797).
- **Dec 27, 3:45 PM:** "if you don't feed as necessary, bond amount (but not level) goes down": a pet that isn't fed when it needs it loses bond within its level, never a level (B1797).
- **Dec 27, 3:48 PM:** "no, don't reuse - make good movements": pet tricks get new, well-made movements, not the pet movements the game already has, even when that takes longer (B1797).
- **Dec 27, 9:00 PM:** "pets are not growing their bond?": everything you do with a pet raises its bond, with no daily limit, and the game says how full the bar is each time; a day without food takes 6% instead of 12%, the thread's pick (B1797).
- **Dec 28, 11:25 AM:** horses you turn out leave the barn one after another, nearest the door first (B1847).
- **Dec 28, 11:39 AM:** horses in the pasture wear no tack; it goes back on immediately when you ride one from the pasture (B1850).
- **Dec 28, 12:04 PM (B1852):** "how do you expand your barn (# of stalls)?", "yes", "1500/2000": Mark's sells two barn wings of four stalls each, the first for 1,500 coins at level 5 (10 stalls) and the second for 2,000 coins at level 10 (14 stalls in all).
- **Dec 28, 12:16 PM (B1852):** "good", "I like it": the look of the two barn wings is approved from the Blender preview, the first wing on the side of the barn and the second a row behind it; "same PR for barn addition code" (12:15 PM): they go into PR 1399.
- **Dec 28, 12:17 PM (B1854):** "back door out of barn to access the second wing?": the barn gets a back door that leads to the second wing behind it.
- **Dec 28, 1:05 PM (B1857):** "fence in front of stalls?": nothing stands in front of a wing's stalls; the old field fence there comes down when the wing is bought (our reading of the question).
- **Dec 28, 5:31 PM:** the tack room lights "should come on when you start to enter", not after you are further in (B1872).
- **Dec 29, 12:10 PM:** the farm's fences "should be laid out in paddocks and pasture areas with gates" (B1902).

## 7. Horses: models, breeds and looks

- ~~**Nov 29:** the Sleipner horse.~~ **Dec 18:** "move on from Sleipner" (B123); use free horses that may be in a public repo.
- **Dec 18, 9:04 PM:** picked the free rigged paint horse ("Horse" by henry_7, CC BY) and, as a second horse, the Akhal-Teke stallion (Animal Animator, CC BY) (B131, B132).
  _(Status: built, awaiting your check)_
- **Dec 19, 9:25 AM:** new games start with **one starter horse**, designed in the character creator; the opening calls it Nana's horse.
- ~~**Nov 11:** the starter breed is a **Morgan**; all colors (tan, black, brown, white, bay and similar) unlocked from the start.~~ Colors replaced by the Dec 23 nine-coat line below; the breed is one of six since Dec 25 (B1313).
- **Dec 19 (B226):** "Add American Saddlebreds," then "Add varied breeds in fact."
  The Saddlebred has its rack gait.
  _(Status: built, awaiting your check)_
- **Dec 19 (B207):** wild horse colors random but realistic, not all the same as the first two horses.
  _(Status: built, awaiting your check)_
- **Dec 19 (B208):** every horse can be named, including the first ones.
  _(Status: built, awaiting your check)_
- **Dec 19 (B147, B185):** the Akhal-Teke must not look frightening or starved.
  _(Status: in progress)_
- **Dec 22, 8:31 PM (B481):** Friesian, Clydesdale, Paint, Quarter Horse, Appaloosa, Mustang and Shetland "should look as in the Blender photo"; the rest similar.
  So every breed uses the paint horse body, and the starter Morgan moved to it too (user said yes).
  "Quarter horse and appaloosa look too similar."
  _(Status: built, awaiting your check)_
- **Dec 23, ~9:20 AM:** keep the current body, with the Saddlebred as the reference look.
- **Dec 23 (B493):** a breed chart from the user as "possible horse breeds" (not to copy exactly, and never committed): 16 more breeds, 33 in all.
  "The halflinger is too small."
  Feathering must not "mess up their legs"; stills were "too dark"; the mer-horse must be fixed.
  _(Status: built, awaiting your check)_
- **Dec 23 (B627, B473, B625):** heads must never twist or sit crooked, standing, ridden, or in wild herds, near or far; apply to all horses.
  _(Status: built, awaiting your check)_
- **Dec 23 (B626):** the rider's feet sit in the stirrups.
  _(Status: built, awaiting your check)_
- **Dec 23, 8:26 PM (B770):** coat color ideas from the user (a picture, "do not copy design", never committed): chestnut, bay, gray, black, dun, buckskin, palomino, appaloosa (leopard spots) and pinto.
  Every coat is a realistic photo texture; each breed offers the ones its real breed comes in, at the sellers too; the starter horse in the creator can be any of the nine (plus dark brown and white).
  _(Status: planned)_
- **Design point 8 (B79, B260):** every horse is a mare, stallion or gelding.
  _(Status: built, awaiting your check)_
- **Dec 24, 11:48 AM (B1132):** "all pony bodies are small, heads are big" and "make the horses look similar to the reference example provided": ponies keep a head in proportion to their body, as on the reference board (a pony is a smaller horse, not a big head on a small body).
- **Dec 25, 7:11 PM (B1136):** "All the breeds can come in different colors, except meteors" (mer-horses, confirmed "Yes"): every land breed has at least two coat colors, and each mer-horse keeps its own fixed color; the shades chosen for each breed are the thread's picks from real breed colors.
  Replaces the parts of B770 that kept the Friesian only black and the Fjord only dun.
- **Dec 25, 7:12 PM (B1136):** "Rocky Mountain different shades of brown": the Rocky Mountain Horse comes only in browns: chocolate, dark chocolate, light chocolate, brown and dark brown.
- **Dec 25, 9:44 PM (B1584):** "horses should not follow you around unless you call them": a horse stands where you leave it; this replaces the B471 rule that it walks after you.
- **Dec 25, 9:53 PM:** The Morgan has a slim neck, not a thick, crested one (B1312).
- **Dec 25, 10:18 PM (B1596):** The Western saddle always lies on a striped woven blanket, and the English saddle always comes with a quilted pad and front boots, on every breed (the thread's choice, open to change).
- **Dec 27, 8:57 PM:** "merhorses need to swim - not very high, but off the sea floor": a mer-horse never stands or walks, it swims about 2 ft above the sea floor (B1819).
- **Dec 27, 9:01 PM:** "merhorse gaits are jittery and they don't look correct": a mer-horse's legs paddle slowly and fold away at speed instead of running, and its rise and fall is smooth (B1821).

## 8. Riding, controls and screen layout

### Gaits and controls

- **Design point 40:** walk, trot, canter, gallop; dressage adds passage, piaffe, pirouette and collected walk, trot and canter.
  **Nov 26 (B62):** dressage moves in free play; pirouette at the canter.
  _(Status: confirmed by you)_
- **Design points 41-42:** gallop locked in jumping; a fast-turn button only in barrel racing; sprint uses energy and isn't allowed in jumping or dressage.
- ~~**Nov 25 (B31):** arrow keys steer and step gaits; mouse only looks; Space jumps.~~ Web and keyboard era.
- **Dec 19 (B129, B130):** one finger moves, two fingers move the camera; no on-screen circle.
  _(Status: built, awaiting your check)_
- **Dec 19 (B188):** horses can sprint; energy drains while sprinting and refills when you stop.
  _(Status: built, awaiting your check)_
- **Dec 20 (B323):** up and down arrows for faster and slower gaits.
  _(Status: built, awaiting your check)_
- **Dec 22 (B459):** sprint is the step above gallop, with no separate button.
  _(Status: built, awaiting your check)_
- **Dec 22 (B469, B621, B631):** the jump button jumps right away.
  _(Status: built, awaiting your check)_
- **Dec 23 (B630):** clearly show when a rail is hit, and clearly clear it when not.
  _(Status: built, awaiting your check)_
- **Dec 23 (B620):** a hungry or thirsty horse just can't sprint (nothing else changes).
  _(Status: built, awaiting your check)_
- **Dec 22 (B482):** in races, sprint lasts 33% longer.
  _(Status: built, awaiting your check)_
- **Dec 22 (B471):** when not ridden, your horse stays very close.
  _(Status: built, awaiting your check)_
- **Dec 23 (B636):** backing up must look realistic.
  _(Status: built, awaiting your check)_
- **Dec 20 (B315):** the Dressage button starts a real-looking passage.
  _(Status: built, awaiting your check)_
- **Dec 20 (B321, B322, B450, B453):** horse motion realistic: gaits, gait changes, turns, no sideways head, no robotic turns.
  _(Status: built, awaiting your check)_
- **Dec 19 (B160):** posting trot.
  Confirmed: "person posts well when trotting."
  _(Status: confirmed by you)_
- **Dec 22 (B472):** the rider sits on the saddle, not above it.
  **Dec 23 (B532):** legs never go into the horse.
  _(Status: built, awaiting your check)_

### Screen layout (HUD)

- **Dec 20 (B324):** fewer words on the screen.
  _(Status: built, awaiting your check)_
- **Dec 22 (B416-B418):** all text lays itself out from the screen size and orientation, never clipped or overlapping, anywhere.
  _(Status: built, awaiting your check)_
- **Dec 22 (B419):** the iPhone turns between portrait and landscape like the iPad.
  _(Status: built, awaiting your check)_
- **Dec 22 (B451):** the time of day stays at the top of the screen on every device and orientation.
  _(Status: built, awaiting your check)_
- **Dec 22 (B458):** all horse movement buttons smaller but still intuitive.
  _(Status: built, awaiting your check)_
- **Dec 22 (B459):** riding buttons are only gaits up and down, jump, get off, dressage, menu, bag and the three-dot menu.
  _(Status: built, awaiting your check)_
- **Dec 22 (B483):** on foot, the fixed buttons are only menu, three-dot menu and bag (plus Jump since Dec 25, B1527); the person always runs.
  _(Status: built, awaiting your check)_
- **Dec 22 (B460):** horse stats only under the three-dot menu; daily, main quest and side quest tasks all under three-dot menu > Tasks; no task text at the top left.
  _(Status: built, awaiting your check)_
- **Dec 22 (B530, B531):** the dressage button sits with the riding buttons; all button text the same size.
  _(Status: built, awaiting your check)_
- **Dec 23 (B534, B541):** no Dressage button or other buttons during the opening and the drive to the ranch, apart from Skip.
  _(Status: built, awaiting your check)_
- **Dec 23 (B535):** the horse stats panel has a visible Hide button and never covers the XP, level and day info.
  _(Status: built, awaiting your check)_
- **Dec 20 (B327):** no Exit water button; you walk out on flat sand (B325).
  _(Status: built, awaiting your check)_
- **Dec 23 (B700):** all game text uses one font, Signika (free, SIL Open Font License), picked by the user for being very readable but still distinctive; the same font on iPhone, iPad and Android.
  User, same day: "use this font for all text in the game", ~~including lettering painted on signs and notices~~ (signs replaced Dec 24, 5:24 PM, B1190: see the shop and business signs line below).
  _(Status: built, awaiting your check)_
- **Dec 23 (B701):** when someone talks to you, their words show in a short speech bubble over their head with their name, at most two lines at a time; tap for more.
  No walls of text.
  _(Status: built, awaiting your check)_
- **Dec 23 (B702):** every button is rounded stitched saddle leather with cream text (user's pick over honey wood and painted sign styles).
  _(Status: built, awaiting your check)_
- **Dec 23 (B704):** the rule is all buttons and all text: no button or text may skip the leather style or Signika; a CI check enforces it.
  _(Status: built, awaiting your check)_
- **Dec 23 (B705):** the words on a button always fit on it: they wrap and shrink (to half size at most), and a label that still cannot fit gets shorter words ("Pack feed and water" became "Pack supplies").
  The build fails when a menu or riding button label does not fit at iPhone, iPad or Android size.
  _(Status: built, awaiting your check)_
- **Dec 23 (B706):** layout code reads the screen from `GameScreen`, never from Unity's `Screen`, so the check stills show the HUD at real device sizes.
  _(Status: built, awaiting your check)_
- **Dec 24 (B708):** on a phone held upright, HUD buttons keep a least real size (about a quarter inch tall, from the screen's dots per inch) so they can be tapped and read; tablets and sideways phones keep their sizes.
  _(Status: built, awaiting your check)_
- **Dec 24 (B709):** buttons never take up the screen.
  Riding buttons are a short cluster in the lower right: Get off, then the slower and faster arrows as two small square buttons side by side, then Jump.
  The three-dot list is a compact panel.
  The riding HUD covers at most 8% of the screen (15% with the list open), and the middle of the screen stays clear of buttons, on every phone and tablet either way up.
  _(Status: built, awaiting your check)_
- **Dec 24 (B758):** "After 8pm the \"camp here\" button is in basically the middle of the screen": the world's evening buttons ("Stay the night", "Camp here") go in the right-hand action column above the riding buttons, not on the left edge mid-screen.
- **Dec 24, 5:24 PM (B1190):** shop and business signs, inside and outside, use varied free fonts and designs, so each place has its own look; this replaces the B700 rule for signs only, and all game and menu text (UI) stays Signika.
- **Dec 24 (B1170):** every HUD icon, box and bar is drawn through RanchHud.Shape, which draws nothing while a full-screen page (menu, map) covers the HUD, so no money or gem shapes show through.
- **Dec 25 (B1220):** "person needs to be able to jump over obstacles": on foot you can jump over low fences, logs, rocks and bales;
  ~~the Jump button shows only while one is just ahead, so the on-foot screen keeps only Menu, the three dots and Bag as fixed buttons~~ (replaced Dec 25, 7:05 PM: the Jump button is always there, B1527).
- **Dec 25 (B1221):** "icy textures should be slippery": on ice, on foot and riding, there is less grip, slower stops and a slide when turning.
- **Dec 25 (B1222):** "walking on water should not be allowed": every lake, river, creek and pond is water you wade or swim in, never a floor to walk across; frozen ponds in winter are ice you can walk on.
- **Dec 24, 7:34 PM (B1402):** "random text blurbs should never overlay buttons, and vice versa, no matter device or orientation": notices find free room so text and buttons never overlap on any phone or tablet either way up, but only in sensible places ("we don't necessarily want text blurbs right in the middle of the game/player space"): banner areas near the edges, shrinking or stacking there, never mid-screen.
- **Dec 24, 7:28 PM (B1401):** a setting that takes a few seconds (the Style button) shows at once that it is changing and ignores extra taps until it is done.
- **Dec 24, 8:58 PM (B1424):** "when things like the Memory box are selected to pop up, other buttons/boxes should hide until Memory is closed - should NEVER HAVE OVERLAYS": while any panel is open, every other HUD button and box is hidden until it closes.
- **Dec 24, 9:03 PM (B1425):** "make sure all fonts/signs are actually legible with their colors/font": every sign's display font and colors must read clearly; a distinctive look never comes at the cost of legibility (Union Station first).
- **Dec 24, 9:52 PM (B1430):** "rule to prevent list panels from having this problem": no list panel may show a scroll bar or lose width to one; long lists size to fit or scroll by touch.
- **Dec 24, 9:52 PM (B1431):** "make the text box/button overlay from earlier a rule, too": it is a standing rule that an open panel hides every other button and box, with no overlays ever.
- **Dec 25 (B1429):** lists never show a scroll bar that squeezes their rows: they scroll with a finger, and they show as many rows as fit before they need to scroll.
- **Dec 25 (B1231):** notices that move off a button stay near their own edge or banner zone and never move into the middle of the screen, where the player and the horse are ("we don't necessarily want text blurbs right in the middle of the game/player space"); they narrow and wrap instead.
- **Dec 25 (B1233, B1234):** the no-overlap rule (B1402) covers text on text and button on button too.
- **Dec 25 (B1232):** the HUD check stills fail the build when any words sit on a button or on other words, or two buttons cover each other, at iPhone, iPad and Android sizes held either way, and when the open-panel rule (B1424) breaks.
- **Dec 25, 3:38 AM (B1439):** on foot, the rider can sit on any chair or bench in the game with a Sit button.
- **Dec 25, 7:19 AM (B1444):** every seat in the game (chairs, benches, sofas, stools, pews, including those built into bigger buildings) can be sat on with Sit, and a Stand up button gets you up.
- **Dec 25, 9:22 AM (B1449):** on Android, the system Back, Home and app-switch buttons stay visible at the bottom while playing, and the game's buttons sit above them.
- **Dec 25, 5:34 PM:** The Mow button lives in the three-dot menu, not on the main screen (B1509).
- **Dec 25, 7:05 PM:** On foot, the person can always jump, like the horse, so the Jump button is always there (B1527).
  This replaces the part of the B1220 line that showed the button only with an obstacle just ahead.
- **Dec 25, 7:58 PM:** The horse's gait is always visible while you ride, and no button or stat covers it (B1554).
- **Dec 25, 7:59 PM:** Text, buttons and stats never cover each other on any screen, including the riding screen (B1402, B1554).
- **Dec 25, 9:24 PM:** The player can swim faster underwater than before (B1573).
- **Dec 26, 10:09 AM:** Swimming off the beach has the same buttons as the sea city, "dive" and "down"/"up" as they apply, and stopping in deep water never makes you stand (B1666).
- **Dec 26, 10:10 AM:** The player swims "like a real swim motion", with no arms jutting out (B1667).
- **Dec 26, 2:40 PM:** "Horse needs to be able to pivot while walking or halt": the ridden horse can turn in place at a halt and at a walk (B1724).
- **Dec 26, 3:10 PM (B1724, thread's pick):** no new button: the same sideways drag pivots at a halt, and at a walk when held all the way over; a smaller drag at a walk still rides a curve.
  On Windows, Shift with A or D pivots at a walk.
- **Dec 26, 2:24 PM:** "All indoor locations in city": the "No camping in the city: find a hotel" message never shows while you are inside a city building (B1722).
- **Dec 26, 10:54 PM (B1760):** "When horse stats are shown, Name and Hide buttons also need hidden when something overlays horse stats";
  "Stats are also moved in this screen shot when overlay": the stats, Name and Hide are one piece that hides while the three-dot list or a page is open and never moves.
- **Dec 27, 9:55 AM:** leather cards are only for buttons; notices are not buttons, so they have no box, and their words change to stay readable over whatever is behind them: "Make them visible depending on what it is over" (B1785).
- ~~**Dec 27, 9:53 AM:** every notice sits on the same soft leather card as the buttons: "Leather is good", "Leather card".~~ Replaced on Dec 27, 9:55 AM (B1785).
- **Dec 27, 9:51 AM:** two notices never draw on top of each other; they line up one after another (B1784).
- **Dec 27, 6:29 PM:** "combine Call Horse button into the Horses button and functionality there": there is no separate Call horse button; you call a horse from the Horses list (B1804).
- **Dec 27, 8:57 PM:** "Button text wraps": a word on a button never splits across two lines (B705).
- **Dec 27, 8:57 PM:** "Buttons need better aligned": the three-dot menu buttons line up in an even grid with no gaps (B1818).
- **Dec 27, 9:03 PM:** "can't swim down when higher up in the sea", "can only swim up": a swimmer can go down as well as up from any height over the sea city, with or without gear, and Down never vanishes while there is water below (B1666).
- **Dec 28, 9:42 AM:** Close on a menu goes back to the menu it came from, in every submenu; closing one pet, for example, goes back to the Pets menu (B1834).
- **Dec 28, 9:46 AM:** Mow, Turn out all and Stable all show in the three-dot menu only at your own ranch (B1837).
- **Dec 28, 9:49 AM:** Mow shows only when you are on grass at your ranch (B1837).
- **Dec 28, 9:46 AM:** the three-dot menu's buttons are grouped by purpose (B1838).
- **Dec 28, 10:32 AM (B1842):** "Now I can't run straight at gem mine": on foot you run where the camera looks; if you face another way, you turn to it as you set off and the view stays still.
- **Dec 28, 12:37 PM:** Letting a stablehand go is only in the three-dot menu, and only while you stand near that stablehand, so it can't be pressed by accident (B1856).
- **Dec 28, 2:32 PM:** tapping the town notice board's notice closes it, so Ride and the horse's other buttons can be reached beside the board (B1861).
- **Dec 28, 2:47 PM:** on foot, a standing horse is solid: you stop at its side, and walking into it never pushes it (B1864).
- **Dec 29, 10:29 PM (B1945):** "Text bleeding through wall at Ethan's": a name label, price card or sparkle that floats over something in the world shows only while the camera can see it; none shows through a wall.
- **Dec 30, 12:18 PM:** the buttons at the bottom right of the screen stay in one column where they can; Send home goes below Get off, not in a second column beside Jump (B1965).
- **Dec 30, 12:22 PM:** the other bottom right buttons go into the one column too: Graze while riding, the dressage practice buttons and the on-foot horse buttons (B1965).
- **Dec 30, 3:31 PM:** every bigger button that shows up on the left side of the screen, such as Farm stand, is drawn a bit smaller and on the right side of the screen; this holds for all such buttons (B1967).
- **Dec 30, 3:33 PM:** the moved buttons are smaller than they are now but still bigger than the other buttons on the right side (B1967).
- **Dec 30, 4:52 PM:** Stay the night, Camp here, Sleep and the elevator buttons sit right above the buttons the right-hand column shows, with no empty rows under them, and still never on Dressage or Let go (B1967; replaces the fixed rows of B1109).
- **Dec 30, 6:23 PM (B1973):** while the Bag is open nothing else shows or takes a tap: no button, coin, gem or clock, and the three-dot list can't open over it.
- **Dec 30, 9:26 PM (B1981):** the game never shows a plain black screen while it loads or travels; the screen says what it is doing ("Cannot show a black screen - must say what you're doing").
- **Dec 31, 1:59 PM:** "able to jump up on the edge of the wall": no one can stand on a narrow ledge along a wall; a jump that lands there steps you back down, away from the wall (B2008).
- **Dec 31, 1:58 PM (B2005):** "Hide championship announcement when ellipses menu is shown": the championship line under the coins is hidden while the three-dot list is open.

## 9. Horse care and needs

- **Design points 3, 5, 6:** near a horse: feed, mount, brush, lead; care area: wash, brush, feed, change clothes and tack; dismount when stopped.
- **Design point 13:** free well water, free hay (optional) and free grain; you must feed and water your horse.
  **Nov 26 (D3):** carry at most 5 hay or grain (later raised, below).
  _(Status: confirmed by you)_
- **Design points 14, 28:** pasture turnout.
- **Dec 19 (B153, B154):** feed and water drain slowly enough to reach town; brushing drains slowest.
  **Dec 21 (B415):** water drains slower still.
  _(Status: built, awaiting your check)_
- **Dec 20 (B326):** horses can drink sea water.
  _(Status: built, awaiting your check)_
- **Dec 23 (B537):** a horse can graze wildflowers along the ride, with a button.
  _(Status: built, awaiting your check)_
- **Dec 23 (B538, B539):** carry hay and water in the bag for long rides, and feed and water from the three-dot menu while riding.
  _(Status: built, awaiting your check)_
- **Dec 23 (B570):** carry twice the hay and water needed.
  **(B622):** carry twice the grain needed to fill the horse.
  _(Status: built, awaiting your check)_
- **Dec 23 (B551):** buy hay in town and have it delivered to the ranch.
  _(Status: built, awaiting your check)_
- **Nov 26 (D4, B265):** a stall auto-care machine at Mark's, level 3, 225 coins.
  _(Status: built, awaiting your check)_
- **Nov 26 (B53, B261):** muck stalls with the wheelbarrow.
  **(B48, B262):** a hose to the trough and buckets.
  _(Status: built, awaiting your check)_
- **Nov 26 (B89):** a wash rack ("bathe" button later canceled by the user); built behind the barn (B244).
  _(Status: built, awaiting your check)_
- **Nov 26 (B64, D1):** a mower that costs 10 coins, and grass that grows back.
  _(Status: confirmed by you)_
- **Dec 23, 9:12 PM (B753):** small to medium water features throughout the landscape (creeks, a river or two, small lakes) where horses can drink.
  _(Status: planned)_
- **Dec 24 (B753):** water features are a second river (the Fern River, through Mirror Lake to the sea), creeks that cross roads at shallow fords, and small ponds in every region (only one spring near the desert); a horse drinks standing in any of them.
  Replaces the Dec 23, 9:12 PM (B753) line.
  _(Status: built, awaiting your check)_

## 10. Taming, buying, selling, breeding and training

- **Design point 8:** tame wild horses, breed them, buy them.
- **Nov 26 (B35):** wild herds of about 5 to 10, random.
  _(Status: confirmed by you)_
- **Dec 19 (B156):** wild herds a short way from the ranch, not in town or near buildings.
  _(Status: built, awaiting your check)_
- **Dec 21 (B412):** taming needs pets and treats, not hay; hay can help.
  _(Status: built, awaiting your check)_
- **Dec 23 (B634):** once bonded enough, send a wild horse to a stall.
  _(Status: built, awaiting your check)_
- **Dec 23 (B635):** wild horses walk slower, at random paces, so you can get near them.
  _(Status: built, awaiting your check)_
- **Nov 26 (B81):** Rosa sells a beginner horse for 275 coins; stock rotates.
  _(Status: confirmed by you)_
- **Dec 22 (B468):** Rosa shows and sells only horses your level allows.
  _(Status: built, awaiting your check)_
- **Dec 22 (B487):** Akhal-Teke, Arabian, Thoroughbred, Quarter Horse, Morgan and Paint are sold at Rosa's most of the time; other breeds only rarely.
  _(Status: built, awaiting your check)_
- **Dec 22 (B488):** rare horses are more common farther from town; ultimately rare horses can be bought in the city.
  _(Status: built, awaiting your check)_
- **Dec 22 (B489):** now and then a homestead sells one or two horses, rare or common at random.
  _(Status: built, awaiting your check)_
- **Dec 22 (B490):** the three-dot menu lists all your horses: name, stats, breed, day adopted, price paid and sale value.
  _(Status: built, awaiting your check)_
- **Dec 22 (B492):** you can sell horses (user said yes).
  _(Status: built, awaiting your check)_
- **Dec 23 (B494):** sale horses stand bare (no tack) and show their stats; level-only listings at Rosa's and Juan's; you can sell your first horse but must always keep at least one.
  _(Status: built, awaiting your check)_
- **Dec 22 (B424, B425):** Rosa's and Juan's are barns (not exactly like your ranch barn) where you can see all their horses; breed at Juan's with his studs or your own.
  _(Status: built, awaiting your check)_
- **Design point 22 (B310):** breeding better horses costs more.
  Foals grow up.
  _(Status: built, awaiting your check)_
- **Dec 22 (B500-B505):** paid training: train horses again and again to make them better, and trained horses sell for more;
  it costs coins, less for better horses and rare horses, more for common or weaker ones;
  a trainer at a farm by town for dressage and jumping;
  small training racetracks by the ranch;
  stablehands train racing and barrels as part of their wage;
  trainers only work reasonable hours.
  "Caroline only trains barrel/obedience."
  "Yes, build now."
  _(Status: built, awaiting your check)_
- **Design points 16, 39 (B312, B246):** horse stats and specialties (speed, jumping, turn, obedience, calmness); stablehands Danny, Joe, Addie, Caroline hired at the equipment shop, each with different strengths.
  _(Status: built, awaiting your check)_
- **Dec 24, 11:46 AM (B1131):** "horses in general need to cost less.
  Almost all should cost less than 1000 coins.": horse prices are 100 + one fifth of the old breed prices, so almost every breed costs under 1,000 coins (Mustang 220 up to Shire 940) and only the three top warmblood and Lipizzaner breeds cost a little more (up to about 1,140);
  the beginner horse costs 200 coins.
  Sale prices follow from these, and the level each breed needs is unchanged.
- **Dec 24, 7:46 PM (B1310):** "rare wild horse breeds should sell for more": a horse that cost nothing (tamed from the wild, born or given) sells from half its breed's price if common and from nine tenths of it plus 150 coins if rare, so a rare wild horse always fetches more than a common one.
- **Dec 24, 7:48 PM (B1311):** "all horses have dressage stats" and "all saddlebreds have boosted dressage stats": every horse has a sixth stat, Dressage, beside speed, jumping, turn, obedience and calm;
  it counts in the dressage test score (plus or minus 4 points, obedience plus or minus 2) and grows with dressage work;
  every Saddlebred starts 30 points ahead.
- **Dec 25 (B1210):** "on your horse inventory, show a small picture": each row of the Horses list shows a small picture of the horse as it looks now.
- **Dec 24, 7:49 PM (B1219):** while taming, Pet and Get on always go to the wild horse you are taming, never to one of your own horses that followed you.
- **Dec 24, 7:53 PM (B1330):** a newly tamed wild horse can be sent straight to a stall from wherever you are, with no ride home.
- **Dec 25 (B1330):** "you shouldn't have to ride home to put a newly-acquired wild horse in a stable - you could be very far away": a tamed wild horse can be sent home to a free stall from anywhere, also while riding it.
- **Dec 24, 8:05 PM (B1410):** you can feed hay, treats or grain from your bag to a wild horse, and each feed helps tame it (treats most).
- **Dec 25 (B1410):** "you need to be able to give hay/treats/grain to wild horses to tame them": a wild horse can be fed hay, grain or treats from your arms or bag, and each one raises its trust more than a stroke, a treat most.
- **Dec 25, 6:23 PM:** A foal is seen in the stall after it is born, needs extra care for two days as a foal, and then grows up (B1514).
- **Dec 25, 6:24 PM:** A two-hour warning comes before a foal is born, so the player can go to the stall and watch (B1514).
- **Dec 25, 6:27 PM:** Foals look like a combination of both parents (B1514).
- **Dec 25, 7:08 PM:** Foals look different on every breeding, even repeat breedings of the same parents, and each horse's lineage is tracked (B1532).
- **Dec 25, 7:18 PM:** Mer-horses can be bought underwater for 2000 to 2500 coins, much more than other horses (B1537).
- **Dec 25, 7:18 PM:** Mer-horses can also be tamed, but only after special treats have grown the bond (B1537).
- **Dec 25, 7:18 PM:** Mer-horses are very fast swimmers (B1537).
- **Dec 25 (B1537, the thread's picks within the user's ask):** the Kelp Stables sell mer treats to everyone, so the first taming has a source, while Mary still sells them only once you own a mer-horse;
  the mer-horses for sale cost 2,000, 2,250 and 2,500 coins by color;
  a full bond takes ten mer treats;
  and a mer-horse gallops at about 38 mph under the sea.
- **Dec 27, 1:06 AM:** a horse you sold can turn up again, keeping the name you gave it;
  possible, but unlikely: a 3 in 100 chance each time a horse seller's stock changes, for a horse sold at least 9 game days before, and you can buy it back with its name, coat and stats;
  a traveler may also ride it, about 2 times in 100 when their horse matches, and says its name (B1776).
- **Dec 27, 3:40 PM:** "need to be able to see in horse inventory that a mare is pregnant and how far along": the Horses list says when a mare is in foal and how far along she is (B1796).
- **Dec 27, 8:58 PM:** "can't fully tame a merhorse?": a mer-horse you tamed or bought is yours and is in the Horses list; it lives in the sea, so it does not count as the one horse you keep (B1537).
- **Dec 27, 9:04 PM:** "merhorses need to sell for much more": a mer-horse you bought sells for eight tenths of its price (1,600 to 2,000 coins), and one you tamed for 1,500 (B1823).
- **Dec 27, 9:04 PM and 9:05 PM:** a mer-horse sent to a stall "needs to go to stable in the sea": Send to stall puts it in a free stall of the Kelp Stables, never in the ranch barn (B1824).
- **Dec 27, 8:54 PM:** a pregnant mare can't be sold: "game should not allow".
  The Horses list says why where the Sell button would be (B1817).
- **Dec 27, 9:00 PM:** "need to be able to see bond of wild horse": a bar at the top of the screen shows how far a wild horse's bond has grown whenever you are near it (B1820).
- **Dec 27, 9:08 PM:** "foals emerge from the ground when born", "they already have tack on them when born": a newborn foal is on the stall floor beside its mother, with no tack on (B1825, B1826).
- **Dec 28, 10:16 PM:** a colt becomes a stallion and a filly becomes a mare 4 game days after you get it ("4 days should be the duration after acquired"); this also applies to the colts and fillies already in players' barns, counted from the day they were acquired (B1894).
- **Dec 29, 2:20 PM:** farms around the world have named horses of random breeds in their barn stalls (B1917).
- **Dec 29, 2:21 PM:** a Negotiate button at farms buys their horses or sells yours: you type a price, and the farmer accepts, counters or rejects it "based on game economics" (B1918).
- **Dec 31, 11:28 AM (B1997):** "The horse should leave the sale arena at 8pm too": the City Horse Market sells from 8 AM to 8 PM;
  after hours the horses in its sale ring, arena, round pen, wash rack and hitching rails are put away, the ones in stalls and paddocks stay, and no price card or Buy button shows.

## 11. Shows, championships and prizes

- **Design points 10, 11, 17-19:** jumping, dressage, barrel racing and racing; a jump timing bar; weekly rotating shows; shows townsfolk ask for; shows at places on the map.
- **Nov 26 (B45):** rails fall when hit.
  **(B85, B272):** fast turn only in barrels; races count down from 3.
  _(Status: built, awaiting your check)_
- **Dec 19, 2:07 PM (B235):** a town bulletin board announces a championship every 2-5 **game days** (not calendar days), with a time; win gems and coins.
  Gems are a new currency.
  Confirmed on device Dec 22.
  _(Status: confirmed by you)_
- **Dec 22 (B462):** prizes.
  Jumping and dressage: 1st 50 coins + 5 gems, 2nd 30 coins + 1 gem, 3rd 10 coins, nothing lower.
  Barrels: 1st 30 coins + 1 gem, 2nd 20, 3rd 10.
  Racing: same coins, no gems.
  _(Status: built, awaiting your check)_
- **Dec 22 (B465):** championships pay double.
  Every 3 game weeks an advertised final championship rotates through the four shows and pays triple.
  _(Status: built, awaiting your check)_
- **Dec 22 (B476):** the dressage final has a freestyle class (pick your moves, scored on accuracy): 150 coins + 8 gems, 110 + 5, 75 + 2.
  The set-moves class: 120 + 5, 90 + 3, 30 + 1.
  _(Status: built, awaiting your check)_
- **Dec 22 (B475):** repeat rounds pay less: the 2nd run drops 20%, the 3rd 25%, later runs 30%, each from the first run.
  (Gems on the first round only: thread's reading.)
  _(Status: built, awaiting your check)_
- **Dec 22 (B463):** dressage shows were "very complicated"; now a simpler guided test (thread's reading of an open card).
  _(Status: built, awaiting your check)_
- **Dec 22 (B464):** arena letters (A, B, C) larger and clearer.
  _(Status: built, awaiting your check)_
- **Dec 22 (B466):** talk to the show's director first, get a Start button, then 3 seconds before it begins.
  _(Status: built, awaiting your check)_
- **Dec 23 (B629):** starting any show takes you to the starting spot.
  _(Status: built, awaiting your check)_
- **Dec 23 (B542):** shows keep reasonable hours and can't start if midnight bedtime would interrupt them.
  _(Status: built, awaiting your check)_

### Grand Theater performances (Dec 23, B730-B739)

- **Dec 23, 7:46 PM (B730):** "Begin to build functionality to have horse performances at Grand Theater in the city."
  "Player will be a performer with their horse(s) at Grand Theater."
  The plan below was posted in the thread and the user answered "Good starting approach" (7:51 PM); 7:55 PM: "List all this in the design doc".
  _(Status: built, awaiting your check)_
- **Getting in (B731):** the Grand Theater's front door in the city takes you inside, on foot or riding: the backstage stable first (three box stalls, hay, tack trunks, the stage manager's desk and call board), then the stage.
  The house: a sand-footed stage behind a gilt proscenium with red velvet drapes and a valance, footlights and an orchestra pit, about 700 seats on a raked floor, a balcony, four private boxes, a domed ceiling with a chandelier, and a spotlight from the balcony.
  The stage door takes you back out to the street.
  _(Status: built, awaiting your check)_
- **Show times on the game clock (B732):** a matinee at 2 PM and an evening show at 7:30 PM every game day.
  Sign up with the stage manager (Marlowe) backstage from an hour before curtain until curtain; the house then fills and the act starts.
  Each show once a day.
  Nothing starts that could not end before midnight (the game-wide rule, B542).
  _(Status: built, awaiting your check)_
- **Three acts (B733):** dressage to music (ridden: walk, trot, collected canter, passage, piaffe, pirouettes, halt and salute),
  trick riding (ridden: canter, gallop the circle, jump the flower hoop, rein back, halt on the mark) and a liberty act (on foot, your horses loose and following you between the brass stage marks, then called in to you).
  _(Status: built, awaiting your check)_
- **What the player does (B733):** a cue card names each move with a beat bar; you do the move with the normal riding buttons (gait up and down, Dressage moves, Jump) or walk your horses to the lit mark before the bar runs out.
  Earlier in the window scores more.
  Thread's reading: the posted plan said "tap each cue on the beat"; doing the move yourself with the riding buttons keeps it real riding, so that is how it is built.
  _(Status: built, awaiting your check)_
- **Horses (B734):** the ridden acts use the horse you ride in.
  The liberty act takes up to three of your horses: the theater's horse van brings the ones you pick into the backstage stalls (20 coins a horse) and takes them home after the show.
  _(Status: built, awaiting your check)_
- **Scoring (B735):** cues hit and their timing make 70% of the mark, the horse's training 30% (Obedience and Calm for dressage, Speed, Jumping and Turn for trick riding, Calm and trust for liberty, plus 5% for each extra liberty horse).
  The mark gives 1 to 5 stars and the applause to match.
  _(Status: built, awaiting your check)_
- **Pay and stage fame (B736):** pay is by billing and stars: opening act 60 coins at 5 stars, featured act 90, headliner 130, star of the Grand 180, scaled by stars, plus 25% for the evening show; 4 stars add 1 gem, 5 stars 2 (one more as headliner or star).
  Good shows add stage fame (stars x 2; a 1-star show takes 2 away); billing moves up at 40, 120 and 300 fame, and the house fills from about a third to full as fame grows.
  XP with every paid show.
  _(Status: built, awaiting your check)_
- **Theater page (B737):** three-dot menu > Theater: today's show times, your billing and fame, your best show, and what each act asks of a horse.
  _(Status: built, awaiting your check)_
- **Both platforms (B738):** built once in the Unity project for iPhone, iPad and Android alike; the screens lay out from screen size and safe area.
  _(Status: built, awaiting your check)_
- **Dec 23, 7:55 PM:** the city's **Grand Theater** lets you perform with your horses: shows at 2 PM and 7:30 PM, sign-up backstage; acts are dressage to music, liberty (up to 3 horses) or trick riding, with cues tapped on the beat for 1 to 5 stars.
  Pay is about 20 to 90 coins, plus gems at 4 to 5 stars, and stage fame takes you from opening act to headliner.
- **Dec 25 (B1213):** "should not be able to move in a jumping competition before time starts": the horse stands still on the start spot through every show's 3, 2, 1 count.
- **Dec 25 (B1214):** "need to always be able to sprint when doing a race competition - regardless of hungry/thirsty" and "if hungry/thirsty, sprint resets faster, though": in a race lap or barrel round sprint always works;
  read as "a hungry or thirsty horse's sprint runs out sooner", it lasts 60% as long (an exception to B620 for races only).
- **Dec 25 (B1215):** "tight turns don't work well in barrel racing": in a barrel round the horse wraps a barrel at a lope or gallop on a circle of about 3 m, rating its pace into the turn, as a real barrel horse does.
- **Dec 25, 9:38 PM:** At the end of a barrel race, the horse stops by itself at the finish gate (B1582).
- **Dec 25, 9:37 PM:** Every event is randomized each time, where it makes sense (B1581).
- **Dec 25, 9:37 PM:** Hitting a barrel in barrel racing adds 5 seconds to your time (B1580).
- **Dec 25, 9:35 PM:** The dressage test's moves change each time (B1579).
- **Dec 25, 9:32 PM:** The jumping course is laid out in a logical order (B1578).
- **Dec 25, 9:31 PM:** Start in jumping takes you to the ring's entrance, then a 3-second countdown runs (B1576).
- **Dec 25, 9:39 PM (B1581, B1582):** a jumping round is the six numbered fences in order and then the finish flags, so it has a finish gate for the horse to stop at; it was as many fences as you could jump in 90 seconds.
- **Dec 25, 9:39 PM:** The horse stops by itself at the finish gate of every competition, not only barrel racing (B1582).
- **Dec 25, 9:38 PM (B1583):** "other townsfolk should race with you when you do a race competition": in the race lap the order over the line decides 1st, 2nd and 3rd; the old time limits (33, 39 and 50 seconds) only count when no rider is free to race.
- **Dec 26, 10:50 AM:** "Ccc should have same rules as other events", "And start/time rules", "Person running it has to be there, enough time to run it, etc": the Cross Country Course follows every rule of the other events, so its host must be there and there must be time to finish before you can start (B1690).
- **Dec 26, 11:20 AM (B1690, thread's pick under "Ccc should have same rules as other events"):** a cross-country round is 12 of 14 fences and a finish within 4 minutes;
  7 points for a clean timed jump, 4 for one the horse takes, 1 for a bad takeoff, 5 off for riding past a fence, up to 16 for speed;
  ribbons at 30, 60 and 90 and prizes as in jumping.
  It joins the championships and the Grand Final rotation after the one already announced.
- **Dec 26, 11:20 AM (B1690, thread's pick under "enough time to run it"):** a cross-country round starts only when about 4 game hours are left before the 8 PM close, enough for the whole course.
- **Dec 27, 9:13 AM:** rival horses in a race wear name tags (the horse's name and its rider's), so a horse you sold can be spotted there: "Yes"; a rival rides one about 3 times in 100 when their horse has its breed and coat (B1777, B1776).
- **Dec 27, 6:30 PM:** "jumping: needs to start at starting line, not fence": a jumping round starts with the horse on the starting line, not in front of a fence (B1576).
- **Dec 27, 6:30 PM:** "jumping fences are not logically positioned": the jumping course must follow a sensible order and line, like a real show-jumping course (B1578).
- **Dec 27, 6:35 PM:** "need to be able to quit a competition before finishing - in case you messed up": every competition has a way to quit partway through (B1805).
  A round that is quit has no score or prize and does not count, not even as a championship entry; the button asks once more first (our pick).
- **Dec 27, 6:41 PM:** "in jumping competitions, the more time left at the end, the more points you should be awarded" (B1807).: every 2 seconds left on the clock add 1 point, with no cap.

## 12. Economy, shops and goods

- **Design point 2:** coins are common, XP harder to get.
  **Dec 21 (B423):** XP is never money, only progress and levels.
  _(Status: built, awaiting your check)_
- **Nov 26 (B73):** start with 5 XP and 350 coins.
  _(Status: confirmed by you)_
- **Dec 21 (B422):** gems are rarer than coins and buy better items.
  _(Status: built, awaiting your check)_
- **Design points 4, 12:** coins buy tack, outfits, food, ranch upgrades;
  town shops sell treats (horse treats, people's snacks and elixirs with boosts, boosted horse food and water),
  tack, clothes, equipment (jumps, barrels, trailer) and garden supplies (seeds, watering can, rake, nutrients, grow elixirs);
  sell crops to the gardener.
- **Design points 30-39:** Frank gardener, Rosa horse seller, Juan breeder, Mary treats, Gary tack, Ray clothes, Mark equipment; Heather, the player and Liz (plus Willow) farms; Bob racetrack, Abby dressage, Hilary jumping, Olivia barrels.
- **Nov 26 (B80):** sell plants and resources to shop owners; a backpack (Bag) with sections.
  _(Status: confirmed by you)_
- **Dec 21 (B420):** shops sell their full lists.
  _(Status: built, awaiting your check)_
- **Dec 21 (B421):** collect resources around the world.
  _(Status: built, awaiting your check)_
- **Nov 26 (B82):** the farm stand shows CLOSED when closed.
  _(Status: confirmed by you)_
- **Dec 20 (B267):** buy and use all tack, including saddles and bridles.
  _(Status: built, awaiting your check)_
- **Nov 10 (tack):** choose Western or English at the start; once you collect more tack you can use either.
- **Nov 25 (B72):** English starter tack is saddle, bridle and martingale.
  **Dec 22 (B478):** martingales are free and come with the saddle.
  _(Status: built, awaiting your check)_
- **Dec 20 (B313):** user chose a **visible truck and two-horse trailer** for farther shows.
  _(Status: built, awaiting your check)_
- **Dec 22 (B426):** shopkeepers show pictures of what's for sale, not walls of text.
  _(Status: built, awaiting your check)_
- **Dec 22 (B427, B428):** ribbons and championships in the bag with day and time; XP shown in the bag.
  _(Status: built, awaiting your check)_
- **Dec 22 (B511, B601-B603):** every shop's walls and shelves show what it sells, "very descriptive/graphical/realistic"; layouts and building sizes vary, across the new towns too.
  _(Status: built, awaiting your check)_
- **Dec 23 (B550):** stores keep reasonable hours by the game clock.
  _(Status: built, awaiting your check)_
- ~~**Dec 23 (B740):** you can get a job in the city: many options at different pay, all horse-related.
  Built as twelve jobs at real city places, on foot or on horseback, pay 30 to 120 coins a shift, each with its own hours and level.~~ (replaced by the Dec 23 job list below, B744-B747)
- ~~**Dec 23 (B741-B743, thread's reading, user may change):** one job at a time, quit any time;
  one shift a game day;
  a shift is a set of stops done within its game hours, paid for the stops done;
  pay rises 5% every 3 shifts, up to 50%;
  shifts follow the bedtime rule.~~ (replaced by the Dec 23 job list below, B744-B747)
- ~~**Dec 23 (B740, user: "Good starting ideas", "List all this in the design doc"):** the city horse jobs, found under three-dot menu > Jobs:~~ (replaced by the Dec 23 job list below, B744-B747)
  - ~~On foot: **Stable hand**, Equestrian Center, 30 coins + 4 XP, 6 AM to 2 PM, 2 h, level 1 (muck out, water, hay nets, sweep, turn out ponies).
    **Pony ride leader**, City Zoo, 35 + 4 XP, 10 AM to 5 PM, 2 h, level 1.
    **Groom**, City Horse Market, 40 + 5 XP, 8 AM to 6 PM, 2 h, level 2.
    **Vet assistant**, Equestrian Center, 80 + 8 XP, 9 AM to 5 PM, 2 h, level 7.~~ (replaced by the Dec 23 job list below, B744-B747)
  - ~~On horseback: **Feed delivery rider**, Ida's Horse Feed, 45 + 5 XP, 7 AM to 3 PM, 2 h, level 3 (to the Equestrian Center, Horse Market, Zoo and Horse and Rider Plaza).
    **Mounted courier**, Post Office, 50 + 5 XP, 8 AM to 5 PM, 2 h, level 3 (4 of 8 city stops a day, then back).
    **Park ranger**, Botanic Garden, 60 + 6 XP, 7 AM to 7 PM, 2 h, level 5.
    **Riding instructor's assistant**, Equestrian Center, 70 + 7 XP, 9 AM to 6 PM, 2 h, level 6.
    **City tour guide**, Horse and Rider Plaza, 75 + 6 XP, 10 AM to 10 PM, 3 h, level 4 (Canal Bridge, Lantern Street, Grand Theater, Liberty Monument, City Museum).
    **Mounted steward**, City Stadium, 85 + 8 XP, 4 to 10 PM, 2 h, level 7.
    **Exercise rider**, Equestrian Center, 100 + 9 XP, 5 to 11 AM, 2 h, level 8.
    **Mounted police officer**, Police Station, 120 + 10 XP, 8 AM to 8 PM, 3 h, level 10.~~ (replaced by the Dec 23 job list below, B744-B747)
  - ~~A shift: press Start shift at the workplace in its hours (on your horse for riding jobs, on foot otherwise; the horse must be fed and watered).
    Stops show one at a time with an on-screen marker, distance (ft/mi) and direction, and an End shift button.
    Full pay and XP when every stop is done in the shift's game hours; otherwise pay for the stops done.
    Riding more than about a mile from the workplace ends the shift.~~ (replaced by the Dec 23 job list below, B744-B747)
- **Dec 23 (B744-B747, user's own job list, "1 shift total per day"):** the city horse jobs, under three-dot menu > Jobs.
  Hold **2 to 3 jobs at a time** (the game allows 3); **one shift per game day in total**, across all your jobs.
  No groom (same as stable hand) and no exercise rider; courier and feed delivery are one delivery job.
  _(Status: built, awaiting your check)_
  - **Stable hand** (on foot), Equestrian Center: help the big barns in the city: muck out stalls, hay, feed, water, brush, warm up horses for rides.
    30 coins + 4 XP, 6 AM to 2 PM, 2 h, level 1.
  - **Pony rides** (your horse), from the Horse and Rider Plaza: people throughout the city ride your horse (Carousel Plaza, Central Park, Public Library, Market Hall, Canal Bridge).
    40 coins + 4 XP, 10 AM to 6 PM, 2 h, level 1.
    Owning a pony pays 25% extra, bringing the pony 50% extra.
  - **Delivery rider** (horseback),
    from Ida's Horse Feed: a delivery-app style round;
    hay and grain to two city barns (Equestrian Center, City Horse Market, City Zoo, police stables),
    then lunch orders from Leo's Diner to three people (Courthouse, Library, Union Station, Riverside Apartments, Hospital, Bank),
    new each day.
    50 coins + 5 XP, 8 AM to 7 PM, 2 h, level 2.
  - **Stadium shop steward** (on foot), City Stadium: work the fan shop selling sports gear.
    55 coins + 5 XP, 12 to 10 PM, 2 h, level 3.
  - **Park ranger** (horseback), Central Park: ride the park making sure everyone is safe (a loop of six checks).
    60 coins + 6 XP, 7 AM to 7 PM, 2 h, level 4.
  - **Tour guide** (horseback), from the Horse and Rider Plaza: lead tourists around the city and tell them about its buildings (Canal Bridge, Lantern Street, Grand Theater, St. Mary's Cathedral, Liberty Monument, City Museum); a guide line at each stop.
    75 coins + 6 XP, 10 AM to 8 PM, 3 h, level 4.
  - **Riding instructor's assistant** (horseback), Equestrian Center: help riders train at the city barns.
    70 coins + 7 XP, 9 AM to 6 PM, 2 h, level 5.
  - **Vet assistant** (on foot), Vera's Vet Clinic: the city vet teaches you to care for sick horses and pets, with a lesson line for each case; paid for every patient healed (pay per patient).
    80 coins + 8 XP for six patients, 9 AM to 5 PM, 2 h, level 6.
  - **Mounted police officer** (horseback), Police Station: ride around the city as a police officer (seven patrol points).
    120 coins + 10 XP, 8 AM to 8 PM, 3 h, level 10.
  - Shifts: Start shift at the workplace in its hours (riding jobs on a fed and watered horse).
    Stops show one at a time with a marker, distance and direction; full pay and XP for all stops in the shift's game hours, otherwise pay for the stops done; pay rises 5% every 3 shifts at a job, up to 50%; nothing runs past closing or midnight (thread's choices, user may change).
- **Dec 24, 8:50 AM (B1070):** "shops that are closed cannot be entered.
  When approaching door, says it is closed and says hours", "that is in TOWN and CITY": a closed shop or city landmark can't be entered and its door shows its hours;
  city landmarks keep hours (museum 9 AM to 5 PM, bank 9 to 5, theater, opera, concert hall and cinema 10 AM to 11:30 PM, Equestrian Center 6 AM to 9 PM, and so on, in `ShopHours.cs`;
  thread's choice of hours, user may change),
  while the station, bus terminal, hospital, police, fire, hotel, apartments, parking garage, open plazas and the horse barns never close;
  shopkeepers keep their shop's hours.
- **Dec 24, 10:57 AM (B1072):** "why does your farmstand have hours if it is just pay as you go?": the self-serve farm stand keeps no hours; customers stop by day and night while it is open.
- **Dec 24, 8:20 PM (B1415):** "you should be able to do as many job shifts in a day as you can fit in": the one-shift-a-day limit is gone; shifts fit within each job's hours.
- **Dec 24, 8:12 PM (B1413):** "--but there was no one to tell these things": every job stop that names a person, animal or thing shows it at the stop, with the marker on it and a button to do the task there; stops that are just places (patrols, tour stops) still finish on arrival.
- **Dec 24, 8:24 PM (B1422):** "add city job as a farrier": a tenth city job, Farrier at Finn's Farrier, on foot, shoeing a tied horse step by step.
- **Dec 25, 5:31 PM:** Frank's shop sells a very wide range of plants, plant seeds, vegetables and vegetable seeds (B1508).
- **Dec 25, 6:57 PM:** There will be different kinds of gems with different values, used to build different things; some come from the Gem Mine and others from scuba diving (B1528).
  Not to be started until the user shares more notes.
- **Dec 25, 6:59 PM:** Workshop in Wild Oaks, with a smaller one in the city marketplace that offers fewer things, builds things from gems and other materials for less than buying them outright (B1529).
  Not to be started until the user shares more notes.
- **Dec 25, 5:31 PM (B1508):** How Frank's wide range works (built this way unless the user changes it): 61 kinds of plants as seeds, most also as half-grown starter plants, and vegetables, fruit and horse feed fresh by the basket.
  Fresh food costs twice what Frank pays for it, so nothing is worth buying to sell back.
  Every garden crop sells to Frank; Gus buys the food, Leo vegetables, Bea fruit, Cal herbs, Gwen flowers, and Ida oats and alfalfa.
  A horse is only offered crops that are safe for horses.
- **Dec 25 (B1524):** "If you buy scuba gear, you can go deep underwater and find seaweed and other items", "Collect those items" and "Different gems than the gem mine": the scuba set dives to the sea bed, where finds can be collected and sold;
  sea gems (pearl, black pearl, aquamarine, sea opal) are their own kinds and never found in the gem mine.
  The six sites, their finds and prices are the thread's choice, user may change.
- **Dec 25, 9:10 PM:** Things can be bought at every mall shop, and each sells goods that fit it, such as special horse items at the saddlery (B1568).
- **Dec 25, 9:09 PM:** No two mall shops share a layout, and their signs can be read from every angle (B1566, B1567).
- **Dec 26, 6:25 PM:** "Make sure this sign changes for any business when open or closed": every business's OPEN or CLOSED sign follows its hours (B1749).
- **Dec 26, 6:23 PM:** "Can still enter closed businesses (like the city horse market shop)": the City Horse Market, Rosa's and Juan's close at night like every other business (B1736).
- **Dec 27, 12:41 AM (B1727):** "Bridles still offensive looking": a bridle is always shown worn by a horse or a true-to-life horse's head, never as bare straps with a hanging loop of reins, in pictures and on walls.
- **Dec 27, 3:39 PM:** "you need to be able to buy different saddlebags for your pets (only one active) at rays clothing shop ( and other clothing shops) you should be able to buy backpacks  for your 2nd pet to be in": every clothing shop sells pet saddlebags, one in use at a time, and backpacks that carry a second pet.
  "yes on the backpack for small dogs" (3:43 PM): small pets ride in a backpack, and big dogs run alongside.
  Six saddlebags to buy beside the free brown one, and seven backpacks, are the thread's pick (B1795).
- **Dec 27, 3:44 PM:** "you should be able to buy toys for pets", "at adoption center, you can buy toys/food/bowls/treats": the Pet Adoption Center sells pet toys, food, bowls and treats (B1797).
- **Dec 27, 11:20 AM:** Delivery rider shifts start at 8 AM, when Ida's Horse Feed opens, not 7 AM, because closed places offer no jobs (B1782; the thread's fix, merged by the user in PR 1372).
- **Dec 27, 8:43 PM:** in the riding instructor's assistant job a button press no longer finishes a task: "you need to do and they need to do the action", so you and the student both do it, and it counts when both have (B1810).
- **Dec 27, 8:47 PM:** "tour guide - tourists need to ride their horses faster": the tourists in the tour guide job keep a faster pace on horseback (B1811).
- **Dec 27, 8:51 PM:** "need more than just 2 people when giving a tour": a tour has five tourists, riding two by two behind the guide (B1813).
- **Dec 27, 8:49 PM:** a new job, horse cart driver: buying a horse cart at Mark's Equipment unlocks it; you take people to different places, and "you get paid based on how far the ride is and for doing the job", so pay is a fee plus an amount for the distance (B1812).
  The cart costs 300 coins; a shift pays 40 coins and a ride 2 coins for every 100 yards, at least 5 (our pick).
- **Dec 29 (B1810):** the Dec 27 rule "you need to do and they need to do the action" holds for every job, not only the riding lessons: a job stop's button only starts the task, and it is done when you have done the work by hand or in the saddle and the person or horse it is about has done their part.
- **Dec 30, 9:21 PM (B1980):** the truck you buy at Mark's costs 1800 coins ("Increase price of truck at Mark's to 1800").
- **Dec 30, 9:21 PM (B1979):** horse trailers are hauled by heavier-duty trucks, and the truck you buy at Mark's is a heavy-duty one too ("For horse trailers, incorporate more heavy duty trucks hauling them", "Same for truck you buy at Mark's").
- **Dec 30, 9:36 PM (B1979):** only some of the trucks that haul horse trailers have dual rear wheels; the rest are heavy-duty pickups with single rear wheels ("Not all trucks should be dually").
- **Dec 30, 9:22 PM (B1979):** a truck or trailer a player already owns changes to the new ones too ("Update any existing truck/trailer owned by players in the game").

## 13. Rider, character creator and clothes

- **Nov 10-11:** design a male or female character, then the starting Morgan; name the player and the horse.
  Everything unlocked from the start (outfits, hair, skin, Morgan colors, tack).
- **Nov 11:** shirts: red plaid, blue plaid, a rearing-horse tee, a horse sweater.
  Pants: Western jeans, English jodhpurs, jean shorts.
  Shoes: short English boots, long Western boots with only one heel.
- **Nov 11:** girl hair: long, short bob, wavy long, wavy bob, braid, pigtails, ponytail, bun.
  Boy hair: pretty short, short ponytail, **no bald**.
  Colors include brown, black, blonde.
  Skin: white, black.
- **Nov 11:** hair on people, not horses.
- **Dec 19 (B225):** "you need to be able to see what you're designing" (B234).
  _(Status: built, awaiting your check)_
- **Dec 18, 9:21 PM:** MakeHuman for the player and named townsfolk, plus Rocketbox for background people (B135).
  _(Status: confirmed by you)_
- **Nov 26 (B76, B273):** more clothes at Ray's, everyday and show outfits; you change into show clothes for shows.
  _(Status: built, awaiting your check)_
- **Dec 22 (B432, B510):** a city clothing store (Nora's) with "many more options."
  _(Status: built, awaiting your check)_
- **Dec 22 (B433):** helmets and hats at the clothing stores ("no, proceed").
  **Dec 23 (B434):** hats sit properly on the head, not perched.
  _(Status: built, awaiting your check)_
- **Nov 26 (B77):** no human energy; stamina drains only if you run too long.
  _(Status: confirmed by you)_
- **Dec 21 (B431):** running on foot shouldn't need much energy.
  **Dec 22 (B461):** people use **no energy at all**.
  **Dec 22 (B455):** the person walks faster, not the horse.
  _(Status: built, awaiting your check)_
- **Dec 25, 9:52 PM:** The profile's hair colors include red (B1593).
- **Dec 25, 9:52 PM:** The rider stands higher on the profile screen, so the pants are easy to see (B1594).
- **Dec 25, 9:58 PM:** English and Western tack are two clearly different sets when you design your first horse, modeled on the real kinds but not copies of the user's photos (B1596).
- **Dec 25, 10:03 PM:** The starter horse in the profile creator is one of six breeds: Morgan, Quarter Horse, Paint, Thoroughbred, Standardbred or Appaloosa.
  All six also stay for sale in the shops (B1313).
- **Dec 25, 10:40 PM (B1313):** The starter's colors are its breed's own coats, and the breed is picked only when a new profile is set up, not later in Change look (the thread's choice, open to change).

## 14. Townsfolk and people

- **Design point 20 (B181):** each townsperson has one daily favor for a reward.
  _(Status: built, awaiting your check)_
- **Dec 19 (B230):** stablehands are in town, not on the ranch.
  _(Status: built, awaiting your check)_
- **Dec 19 (B290):** how many people are about varies and suits the time of day.
  **Dec 23 (B306):** "I already told you this": people thin out through evening and night.
  _(Status: built, awaiting your check)_
- **Dec 20 (B300-B304):** feet on the ground, no strange hand motions or bad faces; gestures "completely realistic for how normal people act."
  **Dec 23 (B307):** tone hand gestures down "a lot."
  _(Status: built, awaiting your check)_
- **Dec 23 (B308):** townsfolk faces, hair and outfits plain, "befitting a ranch town... basically unnoticed and not memorable."
  _(Status: built, awaiting your check)_
- **Dec 23 (B579):** town streets have people walking on them.
  _(Status: built, awaiting your check)_
- **Dec 23, 8:37 PM (B790):** travelers on horseback ride around the countryside in random, limited numbers; you can talk to them, get tasks from them and buy from them.
  Built as: 3 to 7 a game day, at most two near you at once, on the country roads from 7 AM to 7:30 PM, never in towns, farms or on the ranch; Buy, Sell, News and Errand (deliveries to a named person, or fetching gathered things).
  _(Status: built, awaiting your check)_
- **Dec 24 (B1050-B1053):** "city needs activity!
  Too desolate. cars, people, horses, etc.": the city gets moving traffic on the right with a light cycle at every crossing, sidewalk walkers who go around the blocks and cross at corners, and riders on horseback near the curb, all following the clock (busiest at lunch and after work, a few at night) and only in the blocks around the player.
- **Dec 25 (B1417):** a traveler in the city said "the city is a long ride to the northeast": travelers' news never names the place you are in, and directions are worked out from where you stand (just / a short ride / a good ride / a long ride, and one of eight compass directions).
- **Dec 24, 11:05 PM (B1436):** "Calm all that down across the board": every character's head tilts and hand motions stay calm and natural.
- **Dec 25, 9:29 AM (B1451):** "What is going on here?
  3 people standing in the street?": nobody stands or idles on a city street's asphalt; people step into a street only at crossings, and the build fails if a standing person's spot is on a street.
- **Dec 25, 12:33 PM (B1450):** "Hair does not look natural now": no strand cards that poke out past the hair's outline; the townsfolk keep the strand-textured hair until a closer-fitting pass is shown and accepted.
- **Dec 25, 12:33 PM (B1475):** townsfolk strand hair stays off until a before/after board shows it looking natural (user: "Hair does not look natural now").
- **Dec 27, 6:37 PM:** "there need to be people sitting in the theatre when watching movies at Majestic Cinema": both halls have a seated audience while a movie plays (B1806).
- **Dec 28, 9:45 AM:** no two people in view look the same ("Two identical people") (B992).
- **Dec 29, 12:10 PM:** nobody stands at a shop's counter while the shop is closed (B1900).
- **Dec 29, 2:13 PM:** townsfolk's clothing should be "seasonally accurate" (B1914).

## 15. Opening story

- **Nov 10:** after designing your character and horse, the story starts in New York City: over the shoulder of the player on the couch, the bustling city outside, a rubbery pastel-pink phone, a video of riding an old lesson horse at age five at great-grandma's farm;
  a text says she passed away and left you the farm, with photos of the farm 15 years ago and now run down.
- **Nov 10:** great-grandma **Nina** died and **Mom** sent the message.
  **Nov 11:** in beat 1, turn the phone so the screen faces you.
- **Nov 26 (B10, B54):** a full interactive prologue (apartment, phone, call, photos, drive to the farm), with good car-ride graphics.
  _(Status: confirmed by you)_
- **Dec 19 (B205):** a 3D, engaging, realistic opening with sounds.
  _(Status: built, awaiting your check)_
- **Dec 19 (B206):** a hint that the town is "magical or like another world," keeping the sea city secret.
  _(Status: in progress)_
- **Dec 19:** user chose a brandless free car, then the free generic car pack it supplied.
- **Dec 19 (B227):** the farm photos match the real barn and ranch.
  _(Status: built, awaiting your check)_
- **Dec 20 (B333):** the rider's face shows emotion during the call with Mom.
  _(Status: built, awaiting your check)_
- **Dec 23 (B582):** opening background sounds normal and simple, fit for New York City.
  _(Status: built, awaiting your check)_
- **Dec 23 (B586):** the opening can't be skipped the first time on a device or for the first profile; after that it always can.
  _(Status: built, awaiting your check)_
- **Dec 24 (B691):** nothing from the game's own screen shows during the opening (no coin or gem icons, no empty boxes); what people say comes in the speech bubble (sized to each statement since B694, below), ~~two lines at a time~~.
  _(Status: built, awaiting your check)_
- **Dec 24 (B692):** no spooky sound when the mystery of the ranch land is mentioned ("not helpful").
  The far-off siren is gone; the scene keeps only its plain, quiet city sounds.
  The long ringing chime on the drive in is gone too; only a short, soft, bright chime marks "like another world".
  _(Status: built, awaiting your check)_
- **Dec 24 (B693):** crying in the opening shows real tears: brows pinched up, lowered lids, trembling mouth, wet eyes and tears down the cheeks; moods blend smoothly, never snap.
  _(Status: built, awaiting your check)_
- **Dec 24 (B694):** in the opening, the speech bubble sizes itself to each statement ("It should adjust size based on the statement"; whole statement at once, also when it runs 3 or more lines) and never sits over the phone or other key imagery.
  _(Status: built, awaiting your check)_
- **Dec 24 (B695, B697):** the opening always ends by handing over to the game, and has a Skip button on every viewing after the first (see B586).
  _(Status: built, awaiting your check)_
- **Dec 24 (B696):** the car rolls smoothly to a stop when it parks; no twitch.
  _(Status: built, awaiting your check)_
- **Dec 24 (B699):** watching the opening again later in a game never moves you: when it ends (or is skipped) you are back where you were, at the same time of day, and the family car stays where you left it; only a new game ends at the ranch.
- **Dec 24 (B698):** Mom's two farm photos always show the ranch's barn and house from the front of the yard, never trees.
- **Dec 26, 11:13 AM:** The iPad gets the same 3D moving opening scene as iPhone and Android, "if memory allows it" (B1697).

## 16. Time, seasons, sleep and staying out

- ~~**Design point 9:** 24 live minutes = 24 game hours.~~ (replaced Dec 26: a game day lasts 48 live minutes, B1755)
- **Nov 26 (B78, B270):** seasons start in spring; you go to bed at midnight.
  _(Status: built, awaiting your check)_
- **Dec 23, 7:16 PM (B438):** "1 month for each season - 4 month year": each season is one game month of 28 game days (four 7-day weeks; the day count was the thread's pick), so a year is 112 game days.
  Replaces the old 7-day seasons.
  Grand Finals stay every three game weeks (21 days).
  _(Status: built, awaiting your check)_
- **Dec 22 (B474):** darkness follows the season: bright until at least 5 PM, sunset until 9 PM, fully dark at 11 PM.
  _(Status: built, awaiting your check)_
- **Dec 23, 1:16 PM (B436):** "Winter snow": winter on the classic look has snow on the ground, grass buried to its tips and snow-dusted brown leaves.
  Snow stays a little under pure white (about 233, 238, 245).
  _(Status: built, awaiting your check)_
- **Dec 23, ~1:30 PM (B449):** "Horse/person noticeably tromp through it": horses and people leave prints in the snow and kick up puffs.
  "Do not maintain the tracks memory for long for the sake of ipad": prints fade within seconds (9 s) from a small fixed pool (48 prints, 28 puffs), only near the camera.
  _(Status: built, awaiting your check)_
- **Dec 23 (B533):** "You can't start anything that you won't have enough time before midnight (bedtime) to finish - rule across the whole game."
  **(B542):** applies to shows, stores, lessons and trainers.
  _(Status: built, awaiting your check)_
- **Dec 23 (B514):** camp where you are instead of going home: 100 coins; at midnight you're asked to camp or go back to the ranch for free.
  _(Status: built, awaiting your check)_
- **Dec 22 (B406):** stay the night at a homestead for 5-15 coins.
  _(Status: built, awaiting your check)_
- **Dec 23, 4:11 PM (B646):** "No, I want it returned to the ranch": a car or truck left away from the ranch overnight is back at the ranch the next morning (the family car on the drive, the truck and trailer in the yard; not while a horse is in the trailer).
  _(Status: built, awaiting your check)_
- **Dec 24, 8:08 PM (B1412):** every place you can stay the night, in the city or anywhere in the world, has a visible spot for your horse: tying it out is free, and a stall costs 10-20 coins and includes feed, water and brushing.
- **Dec 24, 8:08 PM (B1412):** a lodging's horse that is tied out at the rail is not fed or watered overnight (it was before, at every inn); only the stall feeds, waters and brushes it.
  The stall costs 8 + 0.6 × the bed price, kept within 10-20 coins (10 at a camp or a cheap homestead, 17 at the Grand Hotel, 20 at the Crown Hotel).
- **Dec 26, 10:06 AM:** "should be a "sleep" button anywhere on your ranch when it's time": once it is bedtime, a Sleep button shows wherever you are on your own ranch, not only at the bed (B1661).
- **Dec 26, 10:11 AM (B1661):** "sleep from 9pm on ranch": the Sleep button anywhere on the ranch starts at 9 PM; the bed itself still lets you sleep from 6 PM.
- **Dec 26 (B1661, the thread's picks):** the Sleep button reaches 350 m from the farmhouse yard (where "Camp here" takes over), works on foot, riding or driving, and is hidden during a show or race.
  _(Status: built, awaiting your check)_
- **Dec 26 (B1689, the thread's picks):** three nights a week in winter, two in spring and fall, one in summer; between about 9 PM and midnight (from 10:30 PM in summer), for about 1.5 to 2.5 game hours, always over before midnight bedtime.
  They are seen from about a mile around the lookout, snow and rain stop first, and reaching the lookout after 6 PM tells you whether and when to expect them.
- **Dec 26 (B1689, the thread's pick):** the trees within 50 m of the Aurora Lookout tower, and to the north of it out to about 125 m, are cleared (one grew up through the tower), and map travel sets you down south of the tower, facing it with the northern sky behind.
- **Dec 26, 9:03 PM (B1755):** "make days last 48 real minutes, not 24": one game day lasts 48 real minutes, so a game hour is two.
  Replaces the 24-minute day of design point 9.
- **Dec 26, 9:15 PM (B1755, thread's pick):** what is counted in game days stays the same per game day: a full horse still lasts a day and a half on its feed and two and a half days on its water, so in real minutes it gets hungry and thirsty half as fast.
  Show rounds, sprints and elixirs keep their real length.
  A cross-country round now needs about 2 game hours before the 8 PM close, not 4 (replaces the 4 hours of B1690).
- **Dec 26, 11:04 PM (B1761):** "Clock should not run while looking at map": the game clock stands still while the map is open.
  Thread's pick: horses get no hungrier or thirstier meanwhile either.
- **Dec 26, 11:05 PM (B1762):** "Also when looking in bag": the clock, hunger and thirst also stand still while the Bag is open.
- **Dec 27 (B1771, the thread's pick):** no camping within 60 m of a shop's door in any town; ride out a little way to pitch the tent.
- **Dec 27, 9:45 AM (B1782):** "Should you be able to take a job at a landmark when it's closed?", then "Yes" to no: no job is offered at a workplace while it is closed; it says when its jobs open instead, and places that never close keep theirs.
- **Dec 28, 9:42 AM:** opening any menu pauses the game clock, as the map already does (B1835, B1761).
- **Dec 28, 10:17 PM:** "Seasons should last 12 game days each": a year is 48 game days.
  This replaces 28 days a season (B1895, B438).
- **Dec 29, 3:02 PM:** "Wake up time becomes 6am instead of 6:30am" (B1932).
- **Dec 31, 1:54 PM:** "it is a leaf": falling leaves never come near the camera; they drift down only beyond the player, so none shows as a glowing disk beside the head (B2009).

## 17. Sound

- **Dec 19 (B140, B141):** realistic sound driven by ground, actions and place, plus horse sounds.
  _(Status: built, awaiting your check)_
- **Dec 19 (B223):** no hissy, grainy or droning sound; no continuous background beds, only sparse single sounds over silence.
  User: "sounds is good for now."
  _(Status: confirmed by you)_
- **Dec 23 (B590):** sounds suit the time of day (no daytime birds at dusk or 9 PM).
  _(Status: built, awaiting your check)_
- **Dec 23 (B515):** water splashing when riding through water.
  _(Status: built, awaiting your check)_
- **Dec 23 (B623):** driving sounds like a vehicle, not hooves.
  _(Status: built, awaiting your check)_
- **Dec 24, 9:03 PM (B1405):** The game goes quiet when the iPhone or iPad is set to silent, like other games (thread's pick after the iPad turned out to be muted; user: "good choice on sound").
- **Dec 25 (B1428):** "horse breathing noises are strange - unnatural": horse breaths use real, dark recordings at a natural level, soft at light work and silent once the horse has cooled.
- **Dec 25, 12:41 PM (B1470):** owls and coyotes stay at night at the ranch ("We should have owls and coyotes at night!"); only sounds like human talking go ("Just not human talking").
- **Dec 29, 10:00 PM:** the voices heard at night at the ranch are "fine" as they are, so that item is closed with no change (B1470).
- **Dec 31, 11:27 AM (B1999):** "Tone down the noise of gates opening and closing": gate creaks and latches are quieter, heard over 12 m, and only one gate sound starts in any 0.9 s.

## 18. Camera

- **Dec 22 (B560, B561):** the camera never looks through buildings, walls or branches, anywhere in the game, including the truck camera.
  _(Status: built, awaiting your check)_
- **Dec 22 (B562, B563):** in barns, stalls, the ranch house and every tight space the camera keeps enough distance to move around easily.
  _(Status: built, awaiting your check)_
- **Dec 24 (B564):** "camera angles changing due to obstructions too jumpy": the camera eases (damped) around obstructions, holds its view with hysteresis instead of flickering past thin branches, and cuts only when a wall is at the rider's head.
- **Dec 24, 7:55 PM (B1408):** the camera stays at the angle you set; it moves only briefly to dodge trees or walls, then returns to your angle; riding through trees you must always see where you are going (B1407).
- **Dec 25 (B1408):** "camera angle keeps shifting after I put it somewhere I want it": the riding camera keeps the angle the player sets; it no longer drifts back behind the horse while moving, and it leaves the player's angle only briefly to get around an obstacle, then returns to it.
- **Dec 25 (B1407):** "camera angles while riding through trees still not working right - can't see where you're going": under trees the riding camera goes low under the branches just off behind the rider, looking along the way ahead, and leaves out the leaves near the lens, instead of trying to get out of the leaves (which swung it out to the side).
- **Dec 25 (B1507):** "camera still moving where I don't want it to move", "while entering a building", "needs to adjust perspective when something is in the way": the camera leaves the player's angle only when something solid really hides the rider, by the smallest slow move, and returns after;
  leaves, posts, rails and awnings never move it.
  This replaces the woods view of B1407 (going low under the branches): leaves in the way are left undrawn instead.
- **Dec 25, 7:05 PM:** On foot, the camera is behind the person, just like on the horse, not first person (B1526).

## 19. Device memory and performance

- **Dec 19:** the user's iPad is a 9th-gen iPad (A13, 3 GB); size memory for it.
- **Dec 20, 3:40 PM (B328):** "ipad crashes MUST be fixed."
  _(Status: built, awaiting your check)_
- **Dec 23 (B540):** draw what is visible, and don't keep what isn't visible in memory, for low-memory devices.
  _(Status: built, awaiting your check)_
- **Dec 23, 8:43 PM (B800):** memory is managed ideally everywhere, with the iPad (9th gen, 3 GB) as the first target (thread "Keep game memory low, especially on iPad").
  _(Status: built, awaiting your check)_
- **Dec 23, 8:43 PM CST (B800-B803, how):** "ensure ideal memory management overall but particularly for ipad."
  Memory now has its own work stream.
  Phone and tablet builds use no static batching, so each model is held once and nothing is copied.
  Far places keep their meshes out of memory until you come near.
  Every build logs its memory numbers.
- **Dec 24, 4:45 AM (B806):** coordinator ask: the three-dot list gets a Memory page (row 12) that shows memory now and the highest reached in each place, so play tests give real numbers.
- **Dec 24, 6:00 AM (B807):** textures stream within a memory budget per device, instead of being cut to a fixed size: sharper up close on the iPad, never blurrier than before far away.
- **Dec 26, 2:54 PM (B1728):** "Iphone getting hot - address."
  The game draws 60 frames a second only while the device is cool and keeps up, and an even 30 when it is warm.
  Picture size and shadows are cut only on a device that is already hot (thread's choice, open to change).
- **Dec 28, 5:36 PM (B1875):** "Go to cooler as soon as categorized as warm - and of course if hot."
  This replaces the Dec 26 choice to cut picture size and shadows only on a device that is already hot (B1728).
  Smooth follows the same rule, so it is 60 frames a second until the device is warm, no longer until it is hot (thread's reading, open to change).
- **Dec 30, 9:00 PM (B1974):** "Can't realistically go down to 5f/sec."
  A device that can't keep 20 of its 30 frames a second for twenty seconds draws less by itself, in two steps, and steps back after five good minutes.
- **Dec 31, 1:57 PM (B1974):** "Android back down to 8f/sec and lagging."
  The draw-less steps come after 10 seconds each instead of 20, also cut model detail and edge smoothing, and the second turns shadows off.
- **Dec 31, 2:00 PM (B2004):** "Still took 10+ secs of black screen to teleport to horse market."
  A map trip waits only for the buildings within 150 m of the arrival; the rest load after you land.
- **Dec 31, 8:59 PM (B2042):** "Android 3736 is unplayable because frames/sec is unstable and keeps going low."
  The draw-less steps switch on under 24 frames a second, go to a third step, keep the game at an even 30, and a step needed twice stays on for the rest of the play.
- **Jan 1, 2027 (B2042):** nothing that can wait is done on the main thread while you play.
  A building's walls are made solid on a spare core before it appears, nearby places load in the background and switch on a few each picture, and no script searches the whole world on a timer.
  Grass grows a strip a picture, the regular save is written on another thread, and the memory cleanup waits two minutes where there is memory to spare.
- **Jan 1, 2027 (B2042):** the draw-less step a device needed is kept for that device's next start, so a phone that can't draw the full picture starts at an even pace instead of finding its step again each time.
  Five good minutes still give a step back, and choosing a Frames setting on the Memory page starts from the full picture again.
- **Jan 1, 2027 (B2042):** "Was unplayable for 30 secs or so then settled down."
  The first look around a place is drawn behind the loading card, in the full and the Cooler look, so the stops it causes are not in play.
- **Jan 1, 2027 (B2042):** "Unresponsiveness still not fixed."
  Land that comes in is dressed by itself: nothing in play goes through the whole world again, and a job that must look at everything is spread over many pictures.
  Every script is clocked in the build, and the Memory page names what held the game up since it started.

## 20. Profiles, saves and accounts

- **Nov 26 (B7, B98):** centrally managed accounts with secure sign-up, email checks and MFA (accounts API built).
  _(Status: confirmed by you)_
- **Dec 19 (B164):** profiles, new games from the start, and saved progress on the device.
  _(Status: built, awaiting your check)_
- ~~**Dec 19, 2:38 AM:** "No cloud profiles yet": cloud sign-in is parked until asked.~~ (replaced Dec 27, 6:17 PM: cloud profiles with Unity Cloud Save, B1703)
- **Dec 26, 11:53 AM:** cloud profiles are back on the list as a todo: "what will it take to have cloud profiles? profiles that can be ported from device to device."
  Not started; this reopens "No cloud profiles yet" from Dec 19 (B1703).
- **Dec 27, 12:32 AM (B1765, B1766):** "Are ribbons properly being tracked in your bag??": saved text is kept whole, at any length, and every build checks that a ribbon won comes back from the save.
- **Dec 27, 6:13 PM:** cloud profiles must work for a public release, not only a family: "I need this to be able to be distributed".
  The service was picked at 6:17 PM (B1703).
- **Dec 27, 6:17 PM:** "okay, let's proceed with unity cloud save setup": cloud profiles use Unity Gaming Services, with Authentication for sign-in and Cloud Save for the saves, on iPhone, iPad, Android and Windows.
  This replaces "No cloud profiles yet" from Dec 19 (B1703).
- **Dec 27, 6:17 PM:** players can import the profiles already on a device into the cloud (B1799), move profiles from device to device through the cloud (B1800), and create new profiles once theirs are in the cloud (B1801).
- **Dec 27, 6:22 PM:** "so use unity player accounts using google?": sign-in is Unity Player Accounts, with Google on its page, and a new device can also join by a short code (B1703).
- **Dec 27, 6:20 PM:** why Google is the cloud sign-in: "people will need Google for Firebase, so Google makes more sense".
  A username and password, raised at 6:21 PM, is not used (B1703).
- **Dec 27, 9:12 PM:** cloud sign-in does not collect or store players' email addresses; asked whether the game should start asking for them, "no, leave it be" (B1703).
- **Dec 28, 9:49 AM:** players can choose to set a made-up name for their cloud account, with "Set my name" on the Account page; it is optional and shows in Unity's Player Management ("Do it") (B1839).
- **Dec 28, 9:50 AM:** the game also asks for that name when a player sets up their cloud profile, and they can skip it (B1839).
- **Jan 1, 7:08 AM:** "Use latest" on the Which save? page takes the copy with the most play time, not the newest date ("So it should be by play time I suspect"); a profile's date moves only while it is played (B2095).

## 21. Builds, CI and repository

- **Nov 10:** all game code in `mwtorq/ari_horse_game`; `main` is the default branch.
- **Dec 18, 8 PM:** `ongoing` restored as the working branch: feature branch → `ongoing` → `main`.
  The user merges `ongoing` → `main`.
  There is no `dev` branch.
- **Dec 18:** repo made public with branch protections (to clear the Actions billing lock): `main` needs a PR; `ongoing` blocks force-push and deletion.
- **Nov 29 (B114):** one IPA run in flight at a time; no cancel-and-redispatch loops ("STOP WASTING GH TOKENS"); `[skip ci]` on work-in-progress commits.
  _(Status: standing rule)_
- **Nov 27:** don't build IPAs while visuals fail the realism gate, unless the user asks.
- **Dec 19 (B146):** every build time or ETA comes with its linked GitHub Actions run ID.
  _(Status: confirmed by you)_
- **Dec 19 (B128):** threads watch their own builds and report results unprompted.
  _(Status: standing rule)_
- **Dec 22, 6:19 PM:** ETAs come from actual recent run times, not padded guesses.
- **Dec 22, 7:55 PM (B484):** PR titles and build names say what is in them, in player terms; never put `[skip ci]` in a PR title.
  _(Status: built, awaiting your check)_
- **Dec 23, 7:57 AM (B610-B612):** thread-branch pushes are Linux-only check builds; `[ipa]` asks for a preview IPA; `[shots: ...]` or `[no shots]` picks the stills; builds of `ongoing` always make the IPA and render no stills (user chose "Skip stills on ongoing").
  _(Status: built, awaiting your check)_
- **Dec 20, 11:07 AM (B341):** "keep the readme up to date."
  **Dec 23 (B640, B641):** the user chose a failing PR check that requires README changes with game changes.
  _(Status: built, awaiting your check)_
- **Dec 23, 10:37 AM:** before telling the user to merge a PR, check whether they already have.
- **Merging:** the user merges by day.
  Overnight on Dec 19 and Dec 23 the user let threads merge their own compiled PRs into `ongoing` (never `main`); "It isn't overnight anymore" (Dec 23, 7:02 AM) ended it.
- **Dec 23, 3:09 PM:** "You need to act on these failures yourself": the README thread watches every Actions run on `ongoing`, `main` and open PRs every 10 minutes, fixes what it can and sends the exact error to the owning thread otherwise.
- **Dec 23, 4:33 PM:** "every 10 ongoing PR, make ongoing->main PR": after every 10 PRs merged into `ongoing` (counted from the last `ongoing` → `main` merge),
  a thread opens the `ongoing` → `main` PR, titled with what players get, listing the PRs, after checking that the `ongoing` build is green and the README is current.
  The user merges it.
- **Dec 23, 5:38 PM:** "why did 425 contain 15 PR? the instruction was every 10": each `ongoing` → `main` PR holds exactly 10 PRs.
  It comes from a branch cut at the 10th PR's merge commit, checked by that branch's own build, without waiting for a later `ongoing` build.
- **Dec 23, 5:17 PM (B670):** "can we make readme check/IPA/APK one action with 3 steps?" / "parallel steps?": one workflow, `.github/workflows/build.yml`, with the README check, iOS and Android as parallel jobs, each its own check.
  Tags, caches and download pages unchanged.
  _(Status: built, awaiting your check)_
- **Dec 23, 9:29 PM (B812):** "Mitigate that" (about PRs that conflict on the same README and docs lines): README.md and the design decisions record are kept one sentence per line, and new or changed backlog rows and new decisions go in a per-PR change file in `docs/changes/`, which the build folds into the shared files after each merge into `ongoing`.
- **Dec 24, 2:00 PM CST (B1123):** Thread-branch check builds render only the `world-farm` stills by default, because the full 440 ran out of memory on the bigger world.
  Ask for the full set with `[shots: all]`.
  This replaces the default of all 440 stills on thread branches.
- **Dec 24, 3:20 PM CST (B1124):** Main saves its own Android Library cache as well as ongoing, so every download keeps its APK without a cold 60-90 minute import (coordinator's pick over skipping the APK on main).
- Dec 24, 5:15 PM CST (B1125): The Android Library cache leaves out Library/Bee and Library/Il2cppBuildCache, and main saves its own only when it has none; if eviction goes on, main's Android save is dropped (coordinator's pick).
- Dec 24, 5:42 PM CST (B1126): The Android build step's time limit is 120 minutes (was 90) and the job's is 145, so a cold import can finish (coordinator's pick).
- **Dec 25, 3:49 AM:** "Readme says through pr 494?": the README's "Status as of ...
  (through PR N)" line moves to each merged PR on its own, in the fold-docs job after every merge into `ongoing` (`tools/docs/readme_status.py`).
- **Dec 25, 3:51 AM (B1440):** "Use subbullets to describe things in readme instead of large walls of text" and "Do not cut content": README features are short bullets, each further sentence a sub-bullet, with nothing dropped.
- **Dec 25, 4:20 PM:** every `ongoing` → `main` PR title starts with `MAIN: ` ("rule: all main pr titles should be prefixed with "MAIN: "").
- **Dec 25, 4:17 PM:** whenever a run is mentioned, its build number is given with it ("rule: when you mention a run, also mention the build number").
- **Dec 25, 4:24 PM (B1494):** the game shows its build number ("Build N", the CI build number) on the title screen and the Memory page, on both platforms ("build in app?").
- **Dec 25, 6:26 PM CST (B1513):** The Android build cache leaves out Bee for real (deleted before saving), and every ongoing build that exported for iPhone renews the shared Unity cache, even when its Android half was replaced.
- ~~**Dec 27, 11:34 AM (B1787):** "yes, testflight": builds of `ongoing` also go to TestFlight as a signed copy, beside the SideStore IPA, which stays;
  TestFlight was chosen over Firebase App Distribution, asked for at 11:27 AM.~~ (replaced Dec 27, 12:25 PM, by Firebase App Distribution, because some testers are under 13)
- ~~**Dec 27, 11:55 AM:** the TestFlight copy uses the plain bundle ID `com.timberwilde.ahorsechapter`, the same as every other build, picked on a decision card (B1787).~~ (TestFlight replaced Dec 27, 12:25 PM, by Firebase)
- ~~**Dec 27, 12:21 PM:** iPhone and iPad testers get your own install link, not TestFlight or Firebase, because some testers are under 13 (B1787).~~ (replaced Dec 27, 12:25 PM, by Firebase)
- **Dec 27, 12:25 PM (B1787):** iPhone and iPad testers get the game through Google Firebase, not TestFlight, because some testers are under 13 ("testflight will not work due to beta testers under age of 13") and "connecting to a computer won't be an option for collecting device ID";
  picked on a decision card over our own private page;
  SideStore stays, and TestFlight is turned off.
- **Dec 27, 12:57 PM (B1787):** "I need you to generate that QR code": testers join on the iPhone or iPad by scanning a QR code of a Firebase invite link; it is shared privately, never on GitHub, and every tester group gets each `ongoing` build.
- **Dec 27, 2:53 PM (B1790):** "add flag allowing me to indicate if a build should notify testers. default to no.": testers see a Firebase build and get its email only when a pull request in it has the `notify testers` label.
- **Dec 27, 12:58 PM:** "one that never changes": testers join by one QR code for a reusable Firebase invite link, the same for every build; it is shared privately with families and kept off GitHub, because the repo is public (B1787).
- **Dec 27, 1:12 PM:** "yes, second QR code": the first code is scanned once to join, and the second opens the Firebase tester page, where parents register the iPad and install each new build (B1787).
- **Dec 27, 1:17 PM:** "a brief page with the two QR codes with instructions for parents to set this app up on an ipad": the page "A Horse Chapter: iPad setup for parents" is private until the user shares it, with dark text on white after "text is illegible" (B1787).
- ~~**Dec 27, 11:11 PM:** making the iPhone builds faster is a todo, not started until the user says go: "Mark this as a todo" (B1827).~~ Replaced Dec 28, 10:07 AM.
- **Dec 28, 10:07 AM:** "Start these optimizations": the three iPhone build speedups start now, and the world and screen checks stay as they are (B1827).
- **Dec 28, 11:54 AM (B1851):** "include in 1399": the move to version 6 of the Unity build step goes into PR 1399 with the other workflow fixes, after one test build.
- **Dec 28, 3:54 PM (B1866):** "can Android APK be added to Firebase?": yes, every `ongoing` APK goes to Firebase under the same rules as the iPhone version, beside the GitHub download.
- **Dec 28, 5:12 PM (B1870):** a build that goes to testers describes "EVERYTHING since the LAST release where notify testers was flagged" in Firebase, on iPhone and Android; builds only the owner gets keep the short list.
- **Dec 29, 3:50 PM:** the notes testers get with a build cover everything "since the last time notify testers was flagged yes", not only that build's own changes (B1934).
- **Dec 29, 6:08 PM:** while builds are being watched, a separate live page shows each build's progress, with the "time and detail of steps completed or in progress"; it is for "realtime visibility", with "limited need to historic record" (B1936).
- **Dec 29, 7:01 PM:** the Build progress page does "not show canceled builds", and "when waiting, show blocker build": a build that is waiting names the build it waits behind (B1936).

## 22. Assets, licenses and secrets

- **Nov 29:** free assets only unless the user approves a purchase.
- Never commit copyrighted reference art (other games' screenshots, covers, the breed chart) or licensed models; the Sleipner files were dropped and are never redistributed.
- Record every asset's license in `THIRD_PARTY_NOTICES.md`.
- **Dec 19:** Mixamo ruled out (no redistribution in a public repo); MakeHuman/MPFB (CC0) and Rocketbox (MIT) approved.
- **Dec 19:** allowed sources added at the user's OK: Sketchfab, Poly Haven, Quaternius, MakeHuman, Freesound, OpenGameArt, Kenney, and, for looking at reference shots only, PikPok and Steam.
- **Dec 19:** banned sound sources: Pixabay, Mixkit, BBC, Sonniss, ElevenLabs, and any non-commercial license.
- Never print or commit secret values, and never ask the user to paste one into chat.

## 23. How the user wants the work run

- **Nov 26:** track every ask and bug in the backlog with a B-ID, immediately, and update rows as work moves ("DO NOT LOSE TRACK").
  Move a row to Done only after the user confirms it live.
- **Nov 27-28; Dec 21, 8:08 PM; Dec 23, 6:49-7:06 AM:** no idling below 100%: keep working while builds run, never end a turn just to wait, don't pause for device tests ("Threads keep stopping when not done", "Do not allow them to go idle like that again").
- **Nov 28:** "No idle does not mean constant commits."
- **Nov 27:** "Stop" or "Pause everything" means everything; resume only when told.
- **Nov 27:** don't re-ask decisions already made; report what changed in the game, not which agents ran.
- ~~**Nov (handoff):** token and dollar estimates by phase.~~ **Dec 19, 1:16 AM:** estimates as percentages of the 5-hour, weekly all-models and weekly per-model limits, never dollars.
  **Dec 22, 8:22 PM:** earlier estimates ran "too high"; scale them down and calibrate with the user's meter readings.
- End answers with an honest confidence note.
- **Dec 19, 8:38 AM:** when a usage window runs out, resume in the next one; the same for weekly limits.
- **Dec 21-23 (models):** "Use fable for all agents until Thursday"; then "scale agents back to Opus from Fable"; then (Dec 22, 8:51 PM and Dec 23, 7:47 AM) "Use Fable when appropriate."
  **Dec 23, 1:57 PM:** "Start using Fable more now til 11am tomorrow to use it up."
- **Dec 23, 11 AM:** "I don't want apologies, I want action."
- **Dec 23, 12:57 PM:** a one-click status page of what's in progress, kept current.
- **Dec 23, 1:50 PM:** this record of every design decision, kept current, as a markdown file and a page.
- **Dec 23, 2026, 2:05 PM:** The complete backlog also gets its own page ("Complete backlog should also be an artifact link"), and it is kept up to date ("And keep it up to date"): the page is rebuilt from `docs/request-backlog.md` whenever rows change (B651).
  _(Status: built, awaiting your check)_
- **Dec 23, 4:27 PM:** "design decisions half hourly"; **Dec 23, 8:21 PM:** "design doc/whats in progress/backlog staying realtime": each new decision goes into this file in a docs PR within minutes, and the Design decisions, backlog and status pages are rebuilt within minutes of any change (B651).
  _(Status: built, awaiting your check)_
- **Dec 24, 7:57 PM (B1409):** "backlog/design doc/whats in progress MUST be kept up to date", "as things are handed off to threads": each ask goes on the In progress page when it is handed to a thread, and into the backlog and design decisions within minutes, not only when its PR merges.
- **Dec 24, 7:58 PM (B1409):** the "What's in progress" page is called "In progress".
- **Dec 24, 7:58 PM (B1409):** the "Complete backlog" page is called "Backlog".
- **Dec 24, 9:09 PM (B1426):** "in between": work stays at full pace until the 1:40 AM CST reset, then about three threads keep going on the top items (sign legibility, panel overlays, camera) and the rest pause, so the weekly limit lasts until Dec 31.
- **Dec 24, 10:17 PM (B1435):** "rule: that can't happen anymore and must be kept realtime up to date": the In progress page must never get messy again, and it is kept current in real time.
- **Dec 25, 8:49 AM (B1447):** before any message says a PR is open or ready to merge, its live state on GitHub is checked in that same turn, never taken from memory.
- **Dec 25, 9:56 AM (B1457):** when any time estimate given to the user will be missed, the user is told at once with the new estimate and the reason, and threads report estimate changes to the coordinator right away.
- **Dec 25, 10:21 AM (B1458):** all six running threads keep going at full pace even if the weekly limit runs out before the Dec 31 11 AM reset (chosen over pausing the gem mine and strand hair).
- **Dec 25, 12:12 PM (B1474):** the In progress page keeps the same look as the Design decisions page (green header band, cream background, Libre Franklin), and is refreshed with every update.
- **Dec 25, 1:38 PM (B1480):** an ongoing → main PR is opened the moment the 10th PR since the last batch merges into ongoing; batches must never fall behind again.
- **Dec 25, 2:14 PM:** A Builds page lists every recent IPA and APK, newest first, with download and run links and a plain line for each feature or fix it covers, and it is kept up to date as builds are monitored (B1481, B1482).
- **Dec 25, 2:39 PM:** The Builds page lists only builds that make an IPA or APK you can install, and its top shows the latest IPA and the latest APK, each with its download link and the time it was generated (B1481).
- **Dec 25, 4:17 PM:** Every mention of a GitHub Actions run also gives its build number (B1500).
- **Dec 25, 4:20 PM:** Every ongoing → main PR title starts with "MAIN: " (B1501).
- **Dec 25, 4:34 PM:** The In progress page's "Needs you" list holds only PRs that are still open, and it is rebuilt from live PR states on every check rather than added to (B1503).
- **Dec 25, 5:12 PM:** Every thread works on Opus 5.6, the coordinator stays on Opus 5.5, and nothing uses Fable until the user says so, because it adds to the weekly limit (B1505); this replaces the Dec 21-23 lines on models.
- **Dec 25, 5:16 PM:** Every iPhone and Android download is posted in the project chat the moment it is up, with its build number, link, what it has and what it lacks, and a canceled or replaced download build is reported right away (B1506).
- **Dec 25, 6:14 PM:** The Builds page has a filter by IPA or APK, like the Backlog page's (B1481).
- **Dec 25, 7:25 PM:** The In progress page uses sub-bullets, never blocks of text (B1544).
- **Dec 25, 9:06 PM:** Every thread is named for the area it covers, not for its current task, and keeps that name (B1565).
- **Dec 26, 11:14 AM:** "STOP letting In Progress, Builds, Backlog, Design Decisions fall behind!": all four pages are refreshed within minutes of every new ask, decision or merge, not only on a timer (B1409).
- **Dec 26, 11:21 AM:** To "stretch it a bit" on the weekly limit, threads work leaner: fewer test builds and changes batched together, with every thread staying on Opus ("good on the leaner/test builds/batching").
- **Dec 26, 11:17 AM:** The realtime rule for all four pages is in the project instructions, so every session follows it: each page changes in the same turn as the ask, decision, PR, merge or build ("realtime as I said!", "This must [be] the last time I have to ask") (B1409).
- **Dec 26, 11:25 AM:** "Design Decisions needs to be easier to peruse", "Do not.lose content": the page opens with the newest decisions, folds each area, shows each decision as one line with its details under it, and keeps every word (B1698).
- **Dec 26, 2:04 PM:** "cancel 3470 and 3471": waiting builds that a newer build already covers are canceled, so the newest one runs sooner.
  Check build 3464 was canceled the same way at 2:15 PM ("what is the point of build 3464 if 3466 is done?").
- **Dec 26, 2:51 PM:** "Skip this build so we get cinema fix": the rest of build 3473 was canceled so that the next download carries the Cinema fix.
  At 2:55 PM the user also picked "Cancel 3484" on a card, in favor of build 3486, which has the same fix and everything merged after it.
- **Dec 26, 3:10 PM:** "in progress header is a wall of text again": the header of the In progress page is one short line, and every update goes into the page's sections (B1735).
- **Dec 26, 4:54 PM:** "that build is not needed", "3524 also not needed": check build 3520 and the Android part of build 3524 were dropped, because newer builds cover the same changes.
  Build 3520 had already passed when the cancel reached it.
- **Dec 26, 5:14 PM:** "cancel 3532", "cancel other check builds running", "3513 and 3535 should be only builds running right now": check builds 3532, 3536 and 3537 were canceled so that the two download builds run alone.
- **Dec 26, 5:21 PM:** "I won't merge 1344 so you can get pet adoption process in it", "make 1344 and 1345 one pr", "put 1346 in 1344 too": work that is ready at about the same time goes into one PR with one check build.
  PR 1344 carried the streets below the Observation Tower, the Old Horseshoe Tavern, the exhibit floor and the new pet adoption steps (merged 5:43 PM).
- **Dec 26, 5:43 PM:** "main now": a MAIN PR can open before its 10th PR when the user asks.
  MAIN PR 1347 held the 9 PRs from 1327 through 1344, and the count started again at 0.
- **Dec 26, 5:53 PM:** "yes" to canceling the pets' picture check, build 3545, and at 5:57 PM "I canceled 3535 after ipa download": the pets are checked in download build 3541 instead.
- **Dec 26, 6:30 PM:** "Put all this work in one pr": PRs 1348 (pets in the car seats), 1349 (the dark box after a crash) and 1350 (closed shops, signs and Sports Center walls) are combined into PR 1350.
- **Dec 26, 6:38 PM:** "Cancel 3546": build 3546 is not needed, because the newer build 3548 carries everything in it.
- **Dec 26, 6:59 PM:** "You didn't let me know about 3541", "Now actually DO for 3548": the user is told within minutes when each download of a build is ready (iPhone and iPad, Android, Windows), each with its link.
- **Dec 26, 7:51 PM:** "I am going to cancel 3554 so the build from this fix supercedes it", and at 7:57 PM "cancel 3548": builds 3554 and 3548 give way to build 3556, which carries the closed-shop fix, the mer-horse horns and everything in the older two.
- **Dec 26, 7:59 PM:** "rule: from now on, when I give you a series of additions/updates/fixes/bug requests/etc., consolidate them all together into a single PR if at all possible": requests that arrive close together go into one PR, even when several threads do the work (B1754).
- **Dec 26, 8:32 PM:** "cancel call but 3556, 3560": only the two download builds keep running, so check build 3558 was canceled.
- **Dec 26, 9:10 PM:** "I canceled 3560": build 3561 replaces it and carries both the full-screen exhibit panels and the 48-minute day.
- **Dec 26, 11:11 PM:** "I canceled them": check builds 3562, 3563 and 3564 were dropped, so that only the download build with the evening's combined PR 1359 runs.
- **Dec 26, 11:34 PM:** "3565 canceled": download build 3565 was failing on a faulty screen check, and build 3568 replaces it with the fix (PR 1361).
- **Dec 27, 1:02 AM:** "One pr": the night's fixes (shop doors, Yield signs, ribbons, coat hooks, Jack Russell coat, bridle pictures) all go into PR 1364 (B1754).
- **Dec 27, 9:17 AM and 9:51 AM:** "No check build", "No chk build": the race name tags (PR 1366) and the notice fix (PR 1369) went straight to their PRs, and the download build tests them (B1777, B1784).
- **Dec 27, 9:23 AM:** "Cancel 3572": it had already failed on a one-line error in the race name tags, fixed by PR 1367.
- **Dec 27, 10:26 AM:** "3575 canceled": build 3576 replaced it, with the same changes plus the dogs fix (PR 1370).
- **Dec 27, 11:18 AM:** "one PR - 1371 & 1372": the delivery rider shift fix and the classic-style shine fix go in one PR, so PR 1372 carries both and PR 1371 was closed (B1754).
- **Dec 27, 12:50 PM:** build 3582 was canceled by the user, as asked, because the build from PR 1376 has the same game and hides the Firebase download link from the public logs (B1787).
- **Dec 27, 1:18 PM:** "make 1377/1378 one PR": the martingale strap fix and sending builds to all Firebase tester groups went in together as PR 1377 (B1754).
- **Dec 27, 1:46 PM and 1:48 PM:** "make it one pr", "single check": the iPad crash fix, English tack, horses that stay out and jumping while running all go in PR 1379 (PR 1380 closed), with one check build, 3587, instead of two (B1754).
- **Dec 27, 2:17 PM:** "In Progress wall of text issue again", "that cannot happen again.": each item on the In progress page is one or two short lines, replaced when it changes and never added to.
- **Dec 27, 3:37 PM:** "next build will go to testers": the next download build emails the testers, by the `notify testers` label (B1790).
- **Dec 27, 3:41 PM:** "cancel 3591 so next PR will make the whole build", "cancel 3590": the next PR (pet saddlebags, backpacks and the mare in foal line) makes one full build that also carries PR 1383 (B1754).
- **Dec 27, 6:45 PM:** "one PR for all this": cloud profiles, the ranch and show fixes, the cinema audience, skating and the City Pool all went into PR 1386, and PR 1387 was closed into it; at 7:05 PM the user chose "only 3594" for its check build, so the download build tests the rest.
- **Dec 27, 7:25 PM:** "canceled 3596": the user stopped download build 3596 (run 52199731109) after its Windows part failed on the City Pool's floor; PR 1389 fixes it, and build 3599 (run 52202286102) carries the whole batch.
- **Dec 27, 9:23 PM to 9:25 PM:** "in progress outdated again!", "How do we ensure it happens?": the In progress page is no longer kept by hand from the project chat;
  it is rebuilt from the live pull requests, builds and threads on the same 10-minute sweep as Backlog and Design decisions, and an hourly task restarts the sweep if it stops ("yes").
- **Dec 29, 4:01 PM (B1935):** "Estimate changes are good": usage is estimated as working minutes per thread times a rate measured from the user's meter readings, never from token guesses;
  minutes come from logged actuals of similar work;
  one middle figure with a range of half to double;
  combined estimates add middles, never high ends;
  unapproved builds and fix rounds are listed separately;
  every finished piece of work logs estimate and actual;
  rates are measured again when the plan or model mix changes.
- **Dec 29, 3:59 PM (B1935):** "Note I am now on an Ultra license, not Max": meter rates measured before this (on Max) overstate usage and are not used for percentages until measured again.
- **Dec 29, 9:12 PM (B1935):** "You said 9:20", "Bad estimate": a clock time or ETA comes from the same table of working minutes as a usage estimate.
  It is the time now plus the table's minutes, said to the minute and never rounded up to a tidy time, with no buffer added; build time is added only when a build is part of the job, taken from the last run of that kind.
- ~~**Dec 28, 3:08 PM:** the whole history of the work (all prompts, instructions and decisions) is saved as markdown in the repo every Monday, with private details left out because the repo is public (B1858).~~ Replaced by the Dec 29, 2:50 PM line below: it runs daily now.
- **Dec 29, 2:50 PM:** the history archive runs "daily at 5am until further notice", not weekly; it still saves all prompts, instructions and decisions as markdown, with private details left out (B1858).
- **Dec 29, 2:54 PM:** "No matter its timing, archive should always be since last archive run" (B1858).
- **Dec 28, 3:16 PM:** each weekly archive run puts its markdown on a branch named archive, opens a PR and merges it into main by itself; a new session must be able to pick up the work from those files (B1858).
- **Dec 29, 2:48 PM:** "Kick things up to use Fable where appropriate til Thurs": until the weekly reset on Thursday, Dec 31, 11 AM CST, threads use Fable where the work gains from it.
- **Dec 29, 2:52 PM:** "All things being worked right now should land in one pr", with the work spread "across appropriate threads" (B1754).
- **Dec 29, 10:06 PM:** the estimates log (each estimate beside what the work really took) is kept as a page the user can open, not only as a file (B1944).
- **Dec 29, 10:04 PM (B1935):** "But you've been overestimating": the row of the minutes table is picked by the size of the change, not the subject, and while the cause is unknown only the fix row is quoted; the job is quoted again once the cause is found.
- **Dec 29, 10:08 PM (B1935):** "Are you using this data to further tweak future estimates?": yes, by rule.
  Every finished job is one line in the estimates data, and each row of the minutes table is recomputed as the median of its jobs every time a line is added.
- **Dec 31, 4:35 PM:** The 85% realism pass runs on Fable, but this pass may use at most 35% of the weekly Fable limit, then switches to Opus (user: "Resume Fable-based work on getting all elements up to 85% realism", "Do not allow Fable usage to exceed 35% for the week", "In this pass"; B2036).
  The user can't read the meter for threads, so the thread budgets about 350 thread-minutes from past readings (thread's reading).
- **Jan 1, 7:40 AM:** Every mention of a PR, build or run, in posts, pages and docs, links to it on GitHub (B2112; user: "Every reference to any PR or build or run should have a link to it.
  Rule.").
- **Jan 1, 8:09 AM:** Every GitHub link on a project page opens in the GitHub app, the way chat links do: each link carries target="_blank" rel="noopener" (B2119; user: "All artifact github links open in github app.
  Rule.").

## 24. Decisions still open

- The user's go/no-go on Unity against the 70% bar (Swift app retirement waits on it).
- Classic look versus the new drawn Style as the default for release (both ship behind the switch now).
- Asset purchases (none approved).
- Fate of the old SceneKit PRs 42-49.
- ~~Pink hay in the tack room (B633): which Style it shows in.~~ Settled: it was a bug, fixed for both styles and confirmed by you on Dec 23 (see section 6).
- **Dec 27, 6:31 PM:** cloud saving for children before a public release: Unity asks for verified parental consent where the law requires it.
  The game doesn't check for it, and the privacy policy doesn't claim it does.
  The policy also has no mailing address or phone number yet, which US children's privacy law expects.
  Both need settling before cloud saving opens to children under 13 (B1703, B1803).
