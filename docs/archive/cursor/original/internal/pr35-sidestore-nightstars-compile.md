````markdown
---
cursor:
  subagentId: "bc-c4c53a6e-81bc-5615-9817-073b5aa92a98"
---

# PR #35 — iOS (SideStore IPA) failure on 6fc4583

- **Job:** [iOS (SideStore IPA)](https://github.com/mwtorq/ari_horse_game/actions/runs/45936698904/job/140301442207)
- **Commit:** `6fc4583b2b4618728f5d4e6c564a75cc65eea702`
- **Failed step:** Build unsigned IPA for SideStore (xcodebuild archive, `CODE_SIGNING_ALLOWED=NO`)
- **Not signing/infra:** signing was intentionally disabled; failure is Swift compile

## Root cause

Compile error in graphics(v52) **nightStars** setup in `HorseGame/GameScene.swift`. Swift type-checker times out on the star radius expression (mixed `Int`/`Double` arithmetic inside `CGFloat(...)`), then fails `.clear` inference.

No PainterlySprites trailer/mower/debris errors appeared in this log. App Store IPA success on the same commit does not change the SideStore failure mode (still a source compile issue in this job).

## Decisive errors

```
GameScene.swift:64:17: error: the compiler is unable to type-check this expression in reasonable time; try breaking up the expression into distinct sub-expressions
            let s = SKShapeNode(circleOfRadius: CGFloat(0.6 + (i % 3) * 0.35))
GameScene.swift:66:30: error: cannot infer contextual base in reference to member 'clear'
            s.strokeColor = .clear
** ARCHIVE FAILED **
##[error]Process completed with exit code 65.
```

## Suggested fix

Precompute an explicit `CGFloat` radius (cast `i % 3` to `CGFloat` before multiplying) so the expression type-checks under Release `-O`.
````
