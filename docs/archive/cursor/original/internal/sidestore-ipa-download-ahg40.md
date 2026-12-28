````markdown
---
cursor:
  subagentId: "bc-f7f66bc9-5aa2-5607-b29f-69620d4751f8"
---

# SideStore IPA for the user (AHG-40)

## Source chosen

- **#33 not merged** (open: Fix SideStore CI / `cursor/fix-pbxproj-ci-da5e`).
- Latest green SideStore job is on that PR branch (preferred over broken `main` after #32).
- Run: https://github.com/mwtorq/ari_horse_game/actions/runs/45923991267
- Jobs: `iOS (SideStore IPA)` success; `iOS (App Store IPA)` success (signing skipped — secrets unset).
- Artifact: `ios-sidestore` id `15165084381` (~272 KB zip / 279046-byte IPA).
- Expires: 2027-02-25 (artifact retention).

## Files placed in Project store

| Path | Notes |
|------|--------|
| `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/horse-game-0.3.4-7-sidestore.ipa` | Unsigned SideStore IPA |
| `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/horse-game-0.3.4-7-sidestore-build-note.txt` | CI build note |

- SHA-256: `03c00c7feb9ab9f83854a98248a8fa29b762062eada86c7d61d8a5124919a603`
- Version/build: `0.3.4` / `7`
- Bundle: `com.timberwilde.horse_game`
- Signing: `unsigned-sidestore`
- Xcode 26.3 / SDK 26.2
- IPA size ~273 KB is expected (procedural SpriteKit; prior green main artifact ~277 KB).

## Direct download paths for the user

### A. From Project store (already copied)

Open/copy:

`/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/horse-game-0.3.4-7-sidestore.ipa`

### B. GitHub Actions UI (browser, signed into GitHub as repo collaborator)

1. Open https://github.com/mwtorq/ari_horse_game/actions/runs/45923991267
2. Scroll to **Artifacts**
3. Click **ios-sidestore** (downloads a zip)
4. Unzip → `horse-game-0.3.4-7-sidestore.ipa`

Artifact deep link: https://github.com/mwtorq/ari_horse_game/actions/runs/45923991267/artifacts/15165084381

### C. CLI (needs `gh` auth)

```bash
gh run download 45923991267 -R mwtorq/ari_horse_game -n ios-sidestore -D ./sidestore-ipa
# → ./sidestore-ipa/horse-game-0.3.4-7-sidestore.ipa
```

API zip (auth header required; not a public URL):

`https://api.github.com/repos/mwtorq/ari_horse_game/actions/artifacts/15165084381/zip`

## SideStore install (the user)

1. Install SideStore on the iPhone/iPad.
2. Transfer the `.ipa` to the device (AirDrop / Files / computer sync).
3. In SideStore → **+** → select `horse-game-0.3.4-7-sidestore.ipa`.
4. Trust/refresh as SideStore prompts (7-day refresh cycle for free Apple ID).

## Context notes

- `main` latest push run after #32 is **red** (damaged `HorseGame.xcodeproj`): https://github.com/mwtorq/ari_horse_game/actions/runs/45923735321
- Merge #33 to restore green SideStore on `main`; re-download from the post-merge main run when available.
- No code PR from this worker (delivery only).
````
