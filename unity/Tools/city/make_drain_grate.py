"""The city's storm drains (B2420): Assets/CityLife/Art/Drain_Grate.jpg and Drain_Grate_nor.jpg, a cast-iron grate for the
gutter and the iron inlet in the curb beside it. The old grate was a near-black patch in the gutter dirt's picture, and at night
it read as a hole in the street.

    python3 -I Tools/city/make_drain_grate.py [folder]      (from unity/; needs numpy, scipy and Pillow; draws everything itself)

512 pixels a meter, 1 m along the street from bottom to top. Left half: the grate, 0.5 m across. From 0.5 to 0.8125 of the width:
the inlet, unrolled from the gutter up the curb's face (12 cm), over its worn edge (4 cm) and back along its top (15 cm).
CityLifeBuild.Drains lays both and uses the same widths. The rest is plain iron, so nothing bleeds in from the side.
"""
import os
import sys

import numpy as np
from PIL import Image
from scipy.ndimage import gaussian_filter

OUT = sys.argv[1] if len(sys.argv) > 1 else "Assets/CityLife/Art"
N = 512
rng = np.random.default_rng(2420)


def noise(s, sx=None):
    a = gaussian_filter(rng.standard_normal((N, N)), (s, sx or s), mode="wrap")
    a -= a.min()
    return a / a.max()


def soft(x, a, b):
    t = np.clip((x - a) / (b - a), 0, 1)
    return t * t * (3 - 2 * t)


y, x = np.mgrid[0:N, 0:N] + 0.5                     # in pixels, 2 mm each
H = np.ones((N, N)) * 1.0                           # height, 1 = the iron's top

# The grate: a 4 cm frame, a rib down the middle and two rows of slots across it, round at their ends.
pitch, half, rows = 27.0, 7.0, ((28.0, 120.0), (136.0, 228.0))
inside = (y > 24) & (y < N - 24)
k = np.round((y - 256) / pitch)
dy = np.abs(y - 256 - k * pitch)
for a, b in rows:
    dx = np.maximum(np.maximum(a + half - x, x - (b - half)), 0)
    slot = 1 - soft(np.hypot(dx, dy), half - 1.6, half + 1.6)
    H = np.where(inside & (np.abs(k) <= 8), np.minimum(H, 1 - slot), H)
seam = np.minimum.reduce([np.abs(x - 15), np.abs(x - 241), np.abs(y - 13), np.abs(y - (N - 13))])
on = (x < 243) & (x > 13) & (y > 11) & (y < N - 11)
H = np.where(on, np.minimum(H, 0.35 + 0.65 * soft(seam, 1.0, 2.6)), H)          # the gap between the grate and its frame
H = np.where((x < 256) & (np.minimum.reduce([x, 256 - x, y, N - y]) < 3), 0.45, H)   # dirt where the frame meets the asphalt

# The inlet: a long mouth 7.5 cm high under a lintel, two stays in it, three bolts on top.
fx = x - 256                                         # 0 at the gutter, 61 at the top of the face, 82 at the curb's top edge
mouth = (fx > 3) & (fx < 42) & (y > 34) & (y < N - 34)
edge = np.minimum.reduce([fx - 3, 42 - fx, y - 34, N - 34 - y])
H = np.where(mouth, np.minimum(H, 1 - soft(edge, 0, 3.0)), H)
for c in (N / 3 + 8, 2 * N / 3 - 8):
    H = np.where(mouth, np.maximum(H, 0.8 * (1 - soft(np.abs(y - c), 5, 7))), H)
for c in (60, 256, N - 60):
    d = np.hypot(fx - 120, y - c)
    H = H + 0.25 * (1 - soft(d, 7, 9))
H = np.where((fx > 0) & (fx < 160) & (np.minimum(y, N - y) < 3), 0.5, H)

solid = soft(H, 0.55, 0.95)
grain, blotch, drip = noise(0.9), noise(14), noise(2, 20)
# Iron in display values: gray-brown, tops rubbed bright by tires and shoes, rust in the low places and in blotches.
iron = np.array((104, 98, 92), float)
rust = np.array((112, 78, 54), float)
worn = np.array((146, 142, 137), float)
r = np.clip((blotch - 0.5) * 2.2, 0, 1) * 0.55
rub = np.clip((noise(20) - 0.38) * 1.8, 0, 1) * solid * 0.55
C = iron * (1 - r[..., None]) + rust * r[..., None]
C = C * (1 - rub[..., None]) + worn * rub[..., None]
C *= (0.86 + 0.28 * grain)[..., None]
C *= (0.9 + 0.2 * drip)[..., None]
rim = np.clip(gaussian_filter(solid, 2.2) * 4 * (1 - gaussian_filter(solid, 2.2)), 0, 1) * solid     # edges catch more wear
C *= (1 + 0.16 * rim)[..., None]
deep = np.array((15, 14, 13), float)
# The far wall of each slot shows a little, and leaves and grit lie in some of them.
wall = np.clip(np.roll(solid, 5, 0) - solid, 0, 1)
low = deep + np.array((38, 34, 29)) * wall[..., None] + np.array((30, 24, 15)) * (np.clip(noise(5) - 0.62, 0, 1) * 3)[..., None]
C = low * (1 - solid[..., None]) + C * solid[..., None]
Image.fromarray(np.clip(C, 0, 255).astype(np.uint8)).save(os.path.join(OUT, "Drain_Grate.jpg"), quality=92)

h = gaussian_filter(np.clip(H, 0, 1.3) * 3.0 + grain * 0.5 + noise(3) * 0.5, 0.7)
gy, gx = np.gradient(h)
n = np.dstack((-gx, gy, np.ones_like(h)))            # the picture's first row is at the top: up is +y
n /= np.linalg.norm(n, axis=2, keepdims=True)
Image.fromarray(((n * 0.5 + 0.5) * 255).astype(np.uint8)).save(os.path.join(OUT, "Drain_Grate_nor.jpg"), quality=94)
print("mean of the iron", C[solid > 0.9].mean(0).round())
