"""Fallen leaves caught among the blades of the fall grass (B2334).

  python3 -I leaves_in_grass.py <unity/Assets>

The leaves of make_fall_ground.py lie on the soil, and the blades hide the soil, so a fall lawn under orange trees had not one
leaf on it (build 3769, season-horse-fall). This lays three leaves into two of the four lawn tufts of the fall and the
frost atlas, at their real size beside the blades, with a few blades crossing in front. Ranch/Tuft.shader
knows them by their red and turns six in ten back to straw, place by place, so they lie in drifts. Run once after either atlas
is redrawn: a picture that has them says so in its own text, and is left alone.
"""
import os
import sys

import numpy as np
from PIL import Image, PngImagePlugin

SEAS = os.path.join(sys.argv[1], "Rider/Resources/Seasons")
sheet = Image.open(os.path.join(SEAS, "fallen_leaves_atlas.png")).convert("RGBA")
C = sheet.width // 8
SPOTS = ((1, 92, 168, 40, 2, 25, 0.62), (3, 150, 150, 44, 13, 205, 0.7), (3, 62, 196, 36, 22, 130, 0.55))     # tuft, x, y, size, leaf, turn, squash
for name, pale in (("ground_tuft_fall_atlas.png", 0.0), ("ground_tuft_frost_atlas.png", 0.25)):
    path = os.path.join(SEAS, name)
    im = Image.open(path)
    if im.info.get("leaves"):
        print(name, "has its leaves")
        continue
    meta = PngImagePlugin.PngInfo()
    for k, v in im.info.items():
        if isinstance(v, str):
            meta.add_text(k, v)
    meta.add_text("leaves", "1")
    a = np.asarray(im.convert("RGBA"), np.float32).copy() / 255
    rng = np.random.default_rng(2351)
    cell = a.shape[1] // 4
    k = cell / 256
    for tuft, x, y, size, leaf, turn, squash in SPOTS:
        s = int(size * k / 0.8)
        lf = sheet.crop(((leaf % 8) * C, (leaf // 8) * C, (leaf % 8 + 1) * C, (leaf // 8 + 1) * C)).resize((s, s), Image.LANCZOS)
        lf = lf.rotate(turn, Image.BICUBIC, expand=True)
        lf = lf.resize((lf.width, int(lf.height * squash)), Image.LANCZOS).rotate(turn * 0.37 - 20, Image.BICUBIC, expand=True)
        l = np.asarray(lf, np.float32) / 255
        col, al = l[..., :3], (l[..., 3:] > 0.5).astype(np.float32)
        gray = col @ np.array([0.3, 0.59, 0.11], np.float32)
        col = col * 0.75 + 0.25 * gray[..., None] * np.array([1.25, 0.95, 0.65], np.float32)            # dried a little
        col = col * (1 - pale) + pale * np.array([0.80, 0.70, 0.58], np.float32)
        y0, x0 = int(y * k) - l.shape[0] // 2, int(tuft * cell + x * k) - l.shape[1] // 2
        at = a[y0:y0 + l.shape[0], x0:x0 + l.shape[1]]
        across = (at[..., 3:] > 0.5) & (rng.random((1, l.shape[1], 1)) < 0.28)                          # blades in front of it
        al = al * (1 - across)
        at[..., :3] = at[..., :3] * (1 - al) + col * al
        at[..., 3:] = np.maximum(at[..., 3:], al)
    Image.fromarray((a * 255 + 0.5).astype(np.uint8), "RGBA").save(path, pnginfo=meta)
    print(name, "done")
