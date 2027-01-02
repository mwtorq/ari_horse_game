"""Meadow grass in flower (B1984): every blade of the open meadows was one of two heights, so wide country read as a lawn. Stems with
timothy, brome, foxtail and bluestem heads over the lawn's own blades, drawn four times as large and scaled down. WorldGrass.cs grows
them knee high in drifts on meadow ground. Nothing here is redder than 1.4 times its green: fall's leaves are told by that (Tuft.shader). Also writes the dried copy for fall and winter.
Run from unity/: python3 -I Tools/world/make_seed_grass.py Assets"""
import math, os, random, sys
import numpy as np
from PIL import Image, ImageDraw
from scipy import ndimage

A, S, C = sys.argv[1], 4, 256
base = Image.open(os.path.join(A, "Ranch/Art/Textures/ground_tuft_atlas.png")).convert("RGBA")
out = Image.new("RGBA", (4 * C, 2 * C), (0, 0, 0, 0))
STEM = [(150, 160, 84), (168, 166, 96), (140, 158, 82), (170, 148, 92)]
HEAD = [(158, 164, 104), (188, 176, 118), (174, 178, 116), (164, 140, 94)]


def shade(c, f):
    return tuple(int(max(0, min(255, v * f))) for v in c) + (255,)


def draw(cell, rnd):
    kind = cell % 4
    im = Image.new("RGBA", (C * S, C * S), (0, 0, 0, 0))
    d = ImageDraw.Draw(im)
    for n in range(rnd.randint(8, 10)):
        x0, lean = rnd.uniform(0.2, 0.8) * C, rnd.uniform(-0.16, 0.16)
        lean += (x0 / C - 0.5) * 0.2
        high = rnd.uniform(0.50, 0.80) * C
        tip = []
        for k in range(25):
            t = k / 24
            tip.append(((x0 + lean * high * t ** 1.8) * S, (C - 2 - high * t * (1 - 0.06 * abs(lean) * t)) * S))
        f = rnd.uniform(0.82, 1.12)
        for a, b, k in zip(tip, tip[1:], range(24)):
            d.line([a, b], fill=shade(STEM[kind], f * (0.72 + 0.34 * k / 24)), width=int((2.3 - 1.0 * k / 24) * S))
        if rnd.random() < 0.8:                                                # a flag leaf half way up
            k = rnd.randint(8, 14)
            sx, side = tip[k], rnd.choice((-1, 1))
            q = [(sx[0] + side * S * (34 * u - 6 * u * u), sx[1] - S * (40 * u - 46 * u * u)) for u in np.linspace(0, 1, 9)]
            for (a, b), w in zip(zip(q, q[1:]), np.linspace(3.2, 1.0, 8)):
                d.line([a, b], fill=shade(STEM[kind], f * 0.95), width=int(w * S))
        x, y = tip[-1]
        ux, uy = tip[-1][0] - tip[-3][0], tip[-1][1] - tip[-3][1]
        l = math.hypot(ux, uy) or 1
        ux, uy = ux / l, uy / l
        if kind in (0, 2):                                                    # a spike: timothy, slim; foxtail, thicker and bristled, nodding
            long, wide = (rnd.uniform(30, 44), 3.1) if kind == 0 else (rnd.uniform(26, 36), 4.2)
            nod = rnd.choice((-1, 1)) * (0.0 if kind == 0 else 0.5)
            for k in range(70):
                u = k / 69
                px = x + S * long * (ux * u - uy * nod * u * u * 0.6)
                py = y + S * long * (uy * u + abs(nod) * u * u * 0.6)
                w = wide * S * math.sin(math.pi * min(1, 0.12 + 0.86 * u)) ** 0.5
                for e in range(3):
                    a = rnd.uniform(-1, 1)
                    cx, cy = px - uy * a * w * 0.7, py + ux * a * w * 0.7
                    r = rnd.uniform(0.7, 1.3) * S
                    d.ellipse([cx - r, cy - r * 1.3, cx + r, cy + r * 1.3], fill=shade(HEAD[kind], f * rnd.uniform(0.74, 1.16)))
                if kind == 2 and k % 2 == 0:
                    a = rnd.choice((-1, 1))
                    d.line([(px, py), (px + S * (ux * 5 - uy * a * 6), py + S * (uy * 5 + ux * a * 6))], fill=shade(HEAD[kind], f * 1.12), width=S)
        else:                                                                 # an open head: brome droops in a loose spray, bluestem stands in a fork
            count, long = (15, rnd.uniform(34, 46)) if kind == 1 else (5, 30)
            nod = rnd.choice((-1, 1)) * (0.35 if kind == 1 else 0.0)
            for k in range(count):
                u = k / (count - 1)
                px, py = x + S * long * (ux * u + nod * u * u * 0.6), y + S * long * (uy * u + abs(nod) * u * u * 0.3)
                side = 1 if k % 2 else -1
                if kind == 1:                                                 # hair-fine branches of uneven reach, one spikelet hanging from each, two from the low ones
                    r = (12 * (1 - u) ** 0.7 + 2.5) * rnd.uniform(0.45, 1.15)
                    ends = [(px + side * r * S, py + S * rnd.uniform(-2, 7) * (1 - 0.5 * u))]
                    if u < 0.5:
                        ends.append((px + side * r * S * rnd.uniform(0.3, 0.7), py + S * rnd.uniform(-7, 1)))
                    for qx, qy in ends:
                        d.line([(px, py), (qx, qy)], fill=shade(HEAD[kind], f * 0.92), width=int(0.8 * S))
                        hang, size, tone = rnd.uniform(-0.5, 0.5), rnd.uniform(4.5, 7), f * rnd.uniform(0.78, 1.14)
                        for e in range(5):
                            v = e / 4
                            cx, cy, r1 = qx + S * hang * size * v, qy + S * size * v, S * 1.25 * math.sin(math.pi * (0.2 + 0.7 * v))
                            d.ellipse([cx - r1, cy - r1 * 1.3, cx + r1, cy + r1 * 1.3], fill=shade(HEAD[kind], tone * (1.08 - 0.16 * v)))
                else:
                    r = 15 * (1 - 0.5 * u)
                    qx, qy = px + side * r * S * 0.36, py - S * r
                    d.line([(px, py), (qx, qy)], fill=shade(HEAD[kind], f * 0.95), width=S)
                    for e in range(8):
                        v, r1 = 1 - e * 0.115, S * rnd.uniform(1.0, 1.4)
                        cx, cy = px + (qx - px) * v, py + (qy - py) * v
                        d.ellipse([cx - r1, cy - r1 * 1.9, cx + r1, cy + r1 * 1.9], fill=shade(HEAD[kind], f * rnd.uniform(0.8, 1.15)))
    a = np.asarray(im).astype(float)                                          # scaled down with the color weighed by its cover: no dark rims
    cover = a[..., 3:].reshape(C, S, C, S, 1).mean((1, 3))
    rgb = (a[..., :3] * a[..., 3:] / 255).reshape(C, S, C, S, 3).mean((1, 3)) / np.maximum(cover / 255, 1e-3)
    return Image.fromarray(np.concatenate([rgb, np.clip(cover * 1.5, 0, 255)], -1).clip(0, 255).astype(np.uint8), "RGBA")


for cell in range(8):
    rnd = random.Random(2027 + cell)
    tall = draw(cell, rnd)
    low = base.crop(((cell % 4) * C, 0, (cell % 4 + 1) * C, C)).resize((C, int(C * 0.5)), Image.LANCZOS)     # the leaves at the foot
    if cell >= 4:
        low = low.transpose(Image.FLIP_LEFT_RIGHT)
    full = tall.copy()
    front = Image.new("RGBA", (C, C), (0, 0, 0, 0))
    front.paste(low, (0, C - low.size[1]))
    full.alpha_composite(front)
    out.paste(full, ((cell % 4) * C, (cell // 4) * C))
px = np.asarray(out).copy()
# the clear dots take the color of the nearest blade, so small copies have no dark edges
near = ndimage.distance_transform_edt(px[..., 3] < 40, return_distances=False, return_indices=True)
px[..., :3] = px[..., :3][near[0], near[1]]
Image.fromarray(px).save(os.path.join(A, "World/Art/Textures/world_seed_grass_atlas.png"), optimize=True)
# the same plants dried out, for fall and winter: straw by each dot's own light, a little green left at the foot
lum = (px[..., :3] @ np.array([0.3, 0.59, 0.11]))[..., None] / 140.0
foot = np.clip((np.arange(2 * C) % C - 0.6 * C) / (0.4 * C), 0, 1)[:, None, None] * 0.3
dry = px.copy()
dry[..., :3] = np.clip(lum ** 0.9 * np.array([186, 160, 106.0]) * (1 - foot) + px[..., :3] * foot, 0, 255).astype(np.uint8)
Image.fromarray(dry).save(os.path.join(A, "Rider/Resources/Seasons/meadow_seed_fall_atlas.png"), optimize=True)
solid = px[..., 3] > 128
print("seed grass: reddest %.2f, cover %.2f" % ((px[..., 0][solid] / np.maximum(px[..., 1][solid], 1)).max(), solid.mean()))
