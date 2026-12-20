# A Horse Chapter

**A Horse Chapter** is a realistic 3D horse ranch game for **iPhone and iPad**. You leave a New York apartment to take over your great-grandmother Nina's rundown ranch. You repair it, care for and ride your horses, tame wild ones, buy and breed more, compete in shows and championships, earn coins in town, and explore a large world with a country town, neighbor farms, a city, a desert, a tundra and a hidden city under the sea.

A Horse Chapter is being built in **Unity 6.3 LTS with URP**, in the [`unity/`](unity/) folder. Realism is a hard ship bar: never blocky, voxel or cartoon-styled.

- **Bundle ID:** `com.timberwilde.ahorsechapter`
- **Engine:** Unity `6000.3.29f1`, Universal Render Pipeline (fallback: Godot 4)
- **Distribution:** unsigned IPA for SideStore, built on GitHub-hosted macOS runners (there is no Mac in the loop)

Status as of December 20, 2026: in active development. Everything listed under "What's in the game" is built and merged into the `ongoing` branch, so it is in the dev download, unless it is marked *in progress*. Items marked **(checked on device)** have been tried by the user on a phone or iPad; the rest still await that check. The live status of each item, by backlog ID, is in [`docs/request-backlog.md`](docs/request-backlog.md).

## Download the dev build

The latest build of the `ongoing` branch is published to the prerelease **[`unity-dev-latest`](https://github.com/mwtorq/ari_horse_game/releases/tag/unity-dev-latest)** as `AHorseChapter-dev-unsigned.ipa`. Install it with SideStore. The release notes name the GitHub Actions run that built it and list the pull requests and commits it added.

Feature-branch builds go to `unity-dev-preview`, and the world map branch goes to `unity-dev-world`. Use those only for testing a branch.

## What's in the game

### Start, profiles and saves
- **Title screen** with Continue, New game and Profiles. Several profiles per device, each with its own rider name and farm name (default Emerald Pasture). New game asks to confirm; profiles can be deleted.
- **Autosave** every 10 seconds and when the app is paused: your spot in the world, coins, XP, gems, items, horses and their needs, stalls, troughs, repairs, crops, clothes and map progress, all per profile.
- **Crash marker:** if the app closed unexpectedly, the next launch shows the last step it reached, with memory figures, to help find iPad crashes.
- **Memory tiers** for smaller devices: on iPads and phones with 3 to 4 GB of memory the game lowers render scale, texture size, shadows, grass and draw distance so it stays open (sized for a 9th-gen iPad).

### Character creator
- Runs at the start of every new game and new profile, and later from **Menu > Change look**.
- **You:** girl or boy, skin tone, hair style and color, shirt, pants and boots.
- **Your starter horse** (one per new game, "Nana's horse"): a Morgan in bay, tan, black, brown, chestnut or white; mare, gelding or stallion; Western or English tack in brown or black leather.
- **Names:** your rider, Nana's horse and the farm.
- A live 3D view of the real rider and horse that you can drag to turn while you design.

### Opening story
- A **3D New York apartment at dusk**: brick walls, radiator, moving boxes, a city view out the window. Your own rider sits on the couch holding a pink phone.
- A phone call from Mom about Great-Grandma Nina's farm, with messages and **then-and-now photos** of the farm, rendered live from the actual ranch (repaired, then rundown).
- A hint that the town is "like another world" (strange lights, horses that seem to understand you), without giving away the hidden sea city.
- A **car ride** up the country lane to the ranch, then you step out at the yard. City, phone and car sounds throughout. Skippable.

### The ranch
- Walk the ranch in first person: farmhouse, gambrel barn, board fences, gates that swing open, paddock with practice jumps, trees and wildflower meadows on matte, dry turf.
- **Rundown at the start, repaired by you:** broken fence runs and gate, broken stall gates and roof holes in the barn, a seized pump and leaky trough, tired paint, a sagging gutter, loose porch boards, weeds and junk piles. Each spot is fixed with boards, nails and paint (bought at Mark's Equipment) and a short hold-to-fix action. Finishing all of them pays a bonus, and the ranch then matches the "farm fifteen years ago" photo.
- **Walk-in barn** with a center aisle and six stalls with plank partitions and hinged gates on posts. Ride a horse into a free stall and get off to make it that horse's stall; it starts there in later games. Bedding, water buckets, lamps, hay bales, the hand pump and trough are inside.
- **Tack room and food room** in the barn's lean-to, with their own outside door: saddle racks, bridles, blankets and a trunk in front; hay stack, grain drums and sacks behind.
- **Walk-in ranch house:** a front door that swings open, a kitchen side door toward the barn, hall with stairs, living room with a brick fireplace, farm kitchen, mudroom, and upstairs your bedroom, Nina's old room and a bathroom. Furnished and lived in.
- **Day clock:** a game day lasts 24 real minutes, with the sun moving across the sky. From 6 PM on, sleep in your bed to skip to morning. At midnight, if you are still up, the screen fades and you wake beside your bed at 6:30 AM (a horse you were riding goes home).
- **Seasons:** four seasons of seven game days each, starting on spring, day 1. The grass, wildflowers and broadleaf trees change color (fresh green, sun-dried summer, gold and rust fall, dormant tan winter), and the sky and fog shift with them. Snow stays in the tundra.
- **Kitchen garden:** six raised beds in the picket-fenced yard. Buy carrot or lettuce seeds and a watering can at the garden center, plant, water once a day from the pump, and harvest carrots (horse treats) or lettuce to sell.
- **Push reel mower** (10 coins at Mark's): mow tall grass and wildflowers to lawn for a little XP and bundles of cut grass. Mowed ground grows back after three game days.
- **Wash rack** behind the barn for washing a horse.
- **Farm stand** by the ranch gate (from level 3): put things from your bag on it and open it. Between 8 AM and 6 PM customers buy at 1.5 times the shop price and the coins wait in the till. An OPEN / CLOSED chalkboard shows its state.
- **Two barn cats** that wander the barn. (Checked in stills: "cats are good".)

### Horses
- **Ten breeds**, all rideable with their own gaits and tack: American Saddlebred (with the rack in place of the trot), Arabian, Thoroughbred, Morgan, Friesian, Clydesdale, Quarter Horse, Appaloosa, Mustang and Shetland pony. They are reshaped from two rigged models, a paint horse and an Akhal-Teke.
- **Realistic coats** for each breed, and random but realistic coats on wild horses.
- **Name** any horse, including your starting ones.
- Every horse is a **mare, stallion or gelding**, shown beside its name.
- **Horse talents:** each horse has its own speed and jumping level, shown as bars. Galloping builds speed; clean jumps build jumping.
- **Wild herds** of 5 to 7 horses roam open ground a short ride from the ranch, kept together by a lead mare (never in town or near buildings). Pet one to win half its trust, feed it for the rest, then ride it home and it stays.
- **Buy horses at Rosa's Horse Sales** in town: five horses that change every three game days, always including a quiet beginner horse for 275 coins. Dearer breeds need a higher level. Rosa brings your new horse to the lowest free stall. Her unsold horses stand in a **show pen** behind the shop with a card over each (breed, coat, kind, price).
- **Call your horse** from anywhere with a whistle (a "Which horse?" list opens when you own more than one). It comes at the pace the distance needs and stands beside you ready to ride; a horse far away, in a stall or blocked comes round out of sight behind you first.
- **Mer-horses:** three mer-horses (sea-green, silver-blue and pearl, with a pearly spiral horn, a mermaid fluke for a tail and four horse legs) live only in the hidden sea city. They refuse hay and land treats; win them over with kelp from the city's kelp beds or mer treats.

### Riding
- **Controls:** one finger moves you (and steers while riding); two fingers move the camera. No on-screen stick.
- **Gaits** with planted hooves: walk, trot, posting trot (the rider rises on every other beat), canter and gallop, built for each horse. **(Riding checked on device: "riding works"; rider fit: "legs and rider are better now".)**
- **Sprint** with an energy bar that drains while you sprint and refills when you ease off.
- **Dressage in free play:** a Dressage toggle while riding gives piaffe (trot in place), passage (slow, suspended trot), canter pirouettes left and right, and collected walk, trot and canter.
- **Jumping** from a trot or faster, with a **timing bar** that shows the takeoff window. Jump in the green for a clean jump; outside it the top rail falls.
- **Tack per horse,** set in the tack room: saddle or bareback, and an English martingale on or off.
- **Wading and swimming** in the sea, slower in deep water, with an **Exit water** button that puts you on the nearest shore.
- **Scuba set** (sold at Mark's Equipment): Dive and Up buttons take a swimmer down to the sea bed.
- The rider sits astride and follows the horse's back, leaning with the pace.

### Care and chores
- **Fed, Water and Coat** levels for each horse that run down over time (hunger empties in about 36 real minutes at rest, thirst in 30, coat in 96) and faster with work. A hungry or thirsty horse won't gallop.
- **Hay and grain:** take hay from the bales or grain from the feed barrels (carry up to five in all), then Feed hay or Feed grain. Grain fills more.
- **Water:** the hand pump fills the trough, and horses drink by themselves. A **hose** on a reel at the barn's back wall reaches the trough and the stall buckets.
- **Brushing** to clean a coat.
- **Mucking out:** stalls get dirtier each day (droppings and a wet patch show, and a filthy stall dulls the coat). Push the wheelbarrow, muck out up to three stalls, then empty it on the manure heap.
- **Lead a horse on foot:** it walks behind you and trots to keep up. Let go in a stall to stall it, or turn it out to graze.
- **Stall auto-care machine** (Mark's, level 3, 225 coins): a hopper and water tank in the food room, with a feeder and drinker in each stall, keep stalled horses fed and watered.
- **Hire stablehands** in town: Danny feeds and waters (20 coins a day), Joe grooms (15), Addie trains speed (30) and Caroline trains jumping (30). A hired hand moves to the ranch, tends your horses through the day and is paid each morning.

### Rider
- **Rider stamina** on foot: running drains it in about 30 seconds and walking or standing refills it. Empty, you are out of breath and can only walk.
- **Clothes at Ray's Clothing:** everyday clothes (flannel shirt, tees, cable sweater, jeans) and show clothes (show coats, dressage coat, show shirts, breeches, paddock boots). Wear a piece at once, or mark show pieces "For shows" to change into your show outfit when a round starts.

### Coins, levels and the town economy
- **Coins and XP,** with levels up to 50, shown at the top of the screen. **Gems** are a rarer currency won at championships.
- **Daily tasks:** three a day, with coin and XP rewards, under the Tasks button.
- **Daily favors:** every named townsperson (shopkeepers, farm owners, show hosts, stablehands, merfolk) has one request a day, such as brushing, feeding, jumping, watering, bringing treats or swimming, for a reward.
- **Shops you can walk into:** Mary's Treats (horse treats, trail snack, and mer treats once you own a mer-horse), Frank's Garden Center (carrots, seeds, watering can), Gary's Tack Shop, Mark's Equipment (repair supplies, mower, scuba set, auto-care machine), Rosa's Horse Sales, Ray's Clothing, and Juan's Breeding Barn (*in progress*).
- **Backpack:** a Bag button lists everything you carry by section. At a shop door whose owner buys something you carry, sell one or all of it.
- **Gathering:** about 67 spots around the world: firewood, wild herbs and mushrooms in the forests, seashells on the beach, crystals at the cave and the gem mine, herbs in the meadows by the ranch. They grow back after two game days.

### Shows and championships
- **Jumping round** at the jump ring with Hilary: 90 seconds, 10 points for a clean jump and 2 for a rail down, ribbons at 30, 60 and 90 points.
- **Race lap** at the racetrack and **barrel round** at the barrel pen, timed, each starting with a 3, 2, 1, Go! countdown. In the barrel round a held **Tight turn** button swings the horse round the barrel faster.
- Ribbons, coins and XP for each (full pay for the first run of a day), with best scores and times kept per profile.
- **Town notice board:** every 2 to 5 game days a championship opens at the jump ring, racetrack or barrel pen for six game hours. A normal round there is your entry against three rival riders. Prizes are coins and gems for the top three.

### People
- Realistic people built from MakeHuman (CC0) and Microsoft Rocketbox (MIT) models: your rider, seven shopkeepers, neighbor-farm owners Heather, Arianna and Liz, show hosts (Bob, Abby, Hilary, Olivia), four stablehands, townsfolk, children, city pedestrians and three merfolk (Marina, Nereus and Coralyn) in the sea city.
- People walk, idle and talk with natural hands and feet on the ground. Up close they stop, turn and say hello, and their heads follow you as you pass.
- **Town crowds follow the clock:** none at night, a few early, the most at lunch and after work, with different people every couple of game hours. Children are home by 7 PM, and the stablehands keep working hours.

### World
- A **large world** (about 7.8 km across) around the ranch, laid out from the user's map, built from 600 m terrain tiles. See [`docs/world-map-guide.md`](docs/world-map-guide.md).
- An **American country town** close to the ranch, without walls: a plaza, the shops, a brick clock tower, and homes you can walk into.
- **Four neighbor farms** with their owners, a **dressage arena**, **jump ring**, **racetrack** and **barrel pen**, a **beach**, a **gem mine**, forests and a dark forest.
- A **city** in the northeast, a **desert** in the southwest and a **tundra** in the southeast.
- A **hidden underwater city** in the northwest, about 35 m down. Nothing shows from the surface; you find it only by walking to the back of the **cave** between the forest and the coast. Its own cave leads back.
- **Signposts** at road forks, and landmarks you can see from a distance.
- **World map screen** (Map button): places stay fogged until you discover them, then show in gold.
- **Fast travel:** tap a gold place on the map and "Travel here"; your horse comes along. **(Checked on device: "fast travel worked".)**
- World bounds and respawn, so you can't ride off a cliff into nothing.

### Sound
- Hoof beats and footsteps that match the ground, horse breathing (rising with the gait) and voice (whinny, nicker, snort), tack, gate, pump and hay sounds, and background sound per region. All CC0. **(Checked on device: "sounds is good for now".)** See [`unity/Assets/Sound/README.md`](unity/Assets/Sound/README.md).

### App
- App icon: the paint horse on a blue background.
- The app is named A Horse Chapter under the icon and on the title screen.

### In progress (not yet in the dev download)
- **Breeding and foals** at Juan's Breeding Barn: breed a mare, the foal is born after a few game days, grows up and can be ridden.
- **Dressage test** at the dressage arena, and dressage championships on the notice board.
- **More horse stats:** turning, obedience and calmness, trained by the stablehands.
- **Feed boosts** (sweet feed, electrolytes) and garden extras (rake, nutrients, fast-growing and big crops).
- Ongoing realism work on gaits, jumping, horse faces and the sea city.

The full design checklist is [`docs/game-design-42.md`](docs/game-design-42.md), and every request and bug, with its status, is in [`docs/request-backlog.md`](docs/request-backlog.md).

## Repository layout

| Path | What it is |
|---|---|
| [`unity/`](unity/) | **The game.** Unity project; the scene is generated at build time. See [`unity/README.md`](unity/README.md). |
| `unity/Assets/Ranch/` | Ranch, horses, riding, care, barn, shops, tasks, shows |
| `unity/Assets/World/` | The world map: land, sea, town, farms, city, regions |
| `unity/Assets/People/` | Rider, townsfolk and merfolk models and behavior |
| `unity/Assets/Sound/` | Sound system |
| `unity/Assets/Save/`, `unity/Assets/Opening/` | Profiles and saves; the opening story |
| `unity/Tools/` | Blender and Python scripts that build the art and data |
| [`unity/THIRD_PARTY_NOTICES.md`](unity/THIRD_PARTY_NOTICES.md) | License of every asset in the game |
| [`docs/`](docs/) | Build handoff, request backlog, 42-point design, preferences, world map guide |
| `concept-art-gallery/`, `media/` | Concept art the game is judged against |
| `HorseGame/` | **Legacy** Swift/SceneKit app (old bundle ID `com.timberwilde.horse_game`). Kept for reference. |
| `web-3d-game/` | **Legacy** Three.js prototype. Reference only; never published. |
| `accounts-api/` | Scaffold for cross-device accounts and cloud saves (not yet wired to the Unity game) |

## How builds work

The workflow [`.github/workflows/unity-ios.yml`](.github/workflows/unity-ios.yml) runs on pushes that touch `unity/**`:

1. **Unity export (Linux):** game-ci generates the scene, renders CI screenshots (pushed to the `ci-screenshots` branch) and exports the iOS Xcode project.
2. **Unsigned IPA (macOS):** archives the Xcode project with signing off and packages the SideStore IPA.
3. **Publish:** builds of `ongoing` replace the IPA on `unity-dev-latest`.

A full run takes about 20 to 26 minutes. It needs the repository secrets `UNITY_LICENSE`, `UNITY_EMAIL` and `UNITY_PASSWORD`.

Rules for CI (from [`CLAUDE.md`](CLAUDE.md)): one IPA run at a time, put `[skip ci]` on work-in-progress and docs-only commits, and build only the SideStore IPA unless asked otherwise. The older [`build-ios-ipa.yml`](.github/workflows/build-ios-ipa.yml) builds the legacy SceneKit app.

## Branches and pull requests

- `main`: default branch. Every change needs a PR.
- `ongoing`: working branch. Feature branches open PRs into `ongoing`; then `ongoing` is merged into `main`.
- The user merges into `main`. No force-pushes to either branch.

## Working on this repo

Read [`CLAUDE.md`](CLAUDE.md) first. It holds the standing rules (realism bar, free assets only, no copyrighted reference art or private horse files in the repo, secrets by name only) and points to the full history in [`docs/build-handoff.md`](docs/build-handoff.md).
