"""The soft clumps in the steam over the city's manhole covers (B2390): a gray picture that repeats without a seam both ways, made of
five sizes of smooth noise, for CityLife/Steam.

    python3 -I unity/Tools/city/make_steam_noise.py        (numpy and Pillow; a second)

Writes unity/Assets/CityLife/Art/Steam_Noise.png.
"""
import os
import numpy as np
from PIL import Image

N = 256
rng = np.random.default_rng(2390)
y, x = np.mgrid[0:N, 0:N] / N
total = np.zeros((N, N))
for k, cells in enumerate((4, 8, 16, 32, 64)):
    grid = rng.random((cells, cells))
    fx, fy = x * cells, y * cells
    ix, iy = fx.astype(int), fy.astype(int)
    tx, ty = fx - ix, fy - iy
    tx, ty = tx * tx * tx * (tx * (tx * 6 - 15) + 10), ty * ty * ty * (ty * (ty * 6 - 15) + 10)
    g = lambda i, j: grid[i % cells, j % cells]
    total += 0.55 ** k * ((g(iy, ix) * (1 - tx) + g(iy, ix + 1) * tx) * (1 - ty) + (g(iy + 1, ix) * (1 - tx) + g(iy + 1, ix + 1) * tx) * ty)
lo, hi = np.percentile(total, (1, 99))
here = os.path.dirname(os.path.abspath(__file__))
Image.fromarray((np.clip((total - lo) / (hi - lo), 0, 1) * 255 + 0.5).astype(np.uint8), 'L').save(here + '/../../Assets/CityLife/Art/Steam_Noise.png')
