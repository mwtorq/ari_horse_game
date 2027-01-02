"""Growth along the edges of the woods (B1984, build 3766, the bridge, the ranger station and the ruins: bare trunks stood on
a mown lawn right up to the road). Where a road passes a wood, or a place lies beside one, shrubs stand in groups under the
outer trees, ferns in the shade behind them, and here and there a fallen trunk, with open gaps between. All of it stays
clear of roads, lanes, paths, water and everything placed. Adds rows to props.json with "c": -13, which a second run finds.
Runs after tree_ages.py: python3 -I wood_edges.py <Assets/World/Data>
"""
import json, math, os, sys, zlib
import numpy as np
from scipy.spatial import cKDTree

OUT = sys.argv[1]
at = lambda name: os.path.join(OUT, name)
data = json.load(open(at("props.json"), encoding="utf-8"))
if any(p.get("c") == -13 for p in data["props"]):
    print("wood edges: already there")
    sys.exit(0)
world = json.load(open(at("world.json"), encoding="utf-8"))
T = np.frombuffer(zlib.decompress(open(at("trees.bin"), "rb").read()), "<f4").reshape(-1, 5)
raw = zlib.decompress(open(at("height.bin"), "rb").read())
H = (np.cumsum(np.frombuffer(raw, "<u2").reshape(3841, 3841).astype(np.int64), axis=1) & 0xFFFF) / 65535.0 * 700.0 - 60.0
S = np.frombuffer(zlib.decompress(open(at("splat.bin"), "rb").read()), np.uint8).reshape(3840, 3840, 10)
D = 9000.0 / 3840


def ground(x, z):
    fx, fz = (x + 4500) / D, (z + 4500) / D
    i, j = int(fz), int(fx)
    u, v = fx - j, fz - i
    return float((H[i, j] * (1 - u) + H[i, j + 1] * u) * (1 - v) + (H[i + 1, j] * (1 - u) + H[i + 1, j + 1] * u) * v)


ways = []
for key, n in (("roads", 2), ("lanes", 2), ("rivers", 4)):
    for rd in data.get(key) or []:
        f = np.array(rd["flat"], float).reshape(-1, n)[:, [0, 1 if n == 2 else 2]]
        for a, b in zip(f, f[1:]):
            k = max(1, int(np.hypot(*(b - a)) / 3))
            ways += [(*(a + (b - a) * t / k), n) for t in range(k)]
ways = np.array(ways)
roads = cKDTree(ways[ways[:, 2] == 2][:, :2])
water = cKDTree(ways[ways[:, 2] == 4][:, :2])
solid = cKDTree([(p["x"], p["z"]) for p in data["props"]] + [(q["x"], q["z"]) for key in ("people", "markers", "portals", "inns") for q in data.get(key) or [] if isinstance(q, dict) and "x" in q and "z" in q])
places = cKDTree([(q["x"], q["z"]) for q in world["placeList"]])
big = T[T[:, 3] >= 0.4]
xz = big[:, :2].astype(float)
trees = cKDTree(xz)
near = np.array([len(q) for q in trees.query_ball_point(xz, 20, workers=-1)])
road, place = roads.query(xz)[0], places.query(xz)[0]
d4 = trees.query(xz, k=5)[0][:, 1:]
row = (d4.std(1) / d4.mean(1) < 0.06) & (d4[:, 0] > 3)                       # an orchard or a planted row
seen = (((road > 9) & (road < 27)) | ((place > 25) & (place < 75))) & (near >= 4) & ~row
rng, new, taken = np.random.default_rng(3781), [], {}
t = rng.random((256, 256))


def lumps(x, z, size):
    u, v = x / size + 900.0, z / size + 900.0
    a, b = int(u), int(v)
    f, g = u - a, v - b
    f, g = f * f * (3 - 2 * f), g * g * (3 - 2 * g)
    k = lambda i, j: t[j % 256, i % 256]
    return (k(a, b) * (1 - f) + k(a + 1, b) * f) * (1 - g) + (k(a, b + 1) * (1 - f) + k(a + 1, b + 1) * f) * g


def put(m, x, z, s, size, sink=0.05, most=0.5):
    if abs(x) > 4480 or abs(z) > 4480 or roads.query((x, z))[0] < 7 + size or water.query((x, z))[0] < 9 or solid.query((x, z))[0] < 7 + size:
        return
    if trees.query((x, z))[0] < 0.6 + 0.4 * size:
        return
    c = S[int((z + 4500) / D), int((x + 4500) / D)].astype(float)
    c /= max(c.sum(), 1)
    if c[2] > 0.12 or c[5] + c[6] + c[7] + c[8] + c[9] > 0.25:                  # paths, sand, beach, rock, snow, red rock
        return
    key = (int(x // 4), int(z // 4))
    if any(math.hypot(q[0] - x, q[1] - z) < size + q[2] for i in (-1, 0, 1) for j in (-1, 0, 1) for q in taken.get((key[0] + i, key[1] + j), ())):
        return
    hs = [ground(x + u, z + v) for u, v in ((0, 0), (size, 0), (-size, 0), (0, size), (0, -size))]
    if max(hs) - min(hs) > most * size * 2 or min(hs) < 0.5:
        return
    taken.setdefault(key, []).append((x, z, size))
    new.append({"m": m, "x": round(x, 2), "y": round((hs[0] + min(hs)) / 2 - sink, 3), "z": round(z, 2), "r": round(float(rng.uniform(0, 360)), 1), "s": [round(s, 3)] * 3, "col": 0, "c": -13})


for i in rng.permutation(np.where(seen)[0]):
    x, z = xz[i]
    if lumps(x, z, 38) < 0.55 or rng.random() > 0.36:                          # thick in one stretch, open in the next
        continue
    pine = big[i, 2] in (5, 6)
    a = rng.uniform(0, math.tau)
    if not pine and near[i] < 13:
        for q in range(int(rng.integers(1, 4))):
            b = a + rng.normal(0, 0.5)
            r = rng.uniform(1.8, 4.5)
            s = float(rng.uniform(1.2, 2.1) if q == 0 else rng.uniform(0.7, 1.3))
            put("BankWillow", x + math.cos(b) * r, z + math.sin(b) * r, s, 0.55 * s)
    if rng.random() < (0.8 if near[i] > 8 else 0.4):
        for q in range(int(rng.integers(1, 4))):
            b, r = rng.uniform(0, math.tau), rng.uniform(1.5, 5.5)
            put("FernPatch", x + math.cos(b) * r, z + math.sin(b) * r, float(rng.uniform(0.8, 1.25)), 1.1)
    if rng.random() < 0.035:
        b = rng.uniform(0, math.tau)
        put("DeadFall", x + math.cos(b) * 4, z + math.sin(b) * 4, float(rng.uniform(0.8, 1.1)), 2.4, most=0.12)
data["props"] += new
json.dump(data, open(at("props.json"), "w", encoding="utf-8"))
print("wood edges: %d set beside %d trees: %s" % (len(new), seen.sum(), {m: sum(p["m"] == m for p in new) for m in ("BankWillow", "FernPatch", "DeadFall")}))
