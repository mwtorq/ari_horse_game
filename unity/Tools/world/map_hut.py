"""Repaints Mountain Hut's hill on the map screen's painting (B1984).

The painting was made when the hut stood on a smooth gray bell, which showed as a gray disc.  hut_hill.py has made it a
craggy, wooded spur, so the disc is painted over from the finished data: the green around it, the spur's rock, its light
and shade, its pines and its lane.  Runs after hut_hill.py; does nothing once the disc is gone:
python3 -I map_hut.py <Assets/World/Data>
"""
import json, os, sys, zlib
import numpy as np
from PIL import Image, ImageDraw

OUT = sys.argv[1]
at = lambda name: os.path.join(OUT, name)
HUT, HALF = (4130.0, -1650.0), 4500.0
path = os.path.join(OUT, "..", "Art", "Textures", "world_map.jpg")
im = Image.open(path).convert("RGB")
W = im.size[0]
k = W / (2 * HALF)
cu, cv, R = (HUT[0] + HALF) * k, (HALF - HUT[1]) * k, 30.0 * W / 2048
b = int(R * 2)
x0, y0 = int(cu) - b, int(cv) - b
x1, y1 = min(W, int(cu) + b), int(cv) + b
a = np.asarray(im.crop((x0, y0, x1, y1))).astype(float)
V, U = np.mgrid[y0:y1, x0:x1] + 0.5
d = np.hypot(U - cu, V - cv)
ring = (d > 0.4 * R) & (d < 0.66 * R)
if np.median(a[ring][:, 1] - a[ring][:, 0]) > 20:
    raise SystemExit("map hut: no gray disc left")
water = (a[..., 2] > a[..., 0] + 15) & (a[..., 2] > 120)
good = (d > R) & (a[..., 1] - a[..., 0] > 20) & ~water & (a.sum(-1) > 300)
fill, wt = np.zeros_like(a), np.full(d.shape, 1e-6)


def pic(m):
    """A soft average, the same each way, by running means."""
    n = int(R * 0.9) | 1
    for _ in range(3):
        for ax in (0, 1):
            m = np.apply_along_axis(lambda q: np.convolve(np.pad(q, n // 2, mode="edge"), np.ones(n) / n, "valid"), ax, m)
    return m


wt += pic(good * 1.0)
for c in range(3):
    fill[..., c] = pic(a[..., c] * good) / wt
# The land as it is now: height for light and shade, paint for the spur's bare rock.
h = np.cumsum(np.frombuffer(zlib.decompress(open(at("height.bin"), "rb").read()), "<u2").reshape(3841, 3841).astype(np.int64), axis=1) & 0xFFFF
h = -60 + h / 65535 * 700
D = 2 * HALF / 3840
X, Z = U / k - HALF, HALF - V / k
i, j = np.clip(((Z + HALF) / D).astype(int), 2, 3838), np.clip(((X + HALF) / D).astype(int), 2, 3838)
gx, gz = (h[i, j + 2] - h[i, j - 2]) / (4 * D), (h[i + 2, j] - h[i - 2, j]) / (4 * D)
splat = np.frombuffer(zlib.decompress(open(at("splat.bin"), "rb").read()), np.uint8).reshape(3840, 3840, 10)
rock = np.clip(splat[np.minimum(i, 3839), np.minimum(j, 3839), 7] / 255.0, 0, 1)[..., None]
new = (fill * (1 - rock) + np.array([150, 148, 130]) * rock) * np.clip(1 + (-gx * 0.6 + gz * 0.6) * 0.9, 0.62, 1.25)[..., None]
mix = (np.clip((R * 1.08 - d) / (R * 0.2), 0, 1) * ~water)[..., None]
im.paste(Image.fromarray(np.clip(a * (1 - mix) + new * mix, 0, 255).astype(np.uint8)), (x0, y0))
trees = np.frombuffer(zlib.decompress(open(at("trees.bin"), "rb").read()), np.float32).reshape(-1, 5)
near = trees[np.hypot(trees[:, 0] - HUT[0], trees[:, 1] - HUT[1]) < R / k]
for t in near[::3]:
    im.putpixel((int((t[0] + HALF) * k), int((HALF - t[1]) * k)), (12, 26, 12) if t[2] in (5, 6) else (40, 70, 25))
dr = ImageDraw.Draw(im)
roads = [r["flat"] for r in json.load(open(at("props.json"), encoding="utf-8"))["roads"]]
for wide, ink in ((5, (112, 96, 70)), (3, (226, 204, 156))):
    for f in roads:
        pts = [((f[n] + HALF) * k, (HALF - f[n + 1]) * k) for n in range(0, len(f), 2)]
        if any(np.hypot(u - cu, v - cv) < R for u, v in pts):
            dr.line(pts, fill=ink, width=wide, joint="curve")
im.save(path, quality=92)
print("map hut: gray disc painted over, %d trees" % len(near[::3]))
