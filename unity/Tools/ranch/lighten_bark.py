"""Everyday tree bark, weathered gray-brown in place of near black (B2396: in true color the trunks drew about a third as bright
as the shaded grass beside them, build 3769, world-ridge-lane). Lifts tree02_bark_diff.jpg and takes some of its red out; the
fissures stay dark and the moss stays green. Run once, from unity/: python3 -I Tools/ranch/lighten_bark.py
A second run finds the picture light already and stops. The bright look has its own copy, which this leaves alone.
"""
import sys
import numpy as np
from PIL import Image

PATH = "Assets/Ranch/Art/Textures/tree02_bark_diff.jpg"
TINT = np.array([1.0, 0.787, 0.571])              # the material's color (materials.json) in linear light
WANT = 0.150                                      # how much light the finished bark gives back, on average

s = np.asarray(Image.open(PATH).convert("RGB"), np.float64) / 255
lin = np.where(s <= 0.04045, s / 12.92, ((s + 0.055) / 1.055) ** 2.4) * TINT
level = (lin * (0.2126, 0.7152, 0.0722)).sum(-1, keepdims=True)
if level.mean() > 0.11:
    sys.exit("bark: light already (%.3f)" % level.mean())
weathered = level * np.array([1.07, 0.99, 0.87])  # old bark: nearly gray, a little warm
out = (lin * 0.5 + weathered * 0.5) * (WANT / level.mean())
out = out / (1 + out * 0.35) * (1 + WANT * 0.35)  # light ridges keep their grain
out = out / TINT
g = np.where(out <= 0.0031308, out * 12.92, 1.055 * np.clip(out, 0, None) ** (1 / 2.4) - 0.055)
Image.fromarray((np.clip(g, 0, 1) * 255 + 0.5).astype(np.uint8)).save(PATH, quality=92, subsampling=0)
print("bark: %.3f to %.3f, clipped %.2f%%" % (level.mean(), (out * TINT * (0.2126, 0.7152, 0.0722)).sum(-1).mean(), (g > 1).mean() * 100))
