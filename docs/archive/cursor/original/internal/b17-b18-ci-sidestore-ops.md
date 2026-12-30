# B17 / B18 — CI + SideStore ops (2026-11-27 evening CT)

## B18 — #33 merge readiness

| Item | Status |
|------|--------|
| PR | https://github.com/mwtorq/ari_horse_game/pull/33 |
| Head | `c251eb9` |
| Base | `main` @ `6c4d9a2` |
| CI | SideStore + App Store **success** |
| mergeable_state | **clean** |
| Action | **Ready to merge** — restores green SideStore on `main` |

Root cause recap: #32 merge corrupted `Products` PBXGroup in `HorseGame.xcodeproj/project.pbxproj`.

## B17 — IPA freshness

| Item | Value |
|------|--------|
| Source PR | #36 (`cursor/ios-immersive-3d-74b3`) — graphics owned elsewhere |
| Green run | https://github.com/mwtorq/ari_horse_game/actions/runs/46075740810 |
| Version / build | **1.2.0 / 190** |
| Media latest | `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/horse-game-latest-sidestore.ipa` |
| Versioned copy | `…/media/horse-game-1.2.0-190-sidestore.ipa` |
| md5 | `e241a2b0943962cf17061156e95f9e61` (CI artifact == media) |
| Build note | `…/media/horse-game-latest-sidestore-build-note.txt` |

CI subscription: `cursor/ios-immersive-3d-74b3` — refresh media on next green.

## Coordination

- Do **not** edit graphics / SceneKit content.
- #36 comment posted acknowledging IPA refresh ownership.
- No web publish.
