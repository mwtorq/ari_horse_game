"""The Winter Village lived in (B1984). Its six homes and Greta's store stood on bare snow. Each home now has a yard behind it:
split-rail fence under snow, a woodshed, firewood stacked at the back wall with a chopping block, and a path trodden from the
street around the house to the shed. Two cutters stand by the street, and young pines grow in the lee of the houses.
Runs near the end of make_world.py; a second run finds the sheds and leaves everything as it is.
python3 -I winter_yards.py <Assets/World/Data>
"""
import json, math, os, random, sys, zlib
import numpy as np

OUT = sys.argv[1]
at = lambda name: os.path.join(OUT, name)
D, HALF, N, M = 9000.0 / 3840, 4500.0, 3841, 3840
PATH, SNOW = 2, 8
data = json.load(open(at("props.json"), encoding="utf-8"))
props = data["props"]
if any(p["m"] == "SnowShed" for p in props):
    print("winter yards: already there")
    sys.exit(0)
C = json.load(open(at("world.json"), encoding="utf-8"))["places"]["village_winter"]
homes = [p for p in props if (p["m"].startswith("WinterHouse") or p["m"] == "Shop_Greta") and math.hypot(p["x"] - C[0], p["z"] - C[1]) < 120]
h = (np.cumsum(np.frombuffer(zlib.decompress(open(at("height.bin"), "rb").read()), "<u2").reshape(N, N).astype(np.int64), axis=1) & 0xFFFF) / 65535 * 700.0 - 60
T = np.frombuffer(zlib.decompress(open(at("trees.bin"), "rb").read()), "<f4").reshape(-1, 5)
S = np.frombuffer(zlib.decompress(open(at("splat.bin"), "rb").read()), np.uint8).reshape(M, M, 10).copy()


def ground(x, z):
    fx, fz = (x + HALF) / D, (z + HALF) / D
    i, j = int(fz), int(fx)
    u, v = fx - j, fz - i
    return float((h[i, j] * (1 - u) + h[i, j + 1] * u) * (1 - v) + (h[i + 1, j] * (1 - u) + h[i + 1, j + 1] * u) * v)


def spot(p, lx, lz):
    """A point beside a prop: lx to its right as it looks out, lz ahead of it."""
    a = math.radians(p["r"])
    return p["x"] + lx * math.cos(a) + lz * math.sin(a), p["z"] - lx * math.sin(a) + lz * math.cos(a)


lanes = [np.array(rd["flat"], float).reshape(-1, 2) for key in ("roads", "lanes") for rd in data.get(key) or [] if len(rd.get("flat", [])) >= 4]
A, B = np.concatenate([l[:-1] for l in lanes]), np.concatenate([l[1:] for l in lanes])
along = np.maximum(((B - A) ** 2).sum(1), 1e-6)


def to_lane(x, z):
    t = np.clip(((np.array((x, z)) - A) * (B - A)).sum(1) / along, 0, 1)
    q = A + (B - A) * t[:, None]
    return float(np.hypot(q[:, 0] - x, q[:, 1] - z).min())


new, took = [], []


def clear(x, z, r, but=None):
    """Nothing stands within r of here but the yard's own home."""
    return (all(math.hypot(p["x"] - x, p["z"] - z) > r + (6.6 if p in homes else 0.7) for p in props if p is not but and abs(p["x"] - x) < 40 and abs(p["z"] - z) < 40)
            and all(math.hypot(a - x, b - z) > r + c for a, b, c in took) and to_lane(x, z) > r + 3.2
            and (np.hypot(T[:, 0] - x, T[:, 1] - z) > r + 0.8).all())


def put(m, x, z, r, feet, reach, col=2):
    y = min(ground(x + a, z + b) for a, b in feet)
    new.append({"m": m, "x": round(x, 3), "y": round(y, 3), "z": round(z, 3), "r": round(r % 360, 2), "s": [1.0, 1.0, 1.0], "col": col, "c": -1})
    took.append((x, z, reach))


paths, trees, sleighs = [], [], 0
square = lambda q: [(a, b) for a in (-q, 0, q) for b in (-q, 0, q)]
for k, home in enumerate(homes):
    rng = random.Random(900 + k)
    store = home["m"] == "Shop_Greta"
    side = -1 if k % 2 else 1                                                                     # which back corner the shed takes
    shed = (side * 4.3, -13.4)
    x, z = spot(home, *shed)
    if clear(x, z, 2.2, home):
        put("SnowShed", x, z, home["r"] + rng.uniform(-3, 3), square(1.5), 2.3)
        x, z = spot(home, -side * 2.2, -7.0)
        if not store and clear(x, z, 0.4, home):
            put("SnowWoodpile", x, z, home["r"] + 180 + rng.uniform(-2, 2), square(1.0), 1.0)
        if not store:                                                                             # the fence: house wall to back corner, then across to the shed
            line = [(-side * 6.1, -5.4 - 3 * q, -side * 6.1, -8.4 - 3 * q) for q in range(3)] + [(-side * (6.1 - 3 * q), -14.5, -side * (3.1 - 3 * q), -14.5) for q in range(3)]
            for ax, az, bx, bz in line:
                a, b = spot(home, ax, az), spot(home, bx, bz)
                mx, mz = (a[0] + b[0]) / 2, (a[1] + b[1]) / 2
                near = [p for p in props if p is not home and math.hypot(p["x"] - mx, p["z"] - mz) < (7.8 if p in homes else 2.0)]
                if near or to_lane(mx, mz) < 4.5:
                    continue
                r = math.degrees(math.atan2(-(a[1] - b[1]), a[0] - b[0]))                         # its post stands on the model's own -x, +x here
                put("SnowFence", mx, mz, r, [(a[0] - mx, a[1] - mz), (b[0] - mx, b[1] - mz), (0, 0)], 0.0)
        paths.append([spot(home, side * 2.0, 8.5), spot(home, side * 5.6, 6.0), spot(home, side * 6.2, 0), spot(home, side * 5.8, -6.5), spot(home, side * 4.5, -11.2)])
        paths.append([spot(home, side * 5.0, -8.6), spot(home, 0, -8.8), spot(home, -side * 2.6, -8.6)])
    if sleighs < 2 and k in (1, 4, 5, 0):
        for lx in (-side * 7.2, side * 7.2):
            x, z = spot(home, lx, 3.6)
            if clear(x, z, 1.0, home):
                put("Sleigh", x, z, home["r"] + rng.uniform(-14, 14), square(1.0), 2.4)
                sleighs += 1
                break
    got = 0
    for _ in range(80):                                                                           # young pines past the fence
        if got >= 3:
            break
        x, z = spot(home, rng.uniform(-10, 10), -rng.uniform(17.5, 27))
        if clear(x, z, 2.6, home):
            trees.append((x, z, rng.choice((5, 6)), rng.uniform(0.34, 0.95), rng.uniform(0, 360)))
            took.append((x, z, 2.6))
            got += 1

cells = {}
for line in paths:                                                                                # trodden snow: gray and thin, never bare ground
    for (x0, z0), (x1, z1) in zip(line, line[1:]):
        n = max(2, int(math.hypot(x1 - x0, z1 - z0) / 0.5))
        for q in range(n + 1):
            x, z = x0 + (x1 - x0) * q / n, z0 + (z1 - z0) * q / n
            for i in range(int((z + HALF) / D - 0.5), int((z + HALF) / D - 0.5) + 2):
                for j in range(int((x + HALF) / D - 0.5), int((x + HALF) / D - 0.5) + 2):
                    d = math.hypot((j + 0.5) * D - HALF - x, (i + 0.5) * D - HALF - z)
                    cells[i, j] = max(cells.get((i, j), 0), 0.42 * max(0.0, 1 - d / 2.3))
rnd = random.Random(5)
for (i, j), w in cells.items():
    c = S[i, j].astype(float)
    add = min(max(0.0, w * rnd.uniform(0.7, 1.15) * 255 - c[PATH]), c[SNOW])
    c[PATH] += add
    c[SNOW] -= add
    S[i, j] = np.clip(np.round(c), 0, 255)
props += new
json.dump(data, open(at("props.json"), "w", encoding="utf-8"))
open(at("splat.bin"), "wb").write(zlib.compress(S.tobytes(), 9))
if trees:
    open(at("trees.bin"), "wb").write(zlib.compress(np.concatenate([T, np.array(trees, np.float32)]).astype("<f4").tobytes(), 9))
count = lambda m: sum(p["m"] == m for p in new)
print("winter yards: %d sheds, %d woodpiles, %d fence panels, %d sleighs, %d pines, %d cells trodden" % (count("SnowShed"), count("SnowWoodpile"), count("SnowFence"), count("Sleigh"), len(trees), len(cells)))
