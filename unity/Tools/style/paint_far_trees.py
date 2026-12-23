"""Style copies of the pine bough atlas and the far-tree picture atlas (B449): pine boughs are drawn from scratch
as saw-edged twigs in three blue-greens; the far trees (flat pictures of the classic trees) are repainted in the
drawn style's clear leaf greens with a light side and a shaded side, so tree lines far away match the painted
trees up close. Same size, layout, names and cut-out shapes as the originals.

Run from unity/: python3 -I Tools/style/paint_far_trees.py Assets/World/Art/Textures Assets/Style/Resources/Style/Tex
"""
import math, os, random, sys
import numpy as np
from PIL import Image, ImageDraw, ImageFilter

src_dir, out_dir = sys.argv[1], sys.argv[2]


def bands(v, tones):
    """Maps 0..1 values onto a few flat tones (crisp steps)."""
    t = np.array(tones, np.float32)
    return t[np.clip((v * len(tones)).astype(int), 0, len(tones) - 1)]


def spray(d, x0, y0, ang, length, width, dark, light):
    """One painted pine twig: a pointed, saw-edged tongue, its sunny side a lighter green."""
    ca, sa = math.cos(ang), math.sin(ang)
    def at(t, w):
        return (x0 + ca * t * length - sa * w, y0 + sa * t * length + ca * w)
    k = 14
    up, down = [], []
    for i in range(k + 1):
        t = i / k
        w = width * math.sin(math.pi * min(1.0, t * 1.15)) ** 0.6 * (1.0 - 0.55 * t)
        saw = 1.0 if i % 2 == 0 else 0.72                       # needle tips along the edge
        up.append(at(t, -w * saw)); down.append(at(t, w * saw))
    d.polygon(up + down[::-1], fill=dark)
    spine = [at(i / k, 0) for i in range(k + 1)]
    d.polygon(up + spine[::-1], fill=light)


def needles():
    """Pine boughs drawn from scratch (2 x 2 tiles like the original): a stem with saw-edged twigs to both
    sides, longest at the bottom, in three blue-greens, lighter toward the tip of the bough."""
    S = 2
    T = 512 * S
    sheet = Image.new("RGBA", (1024, 1024), (0, 0, 0, 0))
    greens = [(30, 78, 62), (44, 100, 72), (62, 122, 82), (86, 144, 94)]
    for k in range(4):
        r = random.Random(50 + k)
        im = Image.new("RGBA", (T, T), (0, 0, 0, 0))
        d = ImageDraw.Draw(im)
        cx, top, bottom = T * 0.5, T * 0.06, T * 0.97
        rows = 9
        for i in range(rows):                                    # bottom twigs first, upper ones overlap them
            f = i / (rows - 1)                                   # 0 at the bottom, 1 at the tip
            y = bottom - (bottom - top) * (0.10 + 0.78 * f)
            ln = T * (0.36 - 0.24 * f) * r.uniform(0.88, 1.08)
            wd = T * (0.058 - 0.022 * f)
            tone = 0 if f < 0.3 else 1 if f < 0.7 else 2
            for side in (-1, 1):
                ang = -math.pi / 2 + side * (1.02 + r.uniform(-0.12, 0.12))
                spray(d, cx, y, ang, ln, wd, greens[tone], greens[tone + 1])
        spray(d, cx, bottom - (bottom - top) * 0.80, -math.pi / 2, T * 0.20, T * 0.04, greens[2], greens[3])   # the tip
        d.line([(cx, bottom), (cx, bottom - (bottom - top) * 0.82)], fill=(74, 58, 44), width=max(3, T // 90))
        sheet.paste(im.resize((512, 512), Image.LANCZOS), ((k % 2) * 512, (k // 2) * 512))
    base = Image.new("RGBA", sheet.size, greens[1] + (0,))       # clear pixels carry the green: no dark fringe
    base.alpha_composite(sheet)
    base.save(os.path.join(out_dir, "world_needle_atlas.png"))
    print("made ->", os.path.join(out_dir, "world_needle_atlas.png"))


def far_trees():
    im = Image.open(os.path.join(src_dir, "world_impostor_atlas.png")).convert("RGBA")
    a = np.asarray(im.getchannel("A"), np.float32) / 255.0
    rgb = np.asarray(im.convert("RGB"), np.float32) / 255.0
    n = im.size[0]
    cell = n // 4
    yy, xx = np.mgrid[0:n, 0:n].astype(np.float32)
    ty, tx = (yy % cell) / cell, (xx % cell) / cell
    row = (yy // cell).astype(int)
    soft = np.asarray(im.convert("RGB").filter(ImageFilter.GaussianBlur(5)), np.float32) / 255.0
    r, g, b = soft[..., 0], soft[..., 1], soft[..., 2]
    # what kind of tree each picture is, judged from the whole picture (not pixel by pixel)
    autumn = np.zeros((n, n), bool)
    pine = np.zeros((n, n), bool)
    mean_lum = np.zeros((n, n), np.float32)
    lum = soft @ np.array([0.299, 0.587, 0.114], np.float32)
    for cy in range(4):
        for cx in range(4):
            sl = (slice(cy * cell, (cy + 1) * cell), slice(cx * cell, (cx + 1) * cell))
            m = a[sl] > 0.5
            if not m.any():
                continue
            cr, cg, cb = rgb[sl][m].mean(0)
            autumn[sl] = cr > cg * 1.05
            pine[sl] = (cb > cr * 0.8) and not cr > cg * 1.05
            mean_lum[sl] = lum[sl][m].mean()
    sat = rgb.max(-1) - rgb.min(-1)
    raw_lum = rgb @ np.array([0.299, 0.587, 0.114], np.float32)
    trunk = (row < 2) & ~pine & (ty > 0.66) & (np.abs(tx - 0.5) < 0.10) & (sat < 0.10) & (raw_lum < 0.22)
    # light from the upper left across each crown, broken up by the picture's own light and dark
    v = np.clip(0.78 - 0.50 * ty - 0.26 * tx + (lum - mean_lum) * 2.2, 0, 0.999)
    leaf = bands(v, [(40, 92, 48), (60, 118, 54), (86, 144, 60), (118, 168, 74)])
    gold = bands(v, [(170, 96, 30), (204, 128, 36), (226, 160, 48), (240, 190, 76)])
    fir = bands(v, [(28, 70, 58), (40, 92, 68), (58, 114, 78), (84, 138, 92)])
    out = np.where(autumn[..., None], gold, np.where(pine[..., None], fir, leaf))
    out = np.where(trunk[..., None], np.array([100, 76, 56], np.float32), out)
    # crowns become solid shapes: small dark gaps inside them are closed
    alpha = im.getchannel("A").filter(ImageFilter.MaxFilter(5)).filter(ImageFilter.MinFilter(5))
    res = np.dstack([out, np.asarray(alpha, np.float32)[..., None]]).astype(np.uint8)
    res[..., :3] = np.where(res[..., 3:4] > 0, res[..., :3], np.array([52, 108, 52], np.uint8))
    Image.fromarray(res, "RGBA").save(os.path.join(out_dir, "world_impostor_atlas.png"))
    print("made ->", os.path.join(out_dir, "world_impostor_atlas.png"))


needles()
far_trees()
