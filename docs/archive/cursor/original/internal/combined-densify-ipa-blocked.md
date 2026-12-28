# Combined densify SideStore IPA — blocked on Actions startup

## Auth (recovered)

- `gh api user` → **mwtorq** (active)
- Token scopes: `repo`, `workflow`, `gist`, `read:org`
- cursor[bot] still present as inactive account; not required for dispatch

## Integration branch (ready)

- Branch: `cursor/combined-densify-ipa-now` (pushed)
- Tip: `09ba813c98641c75b56464e58ea3b539270b76a2` (includes packaging-on-push for this branch + `actions-smoke.yml`)
- Merge tip before CI commit: `0781ed6bb65a5f6f5e9b0ef4a4bf7072b0388a51`
- Draft PR (optional): https://github.com/mwtorq/ari_horse_game/pull/46 — do not merge

### Source tips merged (America/Chicago)

- main_base: `53faf9310993` — 2026-11-28 03:23:45 CST
- #42: `49e3560ba617` — 2026-11-29 10:19:41 CST
- #43: `7a0d29ad6b2f` — 2026-11-29 10:22:02 CST
- #44: `8e7653c9dda9` — 2026-11-29 10:22:04 CST
- #45: `9f0b5a075d27` — 2026-11-29 10:20:17 CST

## Prior working pattern (last night)

- Actor: **cursor[bot]**
- Event: **pull_request** (not workflow_dispatch)
- Last green example: https://github.com/mwtorq/ari_horse_game/actions/runs/46120099315 (2026-11-28 ~01:12 CST)
- Fat artifacts exist from that era (~74MB `ios-sidestore`); many PR runs also uploaded thin ~278KB stubs after skip-on-PR change

## What fails now (not auth)

Every Actions start today ends in **`startup_failure`** with **0 jobs**, including:

| Trigger | Ref | Example |
|---------|-----|---------|
| workflow_dispatch | combined tip | https://github.com/mwtorq/ari_horse_game/actions/runs/46284311261 |
| workflow_dispatch | **main** | https://github.com/mwtorq/ari_horse_game/actions/runs/46283772344 |
| push (packaging + smoke) | combined tip | run `46284189643` (`path` sometimes `BuildFailed`) |
| densify PR/push flood | #43/#44/#45 tips | continuous `startup_failure` |

GitHub Status: Actions component operational. Repo Actions enabled; all actions allowed.

## IPA deliverable

- **Not produced.** Target path empty:
  `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/ipa/combined-densify-sidestore.ipa`

## Likely next fix (user/coordinator)

1. Check **mwtorq** GitHub Actions billing / minutes / spending limit (macos densify flood overnight is the prime suspect).
2. Once a trivial `ubuntu-latest` workflow can start jobs again, re-run:
   `gh workflow run "Build iOS (App Store IPA)" --repo mwtorq/ari_horse_game --ref cursor/combined-densify-ipa-now -f skip_sidestore_ipa=false`
   (or just push to the tip — workflow now packages on push for this branch).
3. Do **not** force-push `main`/`ongoing`. Densify PR bodies untouched.

## Not done / avoided

- No more device-login codes requested after mwtorq token arrived
- No densify PR body edits
- No merge to main
