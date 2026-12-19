# A Horse Chapter (`ari_horse_game`)

A realistic 3D horse ranch game for **iPhone and iPad**. You inherit your great-grandmother's rundown ranch, care for and ride your horses, tame wild ones, compete in shows and explore a large world with a town, farms, a city, a desert, a tundra and a hidden city under the sea.

The game is being built in **Unity 6.3 LTS with URP**, in the [`unity/`](unity/) folder. Realism is a hard ship bar: never blocky, voxel or cartoon-styled.

- **Display name:** Horse Game (for now)
- **Bundle ID:** `com.timberwilde.ahorsechapter`
- **Engine:** Unity `6000.3.29f1`, Universal Render Pipeline (fallback: Godot 4)
- **Distribution:** unsigned IPA for SideStore, built on GitHub-hosted macOS runners (there is no Mac in the loop)

Status as of December 19, 2026: in active development. Most of the features below are built and in the dev download, but many still await an on-device check.

## Download the dev build

The latest build of the `ongoing` branch is published to the prerelease **[`unity-dev-latest`](https://github.com/mwtorq/ari_horse_game/releases/tag/unity-dev-latest)** as `AHorseChapter-dev-unsigned.ipa`. Install it with SideStore. The release notes name the GitHub Actions run that built it.

Feature-branch builds go to `unity-dev-preview`, and the world map branch goes to `unity-dev-world`. Use those only for testing a branch.

## What's in the game

**Start and saves**
- Title screen with Continue, New game and Profiles. Name your rider and farm; several profiles per device.
- Opening story: New York City, a phone call about Great-Grandma Nina's farm, photos then and now, and a fly-in over the real world to the ranch. Skippable.
- Coins, XP (levels to 50), items, horses and progress save per profile.

**The ranch**
- Walk the ranch in first person: farmhouse, gambrel barn, fences, gates that swing open, paddock, trees and wildflower meadows.
- Walk-in barn with six stalls, bedding, water buckets, a storage bay and lamps. Dismount in a free stall to give a horse its stall.
- In progress: a rundown ranch you repair, and a walk-in ranch house with an interior.

**Horses and riding**
- Two horses: a paint horse with a Western saddle and an Akhal-Teke. Each has its own gaits (walk, trot, posting trot, canter, gallop) with planted hooves.
- One finger moves (and steers while riding), two fingers move the camera.
- Jumping with a timing bar and rails that fall, practice jumps in the paddock.
- Sprint with an energy bar that drains and recharges.
- Lead a horse on foot and turn it out to graze.
- Wild herds near the ranch: calm a horse, feed it, ride it home and it stays.
- Horse talents (speed and jumping) that grow with work.
- Wading and swimming in the sea.

**Care**
- Fed, Water and Coat levels that run down over time and faster with work. Hay from the hay stack, the hand pump and trough, and brushing. A hungry or thirsty horse won't gallop.

**Shows, town and people**
- Jumping show round at the jump ring, a timed race lap at the racetrack and a barrel round at the barrel pen, with ribbons, coins and XP.
- Shops you can walk into, with treats, carrots and a brush to buy.
- Three daily tasks, and one daily favor from each named townsperson.
- Townsfolk, stablehands, show hosts and merfolk who walk around, greet you and look at you as you pass.

**World**
- A large world around the ranch, laid out from the user's map: country town, four neighbor farms, dressage arena, jump ring, racetrack, barrel pen, beach, mine, cave, a city in the northeast, desert in the southwest, tundra in the southeast, and a hidden underwater city in the northwest.
- In progress: a world map screen with places revealed as you discover them, and a country-town look for the town.

**Sound**
- Hoof beats and footsteps that match the ground, horse breathing and voice, tack, gate, pump and hay sounds, and background sound per region. See [`unity/Assets/Sound/README.md`](unity/Assets/Sound/README.md).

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
