"""Trodden ground where people gather (B1984): the fairground's stand and stalls, the rodeo, the hunt club, the picnic ground, the cattle camp and the
lookouts stood on one even lawn, as if nobody had ever come. This wears the grass in front of each stall, stand, table, fire
and trough, joins them with worn lines that go around the fences (never through one), and runs a line to the nearest lane. The
fairground also gets picnic tables, benches, hay bales and trash cans between its stalls.

Run after homestead_yards.py and before lane_edges.py at the end of make_world.py; a second run changes next to nothing:
python3 -I worn_grounds.py <Assets/World/Data>
"""
import json, math, os, random, sys, zlib
import numpy as np

OUT = sys.argv[1]
at = lambda name: os.path.join(OUT, name)
LAYERS, GRASS, MEADOW, PATH = 10, 0, 1, 2
PLACES = {"fairground": 95, "rodeo": 85, "huntclub": 85, "picnic": 45, "cattlecamp": 65, "hawkridge": 50, "ranger": 45, "windmills": 75}
# how far out of its front people stand, how wide they tread the ground, how hard
NODES = {"Grandstand": (6.5, 6.0, 0.72), "FairTent": (4.6, 4.2, 0.78), "CampTent": (2.6, 2.4, 0.6), "Campfire": (0, 4.2, 0.8), "PicnicTable": (0, 2.6, 0.62), "ChuckWagon": (0, 4.0, 0.6),
         "JudgeBox": (2.5, 2.6, 0.6), "WaterTrough": (0, 2.6, 0.75), "HitchRail": (0, 2.9, 0.75), "HomesteadShed": (4.2, 4.6, 0.72), "LookoutTower": (0, 4.6, 0.62),
         "MountainHut": (6.4, 3.6, 0.62), "WindPump": (0, 3.2, 0.5), "SaltLick": (0, 2.6, 0.75), "Windmill": (6.4, 3.8, 0.78), "Bench": (0.9, 1.5, 0.55)}
data = json.load(open(at("props.json"), encoding="utf-8"))
props = data["props"]
HALF = float(data.get("half", 4500))
raw = zlib.decompress(open(at("splat.bin"), "rb").read())
S = int(round((len(raw) / LAYERS) ** 0.5))
splat = np.frombuffer(raw, np.uint8).reshape(S, S, LAYERS).copy()
D = 2 * HALF / S
hraw = zlib.decompress(open(at("height.bin"), "rb").read())
H = (np.cumsum(np.frombuffer(hraw, "<u2").reshape(3841, 3841).astype(np.int64), axis=1) & 0xFFFF) / 65535.0 * 700.0 - 60.0
HD = 9000.0 / 3840


def ground(x, z):
    fx, fz = (x + 4500) / HD, (z + 4500) / HD
    i, j = int(fz), int(fx)
    u, v = fx - j, fz - i
    return float((H[i, j] * (1 - u) + H[i, j + 1] * u) * (1 - v) + (H[i + 1, j] * (1 - u) + H[i + 1, j + 1] * u) * v)


def spot(p, x, z):
    a = math.radians(p["r"])
    return p["x"] + x * math.cos(a) + z * math.sin(a), p["z"] - x * math.sin(a) + z * math.cos(a)


def crosses(a, b, c, d):
    side = lambda p, q, r: (q[0] - p[0]) * (r[1] - p[1]) - (q[1] - p[1]) * (r[0] - p[0])
    return side(a, b, c) * side(a, b, d) < 0 and side(c, d, a) * side(c, d, b) < 0


def bent(a, b, rng, sway):
    a, b = np.array(a, float), np.array(b, float)
    L = np.hypot(*(b - a))
    side = np.array([-(b - a)[1], (b - a)[0]]) / max(L, 1e-6)
    k = rng.uniform(-sway, sway) * L
    return [a + (b - a) * t + side * k * math.sin(math.pi * t) + side * 0.25 * math.sin(t * L * 0.9) for t in np.linspace(0, 1, max(3, int(L / 1.2)))]


lanes = [np.array(rd["flat"], float).reshape(-1, 2) for key in ("roads", "lanes") for rd in data.get(key) or [] if len(rd.get("flat", [])) >= 4]
A, B = np.concatenate([l[:-1] for l in lanes]), np.concatenate([l[1:] for l in lanes])
along = np.maximum(((B - A) ** 2).sum(1), 1e-6)


def to_lane(x, z):
    t = np.clip(((np.array((x, z)) - A) * (B - A)).sum(1) / along, 0, 1)
    q = A + (B - A) * t[:, None]
    d = np.hypot(q[:, 0] - x, q[:, 1] - z)
    k = int(d.argmin())
    return float(d[k]), tuple(q[k])


places = {q["name"]: q for q in json.load(open(at("world.json"), encoding="utf-8"))["placeList"]}
stands = [(q["x"], q["z"]) for key in ("people", "markers") for q in data.get(key) or []]
new = []
# ---- the fairground's seats and tables, in the gaps between its stalls
F = places["fairground"]
tents = sorted((p for p in props if p["m"] == "FairTent" and math.hypot(p["x"] - F["x"], p["z"] - F["z"]) < 95), key=lambda p: p["x"])
if not any(p["m"] == "PicnicTable" and math.hypot(p["x"] - F["x"], p["z"] - F["z"]) < 95 for p in props):
    rng = random.Random(1250)
    for k, (a, b) in enumerate(zip(tents, tents[1:])):
        mid = dict(a, x=(a["x"] + b["x"]) / 2, z=(a["z"] + b["z"]) / 2)
        row = [("PicnicTable", 0.3, -0.6, 8), ("TrashCan", 3.6, 1.2, 0), ("Bench", -3.4, 0.9, 4)] if k % 2 == 0 else [("HayStack", -0.8, -1.0, 90), ("OakBarrel", 2.7, 0.9, 0), ("PicnicTable", 2.9, -2.6, -14)]
        for m, lx, lz, turn in row:
            x, z = spot(mid, lx + rng.uniform(-0.3, 0.3), lz + rng.uniform(-0.3, 0.3))
            if any(math.hypot(u - x, v - z) < 2.2 for u, v in stands) or any(math.hypot(p["x"] - x, p["z"] - z) < 2.4 and p["m"] != "FairTent" for p in props):
                continue
            ys = [ground(x + q, z + w) for q in (-0.8, 0.8) for w in (-0.8, 0.8)]
            s = 0.62 if m == "HayStack" else 1.0
            new.append({"m": m, "x": round(x, 3), "y": round(min(ys), 3), "z": round(z, 3), "r": round((a["r"] + turn + rng.uniform(-5, 5)) % 360, 1), "s": [s, s, s], "col": 1, "c": -1})
props += new
cells = 0
for n_, (name, reach) in enumerate(PLACES.items()):
    c = places[name]
    near = [p for p in props if math.hypot(p["x"] - c["x"], p["z"] - c["z"]) < reach]
    fences = [(spot(p, -1.25, 0), spot(p, 1.25, 0)) for p in near if p["m"] in ("FenceRail", "ArenaBoard", "TrackRail", "PicketFence")]
    solid = [(p["x"], p["z"]) for p in near if p["m"] in ("FairTent", "Grandstand", "HomesteadShed", "ChuckWagon", "CampTent", "MountainHut")]
    spots = []
    for p in near:
        if p["m"] in NODES:
            out, wide, much = NODES[p["m"]]
            spots.append((spot(p, 0, out), wide * (0.5 * (p["s"][0] + 1)), much))
    rng, nrng = random.Random(4000 + n_), np.random.default_rng(4000 + n_)
    free = lambda a, b: not any(crosses(a, b, *f) for f in fences) and not any(
        np.hypot(*(np.array(a) + (np.array(b) - a) * np.clip(np.dot(np.array(s) - a, np.array(b) - a) / max(np.dot(np.array(b) - a, np.array(b) - a), 1e-6), 0, 1) - s)) < 3.0 for s in solid)
    # the shortest set of open walks that joins the spots (Kruskal), up to 45 m each
    pairs = sorted((math.hypot(a[0][0] - b[0][0], a[0][1] - b[0][1]), i, j) for i, a in enumerate(spots) for j, b in enumerate(spots) if i < j)
    group, lines = list(range(len(spots))), []
    def root(i):
        while group[i] != i:
            i = group[i]
        return i
    for L, i, j in pairs:
        if 2.5 < L < 45 and root(i) != root(j) and free(spots[i][0], spots[j][0]):
            group[root(i)] = root(j)
            lines.append((bent(spots[i][0], spots[j][0], rng, 0.07), 1.15, 0.64))
        elif L <= 2.5:
            group[root(i)] = root(j)
    for g in {root(i) for i in range(len(spots))}:                                           # each group's own way to the lane
        best = min(((*to_lane(*spots[i][0]), spots[i][0]) for i in range(len(spots)) if root(i) == g), key=lambda q: q[0])
        if 3 < best[0] < 60 and free(best[2], best[1]):
            lines.append((bent(best[2], best[1], rng, 0.08), 1.3, 0.72))
    pts = [q for l in lines for q in l[0]] + [s[0] for s in spots]
    x0, x1, z0, z1 = min(q[0] for q in pts) - 14, max(q[0] for q in pts) + 14, min(q[1] for q in pts) - 14, max(q[1] for q in pts) + 14
    i0, i1, j0, j1 = int((z0 + HALF) / D), int((z1 + HALF) / D) + 1, int((x0 + HALF) / D), int((x1 + HALF) / D) + 1
    I, J = np.mgrid[i0:i1, j0:j1]
    X, Z = -HALF + (J + 0.5) * D, -HALF + (I + 0.5) * D
    g = nrng.random((X.shape[0] // 2 + 3, X.shape[1] // 2 + 3))
    noise = np.kron(g, np.ones((2, 2)))[:X.shape[0], :X.shape[1]]
    for _ in range(3):
        noise = (noise + np.roll(noise, 1, 0) + np.roll(noise, -1, 0) + np.roll(noise, 1, 1) + np.roll(noise, -1, 1)) / 5
    noise = (noise - noise.min()) / (noise.max() - noise.min() + 1e-9)
    want = np.zeros(X.shape)
    for line, half, much in lines:
        line = np.array(line)
        d = np.min(np.hypot(X[..., None] - line[:, 0], Z[..., None] - line[:, 1]), -1)
        want = np.maximum(want, much * np.clip(1.25 - d / (half + 1.5 * (0.4 + noise)), 0, 1))
    for (px, pz), rad, much in spots:
        want = np.maximum(want, much * np.clip(1.5 * (1 - np.hypot(X - px, Z - pz) / (rad * (0.75 + 0.6 * noise))), 0, 1))
    want *= 0.72 + 0.38 * noise
    cur = splat[i0:i1, j0:j1].astype(np.float64) / 255
    green = cur[..., GRASS] + cur[..., MEADOW]
    add = np.minimum(np.clip(want - cur[..., PATH], 0, 1), green)
    add[add < 0.02] = 0
    k = np.where(green > 1e-6, (green - add) / np.maximum(green, 1e-6), 1)
    cur[..., GRASS] *= k
    cur[..., MEADOW] *= k
    cur[..., PATH] += add
    on = add > 0
    cells += int(on.sum())
    out = np.floor(cur / np.maximum(cur.sum(-1, keepdims=True), 1e-6) * 255 + 1e-6)
    out[..., PATH] += 255 - out.sum(-1)
    splat[i0:i1, j0:j1][on] = np.clip(out, 0, 255).astype(np.uint8)[on]
    print("  %s: %d spots, %d walks" % (name, len(spots), len(lines)))
if new:
    json.dump(data, open(at("props.json"), "w", encoding="utf-8"))
if cells:
    assert splat.astype(int).sum(-1).min() > 60
    open(at("splat.bin"), "wb").write(zlib.compress(np.ascontiguousarray(splat).tobytes(), 9))
print("worn grounds: %d cells worn, %d seats and tables at the fairground" % (cells, len(new)))
