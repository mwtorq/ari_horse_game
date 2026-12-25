"""Strand texture for the townsfolk's hair cards (B1450): Assets/People/Art/Textures/Town_HairCards_col.png.

512 x 512, four columns, each one card's worth of strands: a clump of fine, slightly wavy gray strands from the
root (top) to their own ends (bottom), tapering, on clear alpha. The card material tints it with the hair color.
Procedural, made here, so no license applies. Usage: python3 -I hair_card_strands.py <out.png>
"""
import sys

import numpy as np
from PIL import Image

S = 512
rng = np.random.default_rng(1450)
rgb = np.zeros((S, S), np.float32)
alpha = np.zeros((S, S), np.float32)
ys = np.arange(S, dtype=np.float32)
for col in range(4):
    x0 = col * S // 4
    w = S // 4
    for _ in range(46 + col * 6):
        cx = x0 + w * (0.12 + 0.76 * rng.random())
        end = S * (0.55 + 0.45 * rng.random())          # where this strand stops
        width = 0.9 + 1.4 * rng.random()
        tone = 0.62 + 0.38 * rng.random()
        amp, freq, ph = 0.4 + 1.4 * rng.random(), 1.0 + 2.0 * rng.random(), rng.random() * 6.28
        drift = (rng.random() - 0.5) * 0.06 * w
        for y in range(int(end)):
            t = y / S
            x = cx + amp * np.sin(freq * 6.28 * t + ph) + drift * t * 4
            taper = width * min(1.0, (end - y) / 40.0 + 0.25)
            xs = np.arange(max(x0, int(x - 4)), min(x0 + w, int(x + 5)))
            a = np.clip(taper + 0.5 - np.abs(xs - x), 0.0, 1.0)
            keep = a > alpha[y, xs]
            rgb[y, xs] = np.where(keep, tone, rgb[y, xs])
            alpha[y, xs] = np.maximum(alpha[y, xs], a)
img = np.dstack([rgb, rgb, rgb, alpha])
Image.fromarray((img * 255 + 0.5).astype(np.uint8), "RGBA").save(sys.argv[1])
print("strand cards", sys.argv[1], f"coverage {float((alpha > 0.4).mean()):.2f}")
