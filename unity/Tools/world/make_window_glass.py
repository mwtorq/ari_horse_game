"""town_window_glass_diff.jpg (B1599): what a city window shows by day, so the landmarks' glass reads as glass and not as
a black hole: the sky and a soft skyline mirrored in it, darker toward the sill, with a faint slant of light. It repeats
from side to side; build_landmarks.fix_glass lays one pane's height over each window.

Run from unity/:  python3 -I Tools/world/make_window_glass.py Assets/World/Art/Textures/Town
"""
import os, sys
import numpy as np
from PIL import Image, ImageFilter

N = 512
rng = np.random.default_rng(1599)
v = np.linspace(1.0, 0.0, N)[:, None, None]                              # 1 at the top
top, low = np.array([0.36, 0.49, 0.60]), np.array([0.62, 0.70, 0.74])     # the sky, paler toward the skyline
img = np.broadcast_to(low + (top - low) * np.clip((v - 0.35) / 0.65, 0, 1), (N, N, 3)).copy()
x = np.arange(N) / N * 2 * np.pi
cloud = sum(np.sin(k * x + p) * a for k, p, a in ((1, 0.4, 0.5), (2, 2.1, 0.35), (5, 1.0, 0.18), (9, 4.0, 0.1)))
yy = np.linspace(1.0, 0.0, N)[:, None]
band = np.exp(-((yy - 0.72 - 0.05 * cloud[None, :]) / 0.075) ** 2) * (0.55 + 0.45 * np.sin(2 * x + 1.0))[None, :]
img += (np.array([0.80, 0.83, 0.85]) - img) * (0.55 * band)[..., None]    # one long cloud
sky = Image.fromarray((np.clip(img, 0, 1) * 255).astype(np.uint8))
a = np.asarray(sky).copy()
at = 0
while at < N:                                                            # the buildings across the street
    w = int(rng.integers(34, 74)); h = int(N * rng.uniform(0.22, 0.46))
    shade = np.array([0.33, 0.39, 0.43]) + rng.uniform(-0.05, 0.05)
    a[N - h:, at:at + w] = shade * 255
    at += w
wide = np.concatenate([a, a, a], axis=1)                                  # blurred as one strip, so the sides still meet
a = np.asarray(Image.fromarray(wide).filter(ImageFilter.GaussianBlur(13)))[:, N:2 * N].astype(float) / 255
a *= (0.62 + 0.38 * np.clip(yy / 0.5, 0, 1))[..., None]                   # the dim room behind shows low in the pane
u = np.arange(N)[None, :] / N
for off, wd, k in ((0.15, 0.10, 0.045), (0.32, 0.03, 0.035)):   # slants of light
    d = np.abs((u + 0.45 * yy - off) % 1.0 - 0.5)
    a += (k * np.clip((d - (0.5 - wd)) / 0.03, 0, 1))[..., None]
Image.fromarray((np.clip(a, 0, 1) * 255).astype(np.uint8)).save(os.path.join(sys.argv[1], "town_window_glass_diff.jpg"), quality=90)
