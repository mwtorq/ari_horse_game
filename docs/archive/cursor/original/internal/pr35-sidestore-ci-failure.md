````markdown
---
cursor:
  subagentId: "bc-43a0ff86-5ecb-57f6-ac56-4f044c14095c"
---

# PR #35 — iOS (SideStore IPA) failure

- **Run:** https://github.com/mwtorq/ari_horse_game/actions/runs/45929253751
- **Job:** iOS (SideStore IPA) (`140277786238`)
- **Head:** `c1e990732b8b6546fc1ae439ff3f19321aafd3a8` (prior green: `c6c3e75`)

## Root cause

Swift compile errors: `filteringMode` is set on `SKSpriteNode`, but that property exists only on `SKTexture`.

## Exact errors

```
RanchWorld.swift:21:17: error: value of type 'SKSpriteNode' has no member 'filteringMode'
RanchWorld.swift:21:34: error: cannot infer contextual base in reference to member 'linear'
PastureWorld.swift:19:17: error: value of type 'SKSpriteNode' has no member 'filteringMode'
PastureWorld.swift:19:34: error: cannot infer contextual base in reference to member 'linear'
GraphicsEngine.swift:40:16: error: value of type 'SKSpriteNode' has no member 'filteringMode'
GraphicsEngine.swift:40:33: error: cannot infer contextual base in reference to member 'linear'
GraphicsEngine.swift:53:16: error: value of type 'SKSpriteNode' has no member 'filteringMode'
GraphicsEngine.swift:53:33: error: cannot infer contextual base in reference to member 'linear'
```

## Implicated files / APIs

| File | Lines | Bad call |
|------|-------|----------|
| `HorseGame/GraphicsEngine.swift` | 40, 53 | `sprite.filteringMode = .linear` in `applyMaterial` / `applyHaze` |
| `HorseGame/RanchWorld.swift` | 21 | `skyWash.filteringMode = .linear` |
| `HorseGame/PastureWorld.swift` | 19 | `skyWash.filteringMode = .linear` |

Correct pattern already in tree: `PainterlyBrush.swift:91` — `tex.filteringMode = .linear` on `SKTexture`.

MetalShaderLibrary / PainterlySprites / TextureFactory / HorseNode: no compile errors in this log; failure is the `filteringMode` misuse above (GraphicsEngine is the shared helper those systems feed into).

## Fix direction

Use `sprite.texture?.filteringMode = .linear` (or set filtering on the texture before attaching), not on the sprite node.

**Classification:** related; flake unlikely; fix (not rerun).
````
