"""Recolors a horse coat texture for one breed: hue shift, saturation and brightness in HSV, keeping white
markings white. Tints in breeds.json can only multiply (darken or tint), not desaturate, so the chestnut-family
breeds looked like the same orange (Dec 23, 2026).

    python3 Tools/blender/coat_recolor.py <source.jpg> <out.jpg> <hue_shift> <saturation> <value>

hue_shift is in turns (0.02 = a little toward gold), saturation and value are factors. Needs numpy and Pillow.
"""
import sys
import numpy as np
from PIL import Image

src, out, dh, ks, kv = sys.argv[1], sys.argv[2], float(sys.argv[3]), float(sys.argv[4]), float(sys.argv[5])
im = Image.open(src).convert("RGB")
hsv = np.asarray(im.convert("HSV")).astype(np.int16)
h, s, v = hsv[..., 0], hsv[..., 1], hsv[..., 2]
white = (s < 40) & (v > 170)                    # white markings and feathers stay as they are
h2 = (h + int(round(dh * 255))) % 256
s2 = np.clip(s * ks, 0, 255)
v2 = np.clip(v * kv, 0, 255)
h2 = np.where(white, h, h2); s2 = np.where(white, s, s2); v2 = np.where(white, v, v2)
res = Image.fromarray(np.stack([h2, s2, v2], -1).astype(np.uint8), "HSV").convert("RGB")
res.save(out, quality=92)
print("RESULT recolor", out, im.size)
