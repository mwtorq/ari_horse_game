"""The fine grain inside the city bus (B2580): one picture that repeats, for CityLife/BusRoom. Red: woven seat plush (one repeat is 10 cm,
64 threads), green: rubber floor with flecks (40 cm), blue: the pressed skin of painted panels and plastic (16 cm). Even gray means no
change, so every channel averages to one half.

    python3 -I unity/Tools/city/make_bus_grain.py        (numpy and Pillow; about a second)
"""
import os
import numpy as np
from PIL import Image

S = 512
rng = np.random.default_rng(2580)
k = np.fft.fftfreq(S) * S
K = np.hypot(k[:, None], k[None, :])


def band(lo, hi):
    """Noise that repeats, with waves of lo to hi in a picture's width; its spread is 1."""
    f = np.fft.fft2(rng.standard_normal((S, S))) * np.exp(-(K / hi) ** 2) * (1 - np.exp(-(K / lo) ** 2))
    a = np.real(np.fft.ifft2(f)); return a / a.std()


y, x = np.mgrid[0:S, 0:S]
# the cloth: threads over and under each other, each pick a little different, with a soft pile on top
T = S // 64; i, j = x // T, y // T
over = (i + j) % 2
u, v = (x % T + 0.5) / T - 0.5, (y % T + 0.5) / T - 0.5
hump = np.where(over == 1, np.cos(np.pi * v) * (0.75 + 0.25 * np.cos(2 * np.pi * u)), np.cos(np.pi * u) * (0.75 + 0.25 * np.cos(2 * np.pi * v)))
cloth = (hump - hump.mean()) * 0.95 + rng.normal(0, 0.10, (64, 64))[j, i] + band(60, 200) * 0.06 + band(4, 16) * 0.05
# the floor: small light and dark chips in the rubber, and its dull skin
floor = band(50, 220) * 0.07 + band(6, 24) * 0.04
for n, r0, r1, a0, a1 in ((1500, 0.8, 2.0, 0.25, 0.75), (1100, 0.8, 1.8, -0.55, -0.25)):
    for cx, cy, r, a, t, e in zip(rng.uniform(0, S, n), rng.uniform(0, S, n), rng.uniform(r0, r1, n), rng.uniform(a0, a1, n), rng.uniform(0, 3.14, n), rng.uniform(0.5, 1, n)):
        q = np.arange(-3, 4); X, Y = np.meshgrid(q + int(cx), q + int(cy)); dx, dy = X - cx, Y - cy
        d = np.hypot((dx * np.cos(t) + dy * np.sin(t)) / r, (dy * np.cos(t) - dx * np.sin(t)) / (r * e))
        floor[Y % S, X % S] += a * np.clip(1.5 - d, 0, 1)
# the panels: a pressed leather-like skin, small cells with darker seams
cells = band(40, 90); panel = -np.exp(-(cells / 0.28) ** 2); panel = (panel - panel.mean()) * 0.42 + band(90, 230) * 0.06
out = []
for a, name in ((cloth, 'cloth'), (floor, 'floor'), (panel, 'panel')):
    a = a - a.mean()
    for _ in range(4): a = np.clip(a, -0.98, 0.98); a -= a.mean()
    out.append(a); print('RESULT', name, 'spread %.3f' % a.std(), 'from %.2f to %.2f' % (a.min(), a.max()))
Image.fromarray(np.clip(np.stack(out, -1) * 127.5 + 127.5 + 0.5, 0, 255).astype(np.uint8)).save(os.path.dirname(os.path.abspath(__file__)) + '/../../Assets/CityLife/Art/Bus_Grain.png', optimize=True)
