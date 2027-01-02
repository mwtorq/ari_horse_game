"""The city's curb (B2154): city_curb_diff.jpg and city_curb_nor.jpg, poured concrete with a rounded, worn lip and a joint
every 2 m. The curb wore the olive concrete of the shops' walls, so it looked like a dark wooden rail.

    python3 -I Tools/city/make_curb.py <folder with Poly Haven's brushed_concrete_03_diff.jpg and _nor_gl.jpg>     (from unity/)
    python3 -I Tools/style/real_grain.py city_curb_diff.jpg                                    (the bright look's copy)

The picture covers 2 m and lies on the ground by world position (build_town_art.py city_block, WorldTown "c_curb"): a block's
curb is the 30 cm inside its edge 30 m from the middle, so its outer edge falls on the picture's edge and its inner edge 15 %
in, along x and along y alike. The joints sit at 22 %, where they never run along a curb.
"""
import os
import sys

import numpy as np
from PIL import Image
from scipy.ndimage import gaussian_filter

SRC, OUT = sys.argv[1], "Assets/World/Art/Textures/Town/city_curb_"
N, METERS = 1024, 2.0
MEAN = np.array((150, 144, 134), np.float32) / 255
rng = np.random.default_rng(21)


def photo(name):
    im = Image.open(os.path.join(SRC, name)).convert("RGB").resize((N, N), Image.LANCZOS)
    return np.asarray(im, np.float32) / 255


def noise(s):
    a = gaussian_filter(rng.standard_normal((N, N)), s, mode="wrap")
    return ((a - a.mean()) / a.std()).astype(np.float32)


def smooth(a, b, x):
    t = np.clip((x - a) / (b - a), 0, 1)
    return t * t * (3 - 2 * t)


grain, bump = photo("brushed_concrete_03_diff.jpg").mean(2), photo("brushed_concrete_03_nor_gl.jpg") * 2 - 1
grain = grain - gaussian_filter(grain, 40, mode="wrap")
rows, cols = np.mgrid[0:N, 0:N].astype(np.float32)
u, v = (cols + 0.5) / N, 1 - (rows + 0.5) / N


def off(t, at):
    """Meters from the line t = at, signed, the short way round."""
    return ((t - at + 0.5) % 1 - 0.5) * METERS


wob = 0.0016 * noise(5) + 0.0012 * noise(20)
eu, ev = off(u, 0) + wob, off(v, 0) + wob                                     # from the outer edge
edge = np.minimum(np.abs(eu), np.abs(ev))
inner = np.minimum(np.abs(np.abs(off(u, 0)) - 0.30), np.abs(np.abs(off(v, 0)) - 0.30)) + wob      # from the edge by the cobbles
joint_at = np.minimum(np.abs(off(u, 0.22)), np.abs(off(v, 0.22))) + wob
joint, lip = smooth(0.0062, 0.0028, joint_at), smooth(0.032, 0.006, edge)
chip = smooth(1.5, 2.1, noise(6)) * np.maximum(smooth(0.030, 0.006, edge), smooth(0.024, 0.006, joint_at))
g = 1 + 1.3 * grain + 0.030 * noise(50) + 0.022 * noise(14) + 0.018 * noise(1.1)
g *= 1 + 0.10 * lip * (0.7 + 0.3 * noise(24).clip(-1, 1))                      # the lip, rubbed pale by feet and tires
g *= 1 - 0.14 * smooth(0.05, 0.0, inner) * (0.7 + 0.3 * noise(30).clip(-1, 1))   # dirt washed against the cobbles
g *= 1 - 0.10 * smooth(0.035, 0.0, joint_at)
scuff = smooth(1.3, 2.2, noise(9)) * smooth(0.09, 0.02, edge)
g *= 1 - 0.14 * scuff                                                          # tire marks
g *= 1 - 0.20 * chip
g *= 1 - 0.28 * smooth(2.8, 3.3, noise(1.5))                                   # pores
g = g * (1 - joint) + 0.46 * joint
g /= g.mean()
warm = 1 + np.stack([0.010 * noise(70), np.zeros((N, N)), -0.012 * noise(70)], -1)
col = MEAN * g[..., None] * warm
Image.fromarray((np.clip(col, 0, 1) * 255 + 0.5).astype(np.uint8)).save(OUT + "diff.jpg", quality=92)
h = gaussian_filter(-3.0 * joint - 1.2 * chip, 1.0, mode="wrap")
gx, gy = (np.roll(h, -1, 1) - np.roll(h, 1, 1)) / 2, (np.roll(h, -1, 0) - np.roll(h, 1, 0)) / 2
# the rounded lip: it leans out over the picture's edge, whichever side of it the curb is on
lu, lv = smooth(0.030, 0.002, np.abs(eu)) * -np.sign(eu), smooth(0.030, 0.002, np.abs(ev)) * -np.sign(ev)
n = np.stack([bump[..., 0] * 0.6 - gx + 0.9 * lu, bump[..., 1] * 0.6 + gy + 0.9 * lv, np.ones((N, N))], -1)
n /= np.linalg.norm(n, axis=-1, keepdims=True)
Image.fromarray((np.clip(n * 0.5 + 0.5, 0, 1) * 255 + 0.5).astype(np.uint8)).save(OUT + "nor.jpg", quality=92)
print("city_curb", (col.mean((0, 1)) * 255).round(1), "spread %.3f" % g.std())
