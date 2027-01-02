"""What people, sun and the mower do to the city's park lawns (B2484): pictures for World/StreetWear, which makes the ground under it
lighter or darker (128 leaves it as it is). Writes unity/Assets/CityLife/Art/Lawn_Wear.png, 64 m square and repeating: faint stripes of
the mower, dry patches and denser, darker clover; and Lawn_Path.png: above, 12 m of a trodden path 3 m wide, repeating along it, and
below the ring of bare earth around a tree, 4 m wide, twice. CityLawnParks.Wear lays them.

    python3 -I unity/Tools/city/make_lawn_wear.py [out folder]      (numpy, Pillow)
"""
import os, sys
import numpy as np
from PIL import Image
OUT = sys.argv[1] if len(sys.argv) > 1 else os.path.normpath(os.path.dirname(os.path.abspath(__file__)) + '/../../Assets/CityLife/Art')
rng = np.random.default_rng(2484)


def noise(h, w, lo, hi, power=1.0):
    """Repeating noise with waves between lo and hi to the picture, middle 0, spread 1."""
    f = np.fft.rfft2(rng.standard_normal((h, w))); fy, fx = np.fft.fftfreq(h)[:, None] * h, np.fft.rfftfreq(w)[None] * w
    r = np.hypot(fy * (w / h), fx); f *= (r >= lo) * (r <= hi) / np.maximum(r, 1) ** power
    a = np.fft.irfft2(f, (h, w)); return (a - a.mean()) / a.std()


step = lambda a, b, x: (lambda t: t * t * (3 - 2 * t))(np.clip((x - a) / (b - a), 0, 1))
save = lambda a, name: Image.fromarray((128 + 127 * np.clip(a, -1, 1)).round().astype(np.uint8)).save(f'{OUT}/{name}', optimize=True)

N, M = 1024, 64.0
x = (np.arange(N) + 0.5) / N * M; X, Z = np.meshgrid(x, x)
bend = noise(N, N, 1, 5) * 0.10
lane = np.sin((X + bend) * 2 * np.pi / 3.2)                                 # two passes of a 1.6 m mower, there and back
stripes = np.tanh(lane * 3.0) * (0.55 + 0.45 * step(-1, 1, noise(N, N, 1, 6)))
dry = step(0.45, 2.6, noise(N, N, 2, 18, 0.7) + 0.35 * noise(N, N, 30, 200, 0.5))
clover = step(0.55, 2.5, noise(N, N, 3, 26, 0.7) + 0.3 * noise(N, N, 60, 260, 0.4))
fine = noise(N, N, 20, 300, 0.7)
save(0.040 * stripes + 0.17 * dry - 0.12 * clover + 0.030 * fine + 0.035 * noise(N, N, 1, 6), 'Lawn_Wear.png')

H, W = 256, 1024
v = (np.arange(H) + 0.5) / H * 2 - 1; u = np.arange(W) / W
U, V = np.meshgrid(u, v)
wander = 0.10 * np.sin(U * 2 * np.pi) + 0.06 * np.sin(U * 6 * np.pi + 1)
tread = 0.42 + 0.10 * noise(H, W, 2, 12, 0.5)
path = 1 - step(tread - 0.28, tread + 0.34, np.abs(V + wander) + 0.13 * noise(H, W, 20, 160, 0.4))
path = path * (1 - step(0.80, 0.98, np.abs(V))) * (0.82 + 0.18 * noise(H, W, 10, 120, 0.3).clip(-1, 1))
ring = []
for k in range(2):
    a = (np.arange(H) + 0.5) / H * 2 - 1; A, B = np.meshgrid(a, a); r = np.hypot(A, B)
    rag = 0.10 * noise(H, H, 2, 7, 0.5) + 0.08 * noise(H, H, 12, 90, 0.4)
    ring.append((1 - step(0.34, 0.74, r + rag)) * (1 - step(0.84, 0.98, r)) * (0.85 + 0.15 * noise(H, H, 8, 90, 0.3).clip(-1, 1)))
low = np.zeros((H, W)); low[:, :H] = ring[0]; low[:, H:2 * H] = ring[1]
save(np.concatenate([path, low]) * 0.5, 'Lawn_Path.png')
