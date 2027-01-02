"""The sunflowers' picture (B1984: leaves, petals and seed heads were each one flat color): town_sunflower_diff.png, 1024 x 512.
Left half a leaf from its stalk (bottom) to its tip (top), then a strip of petals (root at the bottom), then a seed head over
a strip of stem. _sunflower_rows() in build_town_art.py lays its leaves, petals and heads on it. Drawn here from nothing;
each part's average is the flat color it had before.
python3 -I Tools/world/make_sunflower_sheet.py   (run from unity/)"""
import numpy as np
from PIL import Image

OUT = "Assets/World/Art/Textures/Town/town_sunflower_diff.png"
rng = np.random.default_rng(1984)


def noise(h, w, cells, tall=1.0):
    g = rng.normal(size=(max(2, int(cells * tall)) + 1, cells + 1)).astype(np.float32)
    return np.asarray(Image.fromarray(g).resize((w, h), Image.BICUBIC))


def lay(tone, mean):
    """A gray relief around 1 and its hue shifts, brought to the wanted average."""
    m = np.array(mean) * 255
    for _ in range(5):
        tone = np.clip(tone * (m / tone.reshape(-1, 3).mean(0)), 2, 252)
    return tone


# the leaf: a pale midrib, side veins that leave it low and run up to the rim, small cells between them, dull blotches
H, W = 512, 512
y, x = np.mgrid[:H, :W]
v, u = 1 - (y + 0.5) / H, (x + 0.5) / W * 2 - 1                                # v from stalk to tip, u across
au = np.abs(u)
wob = 0.012 * noise(H, W, 9)
mid = np.exp(-((u + wob) / (0.030 * (1.15 - v))) ** 2)
side = np.zeros((H, W))
for s in (-1, 1):
    for k in range(8):
        v0 = 0.015 + 0.112 * k + (0.03 if s > 0 else 0) + rng.uniform(-0.01, 0.01)
        rise = 0.62 - 0.03 * k if k else 0.85                                  # the lowest pair runs steeply, as a heart leaf's does
        line = v0 + rise * au ** 1.18 * (0.55 if k else 0.75)
        wd = 0.0085 * (1.25 - au)
        side = np.maximum(side, np.exp(-((v - line + wob * 0.6) / wd) ** 2) * (u * s > 0) * np.clip(1.15 - au * 0.7, 0, 1))
net = np.abs(noise(H, W, 46)) + 0.7 * np.abs(noise(H, W, 90))
net = np.exp(-(net / 0.22) ** 2)                                               # the fine net: thin pale lines round raised cells
puff = 1 - 0.16 * np.exp(-(1 - side) * 3.0)                                    # the blade bulges up between its veins
tone = 1 + 0.07 * noise(H, W, 5) + 0.05 * noise(H, W, 17) + 0.05 * noise(H, W, 120) - 0.03 * net
tone = (tone * puff)[..., None] * np.array([84, 117, 51.0])
pale = np.array([150, 170, 96.0])
k = np.clip(0.75 * mid + 0.5 * side * (1 - mid) + 0.06 * net, 0, 1)[..., None]
leaf = tone * (1 - k) + pale * k
old = np.clip((au - 0.86 + 0.07 * noise(H, W, 12)) * 7, 0, 1) * 0.55 + np.clip(noise(H, W, 15) - 1.9, 0, 1) * 0.8     # yellowed rim, a few rust spots
leaf = leaf * (1 - old[..., None]) + np.array([142, 126, 58.0]) * old[..., None]
leaf = lay(leaf, (0.33, 0.46, 0.20))

# petals: fine ribs from root to tip, orange at the root, each of four strips a little different
H, W = 512, 256
y, x = np.mgrid[:H, :W]
v, u = 1 - (y + 0.5) / H, (x + 0.5) / 64 % 1 * 2 - 1
strip = (x // 64)
ribs = np.sin((u * 1.0 + 0.05 * noise(H, W, 8, 2)) * 3.1416 * 4.5) * 0.06 + np.repeat(noise(1, W, 90), H, 0)[:H] * 0.045
tone = 1 + ribs + 0.05 * noise(H, W, 6, 2) - 0.13 * np.exp(-(u / 0.10) ** 2) * (1 - v * 0.6) + np.array([0, -0.06, 0.04, -0.02])[strip]
pet = tone[..., None] * np.array([240, 182, 22.0])
root = np.clip(1 - v * 2.3, 0, 1)[..., None] ** 1.4
pet = pet * (1 - root * 0.75) + np.array([196, 104, 14.0]) * root * 0.75
pet = lay(pet, (0.93, 0.70, 0.08))

# the seed head: florets on the golden angle, open and brown outside, closed and greenish yellow in the middle
S = 256
ss = 3
n = S * ss
head = np.zeros((n, n, 3)) + np.array([30, 18, 8.0])
y, x = np.mgrid[:n, :n]
for k in range(1150, -1, -1):
    r = np.sqrt((k + 0.5) / 1150) * 0.485
    a = k * 2.39996
    cx, cy = (0.5 + r * np.cos(a)) * n, (0.5 + r * np.sin(a)) * n
    f = r / 0.485
    sz = (0.0135 if f > 0.45 else 0.0105 + 0.004 * f) * n
    i0, j0 = int(cy - sz * 1.5), int(cx - sz * 1.5)
    i1, j1 = min(n, i0 + int(sz * 3) + 2), min(n, j0 + int(sz * 3) + 2)
    i0, j0 = max(0, i0), max(0, j0)
    yy, xx = y[i0:i1, j0:j1] - cy, x[i0:i1, j0:j1] - cx
    along, over = xx * np.cos(a) + yy * np.sin(a), -xx * np.sin(a) + yy * np.cos(a)
    m = np.clip(1.25 - np.hypot(along / 1.15, over) / sz, 0, 1)
    c = np.array([112, 88, 34.0]) * max(0, 1 - f / 0.42) + np.array([74, 42, 16.0]) * min(1, f / 0.42)
    if 0.42 < f < 0.66:
        c = c * 0.8 + np.array([150, 98, 26.0]) * 0.2 * (1 + rng.random())     # the ring now in bloom, dusted with pollen
    c = c * rng.uniform(0.75, 1.3)
    top = np.clip(1.5 - 1.1 * np.hypot(along - sz * 0.25, over) / sz, 0.35, 1.5)
    head[i0:i1, j0:j1] = head[i0:i1, j0:j1] * (1 - m[..., None]) + (c * top[..., None]) * m[..., None]
head = np.asarray(Image.fromarray(head.clip(0, 255).astype(np.uint8)).resize((S, S), Image.LANCZOS), float)
head = lay(head, (0.265, 0.17, 0.062))

# the stem: ridged and bristly, paler than the leaves
y, x = np.mgrid[:S, :S]
tone = 1 + 0.10 * np.sin(x / S * 6.2832 * 7 + 0.5 * noise(S, S, 5)) + 0.07 * noise(S, S, 60, 0.15) + 0.06 * noise(S, S, 120)
tone += 0.35 * (rng.random((S, S)) > 0.985)
stem = lay(tone[..., None] * np.array([100, 132, 62.0]), (0.36, 0.47, 0.23))

sheet = np.zeros((512, 1024, 3))
sheet[:, :512], sheet[:, 512:768], sheet[:256, 768:], sheet[256:, 768:] = leaf, pet, head, stem
Image.fromarray(np.rint(sheet).astype(np.uint8)).save(OUT, optimize=True)
print("sunflower sheet written")
