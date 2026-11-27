# Horse Game (`ari_horse_game`)

Native iOS game (SpriteKit + Swift) for **iPhone and iPad**. Browser 3D remains a separate prototype under `web-3d-game/`; playable performance target is this native IPA.

- **Display name:** Horse Game (temporary)
- **Bundle ID:** `com.timberwilde.horse_game`
- **Deployment target:** iOS 17.0
- **Version:** 0.3.0

## Native play (v0.3 — B5/B6 in progress)

- Title → full creator → NYC opening → Emerald Pasture free-roam
- Painterly Ride and Rescue–proportion horse/rider (ranch neutrals, Horse Tales lighting)
- Care, shops, shows, wild tame, mower, auto-care, discovery fast travel, day clock
- Track remaining gaps: `docs` parity tracker in Project store (ios-parity-gaps)

Still expanding to 100% web feature parity; no web publishes.

## Browser 3D ride (`web-3d-game/`)

Separate Three.js slice (not the iOS performance path):

```bash
cd web-3d-game && npm install && npm run dev
```

## Central accounts API (`accounts-api/`) — B7 scaffold

Cross-device profiles / GameSave sync API (email+password, email verify, TOTP MFA, Postgres/PGlite). See `accounts-api/README.md`. Not a horse-3d-play publish.

```bash
cd accounts-api && npm install && ALLOW_DEV_AUTH=1 npm run smoke
```

## Branches

- `main` — default / release
- `ongoing` — day-to-day working branch
- Prefs: PRs ideally **`ongoing` → `main`**; agent feature branches may PR **`cursor/…` → `main`** for review

## CI: iOS IPAs

Workflow: [`.github/workflows/build-ios-ipa.yml`](.github/workflows/build-ios-ipa.yml) (mirror of dog_show / jrtca-results iOS jobs; **macos-15** GitHub-hosted runners; no self-hosted Mac).

| Job | Artifact | When |
|---|---|---|
| **iOS (SideStore IPA)** | `ios-sidestore` → `releases/horse-game-*-sidestore.ipa` + `ios-build-note.txt` | Every push to `main`/`ongoing`, PRs to `main`, `workflow_dispatch` |
| **iOS (App Store IPA)** | `ios-appstore` → `releases/horse-game-*-appstore.ipa` + `ios-appstore-note.txt` | Same triggers **only if** signing secrets are present; otherwise skips cleanly |

### GitHub Actions secrets (App Store job only)

Same names/flow as dog_show_results_app:

- `APP_STORE_CONNECT_API_KEY`
- `APP_STORE_CONNECT_API_KEY_ID`
- `APP_STORE_CONNECT_ISSUER_ID`
- `BUILD_CERTIFICATE_BASE64`
- `P12_PASSWORD`
- `BUILD_PROVISION_PROFILE_BASE64`

`BUILD_PROVISION_PROFILE_BASE64` must be an App Store distribution profile for **`com.timberwilde.horse_game`**.

### Local packaging (on macOS)

```bash
./scripts/package-ios-sidestore.sh  # unsigned SideStore IPA
./scripts/package-ios-appstore.sh   # needs cert + profile imported
```

Artifacts land in `releases/`.
