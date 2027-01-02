"""The cloth of the clothes in the department store and the mall (B2507): eight upright columns, one for each color, each running from
the dark bottom of a fold (left) to its lit crest (right), with a fine weave and soft creases. Clothes used to be wall paint.
Repeats upward. Writes town_garment_diff.jpg: python3 -I make_garment_tex.py <Assets/World/Art>
The column order is GARMENT in build_landmarks.py.
"""
import os, sys
import numpy as np
from PIL import Image

rng = np.random.default_rng(2507)
H, W = 1024, 128
COLORS = [(152, 50, 46), (62, 88, 134), (207, 160, 158), (64, 102, 76), (186, 156, 114), (228, 217, 196), (236, 234, 228), (52, 52, 58)]


def soft(su, sv):
    f = np.fft.fft2(rng.standard_normal((H, W)))
    f *= np.exp(-2 * (np.pi * np.fft.fftfreq(W)[None, :] * su) ** 2) * np.exp(-2 * (np.pi * np.fft.fftfreq(H)[:, None] * sv) ** 2)
    n = np.real(np.fft.ifft2(f))
    return (n - n.mean()) / n.std()


u = np.clip((np.arange(W) + 0.5) / W, 0.06, 0.94)[None, :]
v = np.arange(H)[:, None]
out = []
for k, c in enumerate(COLORS):
    t = (u - 0.06) / 0.88
    fold = 0.5 + 0.52 * t ** 0.8
    twill = 0.022 * np.sin(2 * np.pi * (np.arange(W)[None, :] + v) / 4.0)
    crease = 0.03 * soft(18, 46) + 0.025 * soft(1.2, 1.2) + 0.012 * soft(0.8, 9)
    shade = fold * (1 + twill + crease)
    lin = (np.array(c) / 255.0) ** 2.2
    a = np.clip(lin[None, None] * shade[..., None] ** 1.25, 0, 1) ** (1 / 2.2)
    out.append(a)
img = (np.clip(np.concatenate(out, 1), 0, 1) * 255 + 0.5).astype(np.uint8)
Image.fromarray(img).save(os.path.join(sys.argv[1], "Textures", "Town", "town_garment_diff.jpg"), quality=90)
