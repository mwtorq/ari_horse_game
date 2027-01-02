"""The caves' quartz (B1984): clear gray glass with milky veils, fine growth lines across each face and a few bright cracks.
It was one pale color with a glow of its own, which drew as flat white paper in a dark cave (build 3769).
python3 -I make_quartz.py <Assets/World/Art/Textures/Town>
"""
import os, sys
import numpy as np
from PIL import Image
from scipy.ndimage import gaussian_filter

N = 512
rng = np.random.default_rng(1923)
std = lambda g: (g - g.mean()) / g.std()
veil = std(gaussian_filter(rng.standard_normal((N, N)), (26, 9), mode="wrap")) + 0.6 * std(gaussian_filter(rng.standard_normal((N, N)), (9, 4), mode="wrap"))
milk = np.clip(0.40 + 0.28 * veil, 0, 1)
lines = std(gaussian_filter(rng.standard_normal((N, N)), (0.8, 30), mode="wrap"))             # growth lines lie across a point
field = std(gaussian_filter(rng.standard_normal((N, N)), (20, 14), mode="wrap"))
crack = np.exp(-(field / 0.035) ** 2) * np.clip(std(gaussian_filter(rng.standard_normal((N, N)), 24, mode="wrap")) - 0.3, 0, 1)
clear, white = np.array((96.0, 104.0, 108.0)), np.array((236.0, 238.0, 234.0))
a = clear * (1 - milk[..., None]) + white * milk[..., None]
a = a * (1 + 0.018 * lines[..., None]) + 90 * crack[..., None]
Image.fromarray(np.uint8(np.clip(a, 0, 255))).save(os.path.join(sys.argv[1], "town_quartz_diff.jpg"), quality=90)
