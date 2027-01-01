"""Draws the ground under a traveler's fire (B2111): ash and soot inside the ring of stones, trodden bare earth around it that
breaks up into the grass. The stones stood straight on clean turf before.

    python3 -I unity/Tools/travelers/make_camp_ground.py

Writes unity/Assets/Travelers/Art/Camp_Ground.png: 2.6 m across, the fire in the middle, see-through where the grass is.
"""
import os
import numpy as np
from PIL import Image
from scipy.ndimage import gaussian_filter, zoom

N, M = 768, 2.6
rng = np.random.default_rng(2111)


def cloud(cells, octaves=5):
    out, amp, tot = np.zeros((N, N)), 1.0, 0.0
    for _ in range(octaves):
        k = int(np.ceil((N + 24) / (N / cells))) + 2; g = zoom(rng.random((k, k)), N / cells, order=3)
        ox, oy = rng.integers(0, 20, 2)
        out += amp * g[oy:oy + N, ox:ox + N]; tot += amp; amp *= 0.55; cells = min(cells * 2, N // 2)
    out /= tot
    return (out - out.mean()) / out.std()


def smooth(a, b, v):
    t = np.clip((v - a) / (b - a), 0, 1)
    return t * t * (3 - 2 * t)


y, x = (np.mgrid[0:N, 0:N] + 0.5) / N * M - M / 2
r, th = np.hypot(x, y), np.arctan2(y, x)
edge, mid, fine = cloud(6), cloud(20), cloud(120, 3)
grit = gaussian_filter(rng.standard_normal((N, N)), 0.7); grit /= grit.std()
ang = 0.08 * np.sin(2 * th + 0.6) + 0.06 * np.sin(3 * th - 1.0)                 # more trodden on the sides people sit on
bare = smooth(0.34, -0.10, r - 0.70 - ang - 0.13 * edge - 0.06 * mid - 0.035 * fine)
bare *= 0.94 - 0.10 * smooth(0.4, 1.4, fine) * smooth(0.6, 0.9, r)
# blades that still stand through the thin earth at the rim
blade = gaussian_filter(rng.standard_normal((N, N)), (2.6, 0.6)); blade /= blade.std()
bare *= 1 - 0.75 * smooth(0.5, 1.3, blade) * smooth(0.55, 0.85, r - ang)
earth = np.array([126, 101, 74.0])[None, None] * (1 + 0.07 * mid + 0.055 * fine + 0.07 * grit + 0.05 * edge)[..., None]
straw = gaussian_filter(rng.standard_normal((N, N)), (0.6, 3.4)); straw /= straw.std()
earth += smooth(1.7, 2.4, straw)[..., None] * np.array([46, 42, 24.0])            # dry stalks trodden in
ash = smooth(0.52, 0.30, r + 0.045 * mid + 0.02 * fine)
gray = np.array([96, 92, 87.0])[None, None] * (1 + 0.16 * mid + 0.13 * fine + 0.07 * grit)[..., None]
soot = smooth(0.66, 0.40, r + 0.06 * edge + 0.05 * mid)
col = earth * (1 - 0.52 * soot[..., None])
col = col * (1 - ash[..., None]) + gray * ash[..., None]
for _ in range(150):                                                              # bits of charcoal thrown out of the fire
    a, d, s = rng.uniform(0, 2 * np.pi), abs(rng.normal(0.42, 0.20)), rng.uniform(0.004, 0.013)
    px, py = d * np.cos(a), d * np.sin(a); q = rng.uniform(0, np.pi)
    u, v = (x - px) * np.cos(q) + (y - py) * np.sin(q), -(x - px) * np.sin(q) + (y - py) * np.cos(q)
    k = smooth(1.25, 0.8, np.hypot(u / s, v / (s * 0.55)))[..., None]
    col = col * (1 - k) + np.array([27, 25, 24.0]) * k; bare = np.maximum(bare, k[..., 0] * 0.95)
bare *= smooth(M / 2 - 0.01, M / 2 - 0.12, np.maximum(abs(x), abs(y)))
im = np.dstack([np.clip(col, 0, 255), np.clip(bare, 0, 1) * 255]).astype(np.uint8)
out = os.path.normpath(os.path.dirname(os.path.abspath(__file__)) + '/../../Assets/Travelers/Art/Camp_Ground.png')
Image.fromarray(im, 'RGBA').save(out, optimize=True)
