"""Bedded rock on the red cliffs' bare parts (B1984, build 3769: over and between the canyon's rock walls long smooth ramps of red
earth showed, at the canyon camp 30 m high). Finds every steep red slope that no wall covers and stands more CanyonWall there, the
lowest first, so tall cliffs become two or three bands of rock, one over the other. Clear of roads, streams and everything placed.
Flag "upperbeds" in props.json, which a second run finds: python3 -I upper_beds.py <Assets/World/Data>
"""
import json, math, os, sys, zlib
import numpy as np

OUT = sys.argv[1]
path = os.path.join(OUT, "props.json")
data = json.load(open(path, encoding="utf-8"))
if data.get("upperbeds") and data.get("fallsbeds") and data.get("outerbeds"):
    print("upper beds: already there")
    sys.exit()
props = data["props"]
raw = zlib.decompress(open(os.path.join(OUT, "height.bin"), "rb").read())
N = int(round((len(raw) / 2) ** 0.5))
h = -60.0 + (np.cumsum(np.frombuffer(raw, "<u2").reshape(N, N).astype(np.int64), axis=1) & 0xFFFF) / 65535.0 * 700.0
D = 9000.0 / (N - 1)
red = np.frombuffer(zlib.decompress(open(os.path.join(OUT, "splat.bin"), "rb").read()), np.uint8).reshape(3840, 3840, 10)[..., 9]


def H(x, z):
    fx, fz = (np.asarray(x) + 4500) / D, (np.asarray(z) + 4500) / D
    i, j = np.clip(fz.astype(int), 0, N - 2), np.clip(fx.astype(int), 0, N - 2)
    a, b = fx - j, fz - i
    return (h[i, j] * (1 - a) + h[i, j + 1] * a) * (1 - b) + (h[i + 1, j] * (1 - a) + h[i + 1, j + 1] * a) * b


AREAS = [(50.0, 1250.0, -3950.0, -2750.0, 260), (-4450.0, -2950.0, -2480.0, -2120.0, 30)]     # the canyon country and the Red Bluffs, and the most to add
arch = [p for p in props if p["m"] == "RockArch"]
if arch:
    AREAS.append((arch[0]["x"] - 160, arch[0]["x"] + 420, arch[0]["z"] - 330, arch[0]["z"] + 330, 40))
if data.get("upperbeds"):
    AREAS = []
if not data.get("fallsbeds"):
    AREAS.append((1050.0, 1240.0, -4080.0, -3930.0, 16))                                # the bowl of Desert Falls: one smooth red slope rose beside the pool
# The outer ring of the red country, past the canyons: two lone buttes 40 m high and the long outside slopes were smooth red clay.
AREAS += [(1480.0, 1760.0, -3340.0, -3040.0, 16), (1240.0, 1760.0, -4300.0, -3340.0, 40), (-260.0, 60.0, -4250.0, -2600.0, 60), (50.0, 1250.0, -4420.0, -3940.0, 60)]
VIEWS = [(870.0, -3370.0), (514.5, -3556.0), (250.0, -2900.0), (505.0, -3545.0), (-3690.0, -2110.0), (1118.5, -3951.5), (1126.0, -3958.0), (1138.0, -3962.0), (1124.0, -3968.0)]      # where people stand and look: no wall at their feet, least of all at the overlook (the first)
SMALL = ("Cattails", "BeachRock", "Yucca", "CanyonGrass", "DuneGrass", "RedBoulders", "RedSlab", "Sagebrush", "Juniper", "Cactus")
fl = np.linspace(-12.5, 12.5, 11)
FX, FZ = [v.ravel() for v in np.meshgrid(fl, (0.5, 2.0, 3.5, 5.0))]
ways = np.array([q for key in ("roads", "lanes", "rivers") for rd in data.get(key) or [] for f, n in [((rd["flat"], 2) if isinstance(rd, dict) else (rd, 4))]
                 for q in ((f[k], f[k + (1 if n == 2 else 2)]) for k in range(0, len(f) - n + 1, n))], float)
solid = np.array([(p["x"], p["z"]) for p in props if p["m"] not in SMALL and p["m"] != "CanyonWall"] +
                 [(q["x"], q["z"]) for key in ("people", "markers", "portals", "inns", "signs", "landmarks") for q in data.get(key) or [] if isinstance(q, dict) and "x" in q and "z" in q], float)


def local(w, x, z):
    a = math.radians(w["r"])
    dx, dz = x - w["x"], z - w["z"]
    return (dx * math.cos(a) - dz * math.sin(a)) / w["s"][0], (dx * math.sin(a) + dz * math.cos(a)) / w["s"][0]


def covers(w, x, z, y):
    along, out = local(w, x, z)
    up = (y - w["y"]) / w["s"][0]
    return (np.abs(along) < 13.0) & (out > -9.0) & (out < 6.0) & (up > -2.0) & (up < 14.5)


new = []
for X0, X1, Z0, Z1, most in AREAS:
    j0, j1, i0, i1 = [int((v + 4500) / D) for v in (X0, X1, Z0, Z1)]
    gz, gx = np.gradient(h[i0:i1, j0:j1], D)
    g = np.hypot(gx, gz)
    I, J = np.nonzero(g > 0.75)
    x, z = -4500 + (j0 + J) * D, -4500 + (i0 + I) * D
    k = red[np.minimum(3839, ((z + 4500) / 9000 * 3840).astype(int)), np.minimum(3839, ((x + 4500) / 9000 * 3840).astype(int))] > 90
    x, z, I, J = x[k], z[k], I[k], J[k]
    y = h[i0 + I, j0 + J]
    dx, dz = -gx[I, J] / g[I, J], -gz[I, J] / g[I, J]                     # downhill
    bare = np.ones(len(x), bool)
    walls = [p for p in props if p["m"] == "CanyonWall" and X0 - 50 < p["x"] < X1 + 50 and Z0 - 50 < p["z"] < Z1 + 50]
    for w in walls:
        bare &= ~covers(w, x, z, y)
    was = int(bare.sum())
    near = (ways[:, 0] > X0 - 60) & (ways[:, 0] < X1 + 60) & (ways[:, 1] > Z0 - 60) & (ways[:, 1] < Z1 + 60)
    W = ways[near]
    near = (solid[:, 0] > X0 - 60) & (solid[:, 0] < X1 + 60) & (solid[:, 1] > Z0 - 60) & (solid[:, 1] < Z1 + 60)
    P = solid[near]
    rng = np.random.default_rng(3770)
    tried = np.zeros(len(x), bool)
    added = []
    above = np.array([y[n] - float(H(x[n] + dx[n] * 14, z[n] + dz[n] * 14)) for n in range(len(x))])     # how far the cell is over the ground below: the lowest band first
    seen = np.min([np.hypot(x - q[0], z - q[1]) for q in np.vstack([VIEWS, W[::3]])], axis=0) if len(W) else np.hypot(x - VIEWS[0][0], z - VIEWS[0][1])
    for n in np.argsort(above + 0.06 * seen + rng.uniform(0, 1, len(x))):          # low bands first, and those by the roads and lookouts
        if len(added) >= most:
            break
        if not bare[n] or tried[n]:
            continue
        around = np.hypot(x - x[n], z - z[n])
        tried |= around < 3.0
        m = bare & (around < 9)
        vx, vz = dx[m].mean(), dz[m].mean()
        size = math.hypot(vx, vz)
        if size < 0.8:                                                        # a nose or a hollow: no flat wall fits
            continue
        vx, vz = vx / size, vz / size
        fx, fz = x[n], z[n]
        t = np.arange(0, 60, 2.0)
        line = H(fx - vx * t, fz - vz * t)
        flat = np.nonzero(np.diff(line) < 0.9)[0]
        tall = float(line[flat[0]] - line[0]) if len(flat) else 40.0
        if tall < 7.5:
            continue
        most_s = float(min(1.7, max(0.7, tall / 14.0))) * float(rng.uniform(0.94, 1.06))
        r = math.degrees(math.atan2(vx, vz)) + float(rng.uniform(-6, 6))
        a = math.radians(r)
        w = None
        for s, side in [(most_s * k, e) for k in (1.0, 0.8, 0.64, 0.5) for e in (0.0, 5.0, -5.0)]:       # smaller, or a step to the side, where the cliff turns
            if s < 0.6:
                break
            bx, bz = fx - vx * 2.5 * s + side * math.cos(a), fz - vz * 2.5 * s - side * math.sin(a)
            foot = H(bx + (FX * math.cos(a) + FZ * math.sin(a)) * s, bz + (-FX * math.sin(a) + FZ * math.cos(a)) * s)
            back = H(bx + (fl * math.cos(a) - 7.0 * math.sin(a)) * s, bz + (-fl * math.sin(a) - 7.0 * math.cos(a)) * s)
            low = float(foot.min()) + 0.02
            if np.median(foot) - low < 4.5 * s and np.sort(back)[1] > low + 6.5 * s:                    # not sunk out of sight, no end standing free
                w = {"m": "CanyonWall", "x": bx, "y": low, "z": bz, "r": r, "s": [s] * 3}
                break
        if w is None:
            continue
        if any(math.hypot(w["x"] - q[0], w["z"] - q[1]) < 13 * s + (12 if e == 0 else 2) for e, q in enumerate(VIEWS)):
            continue
        if len(W):
            along, out = local(w, W[:, 0], W[:, 1])
            if ((np.abs(along) < 13.5 + 7 / s) & (out > -9 - 5 / s) & (out < 6 + 7 / s)).any():
                continue
        if len(P):
            along, out = local(w, P[:, 0], P[:, 1])
            if ((np.abs(along) < 13.5 + 3 / s) & (out > -9 - 2 / s) & (out < 6 + 4 / s)).any():
                continue
        hit = bare & covers(w, x, z, y)
        if hit.sum() < 14 * s * s:
            continue
        twin = False
        for o in walls + added:                                              # not in front of or inside a wall that stands
            along, out = local(o, w["x"], w["z"])
            if abs(along) < 11 and abs(out) < 5 and abs(w["y"] - o["y"]) < 7 * o["s"][0]:
                twin = True
                break
        if twin:
            continue
        bare &= ~hit
        added.append(w)
    for w in added:
        new.append({"m": "CanyonWall", "x": round(w["x"], 2), "y": round(w["y"], 2), "z": round(w["z"], 2), "r": round((w["r"] + 180) % 360 - 180, 1), "s": [round(w["s"][0], 3)] * 3, "col": 0, "c": -1})
    print("upper beds: %d walls stood, %d added; bare steep cells %d, now %d" % (len(walls), len(added), was, int(bare.sum())))
for x, y, z, r, k in () if data.get("fallsbeds") else ((1117.6, 85.2, -3973.9, 47.0, 1.22), (1128.0, 85.8, -3984.2, 38.0, 0.95), (1113.6, 101.0, -3976.2, 44.0, 1.3), (1131.2, 101.5, -3988.8, 40.0, 1.2)):     # the slope straight over the pool, which no band above may stand in front of
    new.append({"m": "CanyonWall", "x": x, "y": y, "z": z, "r": r, "s": [k] * 3, "col": 0, "c": -1})
gone = set()
for w in new:
    for p in props:
        if p["m"] in SMALL and abs(p["x"] - w["x"]) < 25 and abs(p["z"] - w["z"]) < 25:
            along, out = local(w, p["x"], p["z"])
            if abs(along) < 13 and -8 < out < 5.5:
                gone.add(id(p))
rng = np.random.default_rng(3771)
rocks = []
for w in new:                                                                # blocks fallen from it, on the slope below
    a = math.radians(w["r"])
    for n in range(2):
        along, out = float(rng.uniform(-11, 11)) * w["s"][0], float(rng.uniform(6.5, 13))
        x, z = w["x"] + along * math.cos(a) + out * math.sin(a), w["z"] - along * math.sin(a) + out * math.cos(a)
        if np.hypot(ways[:, 0] - x, ways[:, 1] - z).min() < 8 or np.hypot(solid[:, 0] - x, solid[:, 1] - z).min() < 6:
            continue
        ring = np.arange(8) * math.pi / 4
        ground = H(x + 1.2 * np.cos(ring), z + 1.2 * np.sin(ring))
        if ground.max() - ground.min() > 2.2 or any(covers(o, np.array([x]), np.array([z]), np.array([ground.mean()]))[0] and local(o, x, z)[1] < 4.5 for o in new if abs(o["x"] - x) < 30 and abs(o["z"] - z) < 30):
            continue
        k = round(float(rng.uniform(0.7, 1.25)), 2)
        rocks.append({"m": ("RedBoulders", "RedSlab")[n], "x": round(x, 2), "y": round(float(ground.min()) + 0.1, 2), "z": round(z, 2), "r": round(float(rng.uniform(0, 360)), 1), "s": [k] * 3, "col": 2 if n else 0, "c": -12})
data["props"] = [p for p in props if id(p) not in gone] + new + rocks
data["upperbeds"] = data["fallsbeds"] = data["outerbeds"] = 1
tree_path = os.path.join(OUT, "trees.bin")
T = np.frombuffer(zlib.decompress(open(tree_path, "rb").read()), "<f4").reshape(-1, 5)
inside = np.zeros(len(T), bool)
for w in new:                                                                # no bush or juniper stands in the rock
    near = np.nonzero((np.abs(T[:, 0] - w["x"]) < 26) & (np.abs(T[:, 1] - w["z"]) < 26))[0]
    along, out = local(w, T[near, 0].astype(float), T[near, 1].astype(float))
    inside[near[(np.abs(along) < 13.5) & (out > -8) & (out < 5.5)]] = True
if inside.any():
    open(tree_path, "wb").write(zlib.compress(T[~inside].tobytes(), 9))
print("upper beds: %d plants out of the rock" % inside.sum())
json.dump(data, open(path, "w", encoding="utf-8"))
print("upper beds: %d new, %d small things under them gone, %d fallen rocks" % (len(new), len(gone), len(rocks)))
