"""Blocks lodged on the red cliffs' smooth slopes (B1984: between the rock walls, at the canyon camp, by the roads and around Desert
Falls, ramps of plain red earth showed with not a stone on them). One big block or two half sunk in the slope, smaller ones strung
out downhill of it. Only where somebody rides, camps or looks; clear of roads, water, walls and everything placed. Rows have
"c": -18, which a second run finds. After upper_beds.py: python3 -I slope_blocks.py <Assets/World/Data>"""
import json, math, os, sys, zlib
import numpy as np

path = os.path.join(sys.argv[1], "props.json")
data = json.load(open(path, encoding="utf-8"))
props = data["props"]
if any(p.get("c") == -18 for p in props):
    print("slope blocks: already there")
    sys.exit()
h = (np.cumsum(np.frombuffer(zlib.decompress(open(os.path.join(sys.argv[1], "height.bin"), "rb").read()), "<u2").reshape(3841, 3841).astype(np.int64), axis=1) & 0xFFFF) / 65535.0 * 700.0 - 60.0
D = 9000.0 / 3840
red = np.frombuffer(zlib.decompress(open(os.path.join(sys.argv[1], "splat.bin"), "rb").read()), np.uint8).reshape(3840, 3840, 10)[..., 9]


def H(x, z):
    fx, fz = (x + 4500) / D, (z + 4500) / D
    i, j = int(fz), int(fx)
    u, v = fx - j, fz - i
    return float((h[i, j] * (1 - u) + h[i, j + 1] * u) * (1 - v) + (h[i + 1, j] * (1 - u) + h[i + 1, j + 1] * u) * v)


AREAS = [(50.0, 1250.0, -4080.0, -2750.0), (-4450.0, -2950.0, -2480.0, -2120.0)]
VIEWS = np.array([(505.0, -3545.0), (870.0, -3370.0), (1118.5, -3951.5), (250.0, -2900.0), (-3690.0, -2110.0)])
ways = np.array([q for key in ("roads", "lanes", "rivers") for rd in data.get(key) or [] for f, n in [((rd["flat"], 2) if isinstance(rd, dict) else (rd, 4))]
                 for q in ((f[k], f[k + (1 if n == 2 else 2)]) for k in range(0, len(f) - n + 1, n))], float)
walls = [p for p in props if p["m"] == "CanyonWall"]
solid = np.array([(p["x"], p["z"]) for p in props if p["m"] not in ("Yucca", "CanyonGrass", "DuneGrass", "CanyonWall")] +
                 [(q["x"], q["z"]) for key in ("people", "markers", "portals", "inns", "signs", "landmarks") for q in data.get(key) or [] if isinstance(q, dict) and "x" in q and "z" in q], float)


for x, y, z, r, k in ((521.3, 47.5, -3541.5, -107.0, 0.85), (527.5, 58.0, -3538.0, -112.0, 1.25)):      # the camp's own ramp, over the tents
    w = {"m": "CanyonWall", "x": x, "y": y, "z": z, "r": r, "s": [k] * 3, "col": 0, "c": -18}
    props.append(w)
    walls.append(w)


def walled(x, z):
    for w in walls:
        dx, dz = x - w["x"], z - w["z"]
        if abs(dx) + abs(dz) < 45:
            a, s = math.radians(w["r"]), w["s"][0]
            if abs(dx * math.cos(a) - dz * math.sin(a)) < 13.5 * s and -8 * s < dx * math.sin(a) + dz * math.cos(a) < 6.5 * s:
                return True
    return False


rng = np.random.default_rng(3772)
new = []


def block(x, z, k, deep, flat=False):
    if walled(x, z) or np.hypot(VIEWS[:, 0] - x, VIEWS[:, 1] - z).min() < 17 or np.hypot(ways[:, 0] - x, ways[:, 1] - z).min() < 7 + k or np.hypot(solid[:, 0] - x, solid[:, 1] - z).min() < 2.5 + 1.5 * k:
        return
    if any(math.hypot(p["x"] - x, p["z"] - z) < 1.1 * (k + p["s"][0]) for p in new[-12:]):
        return
    low = min(H(x + 0.9 * k * math.cos(t), z + 0.9 * k * math.sin(t)) for t in np.arange(8) * math.pi / 4)
    new.append({"m": "RedSlab" if rng.uniform() < (0.75 if flat else 0.3) else "RedBoulders", "x": round(x, 2), "y": round(max(low, H(x, z) - deep * k), 2), "z": round(z, 2), "r": round(float(rng.uniform(0, 360)), 1), "s": [round(k, 2)] * 3, "col": 2 if k > 0.8 else 0, "c": -18})


for X0, X1, Z0, Z1 in AREAS:
    j0, j1, i0, i1 = [int((v + 4500) / D) for v in (X0, X1, Z0, Z1)]
    gz, gx = np.gradient(h[i0:i1, j0:j1], D)
    g = np.hypot(gx, gz)
    I, J = np.nonzero((g > 0.42) & (g < 3.2) & (red[i0:i1, j0:j1] > 120))
    x, z = -4500 + (j0 + J) * D, -4500 + (i0 + I) * D
    near = np.min([np.hypot(x - a, z - b) for a, b in VIEWS], axis=0) < 110
    W = ways[(ways[:, 0] > X0 - 60) & (ways[:, 0] < X1 + 60) & (ways[:, 1] > Z0 - 60) & (ways[:, 1] < Z1 + 60)][::2]
    near |= np.min([np.hypot(x - a, z - b) for a, b in W], axis=0) < 48
    taken = []
    for n in rng.permutation(np.nonzero(near)[0]):
        if walled(x[n], z[n]) or any(math.hypot(x[n] - a, z[n] - b) < 9.5 for a, b in taken):
            continue
        taken.append((x[n], z[n]))
        if rng.uniform() < 0.2:                                     # some stretches stay plain earth
            continue
        dx, dz = -gx[I[n], J[n]] / g[I[n], J[n]], -gz[I[n], J[n]] / g[I[n], J[n]]
        k = float(rng.uniform(1.1, 2.3))
        steep = float(g[I[n], J[n]])
        block(float(x[n]), float(z[n]), k, 0.5 if steep < 1.2 else 0.85, steep > 1.2)
        for m in range(int(rng.integers(2, 6))):
            out, side = float(rng.uniform(1.5, 9)) + k, float(rng.normal(0, 2.4))
            block(float(x[n] + dx * out - dz * side), float(z[n] + dz * out + dx * side), float(rng.uniform(0.3, 1.15)), 0.3 if steep < 1.2 else 0.6, steep > 1.2)
data["props"] = props + new
json.dump(data, open(path, "w", encoding="utf-8"))
print("slope blocks: %d" % len(new))
