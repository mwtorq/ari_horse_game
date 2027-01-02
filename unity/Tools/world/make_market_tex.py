"""The Market Hall's produce and the bars' bottles (B2544, B2545), drawn here so nothing is copied from a real brand.

town_market_diff.jpg: 4 x 4 cells, each the skin of one thing, around it from left to right and from its foot up (wrapped() in
build_landmarks.py lays it on). town_bottles_diff.jpg: eight bottles side by side, each all the way around with its label in the middle.
python3 -I make_market_tex.py <Assets/World/Art>
"""
import math
import os
import sys

import numpy as np
from PIL import Image, ImageDraw, ImageFilter, ImageFont

S = 256
OUT = os.path.join(sys.argv[1], "Textures", "Town")
FONTS = [p for p in ("/usr/share/fonts/truetype/dejavu/DejaVuSerif-Bold.ttf", "/usr/share/fonts/truetype/liberation/LiberationSerif-Bold.ttf") if os.path.exists(p)]
V, U = np.mgrid[0:S, 0:S].astype(np.float32) / S
V = 1 - V                                                       # 0 at the foot, 1 at the top


def noise(seed, bx, by=None, w=S, h=S):
    """Soft noise that meets itself left to right, mean 0 and spread 1."""
    by = bx if by is None else by
    n = np.random.default_rng(seed).random((max(2, round(h / by)), max(3, round(w / bx)))).astype(np.float32)
    im = Image.fromarray(np.hstack([n, n, n])).resize((3 * w, h), Image.BICUBIC)
    a = np.asarray(im, np.float32)[:, w:2 * w]
    return (a - a.mean()) / max(a.std(), 1e-3)


def mix(a, b, t):
    t = np.clip(t, 0, 1)[..., None]
    return a * (1 - t) + b * t


def col(*c):
    return np.ones((S, S, 3), np.float32) * np.array(c, np.float32)


def shade(im, a):
    return im * a[..., None]


def orange(seed, a=(204, 120, 52), b=(214, 142, 72)):
    im = mix(col(*a), col(*b), 0.5 + 0.3 * noise(seed, 40))
    im = shade(im, 1 + 0.05 * noise(seed + 1, 4) + 0.02 * noise(seed + 2, 2))
    return mix(im, col(98, 104, 46), (V - 0.965) * 40)


def apple(seed, a, b):
    st = noise(seed, 6, 90)
    im = mix(col(*b), col(*a), 0.62 + 0.26 * noise(seed + 1, 70, 110) + 0.10 * st)
    im = mix(im, col(*b), (V - 0.84) * 3.2)
    sp = noise(seed + 2, 3)
    im = mix(im, col(226, 202, 150), (sp - 2.1) * 0.7)
    return mix(im, col(92, 74, 42), (V - 0.955) * 40)


def potato(seed):
    im = mix(col(158, 124, 82), col(184, 150, 104), 0.5 + 0.35 * noise(seed, 30) + 0.15 * noise(seed + 1, 5))
    im = mix(im, col(112, 84, 54), (noise(seed + 2, 13) - 1.7) * 0.9)
    return shade(im, 1 + 0.04 * noise(seed + 3, 2))


def cabbage(seed):
    """Big leaves folded over one another, each with a pale rib and veins off it."""
    im = Image.new("RGB", (3 * S, S), (128, 156, 92))
    d = ImageDraw.Draw(im)
    rng = np.random.default_rng(seed)
    for k in range(6):
        for o in (0, S, 2 * S):
            x, tone = o + k * S / 6 * 1.0, 0.86 + 0.24 * ((k * 5) % 6) / 5
            c = tuple(int(v * tone) for v in (136, 166, 98))
            d.polygon([(x - 44, S), (x - 54, 130), (x - 34, 40), (x, 0), (x + 34, 40), (x + 54, 130), (x + 44, S)], fill=c, outline=tuple(int(v * 0.72) for v in c))
            rib = tuple(int(v) for v in (198, 212, 168))
            d.polygon([(x - 7, S), (x - 1, 20), (x + 1, 20), (x + 7, S)], fill=rib)
            for j in range(6):
                y = 220 - j * 34
                for s in (-1, 1):
                    d.line([(x, y), (x + s * 24, y - 26), (x + s * 44, y - 38)], fill=tuple(int(v * 1.14) for v in c), width=2)
    a = np.asarray(im.filter(ImageFilter.GaussianBlur(0.8)), np.float32)[:, S:2 * S]
    return shade(a, 1 + 0.05 * noise(seed, 12))


def carrot(seed):
    im = mix(col(196, 110, 52), col(210, 132, 68), 0.5 + 0.35 * noise(seed, 60, 14))
    im = mix(im, col(150, 76, 30), (noise(seed + 1, 50, 3) - 1.15) * 0.55)
    return mix(im, col(108, 118, 60), (V - 0.95) * 14)


def crust(seed):
    im = mix(col(196, 138, 74), col(140, 82, 40), 0.45 + 0.34 * noise(seed, 42) + 0.12 * noise(seed + 1, 7))
    top = np.abs(U - 0.5) * 2
    cut = np.abs(((V * 5.0 + 1.1 * (U - 0.5)) % 1) - 0.5)
    im = mix(im, col(226, 190, 132), np.clip((0.15 - cut) * 9, 0, 1) * np.clip((0.3 - top) * 8, 0, 1))
    return mix(im, col(238, 224, 196), (noise(seed + 2, 9) - 0.7) * 0.35 * (1 - top))


def rind(seed, a, b):
    im = mix(col(*a), col(*b), 0.5 + 0.3 * noise(seed, 34) + 0.14 * noise(seed + 1, 5))
    return shade(im, 1 - 0.06 * (np.sin(V * 90) > 0.8))


def sausage(seed):
    im = mix(col(126, 68, 52), col(150, 90, 68), 0.5 + 0.3 * noise(seed, 30))
    im = mix(im, col(206, 170, 146), (noise(seed + 1, 7) - 1.3) * 0.5)
    return shade(im, 0.9 + 0.1 * np.sin(np.pi * V))


def meat(seed):
    im = mix(col(138, 62, 54), col(160, 84, 72), 0.5 + 0.34 * noise(seed, 40, 16))
    im = mix(im, col(226, 206, 188), (noise(seed + 1, 46, 10) - 1.0) * 1.1)
    return mix(im, col(232, 216, 196), (np.abs(U - 0.5) - 0.43) * 30)


def powder(seed, c):
    a = np.array(c, np.float32)
    return shade(col(*a), 1 + 0.07 * noise(seed, 26) + 0.05 * noise(seed + 1, 3))


def sacking(seed):
    w = 0.9 + 0.1 * np.sign(np.sin(U * 2 * np.pi * 42) * np.sin(V * 2 * np.pi * 42))
    return shade(col(176, 150, 108), w * (1 + 0.05 * noise(seed, 24)))


def font(px):
    return ImageFont.truetype(FONTS[0], px)


def cards_and_fish():
    """Two slates with a chalked price above, and the skin of a fish below: its pale belly at the edges and its dark back in the middle."""
    im = Image.new("RGB", (S, S), (54, 58, 56))
    d = ImageDraw.Draw(im)
    for k, (a, b) in enumerate((("$2", "a pound"), ("3 for", "$1"))):
        x = k * 128
        d.rectangle([x, 0, x + 127, 127], fill=(124, 88, 56))
        d.rectangle([x + 9, 9, x + 118, 118], fill=(50, 54, 53))
        for t, cy, px in ((a, 46, 34 if k else 42), (b, 92, 32 if k else 21)):
            bb = d.textbbox((0, 0), t, font=font(px))
            d.text((x + 64 - (bb[0] + bb[2]) / 2, cy - (bb[1] + bb[3]) / 2), t, font=font(px), fill=(226, 224, 212))
    a = np.asarray(im.filter(ImageFilter.GaussianBlur(0.6)), np.float32).copy()
    back = 1 - np.abs(U - 0.5) * 2
    f = mix(col(198, 200, 192), col(74, 88, 92), (back - 0.52) * 3.2 + 0.1 * noise(151, 20))
    sc = np.sin(U * 2 * np.pi * 26 + np.pi * np.floor(V * 64)) * np.sin(V * 2 * np.pi * 32)
    f = shade(f, 1 + 0.07 * sc + 0.03 * noise(152, 8))
    f = mix(f, col(60, 70, 74), (noise(153, 9) - 1.5) * 0.8 * (back > 0.6))
    g = np.exp(-(((V - 0.125) / 0.008) ** 2)) * (np.abs(U - 0.5) > 0.1)                      # the gill's edge, near the head
    f = mix(f, col(120, 84, 78), g * 0.7)
    for c in (0.27, 0.73):
        e = np.hypot((U - c) * 1.0, (V - 0.062) * 2.0)
        f = mix(f, col(206, 190, 130), (0.034 - e) * 90)
        f = mix(f, col(24, 24, 26), (0.020 - e) * 120)
    a[S // 2:] = f[S // 2:]
    return a


def sheet():
    cells = [orange(1), apple(11, (146, 50, 42), (182, 116, 70)), orange(21, (212, 186, 92), (222, 202, 122)), apple(31, (138, 156, 86), (172, 180, 112)),
             apple(41, (168, 62, 46), (178, 84, 56)), cabbage(51), potato(61), carrot(71),
             crust(81), rind(91, (214, 168, 84), (226, 188, 112)), rind(101, (220, 208, 180), (232, 224, 202)), sausage(111),
             meat(121), powder(131, (164, 74, 40)), powder(141, (196, 148, 62)), cards_and_fish()]
    out = np.zeros((4 * S, 4 * S, 3), np.float32)
    for k, c in enumerate(cells):
        out[(k // 4) * S:(k // 4 + 1) * S, (k % 4) * S:(k % 4 + 1) * S] = c
    Image.fromarray(np.clip(out, 0, 255).astype(np.uint8)).save(os.path.join(OUT, "town_market_diff.jpg"), quality=90)


BOTTLES = (                      # glass, lit glass, share filled, paper, ink, name, cap
    ((44, 66, 46), (92, 124, 78), 0.60, (226, 214, 186), (96, 44, 40), "RESERVE", (92, 44, 42)),
    ((104, 60, 30), (182, 118, 58), 0.72, (222, 206, 168), (62, 48, 40), "OLD OAK", (48, 42, 40)),
    ((150, 160, 158), (206, 214, 210), 0.66, (206, 216, 218), (60, 84, 112), "JUNIPER", (168, 170, 170)),
    ((58, 38, 30), (116, 74, 50), 0.64, (62, 52, 46), (212, 178, 110), "DARK RUM", (168, 136, 74)),
    ((70, 36, 38), (128, 66, 62), 0.58, (232, 224, 206), (72, 56, 52), "ROUGE", (70, 46, 44)),
    ((168, 112, 48), (218, 168, 92), 0.78, (236, 226, 200), (128, 84, 40), "HONEY", (196, 160, 92)),
    ((70, 88, 58), (134, 152, 102), 0.62, (206, 200, 168), (66, 82, 56), "VERDE", (60, 78, 58)),
    ((120, 74, 40), (190, 136, 82), 0.55, (210, 190, 152), (110, 48, 40), "MESA", (150, 60, 48)),
)


def bottles():
    """Each strip goes once around a bottle: dark edges where glass is thick, two soft window streaks either side of a paper label."""
    w, h = 128, 512
    im = Image.new("RGB", (8 * w, h))
    u = (np.arange(w, dtype=np.float32) + 0.5) / w
    v = 1 - (np.arange(h, dtype=np.float32) + 0.5) / h
    for k, (ga, gb, fill, paper, ink, name, cap) in enumerate(BOTTLES):
        a, b = np.array(ga, np.float32), np.array(gb, np.float32)
        glow = 0.30 + 0.28 * np.cos(4 * np.pi * (u - 0.5)) ** 2
        t = np.tile(glow, (h, 1)) * np.where(v < fill, 1.0, 1.35)[:, None]
        t *= (1 - 0.55 * np.clip((0.05 - v) * 20, 0, 1))[:, None]                          # the thick foot
        t = t + np.where(np.abs(v - fill) < 0.006, 0.3, 0)[:, None]                         # the line of the liquid
        for c, s, g in ((0.29, 0.018, 0.75), (0.74, 0.03, 0.4), (0.99, 0.02, 0.4)):          # window streaks
            t = t + np.exp(-((u - c) / s) ** 2)[None, :] * g * np.where(v < 0.72, 1, 0.6)[:, None]
        px = a[None, None] * (1 - np.clip(t, 0, 1.3))[..., None] + b[None, None] * np.clip(t, 0, 1.3)[..., None]
        px[v > 0.90] = np.array(cap, np.float32) * (0.8 + 0.3 * np.cos(4 * np.pi * (u - 0.5)) ** 2)[:, None]       # foil and cork
        cell = Image.fromarray(np.clip(px, 0, 255).astype(np.uint8))
        d = ImageDraw.Draw(cell)
        x0, x1, y0, y1 = 32, 96, int(h * (1 - 0.46)), int(h * (1 - 0.13))
        d.rectangle([x0, y0, x1, y1], fill=paper)
        d.rectangle([x0 + 3, y0 + 5, x1 - 3, y1 - 5], outline=ink, width=1)
        d.ellipse([54, y0 + 16, 74, y0 + 52], outline=ink, width=3)
        for s in range(20, 7, -1):
            bb = d.textbbox((0, 0), name, font=font(s))
            if bb[2] - bb[0] <= 54:
                break
        word = Image.new("L", (bb[2] + 2, bb[3] + 2))
        ImageDraw.Draw(word).text((0, 0), name, font=font(s), fill=255)
        word = word.resize((word.width, int(word.height * 2.1)))                          # the strip is squeezed across, so letters are drawn tall
        d.bitmap((64 - word.width // 2, y0 + 62), word, fill=ink)
        for j in range(3):
            d.line([(42 + 4 * j, y0 + 112 + 12 * j), (86 - 4 * j, y0 + 112 + 12 * j)], fill=ink, width=2)
        im.paste(cell, (k * w, 0))
    im.save(os.path.join(OUT, "town_bottles_diff.jpg"), quality=90)


sheet()
bottles()
