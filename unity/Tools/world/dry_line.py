"""The dry country's edge (B1984, build 3766). From the air the desert, the sagebrush country and Red Rock Canyon lay on
green lawn like cut paper, with thick summer woods up to the last meter of sand. The sand and red earth now break up over
some 400 m, in patches that hold on to rises and sunny slopes; between and beyond them the grass is dry and yellow and
turns green over the next few hundred meters. The woods open up toward the sand, with sagebrush in place of trees.
Only grass, meadow and woodland floor change. Paths, fields, rock, water and the sand itself keep their paint. Clumps of
canyon grass stand in the belt; their mark (-16 in "c") stops a second run.
python3 -I dry_line.py <Assets/World/Data>
"""
import json, os, re, sys, zlib
import numpy as np
from scipy import ndimage as ni
from scipy.spatial import cKDTree

OUT = sys.argv[1]
at = lambda name: os.path.join(OUT, name)
MARK = -16
N, L = 3840, 10
D = 9000.0 / N
GRASS, MEADOW, PATH, FIELD, FOREST, SAND, BEACH, ROCK, SNOW, RED = range(L)
data = json.load(open(at("props.json"), encoding="utf-8"))
if any(p.get("c") == MARK for p in data["props"]):
    print("dry line: already there")
    sys.exit(0)
world = json.load(open(at("world.json"), encoding="utf-8"))
splat = np.frombuffer(zlib.decompress(open(at("splat.bin"), "rb").read()), np.uint8).reshape(N, N, L).copy()
raw = zlib.decompress(open(at("height.bin"), "rb").read())
height = (np.cumsum(np.frombuffer(raw, "<u2").reshape(N + 1, N + 1).astype(np.int64), axis=1) & 0xFFFF) / 65535 * 700 - 60

r0, r1, c0, c1 = 0, int((-1250 + 4500) / D), 0, int((2250 + 4500) / D)        # the south-west
S = splat[r0:r1, c0:c1].astype(np.float32)
H = height[r0:r1, c0:c1].astype(np.float32)
z, x = np.mgrid[r0:r1, c0:c1].astype(np.float32) * D - 4500 + D / 2
dry = (S[..., SAND] + S[..., RED]) / 255


def noise(size, seed):
    """Smooth hills and hollows about `size` m across, evenly spread from 0 to 1."""
    g = np.random.default_rng(seed).normal(size=dry.shape).astype(np.float32)
    s = size / D / 2.6
    k = max(1, int(s / 3))
    small = ni.gaussian_filter(g[::k, ::k], s / k)
    big = ni.zoom(small, k, order=1)[:dry.shape[0], :dry.shape[1]]
    big = np.pad(big, ((0, dry.shape[0] - big.shape[0]), (0, dry.shape[1] - big.shape[1])), mode="edge")
    rank = np.interp(big, np.quantile(big[::7, ::7], np.linspace(0, 1, 65)), np.linspace(0, 1, 65))
    return rank.astype(np.float32)


# The dry country: its big patches, filled where roads, rock and villages lie in them.
body = ni.binary_opening(ni.gaussian_filter(dry, 3) > 0.45, iterations=3)
lab, n = ni.label(body)
size = np.bincount(lab.ravel())
size[0] = 0
body = ni.binary_closing(np.pad(size[lab] > 20000, 20), iterations=5)[20:-20, 20:-20]
gaps, n = ni.label(~body)                                                        # the oasis, a yard: no edge of the dry country
body |= np.isin(gaps, np.flatnonzero(np.bincount(gaps.ravel()) < 3000))
outside, nearest = ni.distance_transform_edt(~body, return_indices=True)
far = np.where(body, -ni.distance_transform_edt(body), outside) * D             # m outside the edge; below 0 inside
# What breaks off is what lies nearest: red earth by the canyon, pale sand by the desert.
soft = lambda a: ni.gaussian_filter(a, 16)
red = soft(S[..., RED] * body) / np.maximum(soft((S[..., RED] + S[..., SAND]) * body), 1)
red = ni.gaussian_filter(np.where(body, red, red[tuple(nearest)]), 12)

gz, gx = np.gradient(ni.gaussian_filter(H, 3), D)
sunny = np.clip(gz * 2.2, -1, 1)
rise = np.clip((H - ni.gaussian_filter(H, 14)) / 2.5, -1, 1)
bend = (noise(260, 11) - 0.5) * 260
patch = noise(120, 12) * 0.5 + noise(41, 13) * 0.32 + noise(12, 14) * 0.18
hold = 0.5 + (patch - 0.5) * 2.1 - far / 330 + (noise(420, 15) - 0.5) * 1.1 + sunny * 0.25 + rise * 0.25
cover = np.clip((hold - 0.42) / 0.16, 0, 1)
cover = cover * cover * (3 - 2 * cover) * np.clip((620 - far) / 120, 0, 1)
pale = np.clip(1 - np.maximum(far, 0) / (560 + bend * 1.2), 0, 1)
pale = np.clip(pale * 1.35 + (noise(75, 16) - 0.5) * 0.7 * np.minimum(1, pale * 4), 0, 1)
# Green holds on along the brooks and by the sea.
water = [(q[0], q[2]) for rv in data.get("rivers") or [] for q in np.array(rv["flat"], float).reshape(-1, 4)]
wet = np.zeros_like(body)
for a, b in water:
    i, j = int((b + 4500) / D) - r0, int((a + 4500) / D) - c0
    if 0 <= i < wet.shape[0] and 0 <= j < wet.shape[1]:
        wet[i, j] = True
wet |= H < 0.3
damp = np.clip(1 - (ni.distance_transform_edt(~wet) * D - 12) / (50 + bend * 0.1), 0, 1)
cover, pale = cover * (1 - damp), pale * (1 - damp * 0.9)

turf = (S[..., GRASS] + S[..., MEADOW] + S[..., FOREST]) / 255
# The sand keeps its own paint; its green holes and edges may turn dry. Places inside it (the oasis, yards) keep their green.
mine = ((far > -45) & (far < 980)).astype(np.float32)
flat = np.zeros(L, np.float32)
flat[[MEADOW, PATH, FIELD, SAND]] = 0.26, 0.26, 0.28, 0.20
eye = np.eye(L, dtype=np.float32)
bare = eye[RED] * (0.62 * red)[..., None] + eye[PATH] * (0.14 * red)[..., None] + eye[SAND] * (1 - 0.76 * red)[..., None]
kept = S / 255
share = np.zeros_like(kept)
share[..., [GRASS, MEADOW, FOREST]] = kept[..., [GRASS, MEADOW, FOREST]]
share = share / np.maximum(turf, 0.01)[..., None]
ground = share * (1 - pale[..., None]) + flat * pale[..., None]
ground = ground * (1 - cover[..., None]) + bare * cover[..., None]
rest = kept.copy()
rest[..., [GRASS, MEADOW, FOREST]] *= (1 - mine)[..., None]
new = rest + ground * (turf * mine)[..., None]
change = (mine > 0) & (turf > 0.01) & ((pale > 0) | (cover > 0))
new = np.where(change[..., None], new, kept)
new = new / np.maximum(new.sum(-1, keepdims=True), 1e-4) * 255
out = np.clip(np.round(new), 0, 255).astype(np.uint8)
out = np.where(change[..., None], out, splat[r0:r1, c0:c1])
assert out.astype(int).sum(-1).min() > 200
moved = (np.abs(out.astype(int) - splat[r0:r1, c0:c1]).sum(-1) > 20).sum()
splat[r0:r1, c0:c1] = out
open(at("splat.bin"), "wb").write(zlib.compress(splat.tobytes(), 9))

# The woods open up toward the sand: trees give way to sagebrush (a leafy tree at a tenth of its size, which WorldBuilder.cs
# lays as brush), all of them on bare ground, and groves hold on among the dry grass.
T = np.frombuffer(zlib.decompress(open(at("trees.bin"), "rb").read()), "<f4").reshape(-1, 5).copy()
protos = world["protos"]
ti, tj = np.floor((T[:, 1] + 4500) / D).astype(int) - r0, np.floor((T[:, 0] + 4500) / D).astype(int) - c0
inside = (ti >= 0) & (ti < r1 - r0) & (tj >= 0) & (tj < c1 - c0)
ti, tj = np.clip(ti, 0, r1 - r0 - 1), np.clip(tj, 0, c1 - c0 - 1)
groves = noise(85, 17)[ti, tj] * 0.8 + np.random.default_rng(3783).random(len(T)) * 0.2
thin = np.clip(1.02 - np.maximum(far[ti, tj], 0) / 640, 0, 1) * (1 - damp[ti, tj])
turn = inside & (T[:, 3] >= 0.3) & change[ti, tj] & (far[ti, tj] > -20) & ((cover[ti, tj] > 0.4) | (groves < thin))
# The shade trees around a house stay.
homes = [(q["x"], q["z"]) for q in data["props"] if re.search("House|Barn|Cabin|Home|Shed|Shop|Store|Tent|Mission|Well|Stand|Silo|Bunk|Depot|Hut", q["m"])]
turn &= cKDTree(homes).query(T[:, :2])[0] >= 28
rng = np.random.default_rng(3784)
T[turn, 2] = rng.integers(0, 5, turn.sum())
T[turn, 3] = rng.uniform(0.07, 0.15, turn.sum())
open(at("trees.bin"), "wb").write(zlib.compress(T.astype("<f4").tobytes(), 9))

# Clumps of canyon grass in the dry belt, in loose groups, clear of ways, water and everything placed.
ways = [tuple(p) for key in ("roads", "lanes") for rd in data.get(key) or [] for a, b in zip(np.array(rd["flat"], float).reshape(-1, 2), np.array(rd["flat"], float).reshape(-1, 2)[1:])
        for p in a + (b - a) * np.linspace(0, 1, max(2, int(np.hypot(*(b - a)) / 4)))[:, None]]
things = [(p["x"], p["z"]) for p in data["props"]] + [(p["x"], p["z"]) for p in world["placeList"]] + water
away, off = cKDTree(things), cKDTree(ways)
rng = np.random.default_rng(3785)
spots, added = [], []
where = np.argwhere((far > 10) & (far < 420) & (pale > 0.35) & (turf > 0.6) & (np.hypot(gx, gz) < 0.35) & (noise(70, 18) > 0.62))
for k in rng.permutation(len(where)):
    r, c = where[k]
    px, pz = x[r, c] + rng.uniform(-1, 1), z[r, c] + rng.uniform(-1, 1)
    if any((px - a) ** 2 + (pz - b) ** 2 < 10 ** 2 for a, b in spots) or away.query((px, pz))[0] < 9 or off.query((px, pz))[0] < 7:
        continue
    spots.append((px, pz))
    s = float(rng.uniform(0.7, 1.3))
    i, j = int((pz + 4500) / D), int((px + 4500) / D)
    fz, fx = (pz + 4500) / D - i, (px + 4500) / D - j
    y = (height[i, j] * (1 - fx) + height[i, j + 1] * fx) * (1 - fz) + (height[i + 1, j] * (1 - fx) + height[i + 1, j + 1] * fx) * fz
    added.append({"m": "CanyonGrass", "x": round(float(px), 2), "y": round(float(y) - 0.04, 3), "z": round(float(pz), 2),
                  "r": round(float(rng.uniform(0, 360)), 1), "s": [round(s, 2)] * 3, "col": 0, "c": MARK})
    if len(added) >= 420:
        break
data["props"] += added
json.dump(data, open(at("props.json"), "w", encoding="utf-8"))
print(f"dry line: {moved} cells repainted, {turn.sum()} trees now sagebrush, {len(added)} clumps of dry grass")
