"""The playground's surfaces, each a picture that repeats (B2136): wood chips, play sand, worn paint, scuffed plastic and
steel, and weathered timber.

    python3 -I unity/Tools/city/make_play_tiles.py <playground_sand diffuse, 1k, from polyhaven.com (CC0)>

Writes unity/Assets/CityLife/Art/Play_Tile_*.jpg. Chips: 1.67 m a side. Green, Red, Scuffed and Timber: the long way of a
tube or beam is down the picture (1 m), once round it is across.
"""
import math
import os
import sys
import numpy as np
from PIL import Image, ImageDraw, ImageFilter
from scipy.ndimage import gaussian_filter, map_coordinates

OUT = os.path.normpath(os.path.dirname(os.path.abspath(__file__)) + '/../../Assets/CityLife/Art')
rnd = np.random.default_rng(2136)
ss = lambda a, b, x: (lambda t: t * t * (3 - 2 * t))(np.clip((x - a) / (b - a), 0, 1))


def noise(n, size, oct=5, stretch=1.0):
    """Cloud noise that repeats, 0 to 1. size: blotches a side; stretch: longer down the picture."""
    out = np.zeros((n, n)); amp = 1.0; tot = 0
    for o in range(oct):
        cx, cy = max(1, int(size * 2 ** o)), max(1, int(size * 2 ** o / stretch))
        if cx > n // 2: break
        g = rnd.random((cy, cx)); y, x = np.mgrid[0:n, 0:n]
        out += amp * map_coordinates(g, [y / n * cy, x / n * cx], order=3, mode='grid-wrap'); tot += amp; amp *= 0.55
    out /= tot; lo, hi = np.percentile(out, [1, 99]); return np.clip((out - lo) / (hi - lo), 0, 1)


def save(name, a, q=90): Image.fromarray((np.clip(a, 0, 1) * 255 + 0.5).astype(np.uint8)).save(f'{OUT}/Play_Tile_{name}.jpg', quality=q, subsampling=0); print(name, a.reshape(-1, a.shape[-1]).mean(0).round(2))


# ------------------------------------------------------------------ wood chips: shreds and chunks thrown down in layers
N = 1024
col = np.empty((N, N, 3)); col[:] = (0.13, 0.095, 0.07); top = np.zeros((N, N))                       # the dark between them
TONES = np.array([(0.50, 0.37, 0.25), (0.43, 0.30, 0.19), (0.36, 0.25, 0.17), (0.55, 0.45, 0.34), (0.47, 0.42, 0.36), (0.30, 0.21, 0.15), (0.60, 0.48, 0.33)])
P = np.array([.20, .22, .18, .12, .14, .10, .04])
COUNT = 11000
for k in range(COUNT):
    L = rnd.gamma(4.0, 6.5) + 9; W = np.clip(L * rnd.uniform(0.13, 0.42), 3.5, 17); a = rnd.uniform(0, math.pi)      # px: 1.6 mm each, so chips 1.5 to 8 cm long
    cx, cy = rnd.uniform(0, N, 2); R = int(L / 2 + W) + 3
    y, x = np.mgrid[-R:R + 1, -R:R + 1]; u = (x * math.cos(a) + y * math.sin(a)) / (L / 2); v = (-x * math.sin(a) + y * math.cos(a)) / (W / 2)
    skew = rnd.uniform(-0.25, 0.25); jag = rnd.uniform(0, 6.28); e = np.maximum(np.abs(u + skew * v * W / L), np.abs(v) * (1 + 0.07 * np.sin(u * 3 + jag)) * (1 + 0.35 * np.clip(u * np.sign(skew), 0, 1)))
    al = np.clip((1 - e) * min(L, W) * 0.5 + 0.2, 0, 1)
    if al.max() <= 0: continue
    yy, xx = (int(cy) + y) % N, (int(cx) + x) % N; t = k / COUNT
    c = TONES[rnd.choice(7, p=P)] * rnd.uniform(0.82, 1.15) * (0.55 + 0.45 * t ** 0.6)
    fiber = 1 + 0.05 * np.sin(v * W * 1.5 + 1.2 * np.sin(u * 2 + jag)) + 0.08 * np.sin(v * W * 0.45 + jag) + 0.06 * rnd.standard_normal(v.shape); tilt = 1 + 0.16 * (v * math.cos(a + 0.8) + u * 0.35 * math.sin(a + 0.8))
    sh = np.clip((1 - np.maximum(np.abs(u) - 0.02, np.abs(v) * 0.86)) * 3 + 0.9, 0, 1)
    shade = np.roll(np.roll(al, 2, 0), 2, 1)                                                          # a thin dark line on the side away from the light
    col[yy, xx] *= (1 - 0.42 * shade * (1 - al))[..., None]
    col[yy, xx] = col[yy, xx] * (1 - al[..., None]) + (c * (fiber * tilt)[..., None]) * al[..., None]; top[yy, xx] = np.where(al > 0.5, 0.35 + 0.65 * t + 0.1 * v, top[yy, xx])
big = noise(N, 3, 4)
col = col * (0.90 + 0.18 * big)[..., None]; g = col.mean(-1, keepdims=True); col = g + (col - g) * 0.90
save('Chips', col, 88)
h = gaussian_filter(top, 0.9, mode='wrap') * 9; dx, dy = (np.roll(h, -1, 1) - np.roll(h, 1, 1)) / 2, (np.roll(h, -1, 0) - np.roll(h, 1, 0)) / 2
nn = np.dstack([-dx * 0.55, dy * 0.55, np.ones_like(h)]); nn /= np.linalg.norm(nn, axis=-1, keepdims=True); save('Chips_nor', nn * 0.5 + 0.5, 88)

# ------------------------------------------------------------------ sand: the photo, its color eased toward clean play sand
s = np.asarray(Image.open(sys.argv[1]).convert('RGB').resize((512, 512), Image.LANCZOS)).astype(float) / 255
m = s.mean((0, 1)); save('Sand', np.clip((s - m) * 1.1 + np.array([0.74, 0.67, 0.53]), 0, 1))

# ------------------------------------------------------------------ paint, plastic, steel and timber
n = 512


def paint(name, base, chip, rust=1.0):
    base = np.array(base); gray = base.mean()
    fade = noise(n, 3, 5); runs = noise(n, 22, 3, 14); c = base * (0.78 + 0.36 * fade)[..., None]
    c = c + (gray * 1.25 + 0.05 - c) * (0.10 + 0.22 * ss(0.55, 0.95, runs))[..., None]                       # chalked by the sun and rain
    # chips come in clusters, where hands and shoes rub, from a pinhead up; only the biggest have gone to rust (B2200: one size evenly all over read as polka dots)
    f = 0.5 * noise(n, 41, 4) + 0.5 * noise(n, 9, 5) + 0.16 * (ss(0.45, 0.9, noise(n, 3, 4)) - 0.55); chip -= 0.075
    b = ss(chip, chip + 0.03, f); r = ss(chip + 0.05, chip + 0.12, f)
    rim = ss(chip - 0.05, chip, f) * (1 - b); c = c * (1 - 0.25 * rim)[..., None]
    c = c * (1 - b[..., None]) + np.array([0.52, 0.50, 0.46]) * b[..., None]
    c = c * (1 - (r * rust)[..., None]) + (np.array([0.27, 0.175, 0.12]) * (0.8 + 0.5 * noise(n, 30, 3))[..., None]) * (r * rust)[..., None]
    drip = np.zeros((n, n)); src = r.copy()
    for k in range(1, 60): drip = np.maximum(drip, np.roll(src, k, 0) * (1 - k / 60))
    drip = gaussian_filter(drip, (2, 1), mode='wrap') * (0.4 + 0.6 * noise(n, 30, 2, 8)); c = c * (1 - 0.30 * drip[..., None]) + np.array([0.34, 0.20, 0.12]) * 0.30 * drip[..., None]
    save(name, c + 0.012 * rnd.standard_normal((n, n, 1)))


paint('Green', (0.14, 0.34, 0.22), 0.905)
paint('Red', (0.64, 0.17, 0.13), 0.885, 0.7)

# a gray that the material tints: cloudy, with fine scratches the long way and some dirt
g = 0.86 + 0.16 * (noise(n, 4, 5) - 0.5) - 0.12 * ss(0.6, 1, noise(n, 6, 5))
im = Image.new('L', (n * 2, n * 2), 128); d = ImageDraw.Draw(im)
for k in range(420):
    x, y, L, a = rnd.uniform(0, 2 * n), rnd.uniform(0, 2 * n), rnd.gamma(2, 45), rnd.normal(math.pi / 2, 0.20); t = int(128 + rnd.choice([-1, 1], p=[.45, .55]) * rnd.uniform(8, 46))
    for ox in (-2 * n, 0, 2 * n):
        for oy in (-2 * n, 0, 2 * n): d.line([(x + ox, y + oy), (x + ox + L * math.cos(a), y + oy + L * math.sin(a))], fill=t, width=1)
g = g + (np.asarray(im.resize((n, n), Image.LANCZOS)).astype(float) / 255 - 0.5) * 0.55
save('Scuffed', np.dstack([g, g * 0.995, g * 0.975]))

# landscape timbers: silvered softwood, long checks, some green at the foot of the grain
y, x = np.mgrid[0:n, 0:n] / n
wav = x + 0.012 * np.sin(2 * math.pi * y * 2) + 0.03 * (noise(n, 3, 3, 3) - 0.5); rings = 0.5 + 0.5 * np.sin(2 * math.pi * wav * 23 + 9 * noise(n, 4, 4, 7))
fib = noise(n, 90, 2, 30); c = np.array([0.50, 0.455, 0.395]) * (0.74 + 0.14 * rings + 0.26 * fib)[..., None]
warm = ss(0.5, 0.9, noise(n, 3, 4, 3))[..., None]; c = c * (1 - 0.35 * warm) + c * np.array([1.08, 0.90, 0.72]) * 0.35 * warm
crack = ss(0.80, 0.95, noise(n, 70, 2, 34)); c = c * (1 - 0.60 * gaussian_filter(crack, (1.2, 0.5), mode='wrap'))[..., None]
save('Timber', c)
