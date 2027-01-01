"""What the sea leaves on a beach and what grows behind it (B1984, build 3756: the beaches under the lighthouse and at the
harbors were one even sheet of sand). Near the places people visit: sand dark and damp along the water, a broken line of
weed where the last tide turned, driftwood above it, stones gathered in a few heaps at the water's edge, and marram grass
in clumps on the dry sand behind. Keeps clear of roads, boats, piers and signs. Changes splat.bin and props.json once:
python3 -I shore_life.py <Assets/World/Data>
"""
import json, math, os, sys, zlib
import numpy as np

OUT = sys.argv[1]
at = lambda name: os.path.join(OUT, name)
data = json.load(open(at("props.json"), encoding="utf-8"))
props = data["props"]
SHORES = [(-3270.0, 3290.0, 190.0), (-3880.0, 1535.0, 150.0), (-1700.0, 3110.0, 170.0), (-2900.0, 1390.0, 120.0)]   # the lighthouse, Westport Harbor, Gull Harbor, the cove
if sum(p["m"] == "Driftwood" and math.hypot(p["x"] - SHORES[0][0], p["z"] - SHORES[0][1]) < 190 for p in props) >= 3:
    print("shore life: already placed")
    sys.exit(0)
raw = zlib.decompress(open(at("height.bin"), "rb").read())
N = int(round((len(raw) / 2) ** 0.5))
h = -60.0 + (np.cumsum(np.frombuffer(raw, "<u2").reshape(N, N).astype(np.int64), axis=1) & 0xFFFF) / 65535.0 * 700.0
D = 9000.0 / (N - 1)
S = np.frombuffer(zlib.decompress(open(at("splat.bin"), "rb").read()), np.uint8).reshape(N - 1, N - 1, 10).copy()
MEADOW, PATH, FOREST, BEACH = 1, 2, 4, 6
xs = np.arange(N - 1) * D - 4500.0 + D / 2
rng = np.random.default_rng(3766)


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


# ---- the damp edge and the weed line
mid = (h[:-1, :-1] + h[1:, :-1] + h[:-1, 1:] + h[1:, 1:]) / 4
painted = 0
for cx, cz, reach in SHORES:
    i0, i1 = np.searchsorted(xs, [cz - reach - 60, cz + reach + 60])
    j0, j1 = np.searchsorted(xs, [cx - reach - 60, cx + reach + 60])
    X, Z = np.meshgrid(xs[j0:j1], xs[i0:i1])
    w = S[i0:i1, j0:j1].astype(np.float64)
    y = mid[i0:i1, j0:j1]
    edge = np.clip((reach + 60 - np.hypot(X - cx, Z - cz)) / 60, 0, 1) * (w[..., BEACH] > 90)
    damp = np.clip((0.75 + 0.5 * field(17, 1, X, Z) - y) / 0.6, 0, 1) * 0.72 * edge
    turn = 1.0 + 0.45 * field(23, 2, X, Z)
    weed = np.clip(1 - np.abs(y - turn) / 0.16, 0, 1) * np.clip(field(9, 3, X, Z) * 2.4 - 0.7, 0, 1) * 0.65 * edge
    take = w[..., BEACH]
    a, b = np.rint(take * damp), np.rint(take * (1 - damp) * weed)
    w[..., BEACH] -= a + b
    w[..., PATH] += a
    w[..., FOREST] += b
    painted += int(((a + b) > 8).sum())
    S[i0:i1, j0:j1] = np.clip(w, 0, 255).astype(np.uint8)
open(at("splat.bin"), "wb").write(zlib.compress(S.tobytes(), 9))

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


def spots(cx, cz, reach, lo, hi, want, room, tries=12000):
    for _ in range(tries):
        if want <= 0:
            return
        a, d = rng.uniform(0, math.tau), reach * math.sqrt(rng.random())
        x, z = cx + d * math.cos(a), cz + d * math.sin(a)
        if lo < H(x, z) < hi and clear(x, z, room):
            want -= 1
            yield x, z


for cx, cz, reach in SHORES:
    for x, z in spots(cx, cz, reach, 0.75, 1.9, int(reach / 9), 5.0):                     # driftwood lies along the shore
        gx, gz = H(x + 3, z) - H(x - 3, z), H(x, z + 3) - H(x, z - 3)
        if math.hypot(gx, gz) < 1.5:
            lay("Driftwood", x, z, float(rng.uniform(0.75, 1.35)), 0.03, 1, math.degrees(math.atan2(gx, gz)) + float(rng.normal(0, 22)))
    for x, z in spots(cx, cz, reach, -0.35, 0.7, int(reach / 11), 8.0):                    # a heap of stones: one big, the rest small
        for k in range(int(rng.integers(4, 10))):
            px, pz = x + rng.normal(0, 1.9) * (k > 0), z + rng.normal(0, 1.9) * (k > 0)
            s = float(rng.uniform(0.75, 1.3) if k == 0 else rng.uniform(0.18, 0.6))
            if clear(px, pz, 3.0):
                lay("BeachRock", px, pz, s, 0.12, 1 if s > 0.5 else 0)
    for x, z in spots(cx, cz, reach, 1.9, 4.8, int(reach * 1.6), 2.0):                     # marram: clumps that gather where the lumps are high
        if beach(x, z) < 70 or field(21, 4, x, z) < 0.47:
            continue
        for k in range(1 + int(rng.random() < 0.45)):
            px, pz = x + k * rng.normal(0, 1.7), z + k * rng.normal(0, 1.7)
            if clear(px, pz, 2.2):
                lay("MarramClump", px, pz, float(rng.uniform(0.98, 1.69)), 0.06)
props += new
json.dump(data, open(at("props.json"), "w", encoding="utf-8"))
print("shore life: %d cells damp or weedy, " % painted + ", ".join("%d %s" % (sum(p["m"] == m for p in new), m) for m in ("Driftwood", "BeachRock", "MarramClump")))
