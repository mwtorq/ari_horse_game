"""Style copy of the grass and wildflower tuft atlas (B449 step 3): dense, long drawn blades in three greens with
lighter sunlit tips, a few tiny daisies in the lawn, and bold five-petal flowers. Same size (1024 x 512), 4 x 2 layout and name as the original
(top row: lawn, lawn, tall, tall-dry; bottom row: four wildflower tufts), so Style.StyleLook swaps it in by name.

Run from unity/: python3 -I Tools/style/paint_tufts.py Assets/Style/Resources/Style/Tex
"""
import math, os, random, sys
from PIL import Image, ImageDraw

out_dir = sys.argv[1]
S = 3
T = 256 * S
GREENS = [(74, 112, 50), (96, 134, 56), (120, 156, 62), (144, 176, 76)]       # yellow-green and calm: the game grades greens up      # bright lime-emerald, as in the reference games
LIGHT = (176, 198, 104)
PETALS = [[(250, 250, 244)], [(246, 160, 192), (238, 112, 156)], [(252, 214, 72)], [(250, 250, 244), (236, 120, 160), (252, 214, 72)]]


def blade(d, x0, h, w, lean, tone):
    """A long, thin tapered blade from the tile's bottom edge, bending to one side; its upper part is a lighter
    green, as the reference games paint sunlit grass tips."""
    left, right = [], []
    for k in range(13):
        t = k / 12.0
        cx = x0 + lean * t * t
        y = T - 2 - h * t
        ww = w * (1 - t) ** 0.8
        left.append((cx - ww, y)); right.append((cx + ww, y))
    d.polygon(left + right[::-1], fill=GREENS[tone])
    tip = min(3, tone + 1)
    d.polygon(left[6:] + right[6:][::-1], fill=GREENS[tip] if tone < 3 else LIGHT)
    mid = [((l[0] + r[0]) / 2, l[1]) for l, r in zip(left, right)]
    return mid[-1]


def tile(seed, height, flowers=None, daisies=0):
    r = random.Random(seed)
    im = Image.new("RGBA", (T, T), (0, 0, 0, 0))
    d = ImageDraw.Draw(im)
    tips = []
    for layer, tone in ((0, 0), (1, 1), (2, 2), (3, 3)):          # back blades darker and taller
        n = 17 - 2 * layer
        for k in range(n):
            x = T * (0.06 + 0.88 * (k + r.uniform(0.1, 0.9)) / n)
            h = T * height * r.uniform(0.62, 1.0) * (1.0 - 0.12 * layer)
            tips.append(blade(d, x, h, T * r.uniform(0.016, 0.026), T * r.uniform(-0.16, 0.16), tone))
    if daisies:
        # a few tiny white daisies down in the lawn, as in the reference meadows
        for _ in range(daisies):
            s = T * r.uniform(0.022, 0.03)
            x, y = T * r.uniform(0.15, 0.85), T * r.uniform(0.55, 0.8)
            for p in range(6):
                a = p / 6 * math.tau
                d.ellipse([x + math.cos(a) * s - s * 0.7, y + math.sin(a) * s * 0.6 - s * 0.5, x + math.cos(a) * s + s * 0.7, y + math.sin(a) * s * 0.6 + s * 0.5], fill=(250, 250, 244))
            d.ellipse([x - s * 0.45, y - s * 0.35, x + s * 0.45, y + s * 0.35], fill=(246, 200, 70))
    if flowers:
        for tip in r.sample(tips, 7):
            s = T * r.uniform(0.030, 0.042)
            x, y = min(max(tip[0], s * 2.2), T - s * 2.2), max(tip[1] + T * 0.02, s * 2.2)
            col = r.choice(flowers)
            for p in range(5):
                a = p / 5 * math.tau + r.uniform(0, 1)
                d.ellipse([x + math.cos(a) * s - s, y + math.sin(a) * s - s, x + math.cos(a) * s + s, y + math.sin(a) * s + s], fill=col)
            d.ellipse([x - s * 0.6, y - s * 0.6, x + s * 0.6, y + s * 0.6], fill=(246, 190, 60) if col != (252, 214, 72) else (236, 150, 50))
    return im.resize((256, 256), Image.LANCZOS)


im = Image.new("RGBA", (1024, 512), (0, 0, 0, 0))
for k, height in enumerate((0.78, 0.82, 0.94, 0.94)):
    im.paste(tile(100 + k, height, daisies=4 if k == 1 else 0), (k * 256, 0))
for k in range(4):
    im.paste(tile(200 + k, 0.80, PETALS[k]), (k * 256, 256))
base = Image.new("RGBA", im.size, GREENS[1] + (0,))        # clear pixels carry grass green: no dark fringe
base.alpha_composite(im)
os.makedirs(out_dir, exist_ok=True)
dst = os.path.join(out_dir, "ground_tuft_atlas.png")
base.save(dst)
print("made ->", dst)

# Winter: the seasons' dry tuft atlas, frosted. Blades go pale blue-white with a little straw left in them, so
# grass standing in the snow reads as snowed on instead of covering the snow with tan.
import numpy as _np
_src = os.path.join(os.path.dirname(os.path.abspath(sys.argv[-1])), "..", "..", "..", "Rider", "Resources", "Seasons", "ground_tuft_winter_atlas.png")
if os.path.exists(_src):
    _a = _np.asarray(Image.open(_src).convert("RGBA"), _np.float32)
    _lum = (_a[..., :3] @ _np.array([0.3, 0.59, 0.11], _np.float32))[..., None] / 255.0
    _frost = _np.array([222, 232, 248], _np.float32) * (0.92 + 0.08 * _lum)        # keeps each blade's light and shade
    _a[..., :3] = _np.clip(_a[..., :3] * 0.08 + _frost * 0.92, 0, 250)
    _dst = os.path.join(sys.argv[-1], "ground_tuft_winter_atlas.png")
    Image.fromarray(_a.astype(_np.uint8), "RGBA").save(_dst)
    print("made ->", _dst)
else:
    print("missing", _src)
