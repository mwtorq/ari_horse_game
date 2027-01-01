"""The floor of the red canyons (B1984, build 3756, the overlook and the canyon stills: between the walls lay one even sheet
of sand with a few small pines on it). After rain the water runs over it in braided washes and leaves red grit and gravel,
and low gray brush gathers along them. Changes splat.bin and trees.bin; the paint only goes up to its mark and the brush is
planted once. Runs after sand_drifts.py in make_world.py:
python3 -I canyon_floor.py <Assets/World/Data>
"""
import json, math, os, sys, zlib
import numpy as np

OUT = sys.argv[1]
at = lambda name: os.path.join(OUT, name)
data = json.load(open(at("props.json"), encoding="utf-8"))
raw = zlib.decompress(open(at("height.bin"), "rb").read())
N = int(round((len(raw) / 2) ** 0.5))
h = -60.0 + (np.cumsum(np.frombuffer(raw, "<u2").reshape(N, N).astype(np.int64), axis=1) & 0xFFFF) / 65535.0 * 700.0
D = 9000.0 / (N - 1)
S = np.frombuffer(zlib.decompress(open(at("splat.bin"), "rb").read()), np.uint8).reshape(N - 1, N - 1, 10).copy()
T = np.frombuffer(zlib.decompress(open(at("trees.bin"), "rb").read()), "<f4").reshape(-1, 5)
SAND, ROCK, RED = 5, 7, 9
BOX = (-180.0, 1500.0, -4300.0, -2450.0)                                     # the red canyons
xs = np.arange(N - 1) * D - 4500.0 + D / 2
j0, j1 = np.searchsorted(xs, BOX[:2])
i0, i1 = np.searchsorted(xs, BOX[2:])
X, Z = np.meshgrid(xs[j0:j1], xs[i0:i1])
hh = h[i0:i1 + 1, j0:j1 + 1]
gz, gx = np.gradient(hh, D)
slope = np.hypot(gx, gz)[:-1, :-1]


def lumps(size, seed, x=X, z=Z):
    t = np.random.default_rng(seed).random((257, 257))
    u, v = (x + 9000.0) / size, (z + 9000.0) / size
    a, b = np.floor(u).astype(int), np.floor(v).astype(int)
    f, g = u - a, v - b
    f, g = f * f * (3 - 2 * f), g * g * (3 - 2 * g)
    k = lambda i, j: t[j % 257, i % 257]
    return (k(a, b) * (1 - f) + k(a + 1, b) * f) * (1 - g) + (k(a, b + 1) * (1 - f) + k(a + 1, b + 1) * f) * g


wx, wz = X + 34 * (lumps(70, 11) - 0.5) + 12 * (lumps(22, 12) - 0.5), Z + 34 * (lumps(70, 13) - 0.5) + 12 * (lumps(22, 14) - 0.5)
bed = np.abs(lumps(120, 15, wx, wz) + 0.35 * lumps(48, 16, wx, wz) - 0.67)           # 0 along winding lines
wash = np.clip(1 - bed / 0.07, 0, 1) * (0.45 + 0.55 * lumps(9, 17)) * np.clip((0.3 - slope) / 0.15, 0, 1)
fade = np.minimum.reduce([X - BOX[0], BOX[1] - X, Z - BOX[2], BOX[3] - Z]).clip(0, 120) / 120
w = S[i0:i1, j0:j1].astype(np.int64)
pure = np.clip((w[..., SAND] + w[..., RED] + w[..., ROCK] - 200) / 40.0, 0, 1)         # not on the road, a yard or turf
bank = np.clip(1 - np.abs(bed - 0.085) / 0.045, 0, 1) * lumps(14, 19) * np.clip((0.3 - slope) / 0.15, 0, 1)
goal_rock = np.rint(112 * wash * (0.5 + 0.5 * lumps(6, 18)) * fade * pure).astype(np.int64)      # pale gravel in the bed
goal_red = np.rint(215 * bank * fade * pure).astype(np.int64)                                 # red grit thrown up along it
done = 0
for layer, goal in ((ROCK, goal_rock), (RED, goal_red)):
    add = np.minimum(np.maximum(goal - w[..., layer], 0), w[..., SAND])
    add[add < 5] = 0
    w[..., SAND] -= add
    w[..., layer] += add
    done += int((add > 0).sum())
if done:
    S[i0:i1, j0:j1] = w.astype(np.uint8)
    open(at("splat.bin"), "wb").write(zlib.compress(S.tobytes(), 9))

in_box = (T[:, 0] > BOX[0]) & (T[:, 0] < BOX[1]) & (T[:, 1] > BOX[2]) & (T[:, 1] < BOX[3])
new = []
if int((in_box & (T[:, 3] < 0.079) & (T[:, 2] < 5)).sum()) < 400:
    rng = np.random.default_rng(3771)
    busy = np.array([(p["x"], p["z"]) for p in data["props"] if BOX[0] < p["x"] < BOX[1] and BOX[2] < p["z"] < BOX[3]])
    segs = np.array([s for key in ("roads", "lanes") for rd in data[key] for s in zip(rd["flat"][0::2], rd["flat"][1::2], rd["flat"][2::2], rd["flat"][3::2])])
    tries = 0
    while len(new) < 3000 and tries < 60000:
        tries += 1
        x, z = rng.uniform(*BOX[:2]), rng.uniform(*BOX[2:])
        i, j = int((z + 4500) / D) - i0, int((x + 4500) / D) - j0
        if not (1 < i < w.shape[0] - 2 and 1 < j < w.shape[1] - 2) or pure[i, j] < 0.9 or slope[i, j] > 0.3 or w[i, j, SAND] < 60:
            continue
        beside = 0.06 < bed[i, j] < 0.17
        if rng.random() > (0.8 if beside else 0.10):
            continue
        for k in range(int(rng.integers(1, 6))):
            px, pz = x + k * rng.normal(0, 1.6), z + k * rng.normal(0, 1.6)
            dx, dz = segs[:, 2] - segs[:, 0], segs[:, 3] - segs[:, 1]
            t = np.clip(((px - segs[:, 0]) * dx + (pz - segs[:, 1]) * dz) / np.maximum(dx * dx + dz * dz, 1e-6), 0, 1)
            if float(np.hypot(px - segs[:, 0] - t * dx, pz - segs[:, 1] - t * dz).min()) < 8 or float(np.hypot(busy[:, 0] - px, busy[:, 1] - pz).min()) < 4:
                continue
            new.append((px, pz, float(rng.integers(0, 5)), float(rng.uniform(0.05, 0.12)), float(rng.uniform(0, math.tau))))
    T = np.vstack([T, np.array(new, "<f4")])
    open(at("trees.bin"), "wb").write(zlib.compress(T.astype("<f4").tobytes(), 9))
print("canyon floor: %d cells of wash, %d low brush" % (done, len(new)))
