"""Red Bluffs up close (B2578): over the walls of bedded rock the buttes ended in a smooth red cap, and the walls stood straight out of a
swept lawn. Now broken slabs of the same rock climb from the top of every wall to the rim, fallen blocks lie against its foot, thinning
out over some 20 m, and bunch grass, yucca and sagebrush stand in loose drifts on the flat in front. Clear of the trail, the sign, the
bench and the rail. Changes props.json and trees.bin once (flag "redbluffs"): python3 -I red_bluffs.py <Assets/World/Data>"""
import json, math, os, sys, zlib
import numpy as np

at = lambda name: os.path.join(sys.argv[1], name)
data = json.load(open(at("props.json"), encoding="utf-8"))
if data.get("redbluffs"):
    print("red bluffs: already dressed")
    sys.exit()
D = 9000.0 / 3840
H = (np.cumsum(np.frombuffer(zlib.decompress(open(at("height.bin"), "rb").read()), "<u2").reshape(3841, 3841).astype(np.int64), axis=1) & 0xFFFF) / 65535.0 * 700.0 - 60.0
T = np.frombuffer(zlib.decompress(open(at("trees.bin"), "rb").read()), "<f4").reshape(-1, 5)
props, rng = data["props"], np.random.default_rng(2575)
X0, X1, Z0, Z1 = -4320.0, -3100.0, -2340.0, -2100.0
VIEW = (-3684.0, -2136.0)                                                            # where the place is seen from: nothing in the eye's way


def ground(x, z):
    fi, fj = (z + 4500) / D, (x + 4500) / D
    i, j = int(fi), int(fj)
    a, b = fi - i, fj - j
    return float(H[i, j] * (1 - a) * (1 - b) + H[i, j + 1] * (1 - a) * b + H[i + 1, j] * a * (1 - b) + H[i + 1, j + 1] * a * b)


def steep(x, z, r=2.0):
    return max(abs(ground(x + r, z) - ground(x - r, z)), abs(ground(x, z + r) - ground(x, z - r))) / (2 * r)


segs = []
for rd in data["roads"]:
    f = rd["flat"]
    segs += [q for q in zip(f[0::2], f[1::2], f[2::2], f[3::2]) if min(q[0], q[2]) < X1 and max(q[0], q[2]) > X0 and min(q[1], q[3]) < Z1 + 40 and max(q[1], q[3]) > Z0 - 20]
segs = np.array(segs)


def off_road(x, z):
    d = segs[:, 2:] - segs[:, :2]
    t = np.clip(((x - segs[:, 0]) * d[:, 0] + (z - segs[:, 1]) * d[:, 1]) / np.maximum((d ** 2).sum(1), 1e-6), 0, 1)
    return float(np.hypot(x - segs[:, 0] - t * d[:, 0], z - segs[:, 1] - t * d[:, 1]).min())


taken = [(p["x"], p["z"]) for p in props if X0 < p["x"] < X1 and Z0 < p["z"] < Z1 and p["m"] not in ("CanyonWall", "BluffLedge")]
new, brush = [], []
things = [(p["x"], p["z"]) for p in props if X0 < p["x"] < X1 and Z0 < p["z"] < Z1 + 30 and p["m"] in ("Bench", "LogBench", "HitchRail", "FarmSign", "Signpost", "Cairn", "SignBoard")]


def put(m, x, z, r, s, col, dy):
    new.append({"m": m, "x": round(x, 3), "y": round(ground(x, z) + dy, 3), "z": round(z, 3), "r": round(r % 360, 2), "s": [round(v, 3) for v in s], "col": col, "c": -1})


walls = [p for p in props if p["m"] == "CanyonWall" and X0 < p["x"] < X1 and Z0 < p["z"] < Z1]
for w in walls:
    t, s = math.radians(w["r"]), w["s"][0]
    side, out = (math.cos(t), -math.sin(t)), (math.sin(t), math.cos(t))              # along the wall, and away from the butte
    top = w["y"] + 11.5 * s
    for u in np.arange(-11.0, 11.1, 6.0) * s:                                        # the caprock: from the wall's top up to the rim
        u = u + rng.uniform(-1.2, 1.2)
        last = None
        for q in np.arange(-2.0, -17.0, -0.8):
            x, z = w["x"] + side[0] * u + out[0] * q, w["z"] + side[1] * u + out[1] * q
            y = ground(x, z)
            if y < top - 1.5 or steep(x, z, 1.6) < 0.42 or (last is not None and y - last < 2.8):
                continue
            last, big = y, rng.uniform(2.2, 3.1)
            put("RedCap", x, z, w["r"] + rng.choice((0, 180)) + rng.uniform(-16, 16), (big * 1.15, big * rng.uniform(0.75, 1.0), big), 0, -0.55 * big)
    for _ in range(11):                                                              # fallen rock at the foot
        u, q = rng.uniform(-13, 13) * s, 6.5 * s + rng.exponential(5.0)
        x, z = w["x"] + side[0] * u + out[0] * q, w["z"] + side[1] * u + out[1] * q
        big = float(np.clip(rng.lognormal(-0.35, 0.45), 0.35, 1.9)) * (1.0 if q < 14 * s else 0.6)
        if steep(x, z) > 0.45 or off_road(x, z) < 4.5 + big * 2 or any(math.hypot(x - a, z - b) < 1.2 + 1.6 * big for a, b in taken) or math.hypot(x - VIEW[0], z - VIEW[1]) < 12:
            continue
        taken.append((x, z))
        put("RedBoulders" if rng.random() < 0.6 else "RedSlab", x, z, rng.uniform(0, 360), (big, big * rng.uniform(0.8, 1.1), big), 1 if big > 0.7 else 0, -0.16 * big)
grass = 0
far = list(zip(rng.uniform(X0, X1, 420), rng.uniform(Z0, Z1, 420)))
close = [(VIEW[0] + rng.uniform(-45, 75), VIEW[1] - rng.uniform(4, 78)) for _ in range(120)]
for cx, cz, by in [(*c, 0) for c in far] + [(*c, 1) for c in close]:                                                           # drifts of plants on the flats, both sides, and more by the trail's end
    near = min(math.hypot(cx - w["x"], cz - w["z"]) for w in walls)
    if not by and (near > 95 or rng.random() > 1.1 - near / 130):
        continue
    for _ in range(int(rng.integers(4, 11))):
        x, z, k = cx + rng.normal(0, 5.5), cz + rng.normal(0, 5.5), rng.random() * (0.8 if by else 1.0)
        if steep(x, z) > 0.35 or off_road(x, z) < 3.2 or any(math.hypot(x - a, z - b) < 1.3 for a, b in taken) or math.hypot(x - VIEW[0], z - VIEW[1]) < 7 \
                or any(math.hypot(x - a, z - b) < 2.8 for a, b in things):
            continue
        taken.append((x, z))
        if k < 0.62:
            put("CanyonGrass", x, z, rng.uniform(0, 360), [float(rng.uniform(0.45, 1.15) if by else rng.uniform(0.8, 1.35))] * 3, 0, -0.03)
            grass += 1
        elif k < 0.70:
            put("Yucca", x, z, rng.uniform(0, 360), [float(rng.uniform(0.55, 0.95))] * 3, 0, -0.05)
        else:
            brush.append((x, z, float(rng.integers(0, 3)), float(rng.uniform(0.07, 0.13)), rng.uniform(0, 360)))
data["props"] = props + new
data["redbluffs"] = 1
json.dump(data, open(at("props.json"), "w", encoding="utf-8"))
T = np.concatenate([T, np.array(brush, "<f4").reshape(-1, 5)])
open(at("trees.bin"), "wb").write(zlib.compress(T.astype("<f4").tobytes(), 9))
print("red bluffs: %d walls, %d rocks, %d clumps of grass, %d plants in all, %d sagebrush" % (len(walls), sum(p["m"].startswith("Red") for p in new), grass, sum(not p["m"].startswith("Red") for p in new), len(brush)))
