"""Farmland laid out as farmers lay it (B1984). The country's crop plots were a hundred rectangles turned at any angle, many
lying over each other, over brooks and over roads. Each plot now lies square to the road or the neighbor beside it, with a
strip of rough grass between plots, keeps clear of roads, water, yards, woods and steep ground, and is one of three: ripe
wheat (the field paint at full strength, where WorldGrass.cs stands the grain), cut stubble with stacks of hay, or a green hay
meadow. Trees that stood in a plot, and the old hedgerows, stand along the plots' edges. The list "fields" in props.json
(x, z, half length, half width, angle, crop) stops a second run; the Sunflower Fields stay as they are.
python3 -I farm_fields.py <Assets/World/Data>
"""
import json, math, os, sys, zlib
import numpy as np
from scipy import ndimage as ni
from scipy.spatial import cKDTree

OUT = sys.argv[1]
at = lambda name: os.path.join(OUT, name)
D, HALF, N, M = 9000.0 / 3840, 4500.0, 3841, 3840
GRASS, MEADOW, PATH, FIELD, FOREST, SAND, BEACH, ROCK, SNOW, RED = range(10)
MEADOWHAY, WHEAT, STUBBLE = 0, 1, 2
LOOSE = ("BrookStones", "Reeds", "ReedBed", "ReedBelt", "Cattails", "BankWillow", "FernPatch", "DeadFall", "DuneGrass", "CanyonGrass", "Bramble")
data = json.load(open(at("props.json"), encoding="utf-8"))
if data.get("fields"):
    print("farm fields: already laid out")
    sys.exit(0)
P = json.load(open(at("world.json"), encoding="utf-8"))["places"]
h = (np.cumsum(np.frombuffer(zlib.decompress(open(at("height.bin"), "rb").read()), "<u2").reshape(N, N).astype(np.int64), axis=1) & 0xFFFF) / 65535 * 700.0 - 60
splat = np.frombuffer(zlib.decompress(open(at("splat.bin"), "rb").read()), np.uint8).reshape(M, M, 10).copy()
T = np.frombuffer(zlib.decompress(open(at("trees.bin"), "rb").read()), "<f4").reshape(-1, 5).copy()
rng = np.random.default_rng(3107)
smooth = lambda a, b, v: (lambda t: t * t * (3 - 2 * t))(np.clip((v - a) / (b - a), 0, 1))
cell = lambda v: np.clip(((np.asarray(v) + HALF) / D).astype(int), 0, M - 1)

# the old plots, drawn as make_world.py draws them
fr, old = np.random.default_rng(31), []
for c in [P["farm_heather"], P["farm_arianna"], P["farm_liz"], P["farm_willow"], [100, 1100], [-150, 700], [900, 950], [1500, 300], [300, -1300], [900, -1200],
          [-700, -700], [1700, -600], [800, 2350], [1250, 2750], [150, 2100]]:
    for _ in range(9):
        fx, fz = c[0] + fr.uniform(-380, 380), c[1] + fr.uniform(-320, 320)
        if np.hypot(fx - P["town"][0], fz - P["town"][1]) < 160 or (abs(fx) < 340 and abs(fz) < 340):
            continue
        if np.hypot(fx - P["showgrounds"][0], fz - P["showgrounds"][1]) < 260:
            continue
        old.append((fx, fz, fr.uniform(40, 95), fr.uniform(30, 70), fr.uniform(0, 3.14), int(fr.integers(0, 2))))


def window(x, z, r):
    i0, i1, j0, j1 = (int(np.clip(v, 0, M)) for v in ((z - r + HALF) / D, (z + r + HALF) / D + 1, (x - r + HALF) / D, (x + r + HALF) / D + 1))
    gz, gx = (np.arange(i0, i1) + 0.5) * D - HALF, (np.arange(j0, j1) + 0.5) * D - HALF
    return slice(i0, i1), slice(j0, j1), *np.meshgrid(gx, gz)


def inside(f, x, z):
    """How far (x, z) lies inside the plot's edge; less than 0 outside it."""
    ca, sa = math.cos(f[4]), math.sin(f[4])
    u, v = (x - f[0]) * ca + (z - f[1]) * sa, -(x - f[0]) * sa + (z - f[1]) * ca
    return np.minimum(f[2] - np.abs(u), f[3] - np.abs(v))


# where no plot may lie
ways = []
for rd in (data.get("roads") or []) + (data.get("lanes") or []):
    f = np.array(rd["flat"], float).reshape(-1, 2)
    for a, b in zip(f, f[1:]):
        n = max(1, int(np.hypot(*(b - a)) / 5))
        t = (np.arange(n) / n)[:, None]
        ways.append(np.c_[a + (b - a) * t, np.full(n, math.atan2(b[1] - a[1], b[0] - a[0]))])
ways = np.concatenate(ways)
road = np.ones((M, M), bool)
road[cell(ways[:, 1]), cell(ways[:, 0])] = False
water = np.ones((M, M), bool)
for rv in data["rivers"]:
    f = np.array(rv["flat"], float).reshape(-1, 4)
    for x, _, z, w in f:
        a, b, gx, gz = window(x, z, w + 3)
        water[a, b] &= np.hypot(gx - x, gz - z) > w
things = np.ones((M, M), bool)
for p in data["props"]:
    if p["m"] not in LOOSE:
        things[cell(p["z"]), cell(p["x"])] = False
flat = ni.binary_opening((ni.maximum_filter(h, 3) - ni.minimum_filter(h, 3)) < 0.03, iterations=3)[:M, :M]           # the yards' level ground
level, n = ni.label(flat)
level = np.isin(level, np.flatnonzero(np.bincount(level.ravel()) > 340)[1:])
slope = np.hypot(*np.gradient(ni.gaussian_filter(h, 2.0), D))[:M, :M]
# the woods: where big trees stand close, hedgerows left out
big = T[:, 3] >= 0.3
crowd = np.zeros((M, M), np.float32)
np.add.at(crowd, (cell(T[big, 1]), cell(T[big, 0])), 1)
woods = ni.gaussian_filter(crowd, 9) * 2 * np.pi * 81 > 9.5
busy = (ni.distance_transform_edt(road) * D < 11) | (ni.distance_transform_edt(water) * D < 16) | (ni.distance_transform_edt(things) * D < 13) | (ni.distance_transform_edt(~level) * D < 9)
busy |= slope > 0.17
busy |= (splat[..., [SAND, BEACH, ROCK, SNOW, RED]].astype(int).sum(-1) > 90) | (splat[..., PATH] > 120) | woods
sun = P["sunflowers"]
a, b, gx, gz = window(sun[0], sun[1], 120)
busy[a, b] = True
busy[cell(-345):cell(345), cell(-345):cell(345)] = True
near_way = cKDTree(ways[:, :2])

plots = []
taken = busy.copy()
for f in sorted(old, key=lambda q: -q[2] * q[3]):
    d, k = near_way.query(f[:2])
    kin = min(plots, key=lambda q: math.hypot(q[0] - f[0], q[1] - f[1]) - max(q[2], q[3]), default=None)
    ang = ways[k, 2]
    if kin is not None and math.hypot(kin[0] - f[0], kin[1] - f[1]) < kin[2] + f[2] + 70:
        ang = kin[4]                                                                                                  # square to the plot beside it
    best = None
    for turn in (0, math.pi / 2):
        for big_ in (1.0, 0.82, 0.66):
            q = [f[0], f[1], f[2] * big_, f[3] * big_, ang + turn]
            if min(q[2], q[3]) < 24:
                continue
            A, B, gx, gz = window(f[0], f[1], 190)
            shape = None
            for sx in range(-64, 65, 16):
                for sz in range(-64, 65, 16):
                    q_ = [f[0] + sx, f[1] + sz] + q[2:]
                    worth = q[2] * q[3] * (1 - 0.0035 * math.hypot(sx, sz))
                    if best is not None and worth <= best[0]:
                        continue
                    corner = [(q_[0] + u * q[2] * math.cos(q[4]) - v * q[3] * math.sin(q[4]), q_[1] + u * q[2] * math.sin(q[4]) + v * q[3] * math.cos(q[4]))
                              for u in np.linspace(-1, 1, 9) for v in np.linspace(-1, 1, 7)]
                    cx, cz = np.array(corner).T
                    if taken[cell(cz), cell(cx)].any():                                                               # a quick look, then every cell
                        continue
                    if not taken[A, B][inside(q_, gx, gz) > 0].any():
                        best = (worth, q_)
    if best is None:
        continue
    q = best[1]
    kind = MEADOWHAY if f[5] == 0 else (STUBBLE if rng.random() < 0.3 else WHEAT)
    plots.append(q + [kind])
    A, B, gx, gz = window(q[0], q[1], 200)
    taken[A, B] |= inside(q, gx, gz) > -9.5

# the old paint goes: grass and meadow in drifts, as beside it
S = splat.astype(np.float32)
was = np.zeros((M, M), bool)
for f in old:
    A, B, gx, gz = window(f[0], f[1], 130)
    was[A, B] |= (inside(f, gx, gz) > -7) & (splat[A, B][..., [GRASS, MEADOW, FIELD]].astype(int).sum(-1) > 110)
a, b, gx, gz = window(sun[0], sun[1], 80)
was[a, b] = False
drift = ni.gaussian_filter(rng.normal(size=(M, M)).astype(np.float32), 9) * 0.7 * 9 + ni.gaussian_filter(rng.normal(size=(M, M)).astype(np.float32), 3) * 0.3 * 3
mix = np.clip(0.36 + 0.13 * drift / drift.std(), 0.08, 0.7)
free = S[..., GRASS] + S[..., MEADOW] + S[..., FIELD]
soft = smooth(0.3, 0.75, ni.gaussian_filter(was.astype(np.float32), 1.5)) * was
S[..., GRASS] = S[..., GRASS] * (1 - soft) + free * (1 - mix) * soft
S[..., MEADOW] = S[..., MEADOW] * (1 - soft) + free * mix * soft
S[..., FIELD] *= 1 - soft

# the new plots
mixes = {WHEAT: {FIELD: 0.97, PATH: 0.03}, STUBBLE: {FIELD: 0.62, PATH: 0.22, MEADOW: 0.16}, MEADOWHAY: {MEADOW: 0.86, GRASS: 0.14}}
worn = ni.gaussian_filter(rng.normal(size=(M, M)).astype(np.float32), 2.5)
worn /= worn.std()
for q in plots:
    A, B, gx, gz = window(q[0], q[1], 130)
    d = inside(q, gx, gz) + worn[A, B] * 0.7
    w = smooth(-1.6, 1.6, d)
    want = np.zeros(d.shape + (10,), np.float32)
    for layer, v in mixes[q[5]].items():
        want[..., layer] = v * 255
    if q[5] == STUBBLE:                                                                                                # thin and bare places
        give = np.clip(worn[A, B] * 18, -30, 30)
        want[..., FIELD] -= give
        want[..., PATH] += give
    S[A, B] = S[A, B] * (1 - w[..., None]) + want * w[..., None]
S = np.clip(np.round(S / np.maximum(S.sum(-1, keepdims=True), 1) * 255), 0, 255)
touched = (np.abs(S - splat) > 1).any(-1)
splat[touched] = S[touched].astype(np.uint8)

# trees: out of the plots, and the old hedgerows with them, along the new edges
move = np.zeros(len(T), bool)
for q in plots:
    c = np.flatnonzero((np.abs(T[:, 0] - q[0]) < 150) & (np.abs(T[:, 1] - q[1]) < 150))
    move[c] |= inside(q, T[c, 0], T[c, 1]) > -2.5
for f in old:
    c = np.flatnonzero((np.abs(T[:, 0] - f[0]) < 150) & (np.abs(T[:, 1] - f[1]) < 150))
    ca, sa = math.cos(f[4]), math.sin(f[4])
    u, v = np.abs((T[c, 0] - f[0]) * ca + (T[c, 1] - f[1]) * sa), np.abs(-(T[c, 0] - f[0]) * sa + (T[c, 1] - f[1]) * ca)
    row = ((np.abs(v - f[3] - 5) < 1.7) & (u < f[2] + 1.6)) | ((np.abs(u - f[2] - 5) < 1.7) & (v < f[3] + 1.6))
    move[c] |= row & (T[c, 3] > 0.7) & (T[c, 3] < 1.16) & (crowd[cell(T[c, 1]), cell(T[c, 0])] < 3)
move &= ~woods[cell(T[:, 1]), cell(T[:, 0])] | (splat[cell(T[:, 1]), cell(T[:, 0]), FIELD] > 100)
spots = []
keepout = busy & ~woods
for n, q in enumerate(plots):
    ca, sa = math.cos(q[4]), math.sin(q[4])
    for edge in range(4):
        if rng.random() > 0.72:
            continue
        side, across = (q[2], q[3]) if edge < 2 else (q[3], q[2])
        u = -side - 3
        while u < side + 3:
            off = (across + 4.8 + rng.normal(0, 0.7)) * (1 if edge % 2 else -1)
            a, b = (u, off) if edge < 2 else (off, u)
            x, z = q[0] + a * ca - b * sa, q[1] + a * sa + b * ca
            u += float(rng.choice([4.5, 6.5, 8.0, 9.5, 17.0, 30.0], p=[0.2, 0.25, 0.2, 0.15, 0.12, 0.08]))
            if not keepout[cell(z), cell(x)] and all(inside(o, x, z) < -2.6 for o in plots):
                spots.append((x, z))
# the woods stopped along a ruled square around the ranch: their edge wanders now, and the trees there go to the hedgerows
ragged = ni.gaussian_filter(rng.normal(size=(M, M)).astype(np.float32), 11)
ragged = ragged / ragged.std() * 26 + worn * 9
beside = np.maximum(np.abs(T[:, 0]), np.abs(T[:, 1])) - 325
move |= (beside > -12) & (beside < np.clip(38 + ragged[cell(T[:, 1]), cell(T[:, 0])], 0, 105)) & (T[:, 3] >= 0.3)
gone = np.flatnonzero(move)
rng.shuffle(gone)
spots = np.array(spots)
rng.shuffle(spots)
k = min(len(gone), len(spots))
T[gone[:k], 0], T[gone[:k], 1] = spots[:k, 0], spots[:k, 1]
T[gone[:k], 3] = np.clip(T[gone[:k], 3] * rng.uniform(0.55, 1.1, k), 0.34, 1.3)
T = np.delete(T, gone[k:], axis=0)

# hay on the stubble
ground = lambda x, z: float(ni.map_coordinates(h, [[(z + HALF) / D], [(x + HALF) / D]], order=1)[0])
stacks = 0
for q in plots:
    if q[5] != STUBBLE:
        continue
    ca, sa = math.cos(q[4]), math.sin(q[4])
    for u in np.arange(-q[2] + 14, q[2] - 10, 27.0):
        for v in np.arange(-q[3] + 13, q[3] - 9, 24.0):
            if rng.random() < 0.3:
                continue
            a, b = u + rng.normal(0, 2.0), v + rng.normal(0, 1.2)
            x, z = q[0] + a * ca - b * sa, q[1] + a * sa + b * ca
            data["props"].append({"m": "HayStack", "x": round(x, 2), "y": round(min(ground(x + i, z + j) for i in (-0.8, 0.8) for j in (-0.8, 0.8)) - 0.02, 3), "z": round(z, 2),
                                  "r": round(math.degrees(-q[4]) + float(rng.choice([0, 90, 180])) + rng.normal(0, 7), 1) % 360, "s": [round(float(rng.uniform(0.72, 0.9)), 2)] * 3, "col": 1, "c": -1})
            stacks += 1

data["fields"] = [{"flat": [round(float(v), 3) for v in q[:5]] + [q[5]]} for q in plots]
assert splat.astype(int).sum(-1).min() > 200
open(at("splat.bin"), "wb").write(zlib.compress(splat.tobytes(), 9))
open(at("trees.bin"), "wb").write(zlib.compress(T.astype("<f4").tobytes(), 9))
json.dump(data, open(at("props.json"), "w", encoding="utf-8"))
kinds = [q[5] for q in plots]
print(f"farm fields: {len(plots)} plots of {len(old)} ({kinds.count(WHEAT)} wheat, {kinds.count(STUBBLE)} stubble, {kinds.count(MEADOWHAY)} hay meadow), {k} trees along their edges, {len(gone) - k} taken out, {stacks} stacks of hay")
