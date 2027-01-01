"""Springs in a thicket (B1984, build 3765's hills still: a brook began among seven rocks in the middle of a bare meadow).
Willows lean over each brook's head and a few trees stand around it, as they do wherever water comes up in grassland.
Changes props.json and trees.bin once: python3 -I spring_thickets.py <Assets/World/Data>
"""
import json, math, os, random, sys, zlib
import numpy as np

OUT = sys.argv[1]
at = lambda name: os.path.join(OUT, name)
data = json.load(open(at("props.json"), encoding="utf-8"))
T = np.frombuffer(zlib.decompress(open(at("trees.bin"), "rb").read()), "<f4").reshape(-1, 5)
raw = zlib.decompress(open(at("height.bin"), "rb").read())
H = (np.cumsum(np.frombuffer(raw, "<u2").reshape(3841, 3841).astype(np.int64), axis=1) & 0xFFFF) / 65535.0 * 700.0 - 60.0
D = 9000.0 / 3840


def ground(x, z):
    fx, fz = (x + 4500) / D, (z + 4500) / D
    i, j = int(fz), int(fx)
    u, v = fx - j, fz - i
    return float((H[i, j] * (1 - u) + H[i, j + 1] * u) * (1 - v) + (H[i + 1, j] * (1 - u) + H[i + 1, j + 1] * u) * v)


ways = []                                                          # everything that runs: roads, lanes and water
for key in ("roads", "lanes", "rivers"):
    for rd in data.get(key) or []:
        f = rd["flat"]
        step = 4 if key == "rivers" else 2
        ways += [(f[k], f[k + step // 2], (f[k + 3] + 0.6) if step == 4 else 7.0) for k in range(0, len(f) - step + 1, step)]
ways = np.array(ways)
rng, trees, bushes, heads = random.Random(3766), [], [], 0
for rv in data["rivers"]:
    f = np.array(rv["flat"]).reshape(-1, 4)
    for g in (f, f[::-1]):
        if g[0][3] > 1.0 or len(f) < 50:                           # brook_heads.py leaves a spring's tip 0.5 m wide
            continue
        x0, z0 = g[0][0], g[0][2]
        out = np.array([x0 - g[5][0], z0 - g[5][2]])
        out /= max(np.linalg.norm(out), 1e-6)
        if any(p["m"] == "BankWillow" and math.hypot(p["x"] - x0, p["z"] - z0) < 7 for p in data["props"]):
            continue
        heads += 1
        put = []
        def free(x, z, r):
            return (np.hypot(ways[:, 0] - x, ways[:, 1] - z) > ways[:, 2] + r).all() and all(math.hypot(x - a, z - b) > r + c for a, b, c in put)
        for back, side in ((-2.6, 1.6), (-2.2, -2.2), (1.4, 4.0), (2.2, -4.2), (7.5, 5.2), (11.0, -5.6)):
            x, z = (x0 - out[0] * back - out[1] * side + rng.uniform(-0.4, 0.4), z0 - out[1] * back + out[0] * side + rng.uniform(-0.4, 0.4))
            if free(x, z, 0.3):
                s = round(rng.uniform(0.8, 1.15), 3)
                bushes.append({"m": "BankWillow", "x": round(x, 3), "y": round(ground(x, z) - 0.04, 3), "z": round(z, 3), "r": round(rng.uniform(0, 360), 1), "s": [s, s, s], "col": 0, "c": -1})
                put.append((x, z, 0.9))
        for _ in range(60):
            if len([1 for q in put if q[2] > 2]) >= 7:
                break
            a, d = rng.uniform(-1.9, 1.9), rng.uniform(8, 24)
            dx, dz = out[0] * math.cos(a) - out[1] * math.sin(a), out[1] * math.cos(a) + out[0] * math.sin(a)
            x, z = x0 + dx * d, z0 + dz * d
            if free(x, z, 2.6) and (np.hypot(T[:, 0] - x, T[:, 1] - z) > 4.5).all() and all(math.hypot(x - p["x"], z - p["z"]) > 5 for p in data["props"] if abs(p["x"] - x) < 5 and p["m"] not in ("BeachRock", "Reeds", "Cattails", "BrookStones")):
                trees.append((x, z, rng.choice((0, 1, 2, 2)), rng.uniform(0.42, 0.95), rng.uniform(0, 360)))
                put.append((x, z, 2.6))
if heads:
    data["props"] += bushes
    json.dump(data, open(at("props.json"), "w", encoding="utf-8"))
    open(at("trees.bin"), "wb").write(zlib.compress(np.concatenate([T, np.array(trees, np.float32)]).astype("<f4").tobytes(), 9))
print("spring thickets: %d brook heads, %d willows, %d trees" % (heads, len(bushes), len(trees)))
