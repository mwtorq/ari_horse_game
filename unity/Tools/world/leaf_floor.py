"""The floor of the ordinary woods (B1984, eye height under the trees: a mown green lawn ran from trunk to trunk in every wood but the
dark forests). Under closed crowns lie dead leaves, twigs and bare earth, in patches with a soft edge, where WorldGrass lets the
lawn thin out and sword ferns come up by themselves; the sunny gaps keep their grass. Old trunks and brambles lie here and there
within a short ride of the roads. Towns, the city, the ranch, orchards and planted rows keep their lawn. The paint only ever goes up
to its mark, and the trunks are placed once ("c": -32). Runs after mixed_woods.py:
python3 -I leaf_floor.py <Assets/World/Data>"""
import json, math, os, sys, zlib
import numpy as np
from scipy import ndimage
from scipy.spatial import cKDTree

at = lambda name: os.path.join(sys.argv[1], name)
data = json.load(open(at("props.json"), encoding="utf-8"))
world = json.load(open(at("world.json"), encoding="utf-8"))
N, D = 3840, 9000.0 / 3840
T = np.frombuffer(zlib.decompress(open(at("trees.bin"), "rb").read()), "<f4").reshape(-1, 5)
S = np.frombuffer(zlib.decompress(open(at("splat.bin"), "rb").read()), np.uint8).reshape(N, N, 10).copy()
xz = T[:, :2].astype(float)
big = T[:, 3] >= 0.42
tree = cKDTree(xz[big])
d4 = tree.query(xz, k=5)[0][:, 1:]
row = (d4.std(1) / np.maximum(d4.mean(1), 0.01) < 0.06) & (d4[:, 0] > 3)
near = np.array([len(q) for q in tree.query_ball_point(xz, 22, workers=-1)])
deep = big & ~row & (near >= 7)                                                   # a tree with a wood around it
i, j = (((xz[:, k] + 4500) / D).astype(int).clip(0, N - 1) for k in (1, 0))
crown = np.zeros((N, N), np.float32)
np.add.at(crown, (i[deep], j[deep]), (math.pi * (np.where((T[:, 2] == 5) | (T[:, 2] == 6), 2.6, 3.4) * T[:, 3]) ** 2 / D ** 2)[deep])
cover = ndimage.gaussian_filter(crown, 2.1)
rng = np.random.default_rng(1932)
lump = ndimage.gaussian_filter(rng.random((N, N)).astype(np.float32), 2.6)
lump = np.clip((lump - lump.mean()) / lump.std() * 0.25 + 0.5, 0, 1)
ax = (np.arange(N) + 0.5) * D - 4500.0
X, Z = ax[None, :], ax[:, None]
lawn = (np.abs(X) < 330) & (np.abs(Z) < 330) | (X > 2560) & (Z > 2780)               # the ranch's own tile, the city
for q in world["placeList"]:
    if "town" in str(q) or "village" in str(q):
        lawn |= np.hypot(X - q["x"], Z - q["z"]) < 125
orchard = next(q for q in data["mapPlaces"] if q["name"] == "Eastfield Orchard")
lawn |= np.hypot(X - orchard["x"], Z - orchard["z"]) < 260
lawn |= (X > 3150) & (X < 3700) & (Z > 40) & (Z < 590)                            # Ridge Vineyard: ridge_ground.py's own
soft = ndimage.gaussian_filter((lawn | np.zeros((N, N), bool)).astype(np.float32), 11)
lawn = np.where(soft > 0.01, np.clip(soft * 2.0 + 0.5 * (lump - 0.5), 0, 1), 0)   # no ring around a town: it frays out over 40 m
w = S.astype(np.int32)
open_ = np.clip(1 - (w[..., 2] + w[..., 3] + w[..., 8] + w[..., 5] + w[..., 6]) / 50.0, 0, 1)   # fades out beside a path, a field, snow, sand
under = np.clip((cover - 0.15) / 0.22, 0, 1)
bed = np.clip((lump + 0.35 * under - 0.42) / 0.30, 0, 1)                         # most of the floor is litter, with soft islands of grass in it
strong = under * (0.38 + 0.60 * bed * bed * (3 - 2 * bed)) * open_ * (1 - lawn)
want = np.rint(255 * 0.92 * strong).astype(np.int32)
green = w[..., 0] + w[..., 1]
add = np.minimum(np.maximum(want - w[..., 4], 0), green)
add[add < 4] = 0
fromg = np.rint(add * w[..., 0] / np.maximum(green, 1)).astype(np.int32)
w[..., 0] -= fromg
w[..., 1] -= add - fromg
w[..., 4] += add
if (add > 0).any():
    open(at("splat.bin"), "wb").write(zlib.compress(w.clip(0, 255).astype(np.uint8).tobytes(), 9))
new = []
if not any(p.get("c") == -32 for p in data["props"]):
    h = ((np.cumsum(np.frombuffer(zlib.decompress(open(at("height.bin"), "rb").read()), "<u2").reshape(N + 1, N + 1).astype(np.int64), axis=1) & 0xFFFF) / 65535.0 * 700.0 - 60.0)

    def H(x, z):
        u, v = (x + 4500) / D, (z + 4500) / D
        a, b = int(v), int(u)
        f, g = u - b, v - a
        return float((h[a, b] * (1 - f) + h[a, b + 1] * f) * (1 - g) + (h[a + 1, b] * (1 - f) + h[a + 1, b + 1] * f) * g)

    ways = []
    for key in ("roads", "lanes"):
        for rd in data.get(key) or []:
            f = np.array(rd["flat"], float).reshape(-1, 2)
            for a, b in zip(f, f[1:]):
                k = max(1, int(np.hypot(*(b - a)) / 4))
                ways += [a + (b - a) * t / k for t in range(k)]
    wet = [(q[0], q[2]) for rd in data["rivers"] for q in np.array(rd["flat"], float).reshape(-1, 4)]
    road, other, water = cKDTree(ways), cKDTree([(p["x"], p["z"]) for p in data["props"]]), cKDTree(wet)
    floor = w[..., 4] > 115
    for _ in range(60000):
        if len(new) >= 420:
            break
        q = ways[rng.integers(len(ways))]
        a, far = rng.uniform(0, 2 * math.pi), rng.uniform(12, 85)
        x, z = q[0] + far * math.cos(a), q[1] + far * math.sin(a)
        if max(abs(x), abs(z)) > 4400:
            continue
        c, e = int((z + 4500) / D), int((x + 4500) / D)
        log = rng.random() < 0.6
        s, turn = float(rng.uniform(0.7, 1.15) if log else rng.uniform(0.6, 1.1)), float(rng.uniform(0, 360))
        reach = 3.8 * s if log else 1.2 * s
        dx, dz = math.cos(math.radians(turn)) * reach, -math.sin(math.radians(turn)) * reach
        if not floor[c, e] or road.query((x, z))[0] < 9 + reach or other.query((x, z))[0] < 9 or water.query((x, z))[0] < 14 or any(math.hypot(p["x"] - x, p["z"] - z) < 16 for p in new):
            continue
        if min(tree.query([(x + dx * t, z + dz * t) for t in (-1, -0.6, -0.2, 0.2, 0.6, 1)])[0]) < 1.3:
            continue
        ends = H(x - dx, z - dz), H(x, z), H(x + dx, z + dz)
        if log and (max(ends) - min(ends) > 0.35 or abs((ends[0] + ends[2]) / 2 - ends[1]) > 0.1):   # it lies level: only on level ground
            continue
        new.append({"m": "DeadFall" if log else "Bramble", "x": round(x, 2), "y": round(min(ends) - 0.03, 3), "z": round(z, 2), "r": round(turn, 1), "s": [round(s, 3)] * 3, "col": 1 if log else 0, "c": -32})
    data["props"] += new
    json.dump(data, open(at("props.json"), "w", encoding="utf-8"))
print("leaf floor: %d cells of litter laid (%.1f%% of the world), %d trunks and brambles" % ((add > 0).sum(), 100 * (add > 0).mean(), len(new)))
