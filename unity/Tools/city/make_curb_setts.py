"""The paving strip along the city's curbs (B2237): city_setts_diff.jpg and city_setts_nor.jpg, cut granite blocks 12 cm square.
The strip wore the villages' rough field stones, cut through the middle at both of its edges.

    python3 -I Tools/city/make_curb_setts.py <folder with Poly Haven's square_cobblestone_diff.jpg and _nor_gl.jpg>     (from unity/)
    python3 -I Tools/style/real_grain.py city_setts_diff.jpg                                   (the bright look's copy)

The photo holds ten rows of stones and is laid at 1.2 m, the width of the strip (28.5 to 29.7 m from the block's middle,
build_town_art.py _sidewalk_edge). The picture is two by two of it, 2.4 m, moved half a row so that the strip's two long
edges fall in the joints between rows. Every stone gets a tone of its own, so the four copies differ.
"""
import os
import sys

import numpy as np
from PIL import Image
from scipy.ndimage import distance_transform_edt, gaussian_filter, label

SRC, OUT = sys.argv[1], "Assets/World/Art/Textures/Town/city_setts_"
N, ROWS = 2048, 10
MEAN = np.array((141, 136, 128), np.float32) / 255
rng = np.random.default_rng(2237)


def noise(s):
    a = gaussian_filter(rng.standard_normal((N, N)), s, mode="wrap")
    return ((a - a.mean()) / a.std()).astype(np.float32)


def smooth(a, b, x):
    t = np.clip((x - a) / (b - a), 0, 1)
    return t * t * (3 - 2 * t)


def two(name):
    im = Image.open(os.path.join(SRC, name)).convert("RGB").resize((N // 2, N // 2), Image.LANCZOS)
    return np.roll(np.tile(np.asarray(im, np.float32) / 255, (2, 2, 1)), N // 2 // ROWS // 2, axis=0)


a = two("square_cobblestone_diff.jpg")
nor = two("square_cobblestone_nor_gl.jpg")
lum = a.mean(-1)
# the joints: where the photo's own relief falls away from the flat tops, and its moss and grit show
steep = gaussian_filter(1 - (nor[..., 2] * 2 - 1), 2.5, mode="wrap")
green = gaussian_filter((a[..., 1] - a[..., 2]) / (lum + 0.05), 2.5, mode="wrap")
joint = np.clip(smooth(np.percentile(steep, 72), np.percentile(steep, 90), steep) * 0.6 + smooth(np.percentile(green, 74), np.percentile(green, 92), green) * 0.7, 0, 1)
core, count = label(distance_transform_edt(joint < 0.35) > 17)                # the middle of each stone, so that no two run together
size = np.bincount(core.ravel()); core[size[core] < 250] = 0
ids = core[tuple(distance_transform_edt(core == 0, return_indices=True)[1])]
tone, warm = rng.normal(0, 1, count + 1).astype(np.float32), rng.normal(0, 1, count + 1).astype(np.float32).clip(-1.1, 2)
T, W = gaussian_filter(tone[ids], 2.0, mode="wrap"), gaussian_filter(warm[ids], 2.0, mode="wrap")
g = lum / gaussian_filter(lum, 90, mode="wrap")                               # the stones' own grain and wear, without the photo's large patches
g = 1 + (g - 1) * 1.15
rgb = MEAN * (g * (1 + 0.085 * T.clip(-1.8, 1.8) + 0.03 * noise(70)) * (1 + 0.05 * (noise(0.8) * (1 - joint))))[..., None]      # and the salt and pepper of granite
rgb *= 1 + (W * 0.022)[..., None] * np.array((1.0, 0.1, -1.1), np.float32)
grit = np.array((92, 84, 72), np.float32) / 255 * (1 + 0.16 * noise(1.2) + 0.12 * noise(12))[..., None]
j = (joint * 0.72)[..., None]
rgb = rgb * (1 - j) + grit * j
moss = (joint * smooth(0.9, 2.0, noise(60)) * 0.45)[..., None]
rgb = rgb * (1 - moss) + np.array((70, 76, 46), np.float32) / 255 * moss
stain = (smooth(2.3, 3.0, noise(12) + 0.3 * noise(3)) * 0.30)[..., None]
rgb = rgb * (1 - stain) + np.array((60, 54, 48), np.float32) / 255 * stain
rgb *= MEAN / rgb.mean((0, 1))
save = lambda x, n, q: Image.fromarray((np.clip(x, 0, 1) * 255).astype(np.uint8)).resize((1024, 1024), Image.LANCZOS).save(OUT + n, quality=q)
save(rgb, "diff.jpg", 90)
save(nor, "nor.jpg", 90)
print("curb setts:", int((size[1:] >= 250).sum()), "stones, average", (rgb.mean((0, 1)) * 255).round())
