````markdown
---
cursor:
  subagentId: "bc-f1cb7f34-c334-5735-972b-aedffb02da5e"
---

# AHG-38 — Main CI failure after #28/#29/#32

## Verdict
Only **post-#32** main is red. Failure is **iOS (SideStore IPA)** parse damage in `HorseGame.xcodeproj/project.pbxproj`. Fix PR opened against `main`.

## Failing check (main tip `6c4d9a2`)
| Job | Conclusion | Notes |
|-----|------------|-------|
| iOS (SideStore IPA) | **failure** | Exit 74; xcodebuild cannot open project |
| iOS (App Store IPA) | success | Signing secrets empty → **skip** signed IPA |

- Workflow run: https://github.com/mwtorq/ari_horse_game/actions/runs/45923735321
- SideStore job: https://github.com/mwtorq/ari_horse_game/actions/runs/45923735321/job/140260185706
- Trigger: merge #32 (`Merge pull request #32 from mwtorq/cursor/central-accounts-a823`)

### Log excerpt (SideStore)
```
xcodebuild: error: Unable to read project 'HorseGame.xcodeproj'.
Reason: The project 'HorseGame' is damaged and cannot be opened due to a parse error.
… JSON text did not start with array or object …
##[error]Process completed with exit code 74.
```

## Prior merges
| Merge | SideStore | App Store |
|-------|-----------|-----------|
| #29 (`5cb9e1b`) | success | success (skip if no secrets) |
| #32 (`6c4d9a2`) | **failure** | success (skip) |

No open PRs at investigation time.

## Root cause
Bad conflict resolution in commit `5d8c6c3` (“Merge main into central-accounts…”): `Products` PBXGroup `children` contained nested `PBXFileReference` object definitions for Cloud files instead of only `HorseGame.app`. Duplicate object IDs / invalid OpenStep syntax → Xcode parse failure.

## Fix
Branch `cursor/fix-pbxproj-ci-da5e`: restore Products children to `HorseGame.app` only.

## Accounts
`accounts-api` has **no** GitHub Actions workflow. Backlog **B8** (SMTP secrets + horse-accounts publish) is separate user action — not GH CI; no web publish per assignment.

## PR
https://github.com/mwtorq/ari_horse_game/pull/33 — **CI green** on `c251eb9` (SideStore + App Store both success; SideStore archived in ~31s). Ready to merge.
````
