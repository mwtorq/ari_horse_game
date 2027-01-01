"""A shaded floor under thick woods (B1984, build 3748; proposed by the Ridge thread): the ground under a closed wood
was the same bright lawn green as the open pasture beside it, so from the air a wood was only its crowns, and on foot
the floor between the trunks glowed. Under a closed canopy the ground is darker: less light reaches it, and it is
leaf litter and bare earth more than grass. Where tree crowns cover the ground, this raises the dark forest-floor
layer to at most 28% of the cell, which makes grass about 15% darker, fading out at the wood's edge over the reach
of the outer crowns. Patches splat.bin; runs last in make_world.py, after green_drifts.py:
python3 -I wood_shade.py <Assets/World/Data>
It only ever raises the forest layer up to the shade's strength, taking the share from grass and meadow, so a second
run changes nothing. Roads, bare yards, fields, sand, snow and rock are left as they are.
"""
import os, sys, zlib
import numpy as np
from PIL import Image

OUT = sys.argv[1]
GRASS, MEADOW, FOREST, LAYERS = 0, 1, 4, 10
HALF = 4500.0
raw = zlib.decompress(open(os.path.join(OUT, "splat.bin"), "rb").read())
S = int(round((len(raw) / LAYERS) ** 0.5))
splat = np.frombuffer(raw, np.uint8).reshape(S, S, LAYERS).copy()
D = 2 * HALF / S
trees = np.frombuffer(zlib.decompress(open(os.path.join(OUT, "trees.bin"), "rb").read()), np.float32).reshape(-1, 5)
# Crown radius at scale 1, by kind (TreeA, TreeB, TreeC, TreeFarA, TreeFarB, PineA, PineB, AutumnA): broadleaf crowns
# are about 7 m across, the pines' lowest boughs 5 m.
RADIUS = np.array([3.6, 3.6, 3.6, 3.6, 3.6, 2.6, 2.6, 3.6], np.float32)
kind = np.clip(trees[:, 2].astype(np.int32), 0, len(RADIUS) - 1)
area = np.pi * (RADIUS[kind] * trees[:, 3]) ** 2                  # m2 of crown
C = 2                                                             # a map of 4.7 m cells
n = S // C
cover = np.zeros((n, n), np.float32)
i = np.clip(((trees[:, 1] + HALF) / (D * C)).astype(np.int32), 0, n - 1)
j = np.clip(((trees[:, 0] + HALF) / (D * C)).astype(np.int32), 0, n - 1)
np.add.at(cover, (i, j), area / (D * C) ** 2)


def box(a, r):
    """Mean over 2r+1 cells each way, edges repeated."""
    for axis in (0, 1):
        pad = np.concatenate([np.repeat(np.take(a, [0], axis), r, axis), a, np.repeat(np.take(a, [-1], axis), r, axis)], axis)
        run = np.cumsum(np.concatenate([np.zeros_like(np.take(pad, [0], axis)), pad], axis), axis, dtype=np.float64)
        w = 2 * r + 1
        a = ((np.take(run, range(w, run.shape[axis]), axis) - np.take(run, range(0, run.shape[axis] - w), axis)) / w).astype(np.float32)
    return a


cover = box(box(cover, 4), 4)                                     # share of the ground under crowns, over about 40 m: over 20 m it came out as worm-like blots, not one floor
shade = np.clip((cover - 0.18) / 0.27, 0, 1)                      # none under scattered trees, full where 45% is covered
shade = shade * shade * (3 - 2 * shade)
shade = np.asarray(Image.fromarray(shade).resize((S, S), Image.BICUBIC)).clip(0, 1)
ax = -HALF + (np.arange(S, dtype=np.float32) + 0.5) * D
# The same three places as green_drifts.py set their own ground and would set it back: the oasis, the Ridge farmstead's
# plot and the sea shore by the old sea floor.
keep = (np.hypot(ax[None, :] + 3350.0, ax[:, None] + 3450.0) > 85.0) & ~((np.abs(ax[None, :] - 3410.0) < 38.0) & (np.abs(ax[:, None] - 338.0) < 60.0))
keep &= ~((ax[None, :] > -2562.0) & (ax[None, :] < -1948.0) & (ax[:, None] > -328.0) & (ax[:, None] < 834.0))
inbox = ((ax[None, :] > 3150.0) & (ax[None, :] < 3700.0) & (ax[:, None] > 40.0) & (ax[:, None] < 590.0)) | np.zeros((S, S), bool)
cur = splat.astype(np.int32)
g, m, have = cur[..., GRASS], cur[..., MEADOW], cur[..., FOREST]
want = np.round(0.28 * 255 * shade * keep).astype(np.int32)
give = np.where(inbox, g, g + m)                                  # around Ridge Vineyard the meadow is ridge_ground.py's own
add = np.minimum(np.clip(want - have, 0, 255), give)
add = np.where(add >= 3, add, 0)
dg = np.where(inbox, add, np.minimum(np.round(add * g / np.maximum(g + m, 1)).astype(np.int32), g))
dm = add - dg
over = np.clip(dm - m, 0, 255)                                    # meadow cannot give more than it has
dm, dg = dm - over, dg + over
changed = add > 0
if changed.any():
    cur[..., GRASS] -= dg
    cur[..., MEADOW] -= dm
    cur[..., FOREST] = have + add
    splat[changed] = cur[changed].astype(np.uint8)
    open(os.path.join(OUT, "splat.bin"), "wb").write(zlib.compress(np.ascontiguousarray(splat).tobytes(), 9))
print("wood shade: %d cells of wood floor darkened (%.0f%% of the world)" % (int(changed.sum()), 100.0 * changed.mean()))
