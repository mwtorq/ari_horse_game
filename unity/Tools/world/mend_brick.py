#!/usr/bin/env python3
"""Mends the town's brick picture. The photo has missing and sunken bricks, and its relief map shows each as a deep pit,
so on a long wall the same pits came back every 2.7 m as rows of bumps (city bus stills, build 3757).
Each pit is covered with sound bricks from the same courses: everything in the mask is taken from one sideways shift of
the picture, the same in the color, worn and relief pictures, so mortar lines go on level. Then the relief is evened.

  python3 mend_brick.py <folder with town_brick_*.jpg, as first made> <output folder>
"""
import os, sys
import numpy as np
from PIL import Image
from scipy import ndimage as nd

src, out = sys.argv[1:3]
load = lambda n: np.asarray(Image.open(os.path.join(src, n)).convert("RGB")).astype(np.float32)
names = ("town_brick_diff.jpg", "town_brick_worn_diff.jpg", "town_brick_nor.jpg")
pics = {n: load(n) for n in names}
nor = pics[names[2]] / 127.5 - 1
tilt = np.hypot(nor[..., 0], nor[..., 1])
deep = nd.gaussian_filter(tilt, 7, mode="wrap")
pit = deep > 0.42
pit = nd.binary_dilation(pit, iterations=9)

lab, n = nd.label(pit)
for k, box in enumerate(nd.find_objects(lab), 1):
    m = lab == k
    soft = np.clip(nd.gaussian_filter(nd.binary_dilation(m, iterations=6).astype(np.float32), 4) * 1.25, 0, 1)[..., None]
    best = None
    for s in range(90, pit.shape[1] - 90, 7):
        rolled = np.roll(pit, s, 1)
        bad = (rolled & m).sum() * 50
        # The seam: the shifted picture should meet the old one along the mask's edge.
        edge = nd.binary_dilation(m, iterations=10) & ~nd.binary_dilation(m, iterations=6)
        cost = bad + np.abs(np.roll(pics[names[0]], s, 1)[edge] - pics[names[0]][edge]).mean()
        if best is None or cost < best[0]: best = (cost, s)
    for p in names: pics[p] = pics[p] * (1 - soft) + np.roll(pics[p], best[1], 1) * soft
print(f"{n} places mended, {pit.mean() * 100:.0f}% of the picture")
nor = pics[names[2]] / 127.5 - 1
xy = nor[..., :2]
t = np.hypot(xy[..., 0], xy[..., 1])
xy = xy * (0.55 * np.tanh(t / 0.55) / np.maximum(t, 1e-5))[..., None]
deep = nd.gaussian_filter(t, 9, mode="wrap")
xy = xy * np.clip(0.30 / np.maximum(deep, 1e-5), 0.45, 1)[..., None]
pics[names[2]] = (np.dstack([xy, np.sqrt(np.maximum(0, 1 - (xy ** 2).sum(2)))]) + 1) * 127.5
for p in names: Image.fromarray(np.clip(pics[p], 0, 255).astype(np.uint8)).save(os.path.join(out, p), quality=92)
