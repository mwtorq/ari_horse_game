"""Worn crosswalk and stop line paint (B2278): eight steps of wear, one row each, the least worn at the bottom.

    python3 -I unity/Tools/city/make_crosswalk_paint.py [out.png]

Writes Assets/CityLife/Art/Crosswalk_Paint.png (2048 x 1024, see-through where the paint is gone, so the street's own asphalt
shows). A bar takes half the width (2.9 m of it, 353 px to a meter) and one row (45 cm). The paint leaves the tops of the
stones first, by the grain of the asphalt's own picture (city_asphalt_diff.jpg, CC0), most along the wheel's path.
The wear was a few hard strokes of a pixel's width on smooth gray, and the most worn bars were nearly black.
"""
import os
import sys

import numpy as np
from PIL import Image
from scipy import ndimage as ndi

HERE = os.path.dirname(os.path.abspath(__file__)); A = os.path.normpath(HERE + "/../../Assets")
W, H, R = 2048, 1024, 128
rng = np.random.default_rng(1986)


def noise(sx, sy, seed):
    n = ndi.gaussian_filter(np.random.default_rng(seed).standard_normal((H, W)).astype(np.float32), (sy, sx), mode="wrap")
    return (n - n.mean()) / n.std()


g = np.asarray(Image.open(A + "/World/Art/Textures/Town/city_asphalt_diff.jpg").convert("L").resize((W, W), Image.LANCZOS), np.float32)[:H]
g = ndi.gaussian_filter(g, 0.8, mode="wrap"); grain = g - ndi.gaussian_filter(g, 9, mode="wrap"); grain /= grain.std()
Y, X = np.mgrid[0:H, 0:W].astype(np.float32)
row = (H - 1 - Y) // R; wear = row / 7.0
across = np.abs(((Y % R) + 0.5) / R - 0.5) * 2                              # 0 in the middle of a bar, 1 at its long edges
big, mid = noise(150, 26, 1), noise(26, 11, 2)
track = np.exp(-((across - 0.25 * noise(260, 60, 3)) / 0.62) ** 2)          # the wheel's path along the bar
# how much of the paint is left, from the stones' tops down
left = 1.62 - 2.15 * wear * (0.62 + 0.55 * track) - 0.34 * big * (0.35 + wear) - 0.30 * mid * (0.3 + wear) - 0.52 * grain * (0.45 + 0.75 * wear)
a = np.clip(left * 1.5 + 0.35, 0, 1)
# cracks: thin lines that wander right across a bar, the paint broken off along them
crack = np.zeros((H, W), np.float32)
for r in range(8):
    for _ in range(3 + r // 2):
        x = rng.uniform(0, W); lean = rng.normal(0, 0.35); y0 = r * R
        for q in range(R):
            lean += rng.normal(0, 0.10); lean *= 0.97; x += lean + rng.normal(0, 0.35)
            crack[y0 + q, int(x) % W] = rng.uniform(0.55, 1)
crack = np.clip(ndi.gaussian_filter(crack, 0.75, mode="wrap") * 2.3, 0, 1)
a *= 1 - 0.8 * crack
# the edges: rolled or sprayed on, a little ragged (a bar starts 4 px inside its row)
inside = np.minimum(Y % R, R - 1 - Y % R) - 4.6 - 0.45 * mid - 0.8 * grain
a *= np.clip(inside / 2.0, 0, 1)
# the paint itself: off-white, a veil of road dirt and rubber, the grain of the stones under it
dirt = np.clip(0.20 + 0.10 * big + 0.07 * mid + 0.34 * wear * track, 0, 0.75)[..., None]
col = np.array([176, 176, 166], np.float32) * (1 - dirt) + np.array([104, 102, 96], np.float32) * dirt
col = col * (1 + 0.045 * grain + 0.012 * noise(2, 2, 7))[..., None] * (1 - 0.35 * crack[..., None])
col[a < 0.004] = (150, 150, 142)                                            # the same under the holes, for a small file and clean edges far off
out = np.dstack([np.clip(col, 0, 255), a * 255]).astype(np.uint8)
Image.fromarray(out, "RGBA").save(sys.argv[1] if len(sys.argv) > 1 else A + "/CityLife/Art/Crosswalk_Paint.png", optimize=True)
print("RESULT paint left by row, least worn first:", [round(float(a[H - (k + 1) * R:H - k * R].mean()), 2) for k in range(8)])
