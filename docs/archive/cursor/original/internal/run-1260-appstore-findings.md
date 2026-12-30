# #1260 App Store + twin-run findings

## Run URLs

| Run | Event | SHA | URL |
|-----|-------|-----|-----|
| **#1260** (PR tip) | `pull_request` | `f5dee4e4c4` | https://github.com/mwtorq/ari_horse_game/actions/runs/46293154797 |
| #1259 (push twin) | `push` | `f5dee4e4c4` | https://github.com/mwtorq/ari_horse_game/actions/runs/46293150762 |

PR: https://github.com/mwtorq/ari_horse_game/pull/46 (`cursor/combined-densify-ipa-now` → `main`).

## 1) Why App Store ran on #1260 (SideStore-only break)

The App Store job `if` only checked `github.ref_name != 'cursor/combined-densify-ipa-now'`.

On **push**, `ref_name` is the branch → skip works (#1259 App Store = skipped).

On **pull_request**, `ref_name` is the PR merge ref (e.g. `46/merge`), **not** the head branch name → guard is false → App Store is scheduled.

## 2) What #1260 App Store actually built / compiled

- **Checkout ref:** `refs/remotes/pull/46/merge` → merge commit `9b641ae` = **Merge `f5dee4e4c4` into `53faf931` (main)**.
- **Did it compile?** **No.** Steps: checkout → pbxproj assert → Xcode 26 → Import signing → **Archive skipped** → Record skip note → Upload `ios-appstore-skipped`.
- Signing path printed: `App Store signing secrets not configured yet; skipping signed IPA`.
- Job conclusion **success** without any `xcodebuild` archive of the game (~13s).

So App Store “green” on #1260 does **not** mean `f5dee4e4c4` compiled clean, and it is **not** a different scheme/config that somehow avoided the ~303 errors.

## 3) SideStore on the same run

#1260 SideStore **did** compile the same tip (merge of `f5dee4e4c4`) and failed with **303** `HorseGame/…: error:` lines — same failure class as #1259. No evidence of a cleaner ref or alternate scheme.

## 4) Workflow hardening (local, not pushed yet)

In `.github/workflows/build-ios-ipa.yml` on this tip (pending densify fix push):

1. **Removed `pull_request` from `on:`** so an open PR tip cannot twin a push into a second run (merge-commit workflow for PR #46 will not match `pull_request`).
2. **SideStore job** `if: github.head_ref != 'cursor/combined-densify-ipa-now'` (belt-and-suspenders if a PR event ever returns).
3. **App Store job** also skips when `github.head_ref` or `github.event.pull_request.head.ref` is the combined branch (covers every event type; fixes the `46/merge` ref_name hole).
4. **Concurrency** group uses `github.head_ref || github.ref_name` so push/PR share one cancel group if a residual PR run appears.

Densify compile patches + this workflow change should ship in the **one** approved re-push; not pushed in this investigation turn.
