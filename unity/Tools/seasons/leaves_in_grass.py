"""Fallen leaves caught among the blades of the fall grass (B2334).

  python3 -I leaves_in_grass.py <unity/Assets>

The leaves of make_fall_ground.py lie on the soil, and the blades hide the soil, so a fall lawn under orange trees had not one
leaf on it (build 3769, season-horse-fall). This lays three leaves into two of the four lawn tufts of the fall and the
frost atlas, at their real size beside the blades, with a few blades crossing in front. Ranch/Tuft.shader
knows them by their red and cuts most out again away from trees, place by place, and gives the
rest their own hue from brown to gold. Run once after either atlas
is redrawn: a picture that has them says so in its own text, and is left alone.
"""
import os
import sys

import numpy as np
from PIL import Image, PngImagePlugin

SEAS = os.path.join(sys.argv[1], "Rider/Resources/Seasons")
sheet = Image.open(os.path.join(SEAS, "fallen_leaves_atlas.png")).convert("RGBA")
C = sheet.width // 8
# tuft, x, y, width, height (of 256), leaf, turn. A lawn tuft (1) is 67 cm wide but 16 cm tall, a tall one (3) 71 by 41 cm,
# so a leaf 7 cm across that lies tipped toward the eye is drawn upright here.
SPOTS = ((1, 84, 124, 30, 84, 2, 25), (1, 182, 148, 27, 72, 13, 205), (3, 150, 138, 28, 34, 22, 130))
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
    for tuft, x, y, wide, tall, leaf, turn in SPOTS:
        lf = sheet.crop(((leaf % 8) * C, (leaf // 8) * C, (leaf % 8 + 1) * C, (leaf // 8 + 1) * C)).rotate(turn, Image.BICUBIC)
        lf = lf.crop(lf.getchannel("A").getbbox()).resize((int(wide * k), int(tall * k)), Image.LANCZOS)
        l = np.asarray(lf, np.float32) / 255
        col, al = l[..., :3], (l[..., 3:] > 0.5).astype(np.float32)
        gray = col @ np.array([0.3, 0.59, 0.11], np.float32)
        col = col * 0.3 + 0.7 * gray[..., None] * np.array([1.45, 0.92, 0.5], np.float32)               # mostly dried; the shader turns them russet to gold
        col = col * (1 - pale) + pale * np.array([0.80, 0.70, 0.58], np.float32)
        y0, x0 = int(y * k) - l.shape[0] // 2, int(tuft * cell + x * k) - l.shape[1] // 2
        at = a[y0:y0 + l.shape[0], x0:x0 + l.shape[1]]
        across = (at[..., 3:] > 0.5) & (rng.random((1, l.shape[1], 1)) < 0.2)                          # blades in front of it
        al = al * (1 - across)
        at[..., :3] = at[..., :3] * (1 - al) + col * al
        at[..., 3:] = np.maximum(at[..., 3:], al)
    Image.fromarray((a * 255 + 0.5).astype(np.uint8), "RGBA").save(path, pnginfo=meta)
    print(name, "done")
