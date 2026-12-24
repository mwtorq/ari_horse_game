"""Paints Assets/World/Art/Textures/Town/smoke_puff_diff.png: one soft, lumpy gray smoke puff (B1101).

The puff is centered on the texture's corner, because the campfire's smoke cards (build_town_art.campfire) are
1 m squares centered on their origin with planar UVs running -0.5..0.5 (repeat wrap).
Run from unity/: python3 -I Tools/world/make_smoke_puff.py
"""
import numpy as np
from PIL import Image

N = 128
y, x = np.mgrid[0:N, 0:N].astype(np.float32) + 0.5
dx = np.minimum(x, N - x) / N
dy = np.minimum(y, N - y) / N
d = np.sqrt(dx * dx + dy * dy) / 0.5
rng = np.random.default_rng(7)


def blob(scale):
    f = np.fft.fft2(rng.standard_normal((N, N)))
    ky = np.fft.fftfreq(N)[:, None]
    kx = np.fft.fftfreq(N)[None, :]
    r = np.real(np.fft.ifft2(f * np.exp(-(kx * kx + ky * ky) * scale ** 2)))
    return (r - r.mean()) / r.std()


n = 0.6 * blob(18) + 0.4 * blob(40)
a = np.clip(np.clip(1 - d, 0, 1) ** 1.6 * (0.75 + 0.25 * np.tanh(n)) * 1.15, 0, 1)
g = np.clip(228 + 14 * n, 0, 255)                     # light blue-gray: thin wood smoke against the sky
img = np.dstack([g * 0.95, g * 0.97, g, a * 255]).astype(np.uint8)
Image.fromarray(img, "RGBA").save("Assets/World/Art/Textures/Town/smoke_puff_diff.png")
