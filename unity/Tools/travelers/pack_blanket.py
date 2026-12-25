"""Paints the travelers' wool blanket (Assets/Travelers/Art/pack_blanket.png): woolly weave noise and two
classic stripe bands near each end, light gray so each traveler's blanket color tints it. On the rolled
blanket (a capsule) and the laid-out bedroll (Travelers/Scripts/SoftShapes.cs) v runs along the length.
With --roll it also draws the rolled-up spiral of the blanket's layers on both ends of the capsule (Unity's capsule
caps are v below 0.25 and above 0.75, u around), for the roll behind the saddle and the camp's rolled end.
Run from unity/: python3 -I Tools/travelers/pack_blanket.py Assets/Travelers/Art/pack_blanket.png
           python3 -I Tools/travelers/pack_blanket.py Assets/Travelers/Art/pack_roll.png --roll"""
import sys
import numpy as np
from PIL import Image

N = 256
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
for c in (0.18, 0.82):
    v = v * band(c - 0.025, 0.012, 0.5) * band(c + 0.025, 0.012, 0.5) * band(c, 0.008, 1.18)
if "--roll" in sys.argv[2:]:
    yy = np.arange(N)[:, None] / N + 0.5 / N
    xx = np.arange(N)[None, :] / N + 0.5 / N
    turns = 3.2          # few, wide turns so the end reads as one coil, not as rings
    for d in (yy / 0.25, (1 - yy) / 0.25):          # 0 at the pole, 1 where the cap meets the side
        ph = np.mod(d * turns - xx, 1.0)
        groove = np.clip(1 - np.abs(ph - 0.5) / 0.1, 0, 1) ** 1.5      # the dark gap between two layers
        lip = np.clip(1 - np.abs(ph - 0.62) / 0.08, 0, 1)                # light on the layer's rounded edge
        inside = np.clip((0.56 - d) / 0.06, 0, 1) * np.clip((d - 0.12) / 0.1, 0, 1)   # not at the stripes, not at the tip
        v = v * (1 - 0.5 * groove * inside) * (1 + 0.08 * lip * inside)
    # The blanket's outer edge, running the length of the roll where the last layer ends.
    side = np.clip((yy - 0.14) / 0.03, 0, 1) * np.clip((0.86 - yy) / 0.03, 0, 1)   # out to where the coil starts
    du = np.mod(xx - 0.8 + 0.5, 1.0) - 0.5      # on the top of the roll, where a rider sees it
    edge = np.clip(1 - np.abs(du) / 0.018, 0, 1) * side
    shade = np.clip(1 - np.abs(du + 0.045) / 0.05, 0, 1) * side * (du < 0)    # the layer underneath, in its shadow
    v = v * (1 - 0.55 * edge) * (1 - 0.2 * shade)
img = np.repeat(np.clip(v * 255, 0, 255).astype(np.uint8)[:, :, None], 3, axis=2)
Image.fromarray(img).save(sys.argv[1])
print("wrote", sys.argv[1])
