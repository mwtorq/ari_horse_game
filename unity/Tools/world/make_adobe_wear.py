"""What wears on the desert homes' plaster (B2492): the mud bricks where it has fallen off, which were flat blocks with a dark line
around each, and the soft marks of rain: earth splashed up the foot of a wall and the runs under each roof spout, which were square
steps and pale rectangles. All from town_adobe_diff.jpg's own grain and noise. Writes town_adobe_bricks_diff.jpg and _nor.jpg (2 m to
the picture) and town_wallstain.png (see-through: lower half the splash, 3 m by 0.6 m; upper half four spout stains, 0.6 m by 1.2 m).
Run from unity/:  python3 -I Tools/world/make_adobe_wear.py
"""
import numpy as np
from PIL import Image

T = "Assets/World/Art/Textures/Town/"
N = 1024
rng = np.random.default_rng(2492)
fy, fx = np.meshgrid(np.fft.fftfreq(N) * N, np.fft.fftfreq(N) * N, indexing="ij")
mud = np.asarray(Image.open(T + "town_adobe_diff.jpg").convert("RGB"), np.float32).mean(2) / 255


def noise(ax, ay):
    v = np.fft.ifft2(np.fft.fft2(rng.standard_normal((N, N))) * np.exp(-0.5 * ((fx / ax) ** 2 + (fy / ay) ** 2))).real
    return v / v.std()


def soft(v, s):
    return np.fft.ifft2(np.fft.fft2(v) * np.exp(-0.5 * (2 * np.pi * s / N) ** 2 * (fx ** 2 + fy ** 2))).real


def step(a, b, v):
    t = np.clip((v - a) / (b - a), 0, 1)
    return t * t * (3 - 2 * t)


# ---- the bricks: 16 rows of five to 2 m, their corners washed round, set in mud
y, x = np.mgrid[0:N, 0:N].astype(np.float64)
x2, y2 = x + 3.2 * noise(12, 12) + 0.9 * noise(50, 50), y + 2.0 * noise(12, 12) + 0.6 * noise(50, 50)
rows, cols = 16, 5
r = np.floor(y2 / (N / rows)).astype(int) % rows
xs = x2 / (N / cols) + 0.5 * (r % 2) + rng.uniform(-0.08, 0.08, rows)[r]
c = np.floor(xs).astype(int) % cols
u, v = (xs - np.floor(xs) - 0.5) * 2, (y2 / (N / rows) - np.floor(y2 / (N / rows)) - 0.5) * 2
dx, dy = (1 - np.abs(u)) * 0.20, (1 - np.abs(v)) * 0.0625                 # meters in from the brick's ends and its top or foot
d = np.minimum(dx, dy) - 0.010 * np.exp(-(np.hypot(dx, dy) / 0.02) ** 2)
worn = rng.uniform(0, 1, (rows, cols))[r, c]
h = step(0.003, 0.020, d) * (0.72 + 0.28 * worn) + 0.07 * noise(30, 30) + 0.035 * noise(120, 120)
pits = step(1.9, 2.5, noise(95, 95)) * step(0.01, 0.02, d)
h -= 0.35 * pits
tone = rng.uniform(0.86, 1.10, (rows, cols))[r, c] * (1 + 0.035 * noise(5, 5)) * (1 + 0.55 * (mud - soft(mud, 24)) / mud.mean())
shade = 1 - 0.30 * np.clip(soft(h, 9) - h, 0, 1) - 0.16 * pits
warm = np.array([0.655, 0.500, 0.360])
joint = np.array([0.585, 0.455, 0.335])
k = step(0.004, 0.014, d)[..., None]
col = (joint * (1 - k) + warm * k) * (tone * shade)[..., None]
straw = step(2.5, 3.0, noise(26, 160))[..., None] * 0.35                    # bits of chopped straw in the mud
col = col * (1 - straw) + np.array([0.80, 0.68, 0.45]) * straw
Image.fromarray((np.clip(col, 0, 1) * 255).astype(np.uint8)).save(T + "town_adobe_bricks_diff.jpg", quality=90)
g = soft(h, 1.2)
gx, gy = (np.roll(g, -1, 1) - np.roll(g, 1, 1)) * 7, (np.roll(g, -1, 0) - np.roll(g, 1, 0)) * 7
n = np.stack([-gx, gy, np.ones_like(g)], 2)
n /= np.linalg.norm(n, axis=2, keepdims=True)
Image.fromarray(((n * 0.5 + 0.5) * 255).astype(np.uint8)).save(T + "town_adobe_bricks_nor.jpg", quality=92)

# ---- the stains
a = np.zeros((N, N))
up = (N - 1 - y) / (N / 2)                                                  # 0 at the wall's foot, 1 at the top of the splash
line = 0.34 + 0.10 * noise(4, 0.01) + 0.05 * noise(13, 0.01)
damp = 0.62 * (1 - step(-0.16, 0.20, up - line + 0.05 * noise(24, 24)))
flecks = step(0.9, 1.5, noise(150, 150) + 0.5 * noise(60, 60) - 2.4 * (up - 0.35)) * (1 - step(0.6, 0.93, up)) * 0.55
foot = up < 0.97
a[foot] = np.maximum(damp, flecks)[foot]
m2 = N // 4
for q in range(4):                                                          # a spout's run: wet under it, parting into streaks as it dries
    x0 = q * m2
    yy, xx = np.mgrid[0:N // 2, 0:m2]
    t, s = yy / (N / 2), (xx / m2 - 0.5) * 2
    lay = np.zeros_like(t)
    for j in range(9):
        cx, wd, ln, st = rng.normal(0, 0.16), rng.uniform(0.03, 0.11), rng.uniform(0.35, 0.95), rng.uniform(0.25, 0.6)
        if j == 0:
            cx, wd, ln, st = 0.0, 0.17, 0.97, 0.62
        wav = 0.03 * np.sin(t * rng.uniform(4, 9) + j)
        lay = np.maximum(lay, st * np.exp(-((s - cx - wav) / (wd * (1 + 0.7 * t))) ** 2) * (1 - step(ln * 0.45, ln, t)))
    grain = np.clip(0.9 + 0.16 * noise(60, 12)[:N // 2, x0:x0 + m2] + 0.10 * noise(90, 90)[:N // 2, x0:x0 + m2], 0, 1.3)
    a[:N // 2, x0:x0 + m2] = lay * grain * step(0, 0.03, t) * (1 - step(0.85, 0.97, np.abs(s))) * (1 - step(0.93, 0.98, t))
rgb = np.array([0.37, 0.265, 0.175]) * (1 + 0.06 * noise(40, 40) + 0.04 * noise(6, 6))[..., None]
Image.fromarray((np.clip(np.dstack([rgb, a]), 0, 1) * 255).astype(np.uint8)).save(T + "town_wallstain.png", optimize=True)
