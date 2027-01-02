"""Fallen rock at the foot of the red cliffs (B1984, build 3766: at the Red Bluffs and below the overlook the bedded walls rose
straight out of a lawn or flat sand, with nothing ever fallen from them). Blocks lie in loose heaps against the foot, big
ones near it and small ones farther out, thick in some places and bare in others; red grit washes out from the wall in
tongues of 4 to 20 m and the turf gives way to it raggedly. Roads, streams, paths and everything placed stay clear. Adds
rows to props.json with "c": -12, which a second run finds, and changes splat.bin. Runs after wall_gaps.py:
python3 -I wall_talus.py <Assets/World/Data>
"""
import json, math, os, random, sys, zlib
import numpy as np

OUT = sys.argv[1]
at = lambda name: os.path.join(OUT, name)
data = json.load(open(at("props.json"), encoding="utf-8"))
if any(p.get("c") == -12 for p in data["props"]):
    print("wall talus: already there")
    sys.exit(0)
raw = zlib.decompress(open(at("height.bin"), "rb").read())
h = (np.cumsum(np.frombuffer(raw, "<u2").reshape(3841, 3841).astype(np.int64), axis=1) & 0xFFFF) / 65535.0 * 700.0 - 60.0
S = np.frombuffer(zlib.decompress(open(at("splat.bin"), "rb").read()), np.uint8).reshape(3840, 3840, 10).copy()
T = np.frombuffer(zlib.decompress(open(at("trees.bin"), "rb").read()), "<f4").reshape(-1, 5)
D = 9000.0 / 3840
GRASS, MEADOW, PATH, FIELD, FOREST, SAND, BEACH, ROCK, SNOW, RED = range(10)


def H(x, z):
    fx, fz = (x + 4500) / D, (z + 4500) / D
    i, j = int(fz), int(fx)
    u, v = fx - j, fz - i
    return float((h[i, j] * (1 - u) + h[i, j + 1] * u) * (1 - v) + (h[i + 1, j] * (1 - u) + h[i + 1, j + 1] * u) * v)


def lumps(x, z, size, seed):
    t = np.random.default_rng(seed).random((128, 128))
    u, v = np.asarray(x) / size + 900.0, np.asarray(z) / size + 900.0
    a, b = np.floor(u).astype(int), np.floor(v).astype(int)
    f, g = u - a, v - b
    f, g = f * f * (3 - 2 * f), g * g * (3 - 2 * g)
    k = lambda i, j: t[j % 128, i % 128]
    return (k(a, b) * (1 - f) + k(a + 1, b) * f) * (1 - g) + (k(a, b + 1) * (1 - f) + k(a + 1, b + 1) * f) * g


walls = [p for p in data["props"] if p["m"] == "CanyonWall"]
small = ("CanyonWall", "CanyonGrass", "DuneGrass", "Yucca", "MarramClump")
solid = np.array([(p["x"], p["z"]) for p in data["props"] if p["m"] not in small] + [(q["x"], q["z"]) for key in ("people", "markers", "portals", "inns") for q in data.get(key) or [] if isinstance(q, dict) and "x" in q and "z" in q])
ways = []
for key, n in (("roads", 2), ("lanes", 2), ("rivers", 4)):
    for rd in data.get(key) or []:
        f = np.array(rd["flat"], float).reshape(-1, n)[:, [0, 1 if n == 2 else 2]]
        for a, b in zip(f, f[1:]):
            k = max(1, int(np.hypot(*(b - a)) / 2.5))
            ways += [tuple(a + (b - a) * t / k) for t in range(k)]
ways = np.array(ways)
rng, new = random.Random(3772), []
fan = np.zeros((3840, 3840), np.float32)
for w in walls:
    a, s = math.radians(w["r"]), w["s"][0]
    ca, sa = math.cos(a), math.sin(a)
    world = lambda lx, lz: (w["x"] + lx * ca + lz * sa, w["z"] - lx * sa + lz * ca)
    if H(*world(0, 9 * s ** 0.5)) < w["y"] - 5 or H(*world(0, 14)) > w["y"] + 4:       # its foot hangs over another wall, or it faces a slope
        continue
    # grit: the cells in front of the wall, by their distance from its foot
    reach = 12.5 * s + 24
    i0, j0, k = int((w["z"] - reach + 4500) / D), int((w["x"] - reach + 4500) / D), int(2 * reach / D) + 1
    Z, X = np.mgrid[i0:i0 + k, j0:j0 + k]
    X, Z = (X + 0.5) * D - 4500, (Z + 0.5) * D - 4500
    dx, dz = X - w["x"], Z - w["z"]
    lx, lz = dx * ca - dz * sa, dx * sa + dz * ca
    past = np.hypot(np.maximum(np.abs(lx) - 12.5 * s, 0), np.maximum(lz - 2.5 * s, 0))
    far = 3.5 + 15 * np.clip(lumps(X, Z, 17, 1) * 0.65 + lumps(X, Z, 6, 2) * 0.35 - 0.12, 0, 1) ** 1.3
    got = np.clip((far - past) / 4.5, 0, 1) * (lz > -2.5 * s)
    box = fan[i0:i0 + k, j0:j0 + k]
    np.maximum(box, got, out=box)
    for q in range(int(9 * s)):
        lx_ = rng.uniform(-12.5, 12.5) * s
        out = rng.random() ** 1.7
        x, z = world(lx_, 3.3 * s + 1.0 + 11 * out)
        if float(lumps(x, z, 21, 3)) < 0.42:
            continue
        size = rng.uniform(0.4, 0.8) + 1.5 * rng.random() ** 2 * (1 - out)
        m = "RedSlab" if size > 0.9 and rng.random() < 0.4 else "RedBoulders"
        if np.hypot(ways[:, 0] - x, ways[:, 1] - z).min() < 6.5 + 2.2 * size or np.hypot(solid[:, 0] - x, solid[:, 1] - z).min() < 2.5 + 2.2 * size:
            continue
        if any(math.hypot(p["x"] - x, p["z"] - z) < 1.15 * (size + p["s"][0]) for p in new) or np.hypot(T[:, 0] - x, T[:, 1] - z).min() < 1.5 * size:
            continue
        c = S[int((z + 4500) / D), int((x + 4500) / D)]
        tilt = max(H(x + u, z + v) for u, v in ((1.5, 0), (-1.5, 0), (0, 1.5), (0, -1.5))) - min(H(x + u, z + v) for u, v in ((1.5, 0), (-1.5, 0), (0, 1.5), (0, -1.5)))
        if c[PATH] > 50 or tilt > 1.9:
            continue
        low = min(H(x + 1.3 * size * u, z + 1.3 * size * v) for u, v in ((0, 0), (1, 0), (-1, 0), (0, 1), (0, -1)))
        new.append({"m": m, "x": round(x, 2), "y": round(low - 0.08 * size, 2), "z": round(z, 2), "r": round(rng.uniform(0, 360), 1), "s": [round(size, 3)] * 3, "col": 2 if size > 0.7 else 0, "c": -12})
green = [GRASS, MEADOW, FIELD, FOREST, SAND]
cells = np.argwhere(fan > 0.02)
c = S[cells[:, 0], cells[:, 1]].astype(int)
have = c[:, green].sum(-1)
take = np.floor(have * np.clip(fan[cells[:, 0], cells[:, 1]] * (0.62 + 0.3 * lumps(cells[:, 1] * D, cells[:, 0] * D, 5, 4)), 0, 0.92)) * (c[:, PATH] < 40)
left = np.floor(c[:, green] * (1 - take / np.maximum(have, 1))[:, None]).astype(int)
given = have - left.sum(-1)
c[:, green] = left
stone = (given * 0.18).astype(int)
c[:, ROCK] += stone
c[:, RED] += given - stone
S[cells[:, 0], cells[:, 1]] = np.clip(c, 0, 255).astype(np.uint8)
open(at("splat.bin"), "wb").write(zlib.compress(S.tobytes(), 9))
data["props"] += new
json.dump(data, open(at("props.json"), "w", encoding="utf-8"))
print("wall talus: %d heaps, grit on %d cells" % (len(new), int((given > 5).sum())))
