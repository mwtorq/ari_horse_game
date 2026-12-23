"""Surface textures for the hats (B434): wool felt for Western hats, velvet for riding helmets.

  python3 make_hat_textures.py <unity/Assets>

Writes Rider/Resources/Headwear/{felt,velvet}_col.png (near-white, tinted at run time by the hat's color)
and {felt,velvet}_n.png (tangent-space normal maps). Tileable, made from filtered noise: no outside art.
"""
import os, sys
import numpy as np
from PIL import Image

A = sys.argv[1]
OUT = os.path.join(A, 'Rider', 'Resources', 'Headwear'); os.makedirs(OUT, exist_ok=True)
S = 256
rng = np.random.default_rng(434)


def band(lo, hi):
    """Tileable noise with detail between wavelengths S/lo and S/hi pixels, unit variance."""
    f = np.fft.fftfreq(S)[:, None] ** 2 + np.fft.fftfreq(S)[None, :] ** 2
    f = np.sqrt(f) * S
    spec = np.fft.fft2(rng.normal(size=(S, S))) * ((f >= lo) & (f <= hi))
    n = np.real(np.fft.ifft2(spec))
    return (n - n.mean()) / (n.std() + 1e-9)


def normal(h, strength):
    dx = (np.roll(h, -1, 1) - np.roll(h, 1, 1)) * 0.5 * strength
    dy = (np.roll(h, -1, 0) - np.roll(h, 1, 0)) * 0.5 * strength
    n = np.stack([-dx, -dy, np.ones_like(h)], -1)
    n /= np.linalg.norm(n, axis=-1, keepdims=True)
    return ((n * 0.5 + 0.5) * 255).astype(np.uint8)


def save(name, arr):
    Image.fromarray(arr).save(os.path.join(OUT, name))


# Felt: soft blotches (pressed fibers) plus fine fuzz.
felt = 0.6 * band(3, 10) + 0.5 * band(20, 60) + 0.35 * band(60, 128)
col = np.clip(0.93 + 0.035 * felt, 0, 1)
save('felt_col.png', (np.repeat(col[..., None], 3, -1) * 255).astype(np.uint8))
save('felt_n.png', normal(0.5 * band(20, 60) + 0.5 * band(60, 128), 0.9))

# Velvet (flocked helmet shell): very fine, even nap with faint brushing streaks.
streak = band(2, 6) * 0.4
nap = band(70, 128)
col = np.clip(0.94 + 0.02 * nap + 0.025 * streak, 0, 1)
save('velvet_col.png', (np.repeat(col[..., None], 3, -1) * 255).astype(np.uint8))
save('velvet_n.png', normal(nap * 0.6 + streak * 0.2, 0.7))
print('RESULT wrote felt and velvet textures to', OUT)
