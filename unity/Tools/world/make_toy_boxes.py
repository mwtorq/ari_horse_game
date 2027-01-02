"""Printed fronts for the toy store's boxes in Westgate Mall (B2425), all original drawings:
Assets/World/Art/Textures/Town/town_toybox_diff.jpg  1024 x 512, eight fronts of 256 x 256, four across and two down.

Run: python3 -I unity/Tools/world/make_toy_boxes.py   (needs numpy and pillow; deterministic)
"""
import math
import os

import numpy as np
from PIL import Image, ImageDraw, ImageFont

HERE = os.path.dirname(os.path.abspath(__file__))
FONT = os.path.join(HERE, "..", "..", "Assets", "Fonts", "Resources", "GameFont", "Signika-Bold.ttf")
OUT = os.path.join(HERE, "..", "..", "Assets", "World", "Art", "Textures", "Town", "town_toybox_diff.jpg")
K = 4                                                          # drawn four times as large, then reduced
N = 256 * K


def fade(a, b):
    t = np.linspace(0, 1, N, dtype=np.float32)[:, None, None]
    return Image.fromarray(np.broadcast_to(np.float32(a) * (1 - t) + np.float32(b) * t, (N, N, 3)).astype(np.uint8))


def words(d, s, y, size, fill, edge=None, x=N / 2):
    f = ImageFont.truetype(FONT, size * K)
    d.text((x, y * K), s, font=f, fill=fill, anchor="mm", stroke_width=3 * K if edge else 0, stroke_fill=edge)


def P(*q):
    return [(a * K, b * K) for a, b in q]


def hills(d, cols, base=170, amp=12):
    for k, c in enumerate(cols):
        x = np.linspace(0, N, 60)
        y = (base + 26 * k) * K + amp * K * np.sin(x / N * (5 + 2 * k) + 1.7 * k)
        d.polygon([*zip(x, y), (N, N), (0, N)], fill=c)


def barn(d, x, y, s):
    d.polygon(P((x, y), (x, y - 34 * s), (x + 9 * s, y - 50 * s), (x + 30 * s, y - 62 * s), (x + 51 * s, y - 50 * s), (x + 60 * s, y - 34 * s), (x + 60 * s, y)), fill=(158, 52, 44))
    d.line(P((x - 3 * s, y - 32 * s), (x + 8 * s, y - 52 * s), (x + 30 * s, y - 65 * s), (x + 52 * s, y - 52 * s), (x + 63 * s, y - 32 * s)), fill=(74, 52, 44), width=int(4 * K * s), joint="curve")
    d.rectangle(P((x + 19 * s, y - 28 * s), (x + 41 * s, y)), fill=(238, 228, 206))
    for a, b in (((19, 28), (41, 0)), ((41, 28), (19, 0))):
        d.line(P((x + a[0] * s, y - a[1] * s), (x + b[0] * s, y - b[1] * s)), fill=(158, 52, 44), width=int(3 * K * s))


def pony(d, x, y, s, coat, mane):
    """A standing toy pony looking right, its feet at y."""
    q = lambda *v: [((x + a * s) * K, (y - b * s) * K) for a, b in v]
    for a in (-26, -16, 16, 26):
        d.rounded_rectangle(q((a - 5, 40), (a + 5, 0)), 3 * K, fill=coat)
        d.rectangle(q((a - 5, 7), (a + 5, 0)), fill=(70, 50, 40))
    d.ellipse(q((-36, 66), (34, 28)), fill=coat)
    d.polygon(q((14, 58), (30, 96), (46, 90), (36, 44)), fill=coat)
    d.ellipse(q((26, 104), (52, 78)), fill=coat)
    d.polygon(q((40, 100), (64, 84), (62, 74), (40, 78)), fill=coat)
    d.polygon(q((30, 102), (34, 114), (39, 102)), fill=coat)
    d.line(q((31, 106), (22, 92), (18, 78), (12, 62)), fill=mane, width=int(11 * K * s), joint="curve")
    d.line(q((-33, 56), (-46, 44), (-44, 18)), fill=mane, width=int(10 * K * s), joint="curve")
    d.ellipse(q((44, 95), (48, 91)), fill=(30, 24, 22))


def farm():
    im = fade((120, 182, 214), (236, 236, 206)); d = ImageDraw.Draw(im)
    hills(d, ((118, 152, 92), (88, 128, 70), (66, 104, 58)), 158)
    barn(d, 26, 204, 1.15)
    pony(d, 178, 222, 0.95, (176, 116, 66), (74, 46, 30))
    words(d, "MEADOW FARM", 32, 33, (250, 244, 226), (116, 44, 36))
    words(d, "100-piece puzzle", 62, 17, (60, 50, 44))
    return im


def blocks():
    im = fade((244, 206, 116), (232, 158, 84)); d = ImageDraw.Draw(im)
    cols = ((176, 62, 52), (54, 96, 148), (84, 130, 78), (214, 160, 58), (240, 230, 208))
    for j in range(4):
        for i in range(4 - j):
            x, y, c = 43 + 43 * i + 21.5 * j, 232 - 40 * (j + 1), cols[(i * 2 + j) % 5]
            d.rounded_rectangle(P((x, y), (x + 40, y + 38)), 4 * K, fill=c)
            d.rounded_rectangle(P((x + 5, y + 5), (x + 35, y + 33)), 3 * K, outline=(255, 250, 236) if c != cols[4] else (176, 62, 52), width=2 * K)
            words(d, "ABCDEFGHJK"[(i + 4 * j) % 10], y + 19, 23, (255, 250, 236) if c != cols[4] else (176, 62, 52), x=(x + 20) * K)
    words(d, "BUILDING", 28, 30, (110, 44, 34)); words(d, "BLOCKS", 56, 30, (110, 44, 34))
    return im


def train():
    im = fade((48, 84, 122), (132, 170, 186)); d = ImageDraw.Draw(im)
    hills(d, ((70, 108, 96), (52, 84, 74)), 160)
    d.rectangle(P((0, 219), (256, 224)), fill=(70, 56, 48))
    for k in range(14):
        d.rectangle(P((4 + 19 * k, 224), (14 + 19 * k, 230)), fill=(122, 88, 58))
    d.rounded_rectangle(P((96, 150), (206, 196)), 14 * K, fill=(168, 54, 46))
    d.rectangle(P((56, 122), (108, 200)), fill=(168, 54, 46)); d.rectangle(P((48, 114), (116, 124)), fill=(214, 166, 72))
    d.rectangle(P((66, 134), (98, 162)), fill=(206, 226, 226))
    d.polygon(P((176, 150), (170, 118), (200, 118), (194, 150)), fill=(44, 44, 48)); d.rounded_rectangle(P((136, 136), (154, 152)), 6 * K, fill=(214, 166, 72))
    d.polygon(P((204, 200), (236, 219), (196, 219)), fill=(44, 44, 48))
    for x, r in ((74, 21), (122, 17), (160, 17), (192, 13)):
        d.ellipse(P((x - r, 219 - 2 * r), (x + r, 219)), fill=(44, 44, 48)); d.ellipse(P((x - r + 5, 224 - 2 * r), (x + r - 5, 214)), fill=(214, 166, 72)); d.ellipse(P((x - 4, 215 - r), (x + 4, 223 - r)), fill=(44, 44, 48))
    for x, y, r in ((196, 98, 13), (212, 84, 17), (234, 74, 20)):
        d.ellipse(P((x - r, y - r), (x + r, y + r)), fill=(232, 236, 234))
    words(d, "LITTLE", 30, 30, (250, 240, 214), x=86 * K); words(d, "EXPRESS", 62, 38, (244, 196, 92), x=92 * K)
    return im


def stars():
    im = fade((18, 24, 58), (62, 62, 118)); d = ImageDraw.Draw(im)
    r = np.random.default_rng(4)
    for _ in range(90):
        x, y, q = r.uniform(0, 256), r.uniform(0, 200), r.uniform(0.4, 1.5)
        d.ellipse(P((x - q, y - q), (x + q, y + q)), fill=(246, 240, 214))
    d.ellipse(P((168, 84), (224, 140)), fill=(224, 176, 104)); d.ellipse(P((148, 104), (244, 122)), outline=(240, 214, 160), width=3 * K)
    hills(d, ((34, 40, 74), (22, 26, 50)), 196, 7)
    for a in (-26, 0, 26):
        d.line(P((92, 176), (92 + a, 238)), fill=(150, 104, 66), width=5 * K)
    d.line(P((54, 196), (134, 128)), fill=(236, 232, 222), width=24 * K); d.line(P((126, 135), (146, 118)), fill=(190, 64, 54), width=30 * K); d.line(P((46, 203), (58, 193)), fill=(60, 60, 70), width=14 * K)
    words(d, "STAR FINDER", 32, 35, (246, 206, 104)); words(d, "My first telescope", 62, 17, (232, 232, 240))
    return im


def stable():
    im = fade((226, 178, 176), (246, 226, 204)); d = ImageDraw.Draw(im)
    d.rectangle(P((0, 206), (256, 256)), fill=(150, 112, 76))
    d.polygon(P((20, 112), (128, 70), (236, 112), (236, 120), (20, 120)), fill=(104, 62, 66)); d.rectangle(P((30, 120), (226, 214)), fill=(244, 236, 220))
    for x, c, e in ((36, (196, 136, 84), (92, 54, 34)), (132, (236, 230, 220), (176, 104, 110))):
        d.rectangle(P((x, 128), (x + 88, 214)), fill=(96, 66, 50)); pony(d, x + 38, 212, 0.66, c, e)
        for z in (176, 190, 204):
            d.rectangle(P((x, z), (x + 88, z + 5)), fill=(178, 92, 98))
    words(d, "PONY STABLE", 36, 36, (132, 48, 66), (252, 242, 228))
    words(d, "2 ponies, 1 barn, 24 pieces", 238, 16, (252, 242, 228))
    return im


def paints():
    im = fade((238, 234, 222), (214, 222, 216)); d = ImageDraw.Draw(im)
    d.ellipse(P((34, 104), (216, 236)), fill=(196, 146, 92)); d.ellipse(P((146, 176), (182, 206)), fill=(222, 226, 218))
    for (x, y), c in zip(((78, 142), (116, 126), (156, 132), (186, 158), (70, 182), (106, 206)), ((178, 58, 50), (222, 166, 58), (92, 138, 80), (52, 100, 152), (128, 84, 136), (214, 112, 56))):
        d.ellipse(P((x - 15, y - 12), (x + 15, y + 12)), fill=c); d.ellipse(P((x - 9, y - 8), (x - 1, y - 3)), fill=tuple(min(255, v + 50) for v in c))
    d.line(P((128, 196), (236, 92)), fill=(112, 58, 44), width=8 * K); d.line(P((122, 202), (136, 188)), fill=(190, 190, 194), width=10 * K); d.polygon(P((116, 196), (128, 208), (102, 220)), fill=(52, 100, 152))
    for k, (s, c) in enumerate(zip("PAINT", ((178, 58, 50), (206, 140, 40), (92, 138, 80), (52, 100, 152), (128, 84, 136)))):
        words(d, s, 40, 50, c, x=(62 + 33 * k) * K)
    words(d, "24 colors and 3 brushes", 76, 17, (80, 72, 66))
    return im


def kite():
    im = fade((92, 158, 198), (214, 232, 226)); d = ImageDraw.Draw(im)
    for x, y in ((40, 120), (196, 96)):
        for a, b, r in ((0, 0, 15), (18, -7, 19), (38, 0, 14)):
            d.ellipse(P((x + a - r, y + b - r), (x + a + r, y + b + r)), fill=(244, 246, 242))
    hills(d, ((122, 158, 88), (90, 130, 70)), 206, 8)
    a, b, c, e, o = (138, 86), (186, 124), (128, 196), (88, 118), (133, 122)
    for q, col in (((a, b, o), (182, 60, 52)), ((b, c, o), (224, 172, 66)), ((c, e, o), (182, 60, 52)), ((e, a, o), (240, 226, 190))):
        d.polygon(P(*q), fill=col)
    d.line(P(a, c), fill=(90, 60, 44), width=2 * K); d.line(P(e, b), fill=(90, 60, 44), width=2 * K)
    tail = [(128 - 52 * t + 11 * math.sin(9 * t), 196 + 44 * t) for t in np.linspace(0, 1, 30)]
    d.line(P(*tail), fill=(90, 60, 44), width=2 * K)
    for t in (7, 15, 23):
        x, y = tail[t]; d.polygon(P((x - 9, y - 6), (x, y), (x - 9, y + 6)), fill=(182, 60, 52)); d.polygon(P((x + 9, y - 6), (x, y), (x + 9, y + 6)), fill=(224, 172, 66))
    words(d, "BREEZY KITE", 40, 38, (252, 246, 230), (40, 88, 128))
    return im


def tea():
    im = fade((134, 176, 160), (214, 226, 200)); d = ImageDraw.Draw(im)
    d.rectangle(P((0, 198), (256, 256)), fill=(240, 232, 214))
    for k in range(9):
        d.rectangle(P((30 * k, 198), (30 * k + 15, 256)), fill=(196, 92, 84))
    w, e = (248, 244, 234), (196, 92, 84)
    d.ellipse(P((56, 122), (150, 208)), fill=w); d.rectangle(P((78, 204), (128, 212)), fill=w); d.arc(P((32, 138), (76, 192)), 90, 270, fill=w, width=8 * K)
    d.polygon(P((142, 176), (176, 132), (184, 136), (150, 192)), fill=w); d.pieslice(P((74, 108), (132, 150)), 180, 360, fill=e); d.ellipse(P((97, 98), (109, 110)), fill=w)
    for k in range(5):
        x, y = 103 + 13 * math.cos(k * 1.257), 168 + 13 * math.sin(k * 1.257); d.ellipse(P((x - 8, y - 8), (x + 8, y + 8)), fill=(226, 150, 148))
    d.ellipse(P((97, 162), (109, 174)), fill=(226, 180, 84))
    d.pieslice(P((180, 156), (236, 226)), 0, 180, fill=w); d.arc(P((222, 190), (246, 212)), 270, 90, fill=w, width=5 * K); d.ellipse(P((172, 216), (244, 228)), fill=w)
    words(d, "TEA PARTY", 40, 43, (252, 246, 232), (132, 54, 56)); words(d, "14-piece set", 76, 18, (70, 74, 64))
    return im


def main():
    sheet = Image.new("RGB", (1024, 512))
    for k, f in enumerate((farm, blocks, train, stars, stable, paints, kite, tea)):
        im = f()
        ImageDraw.Draw(im).rectangle((0, 0, N - 1, N - 1), outline=(250, 246, 234), width=5 * K)
        sheet.paste(im.resize((256, 256), Image.LANCZOS), (256 * (k % 4), 256 * (k // 4)))
    sheet.save(OUT, quality=92)


if __name__ == "__main__":
    main()
