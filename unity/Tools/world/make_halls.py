"""The University's tapestries, the City Hospital's mural and three floors (B1710), all original:
Assets/World/Art/Textures/Town/town_halls_diff.jpg      2048 x 1600
  top     2048 x 688   a mural for the hospital: a sunny meadow with horses, a pond and butterflies
  bottom  4 x 512 x 900  woven tapestries: a white horse, an oak tree, an open book and a lamp of learning
town_flagstone_diff.jpg 1024, town_vinyl_diff.jpg 512, town_terrazzo_diff.jpg 512   floors, tiling both ways

Run: python3 -I unity/Tools/world/make_halls.py   (needs numpy and pillow; deterministic)
"""
import importlib.util
import math
import os

import numpy as np
from PIL import Image, ImageDraw, ImageFilter

HERE = os.path.dirname(os.path.abspath(__file__))
_spec = importlib.util.spec_from_file_location("make_science", os.path.join(HERE, "make_science.py"))
C = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(C)
M, T = C.M, C.T


def flower(d, x, y, r, col):
    for q in range(5):
        a = 2 * math.pi * q / 5
        d.ellipse((x + r * math.cos(a) - r * 0.62, y + r * math.sin(a) - r * 0.62, x + r * math.cos(a) + r * 0.62, y + r * math.sin(a) + r * 0.62), fill=col)
    d.ellipse((x - r * 0.45, y - r * 0.45, x + r * 0.45, y + r * 0.45), fill=(252, 214, 92))


def oak(d, x, y, s, leaf=(92, 146, 78), trunk=(116, 82, 58)):
    """A round, leafy tree, s high."""
    d.polygon(M.curve([(x - s * 0.07, y), (x - s * 0.045, y - s * 0.3), (x - s * 0.03, y - s * 0.5), (x + s * 0.03, y - s * 0.5), (x + s * 0.045, y - s * 0.3), (x + s * 0.08, y)]), fill=trunk)
    for k, (u, v, r) in enumerate(((-0.24, 0.52, 0.17), (0.25, 0.54, 0.17), (0.0, 0.5, 0.19), (-0.15, 0.72, 0.19), (0.16, 0.73, 0.19), (0.0, 0.86, 0.16))):
        c = tuple(int(q * (0.86 + 0.05 * k)) for q in leaf)
        d.ellipse((x + (u - r) * s, y - (v + r) * s, x + (u + r) * s, y - (v - r) * s), fill=c)
    rng = np.random.default_rng(int(x))
    for _ in range(46):
        a, r = rng.random() * 6.283, math.sqrt(rng.random())
        px, py, q = x + 0.36 * s * r * math.cos(a), y - (0.68 + 0.27 * r * math.sin(a)) * s, s * 0.022
        d.ellipse((px - q * 1.5, py - q, px + q * 1.5, py + q), fill=tuple(min(255, int(c * 1.16)) for c in leaf))


def meadow():
    w, h = 3072, 1032
    y = np.linspace(0, 1, h, dtype=np.float32)[:, None].repeat(w, 1)
    im = Image.fromarray(np.clip(C.ramp(y, ((0, (142, 200, 232)), (0.55, (236, 244, 236)), (1, (236, 244, 236)))), 0, 255).astype(np.uint8))
    d = ImageDraw.Draw(im)
    d.ellipse((2480, 90, 2680, 290), fill=(255, 238, 168))
    for k in range(7):
        cx, cy = 180 + k * 440, 130 + (k * 83) % 130
        for q in range(6):
            r = 34 + 24 * math.sin(math.pi * (q + 0.5) / 6)
            d.ellipse((cx + q * 42 - r, cy - r * 0.8, cx + q * 42 + r, cy + r * 0.8), fill=(255, 255, 252))
    T.ridge(d, w, h, 520, 170, 81, (170, 194, 210), 300, True)
    T.ridge(d, w, h, 590, 120, 82, (150, 190, 160), 260)
    for x, s in ((120, 330), (560, 270), (1050, 220), (1980, 250), (2420, 320), (2900, 380)):
        oak(d, x, 700, s)
    d.polygon(M.curve([(-40, 690), (600, 660), (1300, 700), (2000, 670), (2700, 690), (3120, 660), (3120, 1080), (-40, 1080)]), fill=(142, 186, 102))
    d.polygon(M.curve([(1330, 800), (1560, 770), (1840, 790), (1930, 840), (1700, 880), (1420, 866)]), fill=(126, 188, 214))
    for q in range(5):
        d.arc((1500 + q * 60, 800 + 12 * (q % 3), 1590 + q * 60, 822 + 12 * (q % 3)), 200, 340, fill=(226, 242, 248), width=4)
    d.polygon(M.curve([(-40, 850), (500, 830), (1000, 880), (1700, 915), (2400, 860), (3120, 840), (3120, 1100), (-40, 1100)]), fill=(118, 168, 84))
    for x, y_, s, c, f in ((420, 900, 2.0, (150, 94, 58), 1), (820, 880, 1.7, (226, 214, 196), -1), (1010, 900, 1.05, (176, 122, 80), -1), (2120, 890, 1.9, (92, 66, 54), 1), (2560, 905, 1.8, (196, 142, 86), -1)):
        M.S.horse(d, x, y_, s, c, f)
    rng = np.random.default_rng(6)
    for k in range(120):
        x, y_ = rng.random() * w, 910 + rng.random() * 110
        d.line((x, y_ + 26, x, y_), fill=(86, 138, 66), width=4)
        flower(d, x, y_, 7 + 5 * rng.random(), ((240, 118, 110), (255, 255, 250), (176, 130, 214), (250, 176, 82))[rng.integers(4)])
    for x, y_, r, c in ((660, 560, 30, (244, 148, 72)), (1260, 640, 26, (110, 148, 222)), (1790, 560, 30, (240, 206, 84)), (2330, 520, 26, (222, 110, 150))):
        for e in (-1, 1):
            d.polygon(M.curve([(x, y_), (x + e * r, y_ - r), (x + e * r * 1.25, y_ - r * 0.2), (x + e * r * 0.4, y_ + r * 0.1), (x + e * r * 0.8, y_ + r * 0.75), (x + e * r * 0.2, y_ + r * 0.5)]), fill=c)
        d.line((x, y_ - r * 0.5, x, y_ + r * 0.5), fill=(70, 54, 50), width=6)
    return im.resize((2048, 688), Image.LANCZOS)


def tapestry(k):
    w, h = 512, 900
    base = ((112, 30, 38), (34, 62, 48), (28, 44, 84), (104, 62, 30))[k]
    gold, cream = (210, 170, 92), (232, 220, 190)
    dark = tuple(int(c * 0.72) for c in base)
    im = Image.new("RGB", (w, h), dark)
    d = ImageDraw.Draw(im)
    d.rectangle((0, 0, w - 1, h - 1), outline=gold, width=8)
    for q in range(13):                                                         # a border of leaves and flowers
        for x in (34, w - 34):
            y = 40 + q * 68
            d.polygon([(x, y - 22), (x + 14, y), (x, y + 22), (x - 14, y)], fill=gold if q % 2 else (150, 170, 110))
    for q in range(6):
        for y in (34, h - 34):
            x = 102 + q * 62
            d.polygon([(x - 22, y), (x, y + 14), (x + 22, y), (x, y - 14)], fill=gold if q % 2 else (150, 170, 110))
    d.rectangle((64, 64, w - 65, h - 65), fill=base, outline=gold, width=6)
    rng = np.random.default_rng(70 + k)
    for _ in range(60):                                                         # a field of small flowers
        x, y = 90 + rng.random() * (w - 180), 90 + rng.random() * (h - 180)
        flower(d, x, y, 5, ((196, 120, 96), (176, 182, 140), (206, 190, 150))[rng.integers(3)])
    if k == 0:
        d.ellipse((86, 250, w - 86, 250 + w - 172), fill=dark, outline=gold, width=7)
        M.S.horse(d, 250, 545, 1.62, cream, 1)
        d.polygon(M.curve([(120, 545), (256, 528), (392, 545), (380, 566), (256, 580), (132, 566)]), fill=(86, 112, 66))
    elif k == 1:
        oak(d, 256, 640, 420, (128, 150, 84), (150, 108, 66))
        for q in range(9):
            x, y = 160 + q * 24, 400 - 60 * math.sin(q * 1.3) - 30
            d.ellipse((x - 8, y - 10, x + 8, y + 10), fill=gold)
    elif k == 2:
        for e in (-1, 1):                                                       # an open book, and stars over it
            d.polygon(M.curve([(256, 420), (256 + e * 70, 396), (256 + e * 156, 414)], closed=False) + [(256 + e * 156, 568)] + M.curve([(256 + e * 156, 568), (256 + e * 70, 548), (256, 574)], closed=False), fill=cream)
            for q in range(6):
                d.line((256 + e * 24, 446 + q * 19, 256 + e * 138, 436 + q * 19), fill=(140, 120, 92), width=5)
        d.line((256, 420, 256, 574), fill=gold, width=7)
        for x, y, r in ((256, 300, 34), (166, 340, 22), (346, 340, 22)):
            d.polygon([(x + (r if q % 2 == 0 else r * 0.42) * math.sin(math.pi * q / 5), y - (r if q % 2 == 0 else r * 0.42) * math.cos(math.pi * q / 5)) for q in range(10)], fill=gold)
    else:
        d.polygon(M.curve([(140, 470), (200, 452), (312, 452), (392, 424), (404, 440), (330, 512), (256, 540), (186, 512)]), fill=gold)             # the lamp of learning
        d.arc((96, 440, 190, 520), 60, 300, fill=gold, width=13)
        d.polygon([(226, 536), (286, 536), (320, 590), (192, 590)], fill=gold)
        d.polygon(M.curve([(396, 424), (372, 372), (400, 300), (424, 366), (420, 412)]), fill=(250, 160, 60))
        d.polygon(M.curve([(398, 420), (388, 382), (402, 344), (412, 386)]), fill=(255, 232, 150))
    word = ("HONOR", "GROWTH", "WISDOM", "LEARNING")[k]
    d.polygon([(96, 700), (416, 700), (392, 732), (416, 764), (96, 764), (120, 732)], fill=cream)
    d.text((256, 733), word, font=T.font(44), fill=dark, anchor="mm")
    a = np.asarray(im, np.float32)                                              # the weave: ribs across, threads along
    y, x = np.mgrid[0:h, 0:w]
    a = a * (0.9 + 0.09 * np.sin(y * math.pi / 2)[..., None] + 0.05 * np.sin(x * math.pi / 1.5)[..., None]) * (1 + 0.05 * C.noise(w, h, 90 + k, 5)[..., None])
    return Image.fromarray(np.clip(a, 0, 255).astype(np.uint8))


def flagstone():
    """Big worn slabs in offset rows, warm gray, each its own shade, with dark sunken joints."""
    n = 1024
    out = np.empty((n, n, 3), np.float32)
    out[:] = (84, 74, 62)
    rng = np.random.default_rng(15)
    noise = C.noise(n, n, 33, 9) * 7 + C.noise(n, n, 34, 60) * 5
    y = 0
    for r, H in enumerate((256, 204, 308, 256)):
        cuts, x = [], (0, 110, 60, 190)[r]
        for W in ((400, 260, 364), (300, 420, 304), (440, 330, 254), (280, 370, 374))[r]:
            cuts.append((x, W))
            x += W
        for x, W in cuts:
            tone = np.array((178, 162, 138), np.float32) * (0.88 + 0.2 * rng.random()) + rng.normal(0, 3, 3).mean() + np.array((1.0, 0.0, -1.0)) * rng.normal(0, 1)          # B2364: shades of one stone (linear color turned the tints pink and green)
            ys, xs = np.arange(y + 4, y + H - 4) % n, np.arange(x + 4, x + W - 4) % n
            edge = np.minimum(np.minimum(np.arange(H - 8), np.arange(H - 8)[::-1])[:, None], np.minimum(np.arange(W - 8), np.arange(W - 8)[::-1])[None])
            out[np.ix_(ys, xs)] = tone * (0.86 + 0.14 * np.clip(edge / 9, 0, 1))[..., None] + noise[np.ix_(ys, xs)][..., None]
        y += H
    return Image.fromarray(np.clip(out, 0, 255).astype(np.uint8))


def chips(base, cols, count, size, seed, squares=0):
    """A speckled floor that tiles both ways; squares > 0 lays it in that many tiles across, with fine joints."""
    n = 512
    rng = np.random.default_rng(seed)
    a = np.empty((n, n, 3), np.float32)
    a[:] = base
    if squares:
        s = n // squares
        for i in range(squares):
            for j in range(squares):
                a[i * s:(i + 1) * s, j * s:(j + 1) * s] *= 1 + 0.035 * ((i + j) % 2) - 0.02 * rng.random()
    im = Image.fromarray(np.clip(a + rng.normal(0, 2, (n, n, 1)), 0, 255).astype(np.uint8))
    d = ImageDraw.Draw(im)
    for _ in range(count):
        x, y, r, t = rng.random() * n, rng.random() * n, size * (0.4 + rng.random()), rng.random() * 3
        c = cols[rng.integers(len(cols))]
        P = [(r * (0.7 + 0.5 * rng.random()) * math.cos(t + q * 1.26), r * (0.6 + 0.4 * rng.random()) * math.sin(t + q * 1.26)) for q in range(5)]
        for ox in (-n, 0, n):
            for oy in (-n, 0, n):
                if -9 < x + ox < n + 9 and -9 < y + oy < n + 9:
                    d.polygon([(x + ox + u, y + oy + v) for u, v in P], fill=c)
    if squares:
        s = n // squares
        for q in range(squares):
            d.line((q * s, 0, q * s, n), fill=tuple(int(c * 0.8) for c in base), width=2)
            d.line((0, q * s, n, q * s), fill=tuple(int(c * 0.8) for c in base), width=2)
    return im


def main():
    im = Image.new("RGB", (2048, 1600))
    im.paste(meadow(), (0, 0))
    for k in range(4):
        im.paste(tapestry(k), (k * 512, 696))
    im.save(os.path.join(T.OUT, "town_halls_diff.jpg"), quality=90)
    flagstone().save(os.path.join(T.OUT, "town_flagstone_diff.jpg"), quality=89)
    chips((190, 208, 198), ((164, 188, 178), (214, 226, 218), (150, 176, 184)), 1300, 2.0, 4, 2).save(os.path.join(T.OUT, "town_vinyl_diff.jpg"), quality=89)
    # B2257: marble chips close together in pale cement, 1.6 m to a tile (sparse dark chips on gray read as gravel, build 3765)
    chips((168, 163, 153), ((134, 130, 126), (196, 190, 179), (178, 156, 132), (146, 150, 153), (186, 178, 166)), 5200, 3.4, 5).save(os.path.join(T.OUT, "town_terrazzo_diff.jpg"), quality=89)


if __name__ == "__main__":
    main()
