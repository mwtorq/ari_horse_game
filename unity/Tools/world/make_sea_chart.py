"""The chart on the lighthouse keeper's wall (B1984): the game's own coast around Point Lookout, drawn from the finished
land as an engraved sea chart: land in buff, depth lines, soundings in fathoms, a compass rose with its rhumb lines and a
border scale. Writes Textures/Town/town_sea_chart_diff.jpg. Run again after the shore changes:
python3 -I Tools/world/make_sea_chart.py Assets/World/Data
"""
import json, os, sys, zlib
import numpy as np
from PIL import Image, ImageDraw, ImageFont
from scipy import ndimage

DATA = sys.argv[1]
OUT = os.path.join(DATA, "..", "Art", "Textures", "Town", "town_sea_chart_diff.jpg")
W, H, S = 768, 528, 2                                                # drawn at twice the size
meta = json.load(open(os.path.join(DATA, "world.json")))
half = meta["half"]
raw = np.frombuffer(zlib.decompress(open(os.path.join(DATA, "height.bin"), "rb").read()), "<u2").reshape(3841, 3841)
land = np.cumsum(raw.astype(np.int64), axis=1) % 65536 / 65535.0 * 700 - 60
at = next(p for p in json.load(open(os.path.join(DATA, "props.json")))["props"] if p["m"] == "Lighthouse")
wide = 3400.0                                                       # meters across the sheet
cx, cz = at["x"] - float(sys.argv[2]) if len(sys.argv) > 2 else at["x"], at["z"]
x = cx + (np.arange(W * S) / (W * S) - 0.5) * wide
z = cz - (np.arange(H * S) / (H * S) - 0.5) * wide * H / W
gx, gz = np.meshgrid((x + half) / (2 * half) * 3840, (z + half) / (2 * half) * 3840)
h = ndimage.map_coordinates(ndimage.gaussian_filter(land, 1.6), [gz, gx], order=1, mode="nearest")
rng = np.random.default_rng(1984)


def soft(s):
    n = ndimage.gaussian_filter(rng.standard_normal(h.shape), s)
    return (n / n.std())[..., None]


paper = np.array((222.0, 207.0, 170.0)) * (1 + 0.025 * soft(70) + 0.012 * soft(6) + 0.008 * soft(1))
sea = h < 0
c = np.where(sea[..., None], paper, paper * np.array((0.93, 0.87, 0.74)))
ink = np.zeros(h.shape)
line = lambda level, px: np.abs(h - level) < px * np.maximum(np.hypot(*np.gradient(h)), 1e-4)
ink = np.maximum(ink, line(0.0, 1.9) * 0.95)
near = ndimage.distance_transform_edt(~sea)
for k, d in enumerate((7, 15, 25)):                                  # water lines along the shore, as engravers drew them
    off = ndimage.distance_transform_edt(sea)
    ink = np.maximum(ink, (np.abs(off - d) < 0.7) * sea * (0.5 - 0.13 * k))
for lv in (-4, -10, -20):
    dots = ((np.add.outer(np.arange(h.shape[0]), np.arange(h.shape[1])) // 5) % 3) > 0
    ink = np.maximum(ink, line(lv, 0.8) * dots * 0.55)
for lv in range(15, 400, 15):                                        # hills by their contour lines
    ink = np.maximum(ink, line(lv, 0.6) * (h > 2) * 0.35)
im = Image.fromarray((np.clip(ink, 0, 1) * 255).astype(np.uint8))
d = ImageDraw.Draw(im)
font = lambda s: ImageFont.load_default(size=s)
ox, oy = W * S * float(sys.argv[3] if len(sys.argv) > 3 else 0.24), H * S * 0.70
for k in range(32):                                                  # rhumb lines over the sea only
    a = np.pi * 2 * k / 32
    ray = Image.new("L", im.size); ImageDraw.Draw(ray).line([(ox, oy), (ox + 3000 * np.cos(a), oy + 3000 * np.sin(a))], fill=70 if k % 4 == 0 else 38, width=2)
    im = Image.fromarray(np.maximum(np.asarray(im), np.asarray(ray) * sea).astype(np.uint8))
d = ImageDraw.Draw(im)
for r, w in ((92, 3), (84, 1), (60, 1)):
    d.ellipse((ox - r, oy - r, ox + r, oy + r), outline=210, width=w)
for k in range(16):
    a = np.pi * 2 * k / 16 - np.pi / 2
    r = (116, 62, 84, 62)[k % 4]
    for s, fill in ((-1, 225), (1, 60)):
        b = a + s * np.pi / 16
        d.polygon([(ox, oy), (ox + r * np.cos(a), oy + r * np.sin(a)), (ox + 24 * np.cos(b), oy + 24 * np.sin(b))], fill=fill, outline=225)
d.text((ox, oy - 138), "N", font=font(34), fill=235, anchor="mm")
for _ in range(700):                                                 # soundings
    px, py = rng.integers(40, W * S - 40), rng.integers(40, H * S - 40)
    if h[py, px] < -1.5 and px % 2 == 0 and np.hypot(px - ox, py - oy) > 150 and near[py, px] == 0:
        box = np.asarray(im)[py - 14:py + 14, px - 20:px + 20]
        if box.size and box.max() < 90:
            d.text((px, py), str(max(1, int(-h[py, px] / 1.83 + 0.5))), font=font(17), fill=190, anchor="mm")
ink = np.asarray(im) / 255.0
for a, b, v in ((8, 11, .9), (16, 18, .8), (30, 32, .9)):            # the border and its scale
    m = np.zeros(h.shape, bool); m[a:-a, a:-a] = True; m[b:-b, b:-b] = False
    ink = np.where(m, v, ink)
ring = np.zeros(h.shape, bool); ring[18:-18, 18:-18] = True; ring[30:-30, 30:-30] = False
ticks = ((np.arange(h.shape[1])[None, :] // 48 + np.arange(h.shape[0])[:, None] // 48) % 2) > 0
ink = np.where(ring, np.where(ticks, 0.85, 0), ink)
outer = np.ones(h.shape, bool); outer[8:-8, 8:-8] = False
ink = np.where(outer, 0, ink)
c = c * (1 - ink[..., None]) + np.array((58.0, 44.0, 32.0)) * ink[..., None]
fx, fy = np.abs(np.arange(h.shape[1]) / h.shape[1] * 4 % 1 - 0.0), np.abs(np.arange(h.shape[0]) / h.shape[0] * 2 % 1)
fold = np.minimum(np.minimum(fx, 1 - fx)[None, :] * 384, np.minimum(fy, 1 - fy)[:, None] * 528)
c *= (1 - 0.10 * np.exp(-(fold / 3.0) ** 2))[..., None]              # it has been folded
lx, lz = (at["x"] - cx) / wide + 0.5, 0.5
out = Image.fromarray(np.clip(c, 0, 255).astype(np.uint8))
g = ImageDraw.Draw(out); px, py = lx * W * S, lz * H * S
for k in range(8):                                                   # the light itself, in red
    a = np.pi * k / 4
    g.line([(px + 8 * np.cos(a), py + 8 * np.sin(a)), (px + 26 * np.cos(a), py + 26 * np.sin(a))], fill=(150, 34, 26), width=4)
g.ellipse((px - 6, py - 6, px + 6, py + 6), fill=(150, 34, 26))
out.resize((W, H), Image.LANCZOS).save(OUT, quality=90)
print("sea chart drawn, sea over %.0f%%" % (100 * sea.mean()))
