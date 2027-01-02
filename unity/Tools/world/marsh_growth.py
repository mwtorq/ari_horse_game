"""The marshes' meadows (B1984, builds 3765 and 3766: reeds stood in a thin line around pools cut out of a lawn). Behind the
waterline the reed beds get a second, lower row; tall sedge stands in drifts over the wet ground; and a few low willow
thickets break the flat horizon. Walks, signs, the blind and the sand stay clear, and open turf is left between the
drifts. Adds rows to props.json with "c": -11, which a second run finds: python3 -I marsh_growth.py <Assets/World/Data>
"""
import json, math, os, random, sys, zlib
import numpy as np

OUT = sys.argv[1]
at = lambda name: os.path.join(OUT, name)
data = json.load(open(at("props.json"), encoding="utf-8"))
if any(p.get("c") == -11 for p in data["props"]):
    print("marsh growth: already there")
    sys.exit(0)
MARSHES = ((-1530.0, 2880.0, 330.0), (-3350.0, 1500.0, 330.0))
raw = zlib.decompress(open(at("height.bin"), "rb").read())
H = (np.cumsum(np.frombuffer(raw, "<u2").reshape(3841, 3841).astype(np.int64), axis=1) & 0xFFFF) / 65535.0 * 700.0 - 60.0
S = np.frombuffer(zlib.decompress(open(at("splat.bin"), "rb").read()), np.uint8).reshape(3840, 3840, 10).copy()
T = np.frombuffer(zlib.decompress(open(at("trees.bin"), "rb").read()), "<f4").reshape(-1, 5)
D = 9000.0 / 3840
GRASS, MEADOW, PATH, FIELD, SAND, BEACH, ROCK = 0, 1, 2, 3, 5, 6, 7


def ground(x, z):
    fx, fz = (x + 4500) / D, (z + 4500) / D
    i, j = int(fz), int(fx)
    u, v = fx - j, fz - i
    return float((H[i, j] * (1 - u) + H[i, j + 1] * u) * (1 - v) + (H[i + 1, j] * (1 - u) + H[i + 1, j + 1] * u) * v)


def noise(seed):
    g = np.random.default_rng(seed).random((64, 64))

    def f(x, z):
        i, j = int(z // 1) % 62, int(x // 1) % 62
        u, v = x % 1, z % 1
        u, v = u * u * (3 - 2 * u), v * v * (3 - 2 * v)
        return (g[i, j] * (1 - u) + g[i, j + 1] * u) * (1 - v) + (g[i + 1, j] * (1 - u) + g[i + 1, j + 1] * u) * v
    return f


rng, new, count = random.Random(3769), [], {}
big, small = noise(11), noise(12)
plants = ("ReedBelt", "DuneGrass", "MarramClump", "BankWillow", "BrookStones", "Reeds", "SaltPatch", "ReedBed", "Cattails")
ways = []
for key in ("roads", "lanes"):
    for rd in data.get(key) or []:
        f = np.array(rd["flat"], float).reshape(-1, 2)
        for a, b in zip(f, f[1:]):
            k = max(1, int(np.hypot(*(b - a)) / 3))
            ways += [tuple(a + (b - a) * t / k) for t in range(k)]
ways = np.array(ways)
streams = np.concatenate([np.array(r["flat"], float).reshape(-1, 4) for r in data["rivers"]])
for cx, cz, R in MARSHES:
    inside = lambda rows: np.array([q for q in rows if math.hypot(q[0] - cx, q[1] - cz) < R + 30] or [(1e6, 1e6)])
    way, solid = inside(ways), inside([(p["x"], p["z"]) for p in data["props"] if p["m"] not in plants])
    grown, tree = inside([(p["x"], p["z"]) for p in data["props"] if p["m"] in plants]), inside(T[:, :2])
    gap = lambda rows, x, z: np.hypot(rows[:, 0] - x, rows[:, 1] - z).min()

    def put(m, x, z, s, size, sink):
        global grown
        if gap(way, x, z) < 5.5 + size or gap(solid, x, z) < 3.2 + size or gap(tree, x, z) < 1.5 or gap(grown, x, z) < size:
            return False
        c = S[int((z + 4500) / D), int((x + 4500) / D)].astype(float)
        c /= max(c.sum(), 1)
        if c[PATH] > 0.2 or c[SAND] + c[BEACH] > 0.3 or c[ROCK] > 0.3:
            return False
        new.append({"m": m, "x": round(x, 3), "y": round(ground(x, z) - sink, 3), "z": round(z, 3), "r": round(rng.uniform(0, 360), 1), "s": [round(s, 3)] * 3, "col": 0, "c": -11})
        grown = np.vstack([grown, (x, z)])
        count[m] = count.get(m, 0) + 1
        return True

    for _ in range(34000):
        a, d = rng.uniform(0, math.tau), R * math.sqrt(rng.random())
        x, z = cx + math.cos(a) * d, cz + math.sin(a) * d
        y = ground(x, z)
        if y < 0.04 or y > 2.2:
            continue
        around = [ground(x + math.cos(q) * 5, z + math.sin(q) * 5) for q in (0, 1.57, 3.14, 4.71)]
        wet = min(around) < -0.05                                          # water within a few steps
        drift = big(x / 24, z / 24) * 0.65 + small(x / 8, z / 8) * 0.35
        if wet and drift > 0.34 and rng.random() < 0.5:
            put("ReedBelt", x, z, rng.uniform(0.5, 0.8), 2.1, 0.1)
        elif y < 1.5 and drift > 0.57:
            put("MarramClump", x, z, rng.uniform(1.0, 1.45) + 1.6 * (drift - 0.57), 1.25 if drift > 0.62 else 2.0, 0.05)
        elif y > 0.35 and drift < 0.3 and rng.random() < 0.02:
            for q in range(rng.choice((2, 3, 4))):
                put("BankWillow", x + rng.uniform(-3, 3) * (q > 0), z + rng.uniform(-3, 3) * (q > 0), rng.uniform(0.8, 1.5), 1.1, 0.05)
    # under the drifts last year's sedge lies tawny, with dark wet ground showing in the thick of them
    i0, i1, j0, j1 = (int((v + 4500) / D) for v in (cz - R, cz + R, cx - R, cx + R))
    for i in range(i0, i1):
        for j in range(j0, j1):
            x, z = (j + 0.5) * D - 4500, (i + 0.5) * D - 4500
            fade = min(1, (R - math.hypot(x - cx, z - cz)) / 40)
            if fade <= 0 or not 0.03 < H[i, j] < 1.9:
                continue
            k = fade * min(1, max(0, (big(x / 24, z / 24) * 0.65 + small(x / 8, z / 8) * 0.35 - 0.47) / 0.14))
            green = int(S[i, j, GRASS]) + int(S[i, j, MEADOW])
            if k > 0 and green > 30:
                dry, mud = int(green * 0.55 * k), int(green * 0.16 * k * k)
                left = green - dry - mud
                g = int(round(left * int(S[i, j, GRASS]) / green))
                S[i, j, GRASS], S[i, j, MEADOW] = g, left - g
                S[i, j, FIELD] = min(255, int(S[i, j, FIELD]) + dry)
                S[i, j, PATH] = min(255, int(S[i, j, PATH]) + mud)
open(at("splat.bin"), "wb").write(zlib.compress(S.tobytes(), 9))
data["props"] += new
json.dump(data, open(at("props.json"), "w", encoding="utf-8"))
print("marsh growth: %d set: %s" % (len(new), count))
