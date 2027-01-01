"""Dry plants and small stones in the red rock country where a rider stops and looks (B1984, build 3756: the canyon camp,
the overlook, the Stone Arch, the spires and Hidden Falls stood on swept bare ground). Bunch grass, yucca and a few small
rock falls gather where they do in a real canyon: at the foot of the cliffs and banks, in the shelter of fallen rock and in
loose clumps on open ground; never on a road, a camp's yard or a cliff. Appends to props.json once; runs after
desert_rocks.py in make_world.py: python3 -I canyon_plants.py <Assets/World/Data>
"""
import json, math, os, sys, zlib
import numpy as np

OUT = sys.argv[1]
MARK = "CanyonGrass"                                               # the clump model this tool alone lays: none yet means it has not run
path = os.path.join(OUT, "props.json")
data = json.load(open(path, encoding="utf-8"))
props = data["props"]
HALF = 4500.0
raw = zlib.decompress(open(os.path.join(OUT, "height.bin"), "rb").read())
N = int(round((len(raw) / 2) ** 0.5))
h = -60.0 + (np.cumsum(np.frombuffer(raw, "<u2").reshape(N, N).astype(np.int64), axis=1) & 0xFFFF) / 65535.0 * 700.0
D = 2 * HALF / (N - 1)
splat = np.frombuffer(zlib.decompress(open(os.path.join(OUT, "splat.bin"), "rb").read()), np.uint8).reshape(N - 1, N - 1, 10)
PATH, SAND, RED = 2, 5, 9


def H(x, z):
    fc, fr = (x + HALF) / D, (z + HALF) / D
    j, i = int(fc), int(fr)
    a, b = fc - j, fr - i
    return float((h[i, j] * (1 - a) + h[i, j + 1] * a) * (1 - b) + (h[i + 1, j] * (1 - a) + h[i + 1, j + 1] * a) * b)


def steep(x, z):
    return math.hypot(H(x + 2, z) - H(x - 2, z), H(x, z + 2) - H(x, z - 2)) / 4.0


def group(m):
    g = [p for p in props if p["m"] == m]
    return (sum(p["x"] for p in g) / len(g), sum(p["z"] for p in g) / len(g)) if g else None


VIEWS = [(870.0, -3370.0, 130.0, 110), (600.0, -3440.0, 120.0, 90), (509.0, -3546.0, 45.0, 90), (250.0, -2900.0, 120.0, 60)]
for m, r, n in (("RockArch", 80.0, 80), ("Hoodoo", 110.0, 110), ("Waterfall", 55.0, 60)):
    at = group(m)
    if at:
        VIEWS.append((*at, r, n))
VIEWS += [(-2262.0, -2572.0, 70.0, 50), (-2750.0, -2950.0, 120.0, 90), (-2150.0, -3060.0, 90.0, 40)]                              # the old well, the desert village's outskirts, the road to it
VIEWS = [v for v in VIEWS if not any(p["m"] == MARK and math.hypot(p["x"] - v[0], p["z"] - v[1]) < v[2] for p in props)]      # each place once
if not VIEWS:
    print("canyon plants: already placed")
    sys.exit(0)
rock = np.array([(p["x"], p["z"], p["s"][0]) for p in props if p["m"] in ("RedBoulders", "RedSlab")])
busy = np.array([(p["x"], p["z"]) for p in props if p["m"] not in ("RedBoulders", "RedSlab", "CanyonWall")])
segs = []
for key in ("roads", "lanes", "rivers"):
    for rd in data.get(key) or []:
        f = rd.get("flat", []) if isinstance(rd, dict) else []
        segs += list(zip(f[0::2], f[1::2], f[2::2], f[3::2])) if key != "rivers" else list(zip(f[0::4], f[2::4], f[4::4], f[6::4]))
segs = np.array(segs, np.float64)
water = [p for p in props if p["m"] == "Waterfall"]
rng = np.random.default_rng(3763)
new = []


def clear(x, z, room):
    if float(np.min(np.hypot(busy[:, 0] - x, busy[:, 1] - z))) < 2.6 + room:
        return False
    dx, dz = segs[:, 2] - segs[:, 0], segs[:, 3] - segs[:, 1]
    t = np.clip(((x - segs[:, 0]) * dx + (z - segs[:, 1]) * dz) / np.maximum(dx * dx + dz * dz, 1e-6), 0, 1)
    if float(np.min(np.hypot(x - segs[:, 0] - t * dx, z - segs[:, 1] - t * dz))) < 5.0 + room:
        return False
    if any(math.hypot(x - p["x"] + 9.0, z - p["z"] - 10.0) < 18.0 for p in water):                     # the pool under the falls
        return False
    return not any(math.hypot(x - q["x"], z - q["z"]) < 1.1 + room for q in new[-260:])


for cx, cz, reach, want in VIEWS:
    camp = (cx, cz) == (509.0, -3546.0)                            # its yard is trodden gravel: tufts stand around the edge of it
    got = tries = 0
    while got < want and tries < want * 60:
        tries += 1
        a, d = rng.uniform(0, math.tau), reach * math.sqrt(rng.random())
        x, z = cx + d * math.cos(a), cz + d * math.sin(a)
        i, j = int((z + HALF) / D), int((x + HALF) / D)
        sl = steep(x, z)
        if splat[i, j, PATH] > (200 if camp else 120) or int(splat[i, j, SAND]) + splat[i, j, RED] < (70 if camp else 110) or sl > 0.42:
            continue
        foot = max(steep(x + 6 * math.cos(b), z + 6 * math.sin(b)) for b in (0, 1.57, 3.14, 4.71)) > 0.6
        by = float(np.min(np.hypot(rock[:, 0] - x, rock[:, 1] - z) - 1.6 * rock[:, 2])) if len(rock) else 99.0
        if not (foot or -0.2 < by < 3.0) and rng.random() > (0.35 if camp else 0.10):
            continue
        # a clump: a yucca or a stone in the middle now and then, two to six tufts of bunch grass around it
        kinds = ["Yucca"] if rng.random() < 0.24 else ["RedBoulders"] if rng.random() < 0.22 and sl < 0.2 else []
        kinds += [MARK] * int(rng.integers(2, 7))
        for k, m in enumerate(kinds):
            px, pz = (x, z) if k == 0 else (x + rng.normal(0, 1.5), z + rng.normal(0, 1.5))
            s = float(rng.uniform(0.55, 0.95) if m == "Yucca" else rng.uniform(0.28, 0.5) if m == "RedBoulders" else rng.uniform(0.55, 1.15))
            sl2 = steep(px, pz)
            if sl2 > 0.45 or not clear(px, pz, 0.6 if m == "RedBoulders" else 0.0):
                continue
            new.append({"m": m, "x": round(px, 2), "y": round(H(px, pz) - (0.03 + 0.3 * sl2) * s, 2), "z": round(pz, 2), "r": round(float(rng.uniform(0, 360)), 1),
                        "s": [round(s, 3)] * 3, "col": 0, "c": -1})
        got += 1
data["props"] += new
json.dump(data, open(path, "w", encoding="utf-8"))
print("canyon plants: %d tufts of bunch grass, %d yuccas, %d small rock falls" % tuple(sum(p["m"] == m for p in new) for m in (MARK, "Yucca", "RedBoulders")))
