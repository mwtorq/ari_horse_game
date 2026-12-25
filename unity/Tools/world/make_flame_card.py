"""Paints Assets/World/Art/Textures/Town/flame_card_diff.png: one soft flame tongue on a see-through card (B1101).

The tongue is white-hot at the root, yellow then orange up the middle, and frays into deep orange at the tip, with
a soft, slightly ragged edge that fades to nothing. build_town_art.campfire puts it on crossed cards (u across the
card, v from the root up), and WorldTown uses it as the base and the glow map of the g_flame* materials.
Run from unity/: python3 -I Tools/world/make_flame_card.py
"""
import numpy as np
from PIL import Image

W, H = 128, 256
y, x = np.mgrid[0:H, 0:W].astype(np.float32)
v = 1 - (y + 0.5) / H                                  # 0 at the root (bottom of the image), 1 at the tip
u = (x + 0.5) / W * 2 - 1                              # -1..1 across
rng = np.random.default_rng(11)


def blob(scale, shape):
    f = np.fft.fft2(rng.standard_normal(shape))
    ky = np.fft.fftfreq(shape[0])[:, None]
    kx = np.fft.fftfreq(shape[1])[None, :]
    r = np.real(np.fft.ifft2(f * np.exp(-(kx * kx + ky * ky) * scale ** 2)))
    return (r - r.mean()) / r.std()


n = 0.6 * blob(10, (H, W)) + 0.4 * blob(24, (H, W))
# the half-width of the tongue: round at the root, widest low down, drawn out to a point at the tip
half = 0.95 * np.clip(np.sin(np.pi * np.minimum(1.0, 0.25 + v * 0.85)), 0, 1) ** 0.6 * np.clip(1 - v, 0, 1) ** 0.5
half = np.maximum(half * (1 + 0.08 * n), 1e-3)
edge = np.clip(1 - np.abs(u + 0.05 * n * v) / half, 0, 1) ** 0.75
def smooth(e0, e1, t):
    t = np.clip((t - e0) / (e1 - e0), 0, 1)
    return t * t * (3 - 2 * t)


# fade to nothing well inside every border of the card, so no straight card edge ever shows: the tip frays out
# (ragged by the noise) before the top, and the sides fade before the card's left and right edges
tip = 1 - smooth(0.62 + 0.08 * np.tanh(n), 0.9, v)
a = edge ** 0.9 * np.clip(v * 14, 0, 1) * tip
a = np.clip(a * 1.25, 0, 1) * np.clip((1 - np.abs(u)) * 8, 0, 1)
a[-1, :] = 0
a[0, :] = 0
a[:, 0] = 0
a[:, -1] = 0
heat = np.clip(edge * (1 - v) ** 0.8 * 1.3, 0, 1)      # hot in the middle and low down
r = np.full_like(v, 1.0)
g = 0.35 + 0.6 * heat
b = 0.05 + 0.85 * heat ** 2.2
img = np.dstack([r, g, b, a]) * 255
Image.fromarray(np.clip(img, 0, 255).astype(np.uint8), "RGBA").save("Assets/World/Art/Textures/Town/flame_card_diff.png")
