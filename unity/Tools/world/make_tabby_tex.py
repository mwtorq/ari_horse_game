"""The sea city's pale stone (B1984): Art/Textures/Town/mer_tabby_diff.jpg and mer_tabby_nor.jpg.

Run:  python3 -I make_tabby_tex.py <world_art_dir>

Tabby is the old seaside builders' stone: burnt-shell lime, sand and broken shell, rubbed down until the shell shows. One tile is
2.5 m, so the biggest pieces are as long as a finger. Nothing but noise and drawn shells, so it is free to ship.
"""
import math
import os
import sys

import numpy as np
from PIL import Image

S = 1024
rng = np.random.default_rng(1984)
K = np.hypot(*np.meshgrid(np.fft.fftfreq(S) * S, np.fft.rfftfreq(S) * S, indexing="ij"))


def band(lo, hi):
    """Noise that tiles, with waves between lo and hi a tile, one standard deviation tall."""
    f = np.fft.rfft2(rng.normal(size=(S, S))) * np.exp(-(np.log(np.maximum(K, 1e-3) / math.sqrt(lo * hi)) / (0.5 * math.log(hi / lo))) ** 2)
    f[0, 0] = 0
    g = np.fft.irfft2(f, s=(S, S))
    return g / g.std()


def step(x, a, b):
    t = np.clip((x - a) / (b - a), 0, 1)
    return t * t * (3 - 2 * t)


broad, mid, fine, grit = band(1.5, 5), band(8, 30), band(60, 160), band(180, 420)
col = np.array((0.77, 0.73, 0.65)) * (1 + 0.045 * broad + 0.03 * mid + 0.035 * fine + 0.05 * grit)[..., None]
col *= 1 - 0.20 * step(broad + 0.7 * mid, 0.9, 2.4)[..., None] * np.array((0.8, 0.7, 0.9))                    # damp, green-gray stains
h = 0.35 * mid + 0.30 * fine + 0.35 * grit
shades = np.array(((0.90, 0.88, 0.83), (0.84, 0.80, 0.76), (0.72, 0.70, 0.72), (0.66, 0.60, 0.60), (0.86, 0.76, 0.66), (0.58, 0.56, 0.58), (0.93, 0.92, 0.90)))
for size in sorted(np.minimum(2.6 + rng.exponential(3.9, 4400), 20), reverse=False):                       # the big ones last, on top
    x, y, turn = rng.random() * S, rng.random() * S, rng.random() * math.tau
    slim, bow = rng.uniform(0.35, 0.85), rng.uniform(-0.5, 0.5)
    m = int(size * 1.5) + 2
    gy, gx = np.mgrid[-m:m + 1, -m:m + 1].astype(float)
    u, v = gx * math.cos(turn) + gy * math.sin(turn), -gx * math.sin(turn) + gy * math.cos(turn)
    u, v = u / size, v / (size * slim) + bow * (u / size) ** 2
    a = np.arctan2(v, u)
    edge = 1 + 0.16 * np.sin(a * 2 + rng.random() * 6) + 0.12 * np.sin(a * 5 + rng.random() * 6) + 0.06 * np.sin(a * 9 + rng.random() * 6)
    r = np.hypot(u, v) / edge
    on = step(r, 1.04, 0.90) * rng.uniform(0.55, 1.0)
    lines = np.sin(np.hypot(u + 0.9, v) * size * rng.uniform(0.9, 1.5)) * min(1, size / 9)                # the layers an oyster shell grows in
    c = shades[rng.integers(len(shades))] * (1 + 0.07 * lines + 0.10 * (0.5 - r))[..., None]
    c = c * (1 - 0.34 * np.exp(-((r - 1.0) / 0.14) ** 2))[..., None]
    iy, ix = np.ix_((np.arange(-m, m + 1) + int(y)) % S, (np.arange(-m, m + 1) + int(x)) % S)
    col[iy, ix] = col[iy, ix] * (1 - on[..., None]) + c * on[..., None]
    h[iy, ix] = h[iy, ix] * (1 - 0.8 * on) + on * (1.1 + 0.25 * lines - 0.5 * r * r) - 0.9 * np.exp(-((r - 1.06) / 0.10) ** 2) * min(1, size / 7)
pits = step(band(40, 90), 1.7, 2.6)
col *= (1 - 0.35 * pits)[..., None]
h -= 1.6 * pits
gx, gy = np.roll(h, -1, 1) - np.roll(h, 1, 1), np.roll(h, -1, 0) - np.roll(h, 1, 0)
n = np.dstack([-gx * 0.42, gy * 0.42, np.ones_like(h)])
n /= np.linalg.norm(n, axis=2, keepdims=True)
for name, a in (("mer_tabby_diff", col), ("mer_tabby_nor", n * 0.5 + 0.5)):
    path = os.path.join(sys.argv[1], "Textures", "Town", name + ".jpg")
    Image.fromarray((np.clip(a, 0, 1) * 255).astype(np.uint8)).save(path, quality=88)
    print("RESULT", path, [round(float(q), 3) for q in a.reshape(-1, 3).mean(0)])
