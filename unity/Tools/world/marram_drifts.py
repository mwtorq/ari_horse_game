"""Marram in drifts on the four beaches people visit (B1984, build 3766: with the lawn grass gone from the sand, the beach below
the lighthouse was bare). Each drift is 5 to 14 clumps that stand close together, big in the middle and small at its rim,
with open sand between drifts. Uses shore_life.py's rules for what to stay clear of, and runs after it, once:
python3 -I marram_drifts.py <Assets/World/Data>
"""
import json, math, os, sys, zlib
import numpy as np

OUT = sys.argv[1]
at = lambda name: os.path.join(OUT, name)
data = json.load(open(at("props.json"), encoding="utf-8"))
props = data["props"]
SHORES = [(-3270.0, 3270.0, 190.0), (-3880.0, 1535.0, 150.0), (-1700.0, 3110.0, 170.0), (-2900.0, 1390.0, 120.0)]   # the lighthouse, Westport Harbor, Gull Harbor, the cove
if sum(p["m"] == "MarramClump" for p in props) > 1100:
    print("marram drifts: already placed")
    sys.exit(0)
raw = zlib.decompress(open(at("height.bin"), "rb").read())
N = int(round((len(raw) / 2) ** 0.5))
h = -60.0 + (np.cumsum(np.frombuffer(raw, "<u2").reshape(N, N).astype(np.int64), axis=1) & 0xFFFF) / 65535.0 * 700.0
D = 9000.0 / (N - 1)
S = np.frombuffer(zlib.decompress(open(at("splat.bin"), "rb").read()), np.uint8).reshape(N - 1, N - 1, 10).copy()
MEADOW, PATH, FOREST, BEACH = 1, 2, 4, 6
xs = np.arange(N - 1) * D - 4500.0 + D / 2
rng = np.random.default_rng(3767)


def field(size, seed, x, z):
    """Soft lumps about `size` metres across, 0 to 1, the same for the same place."""
    t = np.random.default_rng(seed).random((257, 257))
    u, v = np.asarray(x) / size, np.asarray(z) / size
    a, b = np.floor(u).astype(int), np.floor(v).astype(int)
    f, g = u - a, v - b
    f, g = f * f * (3 - 2 * f), g * g * (3 - 2 * g)
    k = lambda i, j: t[j % 257, i % 257]
    return (k(a, b) * (1 - f) + k(a + 1, b) * f) * (1 - g) + (k(a, b + 1) * (1 - f) + k(a + 1, b + 1) * f) * g


def H(x, z):
    fc, fr = (x + 4500) / D, (z + 4500) / D
    j, i = int(fc), int(fr)
    a, b = fc - j, fr - i
    return float((h[i, j] * (1 - a) + h[i, j + 1] * a) * (1 - b) + (h[i + 1, j] * (1 - a) + h[i + 1, j + 1] * a) * b)


busy = [(p["x"], p["z"]) for p in props]
for key in ("signs", "people", "portals", "inns", "markers"):
    busy += [(p["x"], p["z"]) for p in data.get(key) or [] if isinstance(p, dict) and "x" in p and "z" in p]
busy = np.array(busy)
segs = np.array([s for key in ("roads", "lanes") for rd in data[key] for s in zip(rd["flat"][0::2], rd["flat"][1::2], rd["flat"][2::2], rd["flat"][3::2])])
new = []


def clear(x, z, room, road=6.0):
    if float(np.min(np.hypot(busy[:, 0] - x, busy[:, 1] - z))) < room:
        return False
    dx, dz = segs[:, 2] - segs[:, 0], segs[:, 3] - segs[:, 1]
    t = np.clip(((x - segs[:, 0]) * dx + (z - segs[:, 1]) * dz) / np.maximum(dx * dx + dz * dz, 1e-6), 0, 1)
    return float(np.min(np.hypot(x - segs[:, 0] - t * dx, z - segs[:, 1] - t * dz))) > road


beach = lambda x, z: S[int((z + 4500) / D), int((x + 4500) / D), BEACH]


def lay(m, x, z, s, sink, solid=0, turn=None):
    new.append({"m": m, "x": round(x, 2), "y": round(H(x, z) - sink * s, 2), "z": round(z, 2), "r": round(float(rng.uniform(0, 360) if turn is None else turn), 1),
                "s": [round(s, 3)] * 3, "col": solid, "c": -1})


for cx, cz, reach in SHORES:
    want = int(reach / 5)
    for _ in range(9000):
        if want <= 0:
            break
        a, d = rng.uniform(0, math.tau), reach * math.sqrt(rng.random())
        x, z = cx + d * math.cos(a), cz + d * math.sin(a)
        if not 1.5 < H(x, z) < 8 or beach(x, z) < 150 or not clear(x, z, 7.0, 9.0):
            continue
        want -= 1
        n, along, wide = int(rng.integers(5, 15)), rng.uniform(0, math.pi), rng.uniform(0.9, 1.6)
        for k in range(n):
            u, v = rng.normal(0, 0.55 * math.sqrt(n)) * 1.5, rng.normal(0, 0.55 * math.sqrt(n)) * wide * 0.6
            px, pz = x + u * math.cos(along) - v * math.sin(along), z + u * math.sin(along) + v * math.cos(along)
            if beach(px, pz) > 90 and 1.3 < H(px, pz) < 9 and clear(px, pz, 2.2) and all(math.hypot(q["x"] - px, q["z"] - pz) > 1.1 for q in new[-15:]):
                lay("MarramClump", px, pz, float(max(0.55, 1.55 - 0.32 * math.hypot(u / 1.5, v) + rng.uniform(-0.2, 0.2))), 0.06)
props += new
json.dump(data, open(at("props.json"), "w", encoding="utf-8"))
print("marram drifts: %d clumps" % len(new))
