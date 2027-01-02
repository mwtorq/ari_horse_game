"""The ground around the Castle Ruins (B1984, build 3766: the broken walls stood on a level lawn, with none of their stones
lying in it). Heaps and single blocks of the same masonry lie where the walls lost their height, shrubs and ferns have
grown up against them, and the ways through the gate and into the court are trodden. The gateway, the tower's door and
everything placed stay clear. Adds rows to props.json with "c": -14, which a second run finds, and changes splat.bin:
python3 -I ruin_yard.py <Assets/World/Data>
"""
import json, math, os, random, sys, zlib
import numpy as np

OUT = sys.argv[1]
at = lambda name: os.path.join(OUT, name)
data = json.load(open(at("props.json"), encoding="utf-8"))
if any(p.get("c") == -14 for p in data["props"]):
    print("ruin yard: already there")
    sys.exit(0)
raw = zlib.decompress(open(at("height.bin"), "rb").read())
H = (np.cumsum(np.frombuffer(raw, "<u2").reshape(3841, 3841).astype(np.int64), axis=1) & 0xFFFF) / 65535.0 * 700.0 - 60.0
S = np.frombuffer(zlib.decompress(open(at("splat.bin"), "rb").read()), np.uint8).reshape(3840, 3840, 10).copy()
T = np.frombuffer(zlib.decompress(open(at("trees.bin"), "rb").read()), "<f4").reshape(-1, 5)
D = 9000.0 / 3840


def ground(x, z):
    fx, fz = (x + 4500) / D, (z + 4500) / D
    i, j = int(fz), int(fx)
    u, v = fx - j, fz - i
    return float((H[i, j] * (1 - u) + H[i, j + 1] * u) * (1 - v) + (H[i + 1, j] * (1 - u) + H[i + 1, j + 1] * u) * v)


walls = [p for p in data["props"] if p["m"].startswith("RuinWall")]
towers = [p for p in data["props"] if p["m"] == "RuinTower" and min(math.hypot(p["x"] - w["x"], p["z"] - w["z"]) for w in walls) < 60]
cx, cz = (sum(w[k] for w in walls) / len(walls) for k in ("x", "z"))
others = [(p["x"], p["z"]) for p in data["props"] if not p["m"].startswith("Ruin") and math.hypot(p["x"] - cx, p["z"] - cz) < 120]
others += [(q["x"], q["z"]) for key in ("people", "markers", "portals", "inns") for q in data.get(key) or [] if isinstance(q, dict) and "x" in q and "z" in q and math.hypot(q["x"] - cx, q["z"] - cz) < 120]
trees = [(t[0], t[1]) for t in T if math.hypot(t[0] - cx, t[1] - cz) < 120]
ways = []
for key in ("roads", "lanes"):
    for rd in data.get(key) or []:
        f = np.array(rd["flat"], float).reshape(-1, 2)
        for a, b in zip(f, f[1:]):
            if min(math.hypot(*(a - (cx, cz))), math.hypot(*(b - (cx, cz)))) < 250:
                k = max(1, int(np.hypot(*(b - a)) / 2))
                ways += [tuple(a + (b - a) * t / k) for t in range(k)]


def local(w, x, z):
    a = math.radians(w["r"])
    dx, dz = x - w["x"], z - w["z"]
    return dx * math.cos(a) - dz * math.sin(a), dx * math.sin(a) + dz * math.cos(a)


def world(w, lx, lz):
    a = math.radians(w["r"])
    return w["x"] + lx * math.cos(a) + lz * math.sin(a), w["z"] - lx * math.sin(a) + lz * math.cos(a)


gates = [w for w in walls if w["m"] == "RuinWall"]
rng, new = random.Random(3783), []


def put(m, x, z, s, size, off, sink):
    for w in walls:                                                          # off every wall, and out of the gateway's line
        lx, lz = local(w, x, z)
        if abs(lx) < 9.8 + size * 0.5 and abs(lz) < off:
            return False
        if w in gates and abs(lx) < 2.2 + size and abs(lz) < 14:
            return False
    if any(math.hypot(x - t["x"], z - t["z"]) < 4.6 + off for t in towers) or any(math.hypot(x - a, z - b) < 2.5 + size for a, b in others + ways) or any(math.hypot(x - a, z - b) < 1 + size * 0.5 for a, b in trees):
        return False
    if any(math.hypot(x - p["x"], z - p["z"]) < size + p["_"] for p in new):
        return False
    low = min(ground(x + u * size * 0.7, z + v * size * 0.7) for u, v in ((0, 0), (1, 0), (-1, 0), (0, 1), (0, -1)))
    new.append({"m": m, "x": round(x, 2), "y": round(low - sink * s, 3), "z": round(z, 2), "r": round(rng.uniform(0, 360), 1), "s": [round(s, 3)] * 3, "col": 1 if m == "RuinRubble" else 0, "c": -14, "_": size})
    return True


for w in walls:
    for _ in range(60):
        side = rng.choice((-1, 1))
        kind = rng.random()
        lx = rng.uniform(-11, 11)
        if kind < 0.22:
            put("RuinRubble", *world(w, lx, side * rng.uniform(2.9, 4.2)), rng.uniform(0.75, 1.1), 2.4, 2.6, 0.3)
        elif kind < 0.45:
            put("RuinBlocks", *world(w, lx, side * rng.uniform(4.0, 9.0)), rng.uniform(0.8, 1.15), 3.0, 3.6, 0.3)
        elif kind < 0.72:
            s = rng.uniform(0.9, 1.7)
            put("BankWillow", *world(w, lx, side * rng.uniform(1.9, 3.0)), s, 0.6 * s, 1.7, 0.05)
        else:
            put("FernPatch", *world(w, lx, side * rng.uniform(1.9, 4.0)), rng.uniform(0.7, 1.05), 1.0, 1.8, 0.04)
    if sum(1 for p in new if p["m"] == "RuinRubble") > 16:
        continue
for p in new:
    del p["_"]
count = {m: sum(p["m"] == m for p in new) for m in ("RuinRubble", "RuinBlocks", "BankWillow", "FernPatch")}

# trodden ground: through the gateway and across the court
paths = [[world(g, 0, -16), world(g, 0.6, -6), world(g, 0, 0), (cx * 0.5 + world(g, 0, 8)[0] * 0.5, cz * 0.5 + world(g, 0, 8)[1] * 0.5), (cx, cz)] for g in gates]
if gates and math.hypot(world(gates[0], 0, -16)[0] - cx, world(gates[0], 0, -16)[1] - cz) < math.hypot(world(gates[0], 0, 16)[0] - cx, world(gates[0], 0, 16)[1] - cz):
    paths = [[world(g, 0, 16), world(g, 0.6, 6), world(g, 0, 0), world(g, 0, -7), (cx, cz)] for g in gates]
i0, j0, n = int((cz - 60 + 4500) / D), int((cx - 60 + 4500) / D), int(120 / D)
t = np.random.default_rng(5).random((64, 64))
for i in range(i0, i0 + n):
    for j in range(j0, j0 + n):
        x, z = (j + 0.5) * D - 4500, (i + 0.5) * D - 4500
        d = 1e9
        for line in paths:
            for (ax, az), (bx, bz) in zip(line, line[1:]):
                q = min(1, max(0, ((x - ax) * (bx - ax) + (z - az) * (bz - az)) / max((bx - ax) ** 2 + (bz - az) ** 2, 1e-6)))
                d = min(d, math.hypot(ax + q * (bx - ax) - x, az + q * (bz - az) - z))
        k = max(0.0, 1 - d / 3.4) * (0.5 + 0.5 * t[i % 64, j % 64])
        c = S[i, j].astype(int)
        green = c[0] + c[1] + c[3]
        if k > 0.05 and green > 60 and c[2] < 150 * k:
            give = int(green * 0.75 * k)
            left = np.floor(c[[0, 1, 3]] * (1 - give / green)).astype(int)
            c[2] += green - left.sum()
            c[[0, 1, 3]] = left
            S[i, j] = np.clip(c, 0, 255)
open(at("splat.bin"), "wb").write(zlib.compress(S.tobytes(), 9))
data["props"] += new
json.dump(data, open(at("props.json"), "w", encoding="utf-8"))
print("ruin yard: %d set: %s" % (len(new), count))
