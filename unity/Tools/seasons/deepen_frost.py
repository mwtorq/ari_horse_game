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
from scipy import ndimage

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

# The ranch's dirt lanes too (B2373): beside white grass they lay bare and summer-warm. Frost settles on what stands up,
# the grit and the fallen leaves' rims, and leaves the packed dirt between them, so it is drawn afresh from the fall picture.
src = os.path.join(S, "ranch_path_fall.png")
im = Image.open(src)
a = np.asarray(im.convert("RGB"), np.float32) / 255
lum = a @ LW
near = lambda x, r: ndimage.uniform_filter(x, 2 * r + 1, mode="wrap")
stands = np.clip((lum - near(lum, 9)) / 0.10 + 0.35, 0, 1)                    # lighter than what lies around it: a pebble, a crumb
leaf = ((a[..., 0] > 1.45 * a[..., 1]) | (lum < 0.6 * near(lum, 30))).astype(np.float32)
rim = np.clip(near(leaf, 2) * 2, 0, 1) * (1 - np.clip(near(leaf, 3) * 1.6 - 0.9, 0, 1))
m = np.clip(0.07 + 0.40 * stands * (1 - leaf) + 0.42 * rim, 0, 0.5)[..., None]
b = a * (1 - m) * np.array([0.95, 0.97, 1.0], np.float32) + RIME * (0.62 + 0.55 * lum[..., None]) * m
meta = PngImagePlugin.PngInfo()
meta.add_text("flat", "1")
out = Image.fromarray((np.clip(b, 0, 1) * 255 + 0.5).astype(np.uint8), "RGB")
if im.mode == "RGBA":
    out.putalpha(im.getchannel("A"))
out.save(os.path.join(S, "ranch_path_frost.png"), pnginfo=meta)
print("ranch_path_frost.png", (b.reshape(-1, 3).mean(0) * 255).round())
