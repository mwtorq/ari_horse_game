# B17/B18 ops pulse — 2026-11-27 ~22:08 CT

## B18 — #33
- Still **OPEN**, `MERGEABLE` / `CLEAN`
- Checks SUCCESS (SideStore + App Store) on `c251eb9`
- Base still `main` @ `6c4d9a2` (broken pbxproj until merge)
- **Action needed:** merge [#33](https://github.com/mwtorq/ari_horse_game/pull/33)

## B17 — IPA media
| Path | Status |
|------|--------|
| `media/horse-game-latest-sidestore.ipa` | **1.2.0 / 190** from #36; md5 `e241a2b0943962cf17061156e95f9e61` |
| #36 tip | still `ab419ba` — no newer green since run `46075740810` |
| #37 B10 | separate `horse-game-b10-opening-*.ipa` (1.2.0/191) — leave alone |
| #39 world-map | green but SideStore artifact is **0.3.4/7 ~273KB** stub — **do not** promote to `latest` |

## Policy (ops)
Refresh `horse-game-latest-sidestore.ipa` only from green builds on immersive graphics line (`cursor/ios-immersive-3d-74b3` / successors that ship full SceneKit IPA ≥ ~60MB), not web-map stubs.

## Watch
Renew CI/PR subscriptions on #33 + `cursor/ios-immersive-3d-74b3`.
