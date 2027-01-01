"""The brick paving inside the city's blocks, behind the sidewalk (B2173): city_court_diff.jpg and city_court_nor.jpg.

    python3 -I Tools/city/make_court_paving.py <folder with Poly Haven's herringbone_pavement_diff.jpg and _nor_gl.jpg>     (from unity/)

The photo covers 2 m. The picture covers 6 m: three by three of it, in a warmer, lighter brick, with each of the nine
pieces' bricks toned on their own, broad walked-pale and damp-dark patches, drips and a few weeds' worth of moss in the
joints, so that no row of marks comes back every 2 m.
"""
import os
import sys

import numpy as np
from PIL import Image
from scipy.ndimage import gaussian_filter

SRC, OUT = sys.argv[1], "Assets/World/Art/Textures/Town/city_court_"
N = 2048
MEAN = np.array((146, 122, 104), np.float32) / 255
rng = np.random.default_rng(2173)


def noise(s):
    a = gaussian_filter(rng.standard_normal((N, N)), s, mode="wrap")
    return ((a - a.mean()) / a.std())[..., None].astype(np.float32)


def smooth(a, b, x):
    t = np.clip((x - a) / (b - a), 0, 1)
    return t * t * (3 - 2 * t)


def tiled(name, size):
    im = Image.open(os.path.join(SRC, name)).convert("RGB")
    im = im.resize((size // 3 + 1, size // 3 + 1), Image.LANCZOS)
    a = np.asarray(im, np.float32) / 255
    return np.tile(a, (3, 3, 1))[:size, :size]


big = tiled("herringbone_pavement_diff.jpg", 3 * 683)                    # 683 x 3 = 2049, so each joint falls on the next
a = np.asarray(Image.fromarray((big * 255).astype(np.uint8)).resize((N, N), Image.LANCZOS), np.float32) / 255
lum = a.mean(-1, keepdims=True)
blur = gaussian_filter(lum, (26, 26, 0), mode="wrap")
joint = smooth(0.72, 0.45, lum / blur)                                       # the dark lines between the bricks
a = a / blur * 0.5                                                          # out with the photo's own light and dark patches
a *= MEAN / a.mean((0, 1))
# each brick its own tone: a coarse noise sampled through the bricks' own grain
tone = noise(9)
a *= 1 + 0.07 * tone * (1 - joint) + 0.035 * noise(60) + 0.02 * noise(170)
a = a * (1 - 0.05 * np.clip(noise(30), 0, 2) * np.array((0.2, 0.9, 1.3), np.float32))      # some fired redder
pale = smooth(0.4, 2.0, noise(120)) * 0.09
a = a * (1 - pale) + np.array((168, 156, 140), np.float32) / 255 * pale
moss = joint * smooth(0.6, 1.8, noise(70)) * 0.5
a = a * (1 - moss) + np.array((72, 78, 46), np.float32) / 255 * moss
stain = smooth(2.2, 2.9, noise(11) + 0.35 * noise(3)) * 0.35
a = a * (1 - stain) + np.array((58, 50, 44), np.float32) / 255 * stain
a *= MEAN / a.mean((0, 1))
Image.fromarray((np.clip(a, 0, 1) * 255).astype(np.uint8)).save(OUT + "diff.jpg", quality=88)
n = tiled("herringbone_pavement_nor_gl.jpg", 3 * 342)
Image.fromarray((n * 255).astype(np.uint8)).resize((1024, 1024), Image.LANCZOS).save(OUT + "nor.jpg", quality=90)
print("court paving: average", (a.mean((0, 1)) * 255).round())
