"""Woven hall carpets with a Persian pattern (B2256): town_persian_diff.jpg, three colorways side by side.

Each colorway is a third of the picture wide and runs the carpet's full width, border to border; the picture's height is
one repeat along the carpet, 1.5 times its width, and it tiles that way. build_landmarks.carpet() lays it on, and makes the
carpet's two ends from the side border turned around. The pattern is drawn here from scratch: a lobed medallion with
pendants on a field of small flowers and leaves, and a main border of rosettes between two guard stripes.

Run from unity/:  python3 -I Tools/world/make_carpet_tex.py
"""
import math

import numpy as np
from PIL import Image, ImageDraw, ImageFilter

TEX = "Assets/World/Art/Textures/Town/"
W, H, S = 2048, 1024, 2                                    # the picture, and how much larger it is drawn
CW = W // 3                                                # a colorway's width in the picture
BORDER = 0.17                                              # the border's width, as a share of the carpet's (carpet() uses it too)

WAYS = (  # field, border, medallion, light, accent, leaf
    ((112, 30, 30), (34, 40, 62), (38, 48, 78), (205, 186, 148), (158, 112, 56), (72, 88, 66)),
    ((34, 46, 78), (104, 32, 32), (112, 34, 32), (202, 186, 152), (156, 114, 62), (84, 104, 96)),
    ((36, 62, 46), (96, 30, 30), (102, 32, 30), (204, 190, 152), (160, 120, 64), (96, 112, 72)),
)


def mix(a, b, t):
    return tuple(int(p + (q - p) * t) for p, q in zip(a, b))


def draw(way):
    field, border, medal, light, accent, leaf = way
    w, h = CW * S, H * S
    im = Image.new("RGB", (w, h), field)
    d = ImageDraw.Draw(im)
    k = w / 1000.0                                          # 1000 units across
    X = lambda u: w / 2 + u * k
    Yc = h / 2 / k                                          # half a repeat, in units

    def poly(pts, col, mirror=True):
        for sx in ((1, -1) if mirror else (1,)):
            for sy in ((1, -1) if mirror else (1,)):
                for off in (-h, 0, h):
                    d.polygon([(X(sx * u), h / 2 + sy * v * k + off) for u, v in pts], fill=col)

    def rosette(u, v, r, petals, a, b, c, mirror=True, turn=0.0):
        pts = []
        for q in range(petals * 8):
            t = 2 * math.pi * q / (petals * 8)
            rr = r * (0.78 + 0.22 * abs(math.cos(petals * t / 2)))
            pts.append((u + rr * math.cos(t + turn), v + rr * math.sin(t + turn)))
        poly(pts, a, mirror)
        poly([(u + (p - u) * 0.66, v + (q - v) * 0.66) for p, q in pts], b, mirror)
        poly([(u + 0.3 * r * math.cos(t * math.pi / 6), v + 0.3 * r * math.sin(t * math.pi / 6)) for t in range(12)], c, mirror)

    def leaf_(u, v, ln, wd, ang, col, mirror=True):
        c, s = math.cos(ang), math.sin(ang)
        pts = [(t, wd * math.sin(math.pi * (t / ln) ** 0.8)) for t in [ln * q / 8 for q in range(9)]]
        pts += [(t, -q) for t, q in pts[::-1]]
        poly([(u + a * c - b * s, v + a * s + b * c) for a, b in pts], col, mirror)

    # the field: a half-drop lattice of small flowers, each with four leaves
    fl, soft = mix(field, light, 0.62), mix(field, accent, 0.75)
    step, rows = 82.0, 18
    sv = 2 * Yc / rows
    for j in range(-rows // 2, rows // 2 + 1):
        for i in range(-5, 6):
            u, v = (i + 0.5 * (j % 2)) * step, j * sv
            if u < -1 or v < -1:
                continue
            for a in range(4):
                leaf_(u, v, 40, 7, math.pi / 4 + a * math.pi / 2, mix(field, leaf, 0.85))
            rosette(u, v, 15, 6, soft if (i + j) % 2 else fl, mix(field, medal, 0.5), fl)

    # the corners between medallions, and the medallion with its pendants
    def lobed(cu, cv, ru, rv, n, depth, col):
        pts = []
        for q in range(240):
            t = 2 * math.pi * q / 240
            f = 1 - depth + depth * abs(math.cos(n * t / 2)) ** 0.7
            pts.append((cu + ru * f * math.cos(t), cv + rv * f * math.sin(t)))
        for off in (-h, 0, h):
            d.polygon([(X(a), h / 2 + b * k + off) for a, b in pts], fill=col)

    fe = 500 - BORDER * 1000                                # the field's edge
    for su in (-1, 1):
        for g, col in ((0, light), (8, accent), (15, medal)):
            lobed(su * (fe + 30), Yc, 205 - g, 290 - g, 14, 0.16, col)
        for q in range(5):
            a = math.pi / 2 + (q - 2) * 0.5
            rosette(su * (fe - 110 * math.sin(a)), Yc + 170 * math.cos(a), 24, 8, light, field, accent, mirror=False)
            rosette(su * (fe - 110 * math.sin(a)), -Yc + 170 * math.cos(a), 24, 8, light, field, accent, mirror=False)
    for g, col in ((0, light), (7, accent), (13, medal)):                       # pendants
        for s in (-1, 1):
            lobed(0, s * 392, 62 - g, 92 - g, 8, 0.2, col)
    for s in (-1, 1):
        rosette(0, s * 392, 32, 8, light, field, accent, mirror=False)
    for g, col in ((0, light), (9, accent), (18, medal), (88, light), (94, mix(field, medal, 0.15)), (160, accent), (166, light), (174, medal)):
        lobed(0, 0, 268 - g, 318 - g * 1.1, 16, 0.13, col)
    for q in range(16):                                                         # a ring of flowers and leaves inside it
        t = 2 * math.pi * (q + 0.5) / 16
        u, v = 205 * math.cos(t), 244 * math.sin(t)
        rosette(u, v, 17, 6, light, accent, medal, mirror=False)
        t = 2 * math.pi * q / 16
        leaf_(150 * math.cos(t), 176 * math.sin(t), 44, 9, t, leaf, mirror=False)
        leaf_(118 * math.cos(t), 138 * math.sin(t), 30, 8, t + math.pi, light, mirror=False)
    rosette(0, 0, 66, 12, light, field, accent, mirror=False)

    # the border, both sides: an outer band, two guard stripes of small diamonds and a main band of rosettes
    B = BORDER * 1000
    for s in (-1, 1):
        x = lambda q: X(s * (500 - q))
        def strip(a, b, col):
            d.rectangle([min(x(a), x(b)), 0, max(x(a), x(b)), h], fill=col)
        dark = mix(border, (0, 0, 0), 0.35)
        strip(0, B, border)
        strip(0, 12, dark)
        for a, b in ((12, 34), (B - 24, B - 2)):
            strip(a, b, light)
            strip(a + 3, b - 3, mix(field, accent, 0.25))
            n = 72
            for q in range(n):
                v = (q + 0.5) * 2 * Yc / n - Yc
                m_ = (a + b) / 2
                u = s * (500 - m_)
                d.polygon([(X(u + p), h / 2 + (v + r) * k) for p, r in ((-6, 0), (0, -8), (6, 0), (0, 8))], fill=light if q % 2 else accent)
        strip(B - 2, B + 3, dark)
        mid, n = (34 + B - 24) / 2, 12
        for q in range(n + 1):
            v = q * 2 * Yc / n - Yc
            u = s * (500 - mid)
            for e in (-1, 1):
                leaf_(u, v + e * 24, 42, 9, e * (math.pi / 2 - 0.5 * s * (1 if q % 2 else -1)), leaf, mirror=False)
                leaf_(u, v + e * 24, 34, 6, e * (math.pi / 2 + 0.6 * s * (1 if q % 2 else -1)), accent, mirror=False)
            rosette(u, v, 34, 8, light if q % 2 else accent, mix(field, border, 0.2), light, mirror=False)
    return np.asarray(im.resize((CW, H), Image.BOX), dtype=np.float32)


def main():
    rng = np.random.default_rng(2256)
    out = np.zeros((H, W, 3), np.float32)
    for c, way in enumerate(WAYS):
        out[:, c * CW:(c + 1) * CW] = draw(way)
    out[:, 3 * CW:] = out[:, 3 * CW - 1:3 * CW]
    # dye lots: soft bands across the carpet, then the pile: fine wool grain, and rows of knots
    f = np.fft.rfft(rng.standard_normal(H))
    f[0], f[40:] = 0, 0
    band = np.fft.irfft(f, H)
    out *= (1 + 0.035 * band / band.std())[:, None, None]
    grain = rng.standard_normal((H, W))
    grain = np.real(np.fft.ifft2(np.fft.fft2(grain) * np.exp(-(np.hypot(np.fft.fftfreq(H)[:, None] * H / 260, np.fft.fftfreq(W)[None] * W / 260)) ** 2)))
    out *= (1 + 0.075 * grain / grain.std())[..., None]
    out *= (1 + 0.03 * np.cos(np.pi * np.arange(H)))[:, None, None]
    im = Image.fromarray(np.clip(out, 0, 255).astype(np.uint8)).filter(ImageFilter.GaussianBlur(0.5))
    im.save(TEX + "town_persian_diff.jpg", quality=90)
    print("town_persian_diff.jpg", np.asarray(im).mean((0, 1)).round(1))


if __name__ == "__main__":
    main()
