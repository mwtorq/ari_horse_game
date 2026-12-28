# B10 / AHG-42 — #34 merge-ready status

Updated: 2026-11-27 evening America/Chicago

## Backlog context re-read

| ID | Role for this worker |
|----|----------------------|
| **B10** | Own — interactive iOS prologue; awaiting SideStore confirm |
| **B25** | Done (concept storyboards) — UX source for NYC couch/phone/Mom/farm |
| **B95** | Done as concept ask — **implemented on #34** (pink phone screen faces camera) |

Did **not** expand into B9 / #36 graphics.

## PR #34

- URL: https://github.com/mwtorq/ari_horse_game/pull/34
- Branch: `cursor/ios-interactive-opening-7e28` → `main`
- Head: `e8b30fa` (B95 phone + build 8) — **CI green** (run 46086693957)
- Mergeable vs `main` @ `6c4d9a2`: clean
- Includes pbxproj Products fix (same as #33)

## SideStore confirm path (refreshed)

| File | Purpose |
|------|---------|
| `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/horse-game-b10-opening-sidestore.ipa` | **Preferred alias** — 0.3.4 build 8 @ e8b30fa |
| `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/horse-game-b10-opening-0.3.4-8-sidestore.ipa` | Versioned copy |
| `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/horse-game-b10-opening-0.3.4-8-sidestore-build-note.txt` | Build metadata |
| `horse-game-latest-sidestore.ipa` | **Untouched** — B9/#36 (SHA unchanged) |

SHA-256 build 8: `9127b809586e748d85dfc8f4bac42cd79e34bbc65a76e9c4da2b577df490fead`  
CI: https://github.com/mwtorq/ari_horse_game/actions/runs/46086693957

## Full IPA path (2026-11-27)

Re-download of #34 artifact confirmed it is **not truncated** — SpriteKit tree has no `Models/`, so IPA ≈ 319KB. #36 artifact ≈ 64MB.

**Stacked confirm branch:** `cursor/ios-opening-on-3d-7e28` → PR [#37](https://github.com/mwtorq/ari_horse_game/pull/37) based on #36 tip (`ab419ba`), stacked on #36.
- Diff vs #36: GameFlowViews / GameSave / HorseGameApp / OnboardingView + build 191 only
- No Models / Immersive / RanchSCN / Horse3D edits

## Fat IPA landed (CI #37 @ 3244188)

| Path | Size |
|------|------|
| `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/horse-game-b10-opening-sidestore.ipa` | **70,527,268 bytes (~68MB)** |
| `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/horse-game-b10-opening-1.2.0-191-sidestore.ipa` | same |
| `horse-game-latest-sidestore.ipa` | untouched (#36) |

SHA-256: `caef177cbb01d980aaa549e623517b9a784a5d11a20aad5d6d3799c7cc18585a`  
CI: https://github.com/mwtorq/ari_horse_game/actions/runs/46087069392 · 56 Models/ entries

## Blockers (need the user / coordinator)

1. **the user SideStore confirm** on fat B10 IPA (interactive prologue).
2. **Merge strategy** — #34 vs main and/or #37 stack; graphics ownership stays with #36 worker.

## No-idle watch (re-verified 2026-11-27 22:07 CT)

Both PRs still clean + CI green; #37 still 0 behind #36 tip `ab419ba`. Details: `internal/b10-reverify-2026-11-27.md`. PR/CI subscriptions + 30m restack timer active.

## Non-blockers

- #33 still open; #34 already carries the pbxproj fix.
- #35/#36 graphics PRs untouched.
