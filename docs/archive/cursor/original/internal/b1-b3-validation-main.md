# B1–B3 validation on main (no web publish)

**main HEAD:** `2af881d1e7db8fcbbfbff86aa99f9f1f7cd15123` (#26 + #27 + #31)

## B1 Gaits — PASS (in-engine)

Mounted starter horse; `handleActions` matrix on main:

| cmd | gait | move |
|-----|------|------|
| gait1 | 1 | none (walk) |
| gait2 | 2 | none (trot) |
| gait3 | 3 | none (canter) |
| gait4 | 4 | none (gallop) |
| gait5 | 2 | passage |
| gait6 | 2 | piaffe |
| gait7 | 3 | pirouette |

Ride HUD buttons present: `1 Walk` … `7 Pirouette`. Keys Digit1–7 wired in `input.ts`.

## B2 Wash-room door — PASS (code)

- West wash-room leaf: X-brace/rails removed (#26 follow-up).
- #31 parks leaf **closed in the opening** as solid red panel (was easy to miss when parked open along the wall).

## B3 Hair — code on main; visual confirm pending

FrontSide + polygonOffset hair material; single crown; gentler sway. Canvas screenshot readback hangs under SwiftShader in this VM (toDataURL / CDP capture after WebGL start), so no hard hair/door stills this pass.

## Visual stills

[Verify gaits barn hair](bc-0050228d-b83f-50e3-823b-2fe5b4b657a5) **FAIL-ENV** twice: interactive Chrome GPU (SwiftShader) stuck on “Saddling up…”. Headless drive contention cleared; in-engine B1 matrix still PASS on tip `2af881d`.

## Not done

- No horse-3d-play publish (user stopped web publish).
- Still awaiting **user live confirm** before moving B1–B3 to Done.
