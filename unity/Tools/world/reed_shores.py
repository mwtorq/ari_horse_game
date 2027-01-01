"""Reed beds and mud along the two marshes' pools (B1984, builds 3748 and 3756: the Saltmarsh and Heron Marsh were smooth
pools cut out of plain lawn, with trees standing in the water). Along the waterline it lays stretches of reed bed
(ReedBelt) that follow the shore, with gaps, and small islands of reed in the shallows; paints a ragged band of dark mud
at the water's edge and tawny sedge on the low ground behind it; and takes out the trees that stood in the water.
Changes props.json, splat.bin and trees.bin; runs near the end of make_world.py:
python3 -I reed_shores.py <Assets/World/Data>
Reeds are laid once, mud and sedge are only ever painted up to a level, so a second run changes nothing.
"""
import json, math, os, random, sys, zlib
import numpy as np

OUT = sys.argv[1]
GRASS, MEADOW, PATH, FIELD, FOREST, SAND, BEACH, ROCK, SNOW, RED = range(10)
MARSHES = ((-1530.0, 2880.0, 340.0), (-3350.0, 1500.0, 340.0))
path = os.path.join(OUT, "props.json")
data = json.load(open(path, encoding="utf-8"))
props = data["props"]
HALF = float(data.get("half", 4500))
raw = zlib.decompress(open(os.path.join(OUT, "height.bin"), "rb").read())
N = int(round((len(raw) / 2) ** 0.5))
h = (np.cumsum(np.frombuffer(raw, "<u2").reshape(N, N).astype(np.int64), axis=1) & 0xFFFF) / 65535.0 * 700.0 - 60.0
D = 2 * HALF / (N - 1)
S = N - 1
splat = np.frombuffer(zlib.decompress(open(os.path.join(OUT, "splat.bin"), "rb").read()), np.uint8).reshape(S, S, 10).copy()


def ground(x, z):
    fx, fz = (x + HALF) / D, (z + HALF) / D
    i, j = int(fz), int(fx)
    u, v = fx - j, fz - i
    return float((h[i, j] * (1 - u) + h[i, j + 1] * u) * (1 - v) + (h[i + 1, j] * (1 - u) + h[i + 1, j + 1] * u) * v)


def smooth(shape, cell, seed):
    """Soft noise, 0 to 1, with features about `cell` cells across."""
    g = np.random.default_rng(seed).random((shape[0] // cell + 3, shape[1] // cell + 3))
    y, x = np.mgrid[:shape[0], :shape[1]] / cell
    i, j = y.astype(int), x.astype(int)
    u, v = y - i, x - j
    u, v = u * u * (3 - 2 * u), v * v * (3 - 2 * v)
    return (g[i, j] * (1 - v) + g[i, j + 1] * v) * (1 - u) + (g[i + 1, j] * (1 - v) + g[i + 1, j + 1] * v) * u


cells = {}                                                         # everything that already stands in a marsh, and its walks
solid = []
for p in props:
    if p["m"] in ("ReedBelt", "DuneGrass", "BrookStones", "Reeds", "SaltPatch"):
        continue
    for cx, cz, r in MARSHES:
        if math.hypot(p["x"] - cx, p["z"] - cz) < r + 20:
            solid.append((p["x"], p["z"], 4.5 if p["m"] == "Boardwalk" else 6.0))
walks = [[(float(x), float(z)) for x, z in r["pts"]] for r in json.load(open(os.path.join(OUT, "world.json")))["roads"]]
near = []
for line in walks:
    for (ax, az), (bx, bz) in zip(line, line[1:]):
        if any(math.hypot((ax + bx) / 2 - cx, (az + bz) / 2 - cz) < r + 300 for cx, cz, r in MARSHES):
            near.append((ax, az, bx, bz))


def clear(x, z):
    if any(math.hypot(x - a, z - b) < r for a, b, r in solid):
        return False
    for ax, az, bx, bz in near:
        l2 = (bx - ax) ** 2 + (bz - az) ** 2 or 1e-6
        t = min(1, max(0, ((x - ax) * (bx - ax) + (z - az) * (bz - az)) / l2))
        if math.hypot(x - ax - t * (bx - ax), z - az - t * (bz - az)) < 5.5:
            return False
    return True


have = any(p["m"] == "ReedBelt" for p in props)
rnd = random.Random(1984)
laid = painted = 0
for at, (cx, cz, r) in enumerate(MARSHES):
    i0, i1 = int((cz - r + HALF) / D), int((cz + r + HALF) / D)
    j0, j1 = int((cx - r + HALF) / D), int((cx + r + HALF) / D)
    sp = splat[i0:i1, j0:j1]
    mid = (h[i0:i1, j0:j1] + h[i0 + 1:i1 + 1, j0:j1] + h[i0:i1, j0 + 1:j1 + 1] + h[i0 + 1:i1 + 1, j0 + 1:j1 + 1]) / 4
    Z, X = np.mgrid[i0:i1, j0:j1]
    X, Z = (X + 0.5) * D - HALF, (Z + 0.5) * D - HALF
    sandy = (sp[..., BEACH].astype(float) + sp[..., SAND] + sp[..., ROCK]) / 255.0
    # the sea's own beach is not a marsh: leave out a soft band around it
    b = (sandy > 0.5).astype(float)
    for ax in (0, 1):
        k = np.ones(13) / 13.0
        b = np.apply_along_axis(lambda row: np.convolve(row, k, "same"), ax, b)
    inland = np.clip(1.0 - b * 2.2, 0, 1) * np.clip((r - np.hypot(X - cx, Z - cz)) / 25.0, 0, 1)
    gaps, fine, broad = smooth(mid.shape, 14, 71 + at), smooth(mid.shape, 3, 81 + at), smooth(mid.shape, 26, 91 + at)
    # Mud at the water's edge, wider where the ground is flat; sedge on everything low behind it.
    mud = np.clip(1.15 - np.abs(mid + 0.08 - 0.22 * (fine - 0.5)) / (0.30 + 0.25 * gaps), 0, 1) * inland * (0.55 + 0.45 * fine)
    mud *= np.clip(1.2 - np.clip(mid - 0.02, 0, 9) / (0.10 + 0.12 * gaps), 0, 1)      # a hand above the water the marsh grass takes over
    sedge = np.clip((2.6 - mid) / 1.4, 0, 1) * (mid > -0.3) * inland * np.clip((broad * 0.6 + gaps * 0.4 - 0.30) * 3.0, 0, 1) * 0.34
    cur = sp.astype(np.int32)
    # Turf on the dry ground (B1984, build 3765: behind the reeds the Saltmarsh lay bare and brown with a lone tuft every
    # few meters, because make_world.py had mixed mud into all of it and no grass grows in mud). Away from the roads and
    # above the splash, earth is kept only at the water's edge and in scattered bare patches; the rest is rough meadow.
    lane = np.zeros(mid.shape, bool)
    for ax, az, bx, bz in near:
        l2 = (bx - ax) ** 2 + (bz - az) ** 2 or 1e-6
        t = np.clip(((X - ax) * (bx - ax) + (Z - az) * (bz - az)) / l2, 0, 1)
        lane |= np.hypot(X - ax - t * (bx - ax), Z - az - t * (bz - az)) < 9.0
    dry_ = np.clip((mid + 0.02) / 0.12, 0, 1)
    barren = np.clip((gaps * 0.6 + fine * 0.4 - 0.66) * 6.0, 0, 1)
    for layer, keep in ((PATH, np.maximum(mud * 0.52, barren * 0.42)), (FOREST, np.maximum(mud * 0.30, barren * 0.14)), (FIELD, np.maximum(sedge * (1 - mud), 0.10))):
        most = np.ceil((keep + (1 - dry_) + (1 - inland)) * 255).astype(np.int32)
        over = np.where(lane, 0, np.maximum(0, cur[..., layer] - most))
        cur[..., layer] -= over
        cur[..., MEADOW] += over
    road = cur[..., PATH] > 110
    for layer, want, givers in ((PATH, mud * 0.52, (GRASS, MEADOW, FIELD)), (FOREST, mud * 0.30, (GRASS, MEADOW, FIELD)), (FIELD, sedge * (1 - mud), (GRASS, MEADOW))):
        need = np.where(road, 0, np.maximum(0, np.floor(want * 255).astype(np.int32) - cur[..., layer]))
        for g in givers:
            take = np.minimum(need, cur[..., g])
            cur[..., g] -= take
            cur[..., layer] += take
            need -= take
    painted += int((cur != sp).any(-1).sum())
    splat[i0:i1, j0:j1] = cur.astype(np.uint8)
    if have:
        continue
    # Reed beds: candidates on the waterline in random order, each at least 3.4 m from the last.
    dry = mid > 0.0                                                # cells within `m` steps of dry land: the pools are all shallow, so depth alone fills them
    def reach(mask, m):
        out = mask.copy()
        for _ in range(m):
            e = out.copy()
            e[1:] |= out[:-1]; e[:-1] |= out[1:]; e[:, 1:] |= out[:, :-1]; e[:, :-1] |= out[:, 1:]
            out = e
        return out
    edge = ~dry & reach(dry, 1) | ~dry & reach(dry, 3) & (fine > 0.45)
    shore = np.argwhere(edge & (mid > -0.6) & (inland > 0.75) & ~road & (gaps > 0.33))
    isle = np.argwhere(~dry & ~reach(dry, 6) & (mid > -0.7) & (inland > 0.9) & (smooth(mid.shape, 8, 61 + at) > 0.86))
    order = [(int(a), int(b_), False) for a, b_ in shore] + [(int(a), int(b_), True) for a, b_ in isle]
    rnd.shuffle(order)
    grid = {}
    for a, b_, out_in in order:
        x = float(X[a, b_]) + rnd.uniform(-1, 1)
        z = float(Z[a, b_]) + rnd.uniform(-1, 1)
        y = ground(x, z)
        if not -0.95 < y < 0.25:
            continue
        gx, gz = int(x // 3.4), int(z // 3.4)
        if any(math.hypot(x - u, z - v) < 3.4 for di in (-1, 0, 1) for dj in (-1, 0, 1) for u, v in grid.get((gx + di, gz + dj), ())):
            continue
        if not clear(x, z):
            continue
        nx, nz = ground(x + 2.5, z) - ground(x - 2.5, z), ground(x, z + 2.5) - ground(x, z - 2.5)
        # the long side (model x) lies along the shore, across the slope; Unity's yaw turns x toward -z
        yaw = math.degrees(math.atan2(-nx, -nz)) + 180.0 + rnd.uniform(-16, 16) if math.hypot(nx, nz) > 0.02 else rnd.uniform(0, 360)
        if rnd.random() < 0.5:
            yaw += 180
        size = rnd.uniform(0.72, 1.12)
        foot = min(ground(x + math.cos(math.radians(yaw)) * q * size, z - math.sin(math.radians(yaw)) * q * size) for q in (-1.8, 0.0, 1.8))
        grid.setdefault((gx, gz), []).append((x, z))
        props.append({"m": "ReedBelt", "x": round(x, 3), "y": round(max(foot, y - 0.18) - 0.03, 3), "z": round(z, 3), "r": round(yaw % 360, 2),
                      "s": [round(size, 4)] * 3, "col": 0, "c": -1})
        laid += 1
# Salt plants on the Saltmarsh's open ground (B1984): patches of glasswort, sea lavender and cordgrass (SaltPatch) in
# drifts on the low meadow between the pools, thickest near the water. Laid once.
salted = 0
if not any(p["m"] == "SaltPatch" for p in props):
    cx, cz, r = MARSHES[0]
    rs = random.Random(2880)
    drift = smooth((400, 400), 9, 288)
    put = {}
    for _ in range(60000):
        if salted >= 640:
            break
        x, z = cx + rs.uniform(-1, 1) * r, cz + rs.uniform(-1, 1) * r
        y = ground(x, z)
        i, j = int((z + HALF) / D), int((x + HALF) / D)
        w = splat[i, j].astype(float) / 255.0
        if math.hypot(x - cx, z - cz) > r - 25 or not 0.06 < y < 1.5 or w[GRASS] + w[MEADOW] + w[FIELD] < 0.55 or w[PATH] > 0.3:
            continue
        d_ = drift[int((z - cz + r) / (2 * r) * 399), int((x - cx + r) / (2 * r) * 399)]
        if rs.random() > max(0.0, (d_ - 0.38) * 4.5) * (1.3 - 0.65 * y):
            continue
        lo = [ground(x + a * 1.2, z + b_ * 1.2) for a, b_ in ((1, 0), (-1, 0), (0, 1), (0, -1))]
        if max(lo) - min(lo) > 0.35 or min(lo) < 0.0 or not clear(x, z):
            continue
        gx, gz = int(x // 2.3), int(z // 2.3)
        if any(math.hypot(x - u, z - v) < 2.3 for di in (-1, 0, 1) for dj in (-1, 0, 1) for u, v in put.get((gx + di, gz + dj), ())):
            continue
        put.setdefault((gx, gz), []).append((x, z))
        size = round(rs.uniform(0.8, 1.2), 3)
        props.append({"m": "SaltPatch", "x": round(x, 3), "y": round(min(y, sum(lo) / 4) - 0.02, 3), "z": round(z, 3), "r": round(rs.uniform(-35, 35) % 360, 1), "s": [size] * 3, "col": 0, "c": -1})
        salted += 1
tp = os.path.join(OUT, "trees.bin")
trees = np.frombuffer(zlib.decompress(open(tp, "rb").read()), "<f4").reshape(-1, 5)
ti = np.clip(((trees[:, 1] + HALF) / D).round().astype(int), 0, N - 1)
tj = np.clip(((trees[:, 0] + HALF) / D).round().astype(int), 0, N - 1)
wet = np.zeros(len(trees), bool)
for cx, cz, r in MARSHES:
    wet |= (np.hypot(trees[:, 0] - cx, trees[:, 1] - cz) < r + 40) & (h[ti, tj] < 0.12)
if wet.any():
    open(tp, "wb").write(zlib.compress(trees[~wet].astype("<f4").tobytes(), 9))
if laid or salted:
    json.dump(data, open(path, "w", encoding="utf-8"))
if painted:
    open(os.path.join(OUT, "splat.bin"), "wb").write(zlib.compress(np.ascontiguousarray(splat).tobytes(), 9))
print("marsh shores: %d reed beds, %d salt patches, %d cells painted, %d trees out of the water" % (laid, salted, painted, int(wet.sum())))
