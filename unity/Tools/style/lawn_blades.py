"""Draws the lawn and long grass tufts blade by blade in the shape of the cards they go on.

A lawn card is 62 cm wide and 17 cm high, a long grass card 72 by 36 cm (make_tuft in Tools/blender/build_env.py), but their
pictures were square tufts that open out like a vase. Stretched over the cards they lay flat and wide: each tuft beside a path
was a green bowl, and on a slope the lawn stood in shelves (B1984, build 3766: Pine Brook, the Covered Bridge, the ranger
station). Here each blade is drawn squeezed by its card's shape, so on the card it is thin, stands up and bends over at the
tip. The blades grow from several feet along the card at heights of their own, thinner toward its two ends, so the lawn closes
where tufts stand together and frays where they stop. Every picture keeps its own colors, read from the tufts it has.
Tools/seasons/bare_trees.py already draws the winter ones this way.

Safe to run twice: a finished picture carries the text mark blades=1. Run it again after anything that repaints an atlas.
Run from unity/: python3 -I Tools/style/lawn_blades.py
"""
import os
import numpy as np
from PIL import Image, ImageDraw, PngImagePlugin

A = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "Assets")
FILES = ["Ranch/Art/Textures/ground_tuft_atlas.png", "Style/Resources/Style/Tex/ground_tuft_atlas.png",
         "Rider/Resources/Seasons/ground_tuft_fall_atlas.png", "Rider/Resources/Seasons/ground_tuft_frost_atlas.png"]
S, K = 256, 4                                   # a tile's side, and how many times larger it is drawn
#        wide  feet blades  card width, m
TILES = [(3.6, 8, 260, 0.62), (3.6, 7, 230, 0.62), (2.0, 6, 180, 0.72), (2.0, 5, 150, 0.72)]


def palette(tile):
    """The colors a tuft has at 16 heights, each from dark to light."""
    out, last = [], None
    for j in range(16):
        part = tile[int(S - (j + 1) * S / 16):int(S - j * S / 16)]
        c = part[part[..., 3] > 200][:, :3].astype(float)
        if len(c) < 40:
            c = last
        else:
            c = c[np.argsort(c @ (0.3, 0.59, 0.11))]
            c = np.stack([c[int(q * (len(c) - 1))] for q in np.linspace(0.06, 0.94, 12)])
        last = c
        out.append(c)
    return [c if c is not None else next(d for d in out if d is not None) for c in out]


def draw(cell, colors):
    wide, feet, blades, across = TILES[cell]
    rng = np.random.default_rng(40 + cell)                       # the same blades in every season
    tile = Image.new("RGBA", (S * K, S * K), (0, 0, 0, 0))
    d = ImageDraw.Draw(tile)
    at = np.linspace(0.1, 0.9, feet) + rng.normal(0, 0.03, feet)
    tall = rng.uniform(0.74, 1.0, feet)
    up = rng.uniform(0.0, 0.05, feet)
    often = 1.15 - np.abs(at * 2 - 1)
    often /= often.sum()
    mm = S / (across * 1000)                                      # pixels to a millimeter across the card
    order = np.argsort(-rng.random(blades))
    for n in order:
        f = rng.choice(feet, p=often)
        x = np.clip(at[f] + rng.normal(0, 0.055), 0.03, 0.97) * S
        end = abs(x / S * 2 - 1)                                  # 0 in the middle of the card, 1 at its two ends
        long = tall[f] * (1 - 0.74 * end ** 1.7) * (rng.uniform(0.7, 1.0) if rng.random() < 0.45 else rng.uniform(0.3, 0.72)) * S * 0.97
        lean = rng.normal(0, 0.28) + (x / S - at[f]) * 2.5 + (x / S - 0.5) * 1.3 # outer blades of a clump lean out of it
        room = (S - 5 - x) if lean > 0 else (x - 5)
        lean = np.sign(lean) * min(abs(lean), max(0.0, room) / long * wide)
        y0 = S - (up[f] + rng.uniform(0, 0.05)) * S
        t = np.linspace(0, 1, 11)
        xs = x + lean * long * t ** 1.8 / wide
        ys = y0 - long * (t - 0.22 * abs(lean) * t ** 2.2)
        half = rng.uniform(2.3, 4.0) * mm * 0.5                   # a blade is 2 to 4 mm broad at the foot...
        half = max(half * 1.35, 0.85) * (1 - 0.86 * t ** 1.5)     # ...drawn a third broader, or it is lost in small copies
        q, side = rng.integers(12), rng.choice((-1, 1))
        for j in range(10):
            row = colors[int(np.clip((S - ys[j]) / S * 16, 0, 15))]
            c = row[q]
            lit = np.minimum(row[min(11, q + 2)] * 1.05, 255)
            a = [(xs[j] * K - half[j] * K, ys[j] * K), (xs[j] * K + half[j] * K, ys[j] * K),
                 (xs[j + 1] * K + half[j + 1] * K, ys[j + 1] * K - 1), (xs[j + 1] * K - half[j + 1] * K, ys[j + 1] * K - 1)]
            d.polygon(a, fill=tuple(int(v) for v in c) + (255,))
            b = [(xs[j] * K, ys[j] * K), (xs[j] * K + side * half[j] * K, ys[j] * K),
                 (xs[j + 1] * K + side * half[j + 1] * K, ys[j + 1] * K - 1), (xs[j + 1] * K, ys[j + 1] * K - 1)]
            d.polygon(b, fill=tuple(int(v) for v in lit) + (255,))
    a = np.asarray(tile).astype(np.float32)
    al = a[..., 3:] / 255
    small = lambda v: v.reshape(S, K, S, K, -1).mean((1, 3))
    alpha, pre = small(al), small(a[..., :3] * al)
    rows = np.stack([colors[int((S - 1 - y) / S * 16)].mean(0) for y in range(S)])[:, None]       # behind clear pixels: the row's own color
    rgb = np.where(alpha > 0.02, pre / np.maximum(alpha, 1e-3), rows)
    return np.concatenate([rgb, alpha * 255], -1).clip(0, 255).round().astype(np.uint8)


for name in FILES:
    path = os.path.join(A, name)
    im = Image.open(path)
    if im.text.get("blades"):
        continue
    a = np.asarray(im.convert("RGBA")).copy()
    for cell in range(4):
        part = a[:S, cell * S:(cell + 1) * S]
        new = draw(cell, palette(part))
        print(name.split("/")[-1], cell, "covers", round(float((part[..., 3] > 127).mean()), 2), "->", round(float((new[..., 3] > 127).mean()), 2))
        a[:S, cell * S:(cell + 1) * S] = new
    note = PngImagePlugin.PngInfo()
    for k, v in im.text.items():
        note.add_text(k, v)
    note.add_text("blades", "1")
    Image.fromarray(a, "RGBA").save(path, pnginfo=note, optimize=True)
