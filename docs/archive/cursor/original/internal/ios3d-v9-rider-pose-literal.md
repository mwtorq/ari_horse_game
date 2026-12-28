# iOS3D v9 rider pose — literal pixel read

Sources (opened directly):
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/ios3d-v9-pasture.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/ios3d-v9-barn.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/ios3d-v9-ride.png`

Judged from full frames + mid-frame zooms on orange leg blocks vs horse coat / spine line.

| Shot | Legs | Pelvis | One word |
|------|------|--------|----------|
| pasture | Wrapping **SIDES** (knee on barrel, foot below spine) | **Sitting** on saddle/back | **ASTRIDE** |
| barn | Wrapping **SIDES** (orange blocks on barrel, below spine) | **Hovering** (gap under seat) | **ASTRIDE** |
| ride | Standing on **TOP** of spine (feet/knees above topline) | **Hovering** (clear air gap) | **CROUCHING_ON_TOP** |

## Notes

- Pasture: near-side orange thigh/calf overlap the coat; foot well below the back line; dark seat flush on the pad.
- Barn: same straddle geometry (legs outside barrel), but seat/torso read elevated above the back — still astride by leg test, not crouching-on-spine.
- Ride: entire orange leg V sits on the topline; background shows under the brown pelvis block; classic crouch-on-top.
