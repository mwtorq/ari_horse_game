# Engine migration assessment: Unity 6, Unreal 5, Godot 4, or stay native

**Recommendation: move to Unity 6 using the Universal Render Pipeline (URP).** The Unity project is exported on a Linux runner with game-ci, and only the Xcode compile runs on macOS. Keep the existing `accounts-api` backend as it is. Godot 4 is the low-cost fallback. Staying native is only worth it if the user accepts a lower ceiling on visuals. Rule out Unreal 5 under these CI constraints.

Scope: this is an assessment only, with no code changes, pushes, or CI runs. The inputs were the repo's top-level structure and file names in `mwtorq/ari_horse_game@main`, one concept-art frame (`concept-art-gallery/nyc-opening/04a-farm-fifteen-years-ago.jpg`), the [horse shortlist](horse-rider-shortlist.md), the densify format note, and the last 5 runs of `build-ios-ipa.yml`. Vendor prices and CI behavior come from my knowledge as of late 2026 and were **not re-verified online**. Unverified items are marked.

## 1. Facts that shape the decision

- **The repo is private.** On private repos, GitHub bills macOS minutes at 10 times the Linux rate, so every macOS minute saved matters. The current native build takes about 6–9 minutes (runs on Nov 29 took 6m20s and 9m25s).
- **The target is painterly realism, not photorealism.** The concept frames show soft illustrated realism: full trees, meadow grass, a red barn, white fences, and a warm, even sky. URP-class mobile rendering with good assets and color grading can reach that look. Lumen-class global illumination is not needed.
- **Why the native work failed is already documented.** About 26 internal visual passes (`internal/ahg43-ios3d-v3…v26`, and `docs/graphics-engine-rewrite-plan.md` §1) all hit the same root cause: procedural low-polygon geometry with no editor, so every visual change needed a CI round trip. Any option that adds real assets **and** a way to preview scenes outside CI fixes most of the problem.
- **Apple soft-deprecated SceneKit at WWDC 2025**, so rebuilding on SceneKit is a dead end.
- **The current Swift code is small.** It is about 15.3k lines across 36 files, and two files hold about 55% of it: `GameFlowViews.swift` (4,771 lines) and `RanchSCNWorld.swift` (3,716 lines). Generated densify content already lives in data shards (`ht`, `htart`, `opening`, `worldmap`, `nyc`), so it can be ported by writing an importer instead of rewriting it.

## 2. Systems to port (from file names only)

| System | Swift files today | Engine-agnostic parts to keep |
|---|---|---|
| Profiles, accounts, cloud saves | `Cloud/CloudAuthClient`, `CloudSaveStore`, `KeychainSessionStore`, `PlayerProfile`, `GameSave` (911 lines) | `accounts-api` (Next.js plus Postgres, with MFA, Sign in with Apple and password resets) stays unchanged. Only the client is rewritten. |
| Opening story (NYC prologue, then farm inheritance) | `OnboardingView`, most of `GameFlowViews`, `LocaleAudio` | Storyboard frames in `concept-art-gallery/nyc-opening/`, the `opening` and `nyc` densify shards, and `web-3d-game/src/game/opening.ts` as a reference |
| Ranch care loop | `QuestSystem`, `DayClock`, `GameSession`, `Gait`, `ShowRuntime`, `RanchWorld`, `RanchSCNWorld`, `PastureWorld` | Game rules port directly. The 3D world is rebuilt with real assets rather than ported. |
| World map and town travel | `WorldPlace`, `WorldCoords3D`, `docs/world-map-guide.md` | Place and coordinate data |
| Densify data | `GeometryKit3D` plus runtime loaders, using shards from `internal/densify-shards/` | The shard JSON format (see `internal/densify-data-format.md`). The importer turns it into prefabs or scenes. |
| Horse, rider, appearance | `Horse3DNode`, `Rider3DNode`, `AppearanceCatalog`, `BundledModel3D` | The Sleipner horse. The rider comes from the AnimalDev Classic Horse pack or Mixamo per the shortlist. Appearance catalog data carries over. |
| HUD, controls, theme | `HUDNode`, `TouchControlsNode`, `Theme`, `RanchPalette` | Palette values |
| Legacy 2D (SpriteKit) | `GameScene`, `HorseNode`, `RiderNode`, `PainterlySprites`, `TextureFactory*` | Retire these. |

## 3. Option comparison

### Unity 6 with URP (rank 1)

- **CI:** [game-ci](https://game.ci) `unity-builder` exports the **iOS Xcode project on an `ubuntu` runner**, which costs Linux minutes. A short macOS job then runs `xcodebuild archive CODE_SIGNING_ALLOWED=NO` and zips `Payload/`, so the existing `scripts/package-ios-sidestore.sh` approach carries over almost unchanged.
  - **License:** Unity Personal activates through game-ci's `UNITY_EMAIL`, `UNITY_PASSWORD` and `UNITY_LICENSE` secrets. Unverified: the account may need two-factor authentication relaxed, or a `.ulf` file created once by hand on any machine, including Linux.
  - **Time:** a cold Linux export takes about 15–25 minutes, or about 6–12 minutes with the `Library/` folder cached. The macOS IL2CPP Xcode build takes about 10–20 minutes.
  - **Minutes and size:** about 100–200 billed macOS-equivalent minutes per IPA, versus about 70–90 today. The IPA would be about 120–300 MB with a ranch scene and the Sleipner horse, versus 60–80 MB for an empty URP project.
  - **Minute savers:** export on PRs only (Linux), and run the macOS job only on `main` or `workflow_dispatch`.
- **Look on iPhone:**
  - **Rendering and lighting:** URP gives physically based materials, baked lightmaps and probes, soft shadows, post-processing (tonemapping, color grading, bloom), and GPU-instanced terrain detail grass.
  - **Grass and terrain:** Unity Terrain plus a grass or wind shader asset. Instancing is solid on A15 and later chips.
  - **Fur and mane:** Sleipner's 2K coat maps plus alpha-card mane and tail with an anisotropic hair shader. Real strand or shell fur is too expensive on any engine for mobile.
  - **Assets:** the deepest store. It includes [Malbers Horse AnimSet Pro](https://assetstore.unity.com/packages/3d/characters/animals/horse-animset-pro-riding-system-79902) ($74.99, often $37.49), which gives a riding controller plus realistic horses. Unverified: Malbers' Animal Controller may be free and able to drive the Sleipner rig. The store also has farm, barn and meadow packs and nature shaders, usually about $20–90 each (prices unverified).
- **Port effort: medium-high.** Everything is rewritten in C#. The SwiftUI menus in `GameFlowViews` move to UI Toolkit or uGUI. Keychain and Sign in with Apple use small native plugins; a free Sign in with Apple plugin exists. An alternative is **Unity as a Library** inside the current SwiftUI app, which keeps the menus and the opening story in Swift. It makes CI and memory more fragile, so keep it as a fallback only.
- **Cost and license:** Unity 6 Personal is free under $200k revenue in the last 12 months, the splash screen is optional, and the runtime fee was canceled in 2024. Assets cost about $100–250 one time. Apple: SideStore is free; TestFlight and the App Store need the $99/yr program.
- **Risks:**
  - game-ci's Personal activation flow has changed before.
  - The `Library/` cache can exceed the 10 GB Actions cache limit if assets grow.
  - Unity's licensing history makes trust a concern.
  - The editor needs a GPU for real preview work. On the Linux agent VM, use Xvfb plus Mesa screenshots, which is unverified, or test standalone Linux builds.

### Godot 4.5 or later (rank 2, fallback)

- **CI:** the headless editor plus export templates is about 1 GB to download and needs no license. Exporting the iOS Xcode project is believed to work on Linux (unverified for 4.x; a macOS export also works), followed by the same unsigned `xcodebuild` and zip steps. Builds take about 5–10 minutes total and the IPA is about 50–150 MB, the cheapest of the engines.
- **Look:**
  - **Rendering:** Mobile or Forward+ on Metal, with a native Metal driver since 4.4.
  - **Grass and terrain:** MultiMesh grass with custom shaders, and Terrain3D (MIT) for terrain.
  - **Gap:** a reachable look, but less refined than URP (shadows, post-processing, foliage tooling), and every grass and wind effect is built by hand.
  - **Assets:** the store is thin. There is no Malbers equivalent, so riding and gait logic would be written from scratch.
- **Port effort: medium-high.** The rewrite would be in GDScript, or in C#, whose iOS support is still maturing (risk). UI is Control nodes.
- **Cost and license:** MIT, $0.
- **Risks:** a lower visual ceiling for "realistic," more custom shader work, and a small hiring and asset ecosystem.

### Stay native with RealityKit and real assets (rank 3)

- **CI:** the build stays as it is today (about 6–9 minutes), with no new licenses and the smallest IPA.
- **Look:**
  - **What it gives:** RealityKit offers physically based rendering, image-based lighting, shadows, and Metal `CustomMaterial` surface shaders on iOS.
  - **What it lacks:** no terrain system, no foliage tooling, and limited instancing. Unverified: newer releases add mesh-instancing APIs.
  - **Authoring:** materials made in Reality Composer Pro need a Mac.
  - **Assets:** Sleipner ships USDZ directly, which helps. Environment kits come in as USDZ conversions from Blender, built with scripts.
- **Port effort: low to medium.** Game logic and SwiftUI stay. Only the `RanchSCNWorld`, `Horse3DNode` and `Rider3DNode` layer is rebuilt.
- **Cost:** $0 beyond assets.
- **Risks:**
  - It keeps the **no-editor iteration loop** that caused about 26 failed passes.
  - It has the lowest ceiling for grass and foliage.
  - Rebuilding on SceneKit instead is not advisable because SceneKit is deprecated.

### Unreal Engine 5 (rank 4, not viable here)

- **CI:** iOS packaging must run on macOS, and there are no prebuilt engine images for macOS CI. The installed engine is 50–100+ GB, which is far above the 10 GB Actions cache limit, and building from source takes hours per runner. In practice this needs a self-hosted Mac, which breaks the constraints. The IPA would be at least about 200 MB.
- **Look:** the highest ceiling, but Nanite and Lumen are largely unavailable on the iOS mobile renderer, so the practical iPhone result is close to Unity URP.
- **Port effort:** high (C++ or Blueprints).
- **Cost:** free until $1M gross per product, then a 5% royalty. Fab has horse and environment content.
- **Risks:** the CI build is effectively blocked, and it is the largest and slowest option for agents to work in.

### Summary

| | Unity 6 URP | Godot 4 | RealityKit (native) | Unreal 5 |
|---|---|---|---|---|
| Headless build on GitHub runners | Yes (Linux export plus macOS Xcode build) | Yes | Yes (unchanged) | Not practical |
| macOS minutes per IPA (×10 billing) | About 10–20 | About 5–10 | About 6–9 | Not practical |
| IPA size | 120–300 MB | 50–150 MB | 60–150 MB | 200 MB or more |
| Can reach the concept-art look | High | Medium | Medium-low | High, but blocked |
| Ready-made horse and riding assets | Malbers and others | None | Sleipner only | Some on Fab |
| Port effort | Medium-high | Medium-high | Low-medium | High |
| Engine cost | $0 under $200k | $0 | $0 | $0 under $1M |

## 4. Phased plan for Unity

**Milestone 1 (go or no-go gate):**

- **Goal:** prove that an engine IPA builds on CI and shows the Sleipner horse on a ranch scene matching `04a-farm-fifteen-years-ago.jpg`. Do this in a new `unity/` folder on a branch, leaving the Swift app untouched.
- **CI work:**
  1. A Linux job that runs game-ci and exports Xcode with the `Library/` folder cached.
  2. A macOS job that runs an unsigned archive and builds `AHorseChapter-unsigned.ipa`, with the bundle ID `com.timberwilde.ahorsechapter` unchanged.
  3. Run it with `workflow_dispatch` only.
- **Scene work:**
  1. A URP mobile pipeline asset with baked lighting.
  2. Unity Terrain with instanced grass, one farm or barn pack, white fences, and trees.
  3. Sleipner idle and walk clips, a fixed orbit camera, and color grading tuned to the concept art.
- **Acceptance:** a side-by-side screenshot of the concept frame and the result, judged by the user. The CI cost must stay at or under about 25 macOS minutes per IPA.
- **Kill criteria:** game-ci activation can't be automated, or the user judges the screenshot below about 70% of expectations. If either happens, fall back to Godot using the same scene recipe.

**Port order after Milestone 1:**

1. **Accounts, profiles and saves:** a C# client for `accounts-api`, plus Keychain and Sign in with Apple plugins. This comes first because every other system needs a profile.
2. **Ranch care loop:** day clock, quests, gaits, care actions, and the Malbers or Animal Controller riding setup.
3. **Horse and rider appearance:** Sleipner tack, the AnimalDev rider, and porting the appearance catalog.
4. **Opening story:** the NYC prologue scenes from storyboard frames, plus UI flows from `GameFlowViews`.
5. **World map and town travel:** scenes or Addressables for each place.
6. **Densify importer:** an editor script that turns the shard JSON into prefabs.
7. **Release hardening:** size and performance on device, SideStore and AltStore source refresh, and optional TestFlight.

After that, retire the Swift app.

## 5. Token estimates per phase

Rates are illustrative: $3 per 1M uncached input, $0.30 per 1M cached input, and $15 per 1M output, with 70% of input cached. That works out to $1.11 per 1M total input tokens, and cached tokens are a subset of input. The uncertainty is about 0.6 to 2 times each figure, driven mostly by the number of visual iterations and CI fixes.

| Phase | Input tokens (cached) | Output tokens | Cost |
|---|---|---|---|
| M1: CI pipeline plus Sleipner ranch scene | 3.0M (2.1M) | 250k | $7.08 |
| 1. Accounts, profiles, saves | 1.2M (0.84M) | 100k | $2.83 |
| 2. Ranch care loop | 1.5M (1.05M) | 120k | $3.47 |
| 3. Horse and rider appearance plus tack | 1.5M (1.05M) | 120k | $3.47 |
| 4. Opening story | 2.0M (1.4M) | 160k | $4.62 |
| 5. World map and town travel | 1.8M (1.26M) | 140k | $4.10 |
| 6. Densify importer | 1.0M (0.7M) | 80k | $2.31 |
| 7. Release hardening | 0.8M (0.56M) | 50k | $1.64 |
| **Total** | **12.8M (8.96M)** | **1.02M** | **about $29.50 (range $18–60)** |

These figures exclude Actions minutes and asset purchases. Asset purchases are estimated at $100–250.

## 6. Decisions needed from the user

1. Approve Unity 6 for Milestone 1, or choose Godot or native instead.
2. Approve the asset budget, about $100–250 (Malbers on sale, an environment pack, and a grass shader), or set a strict free-only constraint.
3. Approve creating a Unity account and adding three repo secrets for game-ci.
