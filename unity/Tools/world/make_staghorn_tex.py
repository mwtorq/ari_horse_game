"""The skin of the sea city's branching corals (B1984): Art/Textures/Town/mer_staghorn_diff.jpg and mer_staghorn_nor.jpg.

Run:  python3 -I make_staghorn_tex.py <world_art_dir>

One turn around an arm is the picture's width. Up the picture is out along the colony: a dark, overgrown foot, a body set all
over with small raised cups, each with its polyp's dark mouth, and the pale growing tip. It is gray to warm white, so that each
coral's own color comes from its material. Nothing but noise, so it is free to ship.
"""
import math
import os
import sys

import numpy as np
from PIL import Image

W, H = 512, 1024
rng = np.random.default_rng(1984)
ky, kx = np.meshgrid(np.fft.fftfreq(H) * H / 2, np.fft.rfftfreq(W) * W, indexing="ij")      # both in waves per picture width
K = np.hypot(kx, ky)


def band(lo, hi):
    """Noise that tiles, with waves between lo and hi a picture width, one standard deviation tall."""
    f = np.fft.rfft2(rng.normal(size=(H, W))) * np.exp(-(np.log(np.maximum(K, 1e-3) / math.sqrt(lo * hi)) / (0.5 * math.log(hi / lo))) ** 2)
    f[0, 0] = 0
    g = np.fft.irfft2(f, s=(H, W))
    return g / g.std()


def step(x, a, b):
    t = np.clip((x - a) / (b - a), 0, 1)
    return t * t * (3 - 2 * t)


def cups(nx, ny):
    """Distance to the nearest cup, in cup spacings, and a number of that cup's own. Cups stand in loose, staggered rows."""
    jx, jy, own = (rng.uniform(-0.28, 0.28, (ny, nx)) for _ in range(3))
    v, u = np.mgrid[0:H, 0:W]
    u, v = (u + 0.5) / W * nx, (v + 0.5) / H * ny
    best, tag = np.full((H, W), 9.0), np.zeros((H, W))
    for a in (-1, 0, 1):
        for b in (-1, 0, 1):
            iv = np.floor(v) + b
            odd = (iv % 2) * 0.5
            iu = np.floor(u - odd) + a
            x, y = iu.astype(int) % nx, iv.astype(int) % ny
            d = np.hypot(u - iu - odd - 0.5 - jx[y, x], v - iv - 0.5 - jy[y, x])
            tag = np.where(d < best, own[y, x], tag)
            best = np.minimum(best, d)
    return best, tag / 0.28


out = np.linspace(1, 0, H)[:, None] * np.ones((1, W))                    # 0 at the foot, 1 at the tip (row 0 is the top: v = 1)
d, own = cups(15, 30)
ragged = out + 0.030 * band(2, 6) + 0.012 * band(9, 24)
size = 0.36 * (1 + 0.2 * own)
rim = np.exp(-((d - size * 0.62) / 0.13) ** 2)
mouth = step(d, size * 0.55, size * 0.15)
fine = band(70, 200)
tip, root = step(ragged, 0.80, 0.985), step(ragged, 0.17, 0.02)
col = np.array((0.66, 0.58, 0.56)) * np.ones((H, W, 1))
warm = np.clip(band(1.2, 4), -1.5, 1.5)[..., None]
col = col * (1 + warm * np.array((0.05, 0.075, 0.10)))
col = col * (1 - 0.30 * step(ragged, 0.55, 0.05)[..., None])              # older arms are darker
col = col * (1 - tip[..., None]) + np.array((0.98, 0.95, 0.90)) * tip[..., None]
col *= (1 + 0.20 * rim - 0.34 * mouth * (1 - 0.6 * tip) + 0.05 * fine)[..., None]
algae = np.array((0.24, 0.25, 0.17)) * (1 + 0.16 * fine + 0.14 * band(12, 40))[..., None]
col = col * (1 - 0.85 * root[..., None]) + algae * 0.85 * root[..., None]
h = (1.5 * rim - 1.5 * mouth) * (1 - 0.7 * root) + 0.16 * fine + 0.35 * band(8, 20)
gx, gy = np.roll(h, -1, 1) - np.roll(h, 1, 1), np.roll(h, -1, 0) - np.roll(h, 1, 0)
n = np.dstack([-gx * 1.5, gy * 1.5, np.ones_like(h)])
n /= np.linalg.norm(n, axis=2, keepdims=True)
for name, a in (("diff", np.clip(col, 0, 1)), ("nor", n * 0.5 + 0.5)):
    path = os.path.join(sys.argv[1], "Textures", "Town", f"mer_staghorn_{name}.jpg")
    Image.fromarray((a * 255).astype(np.uint8)).save(path, quality=88)
    print("RESULT", path, [round(float(x), 3) for x in a.reshape(-1, 3).mean(0)])
