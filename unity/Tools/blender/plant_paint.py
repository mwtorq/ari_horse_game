"""Paints the leaf, flower and skin pictures of every garden plant (backlog B1508) into one sheet, so all the plants
in the garden and in Frank's Garden Center share one material. Used by plant_kit.py. Everything here is drawn by this
code; no outside art.

Leaves are drawn as a shape (half width along the length, with teeth, lobes or frills at the edge) and then lit by
their veins: a pale midrib, side veins, and the leaf puffing up between them.
"""
import json, math, os, random
import numpy as np
from PIL import Image, ImageDraw, ImageFilter

SHEET, UNIT = 2048, 64            # sheet size and smallest cell


def _noise(h, w, cells, seed):
    r = np.random.RandomState(seed)
    out = np.zeros((h, w), np.float32)
    amp, tot = 1.0, 0.0
    for k in range(4):
        c = cells * 2 ** k
        im = Image.fromarray((r.rand(c + 1, c + 1) * 255).astype(np.uint8)).resize((w, h), Image.BICUBIC)
        out += amp * np.asarray(im, np.float32) / 255.0
        tot += amp
        amp *= 0.55
    return out / tot


def _solid(rgb, alpha):
    """RGBA with the see-through part filled by the average color, so no dark rim shows at the cut edge."""
    a = np.clip(alpha, 0, 1)
    avg = (rgb * a[..., None]).sum((0, 1)) / max(1.0, a.sum())
    m = (a > 0.02)[..., None]
    rgb = np.where(m, rgb, avg)
    return Image.fromarray(np.dstack([np.clip(rgb, 0, 255), a * 255]).astype(np.uint8), "RGBA")


def leaf(color, vein=(190, 205, 140), width=0.8, belly=0.4, tip=1.0, teeth=(0, 0.0), lobes=(0, 0.0), frill=0.0,
         nv=7, slope=0.55, stalk=0.0, mid=0.016, blush=None, seed=1, S=512, pucker=0.16):
    """One leaf, stem end at the bottom middle. belly: how far up its widest part sits; tip: higher is more pointed;
    teeth/lobes: (how many a side, how deep); stalk: share of the height that is bare stalk."""
    y, x = np.mgrid[0:S, 0:S].astype(np.float32)
    x = (x + 0.5) / S - 0.5
    t = 1.0 - (y + 0.5) / S
    u = np.clip((t - stalk) / (1.0 - stalk), 0.0, 1.0)
    a, b = belly / (1 - belly) * tip, tip
    prof = np.where((u > 0) & (u < 1), np.maximum(u, 1e-5) ** a * np.maximum(1 - u, 1e-5) ** b, 0)
    prof = prof / (belly ** a * (1 - belly) ** b)
    hw = 0.5 * width * prof ** 0.75
    n = _noise(S, S, 6, seed)
    fine = _noise(S, S, 40, seed + 9)
    if lobes[0]:
        hw = hw * (1 - lobes[1] * (0.5 + 0.5 * np.cos(2 * math.pi * (lobes[0] * u - np.abs(x) * 1.1 + 0.15))) ** 1.4)
    if teeth[0]:
        saw = (teeth[0] * u) % 1.0
        hw = hw * (1 - teeth[1] * saw)
    if frill:
        row = _noise(S, 1, 26, seed + 3)
        hw = hw * (1 - frill * np.where(x > 0, row, row[::-1]) * 1.3)
    ax = np.abs(x)
    alpha = np.clip((hw - ax) * S * 0.8 + 0.5, 0, 1)
    stem = np.clip((mid * 1.2 - ax) * S + 0.5, 0, 1) * (t < stalk + 0.06)
    alpha = np.maximum(alpha, stem)
    # light: puffed between the side veins, darker toward the edge
    ph = (u - ax * slope / max(0.2, width)) * nv
    f = ph - np.floor(ph)
    d = np.minimum(f, 1 - f) / nv
    vw = 0.006 * (1.2 - ax / np.maximum(hw, 0.02) * 0.9)
    side = np.clip(1 - d / np.maximum(vw, 1e-4), 0, 1) * (u < 0.95)
    puff = np.sin(f * math.pi)
    base = np.array(color, np.float32)
    lit = 0.80 + 0.34 * n + pucker * (puff - 0.6) + 0.12 * (fine - 0.5) - 0.14 * np.clip(ax / np.maximum(hw, 0.02), 0, 1) ** 3
    rgb = base[None, None] * lit[..., None]
    if blush is not None:
        k = np.clip((ax / np.maximum(hw, 0.02)) ** 2 * (0.4 + n), 0, 1)[..., None]
        rgb = rgb * (1 - k) + np.array(blush, np.float32) * lit[..., None] * k
    vc = np.array(vein, np.float32)
    rgb = rgb + (vc - rgb) * (side * 0.45)[..., None]
    m = np.clip((mid * (1.25 - u) - ax) * S * 0.6 + 0.4, 0, 1)
    rgb = rgb + (vc - rgb) * (np.maximum(m, stem) * 0.9)[..., None]
    return _solid(rgb, alpha)


def _paste(dst, src, foot, angle, size):
    """Lays src (stem end bottom middle) on dst with its foot at `foot`, turned `angle` degrees clockwise from up."""
    w = max(4, int(size * src.width / src.height))
    s = src.resize((w, max(4, int(size))), Image.LANCZOS)
    pad = Image.new("RGBA", (s.height * 2 + 4, s.height * 2 + 4), (0, 0, 0, 0))
    pad.paste(s, (pad.width // 2 - w // 2, pad.height // 2 - s.height))
    rot = pad.rotate(-angle, Image.BICUBIC)
    _over(dst, rot, (int(foot[0] - pad.width / 2), int(foot[1] - pad.height / 2)))


def _over(dst, src, at):
    x0, y0 = max(0, at[0]), max(0, at[1])
    x1, y1 = min(dst.width, at[0] + src.width), min(dst.height, at[1] + src.height)
    if x1 > x0 and y1 > y0:
        dst.alpha_composite(src.crop((x0 - at[0], y0 - at[1], x1 - at[0], y1 - at[1])), (x0, y0))


def _clean(im):
    a = np.asarray(im, np.float32)
    return _solid(a[..., :3], a[..., 3] / 255.0)


def spray(leaves, pairs, size, angle=55, taper=0.55, start=0.18, end=0.8, stem=(110, 130, 70), top=1.0, w=6, seed=1, alt=0.0, S=512):
    """A compound leaf or a leafy sprig: leaflets in pairs up a stem, with one at the end."""
    r = random.Random(seed)
    im = Image.new("RGBA", (S, S), (0, 0, 0, 0))
    d = ImageDraw.Draw(im)
    d.line([(S / 2, S), (S / 2, S * (1 - end))], fill=stem + (255,), width=w)
    if not isinstance(leaves, (list, tuple)):
        leaves = [leaves]
    for i in range(pairs):
        t = start + (end - start) * i / max(1, pairs - 1) if pairs > 1 else start
        k = 1.0 - (1 - taper) * i / max(1, pairs - 1)
        for sd in (-1, 1):
            tt = t + (alt if sd > 0 else 0)
            _paste(im, leaves[r.randrange(len(leaves))], (S / 2, S * (1 - tt)), sd * (angle + r.uniform(-8, 8)) * (1 - 0.25 * i / max(1, pairs)),
                   S * size * k * r.uniform(0.88, 1.08))
    if top:
        _paste(im, leaves[0], (S / 2, S * (1 - end + 0.02)), r.uniform(-4, 4), S * size * taper * top * 1.15)
    return _clean(im)


def fern(color, pairs=9, twigs=5, spread=0.42, thick=5, stem=(140, 160, 90), dots=0, seed=1, S=512):
    """Finely cut leaves: dill, carrot, chamomile, marigold, poppy, fennel."""
    r = random.Random(seed)
    im = Image.new("RGBA", (S, S), color + (0,))
    d = ImageDraw.Draw(im)
    d.line([(S / 2, S), (S / 2, S * 0.05)], fill=stem + (255,), width=8)
    for i in range(pairs):
        t = 0.2 + 0.72 * i / pairs
        L = S * spread * (1 - 0.72 * (i / pairs) ** 1.3) * (0.75 + 0.25 * min(1, i / 2))
        for sd in (-1, 1):
            a = math.radians(48 + r.uniform(-7, 7))
            p0 = (S / 2, S * (1 - t))
            p1 = (p0[0] + sd * math.sin(a) * L, p0[1] - math.cos(a) * L)
            f = r.uniform(0.88, 1.1)
            c = tuple(int(v * f) for v in color)
            d.line([p0, p1], fill=c + (255,), width=thick)
            for k in range(1, twigs + 1):
                u = k / (twigs + 0.6)
                q = (p0[0] + (p1[0] - p0[0]) * u, p0[1] + (p1[1] - p0[1]) * u)
                l2 = L * 0.36 * (1.1 - 0.6 * u)
                for s2 in (-1, 1):
                    a2 = a + s2 * math.radians(42)
                    f = r.uniform(0.8, 1.2)
                    c2 = tuple(min(255, int(v * f)) for v in color)
                    e = (q[0] + sd * math.sin(a2) * l2, q[1] - math.cos(a2) * l2)
                    d.line([q, e], fill=c2 + (255,), width=thick)
                    if dots:
                        d.ellipse([e[0] - dots, e[1] - dots, e[0] + dots, e[1] + dots], fill=c2 + (255,))
    return _clean(im.filter(ImageFilter.SMOOTH))


def needles(color, stem, n=46, size=0.13, bloom=None, bloom_from=0.55, seed=1, S=512, w=7, wide=7):
    """A sprig with narrow leaves all round (rosemary, thyme, lavender), with an optional flower spike on top."""
    r = random.Random(seed)
    im = Image.new("RGBA", (S, S), color + (0,))
    d = ImageDraw.Draw(im)
    d.line([(S / 2, S), (S / 2, S * 0.06)], fill=stem + (255,), width=w)
    top = bloom_from if bloom else 0.94
    for i in range(n):
        t = 0.05 + (top - 0.05 if not bloom else top * 0.55) * i / n
        sd = 1 if i % 2 else -1
        a = math.radians(r.uniform(28, 62))
        L = S * size * r.uniform(0.75, 1.15) * (1 - 0.35 * t)
        p = (S / 2, S * (1 - t))
        f = r.uniform(0.76, 1.2)
        c = tuple(min(255, int(v * f)) for v in color)
        d.line([p, (p[0] + sd * math.sin(a) * L, p[1] - math.cos(a) * L)], fill=c + (255,), width=wide)
    if bloom:
        for i in range(90):
            t = bloom_from + (0.96 - bloom_from) * i / 90
            q = S * 0.055 * math.sin(math.pi * min(1, 0.25 + 0.75 * (1 - (t - bloom_from) / (0.96 - bloom_from)))) + 3
            x, y = S / 2 + r.uniform(-1, 1) * q * 1.3, S * (1 - t)
            f = r.uniform(0.66, 1.2)
            c = tuple(min(255, int(v * f)) for v in bloom)
            z = S * r.uniform(0.012, 0.024)
            d.ellipse([x - z, y - z, x + z, y + z], fill=c + (255,))
    return _clean(im.filter(ImageFilter.SMOOTH))


def bloom(petal, layers, heart=None, S=512, seed=1):
    """A flower seen face on. petal: one petal picture or a list; layers: (count, length share, width share, turn)
    from the outside in; heart: (radius share, color, darker color) for the middle."""
    r = random.Random(seed)
    im = Image.new("RGBA", (S, S), (0, 0, 0, 0))
    if not isinstance(petal, (list, tuple)):
        petal = [petal]
    for li, (n, L, w, turn) in enumerate(layers):
        shade = 0.72 + 0.28 * (li + 1) / len(layers)
        for i in range(n):
            p = petal[(i + li) % len(petal)]
            q = p.resize((max(4, int(S * w)), int(S * L)), Image.LANCZOS)
            a = np.asarray(q, np.float32).copy()
            a[..., :3] *= shade * r.uniform(0.92, 1.06)
            q = Image.fromarray(np.clip(a, 0, 255).astype(np.uint8), "RGBA")
            _paste(im, q, (S / 2, S / 2), turn + 360.0 * i / n + r.uniform(-4, 4), S * L)
    if heart:
        rad, c1, c2 = heart
        d = ImageDraw.Draw(im)
        R = S * rad
        d.ellipse([S / 2 - R, S / 2 - R, S / 2 + R, S / 2 + R], fill=c2 + (255,))
        for i in range(int(900 * rad / 0.2)):
            a = i * 2.39996
            rr = R * math.sqrt((i + 0.5) / int(900 * rad / 0.2))
            x, y = S / 2 + math.cos(a) * rr, S / 2 + math.sin(a) * rr
            k = r.uniform(0.75, 1.2) * (0.75 + 0.4 * rr / R)
            z = S * 0.006
            d.ellipse([x - z, y - z, x + z, y + z], fill=tuple(min(255, int(v * k)) for v in c1) + (255,))
    return _clean(im)


def petal(color, base=None, width=0.75, belly=0.6, tip=0.6, seed=1, veins=9, frill=0.0):
    im = leaf(color, vein=tuple(min(255, int(c * 1.12 + 10)) for c in color), width=width, belly=belly, tip=tip, nv=1, mid=0.004, seed=seed, pucker=0.05, frill=frill)
    a = np.asarray(im, np.float32).copy()
    S = a.shape[0]
    x = (np.arange(S) + 0.5) / S - 0.5
    a[..., :3] *= (0.97 + 0.03 * np.cos(x * 2 * math.pi * veins * 1.6))[None, :, None]
    if base:
        k = np.clip(1.25 - (1 - (np.arange(S) + 0.5) / S) * 3.0, 0, 1)[:, None, None]
        a[..., :3] = a[..., :3] * (1 - k) + np.array(base, np.float32) * k
    return Image.fromarray(np.clip(a, 0, 255).astype(np.uint8), "RGBA")


def skin(color, color2=None, stripes=0, speck=None, var=0.14, rough=6, seed=1, along=False, S=128, gradient=None):
    """The outside of a fruit, root, stem or pot: mottled color, with stripes or specks. The picture's height runs from
    the bottom of the fruit to its top."""
    n = _noise(S, S, rough, seed)
    base = np.array(color, np.float32)
    rgb = base[None, None] * (1 - var + 2 * var * n)[..., None]
    if color2 is not None:
        x = (np.arange(S) + 0.5) / S
        y = 1 - x
        if stripes:
            g = np.broadcast_to(x[None], (S, S)) if not along else np.broadcast_to(x[:, None], (S, S))
            k = np.clip(np.sin((g * stripes + n * 0.35) * 2 * math.pi) * 1.6 + 0.2, 0, 1)
        else:
            lo, hi = gradient or (0.4, 0.9)
            k = np.clip((np.broadcast_to(y[:, None], (S, S)) + (n - 0.5) * 0.25 - lo) / (hi - lo), 0, 1)
        rgb = rgb * (1 - k[..., None]) + np.array(color2, np.float32) * (1 - var + 2 * var * n)[..., None] * k[..., None]
    if speck:
        r = np.random.RandomState(seed + 5)
        sc, cnt = speck
        im = Image.fromarray(np.clip(rgb, 0, 255).astype(np.uint8))
        d = ImageDraw.Draw(im)
        for _ in range(cnt):
            px, py, z = r.randint(0, S), r.randint(0, S), r.choice([0.8, 1.2, 1.7])
            d.ellipse([px - z, py - z, px + z, py + z], fill=sc)
        return im.convert("RGBA")
    return Image.fromarray(np.dstack([np.clip(rgb, 0, 255), np.full((S, S), 255)]).astype(np.uint8), "RGBA")


def pictures():
    """name -> (picture, cell size)."""
    L, P = {}, {}
    # ---------------------------------------------------------------- leaves
    L["lettuce"] = leaf((112, 156, 58), (206, 222, 160), 0.92, 0.62, 0.45, frill=0.2, nv=6, seed=3, mid=0.03)
    L["spinach"] = leaf((44, 96, 34), (120, 160, 80), 0.72, 0.4, 0.8, nv=6, stalk=0.22, seed=4, mid=0.024)
    L["kale"] = leaf((58, 98, 62), (150, 178, 130), 0.72, 0.6, 0.5, lobes=(8, 0.25), frill=0.38, nv=8, stalk=0.15, seed=5, mid=0.03, pucker=0.28)
    L["cabbage"] = leaf((104, 142, 104), (200, 214, 180), 0.98, 0.6, 0.35, frill=0.08, nv=6, seed=6, mid=0.032)
    L["broccoli"] = leaf((74, 112, 86), (180, 200, 160), 0.62, 0.6, 0.5, lobes=(5, 0.22), nv=8, stalk=0.2, seed=7, mid=0.03)
    L["beet"] = leaf((52, 92, 36), (150, 34, 62), 0.62, 0.42, 0.8, nv=7, stalk=0.3, seed=8, mid=0.03, frill=0.08)
    L["chard"] = leaf((44, 98, 34), (226, 170, 60), 0.7, 0.5, 0.6, nv=7, stalk=0.3, seed=9, mid=0.045, frill=0.15, pucker=0.26)
    L["radish"] = leaf((86, 128, 50), (170, 190, 120), 0.55, 0.72, 0.45, lobes=(4, 0.45), nv=8, stalk=0.18, seed=10, mid=0.024)
    L["oval"] = leaf((52, 100, 36), (140, 168, 90), 0.52, 0.42, 1.0, nv=7, seed=11)
    L["oval_big"] = leaf((66, 102, 50), (146, 140, 120), 0.72, 0.42, 0.75, lobes=(3, 0.14), nv=6, stalk=0.12, seed=12, mid=0.022)
    L["basil"] = leaf((74, 134, 42), (150, 186, 90), 0.62, 0.45, 0.8, nv=5, seed=13, pucker=0.3)
    L["mint"] = leaf((58, 118, 52), (150, 184, 120), 0.56, 0.4, 0.9, teeth=(11, 0.13), nv=7, seed=14, pucker=0.3)
    L["sage"] = leaf((124, 146, 112), (180, 194, 160), 0.42, 0.45, 0.8, nv=9, seed=15, pucker=0.24, stalk=0.08)
    L["heart"] = leaf((66, 112, 40), (156, 180, 104), 0.86, 0.3, 0.9, teeth=(12, 0.06), nv=6, stalk=0.14, seed=16, mid=0.02)
    L["squash"] = leaf((62, 106, 44), (166, 190, 130), 1.0, 0.36, 0.5, lobes=(3, 0.2), teeth=(16, 0.05), nv=5, slope=0.9, stalk=0.1, seed=17, mid=0.022)
    L["cucumber"] = leaf((70, 118, 46), (158, 184, 112), 0.94, 0.36, 0.6, lobes=(2, 0.24), teeth=(12, 0.08), nv=5, slope=0.9, stalk=0.1, seed=18, mid=0.02)
    L["melon"] = leaf((82, 118, 66), (176, 196, 140), 0.92, 0.45, 0.5, lobes=(4, 0.52), nv=6, slope=0.8, stalk=0.1, seed=19, mid=0.022)
    small = leaf((60, 104, 38), (140, 168, 92), 0.6, 0.42, 0.9, lobes=(4, 0.2), nv=6, seed=20)
    L["tomato"] = spray(small, 4, 0.36, 62, 0.75, 0.22, 0.72, (96, 124, 60), seed=2)
    pot = leaf((56, 98, 44), (132, 160, 94), 0.66, 0.42, 0.75, nv=6, seed=21)
    L["potato"] = spray(pot, 3, 0.38, 60, 0.9, 0.24, 0.68, (100, 130, 70), top=1.2, seed=3)
    pea = leaf((104, 146, 88), (170, 196, 140), 0.66, 0.5, 0.5, nv=6, seed=22)
    L["pea"] = spray(pea, 3, 0.32, 62, 0.8, 0.1, 0.75, (130, 160, 96), top=0, seed=4, w=7)
    bean = leaf((76, 126, 46), (156, 186, 104), 0.82, 0.36, 0.9, nv=6, seed=23)
    L["bean"] = spray(bean, 1, 0.46, 74, 1.0, 0.34, 0.44, (110, 146, 70), top=1.0, seed=5)
    berry = leaf((66, 116, 46), (160, 188, 116), 0.86, 0.48, 0.6, teeth=(9, 0.16), nv=8, seed=24, pucker=0.3)
    L["strawberry"] = spray(berry, 1, 0.46, 70, 1.0, 0.44, 0.47, (150, 160, 90), top=1.0, seed=6)
    rasp = leaf((74, 116, 52), (150, 180, 112), 0.62, 0.36, 0.9, teeth=(12, 0.14), nv=8, seed=25, pucker=0.3)
    L["bramble"] = spray(rasp, 2, 0.42, 66, 0.9, 0.25, 0.5, (120, 120, 70), top=1.15, seed=7)
    rose = leaf((44, 88, 38), (110, 140, 80), 0.64, 0.45, 0.8, teeth=(12, 0.1), nv=7, seed=26)
    L["rose"] = spray(rose, 2, 0.36, 66, 0.95, 0.24, 0.55, (96, 90, 50), top=1.1, seed=8)
    dah = leaf((50, 94, 40), (128, 156, 90), 0.52, 0.4, 0.9, teeth=(8, 0.16), nv=7, seed=27)
    L["dahlia"] = spray(dah, 2, 0.44, 56, 0.9, 0.2, 0.52, (84, 80, 50), top=1.1, seed=9)
    blue = leaf((78, 122, 74), (150, 178, 120), 0.52, 0.45, 0.9, nv=6, seed=28)
    L["blueberry"] = spray(blue, 5, 0.26, 52, 0.8, 0.12, 0.8, (130, 104, 70), seed=10, alt=0.07)
    clov = leaf((82, 134, 62), (160, 190, 120), 0.5, 0.6, 0.6, nv=7, seed=29)
    L["alfalfa"] = spray(clov, 8, 0.17, 50, 0.7, 0.06, 0.86, (120, 150, 80), seed=11, alt=0.04)
    plain = leaf((70, 122, 52), (150, 180, 110), 0.5, 0.5, 0.8, nv=5, seed=30)
    L["sprig"] = spray(plain, 6, 0.24, 54, 0.75, 0.08, 0.82, (110, 140, 76), seed=12, alt=0.05)
    lanc = leaf((62, 112, 48), (140, 172, 100), 0.26, 0.45, 0.9, nv=9, seed=31)
    L["lance"] = spray(lanc, 8, 0.3, 58, 0.7, 0.05, 0.88, (100, 130, 70), seed=13, alt=0.04)
    pars = leaf((64, 118, 42), (150, 180, 100), 0.8, 0.55, 0.5, lobes=(3, 0.4), teeth=(9, 0.12), nv=6, seed=32)
    L["parsley"] = spray(pars, 3, 0.36, 58, 0.85, 0.36, 0.7, (120, 156, 78), seed=14)
    cel = leaf((92, 144, 56), (170, 196, 118), 0.74, 0.5, 0.6, lobes=(3, 0.3), teeth=(8, 0.12), nv=6, seed=33)
    L["celery"] = spray(cel, 3, 0.32, 58, 0.9, 0.4, 0.74, (166, 192, 118), seed=15, w=20)
    par2 = leaf((72, 116, 44), (150, 180, 100), 0.68, 0.45, 0.7, teeth=(10, 0.14), nv=6, seed=34)
    L["parsnip"] = spray(par2, 4, 0.3, 66, 0.85, 0.3, 0.76, (140, 164, 90), seed=16, w=9)
    L["fern"] = fern((58, 104, 38), 10, 6, 0.42, 6, dots=4, seed=5)
    L["dill"] = fern((86, 132, 60), 8, 6, 0.46, 3, seed=6)
    L["feather"] = fern((84, 122, 78), 7, 4, 0.36, 9, dots=5, seed=7)
    L["blade"] = leaf((82, 130, 58), (164, 192, 124), 0.42, 0.36, 0.6, nv=1, seed=35, mid=0.02, pucker=0.02)
    L["blade_blue"] = leaf((86, 124, 88), (150, 176, 140), 0.5, 0.36, 0.5, nv=1, seed=36, mid=0.008, pucker=0.02)
    L["rosemary"] = needles((66, 92, 66), (112, 92, 66), 84, 0.13, seed=8)
    L["thyme"] = needles((92, 116, 74), (120, 90, 64), 60, 0.07, seed=9, wide=12, w=5)
    L["lavender"] = needles((128, 144, 118), (126, 146, 104), 30, 0.2, (122, 88, 176), 0.6, seed=10)
    L["oats"] = needles((196, 170, 96), (176, 160, 92), 46, 0.12, seed=11, wide=13, w=5)
    L["snap_pink"] = needles((90, 128, 70), (104, 140, 80), 26, 0.16, (222, 92, 134), 0.45, seed=12, w=9)
    L["snap_gold"] = needles((90, 128, 70), (104, 140, 80), 26, 0.16, (240, 186, 70), 0.45, seed=13, w=9)
    # ---------------------------------------------------------------- flowers, face on
    y1, y2 = petal((236, 168, 26), (190, 104, 12), 0.4, 0.45, 0.8, 40), petal((244, 186, 40), (200, 120, 16), 0.4, 0.45, 0.8, 41)
    P["sunflower"] = bloom([y1, y2], [(22, 0.49, 0.14, 0), (20, 0.44, 0.13, 8)], (0.24, (96, 58, 26), (44, 26, 14)), seed=2)
    og = petal((232, 120, 18), (168, 60, 8), 0.95, 0.7, 0.3, 42, frill=0.25)
    P["marigold"] = bloom(og, [(13, 0.48, 0.28, 0), (12, 0.41, 0.27, 12), (11, 0.32, 0.25, 4), (9, 0.23, 0.22, 20), (7, 0.14, 0.16, 9)], seed=3)
    zp = petal((206, 40, 96), (130, 16, 60), 0.72, 0.6, 0.4, 43)
    P["zinnia"] = bloom(zp, [(15, 0.48, 0.19, 0), (13, 0.39, 0.18, 11), (11, 0.29, 0.16, 5)], (0.11, (240, 190, 50), (150, 80, 20)), seed=4)
    wp = petal((240, 240, 232), (210, 214, 190), 0.5, 0.5, 0.5, 44)
    P["daisy"] = bloom(wp, [(19, 0.48, 0.13, 0), (17, 0.45, 0.12, 9)], (0.13, (246, 200, 44), (190, 130, 20)), seed=5)
    pp = petal((206, 34, 22), (40, 10, 14), 1.0, 0.66, 0.3, 45, frill=0.1)
    P["poppy"] = bloom(pp, [(3, 0.48, 0.62, 0), (3, 0.44, 0.56, 60)], (0.09, (120, 130, 60), (30, 24, 26)), seed=6)
    dy = petal((246, 206, 48), (230, 180, 30), 0.72, 0.5, 0.7, 46)
    tr = petal((240, 150, 24), (200, 100, 10), 0.9, 0.7, 0.3, 47, frill=0.3)
    P["daffodil"] = bloom(dy, [(6, 0.48, 0.27, 0)], seed=7)
    P["trumpet"] = bloom(tr, [(9, 0.48, 0.34, 0), (8, 0.36, 0.3, 14)], (0.14, (150, 90, 14), (110, 60, 10)), seed=8)
    rp = petal((196, 26, 44), (120, 8, 24), 1.0, 0.72, 0.28, 48)
    P["rose"] = bloom(rp, [(5, 0.48, 0.44, 0), (5, 0.42, 0.4, 36), (5, 0.34, 0.34, 10), (4, 0.25, 0.28, 50), (4, 0.17, 0.2, 14), (3, 0.1, 0.13, 40)], seed=9)
    dp = petal((226, 104, 120), (176, 40, 70), 0.62, 0.55, 0.6, 49)
    P["dahlia"] = bloom(dp, [(16, 0.49, 0.16, 0), (16, 0.42, 0.15, 11), (14, 0.34, 0.14, 4), (12, 0.25, 0.12, 14), (9, 0.16, 0.1, 6), (6, 0.09, 0.07, 0)], seed=10)
    pt = petal((132, 60, 168), (232, 224, 236), 1.0, 0.72, 0.25, 50, frill=0.12)
    P["petunia"] = bloom(pt, [(5, 0.45, 0.56, 0)], (0.05, (236, 220, 120), (90, 40, 110)), seed=11)
    pa, pb = petal((112, 70, 160), (60, 24, 90), 1.0, 0.65, 0.3, 51), petal((240, 196, 60), (50, 20, 60), 1.0, 0.62, 0.3, 52)
    im = Image.new("RGBA", (512, 512), (0, 0, 0, 0))
    for ang, p_, s in ((-32, pa, 0.47), (32, pa, 0.47), (-98, pb, 0.44), (98, pb, 0.44), (180, pb, 0.47)):
        _paste(im, p_.resize((int(512 * 1.0), 512)), (256, 256), ang, 512 * s)
    ImageDraw.Draw(im).ellipse([242, 242, 270, 270], fill=(246, 210, 60, 255))
    P["pansy"] = _clean(im)
    lp = petal((240, 156, 176), (250, 236, 226), 0.56, 0.5, 0.7, 53)
    P["lily"] = bloom(lp, [(3, 0.49, 0.25, 0), (3, 0.48, 0.21, 60)], (0.04, (150, 70, 30), (90, 110, 50)), seed=12)
    P["tulip"] = petal((206, 40, 52), (232, 190, 70), 0.78, 0.45, 0.6, 54)
    P["blossom"] = bloom(petal((246, 244, 236), (236, 226, 160), 1.0, 0.7, 0.3, 55), [(5, 0.48, 0.46, 0)], (0.14, (240, 206, 70), (190, 150, 40)), seed=13)
    out = {k: (v, 256) for k, v in L.items()}
    out.update({"f_" + k: (v, 256) for k, v in P.items()})
    # ---------------------------------------------------------------- skins
    S = {
        "stem": skin((104, 136, 64), seed=60), "stem_pale": skin((178, 200, 140), (120, 160, 80), seed=61), "stem_red": skin((150, 40, 66), seed=62),
        "stem_gold": skin((226, 176, 70), seed=63), "bark": skin((112, 88, 62), rough=10, var=0.25, seed=64), "wood": skin((158, 124, 80), (136, 102, 62), 5, seed=65),
        "clay": skin((172, 98, 64), rough=8, var=0.12, seed=66), "soil": skin((66, 48, 34), rough=24, var=0.35, speck=((104, 82, 60), 50), seed=67),
        "plastic": skin((46, 46, 48), var=0.05, seed=68), "twine": skin((186, 160, 110), seed=69), "straw": skin((206, 180, 110), rough=20, var=0.2, seed=70),
        "tomato": skin((206, 44, 24), (216, 96, 36), gradient=(0.86, 1.1), var=0.06, seed=71), "tomato_green": skin((130, 160, 66), var=0.08, seed=72),
        "cucumber": skin((52, 92, 36), (92, 128, 58), 7, var=0.12, seed=73), "zucchini": skin((40, 78, 30), (70, 108, 46), 6, speck=((112, 140, 80), 60), seed=74),
        "pepper": skin((198, 34, 22), var=0.06, seed=75), "pepper_gold": skin((236, 166, 28), var=0.06, seed=76), "chili": skin((192, 26, 18), var=0.08, seed=77),
        "eggplant": skin((46, 24, 58), var=0.12, seed=78), "curd": skin((58, 104, 54), rough=26, var=0.34, speck=((96, 140, 84), 220), seed=79),
        "curd_white": skin((232, 226, 200), rough=22, var=0.14, speck=((206, 196, 160), 160), seed=80), "cabbage": skin((150, 184, 126), (196, 212, 164), 9, var=0.08, seed=81),
        "onion": skin((196, 134, 62), (170, 104, 44), 14, var=0.1, seed=82), "garlic": skin((232, 226, 214), (206, 190, 198), 9, var=0.05, seed=83),
        "potato": skin((178, 140, 88), rough=12, var=0.16, speck=((130, 96, 58), 40), seed=84), "yam": skin((170, 84, 54), rough=12, var=0.16, seed=85),
        "carrot": skin((224, 112, 30), (200, 92, 22), 6, along=True, var=0.08, seed=86), "beet": skin((104, 26, 50), rough=10, var=0.16, seed=87),
        "turnip": skin((236, 230, 220), (150, 62, 122), gradient=(0.5, 0.75), var=0.05, seed=88), "radish": skin((210, 34, 70), var=0.07, seed=89),
        "parsnip": skin((226, 208, 164), (204, 180, 130), 8, along=True, var=0.07, seed=90), "corn": skin((240, 196, 62), rough=4, var=0.06, seed=91),
        "husk": skin((140, 166, 82), (170, 190, 110), 12, var=0.1, seed=92), "pumpkin": skin((222, 112, 24), (196, 88, 16), 3, var=0.1, seed=93),
        "squash": skin((224, 178, 112), var=0.06, seed=94), "pod": skin((104, 160, 62), var=0.1, seed=95), "bean": skin((90, 142, 52), var=0.1, seed=96),
        "celery": skin((168, 198, 112), (138, 174, 84), 10, var=0.06, seed=97), "leek": skin((236, 238, 220), (104, 146, 92), gradient=(0.45, 0.85), var=0.05, seed=98),
        "strawberry": skin((206, 28, 28), speck=((236, 196, 90), 110), var=0.08, seed=99), "watermelon": skin((112, 150, 70), (34, 74, 32), 10, var=0.12, seed=100),
        "cantaloupe": skin((204, 178, 122), rough=30, var=0.26, seed=101), "blueberry": skin((58, 70, 124), rough=8, var=0.2, seed=102),
        "raspberry": skin((190, 34, 66), rough=22, var=0.24, seed=103), "blackberry": skin((40, 22, 48), rough=22, var=0.5, speck=((96, 74, 116), 60), seed=104),
        "white": skin((236, 236, 230), var=0.03, seed=105), "lettuce": skin((176, 200, 110), rough=8, var=0.12, seed=106),
        "lavender": skin((132, 98, 190), rough=26, var=0.3, speck=((174, 144, 222), 70), seed=107),     # keep new skins last: earlier pictures then stay in their cells
    }
    # kernels on the cob
    d = ImageDraw.Draw(S["corn"])
    for i in range(12):
        for j in range(17):
            x, y = i * 10.7, j * 7.6
            d.rounded_rectangle([x + 0.6, y + 0.6, x + 9.8, y + 6.9], 3, fill=(244, 202 + (i * j) % 14, 74 + (i * 7 + j * 5) % 24, 255), outline=(196, 140, 34, 255))
    out.update({"s_" + k: (v, 128 if k in ("corn", "strawberry", "curd", "curd_white", "pumpkin", "watermelon") else 64) for k, v in S.items()})
    return out


class Sheet:
    def __init__(self, kept=None):
        """Paints the sheet (about 20 s), or reads one saved earlier with save()."""
        if kept and os.path.exists(kept + ".json"):
            self.im = Image.open(kept + ".png")
            self.cells = json.load(open(kept + ".json"))
            return
        self.cells, used = {}, set()
        G = SHEET // UNIT
        self.im = Image.new("RGBA", (SHEET, SHEET), (90, 110, 60, 0))
        for name, (pic, size) in sorted(pictures().items(), key=lambda kv: -kv[1][1]):
            k = size // UNIT
            for i in range(G * G):
                cx, cy = i % G, i // G
                block = {(cx + a, cy + b) for a in range(k) for b in range(k)}
                if cx % k == 0 and cy % k == 0 and cx + k <= G and cy + k <= G and not block & used:
                    break
            else:
                raise SystemExit("plant sheet is full at " + name)
            used |= block
            # alpha and color are shrunk apart, so the cut edge keeps the leaf's color
            r, g, b, a = pic.split()
            small = Image.merge("RGBA", [c.resize((size, size), Image.LANCZOS) for c in (r, g, b, a)])
            self.im.paste(small, (cx * UNIT, cy * UNIT))
            pad = 1.5
            self.cells[name] = ((cx * UNIT + pad) / SHEET, 1 - (cy * UNIT + size - pad) / SHEET, (size - 2 * pad) / SHEET)
        print("plant sheet:", len(self.cells), "pictures,", len(used), "of", G * G, "cells")

    def save(self, path):
        self.im.save(path + ".png")
        json.dump(self.cells, open(path + ".json", "w"))

    def uv(self, name, u, v):
        x, y, s = self.cells[name]
        return (x + s * min(1, max(0, u)), y + s * min(1, max(0, v)))


if __name__ == "__main__":
    import sys
    s = Sheet()
    s.save(sys.argv[-1])
