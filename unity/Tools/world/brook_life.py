"""Growth along the brooks (B1984, build 3766's Pine Brook: dark water between two mown lawns). Bank willows stand in twos and
threes at the water, ferns under trees, short stretches of reed where the bank is low, stones on the outside of the bends and
now and then a fallen trunk in the woods, with open turf between them. All stays clear of roads, lanes, paths, bridges and
fords and of anything that stands there. The wide river and the ponds keep what they have. Adds rows to props.json with
"c": -9, which a second run finds: python3 -I brook_life.py <Assets/World/Data>
"""
import json, math, os, random, sys, zlib
import numpy as np

OUT = sys.argv[1]
at = lambda name: os.path.join(OUT, name)
data = json.load(open(at("props.json"), encoding="utf-8"))
if any(p.get("c") == -9 for p in data["props"]):
    print("brook life: already there")
    sys.exit(0)
T = np.frombuffer(zlib.decompress(open(at("trees.bin"), "rb").read()), "<f4").reshape(-1, 5)
raw = zlib.decompress(open(at("height.bin"), "rb").read())
H = (np.cumsum(np.frombuffer(raw, "<u2").reshape(3841, 3841).astype(np.int64), axis=1) & 0xFFFF) / 65535.0 * 700.0 - 60.0
S = np.frombuffer(zlib.decompress(open(at("splat.bin"), "rb").read()), np.uint8).reshape(3840, 3840, 10)
D = 9000.0 / 3840
PATH, FOREST, SAND, ROCK, SNOW, RED = 2, 4, 5, 7, 8, 9


def ground(x, z):
    fx, fz = (x + 4500) / D, (z + 4500) / D
    i, j = int(fz), int(fx)
    u, v = fx - j, fz - i
    return float((H[i, j] * (1 - u) + H[i, j + 1] * u) * (1 - v) + (H[i + 1, j] * (1 - u) + H[i + 1, j + 1] * u) * v)


def paint(x, z):
    c = S[int((z + 4500) / D), int((x + 4500) / D)].astype(float)
    return c / max(c.sum(), 1)


ways = []
for key in ("roads", "lanes"):
    for rd in data.get(key) or []:
        f = np.array(rd["flat"], float).reshape(-1, 2)
        for a, b in zip(f, f[1:]):
            k = max(1, int(np.hypot(*(b - a)) / 3))
            ways += [tuple(a + (b - a) * t / k) for t in range(k)]
ways = np.array(ways)
plants = ("ReedBed", "ReedBelt", "Reeds", "Cattails", "BrookStones", "BankWillow", "DuneGrass", "BeachRock")
stands = np.array([(p["x"], p["z"]) for p in data["props"] if p["m"] not in plants])
grown = np.array([(p["x"], p["z"]) for p in data["props"] if p["m"] in plants])
rng, new, count = random.Random(3768), [], {}


def put(m, x, z, r, s, sink=0.04, size=1.2):
    if (np.hypot(ways[:, 0] - x, ways[:, 1] - z) < 6.5 + size).any() or (np.hypot(stands[:, 0] - x, stands[:, 1] - z) < 6 + size).any():
        return False
    if (np.hypot(grown[:, 0] - x, grown[:, 1] - z) < size * 0.8).any() or any(math.hypot(p["x"] - x, p["z"] - z) < size for p in new[-40:]):
        return False
    c = paint(x, z)
    if c[PATH] > 0.15 or c[SNOW] > 0.3 or c[RED] > 0.3:
        return False
    if (np.hypot(T[near_t, 0] - x, T[near_t, 1] - z) < 0.5 + size * 0.5).any():
        return False
    new.append({"m": m, "x": round(x, 3), "y": round(ground(x, z) - sink, 3), "z": round(z, 3), "r": round(r % 360, 1), "s": [round(s, 3)] * 3, "col": 0, "c": -9})
    count[m] = count.get(m, 0) + 1
    return True


for rv in data["rivers"]:
    f = np.array(rv["flat"], float).reshape(-1, 4)
    run = np.concatenate([[0], np.cumsum(np.hypot(np.diff(f[:, 0]), np.diff(f[:, 2])))])
    if run[-1] < 800 or run[-1] > 5000:
        continue
    for side in (-1, 1):
        t = rng.uniform(4, 16)
        while t < run[-1] - 6:
            k = int(np.searchsorted(run, t))
            a, b = f[max(0, k - 1)], f[min(len(f) - 1, k + 1)]
            d = np.array([b[0] - a[0], b[2] - a[2]])
            d /= max(np.hypot(*d), 1e-6)
            n = np.array([-d[1], d[0]]) * side
            # the real waterline here: the first point out from the middle that stands over the water
            edge = next((e for e in np.arange(0.5, f[k][3] + 9, 0.3) if ground(f[k][0] + n[0] * e, f[k][2] + n[1] * e) > f[k][1] + 0.03), None)
            t0, t = t, t + rng.uniform(9, 34)
            if edge is None:
                continue
            spot = lambda along, out: (float(f[k][0] + d[0] * along + n[0] * (edge + out)), float(f[k][2] + d[1] * along + n[1] * (edge + out)))
            near_t = np.where(np.hypot(T[:, 0] - f[k][0], T[:, 1] - f[k][2]) < 22)[0]
            x, z = spot(0, 1.0)
            wood = len(near_t) >= 7 or paint(x, z)[FOREST] > 0.35
            sandy = paint(*spot(0, 4))[SAND] > 0.4
            turn = math.degrees(math.atan2(d[0], d[1]))
            what = rng.random()
            if what < 0.5 and not sandy:                                   # willows, a big one and its neighbors
                for q in range(rng.choice((1, 2, 2, 3))):
                    put("BankWillow", *spot(rng.uniform(-2.6, 2.6) * (q > 0), rng.uniform(0.5, 2.6)), rng.uniform(0, 360), rng.uniform(1.1, 1.75) if q == 0 else rng.uniform(0.65, 1.1), size=1.0)
            if wood and rng.random() < 0.6:                              # ferns behind the bank
                for q in range(rng.choice((1, 2, 3))):
                    put("FernPatch", *spot(rng.uniform(-4, 4), rng.uniform(1.4, 6.0)), rng.uniform(0, 360), rng.uniform(0.8, 1.2), size=1.3)
            if what > 0.68 and abs(ground(*spot(0, 2.0)) - f[k][1]) < 1.1:  # reeds along a low bank
                put("ReedBed", *spot(0, -0.35), turn + 90, rng.uniform(0.6, 0.95), sink=0.12, size=1.6)
            if 0.4 < what < 0.72:
                put("BrookStones", *spot(rng.uniform(-2, 2), rng.uniform(-0.5, 0.5)), rng.uniform(0, 360), rng.uniform(0.8, 1.25), sink=0.06, size=1.4)
            if wood and rng.random() < 0.07:
                xx, zz = spot(0, rng.uniform(4.5, 7))
                if max(abs(ground(xx + u * 2, zz + v * 2) - ground(xx, zz)) for u, v in ((1, 0), (-1, 0), (0, 1), (0, -1))) < 0.5:
                    put("DeadFall", xx, zz, rng.uniform(0, 360), rng.uniform(0.8, 1.05), size=3.0)
data["props"] += new
json.dump(data, open(at("props.json"), "w", encoding="utf-8"))
print("brook life: %d set: %s" % (len(new), count))
