"""Drawn masonry for the sea city (B449): fitted courses of soft-cornered stone blocks with calm color, a lit
top edge and a soft mortar line, instead of the busy photo stone. Tileable. Writes style copies that StyleLook
gives the sea city's own stone materials (Town_m_stone, Town_m_mosaic).

Run from unity/: python3 -I Tools/style/paint_mer_stone.py Assets/Style/Resources/Style/Tex
"""
import os, random, sys
from PIL import Image, ImageDraw, ImageFilter

out = sys.argv[1]


def masonry(name, base, seed, rows, wide, mortar):
    S = 1024
    r = random.Random(seed)
    im = Image.new("RGB", (S, S), mortar)
    d = ImageDraw.Draw(im)
    h = S / rows
    for row in range(rows):
        y0 = row * h
        x = -r.uniform(0, wide)
        while x < S:
            w = wide * r.uniform(0.7, 1.35)
            v = r.uniform(-14, 14)
            c = tuple(int(max(0, min(230, base[i] + v + r.uniform(-5, 5)))) for i in range(3))
            hi = tuple(min(235, int(ch * 1.12)) for ch in c)
            for dx in (-S, 0, S):                                   # wrap so the sheet tiles
                box = (x + dx + 4, y0 + 4, x + dx + w - 4, y0 + h - 4)
                d.rounded_rectangle(box, radius=int(h * 0.22), fill=c)
                d.rounded_rectangle((box[0] + 3, box[1] + 2, box[2] - 3, box[1] + h * 0.22), radius=int(h * 0.12), fill=hi)
            x += w
    im = im.filter(ImageFilter.GaussianBlur(1.4))
    im.save(os.path.join(out, name))
    print("made ->", os.path.join(out, name))


masonry("mer_stone.png", (150, 138, 116), 11, 12, 150, (96, 90, 78))
masonry("mer_mosaic.png", (132, 124, 106), 12, 18, 96, (88, 82, 72))


def pearl(name, seed):
    """Shell stone for the sea city's columns and trim: warm cream with soft mother-of-pearl patches (pink, lilac,
    aqua, gold), calm and low in contrast so it reads as polished shell under the blue water. Tileable."""
    import numpy as np
    S = 512
    r = np.random.default_rng(seed)
    tints = np.array([(238, 200, 200), (210, 200, 236), (192, 228, 222), (236, 220, 186)], np.float32)
    fields = []
    for k in range(4):                                   # one wrapped soft field per tint
        g = np.tile(r.random((6, 6)).astype(np.float32), (3, 3))
        big = Image.fromarray((g * 255).astype(np.uint8)).resize((S * 3, S * 3), Image.BICUBIC)
        fields.append(np.asarray(big, np.float32)[S:2 * S, S:2 * S] / 255.0)
    w = np.exp(np.stack(fields, -1) * 9.0)
    w /= w.sum(-1, keepdims=True)
    a = (w[..., None] * tints).sum(-2)
    a = np.array((226, 216, 200), np.float32) * 0.35 + a * 0.65 + r.normal(0, 1.5, (S, S, 1)).astype(np.float32)
    Image.fromarray(np.clip(a, 0, 230).astype(np.uint8)).filter(ImageFilter.GaussianBlur(1.0)).save(os.path.join(out, name))
    print("made ->", os.path.join(out, name))


pearl("mer_shell.png", 13)
