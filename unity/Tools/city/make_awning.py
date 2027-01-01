"""The canvas of the city buildings' shop awnings (B2179): World/Art/Textures/Town/city_awning_diff.jpg, 1024 x 1024.

Four bands from the top, 256 rows each: green and cream, red and cream, navy and cream, and plain burgundy with a cream
edge. Across: 2.04 m, six stripe pairs of 0.34 m, repeating. Down a band: the sheet from the wall out (rows 0 to 199), then
the hanging edge (200 to 255) with its binding along the foot. Sun-faded on top, rain streaks and city dirt down the slope,
a dark seam every 1.02 m. build_town_art.awning_finish lays it on.

Run from unity/:  python3 -I Tools/city/make_awning.py
"""
import numpy as np
from PIL import Image
from scipy.ndimage import gaussian_filter

N, B, S = 1024, 256, 200
rng = np.random.default_rng(2179)


def noise(sy, sx):
    a = gaussian_filter(rng.standard_normal((B, N)), (sy, sx), mode=("nearest", "wrap"))
    return ((a - a.mean()) / a.std())[..., None]


def col(*c):
    return np.array(c, float) / 255


CREAM = col(214, 203, 178)
KINDS = ((col(38, 78, 56), True), (col(142, 44, 36), True), (col(40, 56, 88), True), (col(98, 32, 38), False))
x = (np.arange(N) + 0.5) / N * 12                                                # 12 stripes of 0.17 m
y = np.arange(B)[:, None, None].astype(float)
out = []
for paint, striped in KINDS:
    edge = gaussian_filter(rng.standard_normal(N), 30, mode="wrap") * 0.25          # the stripes' woven edges are not ruled
    light = (np.sin((x + edge * 0.15) * np.pi) > 0)[None, :, None] if striped else np.zeros((1, N, 1), bool)
    a = np.where(light, CREAM, paint) * np.ones((B, 1, 1))
    down = np.clip(y / S, 0, 1)
    fade = 0.16 * (1 - down) * (0.8 + 0.2 * noise(20, 40)) * (y < S)                 # the sun takes the color at the top
    a = a * (1 - fade) + col(190, 184, 170) * fade
    weave = ((np.indices((B, N)).sum(0) % 2) - 0.5)[..., None] * 0.02 + rng.normal(0, 0.014, (B, N, 1))
    a *= 1 + weave + 0.035 * noise(3, 3) + 0.05 * noise(40, 24)
    streak = np.clip(noise(70, 2.2), 0, 3) / 3 * (0.3 + 0.7 * down)                 # rain streaks run down the slope
    a *= 1 - 0.20 * streak
    dirt = np.exp(-((y - S) / 16) ** 2) * (0.75 + 0.25 * noise(4, 20))               # dirt gathers where the sheet folds over the front bar
    a *= 1 - 0.24 * dirt
    a *= 1 - 0.12 * np.exp(-y / 9)                                                 # and in the shade under the sign at the wall
    seam = np.minimum(np.abs(np.arange(N) % (N // 2) - 3), 99)[None, :, None]
    a *= 1 - 0.28 * (seam < 1.5) + 0.05 * (np.abs(seam - 3) < 1.1)
    foot = (y > B - 15) & (y < B - 2)                                              # the binding along the foot of the hanging edge
    a = np.where(foot, (paint * 0.85 if striped else CREAM * 0.92) * (1 + 0.05 * noise(2, 6)), a)
    out.append(a)
a = np.clip(np.concatenate(out, 0), 0, 1)
Image.fromarray((a * 255).astype(np.uint8)).save("Assets/World/Art/Textures/Town/city_awning_diff.jpg", quality=90)
print("city_awning_diff.jpg", (a.mean((0, 1)) * 255).round())
