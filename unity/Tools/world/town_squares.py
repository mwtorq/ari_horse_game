"""The small towns' squares (B1984): three towns had one bare circle of cobbles with a fountain, a bench and three barrels, and two a
bare dirt lot. Now one holds a farmers' market, one a flower market among planters and benches, and one picnic tables under young
trees in iron grates; the dirt lots get a stand or two. Every thing faces the fountain or the street, clear of what stood there.
Placed once (marker -36), after town_backs.py. Changes props.json and trees.bin:
python3 -I town_squares.py <Assets/World/Data>
"""
import json, math, os, random, sys, zlib
import numpy as np

at = lambda name: os.path.join(sys.argv[1], name)
MARK = -36
data = json.load(open(at("props.json"), encoding="utf-8"))
props = data["props"]
if any(p.get("c") == MARK for p in props):
    print("town squares: already there")
    sys.exit(0)
T = np.frombuffer(zlib.decompress(open(at("trees.bin"), "rb").read()), "<f4").reshape(-1, 5)
H = (np.cumsum(np.frombuffer(zlib.decompress(open(at("height.bin"), "rb").read()), "<u2").reshape(3841, 3841).astype(np.int64), axis=1) & 0xFFFF) / 65535.0 * 700.0 - 60.0
D = 9000.0 / 3840


def ground(x, z):
    fx, fz = (x + 4500) / D, (z + 4500) / D
    i, j = int(fz), int(fx)
    u, v = fx - j, fz - i
    return float((H[i, j] * (1 - u) + H[i, j + 1] * u) * (1 - v) + (H[i + 1, j] * (1 - u) + H[i + 1, j + 1] * u) * v)


ROOM = {"MarketStand": 1.75, "MarketStandB": 1.75, "Planter": 0.8, "Bench": 0.95, "PicnicTable": 1.35, "TreeGrate": 0.9, "GrapeCrate": 0.4, "FlowerPot": 0.3, "HayStack": 2.0, "HayWagon": 2.6}
stands = [(q["x"], q["z"]) for key in ("people", "markers") for q in data.get(key) or []]
new, trees = [], []


def put(m, x, z, r, y=None, turn=True):
    room = ROOM[m]
    for p in props + new:
        d = math.hypot(p["x"] - x, p["z"] - z)
        if d < 14 and not p["m"].startswith(("PlazaCobble", "Shop_", "House", "TownStreet", "ChimneySmoke")) and d < room + (2.9 if p["m"] == "Fountain" else ROOM.get(p["m"], 0.55)):
            return False
    if any(math.hypot(a - x, b - z) < room + 0.8 for a, b in stands) or (np.hypot(T[:, 0] - x, T[:, 1] - z) < room + 0.8).any():
        return False
    if y is None:
        g = [ground(x + a * room * .7, z + b * room * .7) for a in (-1, 0, 1) for b in (-1, 0, 1)]
        if max(g) - min(g) > 0.35:
            return False
        y = min(g)
    new.append({"m": m, "x": round(x, 3), "y": round(y, 3), "z": round(z, 3), "r": round(r % 360, 1), "s": [1.0, 1.0, 1.0], "col": 2 if m.startswith("MarketStand") else 0 if m == "TreeGrate" else 1, "c": MARK})
    return True


towns = {q["name"]: q for q in json.load(open(at("world.json"), encoding="utf-8"))["placeList"] if q["name"].startswith("town_")}
done = {}
for name, kind in (("town_pine", "market"), ("town_westport", "flowers"), ("town_east", "picnic")):
    t = towns[name]
    f = min((p for p in props if p["m"] == "Fountain"), key=lambda p: math.hypot(p["x"] - t["x"], p["z"] - t["z"]))
    top = next(p["y"] for p in props if p["m"] == "Bench" and math.hypot(p["x"] - f["x"], p["z"] - f["z"]) < 9)
    lamp = next(p for p in props if p["m"] == "StreetLamp" and 9 < math.hypot(p["x"] - f["x"], p["z"] - f["z"]) < 13)
    a0 = math.degrees(math.atan2(lamp["x"] - f["x"], lamp["z"] - f["z"]))                     # the lamps' own cross
    rng = random.Random(name)

    def ring(m, want, radius, first=0.0, face=0.0, jitter=3.0):
        """Up to `want` of m around the fountain, as evenly as what stands there lets them."""
        got = 0
        for k in range(want):
            for off in (0, 8, -8, 15, -15, 22, -22, 30, -30):
                b = a0 + first + 360.0 * k / want + off
                x, z = f["x"] + radius * math.sin(math.radians(b)), f["z"] + radius * math.cos(math.radians(b))
                if put(m, x, z, b + 180 + face + rng.uniform(-jitter, jitter), top):
                    got += 1
                    break
        return got
    n = {}
    if kind == "market":
        n["stands"] = ring("MarketStand", 3, 8.3, 22) + ring("MarketStandB", 2, 8.3, 80)
        n["benches"] = ring("Bench", 3, 4.6, 60)
        for s in [p for p in new if p["m"] == "MarketStand"]:                                  # empty boxes beside a stand
            a = math.radians(s["r"])
            put("GrapeCrate", s["x"] + 1.95 * math.cos(a) - .3 * math.sin(a), s["z"] - 1.95 * math.sin(a) - .3 * math.cos(a), s["r"] + 12, top)
    elif kind == "flowers":
        n["stands"] = ring("MarketStandB", 2, 8.4, 45)
        n["benches"] = ring("Bench", 4, 5.0, 45)
        n["planters"] = ring("Planter", 8, 10.4, 22.5)
    else:
        for k in range(4):
            for off in (0, 12, -12, 22, -22):
                b = math.radians(a0 + 45 + 90 * k + off)
                x, z = f["x"] + 8.4 * math.sin(b), f["z"] + 8.4 * math.cos(b)
                if put("TreeGrate", x, z, a0, top):
                    trees.append((x, z, rng.randrange(3), rng.uniform(.4, .48), rng.uniform(0, 360)))
                    break
        n["tables"] = ring("PicnicTable", 4, 7.2, 5, 90, 12)
        n["stands"] = ring("MarketStand", 1, 9.0, 200)
        n["benches"] = ring("Bench", 3, 4.8, 30)
    done[name] = n
for name, models in (("town_dry", ("MarketStand", "MarketStandB")), ("town_rail", ("MarketStandB", "MarketStand"))):
    t = towns[name]
    kegs = [p for p in props if p["m"] == "HayStack" and math.hypot(p["x"] - t["x"], p["z"] - t["z"]) < 60]
    lot = [p for p in props if p["m"] in ("WaterTrough", "Signpost") and math.hypot(p["x"] - t["x"], p["z"] - t["z"]) < 50] + kegs
    cx, cz = np.mean([p["x"] for p in lot]), np.mean([p["z"] for p in lot])
    away = math.degrees(math.atan2(t["x"] - cx, t["z"] - cz))
    got = 0
    for m in models:
        for rr, b in sorted(((rr, b) for rr in (1, 3, 5, 7, 9, 11) for b in range(0, 360, 30)), key=lambda q: q[0]):
            x, z = cx + rr * math.sin(math.radians(b)), cz + rr * math.cos(math.radians(b))
            if put(m, x, z, away):
                got += 1
                break
    done[name] = {"stands": got}
data["props"] = props + new
json.dump(data, open(at("props.json"), "w", encoding="utf-8"))
if trees:
    open(at("trees.bin"), "wb").write(zlib.compress(np.concatenate([T, np.array(trees, np.float32).reshape(-1, 5)]).astype("<f4").tobytes(), 9))
print("town squares: %d things, %d trees," % (len(new), len(trees)), done)
