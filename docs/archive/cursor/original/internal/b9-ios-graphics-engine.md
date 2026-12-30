# B9 — iOS graphics → immersive 3D pivot

## Status (the user 2026-11-26, America/Chicago)

**AHG-41 canceled.** PR **#35 closed** (2026-11-28 America/Chicago) as superseded by **[#36](https://github.com/mwtorq/ari_horse_game/pull/36)** SceneKit immersive 3D. No unique small fix justified a rebase. Immersive 3D ownership: [iOS immersive 3D](bc-4bf980ce-08f5-52c7-8b70-e0270ae574b3) / **AHG-43**.

the user rejected proof strips as zero improvement. Direction is **fully immersive realistic 3D**, not painterly softBlob atlas bumps.

## Honest assessment

- Prior B9 work on PR [#35](https://github.com/mwtorq/ari_horse_game/pull/35) (through **v0.8.30 / build 78**, `5ab4496`) deepened 2D `PainterlySprites` / meadow atlases. That path does **not** deliver immersive realistic graphics the user wants.
- Before/after PNG strips in `media/b9-v*-before-after.png` are **not** proof of playable quality.
- This Linux cloud agent **cannot run iOS Simulator / SpriteKit**, so it cannot produce real pasture/barn/ride device frames here. Real screenshots require the user’s SideStore IPA playtest or a macOS/simulator worker.
- Latest playable IPA still: `media/horse-game-latest-sidestore.ipa` (= `horse-game-0.8.30-78-sidestore.ipa` once refreshed; currently tracks last green SideStore head).

## Pivot

| Was | Now |
|-----|-----|
| SpriteKit 2D softBlob atlases | Immersive 3D (SceneKit / RealityKit / Metal path — owned by immersive-3D worker) |
| Tiny `painterly-*-vN` bumps | Structural 3D horse/rider/world redesign |
| Synthetic before/after strips | Real in-game frames or honest “no capture path” |

## Coordination

- **Do not fight** the immersive-3D worker on shared files (`HorseGame/*.swift`, `project.pbxproj`, Metal shaders, scene graphs).
- This B9 worker: docs/status/IPA refresh support + stay off their WIP surfaces unless asked to merge/assist.
- No web publish. Leave prologue / GameFlowViews (B10) alone.
- PR [#35] remains the historical 2D engine branch; 3D work may continue on #35 or a stacked PR — immersive-3D worker leads code.

## Last 2D head (frozen)

- Branch: `cursor/ios-graphics-engine-d3f2`
- Commit: `5ab4496` — **0.8.30 / 78** (final 2D atlas ship; no further atlas bumps from this worker)
- Uncommitted jump/arena/horse atlas WIP was **discarded** after the user’s pivot order

## Avoided

Prologue (B10). No web publish. No more 2D atlas version churn.
