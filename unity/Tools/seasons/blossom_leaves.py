"""Spring leaves with real blossom (B437, B1984).

  python3 -I blossom_leaves.py <unity/Assets> [blossom]      (blossom: only the trees in full flower; the other sheet needs spray_shade.py after it)

Writes Rider/Resources/Seasons/leaf_spring_atlas.png (every near broadleaf tree in spring: fresh leaves, a few flower
clusters) and leaf_blossom_atlas.png (the trees in full flower). Both start from the game's leaf picture
(Ranch/Art/Textures/foliage_leaf_atlas.png, four sprays of 12 cm leaves), so run it again whenever that changes, then
Tools/world/bake_far_trees.py. The first spring picture kept the old large leaves, and its blossom was noise dots cut
through the leaves. Now each flower is drawn: five petals, a shaded middle, in clusters on the twigs.
"""
import math, os, sys
import numpy as np
from PIL import Image, ImageDraw, ImageFilter

A = sys.argv[1]
OUT = os.path.join(A, 'Rider', 'Resources', 'Seasons')
SS = 3                                              # drawn three times as large, then scaled down


def spring_green(a):
    """Young leaves: lighter than summer's and less saturated (they drew neon green in build 3756, season-horse-spring)."""
    lum = (a[..., :3] * np.array([0.30, 0.59, 0.11])).sum(-1, keepdims=True)
    return np.clip((lum + (a[..., :3] - lum) * 0.82) * np.array([1.10, 1.09, 1.02]), 0, 1)


def flowers(size, solid, clusters, spread, rng):
    """A clear sheet with flower clusters standing on the leaves of each spray."""
    H, W = solid.shape
    sheet = Image.new('RGBA', (W * SS, H * SS), (0, 0, 0, 0))
    d = ImageDraw.Draw(sheet)
    for ty in range(2):
        for tx in range(2):
            y0, x0 = ty * H // 2, tx * W // 2
            ys, xs = np.nonzero(solid[y0 + 30:y0 + H // 2 - 30, x0 + 30:x0 + W // 2 - 30])
            for _ in range(clusters):
                k = rng.integers(len(ys))
                cy, cx = ys[k] + y0 + 30, xs[k] + x0 + 30
                pink = rng.uniform(0, 1) ** 1.6
                for _ in range(rng.integers(5, 11)):
                    a, r = rng.uniform(0, 2 * math.pi), spread * math.sqrt(rng.uniform(0, 1))
                    x, y, q = (cx + math.cos(a) * r) * SS, (cy + math.sin(a) * r * 0.8) * SS, size * rng.uniform(0.75, 1.15) * SS
                    shade = rng.uniform(0.80, 1.0)
                    turn, squash = rng.uniform(0, 2 * math.pi), rng.uniform(0.6, 1.0)
                    for p in range(5):
                        t = turn + p * 2 * math.pi / 5
                        px, py = x + math.cos(t) * q * 0.55, y + math.sin(t) * q * 0.55 * squash
                        s = shade * rng.uniform(0.93, 1.03)
                        col = tuple(int(min(255, 255 * s * c)) for c in (0.97, 0.95 - 0.15 * pink, 0.965 - 0.06 * pink))
                        d.ellipse([px - q * 0.46, py - q * 0.46 * squash, px + q * 0.46, py + q * 0.46 * squash], fill=col + (255,))
                    d.ellipse([x - q * 0.2, y - q * 0.2, x + q * 0.2, y + q * 0.2], fill=(196, 150, 110, 255))
    return sheet


def make(name, clusters, spread, size, seed):
    leaf = np.asarray(Image.open(os.path.join(A, 'Ranch/Art/Textures/foliage_leaf_atlas.png')).convert('RGBA'), np.float32) / 255
    solid = leaf[..., 3] > 0.5
    rgb = spring_green(leaf)
    green = rgb[solid].mean(0)
    sheet = flowers(size, solid, clusters, spread, np.random.default_rng(seed))
    small = np.asarray(sheet.resize((leaf.shape[1], leaf.shape[0]), Image.LANCZOS).convert('RGBA'), np.float32) / 255
    under = np.asarray(Image.fromarray((small[..., 3] * 255).astype(np.uint8)).filter(ImageFilter.GaussianBlur(3)), np.float32)[..., None] / 255
    f = small[..., 3:]
    col = small[..., :3]
    a = np.empty_like(leaf)
    a[..., :3] = rgb * (1 - 0.35 * under) * (1 - f) + col * f                 # a soft shade on the leaves under each cluster
    a[..., 3] = np.maximum(leaf[..., 3], f[..., 0])
    clear = a[..., 3] < 0.5
    share = float((f[..., 0] > 0.5).sum() / (~clear).sum())
    mean = a[~clear, :3].mean(0)
    a[clear, :3] = mean                                                        # clear pixels keep the spray's mean color (far mips)
    Image.fromarray((np.clip(a, 0, 1) * 255).round().astype(np.uint8), 'RGBA').save(os.path.join(OUT, name), optimize=True)
    print(name, 'flowers %.2f' % share, 'mean', (mean * 255).round(), 'leaves', (green * 255).round())


if 'blossom' not in sys.argv[2:]:
    make('leaf_spring_atlas.png', 7, 15, 6.0, 51)
make('leaf_blossom_atlas.png', 120, 22, 6.5, 52)           # 62 before: a tree in full flower drew half green, and brown from far off (build 3769, season-overlook-spring)
