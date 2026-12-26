"""The City Museum's mural, fossils, wall charts and parquet floor (B1707), all original:
Assets/World/Art/Textures/Town/town_museum_diff.jpg    2048 x 2048
  top     2048 x 880   a mural: an evening in the age of the dinosaurs
  middle  2 x 560 x 800  two slabs of rock with a sea reptile and with ammonites and ferns; beside them, 904 x 800, a chart of time
  bottom  2 x 1016 x 340  how big a T. rex was beside a horse and a person, and how the horse grew over 50 million years
Assets/World/Art/Textures/Town/town_parquet_diff.jpg   1024 x 1024  an oak herringbone floor, tiles both ways

Run: python3 -I unity/Tools/world/make_museum.py   (needs numpy and pillow; deterministic)
"""
import importlib.util
import math
import os

import numpy as np
from PIL import Image, ImageDraw, ImageFilter

HERE = os.path.dirname(os.path.abspath(__file__))
_spec = importlib.util.spec_from_file_location("make_station", os.path.join(HERE, "make_station.py"))
S = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(S)
T = S.T
INK, PAPER = (58, 44, 34), (240, 230, 206)


def curve(pts, n=10, closed=True):
    """A smooth line through the points (Catmull-Rom)."""
    out, k = [], len(pts)
    for i in range(k if closed else k - 1):
        p = [pts[(i + q) % k] if closed else pts[min(k - 1, max(0, i + q))] for q in (-1, 0, 1, 2)]
        for j in range(n):
            t = j / n
            out.append(tuple(0.5 * (2 * p[1][a] + (p[2][a] - p[0][a]) * t + (2 * p[0][a] - 5 * p[1][a] + 4 * p[2][a] - p[3][a]) * t * t
                                    + (3 * p[1][a] - p[0][a] - 3 * p[2][a] + p[3][a]) * t ** 3) for a in (0, 1)))
    return out if closed else out + [pts[-1]]


# side views facing +x, feet at y 0, one unit = the animal's height at the hip (T. rex, triceratops) or shoulder (long-neck)
REX = [(-1.75, 1.02), (-1.2, 1.0), (-0.6, 1.08), (-0.1, 1.2), (0.4, 1.18), (0.72, 1.3), (0.9, 1.52), (1.12, 1.6), (1.42, 1.5), (1.56, 1.38),
       (1.52, 1.29), (1.2, 1.27), (1.05, 1.2), (0.92, 0.98), (0.6, 0.76), (0.2, 0.7), (-0.2, 0.72), (-0.7, 0.86), (-1.2, 0.94)]
REX_LEG = [(-0.32, 0.98), (0.12, 0.96), (0.24, 0.66), (0.06, 0.42), (-0.06, 0.2), (0.02, 0.06), (0.24, 0.03), (0.22, 0.0), (-0.14, 0.0), (-0.2, 0.22), (-0.12, 0.44), (-0.3, 0.66)]
TRI = [(-1.35, 0.42), (-1.0, 0.72), (-0.5, 1.02), (0.0, 1.06), (0.42, 0.94), (0.56, 1.3), (0.78, 1.36), (0.92, 1.0), (1.24, 0.72), (1.42, 0.5), (1.3, 0.4),
       (1.0, 0.44), (0.72, 0.42), (0.5, 0.36), (0.0, 0.32), (-0.5, 0.36), (-0.9, 0.5)]
LONG = [(-3.3, 0.55), (-2.4, 0.72), (-1.4, 1.02), (-0.6, 1.2), (0.1, 1.14), (0.7, 1.24), (1.2, 1.6), (1.6, 2.1), (1.95, 2.42), (2.3, 2.44), (2.42, 2.34),
        (2.1, 2.26), (1.84, 2.0), (1.5, 1.4), (1.1, 0.86), (0.6, 0.62), (0.0, 0.52), (-0.6, 0.58), (-1.3, 0.76), (-2.2, 0.58)]


def beast(im, kind, x, y, s, col, face=1, detail=True):
    """A dinosaur in color: the far legs, the body shaded from back to belly, stripes and an eye."""
    P = lambda pts, dx=0.0: [(x + face * (u + dx) * s, y - v * s) for u, v in pts]
    dark = tuple(int(c * 0.62) for c in col)
    pale = tuple(min(255, int(c * 1.28 + 14)) for c in col)
    d = ImageDraw.Draw(im)
    if kind == "rex":
        legs, body = [(-0.02, REX_LEG)], REX
        d.polygon(P(curve(REX_LEG), 0.26), fill=dark)
    else:
        body = TRI if kind == "tri" else LONG
        w, h = (0.15, 0.5) if kind == "tri" else (0.16, 0.75)
        leg = [(-w, h), (w, h), (w * 0.8, h * 0.4), (w * 0.95, 0.0), (-w * 0.85, 0.0), (-w * 0.7, h * 0.4)]
        a, b = (-0.62, 0.34) if kind == "tri" else (-0.62, 0.52)
        for q in (a + 0.24, b + 0.2):
            d.polygon(P(leg, q), fill=dark)
        legs = [(a, leg), (b, leg)]
    mask = Image.new("L", im.size, 0)
    md = ImageDraw.Draw(mask)
    md.polygon(P(curve(body)), fill=255)
    for dx, lg in legs:
        md.polygon(P(curve(lg)) if kind == "rex" else P(lg, dx), fill=255)
    hi = max(v for _, v in body)
    x0, x1 = sorted((x - face * 3.5 * s, x + face * 2.6 * s))
    box = [int(max(0, x0)), int(max(0, y - hi * s - 4)), int(min(im.width, x1)), int(min(im.height, y + 4))]
    lum = np.asarray(mask.crop(box).filter(ImageFilter.GaussianBlur(s * 0.11)), dtype=np.float32) / 255
    up = np.clip(np.roll(lum, int(s * 0.12), 0) - np.roll(lum, -int(s * 0.12), 0), -1, 1)[..., None]               # lit from above
    c, p, k = (np.array(v, dtype=np.float32) for v in (col, pale, dark))
    rgb = np.where(up < 0, c + (p - c) * -up, c + (k - c) * up)
    skin = Image.fromarray(np.clip(rgb, 0, 255).astype(np.uint8))
    if detail:
        sd = ImageDraw.Draw(skin)
        for q in range(16):                                                                      # soft stripes over the back
            u = -1.5 + q * 0.19
            sx, sy = x + face * u * s - box[0], y - 1.3 * s - box[1]
            sd.line([(sx, sy), (sx + face * 0.05 * s, sy + 0.42 * s)], fill=dark, width=max(2, int(s * 0.035)))
        skin = Image.blend(Image.fromarray(np.clip(rgb, 0, 255).astype(np.uint8)), skin.filter(ImageFilter.GaussianBlur(s * 0.012)), 0.45)
    im.paste(skin, box[:2], mask.crop(box))
    d = ImageDraw.Draw(im)
    if kind == "rex":
        d.line(P([(1.02, 1.36), (1.3, 1.33), (1.52, 1.34)]), fill=dark, width=max(2, int(s * 0.02)))
        for q in range(9):
            d.polygon(P([(1.12 + q * 0.045, 1.335), (1.145 + q * 0.045, 1.335), (1.132 + q * 0.045, 1.30)]), fill=(250, 246, 230))
        d.polygon(P(curve([(0.72, 0.98), (0.86, 0.9), (0.98, 0.94), (0.97, 0.9), (0.86, 0.84), (0.7, 0.9)])), fill=dark)
        e = (1.12, 1.47)
    elif kind == "tri":
        d.line(P(curve([(0.62, 1.28), (0.66, 1.0), (0.78, 0.74)], closed=False)), fill=dark, width=max(2, int(s * 0.03)))
        for a, b in (((0.86, 0.96), (1.34, 1.3)), ((0.94, 0.94), (1.46, 1.18)), ((1.24, 0.7), (1.34, 0.9))):
            d.polygon(P([(a[0] - 0.045, a[1]), (a[0] + 0.045, a[1] - 0.05), b]), fill=(236, 226, 198))
        e = (0.98, 0.78)
    else:
        e = (2.24, 2.38)
    ex, ey = P([e])[0]
    r = max(2, s * 0.022)
    d.ellipse((ex - r, ey - r, ex + r, ey + r), fill=(250, 214, 90))
    d.ellipse((ex - r / 2, ey - r / 2, ex + r / 2, ey + r / 2), fill=(20, 16, 12))


def palm(d, x, y, h, col):
    """A tree fern: a rough trunk and arching fronds with leaflets."""
    d.line(curve([(x, y), (x + h * 0.05, y - h * 0.4), (x, y - h * 0.8)], closed=False), fill=(74, 54, 42), width=max(4, int(h * 0.06)))
    for k in range(11):
        a = math.pi * (0.02 + 0.96 * k / 10)
        L = h * (0.52 + 0.08 * math.sin(k * 2.1))
        tip = (x + L * math.cos(a), y - h * 0.8 - L * 0.62 * math.sin(a) + L * 0.38)
        mid = (x + L * 0.55 * math.cos(a), y - h * 0.8 - L * 0.72 * math.sin(a) - L * 0.05)
        ln = curve([(x, y - h * 0.8), mid, tip], 12, False)
        d.line(ln, fill=col, width=max(2, int(h * 0.014)))
        for q, (px, py) in enumerate(ln[2:]):
            w = h * 0.11 * math.sin(math.pi * (q + 2) / (len(ln) + 2))
            for s_ in (-1, 1):
                d.line([(px, py), (px + s_ * w * 0.5 + (tip[0] - x) * 0.05, py + w)], fill=col if s_ > 0 else tuple(int(c * 0.8) for c in col), width=max(2, int(h * 0.012)))


def fern(d, x, y, s, col, n=9):
    for k in range(n):
        a = math.pi * (0.08 + 0.84 * k / (n - 1))
        ln = curve([(x, y), (x + s * 0.5 * math.cos(a), y - s * 0.75 * math.sin(a)), (x + s * math.cos(a), y - s * 0.72 * math.sin(a))], 10, False)
        for q, (px, py) in enumerate(ln):
            w = s * 0.15 * (1 - q / len(ln))
            d.line([(px - w, py + w * 0.6), (px, py), (px + w, py + w * 0.6)], fill=col, width=max(2, int(s * 0.022)))


def mural():
    w, h = 3072, 1320
    y_ = np.linspace(0, 1, h)[:, None, None]
    top, mid, low = (np.array(c, dtype=np.float32) for c in ((74, 118, 158), (246, 196, 132), (252, 226, 170)))
    sky = np.where(y_ < 0.42, top + (mid - top) * (y_ / 0.42), mid + (low - mid) * ((y_ - 0.42) / 0.58))
    im = Image.fromarray(np.broadcast_to(sky, (h, w, 3)).astype(np.uint8))
    d = ImageDraw.Draw(im)
    d.ellipse((1980, 330, 2200, 550), fill=(255, 244, 206))
    for k in range(16):                                                                          # long evening clouds
        cx, cy, cw = 200 + k * 211 % 2900, 90 + (k * 97) % 330, 170 + (k * 53) % 190
        d.ellipse((cx - cw, cy - 12, cx + cw, cy + 14), fill=(250, 214, 168))
        d.ellipse((cx - cw * 0.6, cy - 26, cx + cw * 0.5, cy + 8), fill=(252, 224, 186))
    im = im.filter(ImageFilter.GaussianBlur(5))
    d = ImageDraw.Draw(im)
    for k in range(13):                                                                          # the smoking volcano
        r = 40 + k * 13
        cx, cy = 820 + k * 46 + 14 * math.sin(k * 1.9), 318 - k * 21
        d.ellipse((cx - r * 1.3, cy - r, cx + r * 1.3, cy + r), fill=(150 + k * 5, 128 + k * 5, 128 + k * 4))
    d.polygon(curve([(260, 800), (560, 610), (740, 380), (790, 330), (860, 330), (910, 380), (1120, 600), (1500, 800)], closed=False), fill=(126, 104, 120))
    d.polygon([(826, 332), (860, 332), (905, 378), (1110, 596), (1480, 800), (1080, 800), (900, 520)], fill=(104, 84, 104))
    d.polygon([(800, 332), (850, 332), (842, 420), (862, 500), (836, 560), (820, 440)], fill=(244, 116, 52))
    T.ridge(d, w, h, 760, 150, 51, (142, 132, 128), 260, True)
    T.ridge(d, w, h, 800, 90, 52, (112, 124, 104), 230)
    d.rectangle((0, 830, w, 1010), fill=(238, 200, 146))                                         # the lake, with the sun on it
    for k in range(60):
        yy = 834 + k * 3
        a, b = (k * 367) % w, 60 + (k * 71) % 260
        d.line((a, yy, a + b, yy), fill=(150, 160, 150) if k % 3 else (255, 240, 200), width=3)
    for k in range(24):
        yy = 836 + k * 7
        d.line((2090 - 20 - k * 4, yy, 2090 + 20 + k * 4, yy), fill=(255, 244, 206), width=4)
    d.polygon(curve([(-20, 900), (400, 868), (900, 906), (1400, 948), (1900, 990), (2500, 940), (3100, 880), (3100, 1340), (-20, 1340)]), fill=(118, 132, 74))
    for k in range(26):                                                                          # a far forest edge
        x = 40 + k * 60 if k < 13 else 2300 + (k - 13) * 62
        T.tree(d, x, 912 + 10 * (k % 3) + (20 if k > 12 else 0), 130 + 46 * (k % 4), (74, 100, 76))
    beast(im, "long", 1260, 1030, 235, (132, 118, 104), 1)
    beast(im, "long", 760, 985, 140, (146, 130, 112), 1, False)
    d = ImageDraw.Draw(im)
    for x, y, s in ((1500, 180, 90), (1720, 120, 62), (2440, 210, 74)):                              # flying reptiles
        d.polygon(curve([(x - s, y - s * 0.12), (x - s * 0.45, y - s * 0.3), (x, y - s * 0.02), (x + s * 0.5, y - s * 0.34), (x + s, y - s * 0.2),
                         (x + s * 0.45, y + s * 0.02), (x + s * 0.1, y + s * 0.16), (x - s * 0.4, y + s * 0.04)]), fill=(92, 72, 74))
        d.polygon([(x + s * 0.02, y), (x + s * 0.34, y + s * 0.08), (x + s * 0.02, y + s * 0.12), (x - s * 0.2, y + s * 0.02)], fill=(92, 72, 74))
    for x, y, hh in ((2010, 1010, 330), (2140, 1030, 250), (90, 1040, 460), (300, 1010, 330)):
        palm(d, x, y, hh, (62, 104, 66))
    d.polygon(curve([(-20, 1080), (600, 1050), (1300, 1110), (2000, 1090), (2600, 1040), (3100, 1070), (3100, 1360), (-20, 1360)]), fill=(98, 118, 58))
    beast(im, "tri", 640, 1200, 215, (134, 112, 82), 1)
    beast(im, "tri", 1130, 1170, 130, (150, 124, 90), -1, False)
    beast(im, "rex", 2480, 1215, 420, (150, 96, 56), -1)
    d = ImageDraw.Draw(im)
    for k in range(34):
        x = 30 + k * 93 + 20 * math.sin(k * 1.7)
        fern(d, x, 1330, 110 + 34 * (k % 4), ((58, 92, 48), (74, 112, 54), (46, 80, 52))[k % 3])
    palm(d, 2985, 1290, 620, (54, 96, 58))
    im = im.resize((2048, 880), Image.LANCZOS)
    return im


def rock(w, h, seed, base):
    rng = np.random.default_rng(seed)
    a = np.zeros((h, w), dtype=np.float32)
    for n, g in ((4, 26), (12, 16), (48, 9), (160, 6)):
        t = Image.fromarray((rng.random((max(2, n * h // w), n)) * 255).astype(np.uint8)).resize((w, h), Image.BICUBIC)
        a += (np.asarray(t, dtype=np.float32) / 255 - 0.5) * 2 * g
    a += 5 * np.sin(np.linspace(0, 46, h))[:, None] + rng.normal(0, 3, (h, w))
    return Image.fromarray(np.clip(np.array(base)[None, None] + a[..., None], 0, 255).astype(np.uint8))


def relief(im, draw, col, lift=5):
    """Draws a shape into a mask and lays it on the rock in bone color, lit from the top left."""
    mask = Image.new("L", im.size, 0)
    draw(ImageDraw.Draw(mask))
    soft = np.asarray(mask.filter(ImageFilter.GaussianBlur(2.2)), dtype=np.float32) / 255
    lit = (np.roll(np.roll(soft, -lift, 0), -lift, 1) - np.roll(np.roll(soft, lift, 0), lift, 1))[..., None]
    a = np.asarray(im, dtype=np.float32)
    m = np.asarray(mask, dtype=np.float32)[..., None] / 255
    a = a * (1 - m) + np.array(col, dtype=np.float32) * m
    return Image.fromarray(np.clip(a + lit * 58, 0, 255).astype(np.uint8))


def slab_reptile():
    """A sea reptile (an ichthyosaur) curled on a dark slab: long beak with teeth, big ringed eye, ribs, paddles, tail."""
    w, h = 560, 800
    im = rock(w, h, 71, (112, 100, 88))
    sp = curve([(300, 150), (366, 250), (372, 370), (318, 480), (232, 560), (170, 640), (150, 720)], 16, False)

    def bones(d):
        d.polygon(curve([(330, 176), (270, 204), (196, 176), (60, 86), (52, 74), (68, 74), (210, 112), (276, 92), (330, 112)]), fill=255)
        n = len(sp)
        for i in range(0, n - 1, 2):
            (x, y), (x2, y2) = sp[i], sp[i + 1]
            r = 13 * (1 - 0.72 * i / n)
            d.ellipse((x - r, y - r * 0.8, x + r, y + r * 0.8), fill=255)
            L = math.hypot(x2 - x, y2 - y) or 1
            nx, ny = -(y2 - y) / L, (x2 - x) / L
            f = i / n
            if 0.05 < f < 0.62:
                rib = 118 * math.sin(math.pi * (f + 0.1) / 0.8)
                d.line(curve([(x, y), (x + nx * rib * 0.6 + (x2 - x) / L * 20, y + ny * rib * 0.6 + (y2 - y) / L * 20), (x + nx * rib + (x2 - x) / L * 54, y + ny * rib + (y2 - y) / L * 54)], 8, False), fill=235, width=6)
            d.line((x - nx * r, y - ny * r, x - nx * (r + 26 * (1 - f)), y - ny * (r + 26 * (1 - f))), fill=235, width=6)
        d.polygon(curve([(150, 700), (92, 770), (120, 716), (74, 660), (150, 690)]), fill=255)
        for bx, by, a0 in ((262, 316, 2.5), (218, 540, 2.2)):                                    # paddles of little plates
            for r_ in range(6):
                for q in range(5 - r_ // 2):
                    a = a0 + (q - 2) * 0.16
                    px, py = bx + (26 + r_ * 17) * math.cos(a), by + (26 + r_ * 17) * math.sin(a)
                    d.ellipse((px - 8 + r_ * 0.6, py - 7 + r_ * 0.5, px + 8 - r_ * 0.6, py + 7 - r_ * 0.5), fill=240)
    im = relief(im, bones, (214, 190, 148))
    d = ImageDraw.Draw(im)
    d.line([(74, 82), (200, 142), (270, 156)], fill=(92, 76, 60), width=5)
    for q in range(17):
        x, y = 88 + q * 9.4, 87 + q * 4.6
        d.polygon([(x, y), (x + 6, y + 3), (x + 1, y + 13)], fill=(244, 232, 204))
    d.ellipse((248, 112, 302, 164), fill=(88, 72, 58), outline=(236, 216, 174), width=6)
    d.ellipse((264, 127, 286, 149), fill=(50, 40, 34))
    return im


def slab_shells():
    """Ammonites with ribbed coils, fern leaves and a small fish on a pale slab."""
    w, h = 560, 800
    im = rock(w, h, 83, (176, 154, 118))

    def fronds(d):
        for x, y, a, s in ((90, 760, -1.15, 330), (470, 420, -1.9, 260), (330, 780, -0.8, 230)):
            for q in range(18):
                f = q / 17
                px, py = x + s * f * math.cos(a), y + s * f * math.sin(a)
                L = 58 * (1 - f) + 8
                for e in (-1, 1):
                    d.line((px, py, px + L * math.cos(a + e * 0.95), py + L * math.sin(a + e * 0.95)), fill=230, width=9)
            d.line((x, y, x + s * math.cos(a), y + s * math.sin(a)), fill=255, width=6)
    im = relief(im, fronds, (104, 84, 60), 2)
    for cx, cy, R, col in ((190, 210, 150, (150, 108, 66)), (400, 560, 112, (186, 146, 96)), (430, 170, 64, (140, 100, 64)), (120, 500, 54, (168, 126, 80))):
        im = relief(im, lambda d: d.ellipse((cx - R, cy - R, cx + R, cy + R), fill=255), col, 6)
        d = ImageDraw.Draw(im)
        dark, pale = tuple(int(c * 0.55) for c in col), tuple(min(255, int(c * 1.35)) for c in col)
        rad = lambda t: R * math.exp(-0.19 * t)
        for q in range(150):                                                                     # ribs across each turn of the shell
            t = q * 0.125
            a, r0, r1 = t, rad(t), rad(t + 2 * math.pi)
            for dt, c in ((0, dark), (0.05, pale)):
                d.line((cx + r1 * 1.04 * math.cos(a + dt), cy + r1 * 1.04 * math.sin(a + dt), cx + r0 * 0.98 * math.cos(a + dt + 0.1), cy + r0 * 0.98 * math.sin(a + dt + 0.1)),
                       fill=c, width=max(1, int(R * 0.022 * r0 / R + 0.6)))
        d.line([(cx + rad(t / 12) * math.cos(t / 12), cy + rad(t / 12) * math.sin(t / 12)) for t in range(270)], fill=tuple(int(c * 0.4) for c in col), width=max(2, int(R * 0.035)))
    return im


def chart_time():
    """A chart of the ages of life, from the first shells to horses and people."""
    w, h = 904, 800
    im = Image.new("RGB", (w, h), PAPER)
    d = ImageDraw.Draw(im)
    d.rectangle((0, 0, w, 96), fill=(40, 74, 66))
    d.text((w / 2, 50), "THE STORY OF LIFE", font=T.font(58), fill=(250, 240, 214), anchor="mm")
    rows = (("PEOPLE", "300,000 years ago", (226, 178, 84)), ("HORSES", "55 million years ago", (206, 134, 74)), ("T. REX", "68 million years ago", (168, 84, 60)),
            ("FLYING REPTILES", "225 million years ago", (120, 96, 130)), ("TREE FERNS", "360 million years ago", (84, 130, 84)), ("SHELLS AND FISH", "530 million years ago", (72, 128, 156)))
    for k, (a, b, c) in enumerate(rows):
        y = 112 + k * 114
        d.rounded_rectangle((20, y, w - 20, y + 104), 14, fill=c)
        d.rounded_rectangle((28, y + 8, 268, y + 96), 10, fill=(250, 242, 220))
        d.text((300, y + 36), a, font=T.font(44), fill=(255, 250, 236), anchor="lm")
        d.text((300, y + 78), b, font=T.font(30, False), fill=(255, 244, 222), anchor="lm")
        cx, by = 148, y + 90
        if k == 0:
            person(d, cx, by, 74, INK)
        elif k == 1:
            S.horse(d, cx, by, 0.52, INK, 1)
        elif k == 2:
            for lg in (REX, REX_LEG):
                d.polygon([(cx - 6 + u * 46, by - v * 46) for u, v in curve(lg)], fill=INK)
        elif k == 3:
            d.polygon(curve([(cx - 96, by - 42), (cx - 40, by - 64), (cx, by - 40), (cx + 48, by - 70), (cx + 100, by - 54), (cx + 40, by - 32), (cx + 8, by - 20), (cx - 40, by - 30)]), fill=INK)
        elif k == 4:
            palm(d, cx, by, 78, INK)
        else:
            d.polygon(curve([(cx - 100, by - 62), (cx - 70, by - 44), (cx - 10, by - 66), (cx + 26, by - 42), (cx - 10, by - 20), (cx - 70, by - 38), (cx - 100, by - 22)]), fill=INK)
            d.ellipse((cx + 42, by - 70, cx + 96, by - 16), fill=INK)
            d.arc((cx + 54, by - 58, cx + 84, by - 28), 0, 300, fill=(250, 242, 220), width=4)
    return im


def person(d, x, y, s, col):
    """A standing person in a hat, s high."""
    d.ellipse((x - s * 0.07, y - s, x + s * 0.07, y - s * 0.84), fill=col)
    d.ellipse((x - s * 0.13, y - s * 0.965, x + s * 0.13, y - s * 0.925), fill=col)
    d.polygon(curve([(x - s * 0.13, y - s * 0.8), (x, y - s * 0.84), (x + s * 0.13, y - s * 0.8), (x + s * 0.17, y - s * 0.44), (x + s * 0.1, y - s * 0.46), (x + s * 0.1, y),
                     (x + s * 0.02, y), (x, y - s * 0.42), (x - s * 0.02, y), (x - s * 0.1, y), (x - s * 0.1, y - s * 0.46), (x - s * 0.17, y - s * 0.44)], 5), fill=col)


def chart_size():
    w, h = 1016, 340
    im = Image.new("RGB", (w, h), PAPER)
    d = ImageDraw.Draw(im)
    d.rectangle((0, 0, w, 58), fill=(140, 62, 44))
    d.text((24, 30), "HOW BIG WAS T. REX?", font=T.font(38), fill=(250, 240, 214), anchor="lm")
    for k in range(5):                                                                           # a grid line every yard
        y = 300 - k * 53
        d.line((20, y, w - 20, y), fill=(208, 192, 158), width=2)
        d.text((w - 24, y - 12), "%d FT" % (k * 3), font=T.font(17), fill=(140, 116, 86), anchor="rm")
    beast(im, "rex", 330, 300, 146, (150, 96, 56), 1)
    d = ImageDraw.Draw(im)
    S.horse(d, 730, 300, 0.92, (96, 60, 40), 1)
    person(d, 890, 300, 103, INK)
    for x, t in ((330, "T. REX"), (730, "HORSE"), (890, "YOU")):
        d.text((x, 321), t, font=T.font(24), fill=INK, anchor="mm")
    return im


def chart_horse():
    w, h = 1016, 340
    im = Image.new("RGB", (w, h), PAPER)
    d = ImageDraw.Draw(im)
    d.rectangle((0, 0, w, 58), fill=(44, 78, 116))
    d.text((24, 30), "HOW THE HORSE GREW", font=T.font(38), fill=(250, 240, 214), anchor="lm")
    d.rectangle((20, 280, w - 20, 284), fill=(150, 122, 86))
    for x, s, col, t in ((110, 0.42, (150, 104, 66), "55 MILLION"), (300, 0.66, (140, 92, 56), "35 MILLION"), (530, 1.0, (124, 78, 48), "15 MILLION"), (810, 1.28, (100, 60, 40), "TODAY")):
        S.horse(d, x, 280, s, col, 1)
        d.text((x, 300), t, font=T.font(24), fill=INK, anchor="mm")
        if t != "TODAY":
            d.text((x, 323), "YEARS AGO", font=T.font(17), fill=(130, 104, 76), anchor="mm")
    return im


def parquet():
    """Oak herringbone: blocks of 256 x 64, each with its own shade, grain and a thin dark joint; tiles at 1024."""
    n, L, B = 1024, 256, 64
    rng = np.random.default_rng(29)
    grain = np.asarray(Image.fromarray((rng.random((512, 24)) * 255).astype(np.uint8)).resize((n, 1024), Image.BICUBIC), dtype=np.float32) / 255 - 0.5
    out = np.zeros((n, n, 3), dtype=np.float32)
    out[:] = (70, 44, 26)
    for k in range(-24, 24):                                                                     # stairs of blocks: one lying, one standing
        for j in range(-6, 7):
            for way in (0, 1):
                x, y = k * B + j * 2 * L, k * B
                a, b = (L, B) if way == 0 else (B, L)
                if way:
                    x, y = x - B, y - 0
                key = ((x % n) * 7 + (y % n) * 13 + way * 5) % 9973
                r2 = np.random.default_rng(key)
                tone = np.array((176, 124, 76), dtype=np.float32) * (0.84 + 0.3 * r2.random())
                gx, gy = r2.integers(0, n - L), r2.integers(0, n - L)
                g = grain[gy:gy + B, gx:gx + L]
                g = g if way == 0 else g.T
                ys, xs = (np.arange(y + 1, y + b - 1) % n), (np.arange(x + 1, x + a - 1) % n)
                out[np.ix_(ys, xs)] = tone + g[1:b - 1, 1:a - 1, None] * 52
    return Image.fromarray(np.clip(out, 0, 255).astype(np.uint8))


def main():
    im = Image.new("RGB", (2048, 2048), (60, 48, 38))
    im.paste(mural(), (0, 0))
    im.paste(slab_reptile(), (0, 892))
    im.paste(slab_shells(), (572, 892))
    im.paste(chart_time(), (1144, 892))
    im.paste(chart_size(), (0, 1704))
    im.paste(chart_horse(), (1028, 1704))
    im.save(os.path.join(T.OUT, "town_museum_diff.jpg"), quality=91)
    parquet().save(os.path.join(T.OUT, "town_parquet_diff.jpg"), quality=90)


if __name__ == "__main__":
    main()
