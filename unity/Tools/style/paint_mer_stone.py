"""RETIRED (B1984): Tools/style/real_grain.py now makes these three pictures from photos. Do not run this over them.

Drawn masonry for the sea city (B449): fitted courses of soft-cornered stone blocks with calm color, a lit
top edge and a soft mortar line, instead of the busy photo stone. Tileable. Writes style copies that StyleLook
gives the sea city's own stone materials (Town_m_stone, Town_m_mosaic).

Run from unity/: python3 -I Tools/style/paint_mer_stone.py Assets/Style/Resources/Style/Tex
"""
import os, random, sys
from PIL import Image, ImageDraw, ImageFilter

out = sys.argv[1]


def masonry(name, base, seed, rows, wide, mortar):
    """B1984 (realism to 85%): each block is a weathered stone, not a flat tile: its own grain and pits, edges a
    little uneven and worn round, a lit top, and the green-brown film that grows up from the mortar under water."""
    import numpy as np
    S = 1024
    r = random.Random(seed)
    g = np.random.default_rng(seed)
    im = Image.new("RGB", (S, S), mortar)
    d = ImageDraw.Draw(im)
    h = S / rows
    for row in range(rows):
        y0 = row * h
        x = -r.uniform(0, wide)
        while x < S:
            w = wide * r.uniform(0.7, 1.35)
            v = r.uniform(-18, 18)
            c = tuple(int(max(0, min(230, base[i] + v + r.uniform(-3, 3)))) for i in range(3))
            hi = tuple(min(235, int(ch * 1.08)) for ch in c)
            for dx in (-S, 0, S):                                   # wrap so the sheet tiles
                jit = [r.uniform(2, 9) for _ in range(4)]
                box = (x + dx + jit[0], y0 + jit[1], x + dx + w - jit[2], y0 + h - jit[3])
                d.rounded_rectangle(box, radius=int(h * r.uniform(0.15, 0.32)), fill=c)
                d.rounded_rectangle((box[0] + 4, box[1] + 2, box[2] - 4, box[1] + h * 0.16), radius=int(h * 0.1), fill=hi)
            x += w
    im = im.filter(ImageFilter.GaussianBlur(1.6))
    a = np.asarray(im, np.float32)
    def field(n, k):
        f = np.tile(g.random((n, n)).astype(np.float32), (3, 3))
        big = Image.fromarray((f * 255).astype(np.uint8)).resize((S * 3, S * 3), Image.BICUBIC)
        return np.asarray(big, np.float32)[S:2 * S, S:2 * S] / 255.0 * k
    grain = g.normal(0, 1, (S, S)).astype(np.float32)
    grain = np.asarray(Image.fromarray(np.clip(grain * 40 + 128, 0, 255).astype(np.uint8)).filter(ImageFilter.GaussianBlur(0.8)), np.float32) - 128
    a += grain[..., None] * 0.35 + (field(24, 1.0) - 0.5)[..., None] * 26
    pits = (g.random((S, S)) < 0.0012).astype(np.uint8) * 255
    pits = np.asarray(Image.fromarray(pits).filter(ImageFilter.GaussianBlur(1.2)), np.float32) / 255.0
    a *= (1.0 - np.clip(pits * 1.6, 0, 0.22))[..., None]
    yy = (np.arange(S) % h) / h                                     # 0 at a course's top, 1 at its foot
    film = np.clip((yy - 0.55) / 0.45, 0, 1)[:, None] * field(10, 1.0)
    algae = np.array((70, 84, 52), np.float32)
    a = a * (1 - film[..., None] * 0.3) + algae * film[..., None] * 0.3
    Image.fromarray(np.clip(a, 0, 235).astype(np.uint8)).save(os.path.join(out, name))
    print("made ->", os.path.join(out, name))


masonry("mer_stone.png", (150, 138, 116), 11, 12, 150, (96, 90, 78))
masonry("mer_mosaic.png", (132, 124, 106), 12, 18, 96, (88, 82, 72))


def pearl(name, seed):
    """Shell stone for the sea city's columns and trim. B1984 (realism to 85%): pale weathered limestone with only a
    faint mother-of-pearl sheen in places, fine grain and dark water streaks running down, not pastel candy. Tileable."""
    import numpy as np
    S = 512
    r = np.random.default_rng(seed)
    def field(n):
        g = np.tile(r.random((n, n)).astype(np.float32), (3, 3))
        big = Image.fromarray((g * 255).astype(np.uint8)).resize((S * 3, S * 3), Image.BICUBIC)
        return np.asarray(big, np.float32)[S:2 * S, S:2 * S] / 255.0
    tints = np.array([(214, 196, 192), (200, 198, 214), (192, 212, 204), (214, 206, 186)], np.float32)
    w = np.exp(np.stack([field(6) for _ in range(4)], -1) * 6.0)
    w /= w.sum(-1, keepdims=True)
    nacre = (w[..., None] * tints).sum(-2)
    a = np.array((196, 190, 176), np.float32) * 0.82 + nacre * 0.18
    # (a 20-cell field showed on the columns as a plaid of squares in build 3737: soft clouds only)
    cloud = np.asarray(Image.fromarray((field(5) * 255).astype(np.uint8)).filter(ImageFilter.GaussianBlur(14)), np.float32) / 255.0
    a *= (0.95 + 0.1 * cloud)[..., None]
    a += r.normal(0, 3, (S, S, 1)).astype(np.float32)
    streak = np.tile(r.random((1, 24)).astype(np.float32), (3, 3))
    st = np.asarray(Image.fromarray((streak * 255).astype(np.uint8)).resize((S * 3, S * 3), Image.BICUBIC), np.float32)[S:2 * S, S:2 * S] / 255.0
    st = np.clip((st - 0.7) / 0.3, 0, 1) * field(4)
    st = np.asarray(Image.fromarray((st * 255).astype(np.uint8)).filter(ImageFilter.GaussianBlur(6)), np.float32) / 255.0
    a *= (1 - st * 0.22)[..., None]
    Image.fromarray(np.clip(a, 0, 225).astype(np.uint8)).filter(ImageFilter.GaussianBlur(0.6)).save(os.path.join(out, name))
    print("made ->", os.path.join(out, name))


pearl("mer_shell.png", 13)
