"""Paints the travelers' wool blanket (Assets/Travelers/Art/pack_blanket.png): woolly weave noise and two
classic stripe bands near each end, light gray so each traveler's blanket color tints it. On the rolled
blanket (a capsule) and the laid-out bedroll (Travelers/Scripts/SoftShapes.cs) v runs along the length.
With --roll it paints for SoftShapes.Roll (flat ends, v from 0 in the middle of one end to 0.2 at its rim, u around):
the coil of the blanket's layers on both ends, its outer edge along the top, the stripes on the side.
Run from unity/: python3 -I Tools/travelers/pack_blanket.py Assets/Travelers/Art/pack_blanket.png
           python3 -I Tools/travelers/pack_blanket.py Assets/Travelers/Art/pack_roll.png --roll"""
import sys
import numpy as np
from PIL import Image

N = 512 if "--roll" in sys.argv[2:] else 256
rng = np.random.default_rng(791)

def noise(scale):
    s = max(2, int(N / scale))
    small = rng.random((s, s)).astype(np.float32)
    return np.asarray(Image.fromarray((small * 255).astype(np.uint8)).resize((N, N), Image.BICUBIC), np.float32) / 255

wool = 0.6 * noise(2) + 0.4 * noise(8)
y = np.arange(N)[:, None] / N
x = np.arange(N)[None, :] / N
weave = 0.04 * np.sin(x * N * np.pi * 0.9) * np.sin(y * N * np.pi * 0.9)
v = 0.84 + 0.12 * (wool - 0.5) + weave
def band(c, w, k):
    m = np.clip(1 - np.abs(y - c) / w, 0, 1) ** 0.25
    return 1 + (k - 1) * m
ROLL = "--roll" in sys.argv[2:]
# Stripes near the blanket's ends: on the roll (SoftShapes.Roll) the ends are v < 0.25 and > 0.75, so they go on the side.
for c in ((0.32, 0.68) if ROLL else (0.18, 0.82)):
    v = v * band(c - 0.025, 0.012, 0.5) * band(c + 0.025, 0.012, 0.5) * band(c, 0.008, 1.18)
if ROLL:
    yy = np.arange(N)[:, None] / N + 0.5 / N
    xx = np.arange(N)[None, :] / N + 0.5 / N
    turns = 6.0          # about one turn per 7 mm of blanket, as a real roll has
    for d in (yy / 0.2, (1 - yy) / 0.2):            # on the flat end: 0 in the middle, 1 at the rim
        ph = np.mod(d * turns - xx, 1.0)
        groove = np.clip(1 - np.abs(ph - 0.5) / 0.14, 0, 1) ** 1.2     # the dark gap between two layers
        lip = np.clip(1 - np.abs(ph - 0.68) / 0.12, 0, 1)                # light on the next layer's rounded edge
        inside = np.clip((0.97 - d) / 0.05, 0, 1) * np.clip((d - 0.06) / 0.08, 0, 1)
        v = v * (1 - 0.42 * groove * inside) * (1 + 0.1 * lip * inside)
        v = v * (1 - 0.1 * np.clip(1 - d / 0.12, 0, 1))                  # the tight middle of the roll, a little darker
    # The blanket's outer edge: the last layer ends along the top of the roll and over the rims, a raised lip with a shadow.
    side = np.clip((yy - 0.19) / 0.02, 0, 1) * np.clip((0.81 - yy) / 0.02, 0, 1)
    du = np.mod(xx - 0.8 + 0.5, 1.0) - 0.5      # on the top of the roll, where a rider sees it
    edge = np.clip(1 - np.abs(du) / 0.022, 0, 1) * side
    lit = np.clip(1 - np.abs(du - 0.035) / 0.025, 0, 1) * side
    shade = np.clip(1 - np.abs(du + 0.06) / 0.07, 0, 1) * side * (du < 0)    # the layer underneath, in its shadow
    v = v * (1 - 0.6 * edge) * (1 + 0.12 * lit) * (1 - 0.25 * shade)
if ROLL:                                            # woven and worn, seen from a few steps away (B2109)
    px = np.arange(N)
    twill = np.sin((px[None, :] * 3 + px[:, None] * 2) * 2 * np.pi / 14) * 0.5 + 0.5
    fleck = rng.random((N, N)).astype(np.float32)
    fleck = np.asarray(Image.fromarray((fleck * 255).astype(np.uint8)).resize((N * 2, N), Image.BICUBIC).crop((0, 0, N, N)), np.float32) / 255
    v = v * (0.90 + 0.10 * twill) * (0.86 + 0.28 * (fleck - 0.5) + 0.14)
    # creases that run in toward the two straps (v 0.37 and 0.63), deepest beside them
    for c in (0.37, 0.63):
        near = np.exp(-((yy - c) / 0.07) ** 2)
        fold = np.zeros((N, N))
        for k in range(9):
            at, lean, wide = rng.random(), rng.uniform(-0.5, 0.5), rng.uniform(0.008, 0.018)
            d = np.mod(xx - at - lean * (yy - c) + 0.5, 1.0) - 0.5
            fold += np.exp(-(d / wide) ** 2) - 0.6 * np.exp(-((d - 1.8 * wide) / wide) ** 2)
        v = v * (1 - 0.20 * np.clip(fold, -1, 1) * near) * (1 - 0.16 * np.exp(-((yy - c) / 0.022) ** 2))
    dust = np.clip(noise(64) * 1.6 - 0.6, 0, 1)
    v = v * (1 - 0.12 * dust)
img = np.repeat(np.clip(v * 255, 0, 255).astype(np.uint8)[:, :, None], 3, axis=2)
Image.fromarray(img).save(sys.argv[1])
print("wrote", sys.argv[1])
