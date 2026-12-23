"""Style copies of the leaf and blossom card atlases (B449 step 2): each tile is a full, rounded clump of large,
simply drawn leaves in three clear greens with a darker underside and a light upper edge, instead of a photo spray.
Same size, 2 x 2 layout and names as the originals, so Style.StyleLook swaps them in by name.

Run from unity/: python3 -I Tools/style/paint_leaves.py Assets/Style/Resources/Style/Tex
"""
import math, os, random, sys
from PIL import Image, ImageDraw

out_dir = sys.argv[1]
S = 2            # drawn at twice the size, then reduced, for clean edges
TILE = 512 * S
GREENS = [(44, 86, 50), (60, 106, 54), (80, 126, 60), (102, 146, 70)]       # deeper: the game tints and grades these up
DEEP = (24, 66, 44)
LIGHT = (134, 170, 88)


def leaf(d, cx, cy, length, width, ang, fill, edge, vein):
    """A pointed oval leaf: darker rim below, lighter stroke along the midrib."""
    pts = []
    for k in range(25):
        t = k / 24.0
        w = math.sin(math.pi * t) ** 0.8 * width * (1.0 - 0.25 * t)
        pts.append((t * length, w))
    pts += [(x, -w) for x, w in reversed(pts)]
    ca, sa = math.cos(ang), math.sin(ang)
    rot = [(cx + x * ca - y * sa, cy + x * sa + y * ca) for x, y in pts]
    d.polygon(rot, fill=edge)
    inner = [(cx + (x * 0.94 + length * 0.02) * ca - (y * 0.80 - width * 0.10) * sa,
              cy + (x * 0.94 + length * 0.02) * sa + (y * 0.80 - width * 0.10) * ca) for x, y in pts]
    d.polygon(inner, fill=fill)
    d.line([(cx + length * 0.08 * ca, cy + length * 0.08 * sa), (cx + length * 0.86 * ca, cy + length * 0.86 * sa)],
           fill=vein, width=max(2, int(width * 0.10)))


def clump(seed, blossoms=None):
    r = random.Random(seed)
    im = Image.new("RGBA", (TILE, TILE), (0, 0, 0, 0))
    d = ImageDraw.Draw(im)
    c = TILE / 2
    leaves = []
    rings = [(0.36, 13, 0), (0.27, 11, 1), (0.17, 9, 2), (0.06, 6, 3)]       # outer leaves first, darker
    for radius, count, tone in rings:
        for k in range(count):
            a = k / count * math.tau + r.uniform(-0.2, 0.2)
            rr = TILE * radius * r.uniform(0.85, 1.1)
            x, y = c + math.cos(a) * rr * 0.72, c + math.sin(a) * rr * 0.72
            leaves.append((x, y, TILE * r.uniform(0.19, 0.24), TILE * r.uniform(0.056, 0.072),
                           a + r.uniform(-0.45, 0.45), tone))
    for x, y, ln, wd, a, tone in leaves:
        # leaves that point up catch the light, those that point down sit in shade
        up = -math.sin(a)
        t = max(0, min(3, tone + (1 if up > 0.45 else -1 if up < -0.45 else 0)))
        leaf(d, x, y, ln, wd, a, GREENS[t], DEEP if t < 3 else GREENS[1], LIGHT if t >= 2 else GREENS[t + 1])
    if blossoms:
        for _ in range(16):
            a, rr = r.uniform(0, math.tau), TILE * r.uniform(0.05, 0.34)
            x, y, s = c + math.cos(a) * rr, c + math.sin(a) * rr, TILE * r.uniform(0.022, 0.032)
            col = r.choice(blossoms)
            for p in range(5):
                pa = p / 5 * math.tau + a
                d.ellipse([x + math.cos(pa) * s - s, y + math.sin(pa) * s - s, x + math.cos(pa) * s + s, y + math.sin(pa) * s + s], fill=col)
            d.ellipse([x - s * 0.6, y - s * 0.6, x + s * 0.6, y + s * 0.6], fill=(250, 214, 80))
    return im.resize((TILE // S, TILE // S), Image.LANCZOS)


def atlas(name, seed, blossoms=None):
    im = Image.new("RGBA", (1024, 1024), (0, 0, 0, 0))
    for k in range(4):
        im.paste(clump(seed + k, blossoms), ((k % 2) * 512, (k // 2) * 512))
    # clear pixels carry the leaf green, so the edges of the cut-out never show a dark fringe
    px = im.load()
    base = Image.new("RGBA", im.size, GREENS[1] + (0,))
    base.alpha_composite(im)
    os.makedirs(out_dir, exist_ok=True)
    dst = os.path.join(out_dir, name)
    base.save(dst)
    print("made ->", dst)


atlas("foliage_leaf_atlas.png", 10)

# The world's autumn trees: the same clumps in gold and orange (green and red channels trade places, warmed).
green = Image.open(os.path.join(out_dir, "foliage_leaf_atlas.png"))
r_, g_, b_, a_ = green.split()
warm = Image.merge("RGBA", (g_.point(lambda v: min(255, int(v * 1.18 + 14))), r_.point(lambda v: min(255, int(v * 1.25 + 34))),
                            b_.point(lambda v: int(v * 0.45)), a_))
warm.save(os.path.join(out_dir, "world_leaf_autumn_atlas.png"))
print("made ->", os.path.join(out_dir, "world_leaf_autumn_atlas.png"))
atlas("foliage_bloom_atlas.png", 40, blossoms=[(250, 250, 244), (246, 168, 196), (238, 120, 160)])
