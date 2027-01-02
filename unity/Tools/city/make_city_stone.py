"""The cut stone of the city's shop floors and trim (B2187): city_stone_diff.jpg and city_stone_nor.jpg, honed limestone blocks
1 m by 50 cm in straight courses, each a little different in tone, with narrow mortar joints, worn corners, and rain streaks.
The shops' walls and every string course were one olive concrete.

    python3 -I Tools/city/make_city_stone.py <folder with Poly Haven's brushed_concrete_03_diff.jpg and _nor_gl.jpg>     (from unity/)
    python3 -I Tools/style/real_grain.py city_stone_diff.jpg                                   (the bright look's copy)

The picture covers 4 m and repeats both ways (build_town_art.py lays c_concrete at 4 m; WorldTown "c_stone" swaps it in).
"""
import os
import sys

import numpy as np
from PIL import Image
from scipy.ndimage import gaussian_filter

SRC, OUT = sys.argv[1], "Assets/World/Art/Textures/Town/city_stone_"
N, METERS, ROWS, COLS = 1024, 4.0, 8, 4
MEAN = np.array((160, 152, 138), np.float32) / 255
rng = np.random.default_rng(2187)


def photo(name):
    im = Image.open(os.path.join(SRC, name)).convert("RGB").resize((N // 2, N // 2), Image.LANCZOS)
    return np.tile(np.asarray(im, np.float32) / 255, (2, 2, 1))


def noise(sx, sy=None):
    a = gaussian_filter(rng.standard_normal((N, N)), (sy or sx, sx), mode="wrap")
    return ((a - a.mean()) / a.std()).astype(np.float32)


def smooth(a, b, x):
    t = np.clip((x - a) / (b - a), 0, 1)
    return t * t * (3 - 2 * t)


grain, bump = photo("brushed_concrete_03_diff.jpg").mean(2), photo("brushed_concrete_03_nor_gl.jpg") * 2 - 1
grain = grain - gaussian_filter(grain, 30, mode="wrap")
rows, cols = np.mgrid[0:N, 0:N].astype(np.float32)
u, v = (cols + 0.5) / N * COLS, (rows + 0.5) / N * ROWS                       # in blocks
row = np.floor(v).astype(int)
uu = u + 0.5 * (row % 2)
col = np.floor(uu).astype(int) % COLS
bw, bh = METERS / COLS, METERS / ROWS
wob = 0.0012 * noise(4) + 0.0010 * noise(16)
ex, ey = np.minimum(uu % 1, 1 - uu % 1) * bw + wob, np.minimum(v % 1, 1 - v % 1) * bh + wob
edge = np.minimum(ex, ey)                                                     # meters from the block's nearest edge
joint = smooth(0.0062, 0.0030, edge)
chip = smooth(1.6, 2.2, noise(5)) * smooth(0.030, 0.005, edge)
tone = rng.normal(0, 0.032, (ROWS, COLS)).astype(np.float32)[row, col]
warm = rng.normal(0, 0.012, (ROWS, COLS)).astype(np.float32)[row, col]
bed = noise(60, 5) * (0.5 + 0.5 * noise(90).clip(-1, 1))                       # the stone's own faint bedding
g = 1 + tone + 1.1 * grain + 0.014 * bed + 0.022 * noise(60) + 0.014 * noise(12) + 0.012 * noise(1.1)
g *= 1 - 0.09 * smooth(0.0, 0.10, 0.10 - v % 1 * bh) * (0.6 + 0.4 * noise(30).clip(-1, 1))      # damp held under each bed joint
g *= 1 - 0.07 * smooth(0.5, 1.9, noise(7, 130))                                # rain streaks
g *= 1 + 0.05 * smooth(0.022, 0.007, edge)                                     # edges rubbed pale
g *= 1 - 0.16 * chip
g *= 1 - 0.22 * smooth(2.9, 3.4, noise(1.4))                                   # shell pits
g = g * (1 - joint) + 0.60 * joint
g /= g.mean()
tint = 1 + np.stack([warm + 0.008 * noise(70), np.zeros((N, N)), -warm - 0.010 * noise(70)], -1)
Image.fromarray((np.clip(MEAN * g[..., None] * tint, 0, 1) * 255 + 0.5).astype(np.uint8)).save(OUT + "diff.jpg", quality=92)
h = gaussian_filter(-3.2 * joint - 1.3 * chip, 1.0, mode="wrap")
gy, gx = (np.roll(h, -1, 0) - np.roll(h, 1, 0)) / 2, (np.roll(h, -1, 1) - np.roll(h, 1, 1)) / 2
n = np.stack([-gx + 0.5 * bump[..., 0], gy + 0.5 * bump[..., 1], np.ones((N, N), np.float32)], -1)
n /= np.linalg.norm(n, axis=-1, keepdims=True)
Image.fromarray(((n * 0.5 + 0.5) * 255 + 0.5).astype(np.uint8)).save(OUT + "nor.jpg", quality=92)
