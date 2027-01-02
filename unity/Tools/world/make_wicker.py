"""Woven rush and wicker (B2522): baskets and chair seats were flat tan. Draws town_wicker_diff.jpg, 0.25 m each way, repeating.
Run from unity/:  python3 -I Tools/world/make_wicker.py"""
import numpy as np
from PIL import Image
N, ROWS, STAKES = 512, 20, 10
y, x = np.mgrid[0:N, 0:N] / N
row = np.floor(y * ROWS).astype(int)
v = y * ROWS - row - 0.5                                                     # across one weaver
over = np.cos(np.pi * (x * STAKES + row))                                     # in front of a stake, or behind it
rng = np.random.default_rng(3)
tone = rng.normal(0, 0.06, ROWS)[row]
h = np.sqrt(np.clip(1 - (v / 0.52) ** 2, 0, 1)) * (0.70 + 0.30 * over)
fiber = np.repeat(rng.normal(0, 1, (N, 1)), N, 1) * 0.5 + np.cumsum(rng.normal(0, 0.12, (N, N)), 1) * 0.05
fiber -= np.linspace(0, 1, N)[None] * (fiber[:, -1:] - fiber[:, :1])           # meets itself at the edge
lum = (0.16 + 0.84 * h ** 0.8) * (1 + tone + 0.05 * np.clip(fiber, -2, 2))
col = lum[..., None] * np.array([176, 134, 84]) * np.stack([1 + 0 * tone, 1 - 0.3 * tone, 1 - 0.7 * tone], -1)
Image.fromarray(np.clip(col, 0, 255).astype(np.uint8)).save("Assets/World/Art/Textures/Town/town_wicker_diff.jpg", quality=88)
