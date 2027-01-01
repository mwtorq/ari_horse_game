"""Staggers the butt joints of a plank texture: every board (a horizontal band between two gap lines) is slid along
itself by its own share of the tile's width, wrapping round, so the boards' ends no longer line up at the tile's
edge and a wall stops reading as a grid of panels. The normal map gets the same slides.

    python3 -I Tools/world/stagger_boards.py diff.jpg nor.jpg out_diff.jpg out_nor.jpg

Run once on town_wood_diff.jpg and town_wood_nor.jpg (B2090); running it again slides the boards further, which does no harm.
After it, remake the bright copy of that picture alone (Tools/style/paint_textures.py: rich() with the JOBS entry).
"""
import sys
import numpy as np
from PIL import Image

diff, nor, out_diff, out_nor = sys.argv[1:5]
a = np.asarray(Image.open(diff).convert("RGB"))
n = np.asarray(Image.open(nor).convert("RGB"))
h, w = a.shape[:2]
p = a.astype(float).mean((1, 2))
k = np.convolve(p, np.ones(3) / 3, "same")
gaps = [i for i in range(2, h - 2) if k[i] < k[i - 1] and k[i] <= k[i + 1] and k[i] < p.mean() - 12]
edges = [0] + gaps + [h]                                   # the tile's own top and bottom are a gap too
shares = [0.0, 0.37, 0.71, 0.18, 0.55, 0.86, 0.29, 0.64, 0.09, 0.46, 0.8, 0.23]
A, N = a.copy(), n.copy()
sy = n.shape[0] / h
for b, (y0, y1) in enumerate(zip(edges, edges[1:])):
    dx = int(round(shares[b % len(shares)] * w))
    A[y0:y1] = np.roll(a[y0:y1], dx, axis=1)
    N[int(y0 * sy):int(y1 * sy)] = np.roll(n[int(y0 * sy):int(y1 * sy)], int(round(dx * n.shape[1] / w)), axis=1)
Image.fromarray(A).save(out_diff, quality=97, subsampling=0)
Image.fromarray(N).save(out_nor, quality=97, subsampling=0)
print("boards:", len(edges) - 1, "gaps at", gaps)
