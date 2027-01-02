"""The far trees' part is RETIRED: Tools/world/bake_far_trees.py makes them from the tree models now (B2160).
Style copies of the pine bough atlas and the far-tree picture atlas (B449): pine boughs are drawn from scratch
as saw-edged twigs in three blue-greens; the far trees (flat pictures of the classic trees) are repainted in the
drawn style's clear leaf greens with a light side and a shaded side, so tree lines far away match the painted
trees up close. Same size, layout, names and cut-out shapes as the originals.

Run from unity/: python3 -I Tools/style/paint_far_trees.py Assets/World/Art/Textures Assets/Style/Resources/Style/Tex
Add --far-only to repaint only the far-tree pictures (the pine boughs have since been repainted by hand-tuned passes;
needles() here no longer draws the atlas that is committed, so don't run it without checking).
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


def twig(d, r, x0, y0, ang, length, needle, dark, light):
    """One pine twig: short pointed needles packed along a hidden stem, angled toward its tip, so the twig
    reads as a bristly brush and not as a leaf. Needles on the upper side take the lighter green."""
    ca, sa = math.cos(ang), math.sin(ang)
    n = max(8, int(length / (needle * 0.16)))
    for i in range(n):
        t = i / (n - 1)
        px, py = x0 + ca * t * length, y0 + sa * t * length
        ln = needle * (1.0 - 0.45 * t) * r.uniform(0.8, 1.15)
        wd = needle * 0.085
        for side in (-1, 1):
            a = ang + side * r.uniform(0.55, 0.85)
            ex, ey = px + math.cos(a) * ln, py + math.sin(a) * ln
            nx, ny = -math.sin(a) * wd, math.cos(a) * wd
            up = math.sin(a) < math.sin(ang)                      # this needle points more skyward than its twig
            d.polygon([(px - nx, py - ny), (px + nx, py + ny), (ex, ey)], fill=light if up else dark)
    d.polygon([(x0, y0), (x0 + ca * length, y0 + sa * length), (x0 - sa * needle * 0.07, y0 + ca * needle * 0.07)], fill=dark)


def needles():
    """Pine boughs drawn from scratch (2 x 2 tiles like the original): a dense, bristly bough of needle
    twigs with side twigs of their own, longest low down, in deep blue-greens that lighten toward the tip.
    No bare stem shows, so a bough can't be read as a fern frond."""
    S = 2
    T = 512 * S
    sheet = Image.new("RGBA", (1024, 1024), (0, 0, 0, 0))
    greens = [(20, 58, 52), (30, 78, 60), (42, 98, 68), (60, 120, 78), (84, 142, 90)]
    for k in range(4):
        r = random.Random(50 + k)
        im = Image.new("RGBA", (T, T), (0, 0, 0, 0))
        d = ImageDraw.Draw(im)
        cx, top, bottom = T * 0.5, T * 0.05, T * 0.97
        rows = 15
        for i in range(rows):                                    # bottom twigs first, upper ones overlap them
            f = i / (rows - 1)                                   # 0 at the bottom, 1 at the tip
            y = bottom - (bottom - top) * (0.04 + 0.80 * f)
            ln = T * (0.40 - 0.30 * f) * r.uniform(0.85, 1.1)
            nd = T * (0.085 - 0.03 * f)
            tone = min(3, int(f * 3.4))
            for side in (-1, 1):
                ang = -math.pi / 2 + side * (1.12 + r.uniform(-0.14, 0.14) - 0.25 * f)
                # two side twigs part way out, then the twig itself on top of them
                for part, turn in ((0.30, 0.55), (0.55, -0.5)):
                    bx, by = cx + math.cos(ang) * ln * part, y + math.sin(ang) * ln * part
                    twig(d, r, bx, by, ang + side * turn, ln * 0.42, nd * 0.85, greens[tone], greens[tone + 1])
                twig(d, r, cx, y, ang, ln, nd, greens[tone], greens[tone + 1])
        twig(d, r, cx, bottom - (bottom - top) * 0.80, -math.pi / 2, T * 0.17, T * 0.055, greens[3], greens[4])   # the tip
        twig(d, r, cx, bottom, -math.pi / 2, (bottom - top) * 0.80, T * 0.05, greens[1], greens[2])               # needles over the stem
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
    # bark is not green, and on the autumn tree it is grayer than any leaf
    not_leaf = np.where(autumn, sat < 0.14, rgb[..., 1] <= rgb[..., 0] * 1.06)
    trunk = (row < 2) & ~pine & (ty > 0.70) & (np.abs(tx - 0.5) < 0.10) & not_leaf
    # light from the upper left across each crown, broken up by the picture's own light and dark
    v = np.clip(0.78 - 0.50 * ty - 0.26 * tx + (lum - mean_lum) * 2.2, 0, 0.999)
    leaf = bands(v, [(40, 92, 48), (60, 118, 54), (86, 144, 60), (118, 168, 74)])
    gold = bands(v, [(170, 96, 30), (204, 128, 36), (226, 160, 48), (240, 190, 76)])
    # Far pines (B1984, build 3748): the old tones (28, 70, 58 up to 84, 138, 92) drew a far pine forest pale mint
    # behind deep green pines up close. A far picture faces the sky and takes the full light, where a near pine's
    # boughs are mostly in their own shade (measured on the ridge still: far 115, 187, 142 against near 65, 108, 92),
    # so its tones are the near pines' color as it shows on screen, not the needle picture's own. Light and dark
    # follow the classic picture's own boughs more than the crown-wide slope, so each tree keeps its tiers.
    # Second pass (simulation on the 3748 ridge still, 78%): in four close tones a far forest was one dark, even
    # mass. Five tones, wider apart and a little greener, spread over the whole of the picture's own light and dark,
    # so each far pine shows lit tiers over dark gaps; the mean stays where the near pines are.
    vp = np.clip(0.50 + (lum - mean_lum) * 8.0 + 0.10 * (0.5 - tx) + 0.10 * (0.5 - ty), 0, 0.999)
    # The near pines' needles are (38, 69, 44) in their picture now and show about 1.4 times that in the sun
    # (53, 97, 62). A far picture shows about (2.3, 1.8, 1.65) times its own color (measured on the 3748 ridge still
    # with the haze taken out, and the smaller top lift since), so its middle tone is (23, 54, 37).
    fir = bands(vp, [(10, 28, 22), (16, 40, 29), (23, 54, 37), (33, 71, 46), (47, 91, 57)])
    out = np.where(autumn[..., None], gold, np.where(pine[..., None], fir, leaf))
    out = np.where(trunk[..., None], np.array([100, 76, 56], np.float32), out)
    # crowns become solid shapes: small dark gaps inside them are closed
    alpha = im.getchannel("A").filter(ImageFilter.MaxFilter(5)).filter(ImageFilter.MinFilter(5))
    res = np.dstack([out, np.asarray(alpha, np.float32)[..., None]]).astype(np.uint8)
    res[..., :3] = np.where(res[..., 3:4] > 0, res[..., :3], np.array([52, 108, 52], np.uint8))
    Image.fromarray(res, "RGBA").save(os.path.join(out_dir, "world_impostor_atlas.png"))
    print("made ->", os.path.join(out_dir, "world_impostor_atlas.png"))


if "--far-only" not in sys.argv:
    needles()
far_trees()
