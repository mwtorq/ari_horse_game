"""Draws falls_mask.png, the picture the World/FallWater shader makes falling water from (B1984): three gray pictures in
one, each tiling both ways. Red = fine threads of water, stretched the way it falls; green = the thicker and thinner
bands of the sheet; blue = foam. Nothing is photographed: our own work, drawn from noise.
Run: python3 -I Tools/world/make_waterfall_mask.py (from unity/)."""
import os
import numpy as np
from PIL import Image

N = 512
HERE = os.path.dirname(os.path.abspath(__file__))
OUT = os.path.join(HERE, "..", "..", "Assets", "World", "Art", "Textures", "Town", "falls_mask.png")
v, u = np.mgrid[0:N, 0:N] / N                        # v runs the way the water falls, u across


def noise(nu, nv, seed, pu=u, pv=v):
    """Smooth noise of nu by nv cells to the picture, tiling."""
    g = np.random.RandomState(seed).rand(nv, nu)
    a, b = (pu % 1.0) * nu, (pv % 1.0) * nv
    i, j = np.floor(a).astype(int), np.floor(b).astype(int)
    fa, fb = a - i, b - j
    fa, fb = fa * fa * (3 - 2 * fa), fb * fb * (3 - 2 * fb)
    i, j = i % nu, j % nv
    i1, j1 = (i + 1) % nu, (j + 1) % nv
    return (g[j, i] * (1 - fa) + g[j, i1] * fa) * (1 - fb) + (g[j1, i] * (1 - fa) + g[j1, i1] * fa) * fb


def even(a):
    """The same picture with every gray used equally often, so a cutoff in the shader takes a known share of it."""
    r = np.empty(a.size)
    r[np.argsort(a, axis=None)] = np.linspace(0, 1, a.size)
    return r.reshape(a.shape)


bend = u + 0.022 * (noise(5, 4, 1) - 0.5) + 0.008 * (noise(14, 9, 2) - 0.5)       # the threads drift and cross a little
fine = 0.9 * noise(26, 4, 3, bend) + 0.9 * noise(58, 7, 4, bend) + 0.7 * noise(120, 14, 5, bend) + 0.35 * noise(230, 40, 6, bend)
wide = noise(7, 3, 7, bend) + 0.7 * noise(15, 5, 8, bend) + 0.3 * noise(30, 9, 9, bend)
pu, pv = u + 0.05 * noise(6, 6, 10), v + 0.05 * noise(6, 6, 11)
foam = sum(0.62 ** k * (1 - np.abs(2 * noise(7 * 2 ** k, 7 * 2 ** k, 12 + k, pu, pv) - 1)) for k in range(5))   # a net of bubbles
rgb = np.dstack([even(fine), even(wide), even(foam)])
Image.fromarray((rgb * 255).round().astype(np.uint8)).save(OUT, optimize=True)
print("falls_mask.png", os.path.getsize(OUT))
