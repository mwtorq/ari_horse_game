"""Weathered copies of the town brick, plaster and city concrete textures for the city stores (B1092).

City walls looked too clean beside the concept art. This bakes grime into seamless copies of the existing diffuse
maps: soft soot blotches, rain streaks running down, and a fine speckle of dirt. All the noise is periodic (made in
Fourier space), so the copies still tile like the originals. The normal maps are reused as they are.

Run from unity/:  python3 -I Tools/world/make_worn_tex.py
Writes Assets/World/Art/Textures/Town/{town_brick_worn,town_plaster_worn,city_concrete_worn}_diff.jpg.
"""
import os
import sys

import numpy as np
from PIL import Image

TEX = "Assets/World/Art/Textures/Town/"


def periodic_noise(n, fx, fy, rng):
    """Seamless noise of size n x n, low-passed to about fx cycles across and fy cycles down. Returns 0..1."""
    white = rng.standard_normal((n, n))
    ky = np.fft.fftfreq(n)[:, None] * n
    kx = np.fft.fftfreq(n)[None, :] * n
    filt = np.exp(-((kx / fx) ** 2 + (ky / fy) ** 2))
    out = np.real(np.fft.ifft2(np.fft.fft2(white) * filt))
    out -= out.min()
    return out / max(out.max(), 1e-6)


def weather(src, dst, seed, blot, streak, speck, tint):
    im = np.asarray(Image.open(src).convert("RGB"), dtype=np.float32) / 255.0
    n = im.shape[0]
    rng = np.random.default_rng(seed)
    b = periodic_noise(n, 3.0, 3.0, rng)                             # soft soot blotches
    b = np.clip((b - 0.45) / 0.55, 0, 1) ** 1.5
    s = periodic_noise(n, 28.0, 1.6, rng)                            # rain streaks: fine across, long down
    s = np.clip((s - 0.55) / 0.45, 0, 1) ** 1.2
    s *= periodic_noise(n, 2.0, 2.0, rng) * 0.7 + 0.3                # streaks come and go along the wall
    k = np.clip((periodic_noise(n, 90.0, 90.0, rng) - 0.62) / 0.38, 0, 1)   # dirt speckle
    dark = np.clip(blot * b + streak * s + speck * k, 0, 0.6)[..., None]
    grime = np.array(tint, dtype=np.float32)[None, None, :]
    out = im * (1 - dark) + im * grime * dark * 0.55                 # darken toward a dull brown-gray
    Image.fromarray(np.clip(out * 255 + 0.5, 0, 255).astype(np.uint8)).save(dst, quality=90)
    print(dst, "mean", round(float(im.mean()), 3), "->", round(float(out.mean()), 3))


def main():
    root = sys.argv[1] if len(sys.argv) > 1 else "."
    t = os.path.join(root, TEX)
    weather(t + "town_brick_diff.jpg", t + "town_brick_worn_diff.jpg", 1092, 0.34, 0.30, 0.12, (0.55, 0.5, 0.45))
    weather(t + "town_plaster_diff.jpg", t + "town_plaster_worn_diff.jpg", 1093, 0.13, 0.22, 0.06, (0.62, 0.58, 0.52))
    weather(t + "city_concrete_diff.jpg", t + "city_concrete_worn_diff.jpg", 1094, 0.16, 0.24, 0.08, (0.58, 0.56, 0.54))


if __name__ == "__main__":
    main()
