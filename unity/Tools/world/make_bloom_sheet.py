"""Lavender and roses for Ridge Vineyard (B2560), drawn here from nothing (our own work, no photos), three 1024 x 1024 cut-out sheets
with the same layout, one for each look of the year (World.VineSeasons swaps them):
  ridge_bloom_atlas.png        summer: lavender in flower, roses in bloom
  ridge_bloom_green_atlas.png  spring and fall: the clipped green lavender, roses in leaf
  ridge_bloom_bare_atlas.png   winter: gray lavender, bare rose canes
Layout: top half two clumps of lavender from the side, then two sprays of a rose bush, and a strip of solid leaves along the
bottom (the dark middle of the plants). _bloom_row() and _rose_bush() in ridge_art.py lay their cards on it.
python3 -I Tools/world/make_bloom_sheet.py   (run from unity/; about half a minute)"""
import math
import random

import numpy as np
from PIL import Image, ImageDraw, ImageFilter

OUT = "Assets/World/Art/Textures/Town/"
Q, N = 3, 512                                                        # drawn three times larger, then brought down
STRIP = 64                                                           # the solid strip, in finished pixels


def tone(c, k, rng=None, hue=0):
    if rng:
        c = [v + rng.uniform(-hue, hue) for v in c]
    return tuple(int(max(0, min(255, v * k))) for v in c) + (255,)


def blade(d, a, b, w, c):
    """A narrow leaf or stem from a to b, widest a third of the way up."""
    dx, dy = b[0] - a[0], b[1] - a[1]
    ln = math.hypot(dx, dy) + 1e-6
    nx, ny = -dy / ln * w / 2, dx / ln * w / 2
    m = (a[0] + dx * 0.4, a[1] + dy * 0.4)
    d.polygon([(a[0] - nx * 0.5, a[1] - ny * 0.5), (m[0] - nx, m[1] - ny), b, (m[0] + nx, m[1] + ny), (a[0] + nx * 0.5, a[1] + ny * 0.5)], fill=c)


def spot(im, x, y, rx, ry, turn, c):
    """A turned oval, drawn as a polygon."""
    ca, sa = math.cos(turn), math.sin(turn)
    ImageDraw.Draw(im).polygon([(x + rx * math.cos(t) * ca - ry * math.sin(t) * sa, y + rx * math.cos(t) * sa + ry * math.sin(t) * ca)
                                for t in [math.tau * k / 14 for k in range(14)]], fill=c)


def lavender(seed, look):
    """A clump seen from the side: narrow gray-green leaves low down, and over them a dome of flower spikes on thin stems."""
    rng, n = random.Random(seed), N * Q
    im = Image.new("RGBA", (n, n), (0, 0, 0, 0))
    d = ImageDraw.Draw(im)
    leafy = {"bloom": (104, 122, 84), "green": (112, 130, 84), "bare": (122, 124, 104)}[look]
    reach = 0.56 if look == "bloom" else 0.62 if look == "green" else 0.50
    for layer in range(3):                                           # back to front, the front ones lighter
        k0 = 0.58 + 0.2 * layer
        for _ in range(230 if look == "bloom" else 330):
            a = rng.gauss(0, 0.52)
            x0 = n * (0.5 + 0.30 * math.sin(a) + rng.uniform(-0.07, 0.07))
            y0 = n * (1.0 - rng.uniform(0, 0.10))
            ln = n * reach * rng.uniform(0.35, 1.0) * math.cos(a * 0.8)
            # each leaf leaves the clump a little to the side and turns up
            b = (x0 + math.sin(a * 1.1 + rng.uniform(-0.25, 0.25)) * ln * 0.75, y0 - ln)
            b = (min(n * 0.985, max(n * 0.015, b[0])), max(n * 0.02, b[1]))
            blade(d, (x0, y0), b, Q * rng.uniform(5, 9), tone(leafy, k0 * rng.uniform(0.82, 1.15), rng, 7))
        if look != "bloom":
            continue
        for _ in range(44 if layer < 2 else 36):
            a = rng.uniform(-1, 1) * 0.86
            top = n * (0.95 * math.cos(a * 0.92) * rng.uniform(0.80, 1.0))
            base = (n * (0.5 + 0.16 * math.sin(a)), n * 0.96)
            tip = (n * 0.5 + math.sin(a) * n * 0.50 * rng.uniform(0.82, 1.0), n - top * 0.985)
            bend = (0.5 * base[0] + 0.5 * tip[0] - math.sin(a) * n * 0.03, 0.5 * (base[1] + tip[1]))
            pts = [((1 - t) ** 2 * base[0] + 2 * t * (1 - t) * bend[0] + t * t * tip[0], (1 - t) ** 2 * base[1] + 2 * t * (1 - t) * bend[1] + t * t * tip[1])
                   for t in [q / 24 for q in range(25)]]
            d.line(pts, fill=tone((112, 126, 88), k0 * rng.uniform(0.9, 1.1)), width=int(Q * 3.2))
            hue = rng.choice(((112, 92, 156), (124, 102, 166), (102, 84, 148), (134, 114, 172)))
            long = rng.uniform(0.17, 0.25) * n
            dx, dy = pts[24][0] - pts[18][0], pts[24][1] - pts[18][1]
            dl = math.hypot(dx, dy)
            ux, uy = dx / dl, dy / dl
            rings = 9
            for q in range(rings + 1):                               # whorls of buds up the spike, one set apart below the rest
                t = q / rings
                back = long * (1 - t) + (long * 0.16 if q == 0 else 0)
                cx, cy = tip[0] - ux * back, tip[1] - uy * back
                wide = Q * (7.4 - 4.2 * t) * (0.8 if q == 0 else 1)
                for s in (-1, 1, -0.45, 0.45, 0):
                    off = s * wide
                    c = tone(hue, k0 * (1.08 if s == 0 else 0.92 - 0.14 * abs(s)) * rng.uniform(0.84, 1.18), rng, 8)
                    spot(im, cx - uy * off + ux * Q * 2 * (1 - abs(s)), cy + ux * off + uy * Q * 2 * (1 - abs(s)), Q * 4.0, Q * 6.4, math.atan2(uy, ux) + math.pi / 2 + s * 0.55, c)
                if rng.random() < 0.3:                               # an open floret, paler
                    spot(im, cx + rng.uniform(-1, 1) * wide, cy, Q * 3.2, Q * 3.2, 0, tone((176, 152, 212), k0))
    return im


def rose_leaf(im, x, y, r, turn, c, rng):
    """One toothed leaflet with its paler midrib."""
    ca, sa = math.cos(turn), math.sin(turn)
    at = lambda u, v: (x + u * ca - v * sa, y + u * sa + v * ca)
    side = []
    for k in range(13):
        t = k / 12
        w = math.sin(math.pi * t ** 0.8) * 0.46 * (1 + 0.10 * (k % 2))
        side.append((t * 2 * r - r, w * r * 1.25))
    d = ImageDraw.Draw(im)
    d.polygon([at(u, v) for u, v in side] + [at(u, -v) for u, v in reversed(side)], fill=c)
    d.polygon([at(u, v) for u, v in side] + [at(r, 0), at(-r, 0)], fill=tone(c[:3], 0.84))       # one half in its own shade
    d.line([at(-r, 0), at(r * 0.9, 0)], fill=tone(c[:3], 1.28), width=max(1, int(Q * 1.1)))


def rose(im, x, y, r, c, rng):
    """A full garden rose: wide outer petals, then rings of smaller ones wound round a dark heart."""
    turn = rng.uniform(0, 6.28)
    for ring, (rr, n_, k) in enumerate(((1.0, 6, 0.80), (0.80, 6, 0.96), (0.60, 5, 0.86), (0.42, 5, 1.06), (0.26, 4, 0.9))):
        for q in range(n_):
            a = turn + ring * 0.55 + math.tau * q / n_
            px, py = x + math.cos(a) * r * rr * 0.50, y + math.sin(a) * r * rr * 0.46
            lit = 1.0 + 0.16 * (-math.sin(a)) + rng.uniform(-0.05, 0.05)                         # lit from above
            spot(im, px, py, r * rr * 0.40, r * rr * 0.56, a, tone(c, k * lit * 0.80, rng, 3))   # its shaded edge, then the petal
            spot(im, px - math.cos(a) * r * 0.035, py - math.sin(a) * r * 0.035, r * rr * 0.37, r * rr * 0.52, a, tone(c, k * lit, rng, 3))
    spot(im, x, y, r * 0.10, r * 0.13, turn, tone(c, 0.5))


def roses(seed, look, color):
    """A spray of the bush: canes fanning up from the bottom, leaves in fives, blooms among them."""
    rng, n, h = random.Random(seed), N * Q, (N - STRIP) * Q
    im = Image.new("RGBA", (n, h), (0, 0, 0, 0))
    d = ImageDraw.Draw(im)
    spots = []
    for k in range(15):
        a = -0.95 + 1.9 * (k + rng.uniform(0.1, 0.9)) / 15
        ln = h * rng.uniform(0.66, 0.93) * (1 - 0.18 * abs(a))
        x0, y0 = n * (0.5 + rng.uniform(-0.05, 0.05)), h
        pts = [(min(n * 0.93, max(n * 0.07, x0 + math.sin(a) * ln * t * (0.35 + 0.35 * t))), y0 - ln * t * (1 - 0.12 * t * abs(a))) for t in [q / 16 for q in range(17)]]
        for q in range(16):
            d.line(pts[q:q + 2], fill=tone((86, 74, 52) if look == "bare" else (70, 84, 44), rng.uniform(0.85, 1.15)), width=int(Q * (7.5 - 4.5 * q / 16)))
        for q in range(4, 17, 2):
            (px, py), s = pts[q], rng.choice((-1, 1))
            if look == "bare":
                e = (px + s * rng.uniform(14, 34) * Q, py - rng.uniform(12, 34) * Q)
                d.line([(px, py), e], fill=tone((92, 78, 56), rng.uniform(0.8, 1.15)), width=int(Q * 2.6))
                if rng.random() < 0.25:
                    spot(im, *e, Q * 5, Q * 6, 0, tone((150, 52, 34), rng.uniform(0.7, 1)))      # a red hip left on
                continue
            spots.append((px, py, q / 16))
    if look == "bare":
        return im
    leaf = (62, 92, 42) if look == "bloom" else (74, 100, 42)
    for layer in range(3):
        for px, py, t in spots:
            for _ in range(2):
                x, y = px + rng.gauss(0, 23) * Q, py + rng.gauss(0, 20) * Q
                x, y = min(n - 24 * Q, max(24 * Q, x)), min(h - 20 * Q, max(24 * Q, y))
                a, c = rng.uniform(0, 6.28), tone(leaf, (0.60 + 0.2 * layer) * rng.uniform(0.85, 1.18), rng, 6)
                rose_leaf(im, x, y, Q * rng.uniform(13, 18), a, c, rng)
    if look == "bloom":
        for k in range(13):
            for _ in range(60):
                x, y = rng.uniform(0.14, 0.86) * n, rng.uniform(0.10, 0.66) * h
                if all(math.hypot(x - a, y - b) > 54 * Q for a, b in roses.at[seed]) and im.getpixel((int(x), int(y)))[3] > 0:
                    roses.at[seed].append((x, y))
                    rose(im, x, y, Q * rng.uniform(20, 30), [v * rng.uniform(0.92, 1.08) for v in color], rng)
                    break
    return im


roses.at = {5: [], 9: []}


def strip(look):
    rng = random.Random(77)
    w, h = 2 * N * Q, STRIP * Q
    im = Image.new("RGBA", (w, h), (46, 56, 34, 255) if look != "bare" else (66, 64, 50, 255))
    d = ImageDraw.Draw(im)
    for _ in range(2600):
        x, y = rng.uniform(0, w), rng.uniform(0, h)
        blade(d, (x, y), (x + rng.uniform(-14, 14) * Q, y - rng.uniform(14, 34) * Q), Q * rng.uniform(4, 8), tone((92, 106, 68) if look != "bare" else (104, 102, 82), rng.uniform(0.45, 0.9), rng, 5))
    return im


def bleed(im):
    """Color pushed out under the clear pixels, so the small copies of the picture keep no dark rim."""
    a = np.asarray(im).astype(np.float32)
    rgb, al = a[..., :3] * (a[..., 3:] > 127), (a[..., 3] > 127).astype(np.float32)
    out, have = rgb.copy(), al.copy()
    flat, mask = Image.fromarray(rgb.astype(np.uint8), "RGB"), Image.fromarray((al * 255).astype(np.uint8), "L")
    for s in (2, 4, 8, 16, 32, 64):
        f = ImageFilter.BoxBlur(s)
        wt, col = np.asarray(mask.filter(f)).astype(np.float32) / 255, np.asarray(flat.filter(f)).astype(np.float32)
        new = (have < 0.5) & (wt > 0.06)
        out[new] = (col / np.maximum(wt, 1e-6)[..., None])[new]
        have[new] = 1
    out[have < 0.5] = rgb[al > 0.5].mean(0)
    return Image.fromarray(np.dstack([np.clip(out, 0, 255), a[..., 3]]).astype(np.uint8), "RGBA")


for look, name in (("bloom", "ridge_bloom_atlas"), ("green", "ridge_bloom_green_atlas"), ("bare", "ridge_bloom_bare_atlas")):
    roses.at = {5: [], 9: []}
    sheet = Image.new("RGBA", (2 * N * Q, 2 * N * Q), (0, 0, 0, 0))
    sheet.paste(lavender(3, look), (0, 0))
    sheet.paste(lavender(8, look), (N * Q, 0))
    sheet.paste(roses(5, look, (196, 48, 58)), (0, N * Q))
    sheet.paste(roses(9, look, (226, 138, 148)), (N * Q, N * Q))
    sheet.paste(strip(look), (0, (2 * N - STRIP) * Q))
    bleed(sheet.resize((2 * N, 2 * N), Image.LANCZOS)).save(OUT + name + ".png", optimize=True)
    print(name)
