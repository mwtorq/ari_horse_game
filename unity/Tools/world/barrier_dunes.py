"""Dunes on the bar of sand between the Saltmarsh and the sea (B1984, build 3766: across the water it was one straight pale
bank, as level as a dike). The bar rises in hummocks up to 4 m now with low saddles between them, its marsh side slopes off
in an uneven shore under dune grass and turf, and marram stands on the crests. The ground is only raised above the tide
line, never near a building, path or the creek. Changes height.bin, splat.bin and props.json; runs in make_world.py after
dry_sand.py, which would take its turf off the sand. Its clumps carry "c": -8, and a second run finds them and changes nothing:
python3 -I barrier_dunes.py <Assets/World/Data>
"""
import json, math, os, sys, zlib
import numpy as np
from scipy.ndimage import distance_transform_edt, gaussian_filter

OUT = sys.argv[1]
at = lambda name: os.path.join(OUT, name)
data = json.load(open(at("props.json"), encoding="utf-8"))
if any(p.get("c") == -8 for p in data["props"]):
    print("barrier dunes: already there")
    sys.exit(0)
raw = zlib.decompress(open(at("height.bin"), "rb").read())
N = int(round((len(raw) / 2) ** 0.5))
q = np.cumsum(np.frombuffer(raw, "<u2").reshape(N, N).astype(np.int64), axis=1) & 0xFFFF
D, FLOOR, HSCALE = 9000.0 / (N - 1), -60.0, 700.0
sp = np.frombuffer(zlib.decompress(open(at("splat.bin"), "rb").read()), np.uint8).reshape(N - 1, N - 1, 10).copy()
GRASS, MEADOW, PATH, SAND, BEACH = 0, 1, 2, 5, 6
X0, X1, Z0, Z1 = -1700.0, -1420.0, 2560.0, 3150.0
i0, i1, j0, j1 = int((Z0 + 4500) / D), int((Z1 + 4500) / D), int((X0 + 4500) / D), int((X1 + 4500) / D)
h = q[i0:i1, j0:j1] / 65535.0 * HSCALE + FLOOR
old = h.copy()
Z, X = np.mgrid[i0:i1, j0:j1]
X, Z = X * D - 4500, Z * D - 4500
step = lambda a, b, t: np.clip((t - a) / (b - a), 0, 1) ** 2 * (3 - 2 * np.clip((t - a) / (b - a), 0, 1))


def noise(wave, seed):
    g = gaussian_filter(np.random.default_rng(seed).standard_normal(h.shape), wave / D / 2.5)
    return g / g.std()


cells = sp[i0:i1, j0:j1].astype(float)
cells /= np.maximum(cells.sum(-1, keepdims=True), 1)
sandy = gaussian_filter(cells[..., BEACH] + cells[..., SAND], 1.5)
land = h > 0.15
shore = distance_transform_edt(land) * D                                 # how far from the water, on either side
free = step(0.25, 0.6, sandy) * step(2990, 2960, Z) * step(Z0, Z0 + 60, Z)
small = ("DuneGrass", "MarramClump", "ReedBelt", "Reeds", "SaltPatch", "Driftwood", "BeachRock", "BrookStones")
for p in data["props"]:
    if p["m"] not in small and X0 - 30 < p["x"] < X1 + 30 and Z0 - 30 < p["z"] < Z1 + 30:
        free *= step(10, 24, np.hypot(X - p["x"], Z - p["z"]))
for a, b in np.argwhere(cells[..., PATH] > 0.25):
    free *= step(6, 14, np.hypot(X - X[a, b], Z - Z[a, b]))
hump = np.clip(0.55 + 0.5 * noise(34, 1) + 0.28 * noise(15, 2), 0, 1.5)
rise = free * step(3.5, 17, shore) * (2.7 * hump ** 1.5) + free * step(2, 9, shore) * 0.28 * np.clip(noise(7, 3), -1, 2)
new = np.maximum(h + rise, np.minimum(h, 0.3))
q[i0:i1, j0:j1] = np.round(np.clip((new - FLOOR) / HSCALE, 0, 1) * 65535).astype(np.int64)

# Turf and sedge over the backs of the dunes, thick on the side away from the sea, in ragged patches that leave blowouts.
sea = gaussian_filter((h < -3.0).astype(float), 9)
inland = np.clip(1.0 - sea * 3.2, 0, 1)
cover = np.clip((0.62 * inland + 0.3 * hump - 0.42 + 0.22 * noise(13, 4) + 0.1 * noise(5, 5)) * 2.4, 0, 0.92) * step(0.05, 0.3, free) * step(1.5, 6, shore)
want = np.zeros_like(cells)
dry = np.clip(0.8 + 0.2 * noise(19, 6), 0.45, 1.0)
want[..., MEADOW], want[..., GRASS] = dry, 1 - dry
out = np.round((cells * (1 - cover[..., None]) + want * cover[..., None]) * 255).astype(np.int64)
top = out.argmax(-1)[..., None]
np.put_along_axis(out, top, np.take_along_axis(out, top, -1) + 255 - out.sum(-1, keepdims=True), -1)
changed = cover > 0.02
sp[i0:i1, j0:j1][changed] = np.clip(out, 0, 255).astype(np.uint8)[changed]


def bil(a, x, z):
    fx, fz = (x - X[0, 0]) / D, (z - Z[0, 0]) / D
    i, j = int(fz), int(fx)
    u, v = fx - j, fz - i
    return float((a[i, j] * (1 - u) + a[i, j + 1] * u) * (1 - v) + (a[i + 1, j] * (1 - u) + a[i + 1, j + 1] * u) * v)


lifted = 0
for key in ("props", "people", "markers"):
    for p in data.get(key) or []:
        if isinstance(p, dict) and "y" in p and "x" in p and X0 + 3 < p["x"] < X1 - 6 and Z0 + 3 < p["z"] < Z1 - 6:
            up = bil(new, p["x"], p["z"]) - bil(old, p["x"], p["z"])
            if abs(up) > 0.02:
                p["y"] = round(p["y"] + up, 3)
                lifted += 1
rng = np.random.default_rng(1985)
tuft = step(-0.2, 0.8, noise(9, 8))                                        # the clumps stand in drifts
set_, tries = [], 0
while len(set_) < 620 and tries < 60000:
    tries += 1
    x, z = rng.uniform(X0 + 5, X1 - 8), rng.uniform(Z0 + 40, 2985)
    f = bil(free, x, z)
    if f < 0.3 or bil(new, x, z) < 0.8 or rng.random() > 0.05 + 0.95 * step(0.55, 1.2, bil(hump, x, z)) * bil(tuft, x, z):
        continue
    if any(math.hypot(x - a, z - b) < (1.1 if rng.random() < 0.8 else 4) for a, b in set_):
        continue
    set_.append((x, z))
    s = float(rng.uniform(0.7, 1.35))
    data["props"].append({"m": "MarramClump", "x": round(float(x), 3), "y": round(bil(new, x, z) - 0.04, 3), "z": round(float(z), 3), "r": round(float(rng.uniform(0, 360)), 2),
                          "s": [round(s, 3), round(s * float(rng.uniform(0.85, 1.15)), 3), round(s, 3)], "col": 0, "c": -8})
d = q.copy()
d[:, 1:] = np.diff(q, axis=1)
open(at("height.bin"), "wb").write(zlib.compress(np.ascontiguousarray((d & 0xFFFF).astype("<u2")).tobytes(), 9))
open(at("splat.bin"), "wb").write(zlib.compress(sp.tobytes(), 9))
json.dump(data, open(at("props.json"), "w", encoding="utf-8"))
print("barrier dunes: up to %.1f m higher, crest %.1f m, %d cells of turf, %d clumps, %d things lifted" % (rise.max(), new[free > 0.5].max(), int((cover > 0.4).sum()), len(set_), lifted))
