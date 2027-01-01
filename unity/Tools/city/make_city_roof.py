"""The city's flat roofs (B2188): city_roof_diff.jpg and city_roof_nor.jpg, rolled tar roofing with a gray mineral face: rolls
1 m wide with lapped, tarred seams and staggered end laps, a few newer patches, and the pale rings that standing rain leaves.
The roofs were one plain gray concrete.

    python3 -I Tools/city/make_city_roof.py <folder with Poly Haven's asphalt_02_diff_2k.jpg>     (from unity/)
    python3 -I Tools/style/real_grain.py city_roof_diff.jpg                                   (the bright look's copy)

The picture covers 8 m and repeats both ways (models lay c_roof at 4 m; WorldTown stretches it to twice that).
"""
import os
import sys

import numpy as np
from PIL import Image
from scipy.ndimage import gaussian_filter

SRC, OUT = sys.argv[1], "Assets/World/Art/Textures/Town/city_roof_"
N, METERS, ROLLS = 2048, 8.0, 8
MEAN = np.array((126, 124, 119), np.float32) / 255
rng = np.random.default_rng(2188)


def noise(sx, sy=None):
    """Smooth noise, sx and sy in centimeters, mean 0 and spread 1; repeats at the edges."""
    k = N / METERS / 100
    lo = 8 if min(sx, sy or sx) * k > 24 else 1                                # the broad ones are made small and enlarged
    a = gaussian_filter(rng.standard_normal((N // lo, N // lo)), ((sy or sx) * k / lo, sx * k / lo), mode="wrap")
    if lo > 1:
        im = Image.fromarray(np.tile(a, (3, 3)).astype(np.float32)).resize((3 * N, 3 * N), Image.BICUBIC)
        a = np.asarray(im)[N:2 * N, N:2 * N]
    return ((a - a.mean()) / a.std()).astype(np.float32)


def smooth(a, b, x):
    t = np.clip((x - a) / (b - a), 0, 1)
    return t * t * (3 - 2 * t)


photo = Image.open(os.path.join(SRC, "asphalt_02_diff_2k.jpg")).convert("L").resize((N // 4, N // 4), Image.LANCZOS)
grain = np.tile(np.asarray(photo, np.float32) / 255, (4, 4))
grain = grain - gaussian_filter(grain, 5, mode="wrap")
ys, xs = (np.mgrid[0:N, 0:N].astype(np.float32) + 0.5) / N * METERS               # meters
v = ys * ROLLS / METERS + 0.006 * noise(60, 8)
roll = np.floor(v).astype(int) % ROLLS
fv = (v % 1) * METERS / ROLLS                                                    # meters across the roll from its lap
start = rng.uniform(0, METERS, ROLLS)[roll]
fx = (xs - start) % METERS                                                       # meters along the roll from its end lap
bleed = 0.012 + 0.006 * noise(9, 3).clip(-1.2, 2.5)                            # tar pressed out of the lap, uneven
tar = np.maximum(smooth(bleed + 0.004, bleed - 0.004, fv), smooth(bleed + 0.004, bleed - 0.004, fx))
lap = np.maximum(smooth(0.10, 0.0, fv), smooth(0.10, 0.0, fx))
tone = rng.normal(0, 0.035, ROLLS).astype(np.float32)[roll]
g = 1 + tone + 0.95 * grain + 0.030 * noise(0.45) + 0.030 * noise(45) + 0.018 * noise(10)
g *= 1 - 0.05 * lap
height = -0.9 * smooth(0.004, 0.0, fv) + 0.5 * tar + 0.10 * noise(0.5)

# standing rain: paler silt inside, with a dark edge
pond = noise(75, 60) + 0.25 * noise(14)
g *= 1 + 0.085 * smooth(1.05, 1.5, pond)
g *= 1 - 0.10 * smooth(0.10, 0.02, np.abs(pond - 1.05))
# long stains that run with the fall of the roof, and a few dark spots
g *= 1 - 0.07 * smooth(0.8, 2.0, noise(9, 120))
g *= 1 - 0.20 * smooth(3.0, 3.5, noise(2.2))
# newer patches, each tarred round
patch = np.zeros((N, N), np.float32)
for cx, cy, w, h, t in ((5.7, 6.55, 1.3, 0.8, 0.03), (1.9, 2.45, 0.6, 0.5, -0.05)):
    dx, dy = np.abs((xs - cx + 4) % 8 - 4) - w / 2, np.abs((ys - cy + 4) % 8 - 4) - h / 2
    d = np.maximum(dx, dy) + 0.006 * noise(7)
    inside = smooth(0.006, -0.006, d)
    rim = smooth(0.055, 0.045, np.abs(d))
    tar = tar * (1 - inside)
    g = g * (1 - inside) + inside * (1 + t + 0.9 * grain + 0.02 * noise(20))
    tar = np.maximum(tar, rim * (0.38 + 0.15 * noise(6)).clip(0.1, 0.8))
    height = height * (1 - inside) + 0.7 * smooth(0.06, 0.02, d)
g = g * (1 - tar) + tar * (0.40 + 0.03 * noise(1.5))
g /= g.mean()
tint = 1 + np.stack([0.012 * noise(80), np.zeros((N, N), np.float32), -0.016 * noise(80)], -1)
Image.fromarray((np.clip(MEAN * g[..., None] * tint, 0, 1) * 255 + 0.5).astype(np.uint8)).resize((1024, 1024), Image.LANCZOS).save(OUT + "diff.jpg", quality=92)
h = gaussian_filter(height, 1.2, mode="wrap") * 2.2
gy, gx = (np.roll(h, -1, 0) - np.roll(h, 1, 0)) / 2, (np.roll(h, -1, 1) - np.roll(h, 1, 1)) / 2
n = np.stack([-gx, gy, np.ones((N, N), np.float32)], -1)
n /= np.linalg.norm(n, axis=-1, keepdims=True)
Image.fromarray(((n * 0.5 + 0.5) * 255 + 0.5).astype(np.uint8)).resize((1024, 1024), Image.LANCZOS).save(OUT + "nor.jpg", quality=92)
