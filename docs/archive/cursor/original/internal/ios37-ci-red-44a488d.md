````markdown
---
cursor:
  subagentId: "bc-f1cb7f34-c334-5735-972b-aedffb02da5e"
---

# #37 SideStore RED — tip `44a488d`

**Run:** https://github.com/mwtorq/ari_horse_game/actions/runs/46116668426  
**Commit:** `44a488d` — "B10: prologue pass 231–238 — densify (build 483)"  
**Job:** iOS (SideStore IPA) — ARCHIVE FAILED exit 65

## Exact compile errors

```
HorseGame/GameFlowViews.swift:3474:25: error: invalid redeclaration of 'cloverButtercupX'
HorseGame/GameFlowViews.swift:3475:25: error: invalid redeclaration of 'cloverButtercupY'
HorseGame/GameFlowViews.swift:3546:25: error: invalid redeclaration of 'goatBeardTuftX'
HorseGame/GameFlowViews.swift:3547:25: error: invalid redeclaration of 'goatBeardTuftY'
```

## Root cause

Opening densify prologue re-declared the same `let` locals twice in one scope (second set at ~3474/3475 and ~3546/3547 duplicates earlier bindings). Not an immersive/base issue — opening-owned `GameFlowViews.swift`.

## Ops

No store IPA. #33/#40 for-review untouched. Forward to opening.

## Follow-up tip `d596713` (after sync claim)

Tip moved to `d596713` ("prologue pass 239–246") but duplicate `let cloverButtercupX/Y` and `goatBeardTuftX/Y` remain (2 each). Does not include `eb52c91`. Fix not landed.
````
