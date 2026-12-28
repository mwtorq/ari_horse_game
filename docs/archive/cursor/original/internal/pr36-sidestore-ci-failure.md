````markdown
---
cursor:
  subagentId: "bc-89480ce9-be14-5375-b19a-438bdb2bf41d"
---

# PR #36 — iOS (SideStore IPA) failure

- **Check:** iOS (SideStore IPA)
- **Job:** https://github.com/mwtorq/ari_horse_game/actions/runs/46043088775/job/140655475965
- **SHA:** `8f9844e8a1afb41f852f498b12d73bd31d2b5249`
- **Conclusion:** failure (exit 65, ARCHIVE FAILED)

## Root cause

Swift type error in `HorseGame/RanchSCNWorld.swift:215`:

```swift
Float((k % 6) - 2.5) * 0.055 * scale,
```

`k % 6` is `Int`; `2.5` is `Double`. Swift has no `Int - Double` overload.

## Suggested fix (diagnose only — not applied)

Cast before the subtraction, e.g.:

```swift
Float(Float(k % 6) - 2.5) * 0.055 * scale,
```

or `Float(k % 6) - 2.5` without the outer redundant `Float(...)` if the surrounding expression already yields `Float`.

## Classification

- diffRelation: related (`RanchSCNWorld.swift` in PR file list)
- flakeAssessment: unlikely (deterministic compile error)
- recommendedAction: fix
````
