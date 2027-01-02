"""The sandy patches around the deserts (B1984) lay in the grass with round, smooth edges, like spilled paint. Every edge between sand or
red earth and grass is now frayed: each bit of ground is taken from a few meters off, now this way, now that, and grit and single
tufts break up what is left. Roads, yards, fields, steep rock and the ground under junipers stay. Done once (flag "patchedges"):
python3 -I patch_edges.py <Assets/World/Data>"""
import json, os, sys, zlib
import numpy as np
from scipy import ndimage

at = lambda name: os.path.join(sys.argv[1], name)
data = json.load(open(at("props.json"), encoding="utf-8"))
if data.get("patchedges"):
    print("patch edges: already frayed")
    sys.exit()
N, D = 3840, 9000.0 / 3840
rows = int((-1500 + 4500) / D)                                                  # the southern dry lands
S = np.frombuffer(zlib.decompress(open(at("splat.bin"), "rb").read()), np.uint8).reshape(N, N, 10).copy()
h = (np.cumsum(np.frombuffer(zlib.decompress(open(at("height.bin"), "rb").read()), "<u2").reshape(3841, 3841).astype(np.int64), axis=1) & 0xFFFF) / 65535.0 * 700.0 - 60.0
gz, gx = np.gradient(h[:rows, :N].astype(np.float32), D)
T = np.frombuffer(zlib.decompress(open(at("trees.bin"), "rb").read()), "<f4").reshape(-1, 5)
F = S[:rows].astype(np.float32)
GRASS, MEADOW, PATH, FIELD, FOREST, SAND, BEACH, ROCK, SNOW, RED = range(10)
dry = (F[..., SAND] + F[..., RED]) / 255.0
edge = ndimage.maximum_filter(dry, 13) - ndimage.minimum_filter(dry, 13) > 0.35
fixed = (F[..., PATH] > 160) | (F[..., ROCK] > 90) | (F[..., SNOW] > 15) | (F[..., FIELD] > 170) | (F[..., BEACH] > 60) | (np.hypot(gx, gz) > 0.5)
for key in ("roads", "lanes"):
    for rd in data.get(key) or []:
        f = rd.get("flat", [])
        for (a, b), (c, d) in zip(zip(f[::2], f[1::2]), zip(f[2::2], f[3::2])):
            for q in range(max(1, int(np.hypot(c - a, d - b) / 3)) + 1):
                u = q / max(1, int(np.hypot(c - a, d - b) / 3))
                i, j = int((b + (d - b) * u + 4500) / D), int((a + (c - a) * u + 4500) / D)
                if 0 <= i < rows and 0 <= j < N:
                    fixed[max(0, i - 3):i + 4, max(0, j - 3):j + 4] = True
for p in data["props"]:
    i, j = int((p["z"] + 4500) / D), int((p["x"] + 4500) / D)
    if 0 <= i < rows and 0 <= j < N and p["m"] not in ("CanyonGrass", "Yucca", "DuneGrass", "RedSlab", "RedBoulders", "FieldTuft"):
        fixed[max(0, i - 4):i + 5, max(0, j - 4):j + 5] = True
for rv in data.get("rivers") or []:
    f = rv["flat"] if isinstance(rv, dict) else rv
    for k in range(0, len(f) - 3, 4):
        i, j, r = int((f[k + 2] + 4500) / D), int((f[k] + 4500) / D), int((f[k + 3] + 8) / D) + 1
        if 0 <= i < rows and 0 <= j < N:
            fixed[max(0, i - r):i + r + 1, max(0, j - r):j + r + 1] = True
ti, tj = ((T[:, 1] + 4500) / D).astype(int).clip(0, N - 1), ((T[:, 0] + 4500) / D).astype(int).clip(0, N - 1)
south = ti < rows
jun = np.zeros(len(T), bool)
jun[south] = (T[south, 2] >= 5) & (T[south, 2] <= 6) & (T[south, 3] < 0.4) & (F[ti[south], tj[south], SAND] + F[ti[south], tj[south], RED] > 140)
for di in (-1, 0, 1):
    for dj in (-1, 0, 1):
        fixed[(ti[jun] + di).clip(0, rows - 1), (tj[jun] + dj).clip(0, N - 1)] = True
rng = np.random.default_rng(78)


def waves(m):
    k = m / D
    c = rng.normal(0, 1, (int(rows / k) + 5, int(N / k) + 5)).astype(np.float32)
    return ndimage.zoom(c, k, order=3)[:rows, :N]


I, J = np.mgrid[:rows, :N].astype(np.float32)
U = (19 * waves(48) + 11 * waves(17) + 6 * waves(7)) / D
V = (19 * waves(48) + 11 * waves(17) + 6 * waves(7)) / D
w = np.clip(1 - ndimage.gaussian_filter(fixed.astype(np.float32), 2.0) * 2.5, 0, 1)
w *= np.clip(ndimage.gaussian_filter(edge.astype(np.float32), 4) * 2, 0, 1) * ~fixed
new = np.empty_like(F)
for c in range(10):
    new[..., c] = ndimage.map_coordinates(F[..., c], [I + U * w, J + V * w], order=1, mode="nearest")
bad = (new[..., PATH] > 160) | (new[..., ROCK] > 90) | (new[..., FIELD] > 170) | (new[..., SNOW] > 15)          # never a scrap of road or plowed land
new[bad] = F[bad]
total = new.sum(2, keepdims=True)
new = new / total * 255
q = np.floor(new).astype(np.int32)
top = new.argmax(2)
np.put_along_axis(q, top[..., None], np.take_along_axis(q, top[..., None], 2) + (255 - q.sum(2))[..., None], 2)
ch = w > 0.02
S[:rows][ch] = q[ch].clip(0, 255).astype(np.uint8)
data["patchedges"] = 1
open(at("splat.bin"), "wb").write(zlib.compress(S.tobytes(), 9))
json.dump(data, open(at("props.json"), "w", encoding="utf-8"))
print("patch edges: %d cells" % ch.sum())
