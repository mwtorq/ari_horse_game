````markdown
---
cursor:
  subagentId: "bc-f4df8304-4dec-5fd9-ae24-f44d503f684a"
---

# PR #36 — iOS (SideStore IPA) failure (SHA cf926b93)

- **Check:** iOS (SideStore IPA)
- **Details:** https://github.com/mwtorq/ari_horse_game/actions/runs/46044489032/job/140660203490
- **Job ID:** `140660203490`
- **SHA:** `cf926b93f9bd245cd804e870d99490d9df00f3a5`
- **Branch:** `cursor/ios-immersive-3d-74b3`
- **Note:** Prior internal note `pr36-sidestore-ci-failure.md` covered an earlier SHA (`8f9844e8…`) Float/`RanchSCNWorld` error; this run failed differently.

## Root cause

Swift compile error during unsigned SideStore archive: `SCNScene(mdlAsset:)` is not accepted by the CI SDK’s Swift SceneKit overlays (`argument passed to call that takes no arguments`).

## Failing signal

```
HorseGame/BundledModel3D.swift:41:40: error: argument passed to call that takes no arguments
        let scene = SCNScene(mdlAsset: asset)
                            ~~~~~~~~~~~^~~~~~
** ARCHIVE FAILED **
##[error]Process completed with exit code 65.
```

## Most likely fix (not applied)

In `HorseGame/BundledModel3D.swift` around line 41, stop using `SCNScene(mdlAsset:)`. Prefer walking `MDLAsset` objects into SceneKit nodes, e.g. `SCNNode(mdlObject:)`, or load via `SCNSceneSource(url:options:)`.

## Classification

- diffRelation: related (`BundledModel3D.swift` added in this PR)
- flakeAssessment: unlikely (deterministic compiler error)
- rerunAvailable: true (`gh run rerun --job 140660203490`)
- recommendedAction: fix
- confidence: high

App Store IPA “pass” on the same run (~10s) did not exercise this compile path the way SideStore archive did.
````
