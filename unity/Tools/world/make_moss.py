"""Moss for stones (B2436): a tile of fine cushions, dark between them and yellow-green on top. 1 tile is 35 cm.
Writes Assets/World/Art/Textures/Town/town_moss_diff.jpg. Run from unity/: python3 -I Tools/world/make_moss.py"""
import numpy as np
from PIL import Image

N = 256
r = np.random.default_rng(2436)


def noise(k):
    """Noise of about k spots across the tile that repeats at its edges."""
    f = np.fft.fft2(r.standard_normal((N, N)))
    q = np.hypot(*np.meshgrid(np.fft.fftfreq(N) * N, np.fft.fftfreq(N) * N))
    n = np.fft.ifft2(f * np.exp(-((q - k) / (k * 0.45)) ** 2)).real
    return n / n.std()


h = 0.55 * noise(9) + 0.5 * noise(28) + 0.45 * noise(70)
t = np.clip(0.5 + h * 0.22, 0, 1)[..., None]
lo, mid, hi = np.array([38, 46, 20.0]), np.array([84, 98, 42.0]), np.array([142, 148, 74.0])
c = np.where(t < 0.5, lo + (mid - lo) * t * 2, mid + (hi - mid) * (t * 2 - 1))
c += noise(5)[..., None] * np.array([7.0, 3.0, 1.0])
Image.fromarray(np.clip(c, 0, 255).astype(np.uint8)).save("Assets/World/Art/Textures/Town/town_moss_diff.jpg", quality=90)
