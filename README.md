# Horse Game (`ari_horse_game`)

Native iOS game scaffold (SpriteKit + Swift).

- **Display name:** Horse Game (temporary)
- **Bundle ID:** `com.timberwilde.horse_game`
- **Deployment target:** iOS 17.0

## Intended pillars (not built yet)

Ride, care, show, race, and quests. This repo currently ships only a minimal SpriteKit scene so the App Store IPA workflow is valid.

## Branches

- `main` — default / release
- `ongoing` — day-to-day working branch (all work lands here)
- All PRs are **`ongoing` → `main`**

## CI: iOS IPAs

Workflow: `.github/workflows/build-ios-ipa.yml` (mirror of the dog_show / jrtca-results iOS jobs; no Android).

- **App Store IPA** (signed): push to `main` / `ongoing`, or `workflow_dispatch`
- **SideStore IPA** (unsigned): same triggers (no signing secrets)

### GitHub Actions secrets (App Store job only)

Same names/flow as dog_show_results_app:

- `APP_STORE_CONNECT_API_KEY`
- `APP_STORE_CONNECT_API_KEY_ID`
- `APP_STORE_CONNECT_ISSUER_ID`
- `BUILD_CERTIFICATE_BASE64`
- `P12_PASSWORD`
- `BUILD_PROVISION_PROFILE_BASE64`

`BUILD_PROVISION_PROFILE_BASE64` must be an App Store distribution profile for **`com.timberwilde.horse_game`** (not the jrtca_results profile).

Until those secrets exist on this repo, the App Store job **skips** (success) so SideStore remains the clean base CI build.

### Local packaging (on macOS)

```bash
./scripts/package-ios-appstore.sh    # needs cert + profile imported
./scripts/package-ios-sidestore.sh  # unsigned SideStore IPA
```

Artifacts land in `releases/`.
