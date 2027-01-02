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


def blur(im, sigma):
    """A Gaussian blur that wraps at the edges, so the result still tiles."""
    n = im.shape[0]
    k = np.fft.fftfreq(n)
    filt = np.exp(-2 * (np.pi * sigma) ** 2 * (k[:, None] ** 2 + k[None, :] ** 2))
    return np.stack([np.real(np.fft.ifft2(np.fft.fft2(im[..., c]) * filt)) for c in range(im.shape[2])], axis=-1).astype(np.float32)


def weather(src, dst, seed, blot, streak, speck, tint, calm=0.0, crisp=0.0):
    """calm: how much of the brick-to-brick color swing to take out (B2078: at a distance the bright and dark
    bricks read as orange speckle). crisp: how much to sharpen the joints, so the courses still read."""
    im = np.asarray(Image.open(src).convert("RGB"), dtype=np.float32) / 255.0
    n = im.shape[0]
    if calm or crisp:
        fine, brick, wide = blur(im, 2.0), blur(im, 7.0), blur(im, 48.0)
        im = np.clip(im - calm * (brick - wide) + crisp * (im - fine), 0, 1)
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
    # B2078: the soot blotches came around every 0.8 m as dark smudges in a grid and the dirt speckle hid the courses,
    # so the brick keeps only faint soot, lighter streaks and little speckle, with calmer bricks and crisper joints
    weather(t + "town_brick_diff.jpg", t + "town_brick_worn_diff.jpg", 1092, 0.10, 0.26, 0.03, (0.55, 0.5, 0.45), calm=0.45, crisp=0.5)
    # B2122: on the backs of the stores the plaster's dark streaks came around every 3 m and read as a hanging curtain
    weather(t + "town_plaster_diff.jpg", t + "town_plaster_worn_diff.jpg", 1093, 0.06, 0.13, 0.05, (0.62, 0.58, 0.52))
    weather(t + "city_concrete_diff.jpg", t + "city_concrete_worn_diff.jpg", 1094, 0.18, 0.34, 0.10, (0.58, 0.56, 0.54))


if __name__ == "__main__":
    main()
