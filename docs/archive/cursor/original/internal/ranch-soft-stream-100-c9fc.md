# Densify-first stream 100% push

## SHAs (horse/rider rebase onto densify tip)

| Ref | SHA |
|-----|-----|
| **Densify tip / CI** | `c9fcba9c85d97b632354f78191d0cce828c752d8` |
| Feature branch | `3638ee87331aadc9c4a565da1ad97188680269bd` |
| PR | https://github.com/mwtorq/ari_horse_game/pull/49 |

No horse/rider files changed.

## Changes
1. Deferred grass + HT accents only via `DensifyStreamer.onRanchStream100`.
2. Soft tips: opaque plump spheres, golden-angle clumps, omit glitter keys, exclude `opening` from ranch.
3. `taperedBlade`: textured diffuse → solid meadow; denser near-field solid grass.
4. `SimReadyMarker.densifyLog` → `sim-densify-progress.log`; CI tails every 15s + on 100%/timeout.
