"""The open sides of the small towns' homes (B1984): a rider comes into every town between two bare house walls. Each wall that
nothing stands before gets either a creeper on a lattice with a flower border and a bench, or a kitchen garden; a rain barrel
stands at its back corner and a young tree beyond it. The snow village gets stacked firewood. Roads, walks and everything placed
stay clear. Rows have "c": -30, which a second run finds. Changes props.json and trees.bin:
python3 -I town_sides.py <Assets/World/Data>"""
import json, math, os, re, sys, zlib
import numpy as np

at = lambda name: os.path.join(sys.argv[1], name)
data = json.load(open(at("props.json"), encoding="utf-8"))
props = data["props"]
if any(p.get("c") == -30 for p in props):
    print("town sides: already there")
    sys.exit()
D = 9000.0 / 3840
S = np.frombuffer(zlib.decompress(open(at("splat.bin"), "rb").read()), np.uint8).reshape(3840, 3840, 10)
h = (np.cumsum(np.frombuffer(zlib.decompress(open(at("height.bin"), "rb").read()), "<u2").reshape(3841, 3841).astype(np.int64), axis=1) & 0xFFFF) / 65535.0 * 700.0 - 60.0
T = np.frombuffer(zlib.decompress(open(at("trees.bin"), "rb").read()), "<f4").reshape(-1, 5)


def H(x, z):
    fx, fz = (x + 4500) / D, (z + 4500) / D
    j, i = int(fx), int(fz)
    a, b = fx - j, fz - i
    return float((h[i, j] * (1 - a) + h[i, j + 1] * a) * (1 - b) + (h[i + 1, j] * (1 - a) + h[i + 1, j + 1] * a) * b)


towns = [q for q in json.load(open(at("world.json"), encoding="utf-8"))["placeList"] if q["name"].startswith("town") or q["name"] == "village_winter"]
homes = [p for p in props if re.fullmatch(r"(House|WinterHouse)\d", p["m"]) and any(math.hypot(q["x"] - p["x"], q["z"] - p["z"]) < 110 for q in towns)]
lanes = [np.array(rd["flat"], float).reshape(-1, 2) for key in ("roads", "lanes") for rd in data.get(key) or [] if len(rd.get("flat", [])) >= 4]
A, B = np.concatenate([l[:-1] for l in lanes]), np.concatenate([l[1:] for l in lanes])
along = np.maximum(((B - A) ** 2).sum(1), 1e-6)
stands = [(q["x"], q["z"]) for key in ("people", "markers", "portals", "shops", "inns") for q in data.get(key) or [] if isinstance(q, dict) and "x" in q and "z" in q]
BIG = re.compile(r"House\d|WinterHouse|Shop_|HomesteadShed|ranch:|Barn|Grandstand|Windmill|RailTrack|Boxcar|Fountain|Clock|Church|Hotel|SnowShed")
LOW = ("YardShrubA", "YardShrubB", "FernPatch")
SIZE = {"GableTrellis": (2.3, 0.9), "Bench": (0.95, 0.5), "GardenBed": (1.35, 0.7), "GardenBedGreens": (1.35, 0.7), "GardenBedRoots": (1.35, 0.7), "OakBarrel": (0.45, 0.45), "SnowWoodpile": (2.9, 1.1)}
rng = np.random.default_rng(3030)
new, gone, trees, sides = [], set(), [], 0


def road(x, z):
    t = np.clip(((x - A[:, 0]) * (B - A)[:, 0] + (z - A[:, 1]) * (B - A)[:, 1]) / along, 0, 1)
    return float(np.hypot(x - A[:, 0] - t * (B - A)[:, 0], z - A[:, 1] - t * (B - A)[:, 1]).min())


for n, o in enumerate(homes):
    a = math.radians(o["r"])
    c, s = math.cos(a), math.sin(a)
    near = [p for p in props if p is not o and abs(p["x"] - o["x"]) < 40 and abs(p["z"] - o["z"]) < 40]
    where = lambda p: ((p["x"] - o["x"]) * c - (p["z"] - o["z"]) * s, (p["x"] - o["x"]) * s + (p["z"] - o["z"]) * c)
    winter = o["m"].startswith("Winter")
    for side in (-1, 1):
        if any(BIG.search(p["m"]) and 2 < where(p)[0] * side < 21 and abs(where(p)[1]) < 11 for p in near):
            continue                                                                # the next house's wall: nobody sees in there

        def put(m, lx, lz, turn, r0=0.0):
            """lx = meters out from the wall, lz = along it, the front of the house +; True when there was room"""
            x, z = o["x"] + side * (5 + lx) * c + lz * s, o["z"] - side * (5 + lx) * s + lz * c
            w = SIZE[m][0]
            if road(x, z) < 4.2 + w * 0.6 or any(math.hypot(x - q[0], z - q[1]) < 2.2 + w * 0.5 for q in stands):
                return False
            for p in near + new:
                if id(p) in gone or p.get("c") == -30 and math.hypot(p["x"] - x, p["z"] - z) > 4:
                    continue
                e = math.hypot(p["x"] - x, p["z"] - z)
                room = 0.2 if p["m"] in LOW else 3.0 if p["m"] in ("FenceRail",) else 1.4 if p["m"] == "PicketFence" else SIZE.get(p["m"], (0.7,))[0] * 0.8
                if p["m"] in LOW and m == "GableTrellis":
                    if e < 2.4:
                        gone.add(id(p))                                             # a shrub where the border goes
                    continue
                if e < room + SIZE[m][1]:
                    return False
            g = [H(x + u * w * 0.8, z + v * w * 0.8) for u, v in ((0, 0), (1, 0), (-1, 0), (0, 1), (0, -1))]
            if max(g) - min(g) > 0.35 or S[int((z + 4500) / D), int((x + 4500) / D), 2] > 200:
                return False
            new.append({"m": m, "x": round(x, 3), "y": round(o["y"] if m == "GableTrellis" and abs(o["y"] - g[0]) < 0.3 else min(g) + 0.01, 3), "z": round(z, 3),
                        "r": round((o["r"] + 90 * side + turn + r0) % 360, 1), "s": [1.0] * 3, "col": 0 if m == "GableTrellis" else 1, "c": -30})
            return True

        kind = (n * 7 + side) % 5
        before = len(new)
        if winter:
            put("SnowWoodpile", 1.35, -0.5, 0)
        elif kind < 2:
            if put("GableTrellis", 0.13, 0.0, 0) and rng.random() < 0.7:
                put("Bench", 0.75, 3.7, 0)
        elif kind == 2:
            put("Bench", 0.75, 0.0, 0)
        elif kind == 4:                                                             # a kitchen garden: four beds in two rows, or none (a lone box looked lost, user, Dec 25)
            for lx, lz, m in ((2.2, -2.2, "GardenBed"), (2.2, 1.2, "GardenBedGreens"), (4.0, -2.2, "GardenBedRoots"), (4.0, 1.2, "GardenBed")):
                if not put(m, lx, lz, 90):
                    del new[before:]
                    break
        if not winter:
            put("OakBarrel", 0.5, -4.5, float(rng.uniform(0, 90)))
        if len(new) == before:
            continue
        sides += 1
        for _ in range(8):
            lx, lz = rng.uniform(7.5, 11), rng.uniform(-9, -3)
            x, z = o["x"] + side * (5 + lx) * c + lz * s, o["z"] - side * (5 + lx) * s + lz * c
            i, j = int((z + 4500) / D), int((x + 4500) / D)
            if winter or road(x, z) < 7 or np.hypot(T[:, 0] - x, T[:, 1] - z).min() < 10 or any(math.hypot(t[0] - x, t[1] - z) < 10 for t in trees) or S[i, j, 2] > 120:
                continue
            if any(math.hypot(p["x"] - x, p["z"] - z) < (9 if BIG.search(p["m"]) else 2.6) for p in near + new):
                continue
            trees.append((x, z, int(rng.integers(0, 3)), rng.uniform(0.5, 0.72), rng.uniform(0, 360)))
            break
data["props"] = [p for p in props if id(p) not in gone] + new
json.dump(data, open(at("props.json"), "w", encoding="utf-8"))
if trees:
    open(at("trees.bin"), "wb").write(zlib.compress(np.concatenate([T, np.array(trees, "<f4")]).astype("<f4").tobytes(), 9))
import collections
print("town sides: %d walls of %d homes, %s, %d shrubs out of the way, %d trees" % (sides, len(homes), dict(collections.Counter(p["m"] for p in new)), len(gone), len(trees)))
