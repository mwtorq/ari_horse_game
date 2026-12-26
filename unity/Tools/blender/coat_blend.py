"""Mixes two horse coat textures that share a layout into one: used to fade a pattern or land between two colors.

    python3 Tools/blender/coat_blend.py <base.jpg> <other.jpg> <out.jpg> <share> [blur] [match]

share is how much of the other coat shows (0 to 1). blur softens the other coat's pattern by that many pixels.
"match" first shifts the base to the other coat's average body color, so only the pattern fades. Needs numpy and Pillow.
The Paso Fino's palomino is the plain Quarter Horse palomino with its own dapples faded in; the Suffolk Punch's
light chestnut lies between its chestnut and a gold one (Dec 25, 2026).
"""
import sys
import numpy as np
from PIL import Image, ImageFilter

base, other, out, share = sys.argv[1], sys.argv[2], sys.argv[3], float(sys.argv[4])
blur = float(sys.argv[5]) if len(sys.argv) > 5 else 0
a = np.asarray(Image.open(base).convert("RGB"), np.float32)
im = Image.open(other).convert("RGB")
b = np.asarray(im.filter(ImageFilter.GaussianBlur(blur)) if blur else im, np.float32)
if "match" in sys.argv[5:]:
    lit = (a.max(2) > 90) & (b.max(2) > 90)              # the coat itself, not the dark muzzle, hooves and seams
    a = a * (np.median(b[lit], 0) / np.median(a[lit], 0))
res = a * (1 - share) + b * share
Image.fromarray(np.clip(res, 0, 255).astype(np.uint8)).save(out, quality=92)
print("RESULT blend", out, res.shape)
