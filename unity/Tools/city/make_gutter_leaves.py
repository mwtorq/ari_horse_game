"""Fallen leaves and a few paper scraps along the city's curbs (B2523): four strips, 1.6 m by 0.4 m each, in one 1024 x 1024 picture with alpha.

    python3 -I unity/Tools/city/make_gutter_leaves.py        (a few seconds)

Writes unity/Assets/CityLife/Art/Gutter_Leaves.png. The curb is at the top of each strip: most leaves lie against it, as the wind and the
rain leave them. Each piece has its own soft shade under it. CityLifeBuild.GutterLeaves lays the strips in the gutters.
"""
import math
import os
import random
import numpy as np
from PIL import Image, ImageChops, ImageDraw, ImageFilter

OUT = os.path.normpath(os.path.dirname(os.path.abspath(__file__)) + '/../../Assets/CityLife/Art/Gutter_Leaves.png')
W, H, S = 1024, 256, 3
PX = W / 1.6                                          # pixels a meter
rnd = random.Random(2523); gen = np.random.default_rng(2523)
BROWN = [(112, 78, 44), (128, 92, 52), (92, 62, 38), (142, 104, 56), (120, 74, 40), (150, 118, 66), (104, 84, 56)]
GOLD = [(176, 134, 52), (164, 112, 44), (150, 76, 40), (122, 116, 58)]


def outline(kind):
    """A leaf's edge, its stalk end at y -1 and its tip at y 1."""
    if kind == 0:                                     # plain oval with a point
        return [(0.40 * math.sin(math.pi * t) ** 0.8 * (1 + 0.05 * (i % 2)) * s, -1 + 2 * t) for s in (1, -1) for i, t in ((i, i / 24 if s > 0 else 1 - i / 24) for i in range(25))]
    if kind == 1:                                     # a plane tree's: five lobes
        r = lambda a: 0.42 + 0.52 * max(0, math.cos(2.5 * (a - math.pi / 2))) ** 1.4 * (0.72 + 0.28 * math.sin(a)) + 0.03 * math.sin(23 * a)
        return [(r(a) * math.cos(a), r(a) * math.sin(a) * 1.02) for a in (2 * math.pi * i / 90 for i in range(90))]
    return [(0.17 * math.sin(math.pi * t) ** 0.7 * (1 + 0.55 * math.sin(t * 17)) * s, -1 + 2 * t) for s in (1, -1) for t in ((i / 40 if s > 0 else 1 - i / 40) for i in range(41))]      # lobed like an oak's


def leaf(size):
    """One leaf of this length (pixels), lying a little curled."""
    n = int(size * S * 1.3); im = Image.new('RGBA', (n, n)); k = size * S / 2
    kind = rnd.choice((0, 0, 1, 1, 1, 2)); c = rnd.choice(BROWN * 3 + GOLD)
    squash = rnd.uniform(0.62, 1.0)                   # curled: narrower
    P = lambda x, y: (n / 2 + x * squash * k, n / 2 - y * k)
    edge = [P(*p) for p in outline(kind)]
    mask = Image.new('L', (n, n)); ImageDraw.Draw(mask).polygon(edge, fill=255)
    yy, xx = np.mgrid[0:n, 0:n]; u = (xx - n / 2) / k; v = (n / 2 - yy) / k
    a = rnd.uniform(0, 6.3)
    light = 1 + 0.20 * np.sin(u * 3.2 + a) + 0.12 * np.sin(v * 2.6 + a * 2)                 # the curl's light and dark sides
    light = light * (1 + 0.16 * (np.asarray(Image.fromarray((gen.random((9, 9)) * 255).astype(np.uint8)).resize((n, n), Image.BICUBIC), np.float32) / 255 - 0.5))
    rgb = np.clip(np.array(c)[None, None] * light[..., None], 0, 255).astype(np.uint8)
    im = Image.fromarray(rgb).convert('RGBA'); d = ImageDraw.Draw(im)
    vein = tuple(min(255, int(q * 1.28)) for q in c) + (255,); w = max(1, int(k * 0.035))
    d.line([P(0, -1.0), P(0, 0.86)], fill=vein, width=w)
    for t in (-0.55, -0.2, 0.15, 0.45):
        for s in (1, -1): d.line([P(0, t), P(s * 0.34, t + 0.28)], fill=vein, width=max(1, w // 2))
    im.putalpha(mask)
    ImageDraw.Draw(im).line([P(0, -1.0), P(0.05, -1.24)], fill=tuple(int(q * 0.8) for q in c) + (255,), width=w)
    return im


def scrap(kind):
    if kind == 'receipt':
        im = Image.new('RGBA', (int(0.042 * PX * S), int(0.085 * PX * S)), (206, 202, 190, 255)); d = ImageDraw.Draw(im)
        for y in range(9, im.height - 8, 9): d.line((7, y, im.width - rnd.choice((8, 24, 40)), y), fill=(140, 138, 134, 255), width=2)
        d.polygon([(0, im.height), (im.width, im.height), (im.width, im.height * 0.93), (im.width * 0.5, im.height * 0.97), (0, im.height * 0.9)], fill=(0, 0, 0, 0))
        fold = np.linspace(0.86, 1.06, im.width)[None, :, None]
        a = np.asarray(im).astype(np.float32); a[..., :3] *= fold; return Image.fromarray(np.clip(a, 0, 255).astype(np.uint8))
    if kind == 'lid':                                 # a coffee cup's lid, scuffed
        n = int(0.088 * PX * S); im = Image.new('RGBA', (n, n)); d = ImageDraw.Draw(im)
        d.ellipse((0, 0, n - 1, n - 1), fill=(190, 188, 180, 255)); d.ellipse((n * .07, n * .07, n * .93, n * .93), fill=(168, 166, 158, 255)); d.ellipse((n * .13, n * .13, n * .87, n * .87), fill=(200, 198, 190, 255))
        d.ellipse((n * .44, n * .16, n * .56, n * .24), fill=(60, 58, 54, 255)); return im
    im = Image.new('RGBA', (int(0.07 * PX * S), int(0.022 * PX * S)), (178, 60, 48, 255)); d = ImageDraw.Draw(im)     # a candy wrapper
    for x in range(0, im.width, 7): d.line((x, 0, x + 3, im.height), fill=(200, 176, 150, 255) if x < 14 or x > im.width - 18 else (160, 48, 42, 255), width=3)
    return im


def strip(leaves, scraps, spread, seed):
    rnd.seed(seed)
    art = Image.new('RGBA', (W * S, H * S)); shade = Image.new('L', (W * S, H * S))
    heaps = [rnd.uniform(0.15, 0.85) for _ in range(2)]
    things = [('leaf', None)] * leaves + [('scrap', q) for q in scraps]
    rnd.shuffle(things)
    for what, kind in things:
        im = leaf(rnd.uniform(0.045, 0.095) * PX) if what == 'leaf' else scrap(kind)
        im = im.rotate(rnd.uniform(0, 360), Image.BICUBIC, expand=True)
        x = rnd.gauss(rnd.choice(heaps), 0.13) if rnd.random() < 0.65 else rnd.uniform(0.07, 0.93)
        x = min(0.93, max(0.07, x))
        y = min(0.84, 0.13 + abs(rnd.gauss(0, spread)) + (0.05 if what == 'scrap' else 0))
        at = (max(0, int(x * W * S - im.width / 2)), max(0, int(y * H * S - im.height / 2)))
        m = im.getchannel('A')
        sh = Image.new('L', shade.size); sh.paste(m, (at[0] + 3 * S // 2, at[1] + 4 * S // 2)); shade = ImageChops.lighter(shade, sh)
        art.alpha_composite(im, at)
    shade = shade.filter(ImageFilter.GaussianBlur(2.2 * S)).point(lambda q: int(q * 0.55))
    base = Image.merge('RGBA', (*(Image.new('L', shade.size, q) for q in (26, 24, 22)), shade)); base.alpha_composite(art)
    # dust on everything
    a = np.asarray(base.resize((W, H), Image.LANCZOS)).astype(np.float32); a[..., :3] = a[..., :3] * 0.88 + np.array([96, 90, 82]) * 0.12
    # the colors run on past the edges, so the smaller copies get no dark rims
    solid = a[..., 3:] / 255; c = a[..., :3] * solid
    for q in (2, 6, 18, 60):
        bw = np.asarray(Image.fromarray((solid[..., 0] * 255).astype(np.uint8)).filter(ImageFilter.GaussianBlur(q)), np.float32)[..., None] / 255
        bc = np.stack([np.asarray(Image.fromarray(np.clip(c[..., i], 0, 255).astype(np.uint8)).filter(ImageFilter.GaussianBlur(q)), np.float32) for i in range(3)], -1)
        empty = solid < 0.02; fill = bc / np.maximum(bw, 1e-3); use = empty & (bw > 0.02)
        a[..., :3] = np.where(use, np.clip(fill, 0, 255), a[..., :3]); solid = np.where(use, 0.02, solid); c = a[..., :3] * solid
    return Image.fromarray(np.clip(a, 0, 255).astype(np.uint8), 'RGBA')


sheet = Image.new('RGBA', (W, H * 4))
for k, q in enumerate(((34, [], 0.16, 1), (16, ['receipt'], 0.20, 2), (22, ['lid'], 0.18, 3), (11, ['wrapper'], 0.26, 4))): sheet.paste(strip(*q), (0, k * H))
sheet.save(OUT, optimize=True)
