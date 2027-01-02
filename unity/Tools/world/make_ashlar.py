"""The cut sandstone of the city's landmarks (B1466, rebuilt B2247): town_ashlar_diff.jpg and town_ashlar_nor.jpg, dressed blocks in
four 0.6 m courses with thin mortar joints. The layout and the average color are B1466's, so every wall keeps its courses; the stone
itself is now photographed sandstone with its own relief, worn corners, pits, damp under the joints and faint streaks. It was
soft computed noise, and walls up close looked like painted cardboard.

    python3 -I Tools/world/make_ashlar.py <folder with Poly Haven's sandstone_blocks_04_diff.jpg and _nor_gl.jpg>     (from unity/)

The picture covers 2.4 m and repeats both ways (build_landmarks.py and build_town_art.py lay t_ashlar at 2.4 m).
"""
import os
import sys

import numpy as np
from PIL import Image
from scipy.ndimage import gaussian_filter

SRC, OUT = sys.argv[1], sys.argv[2] if len(sys.argv) > 2 else "Assets/World/Art/Textures/Town/town_ashlar_"
N, METERS, COURSES, BLOCKS = 1024, 2.4, 4, (2, 3, 2, 3)
MEAN = np.array((190, 175, 150), np.float32) / 255                            # B2303: limestone as it is; B1469's (210, 184, 145) was yellow in true color
old = np.random.default_rng(1466)                                            # B1466's draws: its joints and block tones
rng = np.random.default_rng(2247)


def photo(name):
    return np.asarray(Image.open(os.path.join(SRC, name)).convert("RGB").resize((N, N), Image.LANCZOS), np.float32) / 255


def noise(sx, sy=None):
    a = gaussian_filter(rng.standard_normal((N, N)), (sy or sx, sx), mode="wrap")
    return ((a - a.mean()) / a.std()).astype(np.float32)


def smooth(a, b, x):
    t = np.clip((x - a) / (b - a), 0, 1)
    return t * t * (3 - 2 * t)


stone, bump = photo("sandstone_blocks_04_diff.jpg"), photo("sandstone_blocks_04_nor_gl.jpg") * 2 - 1
stone = stone - gaussian_filter(stone, (40, 40, 0), mode="wrap")              # its grain, pits and flaking; the wall's own stains stay out
stone = np.clip(stone, -0.16, 0.10)
rough = gaussian_filter(np.abs(stone.mean(2)), 6, mode="wrap")
y, x = (np.mgrid[0:N, 0:N].astype(np.float32) + 0.5) / N
row = np.floor(y * COURSES).astype(int)
fy = y * COURSES - row
tone, warm, jx = (np.zeros((N, N), np.float32) for _ in range(3))
grain, relief = np.zeros((N, N, 3), np.float32), np.zeros((N, N, 3), np.float32)
ys, xs = np.mgrid[0:N, 0:N]
for r in range(COURSES):
    n = BLOCKS[r]
    off = old.uniform(0, 1.0 / n)
    u = (x + off) % 1.0 * n
    b = np.floor(u).astype(int)
    tones = old.uniform(-0.06, 0.06, n)
    jx = np.where(row == r, np.minimum(u - b, 1 - (u - b)) / n, jx)
    for k in range(n):                                                        # each block is cut from another part of the photograph
        sel = (row == r) & (b == k)
        flip = rng.integers(2) * 2 - 1
        sy, sx = min((tuple(rng.integers(0, N, 2)) for _ in range(40)), key=lambda q: rough[(ys[sel][::97] + q[0]) % N, (flip * xs[sel][::97] + q[1]) % N].mean())      # a sound part
        at = (ys[sel] + sy) % N, (flip * xs[sel] + sx) % N
        grain[sel], relief[sel] = stone[at], bump[at] * (flip, 1, 1)
        tone[sel], warm[sel] = 0.9 * tones[k] + rng.normal(0, 0.012), rng.normal(0, 0.006)
jy = np.minimum(fy, 1 - fy) / COURSES
wob = 0.0009 * noise(4) + 0.0008 * noise(16)
edge = np.minimum(jx, jy) * METERS + wob                                      # meters from the block's nearest edge
joint = smooth(0.0058, 0.0028, edge)
chip = smooth(1.5, 2.1, noise(5)) * smooth(0.028, 0.005, edge)
bed = noise(70, 5) * (0.5 + 0.5 * noise(90).clip(-1, 1))                      # the stone's faint bedding
g = 1 + tone + 0.016 * bed + 0.020 * noise(60) + 0.012 * noise(12)
g *= 1 - 0.08 * smooth(0.0, 0.11, 0.11 - fy * METERS / COURSES) * (0.6 + 0.4 * noise(30).clip(-1, 1))     # damp held under each bed joint
g *= 1 - 0.030 * smooth(0.5, 1.9, noise(7, 130))                               # faint streaks: the same stone lines halls indoors
g *= 1 + 0.05 * smooth(0.020, 0.007, edge)                                    # edges rubbed pale
g *= 1 - 0.14 * chip
g = g[..., None] + 1.0 * grain
j = joint[..., None]
g = g * (1 - j) + 0.70 * j
g /= g.mean()
tint = 1 + np.stack([warm + 0.008 * noise(70), np.zeros((N, N)), -1.4 * warm - 0.010 * noise(70)], -1)
tint = tint * (1 - j) + np.array((0.95, 1.0, 1.10)) * j                       # the mortar is grayer than the stone
Image.fromarray((np.clip(MEAN * g * tint, 0, 1) * 255 + 0.5).astype(np.uint8)).save(OUT + "diff.jpg", quality=92)
h = gaussian_filter(-3.0 * joint - 1.3 * chip, 1.0, mode="wrap")
gy, gx = (np.roll(h, -1, 0) - np.roll(h, 1, 0)) / 2, (np.roll(h, -1, 1) - np.roll(h, 1, 1)) / 2
n = np.stack([-gx + 0.42 * relief[..., 0] * (1 - joint), gy + 0.42 * relief[..., 1] * (1 - joint), np.ones((N, N), np.float32)], -1)
n /= np.linalg.norm(n, axis=-1, keepdims=True)
Image.fromarray(((n * 0.5 + 0.5) * 255 + 0.5).astype(np.uint8)).save(OUT + "nor.jpg", quality=92)
