"""The Old Quarry's cut stone (B1984): town_quarry_diff.jpg, town_quarry_old_diff.jpg and town_quarry_nor.jpg from Poly Haven's Quarry Wall 02 (CC0),
its brown turned to the gray of the quarry's own ground and lightened. By hand, with the folder of downloads:
python3 -I make_quarry_face.py <downloads> <Assets/World/Art/Textures/Town>
"""
import os, sys
import numpy as np
from PIL import Image, ImageFilter

SRC, OUT = sys.argv[1:3]
im = Image.open(os.path.join(SRC, "quarry_wall_02_diff.jpg")).convert("RGB")
a = np.asarray(im).astype(float)
wide = np.asarray(im.resize((64, 64), Image.BOX).filter(ImageFilter.GaussianBlur(6)).resize(im.size, Image.BICUBIC)).astype(float)
a = a * (0.72 + 0.28 * a.mean((0, 1)) / np.maximum(wide, 1))                # no broad light and dark fields: they would show as a pattern
gray = a.mean(2, keepdims=True)
a = gray + (a - gray) * 0.5                                                 # iron stain stays, as a tint
a = a / a.mean((0, 1)) * np.array((172.0, 168.0, 158.0))
m = a.mean()
a = m + (a - m) * 1.15


def lay(a, name):
    Image.fromarray(np.clip(a, 24, 245).astype(np.uint8)).resize((1024, 1024), Image.LANCZOS).save(os.path.join(OUT, name), quality=88)


lay(a, "town_quarry_diff.jpg")
# the faces cut long ago: dark seepage runs down from the top in streaks of many widths, with pale lime beside some of them
n = a.shape[0]
rng = np.random.default_rng(1984)
x, y = np.meshgrid(np.arange(n) / n, np.arange(n) / n)
run = np.zeros((n, n))
for k in range(46):
    at, wide, deep = rng.random(), rng.choice((0.006, 0.012, 0.03, 0.07)) * rng.uniform(0.7, 1.4), rng.uniform(0.06, 0.24)
    sway = at + 0.006 * np.sin(2 * np.pi * (y * rng.integers(1, 4) + rng.random()))
    d = (x - sway + 0.5) % 1 - 0.5
    fade = 0.55 + 0.45 * np.sin(2 * np.pi * (y + rng.random()))
    run += (deep if rng.random() < 0.8 else -0.6 * deep) * np.exp(-(d / wide) ** 2) * fade
run = np.clip(run, -0.2, 0.34)[..., None]
old = a * (1 - run * np.array((0.80, 0.86, 0.95))) * np.array((0.96, 0.94, 0.90))
lay(old, "town_quarry_old_diff.jpg")
Image.open(os.path.join(SRC, "quarry_wall_02_nor.jpg")).convert("RGB").resize((1024, 1024), Image.LANCZOS).save(os.path.join(OUT, "town_quarry_nor.jpg"), quality=92)
