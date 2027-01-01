"""The sea bed's ground texture (B1524): pale sand in current ripples, with dark silt in the troughs and broken shell.

Run (pip numpy pillow):  python3 -I Tools/world/make_seabed_tex.py Assets/World/Art/Textures
Writes world_seabed_diff.png (its alpha is the smoothness URP's terrain reads, as in prep_world_textures.py) and
world_seabed_nor.jpg. Both tile; WorldBuilder lays them at 8 m a tile. All painted from noise: no outside art.
"""
import os
import sys

import numpy as np
from PIL import Image

N, TAU = 1024, 2 * np.pi


def field(cells, seed, octaves=4):
    r, out, amp, tot = np.random.default_rng(seed), np.zeros((N, N)), 1.0, 0.0
    for o in range(octaves):
        c = cells * 2 ** o
        g = r.random((c, c))
        u = np.arange(N) / N * c
        i = u.astype(int)
        f = u - i
        f = f * f * (3 - 2 * f)
        a = g[i % c][:, i % c] * (1 - f) + g[i % c][:, (i + 1) % c] * f
        b = g[(i + 1) % c][:, i % c] * (1 - f) + g[(i + 1) % c][:, (i + 1) % c] * f
        out += amp * (a * (1 - f[:, None]) + b * f[:, None])
        tot += amp
        amp *= 0.5
    out /= tot
    return (out - out.min()) / (out.max() - out.min())


u, v = np.meshgrid(np.arange(N) / N, np.arange(N) / N)
big, fine, grain = field(3, 1), field(24, 3), np.random.default_rng(4).random((N, N))


def ripples(waves, lean, spread, seed):
    """Current ripples as the sea leaves them: short crests that fork, run out and take up again beside each other. Noise
    kept to one wavelength and nearly one direction, sharpened and filtered again until the crests stand (B1984: the
    lines drawn before this ran unbroken from edge to edge and read as stripes). Tiles, as its waves are whole ones."""
    fy, fx = np.meshgrid(np.fft.fftfreq(N) * N, np.fft.fftfreq(N) * N, indexing="ij")
    k, turn = np.hypot(fx, fy), np.arctan2(fx, np.abs(fy) + 1e-9) * np.where(fy < 0, -1, 1) - lean
    keep = np.exp(-((k - waves) / (0.26 * waves)) ** 2 - (turn / spread) ** 2)
    f = np.random.default_rng(seed).normal(size=(N, N))
    for _ in range(5):
        f = np.fft.ifft2(np.fft.fft2(f) * keep).real
        f = np.tanh(1.5 * f / f.std())
    f = np.fft.ifft2(np.fft.fft2(f) * np.exp(-(k / (3.2 * waves)) ** 2)).real
    f = np.clip(0.5 + 0.5 * f / np.abs(f).max() * 1.15, 0, 1)
    y = v * N + (field(3, seed + 1, 2) - 0.5) * 0.11 * N + (field(8, seed + 2, 2) - 0.5) * 0.02 * N                   # and they wander
    i, j, q = np.floor(y).astype(int), np.arange(N)[None, :], (y - np.floor(y))
    return f[i % N, j] * (1 - q) + f[(i + 1) % N, j] * q


wave = ripples(50, 0.10, 0.42, 11) ** 1.25                    # crests narrower than the troughs, about 16 cm apart
strong = np.clip((field(4, 9, 3) - 0.36) * 2.6, 0.05, 1)     # smooth patches between the rippled ones
h = wave * strong + fine * 0.22
col = np.array((0.68, 0.61, 0.49)) * (0.86 + 0.07 * wave * strong + 0.10 * fine + 0.10 * (grain - 0.5) + 0.06 * (big - 0.5))[..., None]
silt = 0.6 * np.clip((0.42 - wave) * 2.0, 0, 1) * strong * np.clip(field(8, 5) * 1.7 - 0.4, 0, 1)
col = col * (1 - 0.42 * silt[..., None]) + np.array((0.17, 0.16, 0.12)) * 0.42 * silt[..., None]
r = np.random.default_rng(6)
for k in range(2600):                                     # shell grit and pebbles, gathered in the troughs
    x, y = r.integers(0, N, 2)
    if wave[y, x] > 0.5 and r.random() < 0.8:
        continue
    a, b, t = r.uniform(0.9, 3.0), r.uniform(0.8, 1.8), r.uniform(0, np.pi)
    q = np.arange(-6, 7)
    X, Y = np.meshgrid(q, q)
    d = np.hypot((X * np.cos(t) + Y * np.sin(t)) / a, (Y * np.cos(t) - X * np.sin(t)) / b)
    m = np.clip((1.15 - d) * 3, 0, 1)
    ys, xs = (y + q) % N, (x + q) % N
    c = np.array(((0.80, 0.76, 0.68), (0.66, 0.55, 0.46), (0.30, 0.28, 0.24), (0.72, 0.60, 0.55))[r.integers(4)])
    ix = np.ix_(ys, xs)
    col[ix] = col[ix] * (1 - m[..., None] * 0.85) + c * m[..., None] * 0.85
    h[ix] += m * 0.35
rgba = np.dstack([np.clip(col, 0, 1), np.full((N, N), 0.05)])
out = sys.argv[1]
Image.fromarray((rgba * 255).astype(np.uint8), "RGBA").save(os.path.join(out, "world_seabed_diff.png"))
dx, dy = (np.roll(h, -1, 1) - np.roll(h, 1, 1)) * 3.0, (np.roll(h, -1, 0) - np.roll(h, 1, 0)) * 3.0
n = np.dstack([-dx, dy, np.ones_like(h)])
n /= np.linalg.norm(n, axis=-1, keepdims=True)
Image.fromarray(((n * 0.5 + 0.5) * 255).astype(np.uint8)).save(os.path.join(out, "world_seabed_nor.jpg"), quality=92)
