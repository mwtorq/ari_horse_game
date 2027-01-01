"""Style copies of the leaf and blossom card atlases (B449 step 2): each tile is a painted leaf clump (round lobes filled
with many small leaf dabs, light on the upper left, shade below), as in drawn games, instead of a photo spray.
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


def dab(d, x, y, ln, wd, ang, col):
    """One small painted leaf mark: a short pointed oval."""
    pts = []
    for k in range(9):
        t = k / 8.0
        pts.append((t * ln - ln * 0.5, math.sin(math.pi * t) ** 0.7 * wd))
    pts += [(px, -w) for px, w in reversed(pts)]
    ca, sa = math.cos(ang), math.sin(ang)
    d.polygon([(x + px * ca - py * sa, y + px * sa + py * ca) for px, py in pts], fill=col)


def clump(seed, blossoms=None):
    """A painted leaf clump, as in drawn games: a scalloped cauliflower shape filled with many small leaf dabs,
    darker below and in the hollows, light dabs gathered on the upper left where the sun hits."""
    r = random.Random(seed)
    im = Image.new("RGBA", (TILE, TILE), (0, 0, 0, 0))
    d = ImageDraw.Draw(im)
    c = TILE / 2
    # the clump: a ring of round lobes around a core
    lobes = [(c, c, TILE * 0.27)]
    for k in range(9):
        a = k / 9 * math.tau + r.uniform(-0.25, 0.25)
        rr = TILE * r.uniform(0.18, 0.23)
        lobes.append((c + math.cos(a) * rr, c + math.sin(a) * rr * 0.92, TILE * r.uniform(0.12, 0.16)))

    def inside(x, y):
        best = -1e9
        for lx, ly, lr in lobes:
            best = max(best, 1.0 - math.hypot(x - lx, y - ly) / lr)
        return best

    def shade(x, y, lx=None):
        # 0 = deep shade (lower right), 1 = full light (upper left)
        u = ((x - c) * -0.45 + (y - c) * -0.9) / (TILE * 0.36)
        return max(0.0, min(1.0, 0.5 + 0.5 * u))

    for lx, ly, lr in sorted(lobes, key=lambda l: l[1]):                     # lobe bodies: base tone by height
        t = shade(lx, ly)
        d.ellipse([lx - lr, ly - lr, lx + lr, ly + lr], fill=GREENS[0] if t < 0.35 else GREENS[1])
    # each lobe gets a light cap on its upper left, which makes the lobes read as rounded masses
    for lx, ly, lr in sorted(lobes, key=lambda l: l[1]):
        t = shade(lx, ly)
        if t > 0.25:
            o = lr * 0.18
            d.ellipse([lx - lr * 0.86 - o, ly - lr * 0.86 - o, lx + lr * 0.62 - o, ly + lr * 0.62 - o], fill=GREENS[2] if t < 0.7 else GREENS[3])
    # many small leaf dabs over everything; the ones at the rim stick out and make the edge leafy
    for _ in range(900):
        a, rr = r.uniform(0, math.tau), TILE * 0.48 * math.sqrt(r.random())
        x, y = c + math.cos(a) * rr, c + math.sin(a) * rr
        ins = inside(x, y)
        if ins < -0.10:
            continue
        if ins > 0.35 and r.random() < 0.45:
            continue                                                         # let the big light and shade masses show
        t = shade(x, y) + r.uniform(-0.13, 0.13) + (0.10 if ins < 0.15 else 0.0)
        col = DEEP if t < 0.12 else GREENS[0] if t < 0.32 else GREENS[1] if t < 0.52 else GREENS[2] if t < 0.74 else GREENS[3] if t < 0.92 else LIGHT
        ln = TILE * r.uniform(0.042, 0.062)
        dab(d, x, y, ln, ln * 0.36, a + r.uniform(-0.6, 0.6) + (0.0 if ins < 0.15 else math.pi / 2), col)
    if blossoms:
        for _ in range(26):
            a, rr = r.uniform(0, math.tau), TILE * r.uniform(0.05, 0.36)
            x, y, s = c + math.cos(a) * rr, c + math.sin(a) * rr, TILE * r.uniform(0.014, 0.022)
            if inside(x, y) < 0.0:
                continue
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


atlas("foliage_leaf_atlas.png", 10)      # then run leafy_cards.py: the game uses its real leaves, not this painted clump

# The world's autumn trees: the same clumps repainted in rust, orange and gold. Each dab keeps its light and
# shade (its place on the ramp), and soft patches lean a crown toward rust or toward gold, so a fall tree shows
# several colors the way the reference games paint theirs, with no green left in it.
import numpy as np
from PIL import ImageFilter
green = Image.open(os.path.join(out_dir, "foliage_leaf_atlas.png"))
g = np.asarray(green, np.float32)
lum = g[..., :3] @ np.array([0.3, 0.59, 0.11], np.float32)
solid = g[..., 3] > 128
lo, hi = np.percentile(lum[solid], [3, 97])
t = np.clip((lum - lo) / max(hi - lo, 1.0), 0, 1)
rng = random.Random(77)
patch = Image.new("L", green.size, 128)
pd = ImageDraw.Draw(patch)
# Build 3748 (style-fall-forest, 80%): up close each clump read as a painted blob with a dark bull's-eye, from 90
# small lean patches (a dark spot in the middle of a clump) over an airbrushed inside. Now a few broad patches lean
# a whole clump toward rust or gold, and leaf-sized dabs, each a step lighter or darker, cover the inside of every
# clump, so a crown is made of leaves all the way in.
for _ in range(16):
    x, y, r = rng.randrange(1024), rng.randrange(1024), rng.randrange(170, 330)
    pd.ellipse((x - r, y - r, x + r, y + r), fill=rng.choice((40, 90, 170, 220)))
lean = (np.asarray(patch.filter(ImageFilter.GaussianBlur(80)), np.float32) - 128) / 128.0
jit = Image.new("L", (2048, 2048), 128)
jd = ImageDraw.Draw(jit)
for _ in range(5200):
    ln = rng.uniform(40, 64)
    dab(jd, rng.uniform(0, 2048), rng.uniform(0, 2048), ln, ln * 0.38, rng.uniform(0, math.tau), rng.choice((66, 92, 112, 146, 168, 196)))
leafy = (np.asarray(jit.resize((1024, 1024), Image.LANCZOS), np.float32) - 128) / 128.0
# Build 3743 (style-fall-forest, 78%): the crowns read as flat orange cutouts: every dab sat in the bright half of a
# very saturated ramp. Now each clump is shaded as a round mass (dark underneath and inside, light on its upper
# left), the patches lean harder toward rust or gold, and the ramp starts in a dark brown-maroon and ends in a
# softer gold, so a crown has a shaded side and depth between its clumps.
yy, xx = np.mgrid[0:g.shape[0], 0:g.shape[1]].astype(np.float32)
ty, tx = (yy % 512) / 512.0, (xx % 512) / 512.0
mass = np.clip(0.62 - 0.55 * (ty - 0.5) - 0.25 * (tx - 0.5), 0, 1)        # 1 upper left, 0 lower right of each clump
t = np.clip(t * 0.62 + mass * 0.38 + lean * 0.26 + leafy * 0.24 + 0.05, 0, 1)
RAMP = np.array([(70, 28, 20), (120, 46, 22), (172, 78, 28), (206, 128, 42), (224, 178, 82)], np.float32)
pos = t * (len(RAMP) - 1)
k = np.clip(pos.astype(int), 0, len(RAMP) - 2)
f = (pos - k)[..., None]
rgb = RAMP[k] * (1 - f) + RAMP[k + 1] * f
rgb[~solid] = RAMP[2]                      # clear pixels carry a leaf color, so cut-out edges show no dark fringe
warm = Image.fromarray(np.dstack([rgb, g[..., 3:4]]).clip(0, 255).astype(np.uint8), "RGBA")
# Not saved for fall any more (B1984, build 3748's style-fall-forest): painted gold clumps the size of a cart wheel
# stood among scarlet and green trees with real leaves. In fall the bright look shows the gold leaves of
# Tools/seasons/make_season_trees.py (Seasons/world_leaf_autumn_atlas) as they are. The winter leaves below still
# start from this picture.
atlas("foliage_bloom_atlas.png", 40, blossoms=[(250, 250, 244), (246, 168, 196), (238, 120, 160)])

# Winter: style copy of the seasons' leaf_winter_atlas (same name, so the style swaps it in by name): the autumn
# clumps as dry brown leaves under snow. Snow sits on the top edge of every clump and on the
# dabs that catch the light, a little under pure white (devices without HDR clip anything brighter), with blue shade.
import numpy as np
a = np.asarray(warm.convert("RGBA"), np.float32)
rgb, al = a[..., :3], a[..., 3]
lum = rgb @ np.array([0.3, 0.59, 0.11], np.float32)
# rust and gold go to warm dry browns, redder than they should read: the leaf shader's green-teal shade pulls them
# back toward brown
t = np.clip((lum - 60) / 150, 0, 1)[..., None]
dry = np.array([132, 62, 30], np.float32) * (1 - t) + np.array([208, 132, 66], np.float32) * t
solid = al > 128
cap = np.zeros_like(solid)
for up in range(3, a.shape[0] // 110, 3):                                         # open sky a little way above: a top edge
    above = np.roll(solid, up, axis=0); above[:up] = False
    cap |= solid & ~above
lit = lum > np.percentile(lum[solid], 80)
rng = np.random.default_rng(7)
coarse = rng.random((a.shape[0] // 24 + 1, a.shape[1] // 24 + 1)).astype(np.float32)
patch = np.asarray(Image.fromarray((coarse * 255).astype(np.uint8)).resize((a.shape[1], a.shape[0]), Image.BICUBIC), np.float32) / 255.0
snowy = solid & ((cap & (patch > 0.25)) | (lit & (patch > 0.5)))
white = np.where((lum > np.percentile(lum[solid], 45))[..., None], np.array([232, 238, 247], np.float32), np.array([188, 206, 236], np.float32))
out = np.where(snowy[..., None], white, dry)
img = np.dstack([np.clip(out, 0, 247), al]).astype(np.uint8)
Image.fromarray(img, "RGBA").save(os.path.join(out_dir, "leaf_winter_atlas.png"))
print("made ->", os.path.join(out_dir, "leaf_winter_atlas.png"))
