# B10 — Interactive iOS opening (AHG-42)

## Problem

SideStore/iOS opening was a 5-step **text slideshow** with decorative stubs. Browser `web-3d-game/src/game/opening.ts` is a full interactive prologue.

## Delivered (branch `cursor/ios-interactive-opening-7e28`)

| Browser beat | iOS |
|---|---|
| Creator You / Morgan tabs + live preview | `CreatorFlowView` tabs, Canvas rider+Morgan preview, coat/tack/sex, Begin / Skip / Cancel |
| NYC apartment + phone memory video | Full-bleed room, animated skyline window, couch, phone with looping farm lesson video |
| Mom incoming call (Answer) | Interactive call card + Answer/Decline; auto-advance ~7s |
| Dialogue with farm/horse names | Timed subtitle beats (tap subtitle to advance) |
| Then/Now Mom photos | Side-by-side drawn barn photo cards |
| Drive upstate | Animated hills + road + car |
| Skip | Skip ▸▸ throughout |

Touched files (avoided B9 graphics surfaces): `GameFlowViews.swift`, `HorseGameApp.swift`, `OnboardingView.swift`, `GameSave.swift` (`horseSex`, `skipStory`).

Docs: `docs/request-backlog.md` B10, `docs/ios-parity-gaps.md` P03 → Partial until user confirms on IPA.

PR: https://github.com/mwtorq/ari_horse_game/pull/34 · branch `cursor/ios-interactive-opening-7e28` → `main`

CI: green on `0e73bda` (SideStore + App Store). First run failed on damaged pbxproj; Products-group fix applied on-branch.

Follow-up `e8b30fa`: B95 pink phone faces camera + build 8. Status: `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/internal/b10-merge-ready-status.md`

SideStore confirm IPA (do not use #36 latest):  
`/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/horse-game-b10-opening-sidestore.ipa` (0.3.4/8 @ e8b30fa, CI green)

No web publish. No stack on B9/#36 graphics.
