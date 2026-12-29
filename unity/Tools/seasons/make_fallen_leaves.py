"""Leaves lying on the ground in fall (backlog B1915).

  python3 -I make_fallen_leaves.py <unity/Assets>

Drawn from scratch, so there is no license to keep: maple, oak, elm and birch leaves in the fall trees' own colors. One 1024 px
atlas, Rider/Resources/Seasons/fallen_leaves_atlas.png (RiderImportRules: alpha-tested, coverage kept in the mips):
top half, 8 x 4 single leaves of 128 px; bottom half, two litters of about 200 leaves each, 512 px, thin toward the edge.
Rider.FallenLeaves lays them out.
"""
import math, os, sys
import numpy as np
from PIL import Image, ImageDraw, ImageFilter

A = sys.argv[1]
OUT = os.path.join(A, 'Rider', 'Resources', 'Seasons', 'fallen_leaves_atlas.png')
rng = np.random.default_rng(1915)
S = 4                                                                    # drawn this many times larger
COLORS = [(176, 92, 34), (196, 130, 44), (150, 52, 30), (124, 82, 46), (206, 160, 66), (142, 98, 58), (172, 66, 34), (112, 70, 42)]


def outline(kind):
    """Points of a leaf's edge, tip up, in -1..1."""
    if kind == 0:                                                        # maple: five pointed lobes
        half = [(0, 1), (.10, .72), (.26, .78), (.24, .50), (.62, .66), (.58, .48), (.98, .42), (.78, .22), (.86, .06), (.50, -.06), (.62, -.40), (.34, -.34), (.06, -.46)]
    elif kind == 1:                                                      # oak: round lobes
        half = [(.04 + (.34 + .16 * math.sin(math.pi * (1 - t))) * (0.62 + .38 * math.cos(t * 2 * math.pi * 3.5)) * min(1, 6 * (1 - t) + .25) * min(1, t * 5 + .12), 1 - 1.75 * t) for t in np.linspace(0, 1, 40)]
    elif kind == 2:                                                      # elm: an oval with a toothed edge
        half = [((.50 * math.sin(math.pi * t ** .8)) * (1 + .07 * (i % 2)), 1 - 1.75 * t) for i, t in enumerate(np.linspace(0, 1, 34))]
    else:                                                                # birch: a small spade
        half = [((.60 * math.sin(math.pi * t ** .55) if t < .98 else 0) * (1 + .05 * (i % 2)), 1 - 1.6 * t) for i, t in enumerate(np.linspace(0, 1, 30))]
    return half + [(-x, y) for x, y in half[::-1]]


def leaf(kind, color, px):
    n = px * S
    im = Image.new('RGBA', (n, n), (0, 0, 0, 0))
    d = ImageDraw.Draw(im)
    P = lambda x, y: (n / 2 + x * n * .43, n / 2 - y * n * .43)
    c = np.clip(np.array(color) * rng.uniform(.86, 1.14) + rng.normal(0, 5, 3), 0, 255)
    dark, light = tuple(int(v) for v in c * .58) + (255,), tuple(int(v) for v in np.clip(c * 1.28, 0, 255)) + (255,)
    d.line([P(0, -.35), P(rng.uniform(-.12, .12), -1.05)], fill=dark, width=max(2, n // 40))
    d.polygon([P(x * rng.uniform(.95, 1.05), y) for x, y in outline(kind)], fill=tuple(int(v) for v in c) + (255,))
    mask = im.getchannel('A')
    # veins, blotches, one side in its own shade where it curls
    d.line([P(0, .9), P(0, -.8)], fill=light, width=max(2, n // 70))
    for y in np.linspace(.55, -.45, 5):
        for s in (-1, 1):
            d.line([P(0, y - .16), P(s * .55, y + .14)], fill=light, width=max(1, n // 130))
    a = np.asarray(im).astype(float)
    noise = np.asarray(Image.fromarray((rng.random((9, 9)) * 255).astype('uint8')).resize((n, n), Image.BICUBIC)).astype(float) / 255
    xx = np.linspace(-1, 1, n)[None, :]
    shade = (.80 + .34 * noise) * np.where(xx > 0, 1.08, .92) * (1 - .18 * np.abs(xx))
    a[..., :3] = np.clip(a[..., :3] * shade[..., None], 0, 255)
    spots = noise > .80
    a[..., :3] = np.where(spots[..., None], a[..., :3] * .72, a[..., :3])
    im = Image.fromarray(a.astype('uint8'), 'RGBA')
    im.putalpha(mask)
    return im


def turned(im, px):
    """Turned any way and foreshortened, as leaves lie."""
    n = im.width
    im = im.resize((max(2, int(n * rng.uniform(.62, 1))), n), Image.LANCZOS)
    im = im.rotate(rng.uniform(0, 360), Image.BICUBIC, expand=True)
    k = px / n
    return im.resize((max(2, int(im.width * k)), max(2, int(im.height * k))), Image.LANCZOS)


atlas = Image.new('RGBA', (1024, 1024), (0, 0, 0, 0))
COLORS = [tuple(int(v * .86 + sum(c) / 3 * .14) for v in c) for c in COLORS]      # a little duller, as they are once they lie
big = []
for i in range(32):
    im = leaf(i % 4 if i % 8 < 6 else rng.integers(4), COLORS[(i * 3 + i // 8) % 8], 128)
    big.append(im)
    atlas.alpha_composite(im.resize((128, 128), Image.LANCZOS), ((i % 8) * 128, (i // 8) * 128))
for k in range(2):
    card = Image.new('RGBA', (512, 512), (0, 0, 0, 0))
    for _ in range(230 if k == 0 else 150):
        r, a = 205 * math.sqrt(rng.random()) * rng.uniform(.75, 1.12), rng.uniform(0, 2 * math.pi)
        im = turned(big[rng.integers(32)], rng.uniform(34, 50))
        x, y = int(256 + r * math.cos(a) - im.width / 2), int(256 + r * math.sin(a) - im.height / 2)
        x, y = min(max(x, 2), 510 - im.width), min(max(y, 2), 510 - im.height)
        sh = Image.new('RGBA', im.size, (0, 0, 0, 0)); sh.putalpha(im.getchannel('A').point(lambda v: int(v * .5)))
        # its shadow darkens the leaves under it, but not the clear ground
        under = card.crop((x + 3, y + 3, x + 3 + im.width, y + 3 + im.height)); keep = under.getchannel('A')
        under = Image.alpha_composite(under, sh); under.putalpha(keep); card.paste(under, (x + 3, y + 3))
        card.alpha_composite(im, (x, y))
    atlas.paste(card, (k * 512, 512))
a = np.asarray(atlas).astype(float)
clear = a[..., 3] < 8
mean = a[~clear][:, :3].mean(0)
a[clear, :3] = mean                                                      # clear pixels blend into the small mips
Image.fromarray(a.astype('uint8'), 'RGBA').save(OUT, optimize=True)
print('RESULT', OUT, os.path.getsize(OUT) // 1024, 'KB')
