"""Sagebrush flats (B1984, build 3765: the deserts' sand lay bare around every place people go). Loose drifts of brush within
400 m of each desert place, thicker in some spots and none in others, clear of roads, water, buildings and everything that
stands there. The brush is a leafy tree at a tenth of its size in trees.bin, which WorldBuilder.cs lays as sagebrush.
Changes trees.bin once: python3 -I sage_flats.py <Assets/World/Data>
"""
import json, math, os, sys, zlib
import numpy as np

OUT = sys.argv[1]
at = lambda name: os.path.join(OUT, name)
T = np.frombuffer(zlib.decompress(open(at("trees.bin"), "rb").read()), "<f4").reshape(-1, 5)
data = json.load(open(at("props.json"), encoding="utf-8"))
props = data["props"]
brush = (T[:, 3] < 0.2) & ~np.isin(T[:, 2], (5, 6))
spots = [(p["x"], p["z"]) for p in props if p["m"] in ("RockArch", "Hoodoo", "CampTent", "DesertHouse1", "CaveMouthOpenPale", "Palm")] + [(-2262.0, -2572.0)]
S = np.frombuffer(zlib.decompress(open(at("splat.bin"), "rb").read()), np.uint8).reshape(3840, 3840, 10)
raw = zlib.decompress(open(at("height.bin"), "rb").read())
h = (np.cumsum(np.frombuffer(raw, "<u2").reshape(3841, 3841).astype(np.int64), axis=1) & 0xFFFF) / 65535.0 * 700.0 - 60.0
D = 9000.0 / 3840
cell = lambda x, z: (int((z + 4500) / D), int((x + 4500) / D))
def dry(x, z):
    i, j = cell(x, z)
    return S[max(0, i - 24):i + 25, max(0, j - 24):j + 25][..., (5, 9)].sum(-1).mean()


spots = [(x, z) for x, z in spots if dry(x, z) > 120]
places = []
for x, z in spots:
    if all(math.hypot(x - a, z - b) > 170 for a, b in places):
        places.append((x, z))
if sum(brush & (np.hypot(T[:, 0] - places[0][0], T[:, 1] - places[0][1]) < 350)) > 260:
    print("sage flats: already grown")
    sys.exit(0)
grid = {}
def put(x, z, r):
    grid.setdefault((int(x // 20), int(z // 20)), []).append((x, z, r))
WIDE = {"CanyonWall": 30.0, "PlazaCobble": 20.0}
for p in props:
    put(p["x"], p["z"], WIDE.get(p["m"], 1.6 if p["m"] in ("CanyonGrass", "Yucca", "DuneGrass", "BeachRock", "RedSlab", "RedBoulders", "BunchGrass") else 7.0))
for key in ("signs", "people", "portals", "inns", "markers", "mapPlaces", "landmarks"):
    for p in data.get(key) or []:
        if isinstance(p, dict) and "x" in p and "z" in p:
            put(p["x"], p["z"], 6.0)
for x, z in T[:, :2]:
    put(float(x), float(z), 1.5)
for key in ("roads", "lanes", "rivers"):
    for rd in data.get(key) or []:
        f = rd.get("flat", []) if isinstance(rd, dict) else []
        step = 4 if key == "rivers" else 2
        pts = [(f[k], f[k + (2 if step == 4 else 1)]) for k in range(0, len(f) - step + 1, step)]
        for (a, b), (c, d) in zip(pts, pts[1:]):
            n = max(1, int(math.hypot(c - a, d - b) / 4))
            for q in range(n + 1):
                put(a + (c - a) * q / n, b + (d - b) * q / n, 7.0)


def clear(x, z):
    i, j = int(x // 20), int(z // 20)
    return not any(math.hypot(x - a, z - b) < r for di in (-2, -1, 0, 1, 2) for dj in (-2, -1, 0, 1, 2) for a, b, r in grid.get((i + di, j + dj), ()))


rng = np.random.default_rng(3766)
new = []
for cx, cz in places:
    for _ in range(46):                                            # drifts of 2 to 9 bushes, and some alone
        a, d = rng.uniform(0, math.tau), 14 + 386 * rng.random() ** 0.8
        x0, z0 = cx + d * math.cos(a), cz + d * math.sin(a)
        wide = rng.uniform(3, 13)
        for _k in range(int(rng.integers(2, 10)) if rng.random() < 0.75 else 1):
            x, z = x0 + rng.normal(0, wide), z0 + rng.normal(0, wide * 0.7)
            if max(abs(x), abs(z)) > 4330:
                continue
            i, j = cell(x, z)
            w = S[i, j].astype(int)
            if w[5] + w[9] < 150 or w[2] > 60 or h[i, j] < 2 or math.hypot(h[i, j + 1] - h[i, j], h[i + 1, j] - h[i, j]) / D > 0.35 or not clear(x, z):
                continue
            new.append((round(x, 1), round(z, 1), int(rng.integers(0, 3)), round(float(rng.uniform(0.065, 0.155)), 3), round(float(rng.uniform(0, 360)), 1)))
            put(x, z, 1.1)
T = np.concatenate([T, np.array(new, np.float32)])
open(at("trees.bin"), "wb").write(zlib.compress(T.astype("<f4").tobytes(), 9))
print("sage flats: %d bushes around %d desert places:" % (len(new), len(places)), [(round(x), round(z)) for x, z in places])
