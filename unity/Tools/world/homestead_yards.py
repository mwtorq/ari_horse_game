"""Lived-in yards at the country homesteads and the six big farms (B1984): each house and its shed stood on one even lawn, as if nobody had ever
walked from one to the other. This wears paths into the grass from the porch to the lane, to the shed and around to the back
door side, tramples the ground in front of the shed and the porch, and sets shrubs along the walls, a clothesline behind
every other house and a few shade trees at its back.

Everything new stands beside or behind the house: the front stays clear for the hitching rail and the stall
(WorldTown.Lodging.cs finds their spot around whatever stands in props.json, but does not see trees).
Run at the end of make_world.py, before lane_edges.py. The planting is done once; the paint is the same each time:
python3 -I homestead_yards.py <Assets/World/Data>
"""
import json, math, os, random, re, sys, zlib
import numpy as np

OUT = sys.argv[1]
at = lambda name: os.path.join(OUT, name)
LAYERS, GRASS, MEADOW, PATH, FOREST = 10, 0, 1, 2, 4
data = json.load(open(at("props.json"), encoding="utf-8"))
props = data["props"]
HALF = float(data.get("half", 4500))
raw = zlib.decompress(open(at("splat.bin"), "rb").read())
S = int(round((len(raw) / LAYERS) ** 0.5))
splat = np.frombuffer(raw, np.uint8).reshape(S, S, LAYERS).copy()
D = 2 * HALF / S
T = np.frombuffer(zlib.decompress(open(at("trees.bin"), "rb").read()), "<f4").reshape(-1, 5)
hraw = zlib.decompress(open(at("height.bin"), "rb").read())
H = (np.cumsum(np.frombuffer(hraw, "<u2").reshape(3841, 3841).astype(np.int64), axis=1) & 0xFFFF) / 65535.0 * 700.0 - 60.0
HD = 9000.0 / 3840


def ground(x, z):
    fx, fz = (x + 4500) / HD, (z + 4500) / HD
    i, j = int(fz), int(fx)
    u, v = fx - j, fz - i
    return float((H[i, j] * (1 - u) + H[i, j + 1] * u) * (1 - v) + (H[i + 1, j] * (1 - u) + H[i + 1, j + 1] * u) * v)


def spread(shape, rng, cell=2, turns=3):
    """Soft noise 0..1."""
    g = rng.random((shape[0] // cell + 3, shape[1] // cell + 3))
    n = np.kron(g, np.ones((cell, cell)))[:shape[0], :shape[1]]
    for _ in range(turns):
        n = (n + np.roll(n, 1, 0) + np.roll(n, -1, 0) + np.roll(n, 1, 1) + np.roll(n, -1, 1)) / 5
    return (n - n.min()) / (n.max() - n.min() + 1e-9)


def bent(a, b, rng, sway):
    """A walked line from a to b: nobody walks dead straight."""
    a, b = np.array(a, float), np.array(b, float)
    L = np.hypot(*(b - a))
    side = np.array([-(b - a)[1], (b - a)[0]]) / max(L, 1e-6)
    k = rng.uniform(-sway, sway) * L
    return [a + (b - a) * t + side * k * math.sin(math.pi * t) + side * 0.25 * math.sin(t * L * 0.9) for t in np.linspace(0, 1, max(3, int(L / 1.2)))]


lanes = [np.array(rd["flat"], float).reshape(-1, 2) for key in ("roads", "lanes") for rd in data.get(key) or [] if len(rd.get("flat", [])) >= 4]
A, B = np.concatenate([l[:-1] for l in lanes]), np.concatenate([l[1:] for l in lanes])
along = np.maximum(((B - A) ** 2).sum(1), 1e-6)


def to_lane(x, z):
    """How far the nearest road or lane is, and its nearest point."""
    t = np.clip(((np.array((x, z)) - A) * (B - A)).sum(1) / along, 0, 1)
    q = A + (B - A) * t[:, None]
    d = np.hypot(q[:, 0] - x, q[:, 1] - z)
    k = int(d.argmin())
    return float(d[k]), tuple(q[k])


def spot(p, x, z):
    """A point in a model's own space (x right, z out of its front), in the world."""
    a = math.radians(p["r"])
    return p["x"] + x * math.cos(a) + z * math.sin(a), p["z"] - x * math.sin(a) + z * math.cos(a)


houses = [p for p in props if re.fullmatch(r"House\d|ranch:House", p["m"])]
sheds = [p for p in props if p["m"] in ("HomesteadShed", "ranch:Barn")]
# in the house's own space (x right, z out of the front door): the foot of its steps, its corners, where people turn to the back,
# the shrubs' places along its walls; and how far out the shed's or barn's open front is, and how much room it takes
HOME = {"porch": (0.0, 7.6), "corners": ((6.3, 6.6), (-6.3, 6.6)), "backs": ((6.4, -4.0), (-6.4, -4.0)), "front": 4.2, "room": 5.5, "wear": 4.6,
        "beds": ((5.35, 3.4), (5.35, -2.9), (5.4, -0.2), (-5.35, 3.4), (-5.35, -2.9), (-5.4, -0.2), (-3.4, -5.85), (-1.1, -5.85), (1.3, -5.9), (3.5, -5.85))}
FARM = {"porch": (0.0, 8.4), "corners": ((-7.9, 1.6), (6.6, 7.4)), "backs": ((-7.9, -3.5), (11.2, 1.5)), "front": 11.0, "room": 14.0, "wear": 7.0,
        "beds": ((-6.05, -3.1), (-6.05, -1.2), (-4.2, -4.55), (-2.2, -4.55), (-0.2, -4.6), (1.6, -4.55), (4.9, -4.5), (6.7, -3.75), (8.3, -3.75), (9.65, -1.6),
                 (6.7, 2.95), (-3.9, 6.9), (-2.5, 6.85), (2.5, 6.85), (3.9, 6.9))}
stands = [(q["x"], q["z"]) for key in ("people", "markers") for q in data.get(key) or []]
new, trees, cells, yards = [], [], 0, 0
for n_, h in enumerate(houses):
    K = FARM if h["m"] == "ranch:House" else HOME
    shed = min(sheds, key=lambda s: math.hypot(s["x"] - h["x"], s["z"] - h["z"]))
    K = dict(K, **{k: (FARM if shed["m"] == "ranch:Barn" else HOME)[k] for k in ("front", "room", "wear")})
    if math.hypot(shed["x"] - h["x"], shed["z"] - h["z"]) > (70 if shed["m"] == "ranch:Barn" else 45):
        continue
    i, j = int((h["z"] + HALF) / D), int((h["x"] + HALF) / D)
    if splat[i - 4:i + 5, j - 4:j + 5, [GRASS, MEADOW, PATH]].sum(-1).mean() < 130:            # snow, sand or woodland floor: not a lawn
        continue
    yards += 1
    rng = random.Random(int(h["x"] * 7 + h["z"] * 13))
    porch = spot(h, *K["porch"])
    # the nearest point of a road or lane, and the worn lines that join things up
    best = to_lane(*porch)
    lines = []
    if 3 < best[0] < 70:
        lines.append((bent(porch, best[1], rng, 0.10), 1.35, 0.80))
    front = spot(shed, 0.0, K["front"])                                                          # the shed's open side
    corner = min((spot(h, *q) for q in K["corners"]), key=lambda q: math.hypot(q[0] - front[0], q[1] - front[1]))
    back = min((spot(h, *q) for q in K["backs"]), key=lambda q: math.hypot(q[0] - front[0], q[1] - front[1]))
    behind = math.hypot(front[0] - back[0], front[1] - back[1]) < math.hypot(front[0] - corner[0], front[1] - corner[1])
    lines.append((bent(porch, corner, rng, 0.05), 1.0, 0.66))
    if behind:
        lines.append((bent(corner, back, rng, 0.04), 1.0, 0.62))
    lines.append((bent(back if behind else corner, front, rng, 0.10), 1.15, 0.70))
    x0, x1 = min(q[0] for l in lines for q in l[0]) - 12, max(q[0] for l in lines for q in l[0]) + 12
    z0, z1 = min(q[1] for l in lines for q in l[0]) - 12, max(q[1] for l in lines for q in l[0]) + 12
    i0, i1, j0, j1 = int((z0 + HALF) / D), int((z1 + HALF) / D) + 1, int((x0 + HALF) / D), int((x1 + HALF) / D) + 1
    I, J = np.mgrid[i0:i1, j0:j1]
    X, Z = -HALF + (J + 0.5) * D, -HALF + (I + 0.5) * D
    nrng = np.random.default_rng(1984 + n_)
    noise = spread(X.shape, nrng)
    want = np.zeros(X.shape)
    for pts, half, much in lines:
        pts = np.array(pts)
        d = np.min(np.hypot(X[..., None] - pts[:, 0], Z[..., None] - pts[:, 1]), -1)
        want = np.maximum(want, much * np.clip(1.25 - d / (half + 1.3 * (0.4 + noise)), 0, 1))
    for (px, pz), rad, much in ((porch, 3.2, 0.66), (front, K["wear"], 0.78)):
        d = np.hypot(X - px, Z - pz)
        want = np.maximum(want, much * np.clip(1.5 * (1 - d / (rad * (0.75 + 0.6 * noise))), 0, 1))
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
    part = splat[i0:i1, j0:j1]
    part[on] = np.clip(out, 0, 255).astype(np.uint8)[on]

    # planting, once
    if any(p["m"].startswith("YardShrub") and math.hypot(p["x"] - h["x"], p["z"] - h["z"]) < 14 for p in props):
        continue
    near = [p for p in props if math.hypot(p["x"] - h["x"], p["z"] - h["z"]) < 45 and p is not h]
    worn = np.array([q for l in lines for q in l[0]])
    put = []
    def free(x, z, r, wear=0.0):
        return (all(math.hypot(p["x"] - x, p["z"] - z) > r + (K["room"] if p is shed else 1.0 if p["m"] in ("Barrel", "FarmSign", "FenceRail") else 3.0) for p in near)
                and all(math.hypot(a - x, b - z) > r + 1.0 for a, b in stands) and all(math.hypot(a - x, b - z) > r + c for a, b, c in put)
                and np.hypot(worn[:, 0] - x, worn[:, 1] - z).min() > r * 0.6 + wear)
    for lx, lz in K["beds"]:
        if rng.random() < 0.22:
            continue                                                                      # a planted bed has gaps
        x, z = spot(h, lx + rng.uniform(-0.1, 0.1), lz + rng.uniform(-0.25, 0.25))
        if not free(x, z, 0.55):
            continue
        s = round(rng.uniform(0.78, 1.08), 3)
        new.append({"m": rng.choice(("YardShrubA", "YardShrubB", "YardShrubB")), "x": round(x, 3), "y": round(ground(x, z) - 0.03, 3), "z": round(z, 3),
                    "r": round(rng.uniform(0, 360), 1), "s": [s, s, s], "col": 1, "c": -1})
        put.append((x, z, 0.5))
    if yards % 2:
        for lx in (-2.0, 3.0, -6.0, 6.5):
            x, z = spot(h, lx, -10.5)
            ys = [ground(*spot(h, lx + q, -10.5)) for q in (-2.5, 0, 2.5)]
            if free(x, z, 3.2, 0.8) and max(ys) - min(ys) < 0.25:
                new.append({"m": "Clothesline", "x": round(x, 3), "y": round(min(ys), 3), "z": round(z, 3), "r": round(h["r"], 1), "s": [1.0, 1.0, 1.0], "col": 1, "c": -1})
                put.append((x, z, 3.4))
                break
    got = 0
    for _ in range(60):
        if got >= 3:
            break
        x, z = spot(h, rng.uniform(-15, 15), -rng.uniform(11.5, 21))
        if free(x, z, 3.0, 1.5) and (np.hypot(T[:, 0] - x, T[:, 1] - z) > 6.0).all() and to_lane(x, z)[0] > 7:
            trees.append((x, z, rng.choice((0, 1, 2, 2)), rng.uniform(0.6, 1.0), rng.uniform(0, 360)))
            put.append((x, z, 5.0))
            got += 1
# the homes along the small towns' streets: shrubs at their walls and, behind some, a clothesline
BIG = re.compile(r"(House|Shop_|WinterHouse|DesertHouse)")
TIGHT = {"FlowerPot": 0.3, "Mailbox": 0.3, "PicketFence": 1.1, "GardenBed": 1.3, "GardenBedRoots": 1.3, "GardenBedGreens": 1.3, "StreetLamp": 0.5, "Barrel": 0.5, "FenceRail": 1.3}
towns = [q for q in json.load(open(at("world.json"), encoding="utf-8"))["placeList"] if q["name"].startswith("town")]
homes = 0
for h in houses:
    if h["m"] == "ranch:House" or not any(math.hypot(q["x"] - h["x"], q["z"] - h["z"]) < 110 for q in towns):
        continue
    if any(p["m"].startswith("YardShrub") and math.hypot(p["x"] - h["x"], p["z"] - h["z"]) < 7.5 for p in props + new):
        continue
    homes += 1
    rng = random.Random(int(h["x"] * 11 + h["z"] * 17))
    near = [p for p in props if math.hypot(p["x"] - h["x"], p["z"] - h["z"]) < 40 and p is not h]
    put = []
    def clear(x, z, r):
        return (all(math.hypot(p["x"] - x, p["z"] - z) > r + (7.6 if BIG.match(p["m"]) else TIGHT.get(p["m"], 2.4)) for p in near)
                and all(math.hypot(a - x, b - z) > r + 1.0 for a, b in stands) and all(math.hypot(a - x, b - z) > r + c for a, b, c in put)
                and splat[int((z + HALF) / D), int((x + HALF) / D), PATH] < 225)
    for lx, lz in HOME["beds"]:
        if rng.random() < 0.3:
            continue
        x, z = spot(h, lx + rng.uniform(-0.1, 0.1), lz + rng.uniform(-0.25, 0.25))
        if clear(x, z, 0.5):
            k = round(rng.uniform(0.72, 1.02), 3)
            new.append({"m": rng.choice(("YardShrubA", "YardShrubB", "YardShrubB")), "x": round(x, 3), "y": round(ground(x, z) - 0.03, 3), "z": round(z, 3),
                        "r": round(rng.uniform(0, 360), 1), "s": [k, k, k], "col": 1, "c": -1})
            put.append((x, z, 0.5))
    if homes % 3 == 0:
        for lx, lz in ((-2.0, -9.5), (2.5, -9.5), (0.0, -11.5), (-3.0, -13.5), (3.0, -13.5)):
            x, z = spot(h, lx, lz)
            ys = [ground(*spot(h, lx + q, lz)) for q in (-2.5, 0, 2.5)]
            if clear(x, z, 2.7) and max(ys) - min(ys) < 0.25:
                new.append({"m": "Clothesline", "x": round(x, 3), "y": round(min(ys), 3), "z": round(z, 3), "r": round(h["r"], 1), "s": [1.0, 1.0, 1.0], "col": 1, "c": -1})
                break
print("town homes planted: %d" % homes)
if new:
    props += new
    json.dump(data, open(at("props.json"), "w", encoding="utf-8"))
if trees:
    open(at("trees.bin"), "wb").write(zlib.compress(np.concatenate([T, np.array(trees, np.float32)]).astype("<f4").tobytes(), 9))
if cells:
    assert splat.astype(int).sum(-1).min() > 60
    open(at("splat.bin"), "wb").write(zlib.compress(np.ascontiguousarray(splat).tobytes(), 9))
print("homestead yards: %d yards, %d cells worn, %d shrubs and lines, %d trees" % (yards, cells, len(new), len(trees)))
