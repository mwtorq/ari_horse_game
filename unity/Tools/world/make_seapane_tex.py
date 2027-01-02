"""The sea city's window panes (B1984): Art/Textures/Town/mer_pane_diff.jpg.

Run:  python3 -I make_seapane_tex.py <world_art_dir>

The round windows were one flat turquoise disc. They are glazed the way old seaside houses were: with sheets of windowpane oyster
shell, thin enough to let the lamplight through, one sheet between each pair of ribs. Each sheet has its own shade, growth lines,
a mottled pearl sheen, and weed creeping in from the frame. The disc fills the picture: u, v = 0.5 + 0.5 x, y of _porthole().
Nothing but noise and drawn lines, so it is free to ship.
"""
import math
import os
import sys

import numpy as np
from PIL import Image

S = 512
rng = np.random.default_rng(1985)
K = np.hypot(*np.meshgrid(np.fft.fftfreq(S) * S, np.fft.rfftfreq(S) * S, indexing="ij"))


def band(lo, hi):
    a = np.fft.irfft2(np.fft.rfft2(rng.standard_normal((S, S))) * ((K >= lo) & (K < hi)), (S, S))
    return a / a.std()


y, x = np.mgrid[0:S, 0:S]
x, y = (x + 0.5) / S * 2 - 1, 1 - (y + 0.5) / S * 2
r = np.hypot(x, y)
ends = [(1.0, 0.18), *[(math.cos(math.radians(30 + 30 * k)), math.sin(math.radians(30 + 30 * k))) for k in (1, 2, 3)], (-1.0, 0.18)]
turn = np.arctan2(y + 0.93, x)                                                       # around the foot the ribs fan out from
ribs = sorted(math.atan2(b + 0.93, a / math.hypot(a, 0.18) if abs(b - 0.18) < 1e-6 else a) for a, b in ends)
sheet = sum((turn > q).astype(int) for q in ribs)
near = np.min([abs(np.sin(turn - q)) * np.hypot(x, y + 0.93) for q in ribs], axis=0)      # how far from the nearest rib

TONES = np.array([(0.92, 0.89, 0.79), (0.85, 0.89, 0.81), (0.95, 0.91, 0.83), (0.88, 0.91, 0.84), (0.93, 0.88, 0.80), (0.85, 0.88, 0.82)])
img = TONES[sheet % 6]
soft, mid, fine = band(1, 5), band(5, 18), band(40, 140)
for k in range(6):                                                                   # growth lines: uneven arcs about each sheet's own hinge
    at = sheet == k
    a = ribs[0] - 0.3 if k == 0 else ribs[-1] + 0.3 if k == 5 else (ribs[k - 1] + ribs[k]) / 2
    hx, hy = 0.25 * math.cos(a), -0.93 + 0.25 * math.sin(a)
    d = np.hypot(x - hx, y - hy) + 0.006 * mid + 0.014 * soft
    w = 0.5 + 0.5 * np.sin(d * 62 + 5 * np.sin(d * 9 + k))
    img[at] *= (1 - 0.20 * w ** 3 - 0.10 * (0.5 + 0.5 * np.sin(d * 19 + k)))[at][:, None]
img = img * (1 + 0.045 * soft + 0.045 * mid + 0.02 * fine)[..., None]
sheen = np.clip(band(2, 9) * 0.5, -1, 1)[..., None]
img = img * (1 + sheen * np.array([0.035, -0.008, -0.02]))                              # pearl: here a little rosy, there a little green
bright = 0.72 + 0.34 * np.exp(-((x / 0.75) ** 2 + ((y + 0.05) / 0.8) ** 2))           # the lamp stands behind the middle
edge = np.clip(1 - near / 0.10, 0, 1) ** 2
img = img * (bright * (1 - 0.45 * edge))[..., None]
weed = np.clip((r - 0.93 + 0.05 * mid + 0.035 * soft) / 0.14, 0, 1) + 0.5 * np.clip((band(20, 60) - 2.6) / 0.6, 0, 1)
weed = np.clip(weed, 0, 1)[..., None] * 0.85
img = img * (1 - weed) + np.array([0.13, 0.17, 0.08]) * (1 + 0.25 * fine[..., None]) * weed
out = os.path.join(sys.argv[1], "Textures", "Town", "mer_pane_diff.jpg")
Image.fromarray((np.clip(img, 0, 1) * 255).astype(np.uint8)).save(out, quality=90)
print(out, img.mean(axis=(0, 1)))
