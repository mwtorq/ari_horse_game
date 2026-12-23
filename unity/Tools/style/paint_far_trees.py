"""Style copies of the pine bough atlas and the far-tree picture atlas (B449): pine boughs become solid, layered
painted boughs in three blue-greens; the far trees (flat pictures of the classic trees) are repainted in the
drawn style's clear leaf greens with a light side and a shaded side, so tree lines far away match the painted
trees up close. Same size, layout, names and cut-out shapes as the originals.

Run from unity/: python3 -I Tools/style/paint_far_trees.py Assets/World/Art/Textures Assets/Style/Resources/Style/Tex
"""
import os, sys
import numpy as np
from PIL import Image, ImageFilter

src_dir, out_dir = sys.argv[1], sys.argv[2]


def bands(v, tones):
    """Maps 0..1 values onto a few flat tones (crisp steps)."""
    t = np.array(tones, np.float32)
    return t[np.clip((v * len(tones)).astype(int), 0, len(tones) - 1)]


def needles():
    im = Image.open(os.path.join(src_dir, "world_needle_atlas.png")).convert("RGBA")
    a = im.getchannel("A")
    solid = a.filter(ImageFilter.MaxFilter(9)).filter(ImageFilter.MinFilter(5))      # close the gaps between needles
    solid = solid.filter(ImageFilter.GaussianBlur(1.5)).point(lambda v: 255 if v > 110 else 0).filter(ImageFilter.GaussianBlur(0.7))
    n = im.size[0]
    yy, xx = np.mgrid[0:n, 0:n].astype(np.float32)
    # within each 512 tile: light on the upper left of every bough, deep shade toward its lower right
    ty, tx = (yy % 512) / 512.0, (xx % 512) / 512.0
    dens = np.asarray(a.filter(ImageFilter.GaussianBlur(9)), np.float32) / 255.0       # thick middle vs feathery edge
    v = np.clip(0.62 - 0.35 * ty - 0.25 * tx + 0.45 * (1.0 - dens) + 0.10 * np.sin(yy * 0.11) , 0, 0.999)
    rgb = bands(v, [(28, 70, 58), (40, 92, 68), (58, 114, 78), (84, 138, 92)])
    out = np.dstack([rgb, np.asarray(solid, np.float32)[..., None]]).astype(np.uint8)
    # clear pixels carry the bough green: no dark fringe at the cut-out edge
    out[..., :3] = np.where(out[..., 3:4] > 0, out[..., :3], np.array([40, 92, 68], np.uint8))
    Image.fromarray(out, "RGBA").save(os.path.join(out_dir, "world_needle_atlas.png"))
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
