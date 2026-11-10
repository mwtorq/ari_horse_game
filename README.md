# Horse Game (`ari_horse_game`)

Native iOS game scaffold (SpriteKit + Swift).

- **Display name:** Horse Game (temporary)
- **Bundle ID:** `com.timberwilde.horse_game`
- **Deployment target:** iOS 17.0

## Intended pillars (not built yet)

Ride, care, show, race, and quests. This repo currently ships only a minimal SpriteKit scene so the App Store IPA workflow is valid.

## Branches

- `main` — default / release
- `ongoing` — day-to-day integration; open feature PRs against `ongoing`
- Merge `ongoing` → `main` for release cuts

## CI: App Store IPA

Workflow: `.github/workflows/build-ios-ipa.yml` (IPA-only mirror of the dog_show / jrtca-results App Store job).

Triggers: push to `main` or `ongoing`, and `workflow_dispatch`.

### GitHub Actions secrets (names only)

Same names/flow as dog_show_results_app:

- `APP_STORE_CONNECT_API_KEY`
- `APP_STORE_CONNECT_API_KEY_ID`
- `APP_STORE_CONNECT_ISSUER_ID`
- `BUILD_CERTIFICATE_BASE64`
- `P12_PASSWORD`
- `BUILD_PROVISION_PROFILE_BASE64`

`BUILD_PROVISION_PROFILE_BASE64` must be an App Store distribution profile for **`com.timberwilde.horse_game`** (not the jrtca_results profile).

### Local packaging (on macOS, after importing cert/profile)

```bash
./scripts/package-ios-appstore.sh
```

Artifacts land in `releases/`.
