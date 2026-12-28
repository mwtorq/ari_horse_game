# Horse detail pass (working tree only, not committed)

Files changed: `web-3d-game/src/game/horseModel.ts` (rewritten build code, animation unchanged except tail/blink/mane sway) and `web-3d-game/src/game/dollKit.ts` (new shared helpers). `npx tsc --noEmit` is clean. Public API is unchanged: constructor, `setTack`, `setStyle`, `setCondition`, `update`, `seat`, `root`, `handTarget`, `gaitPhase`, `tack` getter. Materials are still `MeshStandardMaterial` only.

Tri count (headless measure, morgan, natural mane/tail, english_brown): **174.5k before -> 137.5k after**. Without tack it is 117k, of which hair is 43k. Mane and tail locks are merged so the hair is about 20 draw calls instead of about 90 meshes.

## dollKit.ts additions
- `loft` `bump(ring, angle, ctx)`: the third arg gives the ring centre, frame, ellipse coordinates and ring fraction. Backward compatible, so `avatar.ts` is unaffected.
- `mergeGeos` merges geometries with optional matrices into one buffer with position, normal and colour.
- `tint` adds a constant vertex colour so lathe parts match the shaded loft.
- `smoothProfile` Catmull-smooths a `[t, r]` profile to N samples for limbs.
- `ribbon` is a flattened lofted hair lock through any spine points. It has a root-to-tip colour gradient, root taper, swell, taper, and radial 5-8.
- `plait` is three helical strands around a spine, used for braids.

## Body
- Control stations went from 16 to 19. These are smoothed with Hermite interpolation into **36 dense stations**, including withers and croup lift, a loin dip, a girth belly sag (peak 0.052 at x=0.2) and a flank tuck.
- Loft radial went from 40 to **52**. Subdivision went from 5 to 3, because the table is already dense. That is about 106 rings x 52, roughly 5.5k verts, up from 3k.
- The 4 giant sphere "muscle blobs" are gone. Shoulder, scapula, haunch, thigh, flank-bulge-over-leg, barrel, spine groove and flank tuck are now 9 Gaussian bump terms baked into the loft (peak 0.02-0.028).
- **Orientation fix:** the body loft used `side=+Z` on a +X to -X path, so its "up" axis pointed down. The old "sag" lifted the topline and the shade was inverted. It now uses `side=-Z`. The topline is preserved (the old sag was folded into `cy`/`ry`), the belly now sags properly, and the coat shading is light on top and dark underneath.

## Neck and head
- Neck: 8 control rings x subdiv 4 gives 29 rings. Radial went from 32 to **44**. It has crest, base-of-neck and jugular bumps. Dense rings feed the mane drape.
- Head: 11 to 15 control sections. Subdiv is 4 (57 rings) and radial went from 28 to **44**. Cheek and jowl sag was deepened to 0.064-0.068. Bumps added: masseter, orbital arch, forehead, nostril flare and chin.
- Muzzle fade is now a smoothstep.
- Eyes: dark ball, amber iris cap, horizontal pupil, 2 glints, coat-coloured upper and lower lid shells and a lash arc. Blink now rotates the upper lid (phi 1.0 rad open to about -0.1 closed) instead of squashing the ball.
- Ears: 7-ring lofted leaf (subdiv 3, radial 20, 0.17 long, tip curls forward) plus a dark inner lining loft. They replace the 18-radial cone limbs.
- Nostrils are sunk ellipsoids plus a coat rim. The mouth line is a thin lofted tube, with a left and a right.
- Face markings are rebuilt with 5-9 stations and a bell-shaped width: star, snip, stripe and blaze are no longer hexagons.

## Mane
- Natural mane is **26 crest stations x 5 ribbon locks = 130 locks**, each 11 rings x radial 8. Locks drape over the actual neck surface (phi 0 to 0.85 / 1.35 / 1.8 / 2.2, plus a short off-side fringe), then fall free with gravity. They have a root-dark to tip-light gradient and per-lock brightness jitter.
- Locks are merged into **6 groups** along the neck. Each group still sways, and streams back at canter and gallop. A crest-ridge loft (radial 14) sits under them.
- Forelock is 9 ribbon locks draped over the forehead, with surface-following phi spread up to 1.1 rad.
- Braided style is **15 three-strand helical plaits** (radial 7, 11 rings each), 4 tip ribbons and a band per plait. There are no stacked spheres.
- Ribbons style is the plaits plus lofted two-loop bows with streamers on every second plait, and a bow on the forelock.
- Rosettes style is short 2-layer locks plus 7+6 petal flowers with a gold centre on every third station, and one on the forelock.
- Decoration is no longer pink. Ribbons are rust `#b4492f`, ochre `#d7a43c` and sage `#4e7a68`. Petals are cream `#f1e6cf`, centres are gold, and braid ties are saddle brown.

## Tail
- Natural tail is 7 segments x 15 ribbon locks (20 on the tip), 0.30-0.48 long. Locks start narrow at the root (root=0.25) so they grow out of the bundle, and flare outward toward the tip. About 110 locks are merged into 7 meshes, plus 9 dock-cover locks at the tail head. Previously it was 5 lathe strands per segment.
- Braided tail is three helical strands per segment with phase continuous across the 7 joints and radius tapering 0.027 to 0.016. It has ties on every other segment and a 9-lock tuft.
- Ribbon tail is the natural tail plus two lofted bows in rust and ochre at the dock.
- **Animation fix:** at canter and gallop the tail root rotated *forward* under the body. Targets are now root z -0.75 (gallop), -0.45 (canter) and -0.18 (moving), so the tail streams back. Segment targets were adjusted to match.

## Legs and hooves
- Limb radial went from 22-26 to **30-40**. Profiles were 5 points and are now 12-18 smoothed samples with forearm and gaskin swell, cannon taper and flattening.
- Upper limbs now start 0.1 above the joint, buried in the body, so the flank bump blends them in. The stump spheres are removed. Leg z moved from +/-0.105 to +/-0.093 (front) and +/-0.097 (hind) so the legs sit under the body.
- Upper limbs use a vertex-colour gradient from coat to leg-points colour between y=-0.2 and -0.5, so there is no hard seam at the knee or hock. Knee, hock and hock-point spheres are smaller and flatter.
- Hoof was a 28-radial cylinder. It is now a 10-point flared lathe (r 0.044 at the top to 0.0595 at the sole, rounded sole edge, toe shear, radial 36) plus a coronet band lathe (radial 28).
- Feathering is **20 coronet locks + 8 fetlock locks per leg**, merged into 1 mesh per leg. It was 5 lathe tufts.

## Tack
- `bodyShell` default resolution went from 16x20 to **28x32**. Pad, seat and skirt use a new `soft()` thickness profile: puffy in the middle, rolled onto the coat at the borders. The seat keeps its pommel and cantle (floor 0.85). Flaps are 14x14 with rounded edges.
- Straps (cheek, stirrup leather, fender, martingale) were boxes. They are now lofted flat straps (5 rings, **radial 12**, superellipse n=2.6).
- Girth is subdiv 3, radial 14. Breast collar is 13 rings, subdiv 3, radial 14. Martingale neck strap is 33 rings. Bridle bands are radial 24 to 40, and browband is radial 12, subdiv 3. Reins are radial 6 to 10. Boots went from radial 18 to 32 with a bell profile.
- Western: the fender box is a 0.072-wide lofted strap. The box stirrup is a flattened wooden torus (10x24). The horn is a tapered lathe stem plus a squashed-sphere cap.
- English iron is a torus 10x28.

## Notes and risks
- Another worker committed an interim edit to `horseModel.ts` in `f178c46` ("Overhaul rider, horse, nature..."). My rewrite supersedes that file, so rebase or merge expectations accordingly. `dollKit.ts` was unchanged upstream.
- The worktree is shared. At one point an external `git stash` removed my uncommitted edits, so I developed in `/tmp/hwork` and copied back. **Nothing of mine is committed.** If the working tree gets swept again, restore from the store backup:
  - `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/internal/horse-detail-pass-src/horseModel.ts`
  - `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/internal/horse-detail-pass-src/dollKit.ts`
  - `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/internal/horse-detail-pass-src/horse-detail-pass.patch`, against HEAD `f178c46`.
- Screenshots (swiftshader, several coats, styles and gaits) are in `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/internal/horse-detail-pass-src/shots/`.
- Not changed: coat colours, `materials.ts`, `avatar.ts`, `Game.ts`. Paint patches got a slightly wobbly edge. The dapple pattern is still the old `sin` product, which is visibly blocky on grey coats.
