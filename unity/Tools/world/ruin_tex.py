"""Weathered copies of the town's stone wall texture for the Castle Ruins (B1551): one with moss grown out of its joints,
one stained dark by rain with pale lichen on it. Same stones and same normal map, so faces of either sit beside the
plain wall without a seam. Run from unity/:  python3 -I Tools/world/ruin_tex.py
"""
import os

import numpy as np
from PIL import Image, ImageFilter

TEX = "Assets/World/Art/Textures/Town"


def tile_noise(n, scale, seed, power=1.6):
    """Noise from 0 to 1 that repeats at the edges; blotches about n / scale pixels wide."""
    f = np.fft.fftfreq(n) * n
    r = np.hypot(f[:, None], f[None, :])
    amp = 1.0 / (1.0 + (r / scale) ** (2 * power))
    amp[0, 0] = 0
    w = np.random.default_rng(seed).normal(size=(n, n))
    v = np.fft.ifft2(np.fft.fft2(w) * amp).real
    order = v.ravel().argsort().argsort().reshape(n, n)
    return order / (n * n - 1.0)


def step(v, a, b):
    t = np.clip((v - a) / (b - a), 0, 1)
    return t * t * (3 - 2 * t)


def main():
    src = Image.open(os.path.join(TEX, "town_stone_diff.jpg")).convert("RGB")
    n = src.width
    c = np.asarray(src, np.float32) / 255
    lum = c.mean(2)
    wide = np.asarray(Image.fromarray(np.uint8(lum * 255)).filter(ImageFilter.GaussianBlur(14)), np.float32) / 255
    joint = step(np.abs(lum - wide), 0.05, 0.2)                                    # mortar lines and the shadow under each stone
    big, mid, fine = tile_noise(n, 5, 1), tile_noise(n, 22, 2), tile_noise(n, 150, 3, 0.9)

    grow = step(0.5 * big + 0.28 * mid + 0.34 * joint + 0.2 * fine, 0.56, 0.86)     # moss starts in the joints and spreads
    moss = np.stack([0.17 + 0.15 * fine, 0.22 + 0.17 * fine, 0.07 + 0.05 * fine], 2) * (0.6 + 0.8 * lum[..., None])
    m = (c * 1.06) * (1 - 0.9 * grow[..., None]) + moss * 1.12 * grow[..., None]
    Image.fromarray(np.uint8(np.clip(m, 0, 1) * 255)).save(os.path.join(TEX, "town_stone_moss_diff.jpg"), quality=88)

    damp = step(0.7 * big[::-1] + 0.3 * mid.T, 0.35, 0.8)[..., None]                # rain stains
    s = c * 1.08 * (1 - damp * np.array([0.17, 0.15, 0.14]))
    spots = step(0.55 * tile_noise(n, 60, 5) + 0.3 * mid + 0.15 * fine, 0.70, 0.78)[..., None] * step(big.T, 0.45, 0.8)[..., None]
    pale = np.array([0.66, 0.65, 0.52]) * (0.75 + 0.35 * fine[..., None])           # lichen
    s = s * (1 - 0.72 * spots) + pale * 0.72 * spots
    Image.fromarray(np.uint8(np.clip(s, 0, 1) * 255)).save(os.path.join(TEX, "town_stone_stained_diff.jpg"), quality=88)


main()
