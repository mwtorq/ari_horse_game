"""Front lawns along the small towns' streets (B1984): the gravel ran from wall to wall, so each street was one bare yard. In front of
and beside every home it turns to grass with a ragged edge; the walk from the street to the steps stays worn, the roads and lanes
keep their width, and low shrubs stand along the porch. Done once ("frontlawns" in props.json), after homestead_yards.py and before
lane_edges.py: python3 -I front_lawns.py <Assets/World/Data>"""
import json, math, os, random, re, sys, zlib
import numpy as np

at = lambda name: os.path.join(sys.argv[1], name)
data = json.load(open(at("props.json"), encoding="utf-8"))
props = data["props"]
if data.get("frontlawns"):
    print("front lawns: already there")
    sys.exit()
splat = np.frombuffer(zlib.decompress(open(at("splat.bin"), "rb").read()), np.uint8).reshape(3840, 3840, 10).copy()
H = (np.cumsum(np.frombuffer(zlib.decompress(open(at("height.bin"), "rb").read()), "<u2").reshape(3841, 3841).astype(np.int64), axis=1) & 0xFFFF) / 65535.0 * 700.0 - 60.0
D = 9000.0 / 3840
GRASS, MEADOW, PATH = 0, 1, 2
ROOM = {"FlowerPot": 0.35, "Mailbox": 0.35, "PicketFence": 0.8, "StreetLamp": 0.6, "HitchRail": 1.9, "Bench": 1.2, "WaterTrough": 1.4}


def ground(x, z):
    fx, fz = (x + 4500) / D, (z + 4500) / D
    i, j = int(fz), int(fx)
    u, v = fx - j, fz - i
    return float((H[i, j] * (1 - u) + H[i, j + 1] * u) * (1 - v) + (H[i + 1, j] * (1 - u) + H[i + 1, j + 1] * u) * v)


lanes = [np.array(rd["flat"], float).reshape(-1, 2) for key in ("roads", "lanes") for rd in data.get(key) or [] if len(rd.get("flat", [])) >= 4]
A, B = np.concatenate([l[:-1] for l in lanes]), np.concatenate([l[1:] for l in lanes])
along = np.maximum(((B - A) ** 2).sum(1), 1e-6)
towns = [q for q in json.load(open(at("world.json"), encoding="utf-8"))["placeList"] if q["name"].startswith("town")]
homes = [p for p in props if re.fullmatch(r"House\d", p["m"]) and any(math.hypot(q["x"] - p["x"], q["z"] - p["z"]) < 110 for q in towns)]
shops = [p for p in props if p["m"].startswith("Shop_") and "Sign" not in p["m"]]
stands = [(q["x"], q["z"]) for key in ("people", "markers", "portals") for q in data.get(key) or [] if isinstance(q, dict) and "x" in q and "z" in q]
rng = np.random.default_rng(1988)
new, cells = [], 0
for h in homes:
    a = math.radians(h["r"])
    c, s = math.cos(a), math.sin(a)
    i, j = int((h["z"] + 4500) / D), int((h["x"] + 4500) / D)
    I, J = np.mgrid[i - 6:i + 7, j - 6:j + 7]
    X, Z = -4500 + (J + 0.5) * D, -4500 + (I + 0.5) * D
    dx, dz = X - h["x"], Z - h["z"]
    lx, lz = dx * c - dz * s, dx * s + dz * c                                       # the house's own space: x right, z out of its door
    t = np.clip(((X[..., None] - A[:, 0]) * (B - A)[:, 0] + (Z[..., None] - A[:, 1]) * (B - A)[:, 1]) / along, 0, 1)
    road = np.min(np.hypot(X[..., None] - A[:, 0] - t * (B - A)[:, 0], Z[..., None] - A[:, 1] - t * (B - A)[:, 1]), -1)
    ragged = rng.uniform(-0.8, 0.8, X.shape)
    want = np.clip((9.9 + ragged - lz) / 1.6, 0, 1) * np.clip((lz + 7.5) / 1.5, 0, 1) * np.clip((8.2 + ragged - abs(lx)) / 1.5, 0, 1)
    want *= np.where((abs(lx) < 1.3) & (lz > 5), 0.25, 1.0) * np.clip((road - 3.2) / 1.2, 0, 1) * rng.uniform(0.72, 0.95, X.shape)
    for q in shops:                                                                # a shop's own front stays gravel: people and horses wait there
        if math.hypot(q["x"] - h["x"], q["z"] - h["z"]) < 30:
            want *= np.clip((np.hypot(X - q["x"], Z - q["z"]) - 7.5) / 2, 0, 1)
    part = splat[i - 6:i + 7, j - 6:j + 7]
    cur = part.astype(np.float64)
    add = cur[..., PATH] * want
    on = add > 12
    cells += int(on.sum())
    cur[..., PATH] -= add
    cur[..., GRASS] += add * 0.72
    cur[..., MEADOW] += add * 0.28
    out = np.clip(np.round(cur), 0, 255)
    out[..., GRASS] = np.clip(out[..., GRASS] + 255 - out.sum(-1), 0, 255)
    assert not on.any() or (out[on].sum(-1).min() > 250 and out[on].sum(-1).max() < 257)
    part[on] = out.astype(np.uint8)[on]

    near = [p for p in props if p is not h and math.hypot(p["x"] - h["x"], p["z"] - h["z"]) < 22]
    for bx in (-4.6, -3.5, -2.4, 2.4, 3.5, 4.6):
        if rng.uniform() < 0.3:
            continue
        px, pz = bx + rng.uniform(-0.2, 0.2), 7.35 + rng.uniform(-0.08, 0.12)
        x, z = h["x"] + px * c + pz * s, h["z"] - px * s + pz * c
        if any(math.hypot(p["x"] - x, p["z"] - z) < 0.45 + (6.5 if re.match(r"House|Shop_", p["m"]) else ROOM.get(p["m"], 1.6)) for p in near) or any(math.hypot(m - x, n - z) < 1.3 for m, n in stands):
            continue
        k = round(float(rng.uniform(0.42, 0.62)), 2)
        new.append({"m": "YardShrubA" if rng.uniform() < 0.4 else "YardShrubB", "x": round(x, 2), "y": round(ground(x, z) - 0.03, 2), "z": round(z, 2),
                    "r": round(float(rng.uniform(0, 360)), 1), "s": [k] * 3, "col": 0, "c": -1})
props += new
data["frontlawns"] = 1
json.dump(data, open(at("props.json"), "w", encoding="utf-8"))
open(at("splat.bin"), "wb").write(zlib.compress(splat.tobytes(), 9))
print("front lawns: %d homes, %d cells, %d shrubs" % (len(homes), cells, len(new)))
