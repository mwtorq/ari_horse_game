"""Winter branches for the crowns of the leafy trees, in both looks (B1984): Seasons/leaf_winter_atlas.png and its copy in
Style/Tex. Each card is one bough, like the leaf sprays of Tools/ranch/leaf_sprays.py that it stands in for from fall to
spring: a single stem that comes in at the card's rim, side twigs, and fine tips, with a little snow lying along the tops.
(The sheet before it had a dozen thick loose stems to a card, hanging from nothing.)
Run from unity/:  python3 -I Tools/seasons/bare_twigs.py
"""
import math
import random

import numpy as np
from PIL import Image, ImageDraw, ImageFilter
from scipy import ndimage

OUT = ("Assets/Rider/Resources/Seasons/leaf_winter_atlas.png", "Assets/Style/Resources/Style/Tex/leaf_winter_atlas.png")
SIZE, UP = 512, 4
S = SIZE * UP
BARK = ((92, 80, 70), (78, 68, 60), (104, 92, 80), (70, 61, 55))


def bough(seed):
    rng = random.Random(seed)
    im = Image.new("RGBA", (S, S), (0, 0, 0, 0))
    d = ImageDraw.Draw(im)
    c = S / 2
    lines, tips = [], []
    near = {}                                                      # how much twig already lies in each bit of the card
    G = 20 * UP

    def twig(x, y, a, n, step, w, depth):
        color = np.array(rng.choice(BARK)) * rng.uniform(0.9, 1.1)
        for s in range(n):
            a += rng.uniform(-0.2, 0.2)
            nx, ny = x + math.cos(a) * step, y + math.sin(a) * step
            if math.hypot(nx - c, ny - c) > S * 0.475:
                return
            w1 = max(1.35 * UP, w * (1 - 0.11 * (1 if depth == 0 else 1.6)))
            k = (int(nx // G), int(ny // G))
            if depth > 1 and near.get(k, 0) >= 2:
                break
            near[k] = near.get(k, 0) + 1
            lines.append((x, y, nx, ny, w, w1, tuple(int(v) for v in color)))
            x, y, w = nx, ny, w1
            if depth < 3 and (s % 2 == 1 or depth == 2):
                sides = (-1, 1) if rng.random() < 0.75 - 0.25 * depth else (rng.choice((-1, 1)),)
                for side in sides:
                    left = n - s
                    twig(x, y, a + side * rng.uniform(0.45, 0.95), max(2, int(left * (0.72 if depth < 2 else 0.6)) + 1), step * 0.84, w * 0.62, depth + 1)
        tips.append((x, y, a))

    a0 = {0: 1.9, 1: 3.2, 2: -2.2, 3: -0.6}[seed % 4]
    twig(c - math.cos(a0) * S * 0.44, c - math.sin(a0) * S * 0.44, a0, 11, S * 0.078, 5.0 * UP, 0)
    for x, y, nx, ny, w, w1, color in lines:
        k = max(2, int(math.hypot(nx - x, ny - y) / (1.2 * UP)))
        for i in range(k + 1):
            t = i / k
            r = (w + (w1 - w) * t) / 2
            px, py = x + (nx - x) * t, y + (ny - y) * t
            d.ellipse((px - r, py - r, px + r, py + r), fill=color + (255,))
            d.ellipse((px - r * 0.9, py - r * 0.95, px + r * 0.35, py + r * 0.1), fill=tuple(int(v * 1.22) for v in color) + (255,))   # the lit upper side
    for x, y, nx, ny, w, w1, color in lines:                          # snow on what lies nearly flat
        flat = abs(nx - x) / (math.hypot(nx - x, ny - y) + 1e-6)
        if flat > 0.72 and rng.random() < 0.55:
            a, b = rng.uniform(0, 0.35), rng.uniform(0.6, 1.0)
            k = max(2, int((b - a) * math.hypot(nx - x, ny - y) / (1.5 * UP)))
            for i in range(k + 1):
                t = a + (b - a) * i / k
                r = max(0.9 * UP, w * 0.42) * math.sin(math.pi * (0.12 + 0.76 * i / k)) ** 0.5
                px, py = x + (nx - x) * t, y + (ny - y) * t - w * 0.42
                d.ellipse((px - r, py - r * 0.8, px + r, py + r * 0.7), fill=(226, 231, 238, 255))
    for x, y, a in rng.sample(tips, min(7, len(tips))):               # a few leaves that never fell
        L = rng.uniform(13, 20) * UP
        h = math.pi / 2 + rng.uniform(-0.5, 0.5)
        u, v = math.cos(h), math.sin(h)
        q = L * 0.2
        d.polygon([(x, y), (x + u * L * 0.4 - v * q, y + v * L * 0.4 + u * q), (x + u * L, y + v * L), (x + u * L * 0.45 + v * q * 0.8, y + v * L * 0.45 - u * q * 0.8)],
                  fill=tuple(int(c0 * rng.uniform(0.85, 1.1)) for c0 in (124, 88, 54)) + (255,))
    return im.resize((SIZE, SIZE), Image.LANCZOS)


sheet = np.zeros((SIZE * 2, SIZE * 2, 4), np.float32)
for i in range(4):
    y, x = divmod(i, 2)
    sheet[y * SIZE:(y + 1) * SIZE, x * SIZE:(x + 1) * SIZE] = np.asarray(bough(20 + i), np.float32)
solid = sheet[..., 3] > 110
clear = sheet[..., 3] < 90
near = ndimage.distance_transform_edt(clear, return_distances=False, return_indices=True)
sheet[clear, :3] = sheet[near[0][clear], near[1][clear], :3]
# A faint veil between the twigs, under the leaf shaders' cut-off (0.38), so nothing of it shows close up. In the picture's
# smaller copies it lifts the thin twigs over the cut-off: without it a crown lost its branches some 60 m away and only the
# trunk was left (build 3765). Keep VEIL under 0.34, and keep "preserve coverage" off for this picture (RiderImportRules).
VEIL = 0.31
for y in (0, SIZE):
    for x in (0, SIZE):
        a = sheet[y:y + SIZE, x:x + SIZE, 3] / 255                # a view: the veil goes straight into the sheet
        by, wide = ndimage.gaussian_filter(a, 9), ndimage.gaussian_filter(a, 22)
        sheet[y:y + SIZE, x:x + SIZE, 3] = 255 * np.maximum(a, VEIL * np.clip(by / 0.09, 0, 1) ** 0.6 * np.clip(wide / 0.05, 0, 1))
im = Image.fromarray(np.clip(sheet + 0.5, 0, 255).astype(np.uint8), "RGBA")
for p in OUT:
    im.save(p, optimize=True)
print("bare twigs: cover", [round(float(solid[y:y + SIZE, x:x + SIZE].mean()), 3) for y in (0, SIZE) for x in (0, SIZE)], "mean", sheet[solid][:, :3].mean(0).round())
