# B9 screenshot / capture audit (PR #35)

## Verdict

**No durable iOS SpriteKit in-game capture pipeline exists.** B9 “proof” PNGs are synthetic schematic BEFORE/AFTER composites, not simulator/device frames. Real-looking pasture/barn/ride stills on this project came from the **web-3d Vite/Three.js** app via ad-hoc Chrome/SwiftShader screenshots (harnesses deleted).

## 1) Existing capture paths / commands

| Kind | What exists | Commands / location |
|------|-------------|---------------------|
| iOS CI | IPA archive only (no screenshots) | `.github/workflows/build-ios-ipa.yml` → `macos-15`; `scripts/package-ios-sidestore.sh` / `package-ios-appstore.sh` |
| iOS sim / `simctl` | None in repo or this VM | — |
| B9 PR proofs | Synthetic panels | `media/b9-v*-before-after.png` (labeled BEFORE/AFTER schematics) |
| Web-3d play | Vite preview | `cd web-3d-game && npm install && npm run dev` → `http://127.0.0.1:5173` (`preview` same port) |
| Web-3d capture | Throwaway headless harnesses (removed) | Docs: `internal/world-detail-pass.md`, `horse-detail-pass.md`, `rider-detail-pass.md`, `graphics-horse-stream.md`; shots often to `/opt/cursor/artifacts/` |
| Live web | Private publish (not iOS) | `[private link removed] (prefs) |

**Naming conventions seen:** `gfx_before_*` / `gfx_after_*`, `art_*`, `horse-{pasture,barn,ride,…}-*.webp`, `b9-vN-*-before-after.png`, `horse-game-qa/*.webp`. No `ingame`/`frame`/`capture` prefix convention in store media.

## 2) iOS Simulator here?

**No.** Host is Linux x86_64; no Xcode / `xcrun` / `simctl`. IPA builds happen only on GitHub `macos-15` runners.

## 3) Best feasible way on this Linux cloud agent for the user + B9 #35

1. **True SpriteKit pasture/barn/ride frames cannot be produced here.** Ship SideStore IPA for the user device review: `media/horse-game-latest-sidestore.ipa` (and versioned `horse-game-0.8.*-sidestore.ipa`).
2. **Closest automated visuals on this VM:** run `web-3d-game` Vite and screenshot barn aisle / pasture / ride in Chrome. Caveats: SwiftShader readback often hangs (`internal/b1-b3-validation-main.md`); web look ≠ SpriteKit B9 Metal look — useful as ranch-scene parity reference only.
3. **Do not treat** `media/b9-v*-before-after.png` as in-game proof for the user; they are schematic deltas.

## 4) Prior real-looking game frames

### In store `media/` (browser / harness captures)

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/gfx_before_horse.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/gfx_before_ride.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/gfx_after_horse.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/gfx_after_horse_side.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/gfx_after_horse_v2.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/gfx_after_eye.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/gfx_after_ride.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/gfx_after_rider_face.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/gfx_after_rider_people.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/gfx_after_rider_ride.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/horse-game-qa/1fe21.webp` (+ `31d36`, `3d8b7`, `98c41`, `bf2fb`, `c016c`.webp and `collision-run/*`)
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/art-redo/art-after-horse.png` (and sibling before/after rider/world)
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/art-v2/art-v2-horse.png`, `art-v2-world.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/internal/horse-detail-pass-src/shots/` (`ride2.png`, etc.)

### Pasture / barn / ride stills only under `/opt/cursor/artifacts/` (not copied into media/)

- `/opt/cursor/artifacts/horse-pasture-overview.webp`
- `/opt/cursor/artifacts/horse-barn-aisle.webp`
- `/opt/cursor/artifacts/horse-barn-door.webp`
- `/opt/cursor/artifacts/horse-ride-walk.webp`, `horse-ride-walk-4mph.webp`, `horse-gallop-33mph.webp`
- `/opt/cursor/artifacts/art_outdoor_ride.png`, `art_ranch_wide.png`, `ranch-barn.webp`

### Not real SpriteKit gameplay (schematic / concept)

- All `media/b9-v*-before-after.png`
- `media/concept-art/ios-visual-*.png` (banner mockups)
- `media/concept-art/ios-b6-after-ride-acceptance.jpg` (illustration target, not engine capture)
