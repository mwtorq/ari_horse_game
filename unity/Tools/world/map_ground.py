"""Paints the map screen's ground again from the finished land (B1984).

make_world.py paints world_map.jpg before the steps that reshape the land: the melting edge of the snow, the dry grass around
the deserts, the shores of Gannet Rock and the lighthouse cape, the mountains' ravines. This lays the same painting (ground
by layer, light and shade, sea by depth, a dot for every third tree) from the finished data. Brooks and roads are drawn again on top;
farm buildings, the town and the show grounds keep what was painted. Runs last:
python3 -I map_ground.py <Assets/World/Data>
"""
import json, os, sys, zlib
import numpy as np
from PIL import Image, ImageDraw, ImageFilter

OUT = sys.argv[1]
at = lambda name: os.path.join(OUT, name)
HALF, N = 4500.0, 3840
D = 2 * HALF / N
path = os.path.join(OUT, "..", "Art", "Textures", "world_map.jpg")
old = Image.open(path).convert("RGB")
W = old.size[0]
k = W / (2 * HALF)
splat = np.frombuffer(zlib.decompress(open(at("splat.bin"), "rb").read()), np.uint8).reshape(N, N, 10)
h = np.cumsum(np.frombuffer(zlib.decompress(open(at("height.bin"), "rb").read()), "<u2").reshape(N + 1, N + 1).astype(np.int64), axis=1) & 0xFFFF
h = (-60 + h / 65535 * 700).astype(np.float32)[:N, :N]
trees = np.frombuffer(zlib.decompress(open(at("trees.bin"), "rb").read()), "<f4").reshape(-1, 5)
data = json.load(open(at("props.json"), encoding="utf-8"))

# the colors and the light are make_world.py's, lifted
col = np.array([[0.36, 0.52, 0.20], [0.50, 0.58, 0.26], [0.55, 0.45, 0.32], [0.80, 0.70, 0.30], [0.22, 0.28, 0.14],
                [0.86, 0.74, 0.50], [0.90, 0.84, 0.66], [0.48, 0.46, 0.44], [0.95, 0.96, 0.98], [0.72, 0.38, 0.26]], np.float32)
rgb = (splat.astype(np.float32) / 255) @ col
gz, gx = np.gradient(h, D)
rgb *= np.clip(0.75 + (-gx * 0.6 + gz * 0.6) * 1.2, 0.35, 1.3)[..., None]
rgb = 1 - (1 - np.clip(rgb, 0, 1)) ** 1.7                                     # as bright as the painting was, and the snow keeps its relief
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from water_depth import surface
sea = ((h < 0) | (surface(data)[:N, :N] > h))[..., None]
deep = np.clip(-h / 30, 0, 1)[..., None]
rgb = np.where(sea, (1 - deep) * np.array([0.25, 0.70, 0.75]) + deep * np.array([0.05, 0.30, 0.55]), rgb)
new = Image.fromarray(np.clip(rgb[::-1] * 255, 0, 255).astype(np.uint8)).resize((W, W), Image.LANCZOS)
a = np.asarray(new).copy()
t = trees[(trees[:, 3] >= 0.3)][::3]
u, v = ((t[:, 0] + HALF) * k).astype(int), ((HALF - t[:, 1]) * k).astype(int)
ok = (u >= 0) & (u < W) & (v >= 0) & (v < W)
ink = np.where(np.isin(t[:, 2], (5, 6))[:, None], (12, 26, 12), np.where((t[:, 2] == 7)[:, None], (150, 90, 30), (40, 70, 25)))
a[v[ok], u[ok]] = ink[ok]

# what the old painting holds beyond the ground: farm buildings, the town, the show grounds
o = np.asarray(old).astype(int)
X, Z = (np.arange(W) + 0.5) / k - HALF, HALF - (np.arange(W) + 0.5) / k
inks = np.zeros((W, W), bool)
for c in ((150, 52, 40), (196, 186, 170), (214, 190, 140)):
    inks |= (np.abs(o - np.array(c)).max(-1) < 14) & (np.hypot(X[None, :] - 300, Z[:, None]) < 2600)
grow = lambda m, n: np.asarray(Image.fromarray(np.uint8(m) * 255).filter(ImageFilter.MaxFilter(n))) > 0
inks = grow(np.asarray(Image.fromarray(np.uint8(inks) * 255).filter(ImageFilter.MinFilter(3))) > 0, 7)
a = np.where(inks[..., None], o, a).astype(np.uint8)
im = Image.fromarray(a)
dr = ImageDraw.Draw(im)
uv = lambda p: ((p[0] + HALF) * k, (HALF - p[1]) * k)
for rv in data.get("rivers") or []:
    f = np.array(rv["flat"], float).reshape(-1, 4)
    if f[0, 2] == f[-1, 2]:
        continue                                                              # a pond or a canal: in the ground's own water
    for p, q in zip(f, f[1:]):
        dr.line([uv((p[0], p[2])), uv((q[0], q[2]))], fill=(70, 178, 186), width=max(2, int(round((p[3] + q[3]) * k))))
roads = [[(r["flat"][q], r["flat"][q + 1]) for q in range(0, len(r["flat"]), 2)] for r in data["roads"]]
for wide, tone in ((5, (112, 96, 70)), (3, (226, 204, 156))):
    for p in roads:
        dr.line([uv(q) for q in p], fill=tone, width=wide, joint="curve")
im = Image.fromarray(np.where(inks[..., None], o, np.asarray(im)).astype(np.uint8))
diff = np.abs((np.asarray(im).astype(float) - o)[:2048, :2048].reshape(256, 8, 256, 8, 3).mean((1, 3))).max()   # broad patches: the saved picture's own grain does not count
if diff < 14:
    raise SystemExit("map ground: up to date (%.2f)" % diff)
im.save(path, quality=90)
print("map ground: painted again, %.1f of 255 different in the most changed spot" % diff)
