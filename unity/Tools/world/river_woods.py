"""Trees along the rivers and on their bluffs (B1984, build 3769: from the air and from the bank the rivers crossed a bare lawn, and
their bluffs were long plain dark slopes). Groves of leafy trees of every age stand 4 to 26 m from the water with open meadow
between, and a few climb the steep banks. None in the desert, on snow, by a road, a place or anything placed.
Flag "riverwoods" in props.json, which a second run finds: python3 -I river_woods.py <Assets/World/Data>
"""
import json, math, os, sys, zlib
import numpy as np
from scipy.spatial import cKDTree

OUT = sys.argv[1]
at = lambda name: os.path.join(OUT, name)
data = json.load(open(at("props.json"), encoding="utf-8"))
if data.get("riverwoods"):
    print("river woods: already there")
    sys.exit(0)
world = json.load(open(at("world.json"), encoding="utf-8"))
T = np.frombuffer(zlib.decompress(open(at("trees.bin"), "rb").read()), "<f4").reshape(-1, 5)
raw = zlib.decompress(open(at("height.bin"), "rb").read())
H = (np.cumsum(np.frombuffer(raw, "<u2").reshape(3841, 3841).astype(np.int64), axis=1) & 0xFFFF) / 65535.0 * 700.0 - 60.0
S = np.frombuffer(zlib.decompress(open(at("splat.bin"), "rb").read()), np.uint8).reshape(3840, 3840, 10)
D = 9000.0 / 3840
roads = []
for key in ("roads", "lanes"):
    for rd in data.get(key) or []:
        f = np.array(rd["flat"], float).reshape(-1, 2)
        for a, b in zip(f, f[1:]):
            k = max(1, int(np.hypot(*(b - a)) / 3))
            roads += [tuple(a + (b - a) * t / k) for t in range(k)]
roads = cKDTree(roads)
water, run = [], []
for n, rv in enumerate(data["rivers"]):
    f = np.array(rv["flat"], float).reshape(-1, 4)
    s = np.concatenate(([0], np.cumsum(np.hypot(np.diff(f[:, 0]), np.diff(f[:, 2])))))
    d = np.arange(0, s[-1], 2.0)
    for q, x, z, w in zip(d, np.interp(d, s, f[:, 0]), np.interp(d, s, f[:, 2]), np.interp(d, s, f[:, 3])):
        water.append((x, z))
        run.append((w, q + n * 777.0, s[-1]))
water = np.array(water)
run = np.array(run)
wet = cKDTree(water)
SMALL = ("BankWillow", "Reeds", "ReedBelt", "ReedBed", "DuneGrass", "FernPatch", "BankGravel", "BrookStones", "Bramble", "MarramClump")
solid = cKDTree([(p["x"], p["z"]) for p in data["props"] if p["m"] not in SMALL] + [(q["x"], q["z"]) for key in ("people", "markers", "portals", "inns", "signs") for q in data.get(key) or [] if isinstance(q, dict) and "x" in q and "z" in q])
places = cKDTree([(q["x"], q["z"]) for q in world["placeList"]] + [(q["x"], q["z"]) for q in data["mapPlaces"]])
leafy = T[(T[:, 2] < 5) & (T[:, 3] >= 0.4)]
there = {}
for x, z in T[:, :2]:
    there.setdefault((int(x // 8), int(z // 8)), []).append((x, z))


def close(x, z, r):
    a, b = int(x // 8), int(z // 8)
    return any(math.hypot(q[0] - x, q[1] - z) < r for i in (-1, 0, 1) for j in (-1, 0, 1) for q in there.get((a + i, b + j), ()))


VIEWS = cKDTree([(757.0, -2074.0), (737.0, -2096.0), (-363.9, 636.2), (-374.0, 614.0), (1983.0, -1669.0), (1999.0, -1695.0)])         # where the check pictures of the rivers are taken from: no trunk in front of the lens
rng = np.random.default_rng(3769)
new = []
for n in range(len(water)):
    w, q, long = run[n]
    if long < 300 or w > 60:                                                                 # ponds and pools have their own shores
        continue
    grove = math.sin(q / 31.0) + 0.8 * math.sin(q / 74.0 + 1.0) + 0.5 * math.sin(q / 13.0 + 2.0)
    for side in (-1, 1):
        g = grove * side * 0.55 + 0.45 * math.sin(q / 47.0 + side)
        for _ in range(2):
            if rng.random() > np.clip(g - 0.12, 0, 1) * 0.3 + 0.012:
                continue
            a = water[max(0, n - 3)]
            b = water[min(len(water) - 1, n + 3)]
            t = b - a
            if not 0.5 < math.hypot(*t) < 20:
                continue
            t = t / math.hypot(*t)
            off = w / 2 + 4.0 + 22.0 * rng.random() ** 1.5
            x, z = water[n] + np.array((-t[1], t[0])) * side * off + t * rng.uniform(-2, 2)
            if not (abs(x) < 4300 and abs(z) < 4300):
                continue
            i, j = int((z + 4500) / D), int((x + 4500) / D)
            p = S[i, j].astype(int)
            if p[0] + p[1] + p[4] < 150 or p[5] + p[6] + p[8] + p[9] > 25:                   # grass, meadow or wood floor only
                continue
            slope = math.hypot(H[i, j + 1] - H[i, j], H[i + 1, j] - H[i, j]) / D
            dist, k = wet.query((x, z))
            if slope > 0.9 or dist < run[k][0] / 2 + 3.5 or H[i, j] < 0.8:
                continue
            if roads.query((x, z))[0] < 11 or places.query((x, z))[0] < 45 or solid.query((x, z))[0] < 7 or VIEWS.query((x, z))[0] < 17:
                continue
            kin = leafy[rng.integers(len(leafy))]
            size = float(kin[3]) * (rng.uniform(0.42, 0.7) if rng.random() < 0.4 else rng.uniform(0.75, 1.02))
            if close(x, z, 4.0 + 3.0 * size):
                continue
            new.append((x, z, kin[2], size, rng.uniform(0, 360)))
            there.setdefault((int(x // 8), int(z // 8)), []).append((x, z))
river = len(new)
# The bluffs: green slopes as steep as a roof that no mower or plow would reach stood bare. Trees in groves, denser in the
# hollows than on the noses, smaller toward the brow.
gz, gx = np.gradient(H, D)
steep = np.hypot(gx, gz)[:-1, :-1]
green = S[..., 0].astype(int) + S[..., 1] + S[..., 4]
I, J = np.nonzero((steep > 0.36) & (steep < 0.85) & (green > 185) & (H[:-1, :-1] > 2) & (H[:-1, :-1] < 90))
bowl = (H[2:, 1:-1] + H[:-2, 1:-1] + H[1:-1, 2:] + H[1:-1, :-2] - 4 * H[1:-1, 1:-1])
pick = rng.permutation(len(I))
for n in pick:
    i, j = int(I[n]), int(J[n])
    x, z = -4500 + (j + rng.random()) * D, -4500 + (i + rng.random()) * D
    if abs(x) > 4300 or abs(z) > 4300:
        continue
    g = math.sin(x / 23.0 + 1.7 * math.sin(z / 41.0)) + math.sin(z / 27.0 + 1.3 * math.sin(x / 35.0)) + 0.5 * np.clip(bowl[max(0, i - 1), max(0, j - 1)], -1, 1)
    if rng.random() > np.clip(0.35 + 0.5 * g, 0.03, 1.0) * 0.16:
        continue
    if roads.query((x, z))[0] < 11 or places.query((x, z))[0] < 55 or solid.query((x, z))[0] < 9 or VIEWS.query((x, z))[0] < 25 or wet.query((x, z))[0] < 9:
        continue
    kin = leafy[rng.integers(len(leafy))]
    size = float(kin[3]) * rng.uniform(0.5, 0.95)
    if close(x, z, 4.5 + 2.5 * size):
        continue
    new.append((x, z, kin[2], size, rng.uniform(0, 360)))
    there.setdefault((int(x // 8), int(z // 8)), []).append((x, z))
T = np.vstack((T, np.array(new, "<f4")))
open(at("trees.bin"), "wb").write(zlib.compress(T.astype("<f4").tobytes(), 9))
data["riverwoods"] = len(new)
json.dump(data, open(at("props.json"), "w", encoding="utf-8"))
print("river woods: %d trees by the water, %d on the bluffs (%d steep green cells)" % (river, len(new) - river, len(I)))
