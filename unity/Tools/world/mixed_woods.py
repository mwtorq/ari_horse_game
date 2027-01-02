"""Pines among the leafy woods, and leafy patches at the edges of the pine woods (B1984, the forests seen from the air: every wood
was one kind of tree from end to end, so from above it read as a carpet of equal balls or equal spikes). Groups of pines now
stand in the leafy woods, with single ones between them, and the rim of a pine wood has leafy trees in it; inside it, tall old stands take turns with
low young ones. Trees only change their
kind and size where they stand; none is added, moved or taken. Trees beside a road, a building or anything placed, in a town, in
an orchard row, on snow, sand or red ground, and the heart of the dark forests keep what they are. Done once (flag
"mixedwoods"); runs after tree_ages.py: python3 -I mixed_woods.py <Assets/World/Data>"""
import json, os, sys, zlib
import numpy as np
from scipy.spatial import cKDTree

at = lambda name: os.path.join(sys.argv[1], name)
data = json.load(open(at("props.json"), encoding="utf-8"))
if data.get("mixedwoods"):
    print("mixed woods: already mixed")
    sys.exit()
world = json.load(open(at("world.json"), encoding="utf-8"))
T = np.frombuffer(zlib.decompress(open(at("trees.bin"), "rb").read()), "<f4").reshape(-1, 5).copy()
S = np.frombuffer(zlib.decompress(open(at("splat.bin"), "rb").read()), np.uint8).reshape(3840, 3840, 10).astype(np.int16)
xz = T[:, :2].astype(float)
i, j = (((xz[:, k] + 4500) / 9000 * 3840).astype(int).clip(0, 3839) for k in (1, 0))
ground = S[i, j]
small = ("FernPatch", "BankWillow", "DeadFall", "BrookStones", "ReedBelt", "ReedBed", "Reeds", "Cattails", "MarramClump", "DuneGrass", "BeachRock")
things = [(p["x"], p["z"]) for p in data["props"] if p["m"] not in small] + [(q["x"], q["z"]) for key in ("people", "markers", "portals", "inns") for q in data.get(key) or [] if "x" in q and "z" in q]
ways = []
for key in ("roads", "lanes"):
    for rd in data.get(key) or []:
        f = np.array(rd["flat"], float).reshape(-1, 2)
        for a, b in zip(f, f[1:]):
            k = max(1, int(np.hypot(*(b - a)) / 3))
            ways += [tuple(a + (b - a) * t / k) for t in range(k)]
free = (cKDTree(things).query(xz)[0] > 18) & (cKDTree(ways).query(xz)[0] > 11)
for q in world["placeList"]:
    if "town" in str(q) or "village" in str(q):
        free &= np.hypot(xz[:, 0] - q["x"], xz[:, 1] - q["z"]) > 130
orchard = next(q for q in data["mapPlaces"] if q["name"] == "Eastfield Orchard")
free &= np.hypot(xz[:, 0] - orchard["x"], xz[:, 1] - orchard["z"]) > 260


def lumps(x, z, size, seed):
    t = np.random.default_rng(seed).random((256, 256))
    u, v = x / size + 900.0, z / size + 900.0
    a, b = np.floor(u).astype(int), np.floor(v).astype(int)
    f, g = u - a, v - b
    f, g = f * f * (3 - 2 * f), g * g * (3 - 2 * g)
    k = lambda p, q: t[q % 256, p % 256]
    return (k(a, b) * (1 - f) + k(a + 1, b) * f) * (1 - g) + (k(a, b + 1) * (1 - f) + k(a + 1, b + 1) * f) * g


kind = T[:, 2].astype(int)
leafy, pine = (kind <= 4) & (T[:, 3] >= 0.42), ((kind == 5) | (kind == 6)) & (T[:, 3] >= 0.45)
big = leafy | pine | (kind == 7)
tree = cKDTree(xz[big])
near = np.array([len(q) for q in tree.query_ball_point(xz, 22, workers=-1)])
d4 = tree.query(xz, k=5)[0][:, 1:]
row = (d4.std(1) / np.maximum(d4.mean(1), 0.01) < 0.06) & (d4[:, 0] > 3)
leaves = np.array([len(q) for q in cKDTree(xz[leafy]).query_ball_point(xz, 34, workers=-1)])
pines = np.array([len(q) for q in cKDTree(xz[pine]).query_ball_point(xz, 34, workers=-1)])
green = (ground[:, 0] + ground[:, 1] + ground[:, 4] > 185) & (ground[:, 8] < 10) & (ground[:, 5] + ground[:, 6] + ground[:, 9] < 25)
heart = np.zeros(len(T), bool)
for g in data.get("gloom") or []:
    heart |= np.hypot(xz[:, 0] - g["x"], xz[:, 1] - g["z"]) < g["r"] * 0.9
rng = np.random.default_rng(1984)
n = len(T)
patch = np.clip((0.55 * lumps(xz[:, 0], xz[:, 1], 46, 11) + 0.45 * lumps(xz[:, 0], xz[:, 1], 150, 12) - 0.60) / 0.14, 0, 1)
to_pine = leafy & green & free & ~row & (near >= 5) & (rng.random(n) < 0.015 + 0.55 * patch)
rim = np.clip((62 - pines) / 40, 0, 1)                                            # thin or mixed already: near the wood's edge
patch2 = np.clip((lumps(xz[:, 0], xz[:, 1], 38, 13) - 0.50) / 0.25, 0, 1)
to_leaf = pine & green & free & ~row & ~heart & (near >= 4) & (rng.random(n) < (0.02 + 0.5 * patch2) * np.maximum(rim, 0.25))
T[to_pine, 2] = rng.integers(5, 7, n)[to_pine]
T[to_pine, 3] = np.clip(T[:, 3] * 1.1 + rng.normal(0.1, 0.16, n), 0.6, 1.85)[to_pine]     # a pine stands a little over its neighbors
T[to_leaf, 2] = rng.integers(0, 3, n)[to_leaf]
T[to_leaf, 3] = np.clip(T[:, 3] * 0.8, 0.45, 1.3)[to_leaf]
stand = 0.55 * lumps(xz[:, 0], xz[:, 1], 70, 14) + 0.45 * lumps(xz[:, 0], xz[:, 1], 24, 15)    # old stands and young ones in the pine woods
old = pine & green & ~to_leaf & free & (near >= 6)
T[old, 3] = np.clip(T[:, 3] * (0.62 + 0.80 * np.clip((stand - 0.22) / 0.56, 0, 1)), 0.55, 1.94)[old]
open(at("trees.bin"), "wb").write(zlib.compress(T.astype("<f4").tobytes(), 9))
data["mixedwoods"] = int(to_pine.sum() + to_leaf.sum())
json.dump(data, open(at("props.json"), "w", encoding="utf-8"))
print("mixed woods: %d of %d leafy trees are pines now, %d of %d pines are leafy" % (to_pine.sum(), (leafy & green & (near >= 5)).sum(), to_leaf.sum(), (pine & green).sum()))
