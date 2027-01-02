"""Behind the small towns' homes and shops (B1984): every home had the same fenced yard with one garden bed in its middle and no way
in, and the shops' back doors opened on bare lawn. Each yard now has a gap in its back fence with a worn path to it, and by turns
it is a kitchen garden, a washing yard, a little orchard, a berry patch, a picnic yard, a wood yard or a flower yard. Every shop
has barrels, crates or stacked wood by its back door and trodden ground before it. Placed once (marker -35), after
homestead_kinds.py. Changes props.json, trees.bin and splat.bin:
python3 -I town_backs.py <Assets/World/Data>
"""
import json, math, os, random, re, sys, zlib
import numpy as np

at = lambda name: os.path.join(sys.argv[1], name)
MARK, LAYERS, PATH = -35, 10, 2
data = json.load(open(at("props.json"), encoding="utf-8"))
props = data["props"]
if any(p.get("c") == MARK for p in props):
    print("town backs: already there")
    sys.exit(0)
T = np.frombuffer(zlib.decompress(open(at("trees.bin"), "rb").read()), "<f4").reshape(-1, 5)
H = (np.cumsum(np.frombuffer(zlib.decompress(open(at("height.bin"), "rb").read()), "<u2").reshape(3841, 3841).astype(np.int64), axis=1) & 0xFFFF) / 65535.0 * 700.0 - 60.0
splat = np.frombuffer(zlib.decompress(open(at("splat.bin"), "rb").read()), np.uint8).reshape(3840, 3840, LAYERS).copy()
D = 9000.0 / 3840


def ground(x, z):
    fx, fz = (x + 4500) / D, (z + 4500) / D
    i, j = int(fz), int(fx)
    u, v = fx - j, fz - i
    return float((H[i, j] * (1 - u) + H[i, j + 1] * u) * (1 - v) + (H[i + 1, j] * (1 - u) + H[i + 1, j + 1] * u) * v)


def worn(x, z, r, much):
    """Trodden ground, soft at its edge."""
    n = 0
    for i in range(int((z - r - 3 + 4500) / D), int((z + r + 3 + 4500) / D) + 1):
        for j in range(int((x - r - 3 + 4500) / D), int((x + r + 3 + 4500) / D) + 1):
            d = math.hypot((j + .5) * D - 4500 - x, (i + .5) * D - 4500 - z)
            k = much * 255 * min(max(1 - (d - r) / 2.2, 0), 1)
            c = splat[i, j].astype(float)
            if k <= c[PATH] + 3:
                continue
            rest = max(c.sum() - c[PATH], 1e-6)
            out = np.floor(c * max(1 - (k - c[PATH]) / rest, 0))
            out[PATH] = 0
            out[PATH] = 255 - out.sum()
            splat[i, j] = np.clip(out, 0, 255).astype(np.uint8)
            n += 1
    return n


ROOM = {"GardenBed": 1.3, "GardenBedGreens": 1.3, "GardenBedRoots": 1.3, "BerryRow": 1.3, "PicnicTable": 1.2, "XcCordwood": 1.2, "Stumps": 2.3, "Sunflower": 1.9, "LaundryLine": 1.6,
        "OakBarrel": 0.45, "GrapeCrate": 0.42, "FlowerPot": 0.3, "WaterTrough": 0.8, "Bench": 0.8}
NOT_SOLID = {"LaundryLine": 0, "Sunflower": 0, "Stumps": 2}
BEDS = ("GardenBed", "GardenBedGreens", "GardenBedRoots")
KINDS = ("garden", "washing", "orchard", "berries", "picnic", "wood", "flowers")
stands = [(q["x"], q["z"]) for key in ("people", "markers") for q in data.get(key) or []]
towns = [q for q in json.load(open(at("world.json"), encoding="utf-8"))["placeList"] if q["name"].startswith("town")]
new, gone, trees, tally, cells, gaps = [], set(), [], {}, 0, 0
for t_, town in enumerate(towns):
    here = [p for p in props if math.hypot(p["x"] - town["x"], p["z"] - town["z"]) < 190]
    count = 0
    for b in [p for p in here if re.fullmatch(r"House\d|Shop_\w+", p["m"]) and p["s"][0] == 1]:
        a = math.radians(b["r"])
        spot = lambda x, z: (b["x"] + x * math.cos(a) + z * math.sin(a), b["z"] - x * math.sin(a) + z * math.cos(a))
        local = []
        for p in here:
            dx, dz = p["x"] - b["x"], p["z"] - b["z"]
            if p is not b and math.hypot(dx, dz) < 24:
                local.append((p, dx * math.cos(a) - dz * math.sin(a), dx * math.sin(a) + dz * math.cos(a)))
        rng = random.Random(int(b["x"] * 13 + b["z"] * 31))
        put = []

        def add(m, x, z, turn=0.0, s=1.0, up=0.0, over=False):
            wx, wz = spot(x, z)
            r = ROOM[m]
            if any(math.hypot(px - x, pz - z) < r + (0.35 if p["m"] in ("PicketFence", "YardShrubA", "YardShrubB", "FernPatch", "FlowerPot", "OakBarrel") else 1.3) for p, px, pz in local if id(p) not in gone):
                return False
            if not over and any(math.hypot(u - x, v - z) < r + c for u, v, c in put):
                return False
            if any(math.hypot(u - wx, v - wz) < r + 0.9 for u, v in stands) or (np.hypot(T[:, 0] - wx, T[:, 1] - wz) < r + 0.9).any():
                return False
            g = [ground(*spot(x + u * r * .7, z + v * r * .7)) for u in (-1, 0, 1) for v in (-1, 0, 1)]
            if max(g) - min(g) > 0.45:
                return False
            new.append({"m": m, "x": round(wx, 3), "y": round(min(g) + up, 3), "z": round(wz, 3), "r": round((b["r"] + turn) % 360, 1), "s": [round(s, 3)] * 3, "col": NOT_SOLID.get(m, 1), "c": MARK})
            put.append((x, z, r))
            return True

        def tree(x, z, s, proto):
            wx, wz = spot(x, z)
            if (np.hypot(T[:, 0] - wx, T[:, 1] - wz) > 3.2).all() and not any(math.hypot(u - x, v - z) < c + 0.9 for u, v, c in put):
                trees.append((wx, wz, proto, s, rng.uniform(0, 360)))
                put.append((x, z, 0.8))

        if b["m"].startswith("Shop_"):
            back = 5.0 if b["m"] == "Shop_Rhea" else 7.0
            hits = [pz for p, px, pz in local if abs(px) < 6 and -12 < pz < -back + 0.5 and p["m"] not in ("YardShrubA", "YardShrubB", "FernPatch")]
            if hits:
                continue
            base = -back - 0.55                                                               # against the wall, clear of the door at x -1.4
            pile = (3.7, 4.42) if rng.random() < .6 else (-3.5, -4.25)
            wood = (-4.2 if pile[0] > 0 else 4.2) if rng.random() < .6 else 0                 # 4.1 m long
            add("OakBarrel", 1.5, base, rng.uniform(0, 360))
            if wood <= 0 and rng.random() < .7:
                add("OakBarrel", 2.32, base - rng.uniform(0, .1), rng.uniform(0, 360))
            for x in pile:
                add("GrapeCrate", x, base + .1, rng.uniform(-7, 7))
            if rng.random() < .8:
                add("GrapeCrate", pile[0] + .08, base + .1, rng.uniform(-14, 14), up=0.34, over=True)
            if wood:
                add("XcCordwood", wood, base - .1, rng.uniform(-1.5, 1.5), up=0.02)
            cells += worn(*spot(-1.2, -back - 2.2), 2.6, 0.62)
            tally["shop"] = tally.get("shop", 0) + 1
            continue
        bed = next((p for p, px, pz in local if p["m"] in BEDS and p.get("c") == -1 and math.hypot(px, pz + 10.2) < 0.8), None)
        if bed is None:
            continue
        kind = KINDS[(t_ * 3 + count) % 7]
        count += 1
        tally[kind] = tally.get(kind, 0) + 1
        gone.add(id(bed))
        gate = min((q for q in local if q[0]["m"] == "PicketFence" and q[2] < -13.8 and abs(q[1]) < 2.6), key=lambda q: abs(q[1] - rng.choice((-2.3, 0, 2.3))), default=None)
        gx = 0.0
        if gate:
            gone.add(id(gate[0]))
            gx, gaps = gate[1], gaps + 1
            cells += worn(*spot(gx, -14.5), 0.9, 0.5)
        put.append((gx, -13.6, 0.5))                                                          # the way in stays open
        f = rng.choice((-1, 1))
        any_bed = lambda: rng.choice(BEDS)
        if kind == "garden":
            for z in (-7.9, -10.1, -12.3):
                for x in (-3.1, 3.1):
                    if abs(x - gx) > 1.9:
                        add(any_bed(), x + rng.uniform(-.1, .1), z, rng.choice((0, 180)) + rng.uniform(-2, 2))
            cells += worn(*spot(0, -10), 2.2, 0.55)
            add("OakBarrel", f * 4.9, -5.9, 30)
        elif kind == "washing":
            add("LaundryLine", f * 0.9, -9.6, rng.uniform(-6, 6))
            add(any_bed(), -f * 3.4, -12.7, rng.uniform(-2, 2))
            add("Bench", f * 2.6, -5.75, 180)
        elif kind == "orchard":
            for x, z in ((-3.4, -8.3), (3.4, -8.5), (-3.3, -12.2), (3.5, -12.0)):
                tree(x + rng.uniform(-.3, .3), z + rng.uniform(-.3, .3), rng.uniform(.26, .33), 1)
            add(any_bed(), 0, -7.6, rng.uniform(-3, 3))
        elif kind == "berries":
            for z in (-7.6, -9.9, -12.2):
                add("BerryRow", f * 2.9, z, rng.uniform(-2, 2), rng.uniform(.92, 1.05))
            add(any_bed(), -f * 3.3, -10.4, 90 + rng.uniform(-3, 3))
        elif kind == "picnic":
            add("PicnicTable", f * 2.2, -9.7, rng.uniform(-15, 15))
            tree(-f * 3.6, -11.6, rng.uniform(.42, .5), rng.randrange(3))
            add(any_bed(), -f * 3.2, -6.9, rng.uniform(-2, 2))
            add("FlowerPot", f * 5.0, -6.0, 0)
            add("FlowerPot", f * 5.0, -13.4, 0)
        elif kind == "wood":
            add("XcCordwood", f * 3.2, -6.0, rng.uniform(-2, 2), up=0.02)
            add("XcCordwood", f * 4.9, -10.6, 90 + rng.uniform(-2, 2), up=0.02)
            add("Stumps", f * 0.9, -9.9, rng.uniform(0, 360), 0.6)
            add(any_bed(), -f * 3.6, -12.4, rng.uniform(-2, 2))
            cells += worn(*spot(f * 1.2, -8.6), 1.8, 0.5)
        else:
            add("Sunflower", f * 3.3, -12.1, 0, .8)
            add("GardenBed", -f * 3.3, -8.3, rng.uniform(-2, 2))
            add("GardenBed", -f * 3.3, -11.4, rng.uniform(-2, 2))
            add("Bench", f * 2.4, -5.75, 180)
            add("FlowerPot", f * 4.0, -6.0, 0)
data["props"] = [p for p in props if id(p) not in gone] + new
json.dump(data, open(at("props.json"), "w", encoding="utf-8"))
open(at("trees.bin"), "wb").write(zlib.compress(np.concatenate([T, np.array(trees, np.float32).reshape(-1, 5)]).astype("<f4").tobytes(), 9))
open(at("splat.bin"), "wb").write(zlib.compress(splat.tobytes(), 9))
print("town backs: %s; %d things, %d trees, %d gaps in fences, %d cells of worn ground" % (tally, len(new), len(trees), gaps, cells), {m: sum(p["m"] == m for p in new) for m in ROOM})
