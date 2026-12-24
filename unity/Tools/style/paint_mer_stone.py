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
