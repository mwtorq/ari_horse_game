````markdown
---
cursor:
  subagentId: "bc-1a36a7bf-0375-5547-8d8a-aa97518cc44a"
---

# PR #39 SideStore IPA failure

- **Check:** Build iOS (App Store IPA) / iOS (SideStore IPA)
- **Job:** https://github.com/mwtorq/ari_horse_game/actions/runs/46087493531/job/140800398340
- **Commit:** c3a63184b0de9a22f3668d00eea0376f88164ce5
- **Base:** 6c4d9a26f5bc8a5bbc9b74ee6bd3df975471a14c (main)

## Verdict

Pre-existing **main** SideStore/`HorseGame.xcodeproj` parse failure. **Not** caused by this PR’s web-3d-only changes.

## Failing step

`Build unsigned IPA for SideStore` → `./scripts/package-ios-sidestore.sh` → `xcodebuild … archive` exit **74**.

```
JSON text did not start with array or object …
xcodebuild: error: Unable to read project 'HorseGame.xcodeproj'.
Reason: The project ‘HorseGame’ is damaged and cannot be opened due to a parse error.
```

## Why App Store looked green

App Store job skipped the real archive: missing signing secrets (`signing=skipped-missing-secrets`). It never ran `xcodebuild` against the project.

## Diff relation

PR #39 files are exclusively under `web-3d-game/`. Same SideStore error on main push for merge #32 (`6c4d9a26`). Other recent iOS-3D branches that succeeded carry a different/larger `project.pbxproj` (SceneKit entries) not yet on this main tip.
````
