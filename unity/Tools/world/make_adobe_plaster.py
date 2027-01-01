"""Hand-troweled mud plaster for the adobe walls (B2057, Jan 1, 2027: the desert homes' walls read as smooth flat plaster).

Writes Assets/World/Art/Textures/Town/town_adobe_diff.jpg and town_adobe_nor.jpg (1024 px, seamless, one tile is 3 m,
the builder's UVS for t_earth and t_adobe_rose). Drawn here from noise, so it carries no license:
  - a slow lumpy undulation, the wall smoothed by hand, not by a float;
  - overlapping trowel swaths, each pressed flat with a small lip left along its outer edge;
  - hairline shrinkage cracks, some branching;
  - sand grit, small pits, and short bits of straw bound in the mud.
The color map is near white (the material's tint colors it) with the same mean as town_plaster_diff.jpg, so the walls
keep their color; the normal map is OpenGL style (green up), as Unity and the Poly Haven maps are.

Run:  python3 -I unity/Tools/world/make_adobe_plaster.py   (numpy and pillow; about 20 s)
"""
import math
import os

import numpy as np
from PIL import Image, ImageDraw

N = 1024
TILE_M = 3.0
PX = N / TILE_M                       # pixels per meter
HERE = os.path.dirname(os.path.abspath(__file__))
TEX = os.path.normpath(os.path.join(HERE, "..", "..", "Assets", "World", "Art", "Textures", "Town"))
rng = np.random.default_rng(2056)


def periodic_noise(kmin, kmax, power):
    """Seamless noise from whole-number frequencies only, so the tile wraps."""
    f = np.zeros((N, N), dtype=complex)
    for kx in range(-kmax, kmax + 1):
        for ky in range(-kmax, kmax + 1):
            k = math.hypot(kx, ky)
            if kmin <= k <= kmax:
                f[ky % N, kx % N] = rng.normal() * k ** -power * np.exp(2j * math.pi * rng.random())
    h = np.real(np.fft.ifft2(f))
    return (h - h.mean()) / (h.std() + 1e-9)


_FY = np.fft.fftfreq(N)[:, None]
_FX = np.fft.fftfreq(N)[None, :]


def blur(a, r):
    """Seamless Gaussian blur of radius r pixels, done in the frequency domain so it wraps."""
    g = np.exp(-2 * (math.pi * r) ** 2 * (_FX ** 2 + _FY ** 2))
    return np.real(np.fft.ifft2(np.fft.fft2(a) * g)).astype(np.float32)


yy, xx = np.mgrid[0:N, 0:N].astype(np.float32)
H = 1.6 * periodic_noise(2, 9, 1.2)                          # the slow undulation (about 0.3 to 1.5 m)
H += 0.35 * periodic_noise(9, 40, 1.0)                        # smaller lumps
tone = 0.6 * periodic_noise(2, 12, 1.0)                       # color mottling, darker and lighter patches

# trowel swaths: arcs pressed flat to their own level, later ones over earlier ones, with a lip on the outer edge
for s in range(170):
    R = rng.uniform(0.35, 0.95) * PX
    W = rng.uniform(0.14, 0.3) * PX
    L = rng.uniform(0.25, 0.65) * PX
    cx, cy = rng.uniform(0, N), rng.uniform(0, N)
    a0 = rng.uniform(0, 2 * math.pi)
    span = L / R
    # the arc's middle point is at the stroke, the circle's center R away from it
    ox, oy = cx - R * math.cos(a0 + span / 2), cy - R * math.sin(a0 + span / 2)
    half = int(R + W + 4)
    ix = (np.arange(int(ox) - half, int(ox) + half)) % N
    iy = (np.arange(int(oy) - half, int(oy) + half)) % N
    gx, gy = np.meshgrid(np.arange(int(ox) - half, int(ox) + half) - ox, np.arange(int(oy) - half, int(oy) + half) - oy)
    r = np.hypot(gx, gy)
    ang = (np.arctan2(gy, gx) - a0) % (2 * math.pi)
    inband = np.clip(1 - np.abs(r - R) / (W / 2), 0, 1)
    along = np.where(ang < span, np.minimum(ang, span - ang) / max(span * 0.18, 1e-3), 0)
    m = np.clip(np.minimum(inband * 3.0, 1) * np.clip(along, 0, 1), 0, 1)       # soft at the ends, firm across
    if m.max() <= 0:
        continue
    sub = H[np.ix_(iy, ix)]
    level = (sub * m).sum() / m.sum() + rng.normal(0, 0.12)
    press = m ** 1.5
    lip = np.exp(-((r - (R + W / 2)) / (W * 0.12)) ** 2) * np.clip(along, 0, 1) * 0.28
    new = sub * (1 - press) + level * press + lip
    H[np.ix_(iy, ix)] = new
    tone[np.ix_(iy, ix)] += 0.35 * press * rng.normal(0, 1) - 0.25 * lip          # each swath a touch its own shade

H = blur(H, 0.8)

# hairline cracks: random walks, some branching, drawn on a 3 x 3 canvas so they wrap
crack = Image.new("L", (3 * N, 3 * N), 0)
dr = ImageDraw.Draw(crack)


def walk(x, y, a, n, width, depth):
    pts = [(x, y)]
    for _ in range(n):
        a += rng.normal(0, 0.1) + (rng.normal(0, 0.7) if rng.random() < 0.06 else 0)   # mostly straight, with kinks
        x, y = x + 3.0 * math.cos(a), y + 3.0 * math.sin(a)
        pts.append((x, y))
        if depth < 2 and rng.random() < 0.012:
            walk(x, y, a + rng.choice([-1, 1]) * rng.uniform(0.6, 1.2), int(n * 0.4), max(1, width - 1), depth + 1)
    for ox_ in (0, N, 2 * N):
        for oy_ in (0, N, 2 * N):
            dr.line([(px + ox_, py + oy_) for px, py in pts], fill=255, width=width)


for c in range(16):
    walk(rng.uniform(0, N), rng.uniform(0, N), rng.uniform(0, 2 * math.pi), int(rng.uniform(20, 80)), int(rng.choice([1, 1, 2])), 0)
cr = np.asarray(crack, dtype=np.float32)[N:2 * N, N:2 * N] / 255.0
cr = np.maximum(cr, blur(cr, 0.7) * 0.8)
H -= 0.9 * cr

# grit, pits and straw
H += 0.06 * blur(rng.normal(0, 1, (N, N)).astype(np.float32), 0.6)
pits = np.zeros((N, N), np.float32)
for p in range(900):
    x, y, rr = int(rng.uniform(0, N)), int(rng.uniform(0, N)), rng.uniform(0.8, 2.6)
    k = int(rr) + 2
    gx, gy = np.meshgrid(np.arange(-k, k + 1), np.arange(-k, k + 1))
    d = np.clip(1 - np.hypot(gx, gy) / rr, 0, 1)
    pits[np.ix_((np.arange(-k, k + 1) + y) % N, (np.arange(-k, k + 1) + x) % N)] += d
H -= 0.5 * pits
straw = Image.new("L", (3 * N, 3 * N), 0)
ds = ImageDraw.Draw(straw)
for t in range(1700):
    x, y = rng.uniform(0, N), rng.uniform(0, N)
    a, ln = rng.uniform(0, math.pi), rng.uniform(5, 15)
    for ox_ in (0, N, 2 * N):
        for oy_ in (0, N, 2 * N):
            ds.line([(x + ox_, y + oy_), (x + ox_ + ln * math.cos(a), y + oy_ + ln * math.sin(a))], fill=int(rng.uniform(120, 255)), width=1)
st = np.asarray(straw, dtype=np.float32)[N:2 * N, N:2 * N] / 255.0
H += 0.18 * st

# normal map (OpenGL: x right, y up, z out)
strength = 2.2
dx = (np.roll(H, -1, 1) - np.roll(H, 1, 1)) / 2
dy = (np.roll(H, -1, 0) - np.roll(H, 1, 0)) / 2
nx, ny, nz = -dx * strength, dy * strength, np.ones_like(H)
ln_ = np.sqrt(nx ** 2 + ny ** 2 + nz ** 2)
nor = np.stack([nx / ln_, ny / ln_, nz / ln_], -1) * 0.5 + 0.5
Image.fromarray((nor * 255 + 0.5).clip(0, 255).astype(np.uint8)).save(os.path.join(TEX, "town_adobe_nor.jpg"), quality=92)

# color: near white, darker in cracks and pits and where the wall dips, straw a little gold
cav = H - blur(H, 6)
v = 1.0 + 0.035 * tone + 0.05 * np.clip(cav, -2, 2) - 0.11 * cr - 0.14 * np.clip(pits, 0, 1)
rgb = np.stack([v, v, v], -1)
rgb += st[..., None] * np.array([0.10, 0.04, -0.10])
ref = np.array([186.5, 177.1, 163.4])                          # town_plaster_diff.jpg's mean, so the tints stay right
rgb = rgb / rgb.reshape(-1, 3).mean(0) * ref
Image.fromarray(rgb.clip(0, 255).astype(np.uint8)).save(os.path.join(TEX, "town_adobe_diff.jpg"), quality=92)
print("wrote town_adobe_diff.jpg and town_adobe_nor.jpg to", TEX)
