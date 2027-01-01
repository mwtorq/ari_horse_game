"""The net of light that waves throw on the sea floor (B1984): original, traced from made-up waves.

    python3 -I make_sea_net.py -- <out.png>      (needs numpy, pillow)

Sunlight is sent straight down through a rippled surface that repeats; every ray bends with the slope it meets and lands on
the floor, and the picture counts how much light lands on each spot. Gray, tileable, 256 px; SeaNet.shader lays two of them
over each other so the net moves, and WorldSea hangs the result on the sun as a light cookie.
"""
import sys
import numpy as np
from PIL import Image

N, FINE = 256, 8
rng = np.random.default_rng(34)
g = (np.arange(N * FINE) + 0.5) / (N * FINE)
x, y = np.meshgrid(g, g)
sx, sy = np.zeros_like(x), np.zeros_like(x)
for _ in range(46):                                       # whole waves across the tile, so it repeats
    a, k = rng.uniform(0, 2 * np.pi), rng.uniform(3.0, 11.0)
    kx, ky = round(k * np.cos(a)), round(k * np.sin(a))
    k = np.hypot(kx, ky)
    if k < 2:
        continue
    h, p = rng.uniform(0.6, 1.0) / k ** 1.55, rng.uniform(0, 2 * np.pi)
    c = np.cos(2 * np.pi * (kx * x + ky * y) + p) * h
    sx += kx * c
    sy += ky * c
s = 0.0125 / np.sqrt((sx ** 2 + sy ** 2).mean())
i = np.floor((x + sx * s) * N).astype(int) % N, np.floor((y + sy * s) * N).astype(int) % N
lit = np.zeros((N, N))
np.add.at(lit, (i[1], i[0]), 1.0 / FINE ** 2)
f = np.fft.fftfreq(N) * N
lit = np.fft.ifft2(np.fft.fft2(lit) * np.exp(-(f[:, None] ** 2 + f[None] ** 2) / (2 * 62.0 ** 2))).real      # the sun is a disc, so the lines are soft
out = np.clip(lit / 3.0, 0, 1) ** 0.85
print("mean %.3f  99%% %.3f" % (out.mean(), np.percentile(out, 99)))
Image.fromarray((out * 255).astype("uint8")).save(sys.argv[sys.argv.index("--") + 1])
