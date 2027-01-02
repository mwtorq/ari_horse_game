"""Fallen rock in red rock country (B1984, build 3748): the ground under the canyon walls, around the rock spires and
by the Stone Arch was swept bare, so the cliffs and spires stood on it like models on a table. This lays talus at the
foot of every canyon wall near the canyon views, and loose blocks around the spires and the arch: RedBoulders (a
fall of six blocks) and RedSlab (one long block). Appends to props.json; runs at the end of make_world.py after
canyon_walls.py:
python3 -I desert_rocks.py <Assets/World/Data>
Placed once: when any RedBoulders stand, nothing is added. Every rock lies on the ground (sunk a little), clear of
roads, streams, everything placed and the spots the places are seen from. The larger ones are solid (col 1).
"""
import json, math, os, sys, zlib
import numpy as np

OUT = sys.argv[1]
path = os.path.join(OUT, "props.json")
data = json.load(open(path, encoding="utf-8"))
if any(p["m"] == "RedBoulders" for p in data["props"]):
    print("desert rocks: already placed")
    sys.exit(0)
HALF = float(data.get("half", 4500))
raw = zlib.decompress(open(os.path.join(OUT, "height.bin"), "rb").read())
N = int(round((len(raw) / 2) ** 0.5))
h = -60.0 + (np.cumsum(np.frombuffer(raw, "<u2").reshape(N, N).astype(np.int64), axis=1) & 0xFFFF) / 65535.0 * 700.0
D = 2 * HALF / (N - 1)


def H(x, z):
    fc, fr = min(max((x + HALF) / D, 0), N - 1.001), min(max((z + HALF) / D, 0), N - 1.001)
    j, i = int(fc), int(fr)
    a, b = fc - j, fr - i
    return (h[i, j] * (1 - a) + h[i, j + 1] * a) * (1 - b) + (h[i + 1, j] * (1 - a) + h[i + 1, j + 1] * a) * b


def steep(x, z):
    return math.hypot(H(x + 2, z) - H(x - 2, z), H(x, z + 2) - H(x, z - 2)) / 4.0


def off(x, z, q):
    t = max(0.0, min(1.0, ((x - q[0]) * (q[2] - q[0]) + (z - q[1]) * (q[3] - q[1])) / max((q[2] - q[0]) ** 2 + (q[3] - q[1]) ** 2, 1e-6)))
    return math.hypot(x - q[0] - t * (q[2] - q[0]), z - q[1] - t * (q[3] - q[1]))


# where the places are seen from and arrived at: the overlook, the canyon view, the canyon camp, the arch and the falls
VIEWS = [(870.0, -3370.0), (250.0, -2900.0), (514.5, -3556.0), (505.0, -3541.0)]
arch = [p for p in data["props"] if p["m"] == "RockArch"]
hoodoos = [p for p in data["props"] if p["m"] == "Hoodoo"]
fall = [p for p in data["props"] if p["m"] == "Waterfall"]
VIEWS += [(p["x"] + 60.0, p["z"]) for p in arch] + [(p["x"] - 18.0, p["z"] + 20.0) for p in fall]
if hoodoos:
    VIEWS.append((sum(p["x"] for p in hoodoos) / len(hoodoos), sum(p["z"] for p in hoodoos) / len(hoodoos)))
walls = [p for p in data["props"] if p["m"] == "CanyonWall"]
things = [(p["x"], p["z"]) for p in data["props"] if p["m"] != "CanyonWall"]
for key in ("signs", "people", "portals", "inns", "markers", "mapPlaces", "landmarks"):
    things += [(p["x"], p["z"]) for p in data.get(key) or [] if isinstance(p, dict) and "x" in p and "z" in p]
things += VIEWS
for p in fall:                                                   # the pool under the falls is not in the river list: keep out of it
    things += [(p["x"] - 9.0 + 9.0 * math.cos(a * math.pi / 8), p["z"] + 10.0 + 9.0 * math.sin(a * math.pi / 8)) for a in range(16)]
things = np.array(things, np.float64)
segs = []
for key in ("roads", "lanes", "rivers"):
    for rd in data.get(key) or []:
        f = rd.get("flat", []) if isinstance(rd, dict) else []
        segs += list(zip(f[0::2], f[1::2], f[2::2], f[3::2]))
segs = np.array(segs, np.float64)
rng = np.random.default_rng(3762)
new = []


def free(x, z, room):
    if abs(x) > HALF - 170 or abs(z) > HALF - 170:
        return False
    if float(np.min(np.hypot(things[:, 0] - x, things[:, 1] - z))) < room + 3.0:
        return False
    near = segs[(np.minimum(segs[:, 0], segs[:, 2]) < x + 40) & (np.maximum(segs[:, 0], segs[:, 2]) > x - 40)
                & (np.minimum(segs[:, 1], segs[:, 3]) < z + 40) & (np.maximum(segs[:, 1], segs[:, 3]) > z - 40)]
    if any(off(x, z, q) < room + 7.0 for q in near):
        return False
    return not any(math.hypot(x - q["x"], z - q["z"]) < room + 2.6 * q["s"][0] for q in new)


def lay(x, z, s):
    """One fall of rock, when the spot is free and level enough for it to lie on: the six spread blocks need ground
    flatter than 1 in 7, the single long block 1 in 4.5. On a slope it is sunk deeper, so its low side still touches."""
    sl = steep(x, z)
    if sl > 0.22 or not free(x, z, 2.6 * s):
        return False
    slab = sl > 0.15 or rng.random() < 0.35
    new.append({"m": "RedSlab" if slab else "RedBoulders", "x": round(float(x), 2), "y": round(float(H(x, z)) - (0.12 + 1.2 * sl) * s, 2), "z": round(float(z), 2),
                "r": round(float(rng.uniform(0, 360)), 1), "s": [round(float(s), 3)] * 3, "col": 1 if s >= 1.0 else 0, "c": -1})
    return True


# Talus under the canyon walls in sight of the views: up to two falls in front of each wall's face.
talus = 0
for w in walls:
    if min(math.hypot(w["x"] - vx, w["z"] - vz) for vx, vz in VIEWS) > 460:
        continue
    sc = w["s"][0]
    ca, sa = math.cos(math.radians(w["r"])), math.sin(math.radians(w["r"]))
    for _ in range(2):
        lx, lz = rng.uniform(-12.0, 12.0) * sc, (6.5 + rng.uniform(0.0, 7.0)) * sc ** 0.5 + 3.0 * sc      # along the wall, out from its face
        talus += lay(w["x"] + lx * ca + lz * sa, w["z"] - lx * sa + lz * ca, rng.uniform(0.8, 1.9))
# Loose blocks around the rock spires and the Stone Arch, thinning outward.
loose = 0
for cx, cz, reach, count in ([(VIEWS[-1][0], VIEWS[-1][1], 120.0, 46)] if hoodoos else []) + [(p["x"], p["z"], 75.0, 18) for p in arch]:
    for _ in range(count * 3):
        if loose >= 1000 or count <= 0:
            break
        a, d = rng.uniform(0, math.tau), reach * rng.uniform(0.08, 1.0) ** 0.8
        if lay(cx + d * math.cos(a), cz + d * math.sin(a), rng.uniform(0.55, 1.5)):
            loose += 1
            count -= 1
if new:
    data["props"] += new
    json.dump(data, open(path, "w", encoding="utf-8"))
print("desert rocks: %d falls of rock under the canyon walls, %d loose blocks around the spires and the arch (%d solid)"
      % (talus, loose, sum(1 for p in new if p["col"])))
