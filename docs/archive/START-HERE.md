# Start here: pick up A Horse Chapter where it left off

Updated Dec 28, 2026, 3:23 PM Central. A new copy is made every Monday.

This page is enough to resume the work in a new session, with any assistant. It gives the state of the game, what is
unfinished, and where every prompt, instruction and decision is kept.

## How to resume

1. Read [the repo rules](instructions/repo-rules.md) and [the project instructions](instructions/project-instructions.md). They are standing orders from the user. When two rules disagree, the newer one wins.
2. Read "What was happening" and "Not finished" below.
3. Before you change a part of the game, look it up in [the design decisions](decisions/design-decisions.md) and [the backlog](decisions/request-backlog.md), so that nothing already decided is asked or undone.
4. Work on a branch from `ongoing`, and open the pull request into `ongoing`. The user merges.
5. This page is a weekly copy. Check GitHub for anything newer than the date above.

To give this to a new assistant, paste: "Read docs/archive/START-HERE.md in the ari_horse_game repo, follow its steps, and tell me what is unfinished before you start."

## What the game is

- A Horse Chapter is a realistic 3D horse game for iPhone, iPad, Android and Windows PC, all from one Unity 6.3 project in `unity/`.
- The older Swift app (`HorseGame/`) and web version (`web-3d-game/`) are kept for reference.
- The [README](../../README.md) lists every feature. The [42-point design](cursor/game-design-42.md) is the full scope.

## Where the code stands

- `ongoing` is the working branch, at `c1b2218c`. `main` gets a pull request titled "MAIN: ..." after every 10 merges.
- Latest download: [unity-dev-latest](https://github.com/mwtorq/ari_horse_game/releases/tag/unity-dev-latest), build 3620 ([run 52381005883](https://github.com/mwtorq/ari_horse_game/actions/runs/52381005883)).
- Builds run on GitHub Actions only, from `.github/workflows/build.yml`. There is no Mac.

## What was happening

Written Dec 28, 2026, about 3:25 PM Central.

- The latest finished work is PR 1402 (reins, horseshoes, notice board) and PR 1403 (horses solid on foot, martingale strap, dogs settling). Both are merged into `ongoing`. Build 3620 (run 52381005883) and build 3621 (run 52383886477) were making their downloads.
- The user tests each download on iPhone, iPad, Android and PC, and reports problems in short messages, often with a screenshot. Each batch of reports becomes one pull request.
- Every build goes to a Firebase group with only the user in it. Other testers get a build, with an email, only when a pull request in it has the `notify testers` label. Add that label only when the user asks.
- Gem building (B1528, B1529) is noted but not started: the user said more notes are coming.
- Cloud profiles work on all four platforms. The optional cloud name still needs the user's check in Unity's player list.
- The user is exporting the older Cursor chat and documents, to be added under `cursor/original/`.
- This copy of the prompts is not complete yet. Parts of the project chat from Dec 19 to Dec 27, and most messages written inside single threads, are still being added.

### Open pull requests

None.

### In `ongoing`, not yet in `main`

- [#1402](https://github.com/mwtorq/ari_horse_game/pull/1402) Reins stay with the rider in turns and are gone once you get off, horseshoes stay on the hooves, the town notice board closes with a tap, and nothing flickers in the empty pet backpack
- [#1403](https://github.com/mwtorq/ari_horse_game/pull/1403) Horses are solid on foot and are not pushed when you walk into them, the martingale lies on the neck instead of sinking in, and dogs settle at the nearest free spot instead of spinning in place

## Not finished

42 backlog items are open, planned or in progress. Details are in [the backlog](decisions/request-backlog.md) under each ID.

- **B1858** A weekly archive of the project's whole history in the repo, every Monday (planned: to-do, not started; waits for the user's go)
- **B1528** Different kinds of gems, with different values, used to build different things (noted, not started: the user said to wait for more notes)
- **B1529** Workshop in Wild Oaks, and a smaller one in the city marketplace, builds things from your gems and materials (noted, not started: the user said to wait for more notes)
- **B1470** Voices still heard at night at the ranch (Android build 2559, 10:19 PM; "still hear people talking in background (stablehands?) at 10pm") (open: source not found yet. No character has recorded speech, the theater murmur plays only inside the hall, and the ranch's night clips (owls, crickets,...)
- **B1450** City and town people look odd: wet plastic skin and clothes, shell-like hair, washed-out eyes, walkers bump into the camera (in progress)
- **B1129** The sign legibility check (B1425) in the build finds pillow: it runs with `python3 -P` instead of `-I`, which skipped the user site-packages where pip had just put pillow (failed in ongoing build 2064, run 51717598773) (Builds)
- **B1134** Mer-horse horn and fluke: the horn read as a flat, glaring white cone and the fluke as small and thin in the Dec 25 stills (run 51710563640). Horn now ivory with a softer glow and a deeper spiral; fluke about 10% longer and 20% wider. (Breeds thread)
- **B1128** Android APK job gets the same 16 GB swap file as the iOS export, so its Gradle step no longer runs out of memory (exit 137 in main run 51698597931) (Builds)
- **B1127** Ongoing compiles again: the campfire embers' glow texture gets its own name in WorldTown.cs (PR 830 reused `glow`, error CS0136) (Builds)
- **B1126** APK build step may run 120 min (job 145) so a cold Android import after the cache change can finish and save a full Library (ongoing run 51675209877 timed out at 90) (Builds)
- **B1125** Android Library cache smaller (without Library/Bee and Library/Il2cppBuildCache; key v2) and main saves it only when it has none, so the ongoing Android cache stops being evicted by GitHub's 10 GB limit (ongoing run 51675209877 found none 20 min after a 6.7 GB save) (Builds)
- **B804** Same ask: next memory steps (open)
- **B140** Prep realistic sound driven by ground, actions and environment (first set live (PRs 54, 56, 61; run 50453268861); user: "sounds is good for now" (Dec 19). Still to add: tack, drinking, gate and pump sounds, breathing loops,...)
- **B141** Horse sounds too (first set live (PRs 54, 56, 61; run 50453268861); user: "sounds is good for now" (Dec 19). Still to add: tack, drinking, gate and pump sounds, breathing loops,...)
- **B12** Horse + rider match storyboards / realism (in progress in Unity: MakeHuman riders seated astride (B134, B142), paint horse and Akhal-Teke (B131, B132); open parts are gaits (B144), jumping (B145), faces...)
- **B124** Unity M1 look pass toward concept 04a: lane, leafy trees, soft grass, wildflowers, barn battens, white paint, lighter sky (in progress as the realism work: trees (B167), matte ground (B189), walk-in barn (B161), country-town restyle (B198); judged against concept 04a and the 70% bar)
- **B144** Horse gait of both horses is not realistic enough (in progress)
- **B145** Jumping is unrealistic (in progress)
- **B147** Akhal-Teke facial features are frightening (in progress)
- **B149** Cache the Mac side of the build (measured: no saving found)
- **B150** Vast world map in Unity, from the detailed render with the drawn sketch as the anchor (in progress (world map thread))
- **B206** "Include in the opening story something about the town being...magical or like another world" (in progress (opening thread))
- **B233** "ipad crashes after profile info" / "after Nana's horse naming also" (9th-gen iPad, 3 GB) (fix in progress)
- **B641** Keep the README current automatically (coordinator follow-up to B640) (README check workflow + PR template, in the B640 PR)
- **B522** "Signs indicating things like \"horse crossing\" in town" (in progress (world map thread, Dec 23))
- **B523** "Expand the world to have additional small towns scattered around" (in progress (world map thread, Dec 23))
- **B524** "Need to be able to fully explore caves" (in progress (world map thread, Dec 23))
- **B525** "Distance should be miles not km" (in progress (world map thread, Dec 23))
- **B526** "Hilltop Cave - can't enter?" and "Mossy Cave keeps preventing me from entering - resets me to outside cave" (in progress (world map thread, Dec 23))
- **B527** "Drove through a tree" (in progress (world map thread, Dec 23))
- **B528** "Can't enter buildings in sea city" / "All buildings in sea city should be enterable" (in progress (world map thread, Dec 23))
- **B529** "More places in sea city" (in progress (world map thread, Dec 23))
- **B671** Small towns at 60%: lanes are plain dirt (in progress (world map thread, Dec 23))
- **B672** Cave dressing still simple (coordinator, Dec 23) (in progress (world map thread, Dec 23))
- **B674** "city should be 6x bigger than it is, taking up NE corner"; "as city is expanded, notate the landmarks in the city on the world map. Don't show them in game until explored." (user, Dec 23) (in progress (world map thread))
- **B675** "make it all 165ft and in view. regions found when you step inside them" (user, Dec 23) (in progress (world map thread))
- **B687** Winter far tundra hills read flat gray (seasons thread, Dec 23) (open (world map thread))
- **B688** "expand world to 6mi on each side, 36 sqmi / adjust/fill in with the new elements we've discussed accordingly", then "5.6ish miles each side instead" (user, Dec 23) (in progress (world map thread): 15 tiles, 9 km a side; far regions moved out; the 20 shop-thread landmark models placed)
- **B171** Keep expanding the world, adding features and improving it (after the gate and townsfolk fixes) (in progress (world map thread): pass 3 first landmarks built (gem mine with timber headframe on the city road, cave mouth in the NW with a walk-in tunnel, NE...)
- **B173** Going into the water gives an underwater "land" experience (walking on the sea bed); make water realistic (in progress: sea side built by the world map thread (World.WorldSea: depth at any point, wade from 0.35 m, swim from 1.25 m; underwater haze, no sky and blue...)
- **B577** Pale see-through "lens" bands around the riders' eyes and temples in sunlight (clothes thread, from stills of run 51361363564) (diagnosed (people thread); fix is the ranch pipeline's sun shadow depth bias)
- **B760** "all landmarks in the city can be entered and explored to some extent" (all 54 on the World map page) (in progress (shop interiors thread, Dec 24))

1088 more are built and wait for the user to check them in the game. The newest 40:

- **B1865** The martingale strap is sunk into the horse's neck, with its ring floating outside
- **B1864** You can partly walk through a standing horse, and walking into it shoves it
- **B1863** A following dog spins around in place when it can't stand next to you
- **B1862** A loose horseshoe shows on the ground behind the horse's hind hoof
- **B1861** The town notice board hides Ride and the horse's other buttons, and can't be tapped away
- **B1860** Something flickers in the empty pet backpack before the dog goes in
- **B1859** Reins fly around when riding and turning
- **B1857** The field fence in front of the first barn wing's stalls comes down when the wing is bought
- **B1856** "Let (name) go" for a stablehand moves into the three-dot menu
- **B1855** Training page lists a sold horse and leaves out some of yours
- **B1854** A back door out of the barn to reach the second wing
- **B1853** Horses walk at the boards beside the stall gate instead of through the gate
- **B1852** Barn expansion: buy more stalls at Mark's, two wings of four (14 stalls in all)
- **B1851** Fix the warnings and deprecation notices in the build workflows
- **B1850** Tack comes off horses in the pasture
- **B1849** Feed or treat a pet again right away, without scrolling back and forth
- **B1848** Horses in a wild herd walk a little unnaturally while you tame them
- **B1847** "Turn out all" leaves the horses standing at the barn entrance
- **B1846** The horse's name does not fit in the Training page header
- **B1845** Every build goes to a Firebase group with only you in it; testers only with the label
- **B1844** The "Saved" note covers the buttons on the Profiles page
- **B1843** Gem Mine: a dark shape on top of the mine tower and broken-looking trees on the hill
- **B1842** On foot, you can't run straight ahead at the Gem Mine
- **B1841** the player's tack room is completely empty
- **B1840** The barn's red paint flickers through the tack room doorway
- **B1838** The three-dot menu's buttons are grouped by purpose
- **B1837** Mow, Turn out all and Stable all show only at your own ranch
- **B1836** The street trees in town overwhelm the street
- **B1835** Every menu pauses the game clock
- **B1834** Close on a menu goes back to the menu it came from
- **B1833** The Shop button first appears out in the street at every shop
- **B1832** The boots outside Ray's Clothing look like flat cutouts, and a gray pile lies beside them
- **B1831** You can walk through the hay bales and other items at Juan's
- **B1830** The Shop button disappears at the counter in Ray's Clothing
- **B1829** A ceiling beam hides the "Thank You, Come Again" sign over shop doors
- **B1828** The bulletin board's poster words show through the rider
- **B1827** Faster iPhone builds: about 38 to 45 minutes instead of about 52
- **B1826** Foals are born already wearing tack
- **B1825** Foals rise out of the ground when they are born
- **B1824** Send to stall sends a mer-horse to a stable in the sea

## The user's last three days of messages

- Dec 25, 3:48 PM: Memory button fixed?
- Dec 25, 4:13 PM: Landmark names missing [IMG_0653.png]
- Dec 25, 4:17 PM: rule: when you mention a run, also mention the build number
- Dec 25, 4:17 PM: 4:50pm to 5:55pm??
- Dec 25, 4:18 PM: how do you make such a mistake?
- Dec 25, 4:20 PM: rule: all main pr titles should be prefixed with "MAIN: "
- Dec 25, 4:21 PM: do we show the build anywhere in the app?
- Dec 25, 4:22 PM: still having an issue reliably teleporting home.  I was at Desert Wells and clicking "travel here" to my ranch didn't respond.  I had to go to another closer spot first.  iPhone.
- Dec 25, 4:23 PM: must be able to teleport to all places on the map from all places on the map.
- Dec 25, 4:24 PM: build in app?
- Dec 25, 4:25 PM: fix for close on Bag page still coming?
- Dec 25, 4:28 PM: all pr merged
- Dec 25, 4:29 PM: do you show a message like "loading landmark" when traveling to a place that has to be loaded?
- Dec 25, 4:29 PM: teleporting
- Dec 25, 4:30 PM: gem mine looks good - I tested it on iPhone, and harvested gems
- Dec 25, 4:32 PM: "loading landmark" message?
- Dec 25, 4:34 PM: "needs you" on In Progress not staying up to date
- Dec 25, 4:35 PM: all merged
- Dec 25, 4:37 PM: farm stand, too?
- Dec 25, 4:39 PM: ?
- Dec 25, 4:39 PM: merged
- Dec 25, 4:42 PM: courthouse and cathedral are too similar
- Dec 25, 4:52 PM: all pr merged
- Dec 25, 5:05 PM: why is 2738 apk only?
- Dec 25, 5:07 PM: not yet on Fable, as that will pick up weekly usage
- Dec 25, 5:12 PM: how much would Opus 5.6 change/help?
- Dec 25, 5:12 PM: switch to Opus 5.6, except coordinator
- Dec 25, 6:09 PM: does 2781 include everything from 2749?
- Dec 25, 6:09 PM: 2781 is making an ipa
- Dec 25, 6:10 PM: okay, 2781
- Dec 25, 6:10 PM: 2789
- Dec 25, 6:11 PM: blamin' GitHub
- Dec 25, 6:13 PM: builds says "not in this run" for IPA
- Dec 25, 6:14 PM: add filter on Builds like on Backlog to filter by IPA/APK
- Dec 25, 6:14 PM: 5-hour limit · 2x2x usage until Jan 3 / Resets at 9:40 PM / 19% / 2x usage until Jan 3 / Weekly · all models · 2x2x usage until Jan 3 / Resets Thu 11:00 AM / 45% / 2x usage until Jan 3 / Weekly · Fable / Resets Thu 11:00 AM / 4%
- Dec 25, 6:16 PM: Lantern District in the city is currently kinda silly.  Make it something more befitting of its name.
- Dec 25, 6:16 PM: GitHub doesn't list the IPA step until the iPhone export finishes, and the page read that as "not in this run" / did you fix this?
- Dec 25, 6:20 PM: builds filter?
- Dec 25, 6:20 PM: "the moment"
- Dec 25, 6:21 PM: where does a pregnant horse whelp?
- Dec 25, 6:23 PM: you should be able to see the foal in the stall after its born. Then two days as a foal ( needing extra care) and then it grows up
- Dec 25, 6:24 PM: give two hour warning before foal is born
- Dec 25, 6:24 PM: so you can go to the stall to watch
- Dec 25, 6:26 PM: generate image of all horse breeds in game, including merhorses
- Dec 25, 6:27 PM: foals should look like a combination of both parents
- Dec 25, 6:35 PM: I took 1147 from draft status
- Dec 25, 6:35 PM: did not merge
- Dec 25, 6:50 PM: Memory page still has circle and diamond from stats
- Dec 25, 6:52 PM: Need to be able to go to top of observation tower and see much of the world from up there
- Dec 25, 6:54 PM: Vague looks of the whole world
- Dec 25, 6:55 PM: If you buy scuba gear, you can go deep underwater and find seaweed and other items
- Dec 25, 6:55 PM: Collect those items
- Dec 25, 6:55 PM: Gems
- Dec 25, 6:55 PM: Different gems than the gem mine
- Dec 25, 6:57 PM: Todo: different kinds of gems, with different values, used to build different things / Some gems found in gem mine / Some found scuba diving underwater / Don’t start work on this yet - just prepare with these notes / More notes will be shared later
- Dec 25, 6:59 PM: More gem notes: Workshop in Wild Oaks, and in the marketplace in the city (smaller shop) / You can take gems to him and he can construct things for you for cheaper than it would cost to buy them outright / Fewer selection of things at city marketplace
- Dec 25, 6:59 PM: Gems and other materials can be taken to the user
- Dec 25, 7:00 PM: 1147 ready?
- Dec 25, 7:03 PM: Shouldn’t be able to walk in canal / Also this tree
- Dec 25, 7:05 PM: On foot, you can go out into the sea without “swimming”
- Dec 25, 7:05 PM: Camera angle for person should be behind, just like horse - not first person like currently / Person should always be able to jump, like horse
- Dec 25, 7:08 PM: Foals should look different each breeding - even repeat breedings / Keep track of lineage
- Dec 25, 7:11 PM: All the breeds can come in different colors, except meteors
- Dec 25, 7:11 PM: Yes
- Dec 25, 7:12 PM: Rocky Mountain different shades of brown l
- Dec 25, 7:15 PM: Add to the sunken ship / Make it much more interesting / Once flushed out, you can collect currency gems and coins from it, and other materials
- Dec 25, 7:18 PM: Can’t teleport to kelp stables / Takes me to my ranch / Can buy merhorses underwater, cost much more - 2000 to 2500 coins, can be tamed also, require special treats to grow bond before taming them / They are very fast swimmers
- Dec 25, 7:21 PM: If you find sea city from mossy cave, diving from the sea takes you to sea city / But if diving before finding sea city from mossy cave, then sea city isn’t there yet
- Dec 25, 7:21 PM: 1147?
- Dec 25, 7:25 PM: Text block should be sub bullets
- Dec 25, 7:26 PM: Close buttons are working as expected / Teleporting working as expected / Build 2789
- Dec 25, 7:30 PM: TV tower looks the same as the observation tower
- Dec 25, 7:30 PM: Neither should look like Seattle Space Needle
- Dec 25, 7:40 PM: Great!
- Dec 25, 7:41 PM: 1159?
- Dec 25, 7:41 PM: University pillars shouldn’t look like University of Missouri
- Dec 25, 7:44 PM: You should be able to get on the bus in the city to go from place to place
- Dec 25, 7:46 PM: When you buy truck/trailer and put horses in it, Drive To doesn’t work / Looks like a piece of paper but nothing comes up
- Dec 25, 7:47 PM: “When… that’s being fixed now” ???
- Dec 25, 7:53 PM: Castle Ruins has floating objects
- Dec 25, 7:57 PM: Edge of game world.  Some sort of warning needed.
- Dec 25, 7:58 PM: Yeah, gait should be visible again and not blocked by buttons
- Dec 25, 7:58 PM: Also stats don’t cover it
- Dec 25, 7:59 PM: Nothing should block anything text/button/stats wise
- Dec 25, 8:00 PM: 1159?
- Dec 25, 8:00 PM: 9pm??
- Dec 25, 8:01 PM: 1172 conflicts / Others merged
- Dec 25, 8:47 PM: 1176 conflicts
- Dec 25, 9:04 PM: tv tower
- Dec 25, 9:06 PM: rename all threads, and keep them named, according to what they DO, not what they are DOING
- Dec 25, 9:09 PM: all the mall shops are laid out the same, and at some angles the signs are blank
- Dec 25, 9:09 PM: and nothing can be bought at them!
- Dec 25, 9:10 PM: ex. the saddlery at the mall has special items for horses
- Dec 25, 9:15 PM: keep track of: / * person camera angle / * Observation Tower changes / * TV Tower changes / * Frank's plants updates / * City Bus riding / * mall updates
- Dec 25, 9:16 PM: "status" page?
- Dec 25, 9:16 PM: all pr merged
- Dec 25, 9:17 PM: merged
- Dec 25, 9:19 PM: make the Observation Tower the tallest landmark in the game, to ensure it makes sense to be able to see the hazy world from it
- Dec 25, 9:19 PM: 1196 merged
- Dec 25, 9:20 PM: approx how many horses are for sale at any given time?
- Dec 25, 9:21 PM: in city and Wild Oaks
- Dec 25, 9:23 PM: guy at ticket counter at zoo and carousel was wearing a hard hat
- Dec 25, 9:24 PM: person jumped through wall at zoo?
- Dec 25, 9:24 PM: need to be able to swim faster underwater
- Dec 25, 9:24 PM: need more merpeople
- Dec 25, 9:25 PM: not seeing merhorses at Kelp Stable?
- Dec 25, 9:29 PM: 1198?
- Dec 25, 9:31 PM: iphone: for jumping, hit start, should take you to entrance to ring.  then 3 second countdown.  did not take me to entrance.  started where I was.
- Dec 25, 9:32 PM: jumping course arrangement should be more logical
- Dec 25, 9:34 PM: won dressage championship - 100 coins, 10 gems
- Dec 25, 9:35 PM: dressage test, switch up to moves each time - should not always be the same
- Dec 25, 9:37 PM: if you hit a barrel in barrel racing, add 5 secs to time
- Dec 25, 9:37 PM: all events should randomize each time (where it makes sense)
- Dec 25, 9:38 PM: when you get to the end of the barrel racing gate at finish, horse should automatically stop
- Dec 25, 9:38 PM: other townsfolk should race with you when you do a race competition
- Dec 25, 9:39 PM: horses should automatically stop at finish gate of all competitions
- Dec 25, 9:40 PM: at Equestrian Center in city, jumps and hay sitting on sidewalk, not enclosed in the Equestrian Center
- Dec 25, 9:41 PM: Glitching at eq center wall
- Dec 25, 9:44 PM: horses should not follow you around unless you call them
- Dec 25, 9:48 PM: person walking with camera behind it is not good - legs going everywhere
- Dec 25, 9:50 PM: you should not be able to jump off the observation tower deck!
- Dec 25, 9:51 PM: profile: pigtails are in a braid
- Dec 25, 9:52 PM: profile: need red hair color
- Dec 25, 9:52 PM: profile: rider needs to be higher on screen to see pants better
- Dec 25, 9:53 PM: morgan neck is too thick
- Dec 25, 9:58 PM: when you are designing your first horse the english and western tack is the same . here is an example of two real english and western tack sets. (they should not look exactly like these since these are real)
- Dec 25, 9:58 PM: show all the horse breeds again
- Dec 25, 10:03 PM: the horse breeds you can choose from when setting up profile are: morgan , quarter horse, paint, throughbred, standard bred, appaloosa. (all still for sale at shops)
- Dec 25, 10:03 PM: This is not a good look
- Dec 25, 10:04 PM: 1198?
- Dec 25, 10:21 PM: 1198?
- Dec 25, 10:33 PM: looks like 4 to me
- Dec 25, 10:56 PM: 1225?
- Dec 26, 6:07 PM: should 3535 have the middle level exhibit in observation tower?
- Dec 26, 6:07 PM: okay
- Dec 26, 6:08 PM: let me know when each of the ipa/apk/windows builds for 3541 are done
- Dec 26, 6:23 PM: City horse market shop says Grand Hotel / Can still enter closed businesses (like the city horse market shop) / iPhone still getting hot on “cooler” mode
- Dec 26, 6:23 PM: [IMG_0668.png]
- Dec 26, 6:25 PM: Also city horse market shop sign says “open” when it is closed / Make sure this sign changes for any business when open or closed
- Dec 26, 6:25 PM: Just crashed on iPhone [IMG_0669.png]
- Dec 26, 6:25 PM: First time
- Dec 26, 6:26 PM: What is the black rectangle at bottom?
- Dec 26, 6:27 PM: [crash report file]
- Dec 26, 6:29 PM: So adjusting to what?
- Dec 26, 6:30 PM: Put all this work in one pr
- Dec 26, 6:32 PM: I still see 4 pr
- Dec 26, 6:34 PM: Merged 1350
- Dec 26, 6:37 PM: Should I merge that one?
- Dec 26, 6:38 PM: Cancel 3546
- Dec 26, 6:38 PM: Everything?
- Dec 26, 6:59 PM: You didn’t let me know about 3541 / Now actually DO for 3548
- Dec 26, 7:22 PM: When reading an exhibit on the observation tower exhibit floor, you can't close the read dialog
- Dec 26, 7:30 PM: Merhorse horns lean back instead of up
- Dec 26, 7:43 PM: fixed yet?
- Dec 26, 7:43 PM: merged
- Dec 26, 7:44 PM: new build?
- Dec 26, 7:47 PM: 3548 city horse market still shows "open" and can be entered, but no longer shows Shop button
- Dec 26, 7:47 PM: after hours
- Dec 27, 6:13 PM: options for cloud profiles
- Dec 27, 6:13 PM: "covers a family"?  I need this to be able to be distributed
- Dec 27, 6:14 PM: unity "monthly allowance" ?  "pay per use" ?
- Dec 27, 6:17 PM: okay, let's proceed with unity cloud save setup - need the ability to: / * import existing profiles from devices into cloud / * port/transfer profiles across devices into cloud / * create new profiles once cloud migrated
- Dec 27, 6:17 PM: give me instructions
- Dec 27, 6:19 PM: 3: player authentication?
- Dec 27, 6:19 PM: identity provider?  google?
- Dec 27, 6:20 PM: people will need Google for Firebase, so Google makes more sense
- Dec 27, 6:20 PM: To set up Google authentication, create your app in the [Google Play Console](https://play.google.com/console/), install the Google Play Games plugin for Unity, and obtain your OAuth client ID. [Refer to setup documentation](https://docs.unity.com/ugs/en-us/manual/authentication/manual/platform-signin-google).
- Dec 27, 6:21 PM: username/password was an option
- Dec 27, 6:22 PM: so use unity player accounts using google?
- Dec 27, 6:29 PM: combine Call Horse button into the Horses button and functionality there
- Dec 27, 6:29 PM: I cannot fill watering can in barn
- Dec 27, 6:30 PM: jumping: needs to start at starting line, not fence
- Dec 27, 6:30 PM: jumping fences are not logically positioned
- Dec 27, 6:31 PM: good - proceed
- Dec 27, 6:35 PM: need to be able to quit a competition before finishing - in case you messed up
- Dec 27, 6:37 PM: there need to be people sitting in the theatre when watching movies at Majestic Cinema
- Dec 27, 6:41 PM: in jumping competitions, the more time left at the end, the more points you should be awarded
- Dec 27, 6:45 PM: one PR for all this
- Dec 27, 6:46 PM: waiting for 1386
- Dec 27, 6:49 PM: at ice rink, you can't rent skates
- Dec 27, 6:50 PM: city pool - can't go down slide properly, walking on water
- Dec 27, 7:05 PM: only 3594
- Dec 27, 7:05 PM: merging PR
- Dec 27, 7:06 PM: merged
- Dec 27, 7:11 PM: 3594 finished
- Dec 27, 7:13 PM: I think it's good so far
- Dec 27, 7:15 PM: so what next?  wait for 3596?
- Dec 27, 7:24 PM: 3596 Windows failed
- Dec 27, 7:25 PM: canceled 3596
- Dec 27, 7:26 PM: merged 1389
- Dec 27, 7:32 PM: 3598 completed
- Dec 27, 7:32 PM: Merge 1388?
- Dec 27, 8:20 PM: 1388 merged
- Dec 27, 8:40 PM: 3599 success
- Dec 27, 8:40 PM: cloud signin is working!
- Dec 27, 8:40 PM: iphone, ipad, and android so far
- Dec 27, 8:40 PM: downloading now
- Dec 27, 8:41 PM: can we push 3599 to Firebase?
- Dec 27, 8:43 PM: when riding instr asst, and wants you to do the quest, you hit the button and it is done.  You need to instead do it with the person being trained - you need to do and they need to do the action.
- Dec 27, 8:47 PM: tour guide - tourists need to ride their horses faster
- Dec 27, 8:49 PM: another job: horse cart driver, you buy a cart to do it at Mark's, when you do you unlockt the cart driver job - you can then take people to different places, you get paid based on how far the ride is and for doing the job
- Dec 27, 8:51 PM: need more than just 2 people when giving a tour
- Dec 27, 8:52 PM: teleport to bank takes you to Grand Theater, instead of bank (which is next door)
- Dec 27, 8:53 PM: can't get tickets to get on Ferris wheel / it also doesn't move
- Dec 27, 8:53 PM: can't sell a horse that is pregnant
- Dec 27, 8:54 PM: game should not allow
- Dec 27, 8:54 PM: Carousel should also sell tickets and spin and be able to get on
- Dec 27, 8:57 PM: Button text wraps [IMG_0683.png]
- Dec 27, 8:57 PM: Buttons need better aligned [IMG_0684.png]
- Dec 27, 8:57 PM: merhorses need to swim - not very high, but off the sea floor
- Dec 27, 8:58 PM: can't fully tame a merhorse?
- Dec 27, 8:59 PM: are all the things I've asked for here going into 1391?  don't see all in 1391
- Dec 27, 9:00 PM: pets are not growing their bond? / need to be able to see bond of wild horse
- Dec 27, 9:01 PM: merhorse gaits are jittery and they don't look correct
- Dec 27, 9:03 PM: can't swim down when higher up in the sea
- Dec 27, 9:03 PM: can only swim up
- Dec 27, 9:04 PM: merhorses need to sell for much more / when trying to send merhorses to stall, it says it can't send them to the city - needs to go to stable in the sea
- Dec 27, 9:05 PM: it said merhorses couldn't go to city - but they're in the ranch stable
- Dec 27, 9:08 PM: foals emerge from the ground when born / they already have tack on them when born
- Dec 27, 9:08 PM: cloud profiles work on pc
- Dec 27, 9:09 PM: otherwise, foaling did work pretty well
- Dec 27, 9:11 PM: how can I see player profiles in Unity?
- Dec 27, 9:12 PM: how can I see email association?
- Dec 27, 9:12 PM: no, leave it be
- Dec 27, 9:14 PM: check build
- Dec 27, 9:23 PM: in progress outdated again!
- Dec 27, 9:24 PM: you've said that multiple times.  How do we ensure it happens?
- Dec 27, 9:25 PM: yes
- Dec 27, 9:36 PM: so you weren't doing it / and the thing you said would do it, ALSO wasn't working
- Dec 27, 9:38 PM: right
- Dec 27, 9:38 PM: right
- Dec 27, 9:38 PM: I do not believe you
- Dec 27, 11:06 PM: Why has the duration of ipa build creeped up so much?
- Dec 27, 11:11 PM: Mark this as a todo
- Dec 27, 11:18 PM: [IMG_0685.png]
- Dec 27, 11:19 PM: The horse is part of the fountain statue
- Dec 27, 11:21 PM: Sign above door [IMG_0686.png]
- Dec 27, 11:22 PM: Counter at Ray’s, “shop” disappears [IMG_0687.png]
- Dec 27, 11:22 PM: Further away from counter it is there
- Dec 27, 11:23 PM: Ray’s too
- Dec 27, 11:24 PM: Walking through items at Juan’s [IMG_0688.png]
- Dec 28, 6:48 AM: Merged
- Dec 28, 7:25 AM: Merged
- Dec 28, 9:26 AM: Not published to fire base?
- Dec 28, 9:27 AM: Send it
- Dec 28, 9:40 AM: Boots outside Ray’s don’t look right / What is that other thing? / “Shop” button first appears out in street for all shops? [IMG_0689.png]
- Dec 28, 9:42 AM: When you hit “close” on a menu, it should go back to the menu it came from - for example, closing a particular pet should take you back to the Pets menu / Apply to all submenus
- Dec 28, 9:42 AM: Hitting all menus should pause the clock
- Dec 28, 9:43 AM: Only some do currently
- Dec 28, 9:43 AM: The trees on this street overwhelm the street [IMG_0690.png]
- Dec 28, 9:45 AM: Two identical people [IMG_0691.png]
- Dec 28, 9:46 AM: Mow should only be an option at your ranch / Turn out all and stable all, too / Buttons on ellipses menu should be more logically organized by purpose l
- Dec 28, 9:48 AM: From Account menu to manage Unity account, can someone set their name if they choose to show up in Unity user management?
- Dec 28, 9:49 AM: Mow should only show when you’re on grass
- Dec 28, 9:49 AM: Do it
- Dec 28, 9:50 AM: Ask player to set their name when they set up Unity profile - optional though
- Dec 28, 10:00 AM: Mergd
- Dec 28, 10:02 AM: Notify testers please
- Dec 28, 10:07 AM: Start these optimizations
- Dec 28, 10:16 AM: merged
- Dec 28, 10:28 AM: Barn red bleeding through entry to tack room [IMG_0693.png]
- Dec 28, 10:28 AM: Flickering
- Dec 28, 10:28 AM: This is the player’s barn so all barns/tack rooms
- Dec 28, 10:29 AM: the player’s tack room is completely empty [IMG_0694.png]
- Dec 28, 10:32 AM: Now I can’t run straight at gem mine [IMG_0695.png]
- Dec 28, 10:33 AM: Can’t run straight after mining gems outside
- Dec 28, 10:41 AM: merged
- Dec 28, 10:44 AM: Saving text overlay [IMG_0696.png]
- Dec 28, 10:50 AM: is there a way to publish to Firebase but NOT necessarily email testers? / I want every build to go to Firebase, but do not want to email testers every time necessarily.
- Dec 28, 10:50 AM: "partly" isn't correct.  I can't do what I asked based on your answer.
- Dec 28, 10:51 AM: yes
- Dec 28, 10:51 AM: what are you calling this group?
- Dec 28, 10:51 AM: okay
- Dec 28, 10:53 AM: 3607 IPA/Firebase done
- Dec 28, 10:53 AM: 3607 APK done too
- Dec 28, 10:57 AM: Horse name doesn’t fit on Training page header [IMG_0697.png]
- Dec 28, 10:57 AM: 1397/1398 combined
- Dec 28, 11:25 AM: “Turn out all” and horses stay at entrance to barn [IMG_0698.png]
- Dec 28, 11:26 AM: when trying to tame horses in a herd, they do walk a little unnaturally
- Dec 28, 11:27 AM: otherwise the taming/herd functionality is good
- Dec 28, 11:27 AM: when giving food/treats to pets, need to scroll back and forth to get food/treats to allow re-feeding/re-treating
- Dec 28, 11:39 AM: yes, tack off in pasture
- Dec 28, 11:39 AM: tack goes back on immediately if you ride from pasture, though
- Dec 28, 11:41 AM: merged
- Dec 28, 11:47 AM: fix warnings/deprecation in build workflows
- Dec 28, 11:54 AM: 3609 Firebase done - notify me? / "it's own test build" ??
- Dec 28, 11:54 AM: include in 1399
- Dec 28, 12:02 PM: how do you expand your barn (# of stalls)?
- Dec 28, 12:03 PM: yes.  proposed prices?
- Dec 28, 12:04 PM: 1500/2000
- Dec 28, 12:05 PM: 3613 is test build?
- Dec 28, 12:15 PM: same PR for barn addition code
- Dec 28, 12:16 PM: good / I like it
- Dec 28, 12:17 PM: back door out of barn to access the second wing?
- Dec 28, 12:25 PM: Training includes a horse I sold and not all of my horses [IMG_0699.png] [IMG_0700.png]
- Dec 28, 12:32 PM: 1399 ready?
- Dec 28, 12:33 PM: barn work done?
- Dec 28, 12:35 PM: Unity set name works
- Dec 28, 12:36 PM: "let <name> go" button should only come up in a submenu or something - too easy to accidentally click it and fire your stablehand!
- Dec 28, 12:37 PM: ellipses menu when near a stablehand
- Dec 28, 12:37 PM: 3614 iPhone failed
- Dec 28, 12:38 PM: good
- Dec 28, 12:43 PM: yep
- Dec 28, 1:01 PM: 3615 success
- Dec 28, 1:05 PM: fence in front of stalls? [image.png]
- Dec 28, 1:07 PM: do we really need to wait for 3613 APK and Windows for PR 1399?
- Dec 28, 1:07 PM: IPA worked
- Dec 28, 1:07 PM: no, move 1399 now
- Dec 28, 1:07 PM: but I will wait for the fence fix to merge
- Dec 28, 1:08 PM: canceling 3613
- Dec 28, 1:08 PM: merged
- Dec 28, 1:10 PM: todo: capture entire history of the implementation, all prompts, all instructions, etc. via markdown and send to repo / schedule to run every Monday
- Dec 28, 1:11 PM: no, make that a todo
- Dec 28, 1:38 PM: In file included from Il2CppTempDirArtifacts/Release/artifacts/arm64/jzjk/gu8pryouw3061.lump.cpp:2: / In file included from ./Il2CppOutputProject/IL2CPP/libil2cpp/os/Win32/Console.cpp:1: / In file included from Il2CppOutputProject/IL2CPP/libil2cpp/il2cpp-config.h:3: / In file included from /Applications/Xcode_27.1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS27.1.sdk/u
- Dec 28, 1:39 PM: no
- Dec 28, 2:24 PM: Reins flying around when riding and turning? [IMG_0702.png] [IMG_0705.png]
- Dec 28, 2:26 PM: Reins fly around and turn pink when getting off [IMG_0707.png]
- Dec 28, 2:26 PM: Who sells the pet backpack?
- Dec 28, 2:30 PM: Something flickering around in pet backpack before dog goes in [IMG_0708.png]
- Dec 28, 2:32 PM: Can’t ride horse or see any other options when horse is by town announcement board  / Should be able to click announcement board to get rid of it
- Dec 28, 2:32 PM: No check build
- Dec 28, 2:33 PM: Horseshoe visible? [IMG_0709.png]
- Dec 28, 2:35 PM: All done?
- Dec 28, 2:39 PM: Merged
- Dec 28, 2:44 PM: Dog spins around in place if it can’t stand next to you [IMG_0710.png]
- Dec 28, 2:45 PM: Tri color one
- Dec 28, 2:46 PM: Can partly walk through horse [IMG_0711.png]
- Dec 28, 2:46 PM: Also can “bump” it when walking into it
- Dec 28, 2:47 PM: Remove that I mean
- Dec 28, 2:55 PM: Reins all fixed in 1403?
- Dec 28, 2:56 PM: Looks better
- Dec 28, 2:57 PM: Merged
- Dec 28, 3:07 PM: No
- Dec 28, 3:08 PM: Implement the weekly history archive
- Dec 28, 3:08 PM: Any questions?

## The full record

- **Prompts**: 1202 messages, word for word, one file per day.
  - [Mon, Dec 28](prompts/2026-12-28.md): 94 messages
  - [Sun, Dec 27](prompts/2026-12-27.md): 83 messages
  - [Sat, Dec 26](prompts/2026-12-26.md): 25 messages
  - [Fri, Dec 25](prompts/2026-12-25.md): 217 messages
  - [Thu, Dec 24](prompts/2026-12-24.md): 176 messages
  - [Wed, Dec 23](prompts/2026-12-23.md): 267 messages
  - [Tue, Dec 22](prompts/2026-12-22.md): 117 messages
  - [Mon, Dec 21](prompts/2026-12-21.md): 29 messages
  - [Sun, Dec 20](prompts/2026-12-20.md): 45 messages
  - [Sat, Dec 19](prompts/2026-12-19.md): 57 messages
  - [Fri, Dec 18](prompts/2026-12-18.md): 92 messages
- **Instructions**: [repo rules](instructions/repo-rules.md), [project instructions](instructions/project-instructions.md), [preferences](instructions/preferences.md).
- **Decisions**: [design decisions](decisions/design-decisions.md) and [request backlog](decisions/request-backlog.md).
- **From Cursor (Nov 10 to Dec 18, 2026)**: [build handoff](cursor/build-handoff.md), with the key prompts of that time, [42-point design](cursor/game-design-42.md), [world map guide](cursor/world-map-guide.md), [game-design-42-dec-18.md](cursor/original/game-design-42-dec-18.md), [preferences-dec-18.md](cursor/original/preferences-dec-18.md), [request-backlog-dec-18.md](cursor/original/request-backlog-dec-18.md), [world-map-guide-dec-18.md](cursor/original/world-map-guide-dec-18.md).
- **What was built**: [every merged pull request](pull-requests.md).

## What is left out

The repository is public. Names, email addresses, device IDs, private links, secret values and readings of the user's plan meter are taken out. Attached pictures and files are listed by name only. The assistant's own replies are not included; what they led to is in the decisions, the backlog and the pull requests.
