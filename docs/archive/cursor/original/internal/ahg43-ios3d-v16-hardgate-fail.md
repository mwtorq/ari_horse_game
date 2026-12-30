# AHG-43 / #36 — v16 hard-gate FAIL (not shipped)

**the user hard ship gate (2026-11-27):** do not push/PR/proof anything that still reads blocky, bubbly, cartoon, KayKit, or prototype. Only HT + storyboard realism counts.

## Self-review vs refs

Compared to:

- `media/concept-art/references/horse-tales-emerald-valley-ranch.jpg`
- `media/concept-art/art-direction-rider-and-horse-v8.jpg`
- Backlog B9 / B11–B16 / B92–B94 / REALISTIC mandate

**Verdict: FAIL (v16 + v16b morgan.glb attempt) — discarded. No push. No PR update.**

Second capture still failed hard gate: pasture remains cuboid-barn / cardboard foliage / tiled turf; character still plastic vs storyboard.

### Why it failed

| Shot | Failure |
|------|---------|
| pasture | Still reads prototype: cuboid barn shell, flat tiled turf, cardboard leaf planes, vignette horizon |
| character | Horse/rider still plastic/toy vs storyboard; jagged plane mane/tail; sparse meadow |
| gate | Cuboid stall rails + flat floor + toy straw — blocky interior |

### Attempted this pass (insufficient)

- Poly Haven photo leaf/trunk maps; ambientCG wood siding/planks/roof
- Removed bubbly sphere cloud meshes (sky shader only)
- Photo wood on barn/house/shops/fence
- Kept HorseModel + plaid/helmet Avatar, hinged gates, design-42 landmarks
- IPA 1.2.0/190 already refreshed (B17) from prior green CI

### Discarded artifacts

Moved to `media/discarded/ios3d-v16-*.png` — not for the user review.

### Next iteration plan (until bar met)

1. Hero horse: evaluate Realtime Rancher `morgan.glb` (14MB CC0) vs HorseModel plastic read — seated Avatar astride required (B93/B94)
2. Barn: break cuboid shell into dense photo-plank board assemblies + photo roof; interior gates with photo wood + real hinge barrels readable
3. Meadow: much denser photo-turf texel density under camera; kill sparse card tufts
4. Trees: denser multi-layer photo foliage cards / better PH geometry if size allows
5. Capture → self-review against HT refs → **only then** push/PR

B9 remains **In progress / not the user-ready**.

## v17 follow-up (also FAIL — discarded)

- Attempted denser photo turf, plank cladding, denser leaf cards, `morgan.glb` hero.
- Self-review FAIL: pasture still prototype; character showed cartoon GLB eyes + **rider clipping through horse**; gate still cuboid.
- Reverted hero to **HorseModel + Avatar** (B93). Captures moved to `media/discarded/ios3d-v17-*.png`.
- **Still withholding push** until HT+storyboard self-review passes.

## v17c (also FAIL — discarded)

Closer pasture cam + photo gate metal + denser turf still **reads prototype** vs HT emerald valley / storyboard v8. Discarded `ios3d-v17c-*.png`. Incremental lushPreview polish is not closing the HT gap; next iterations need higher-fidelity hero meshes/materials (HorseModel coat/mane/eye fidelity) and non-cuboid barn/tree reads before any push.
