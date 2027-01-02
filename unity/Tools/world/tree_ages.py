"""Trees of all ages (B1984, build 3766: every leafy tree in the world stood between 0.8 and 1.25 of one size, so each wood was
a row of equal balls). A wood now has stands of old trees and stands of young ones, single giants, and low young growth on
its sunny edge. Trees beside a road, a building or anything placed, in a town or in an orchard row keep their size. Only
sizes change, in trees.bin; no tree is added, moved or taken. A second run finds the young trees and stops:
python3 -I tree_ages.py <Assets/World/Data>
"""
import json, os, sys, zlib
import numpy as np
from scipy.spatial import cKDTree

OUT = sys.argv[1]
at = lambda name: os.path.join(OUT, name)
T = np.frombuffer(zlib.decompress(open(at("trees.bin"), "rb").read()), "<f4").reshape(-1, 5).copy()
world = json.load(open(at("world.json"), encoding="utf-8"))
leafy = np.array([n.startswith(("Tree", "Autumn")) for n in world["protos"]])[T[:, 2].astype(int)] & (T[:, 3] >= 0.7)
young = np.array([n.startswith(("Tree", "Autumn")) for n in world["protos"]])[T[:, 2].astype(int)] & (T[:, 3] > 0.35) & (T[:, 3] < 0.7)
if young.sum() > 3000:
    print("tree ages: already set")
    sys.exit(0)
data = json.load(open(at("props.json"), encoding="utf-8"))
small = ("FernPatch", "BankWillow", "DeadFall", "BrookStones", "ReedBelt", "ReedBed", "Reeds", "Cattails", "MarramClump", "DuneGrass", "BeachRock")
things = [(p["x"], p["z"]) for p in data["props"] if p["m"] not in small] + [(q["x"], q["z"]) for key in ("people", "markers", "portals", "inns") for q in data.get(key) or [] if isinstance(q, dict) and "x" in q and "z" in q] + [(q["x"], q["z"]) for q in world["placeList"]]
ways = []
for key, n in (("roads", 2), ("lanes", 2)):
    for rd in data.get(key) or []:
        f = np.array(rd["flat"], float).reshape(-1, n)
        for a, b in zip(f, f[1:]):
            k = max(1, int(np.hypot(*(b - a)) / 3))
            ways += [tuple(a + (b - a) * t / k) for t in range(k)]
xz = T[:, :2].astype(float)
to_thing, to_way = cKDTree(things).query(xz)[0], cKDTree(ways).query(xz)[0]
free = np.clip((to_thing - 16) / 14, 0, 1) * np.clip((to_way - 8) / 8, 0, 1)         # 0 beside a building or road, 1 well away


def lumps(x, z, size, seed):
    t = np.random.default_rng(seed).random((256, 256))
    u, v = x / size + 900.0, z / size + 900.0
    a, b = np.floor(u).astype(int), np.floor(v).astype(int)
    f, g = u - a, v - b
    f, g = f * f * (3 - 2 * f), g * g * (3 - 2 * g)
    k = lambda i, j: t[j % 256, i % 256]
    return (k(a, b) * (1 - f) + k(a + 1, b) * f) * (1 - g) + (k(a, b + 1) * (1 - f) + k(a + 1, b + 1) * f) * g


big = T[:, 3] >= 0.3                                                         # brush is no neighbor
tree = cKDTree(xz[big])
near = np.array([len(q) for q in tree.query_ball_point(xz, 22, workers=-1)], float)   # how deep in a wood it stands
# an orchard or a planted row: its four nearest neighbors stand at nearly the same distance, and every one is as close
d4 = tree.query(xz, k=5)[0][:, 1:]
row = (d4.std(1) / d4.mean(1) < 0.06) & (d4[:, 0] > 3)
rng = np.random.default_rng(3780)
n = len(T)
stand = lumps(xz[:, 0], xz[:, 1], 75, 1) * 0.6 + lumps(xz[:, 0], xz[:, 1], 26, 2) * 0.4          # 0.15 to 0.85
age = 0.62 + 0.95 * np.clip((stand - 0.25) / 0.5, 0, 1)
age *= np.exp(rng.normal(0, 0.16, n))
edge = np.clip((9 - near) / 7, 0, 1) * (near > 2)
age *= 1 - 0.38 * edge * (rng.random(n) < 0.7)                                # young growth along the edge
age = np.where(near <= 2, 0.9 + 0.6 * rng.random(n) ** 1.5, age)                # a tree alone in a meadow had the light to grow
age = np.where(rng.random(n) < 0.025, np.maximum(age, rng.uniform(1.4, 1.65, n)), age)
age = np.clip(age, 0.42, 1.65)
new = T[:, 3] + (age - T[:, 3]) * free
pick = leafy & ~row & (free > 0)
# two crowns never grow into one solid ball: a tree keeps its old size where a close neighbor is large already
close = d4[:, 0] < 3.2
new = np.where(close, np.minimum(new, T[:, 3]), new)
T[pick, 3] = new[pick].astype("<f4")
open(at("trees.bin"), "wb").write(zlib.compress(T.astype("<f4").tobytes(), 9))
print("tree ages: %d of %d leafy trees set, now %s (5, 25, 50, 75, 95%%)" % (pick.sum(), leafy.sum(), np.percentile(T[leafy, 3], [5, 25, 50, 75, 95]).round(2)))
