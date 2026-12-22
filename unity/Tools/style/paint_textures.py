"""Makes crisp, clean copies of the scenery's photo textures for the bright style prototype (B441).

Two brushed tries were judged too blurry, so this version goes the other way: flat clean color with sharp,
deliberate detail, the way stylized games draw their surfaces.

  ground (grass, meadow, path, sand ...)  drawn fresh: the old texture only supplies the broad color patches
                                          (blurred far past any detail); on top go thousands of sharp-edged
                                          strokes drawn at double size and scaled down: grass blades, fallen
                                          leaves, pebbles or sand flecks. Nothing of the photo's grit survives.
  walls, roofs, brick, stone              the photo's speckle is removed with a small median (it keeps plank gaps
                                          and brick joints), then edges are sharpened hard and color is enriched.

Every copy keeps its layout, tiling and average color, so it drops onto the same models and ground. Alpha is
copied untouched: the ground textures carry their smoothness there and it must stay low (see B189).

Copies go to Assets/Style/Resources/Style/Tex/ under the same file name; Style.StyleLook swaps them in by name
while the style is on. Sources are the project's own textures (licenses as listed in THIRD_PARTY_NOTICES.md).

Run from unity/:  python3 -I Tools/style/paint_textures.py Assets Assets/Style/Resources/Style/Tex
"""
import math
import os
import random
import sys
import numpy as np
from PIL import Image, ImageDraw, ImageFilter

SIZE = 1024
SS = 2                      # strokes are drawn at this many times the size, then scaled down: clean sharp edges

# ground: file (under Assets/), stroke kind, strokes at 1024, saturation gain
GROUND = [
    ("Ranch/Art/Textures/terrain_grass_matte.png", "blades", 15000, 1.25),
    ("Ranch/Art/Textures/terrain_dry_matte.png", "blades", 13000, 1.15),
    ("Ranch/Art/Textures/terrain_path_matte.png", "pebbles", 2600, 1.15),
    ("World/Art/Textures/world_grass_diff.png", "blades", 15000, 1.25),
    ("World/Art/Textures/world_meadow_diff.png", "blades", 15000, 1.25),
    ("World/Art/Textures/world_forest_diff.png", "leaves", 6500, 1.15),
    ("World/Art/Textures/world_field_diff.png", "leaves", 5000, 1.12),
    ("World/Art/Textures/world_path_diff.png", "pebbles", 2600, 1.15),
    ("World/Art/Textures/world_sand_diff.png", "flecks", 9000, 1.10),
    ("World/Art/Textures/world_beach_diff.png", "flecks", 9000, 1.10),
]
# built surfaces: file, median radius (0 = none), sharpen percent, saturation gain
BUILT = [
    ("World/Art/Textures/world_rock_diff.png", 2, 160, 1.08),
    ("Ranch/Art/Textures/barn_planks_diff.jpg", 2, 170, 1.22),
    ("Ranch/Art/Textures/paint_white_diff.jpg", 2, 150, 1.0),
    ("Ranch/Art/Textures/planks_white_diff.jpg", 2, 150, 1.05),
    ("Ranch/Art/Textures/planks_weathered_diff.jpg", 2, 170, 1.15),
    ("Ranch/Art/Textures/roof_slates_diff.jpg", 2, 170, 1.15),
    ("Ranch/Art/Textures/corrugated_iron_diff.jpg", 2, 150, 1.10),
    ("Ranch/Art/Textures/red_brick_diff.jpg", 2, 170, 1.18),
    ("Ranch/Art/Textures/stone_base_diff.jpg", 2, 160, 1.08),
    ("Ranch/Art/Textures/hay_diff.jpg", 1, 150, 1.15),
    ("World/Art/Textures/Town/town_siding_diff.jpg", 2, 150, 1.08),
    ("World/Art/Textures/Town/town_brick_diff.jpg", 2, 170, 1.18),
    ("World/Art/Textures/Town/town_cobble_diff.jpg", 2, 160, 1.08),
    ("World/Art/Textures/Town/town_roof_slate_diff.jpg", 2, 170, 1.15),
    ("World/Art/Textures/Town/town_stone_diff.jpg", 2, 160, 1.08),
    ("World/Art/Textures/Town/town_plaster_diff.jpg", 2, 150, 1.05),
]


def load(path):
    im = Image.open(path)
    alpha = im.getchannel("A") if im.mode == "RGBA" else None
    rgb = im.convert("RGB")
    if rgb.size != (SIZE, SIZE):
        rgb = rgb.resize((SIZE, SIZE), Image.LANCZOS)
        if alpha is not None:
            alpha = alpha.resize((SIZE, SIZE), Image.LANCZOS)
    return rgb, alpha


def wrapped(im, pad, fn):
    """Runs a filter on a tileable picture: wrap a border around it, filter, cut the border off again."""
    a = np.pad(np.asarray(im), ((pad, pad), (pad, pad), (0, 0)), mode="wrap")
    out = fn(Image.fromarray(a, "RGB"))
    return out.crop((pad, pad, pad + im.size[0], pad + im.size[1]))


def saturate(a, gain):
    g = a @ np.array([0.299, 0.587, 0.114], np.float32)
    return g[..., None] + (a - g[..., None]) * gain


def finish(a, mean_before, alpha, dst):
    """Puts the average color back where the source had it (seasons and far-ground colors are tuned to it)."""
    a = np.clip(a, 0, 1)
    a = np.clip(a * (mean_before / np.maximum(a.reshape(-1, 3).mean(0), 1e-4)), 0, 1)
    res = Image.fromarray((a * 255 + 0.5).astype(np.uint8), "RGB")
    os.makedirs(os.path.dirname(dst), exist_ok=True)
    if alpha is not None:
        res.putalpha(alpha)
        res.save(dst)
    else:
        res.save(dst, quality=92)
    return dst


def shade(c, k):
    return tuple(int(max(0, min(255, v * k))) for v in c)


def stroke_shapes(kind, rnd, x, y):
    """One stroke as a list of (polygon points, brightness) in double-size pixels, darkest part first."""
    a = rnd.uniform(0, math.tau)
    ca, sa = math.cos(a), math.sin(a)

    def rot(px, py):
        return (x + px * ca - py * sa, y + px * sa + py * ca)

    if kind == "blades":
        # a tapered blade with a slight bend, plus its darker underside along one edge
        ln, wd, bend = rnd.uniform(26, 60), rnd.uniform(4.5, 8.5), rnd.uniform(-9, 9)
        k = rnd.choice([0.74, 0.84, 0.92, 1.0, 1.08, 1.18, 1.30])
        blade = [rot(0, -wd / 2), rot(ln * 0.55, -wd / 2 + bend * 0.5), rot(ln, bend), rot(ln * 0.55, wd / 2 + bend * 0.5), rot(0, wd / 2)]
        under = [rot(0, 0), rot(ln * 0.55, bend * 0.5), rot(ln, bend), rot(ln * 0.55, wd / 2 + bend * 0.5), rot(0, wd / 2)]
        return [(blade, k), (under, k * 0.86)]
    if kind == "leaves":
        ln, wd = rnd.uniform(16, 40), rnd.uniform(9, 18)
        k = rnd.choice([0.62, 0.78, 0.92, 1.05, 1.22, 1.45])
        leaf = [rot(-ln / 2, 0), rot(-ln * 0.15, -wd / 2), rot(ln * 0.3, -wd * 0.35), rot(ln / 2, 0), rot(ln * 0.3, wd * 0.35), rot(-ln * 0.15, wd / 2)]
        half = [rot(-ln / 2, 0), rot(ln / 2, 0), rot(ln * 0.3, wd * 0.35), rot(-ln * 0.15, wd / 2)]
        return [(leaf, k), (half, k * 0.84)]
    if kind == "pebbles":
        # small angular stones, close to the ground color, each with a thin dark edge on one side
        r1, r2 = rnd.uniform(3, 11), rnd.uniform(0.6, 1.0)
        k = rnd.choice([0.86, 0.93, 1.05, 1.10, 1.15])
        n = rnd.choice([5, 6, 7])
        ring = [(math.cos(i / n * math.tau) * r1 * rnd.uniform(0.75, 1.1), math.sin(i / n * math.tau) * r1 * r2 * rnd.uniform(0.75, 1.1)) for i in range(n)]
        shadow = [rot(px + r1 * 0.16, py + r1 * 0.16) for px, py in ring]
        stone = [rot(px, py) for px, py in ring]
        return [(shadow, 0.78), (stone, k)]
    # flecks: small sharp grains
    r1 = rnd.uniform(2.5, 6.5)
    k = rnd.choice([0.80, 0.90, 1.08, 1.16])
    return [([rot(-r1, 0), rot(0, -r1 * 0.7), rot(r1, 0), rot(0, r1 * 0.7)], k)]


def ground(path, out_dir, kind, count, sat):
    rgb, alpha = load(path)
    src = np.asarray(rgb, np.float32) / 255.0
    mean_before = src.reshape(-1, 3).mean(0)
    # broad color patches only: blurred far past any photographic detail, then given back some contrast
    base = wrapped(rgb, 96, lambda im: im.filter(ImageFilter.GaussianBlur(30)))
    b = np.asarray(base, np.float32) / 255.0
    b = mean_before + (b - mean_before) * 1.6
    b = np.clip(saturate(b, sat), 0, 1)
    big = SIZE * SS
    canvas = Image.fromarray((b * 255 + 0.5).astype(np.uint8), "RGB").resize((big, big), Image.BICUBIC)
    colors = np.asarray(canvas)
    draw = ImageDraw.Draw(canvas)
    rnd = random.Random(sum(os.path.basename(path).encode()))          # the same picture on every run
    strokes = []
    for _ in range(count):
        x, y = rnd.uniform(0, big), rnd.uniform(0, big)
        c = tuple(int(v) for v in colors[int(y) % big, int(x) % big])
        strokes.append((x, y, c, stroke_shapes(kind, rnd, x, y)))
    strokes.sort(key=lambda s: s[3][-1][1])                            # dark strokes underneath, light on top
    edge = 70
    for x, y, c, shapes in strokes:
        shifts = [(0, 0)]
        # a stroke near an edge is drawn again on the far side, so the texture tiles
        sx = big if x < edge else -big if x > big - edge else 0
        sy = big if y < edge else -big if y > big - edge else 0
        if sx: shifts.append((sx, 0))
        if sy: shifts.append((0, sy))
        if sx and sy: shifts.append((sx, sy))
        for poly, k in shapes:
            for dx, dy in shifts:
                draw.polygon([(px + dx, py + dy) for px, py in poly], fill=shade(c, k))
    out = canvas.resize((SIZE, SIZE), Image.LANCZOS)
    a = np.asarray(out, np.float32) / 255.0
    return finish(a, mean_before * 1.0, alpha, os.path.join(out_dir, os.path.basename(path)))


def built(path, out_dir, r, sharpen, sat):
    rgb, alpha = load(path)
    src = np.asarray(rgb, np.float32) / 255.0
    mean_before = src.reshape(-1, 3).mean(0)

    def clean(im):
        if r > 0:
            im = im.filter(ImageFilter.MedianFilter(2 * r + 1))
        return im.filter(ImageFilter.UnsharpMask(radius=2.2, percent=sharpen, threshold=2))

    out = wrapped(rgb, 16, clean)
    a = saturate(np.asarray(out, np.float32) / 255.0, sat)
    return finish(a, mean_before, alpha, os.path.join(out_dir, os.path.basename(path)))


if __name__ == "__main__":
    assets, out_dir = sys.argv[-2], sys.argv[-1]
    for rel, kind, count, sat in GROUND:
        src = os.path.join(assets, rel)
        print("drawn ->", ground(src, out_dir, kind, count, sat) if os.path.exists(src) else "missing " + src)
    for rel, r, sharpen, sat in BUILT:
        src = os.path.join(assets, rel)
        print("cleaned ->", built(src, out_dir, r, sharpen, sat) if os.path.exists(src) else "missing " + src)
