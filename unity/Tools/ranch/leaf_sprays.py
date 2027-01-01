"""Leaf sprays for the crowns of the leafy trees (B1984): Ranch/Art/Textures/foliage_leaf_atlas.png.

A card is about 1.7 m across, so the old sheet's leaves (62 pixels of 512) were 20 cm long, every card had a dark star of
twigs at its middle, and leaves were cut off in a blur at the card's rim (build 3756, world-ridge-lookout). These are
boughs: one stem that runs across the card, side twigs in pairs, and leaves of about 12 cm along them, all inside the
card. The average color and the share of the card the leaves cover stay close to what they were.
Run from unity/:  python3 -I Tools/ranch/leaf_sprays.py
then Tools/style/leafy_cards.py and the leaf part of Tools/seasons/make_season_trees.py, which read this sheet.
"""
import math
import random

import numpy as np
from PIL import Image, ImageDraw
from scipy import ndimage

TEX = "Assets/Ranch/Art/Textures/"
SIZE, UP = 512, 2                     # drawn at twice the size, then halved
MEAN = np.array([75., 104., 37.])     # the old sheet's leaves, blue sheen taken out
rng = random.Random(7)


def cut_leaves():
    """The single leaves of the Poly Haven sheet (as derive_art.cut_leaves), sheen calmed."""
    sheet = np.asarray(Image.open(TEX + "tree01_leaves_diff.jpg").convert("RGB")).astype(np.float32)
    lab, _ = ndimage.label(ndimage.binary_opening(sheet.max(-1) > 26, iterations=2))
    out = []
    for i, sl in enumerate(ndimage.find_objects(lab)):
        h, w = sl[0].stop - sl[0].start, sl[1].stop - sl[1].start
        if h < 120 or w < 40:
            continue
        m = ndimage.binary_erosion(ndimage.binary_fill_holes(lab[sl] == i + 1), iterations=2)
        rgb = sheet[sl].copy()
        rgb[..., 2] = np.minimum(rgb[..., 2], 0.55 * rgb[..., 1])
        out.append((rgb / rgb[m].mean(0), ndimage.gaussian_filter(m.astype(np.float32), 1.0)))
    return out


LEAVES = cut_leaves()


def leaf(color, length, turn, narrow):
    rel, al = rng.choice(LEAVES)
    k = 0.75                                                    # part of the photo's own veins and mottling
    rgb = np.clip((1 - k + k * rel) * color, 0, 255)
    im = Image.fromarray(np.dstack([rgb, al * 255]).astype(np.uint8), "RGBA")
    w = max(5, int(im.width * length / im.height * narrow))     # a leaf seen partly from its side is narrower
    return im.resize((w, int(length)), Image.LANCZOS).rotate(turn, expand=True, resample=Image.BICUBIC)


def spray(count, length, tone):
    S = SIZE * UP
    im = Image.new("RGBA", (S, S), (0, 0, 0, 0))
    d = ImageDraw.Draw(im)
    c = S / 2
    at = []                                                     # points that carry leaves: x, y, heading

    def twig(x, y, a, n, step, width, depth):
        for s in range(n):
            a += rng.uniform(-0.16, 0.16)
            nx, ny = x + math.cos(a) * step, y + math.sin(a) * step
            if math.hypot(nx - c, ny - c) > S * 0.425:
                return
            d.line((x, y, nx, ny), fill=(82, 68, 46, 255), width=max(2, int(width * (1 - s / n * 0.6))))
            x, y = nx, ny
            if depth or s > 1:
                at.append((x, y, a))
            if depth < 2 and s % 2 == depth % 2:
                for side in (-1, 1):
                    twig(x, y, a + side * rng.uniform(0.55, 1.0), max(2, int((n - s * 0.55) * 0.62)), step * 0.86, width * 0.55, depth + 1)

    a0 = rng.uniform(0, math.tau)
    twig(c - math.cos(a0) * S * 0.38, c - math.sin(a0) * S * 0.38, a0, 11, S * 0.072, 5 * UP, 0)
    for i in range(count):
        x, y, a = rng.choice(at)
        deep = i / count                                        # later leaves lie on top, in more light
        shade = 0.60 + 0.52 * deep + rng.uniform(-0.08, 0.08)
        warm = rng.uniform(-1, 1)
        color = np.array(tone) * shade * np.array([1 + 0.13 * warm, 1 + 0.03 * warm, 1 - 0.1 * warm])
        L = length * UP * rng.uniform(0.7, 1.2)
        h = a + rng.choice((-1, 1)) * rng.uniform(0.25, 1.15)
        lf = leaf(color, L, -math.degrees(h) - 90 + rng.uniform(-14, 14), rng.uniform(0.6, 1.0))
        ox, oy = x + math.cos(h) * L * 0.5, y + math.sin(h) * L * 0.5
        if math.hypot(ox - c, oy - c) + L * 0.5 > S * 0.49:
            continue                                            # never cut a leaf at the card's rim
        im.alpha_composite(lf, (int(ox - lf.width / 2), int(oy - lf.height / 2)))
    return im.resize((SIZE, SIZE), Image.LANCZOS)


tones = ((86, 128, 48), (76, 118, 44), (98, 136, 52), (72, 110, 46))
sheet = np.zeros((SIZE * 2, SIZE * 2, 4), np.float32)
for i, tone in enumerate(tones):
    y, x = divmod(i, 2)
    sheet[y * SIZE:(y + 1) * SIZE, x * SIZE:(x + 1) * SIZE] = np.asarray(spray(620, 37, tone), np.float32)
solid = sheet[..., 3] > 97
sheet[..., :3] *= MEAN / sheet[solid][:, :3].mean(0)
# color under the clear parts: that of the nearest leaf, so smaller copies get no dark or blue rim
clear = sheet[..., 3] < 60
near = ndimage.distance_transform_edt(clear, return_distances=False, return_indices=True)
sheet[clear, :3] = sheet[near[0][clear], near[1][clear], :3]
Image.fromarray(np.clip(sheet + 0.5, 0, 255).astype(np.uint8), "RGBA").save(TEX + "foliage_leaf_atlas.png", optimize=True)
print("leaf sprays: cover", [round(float(solid[y:y + SIZE, x:x + SIZE].mean()), 2) for y in (0, SIZE) for x in (0, SIZE)],
      "mean", sheet[solid][:, :3].mean(0).round())
