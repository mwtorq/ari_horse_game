"""More rime on the frost copies of the fall grass and ground (B2349).

  python3 -I deepen_frost.py <unity/Assets>

Since fall's grass became olive straw, a frosty morning drew as dry khaki grass (build 3769, season-yard-fall-frost). Real
hoarfrost is cool white on the blades' tips and edges and leaves the straw at their feet. This lays that over the files of
make_season_frost.py, keeps the fallen leaves of leaves_in_grass.py, and marks each picture so a second run does nothing.
Run after both of those and Tools/style/flowers.py --everyday.
"""
import os
import sys

import numpy as np
from PIL import Image, PngImagePlugin

S = os.path.join(sys.argv[1], "Rider/Resources/Seasons")
RIME = np.array([0.83, 0.875, 0.91], np.float32)
LW = np.array([0.3, 0.59, 0.11], np.float32)


def lay(name, amount):
    path = os.path.join(S, name)
    im = Image.open(path)
    if im.info.get("rime"):
        print(name, "has its rime")
        return
    meta = PngImagePlugin.PngInfo()
    for k, v in im.info.items():
        if isinstance(v, str):
            meta.add_text(k, v)
    meta.add_text("rime", "2")
    a = np.asarray(im.convert("RGBA"), np.float32).copy() / 255
    rgb = a[..., :3]
    lum = (rgb @ LW)[..., None]
    m = amount(a, lum)
    leaf = (rgb[..., :1] > 1.2 * rgb[..., 1:2]).astype(np.float32)
    m = m * (1 - 0.75 * leaf)
    a[..., :3] = np.where(a[..., 3:] > 0.02, rgb * (1 - m) + RIME * (0.62 + 0.55 * lum) * m, rgb)
    Image.fromarray((np.clip(a, 0, 1) * 255 + 0.5).astype(np.uint8), "RGBA").save(path, pnginfo=meta)
    solid = a[..., 3] > (0.5 if "tuft" in name else 0.0)
    print(name, (a[solid][:, :3].mean(0) * 255).round())


def blades(a, lum):
    h = a.shape[0] // 2
    up = 1 - (np.arange(a.shape[0]) % h) / h                       # 0 at a tuft's foot, 1 at its tip
    return np.clip(0.06 + 0.95 * up, 0, 0.58)[:, None, None]


def ground(a, lum):
    return np.clip(0.30 + 1.2 * (lum - lum.mean()), 0.05, 0.6)


lay("ground_tuft_frost_atlas.png", blades)
for g in ("ranch_grass", "ranch_dry", "world_grass", "world_meadow", "world_field"):
    lay(g + "_frost.png", ground)
