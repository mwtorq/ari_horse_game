# iOS native SpriteKit overhaul (AHG-32)

## Workflow (existing, reused)

- Path: `.github/workflows/build-ios-ipa.yml`
- Name: **Build iOS (App Store IPA)**
- Runners: **macos-15** (GitHub-hosted; no project Mac self-hosted)
- Triggers: push `main`/`ongoing`, **PRs → main** (added), `workflow_dispatch`
- Jobs:
  1. **iOS (SideStore IPA)** — unsigned archive via `scripts/package-ios-sidestore.sh`
  2. **iOS (App Store IPA)** — signed via `scripts/package-ios-appstore.sh` when secrets present; else skip

## Artifacts

| Artifact name | Contents |
|---|---|
| `ios-sidestore` | `releases/horse-game-*-sidestore.ipa`, `releases/ios-build-note.txt` |
| `ios-appstore` | `releases/horse-game-*-appstore.ipa`, `releases/ios-appstore-note.txt` (only when signed) |
| `ios-appstore-skipped` | `releases/ios-appstore-note.txt` with `signing=skipped-missing-secrets` |

Latest green SideStore on `main` before this PR: run `45916020588` (~11s archive). App Store job skipped (no secrets).

## Signing blockers

Secrets must exist on **mwtorq/ari_horse_game** (same names as dog_show_results_app):

- `APP_STORE_CONNECT_API_KEY`
- `APP_STORE_CONNECT_API_KEY_ID`
- `APP_STORE_CONNECT_ISSUER_ID`
- `BUILD_CERTIFICATE_BASE64`
- `P12_PASSWORD`
- `BUILD_PROVISION_PROFILE_BASE64` — **must** be App Store profile for `com.timberwilde.horse_game` (not dog_show / jrtca)

Until then: SideStore IPA is the shippable CI output; App Store job succeeds by skipping.

## Native overhaul (this PR)

- Bundle `com.timberwilde.horse_game`, display **Horse Game**, iOS 17, devices 1,2 (iPhone+iPad), Metal capability
- Version **0.2.0** (build 2)
- Playable SpriteKit pasture: onboarding, Morgan + rider, gaits, touch stick/gait/jump, camera follow, cached textures, SKView 60fps / cull / ignoresSiblingOrder
- Did **not** touch web-3d-game bugfixes

## Branch / PR

- Branch: `cursor/ios-native-overhaul-ee64` → `main`
