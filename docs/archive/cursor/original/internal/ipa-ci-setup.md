# IPA CI + SpriteKit scaffold

## Done
- Confirmed `main` default; created/pushed `ongoing` from `main`
- Scaffold landed on `ongoing`; PR model corrected to **`ongoing` → `main`** (all PRs)
- Native SpriteKit scaffold (not KMP): display name Horse Game, bundle `com.timberwilde.horse_game`, iOS 17
- IPA-only workflow mirrored from pasted dog_show/jrtca App Store job

## Files added
- `.github/workflows/build-ios-ipa.yml`
- `scripts/package-ios-appstore.sh`
- `HorseGame/` + `HorseGame.xcodeproj/` (+ shared scheme)
- `ExportOptions.plist` (template; script generates real options at build time)
- `README.md`, `.gitignore`, `releases/.gitkeep`

## Secrets (exact names from dog_show)
- `APP_STORE_CONNECT_API_KEY`
- `APP_STORE_CONNECT_API_KEY_ID`
- `APP_STORE_CONNECT_ISSUER_ID`
- `BUILD_CERTIFICATE_BASE64`
- `P12_PASSWORD`
- `BUILD_PROVISION_PROFILE_BASE64`

## PRs
- #1 feature→ongoing: merged/closed
- #2 **ongoing → main**: merged (scaffold + App Store IPA)
- #3 **ongoing → main**: https://github.com/mwtorq/ari_horse_game/pull/3 (SideStore IPA job)

## Preference update needed (coordinator)
Store `preferences.md` still says “Open PRs against `ongoing`”. User clarified: **all PRs are `ongoing` → `main`**.

## Blockers
- GitHub Actions secrets must exist on `ari_horse_game` (reuse dog_show values for API key/cert; **new** App Store profile for this bundle ID)
- dog_show repo still not readable from this agent environment (user pasted workflow instead)
- Green Action blocked until secrets + matching provisioning profile are present
