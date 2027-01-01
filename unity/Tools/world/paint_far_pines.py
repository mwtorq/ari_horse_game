"""Far pines in the color of the pines up close (B1984, build 3748).

The far-tree pictures are rendered from the tree models, so the game lights a picture that already holds the render's
own shade: the two pine pictures came out near black and gray (mean 22, 30, 21 against 33, 59, 30 for the needles
themselves), and the picture of a pine from above was one dark blot. A pine forest seen from a ridge is made almost
wholly of these pictures, so it read as a near-black slab with a few green pines (the full models) standing in it.

This repaints the pine tiles of world_impostor_atlas.png in place:
  - side views keep their shape and their own light and dark, mapped onto the needles' greens, lighter toward the sun
    side and the tip;
  - views from above are drawn again: rings of boughs around the leader, the low outer boughs dark, the high inner
    ones lighter, a lit side and a shaded side, and open gaps between the outer boughs, so the ground shows between
    the trees of a forest.

build_world_art.py runs it after rendering. By hand, from unity/:
    python3 -I Tools/world/paint_far_pines.py Assets/World/Art/Textures/world_impostor_atlas.png
Then the bright look's copy: python3 -I Tools/style/paint_far_trees.py Assets/World/Art/Textures Assets/Style/Resources/Style/Tex --far-only
Running it twice changes the side views very little and the top views not at all.
The spring, fall and winter copies (Assets/Rider/Resources/Seasons/world_impostor_<season>_atlas.png, made by
Tools/seasons/make_season_trees.py) hold the same four pine tiles unchanged: rerun that script, or copy the tiles across.
"""
import math
import random
import sys

import numpy as np
from PIL import Image, ImageDraw, ImageFilter

COLS, ROWS = 4, 2                      # as in build_world_art.py: side views in the top half, views from above below
PINES = (5, 6)                         # PineA, PineB in its KINDS list
# The needles' own greens (world_needle_atlas.png: 10th percentile, mean, 90th percentile), from deep shade to lit tips.
RAMP = np.array([(12, 24, 13), (20, 38, 20), (30, 55, 28), (44, 72, 36), (62, 92, 46)], np.float32)
FILL = (26, 47, 25)                    # the color clear texels carry, so small mip levels show no dark fringe


def ramp(t):
    """0..1 onto the needle greens, smoothly."""
    x = np.clip(t, 0, 1) * (len(RAMP) - 1)
    i = np.minimum(x.astype(int), len(RAMP) - 2)
    f = (x - i)[..., None]
    return RAMP[i] * (1 - f) + RAMP[i + 1] * f


def side(tile):
    """The rendered side view, its own light and dark kept by rank and mapped onto the needle greens."""
    a = np.asarray(tile, np.float32)
    rgb, al = a[..., :3], a[..., 3]
    lum = np.asarray(Image.fromarray(np.uint8(rgb @ np.array([0.299, 0.587, 0.114], np.float32))).filter(ImageFilter.GaussianBlur(1.2)), np.float32)
    m = al > 128
    if not m.any():
        return tile
    order = np.argsort(lum[m], kind="stable")
    rank = np.empty(order.size, np.float32)
    rank[order] = np.linspace(0, 1, order.size, dtype=np.float32)
    t = np.zeros(lum.shape, np.float32)
    t[m] = rank
    n = a.shape[0]
    yy, xx = np.mgrid[0:n, 0:n].astype(np.float32) / n
    # sun from the upper left, as the leafy pictures have it; the thin top of a pine catches more sky than its skirts
    t = 0.10 + 0.62 * t + 0.16 * (0.62 - xx) + 0.16 * (0.75 - yy)
    out = ramp(t)
    out[~m] = FILL
    return Image.fromarray(np.dstack([out, al[..., None]]).astype(np.uint8), "RGBA")


def bough(d, cx, cy, ang, length, width, dark, light, sun):
    """One bough seen from above: a pointed spray with a saw edge, its sunward half lighter."""
    ca, sa = math.cos(ang), math.sin(ang)
    k = 12
    left, right, mid = [], [], []
    for i in range(k + 1):
        t = i / k
        w = width * math.sin(math.pi * min(1.0, 0.12 + t * 0.95)) ** 0.7 * (1.0 - 0.35 * t)
        w *= 1.0 if i % 2 == 0 else 0.66                         # twig tips along the edge
        px, py = cx + ca * t * length, cy + sa * t * length
        left.append((px - sa * w, py + ca * w))
        right.append((px + sa * w, py - ca * w))
        mid.append((px, py))
    d.polygon(left + right[::-1], fill=dark)
    # which half faces the sun
    lit_left = (-sa * sun[0] + ca * sun[1]) > 0
    d.polygon((left if lit_left else right) + mid[::-1], fill=light)


def top(n, seed):
    """A pine from straight above, drawn from scratch."""
    S = 3
    T = n * S
    im = Image.new("RGBA", (T, T), FILL + (0,))
    d = ImageDraw.Draw(im)
    r = random.Random(seed)
    cx = cy = T / 2
    R = T * 0.47
    sun = (-0.80, -0.60)                                          # toward the upper left of the tile
    tones = [tuple(int(v) for v in c) for c in ramp(np.array([0.10, 0.24, 0.40, 0.55, 0.70, 0.86, 1.0], np.float32))]
    # the shaded heart of the tree under the boughs: no see-through in the middle, open between the outer boughs
    d.ellipse([cx - R * 0.60, cy - R * 0.60, cx + R * 0.60, cy + R * 0.60], fill=tones[0] + (255,))
    rings = [(1.00, 14, 0.200, 1), (0.80, 12, 0.185, 2), (0.60, 10, 0.160, 3), (0.42, 8, 0.130, 4), (0.24, 6, 0.090, 5)]
    for reach, count, width, tone in rings:                      # low outer boughs first, higher ones over them
        turn = r.uniform(0, math.tau)
        for i in range(count):
            ang = turn + (i + r.uniform(-0.22, 0.22)) * math.tau / count
            ln = R * reach * r.uniform(0.86, 1.0)
            # a bough on the sunward side of the tree is lit along its whole length, one behind the leader less so
            face = 0.5 + 0.5 * (math.cos(ang) * sun[0] + math.sin(ang) * sun[1])
            shift = 1 if face > 0.62 else (-1 if face < 0.30 else 0)
            dk = tones[max(0, min(6, tone - 1 + shift))]
            lt = tones[max(0, min(6, tone + 1 + shift))]
            bough(d, cx, cy, ang, ln, R * width, dk + (255,), lt + (255,), sun)
    d.ellipse([cx - R * 0.05, cy - R * 0.05, cx + R * 0.05, cy + R * 0.05], fill=tones[6] + (255,))      # the leader
    im = im.resize((n, n), Image.LANCZOS)
    a = np.asarray(im, np.float32).copy()
    # fine grain, so the boughs are needles and not flat paint (the same grain on every run)
    g = np.random.default_rng(seed).normal(0, 1, (n, n)).astype(np.float32)
    g = np.asarray(Image.fromarray(np.uint8(np.clip(g * 40 + 128, 0, 255))).filter(ImageFilter.GaussianBlur(0.8)), np.float32) - 128
    a[..., :3] = np.clip(a[..., :3] * (1 + g[..., None] / 260.0), 0, 255)
    m = a[..., 3] > 128
    a[..., 3] = np.where(m, 255, 0)
    a[~m, :3] = FILL
    return Image.fromarray(a.astype(np.uint8), "RGBA")


def paint(path):
    atlas = Image.open(path).convert("RGBA")
    n = atlas.size[0] // COLS
    for k, i in enumerate(PINES):
        c, r_ = i % COLS, i // COLS
        box = (c * n, r_ * n, (c + 1) * n, (r_ + 1) * n)
        atlas.paste(side(atlas.crop(box)), box)
        atlas.paste(top(n, 31 + k), (c * n, (ROWS + r_) * n))
    atlas.save(path)
    print("far pines painted ->", path)


if __name__ == "__main__":
    paint(sys.argv[1])
