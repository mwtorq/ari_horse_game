"""The snow country's edge (B1984, build 3766). From the air the snow in the south-east lay on the summer grass like a cut
piece of paper: one clean outline, straight for a kilometer behind the Frozen Lake, and the lake beyond it in a perfect white
ring on a green lawn. Snow now breaks up over some 300 m, as it does where it melts: it holds on in hollows and on slopes that
face north, and leaves the sunny ones first. Between the last patches the grass is tawny, still flat from the winter, and
turns green over the next few hundred meters. The snow reaches around the Frozen Lake to the mountains behind it.
Leafy trees there give way to pines. Of the ground only grass, meadow and woodland floor change. Paths, fields, rock and sand keep their paint. Low willows and fallen trunks
stand in the tawny belt; their mark (-15 in "c") stops a second run.
python3 -I snow_line.py <Assets/World/Data>
"""
import json, os, sys, zlib
import numpy as np
from scipy import ndimage as ni
from scipy.spatial import cKDTree

OUT = sys.argv[1]
at = lambda name: os.path.join(OUT, name)
MARK = -15
N, L = 3840, 10
D = 9000.0 / N
GRASS, MEADOW, PATH, FIELD, FOREST, SAND, BEACH, ROCK, SNOW, RED = range(L)
data = json.load(open(at("props.json"), encoding="utf-8"))
if any(p.get("c") == MARK for p in data["props"]):
    print("snow line: already there")
    sys.exit(0)
world = json.load(open(at("world.json"), encoding="utf-8"))
splat = np.frombuffer(zlib.decompress(open(at("splat.bin"), "rb").read()), np.uint8).reshape(N, N, L).copy()
raw = zlib.decompress(open(at("height.bin"), "rb").read())
height = (np.cumsum(np.frombuffer(raw, "<u2").reshape(N + 1, N + 1).astype(np.int64), axis=1) & 0xFFFF) / 65535 * 700 - 60

r0, r1, c0, c1 = 0, int((-700 + 4500) / D), int((1500 + 4500) / D), N            # the south-east
S = splat[r0:r1, c0:c1].astype(np.float32)
H = height[r0:r1, c0:c1].astype(np.float32)
z, x = np.mgrid[r0:r1, c0:c1].astype(np.float32) * D - 4500 + D / 2
white = S[..., SNOW] / 255


def noise(size, seed):
    """Smooth hills and hollows about `size` m across, evenly spread from 0 to 1."""
    g = np.random.default_rng(seed).normal(size=white.shape).astype(np.float32)
    s = size / D / 2.6
    k = max(1, int(s / 3))
    small = ni.gaussian_filter(g[::k, ::k], s / k)
    big = ni.zoom(small, k, order=1)[:white.shape[0], :white.shape[1]]
    big = np.pad(big, ((0, white.shape[0] - big.shape[0]), (0, white.shape[1] - big.shape[1])), mode="edge")
    rank = np.interp(big, np.quantile(big[::7, ::7], np.linspace(0, 1, 65)), np.linspace(0, 1, 65))
    return rank.astype(np.float32)


# The snow country: its one big patch, without the snowy mountain tops, filled where roads, rock and yards lie in it.
body = ni.gaussian_filter(white, 14) > 0.45
lab, n = ni.label(body)
home = lab[int((-3000 + 4500) / D) - r0, int((3000 + 4500) / D) - c0]
assert home, "no snow at the tundra"
body = ni.binary_fill_holes(ni.binary_closing(lab == home, iterations=30))
bend = (noise(210, 1) - 0.5) * 190
lake = np.hypot((x - 4010) / 1.25, z + 2735) < 245 + bend * 0.7                 # around the Frozen Lake, up to its mountains
body |= lake
far = np.where(body, -ni.distance_transform_edt(body), ni.distance_transform_edt(~body)) * D     # m outside the edge; below 0 inside

gz, gx = np.gradient(ni.gaussian_filter(H, 3), D)
sunny = np.clip(gz * 2.2, -1, 1)                                                 # the sun stands in the south: ground rising to the north faces it
hollow = np.clip((ni.gaussian_filter(H, 14) - H) / 2.5, -1, 1)
patch = noise(95, 2) * 0.5 + noise(34, 3) * 0.33 + noise(11, 4) * 0.17
hold = 0.5 + (patch - 0.5) * 2.1 - far / 270 + (noise(330, 5) - 0.5) * 0.9 - sunny * 0.35 + hollow * 0.25
cover = np.clip((hold - 0.44) / 0.12, 0, 1)
cover = cover * cover * (3 - 2 * cover)
cover = np.where(far < -190, 1, np.maximum(cover, np.clip((-90 - far) / 100, 0, 1)))

# What may change: turf, and the snow itself. Snow on the mountains' tops (not of the body) stays as it is.
turf = (S[..., GRASS] + S[..., MEADOW] + S[..., FOREST]) / 255
near = far < 520
mine = (near & (body | (far < 200) | (white < 0.3))).astype(np.float32)
free = (turf + np.where(far < 200, white, 0)) * mine
pale = np.clip(1 - np.maximum(far, 0) / (380 + bend * 1.3), 0, 1)                 # the tawny belt, green by some 400 m out
pale = np.clip(pale * 1.25 + (noise(60, 6) - 0.5) * 0.6 * np.minimum(1, pale * 4), 0, 1)
flat = np.zeros(L, np.float32)
flat[[MEADOW, PATH, FOREST, FIELD]] = 0.30, 0.36, 0.14, 0.20

kept = S / 255
turfy = np.zeros_like(kept)
turfy[..., [GRASS, MEADOW, FOREST]] = kept[..., [GRASS, MEADOW, FOREST]]
total = turfy.sum(-1, keepdims=True)
share = np.where(total > 0.02, turfy / np.maximum(total, 0.02), np.eye(L, dtype=np.float32)[MEADOW] * 0.7 + np.eye(L, dtype=np.float32)[GRASS] * 0.3)
ground = share * (1 - pale[..., None]) + flat * pale[..., None]
ground = ground * (1 - cover[..., None]) + np.eye(L, dtype=np.float32)[SNOW] * cover[..., None]
rest = kept.copy()
rest[..., [GRASS, MEADOW, FOREST]] *= (1 - mine)[..., None]
rest[..., SNOW] *= np.where(far < 200, 1 - mine, 1)
new = rest + ground * free[..., None]
change = (mine > 0) & (far > -260)
new = np.where(change[..., None], new, kept)
new = new / np.maximum(new.sum(-1, keepdims=True), 1e-4) * 255
out = np.clip(np.round(new), 0, 255).astype(np.uint8)
out = np.where(change[..., None], out, splat[r0:r1, c0:c1])
assert out.astype(int).sum(-1).min() > 200
moved = (np.abs(out.astype(int) - splat[r0:r1, c0:c1]).sum(-1) > 20).sum()
splat[r0:r1, c0:c1] = out
open(at("splat.bin"), "wb").write(zlib.compress(splat.tobytes(), 9))

# The woods there are pines: every tree on the snow and most in the tawny belt, fewer and fewer out to the green.
T = np.frombuffer(zlib.decompress(open(at("trees.bin"), "rb").read()), "<f4").reshape(-1, 5).copy()
protos = world["protos"]
leafy = np.array([n.startswith(("Tree", "Autumn")) for n in protos])[T[:, 2].astype(int)] & (T[:, 3] >= 0.3)
ti, tj = np.floor((T[:, 1] + 4500) / D).astype(int) - r0, np.floor((T[:, 0] + 4500) / D).astype(int) - c0
inside = (ti >= 0) & (ti < r1 - r0) & (tj >= 0) & (tj < c1 - c0)
ti, tj = np.clip(ti, 0, r1 - r0 - 1), np.clip(tj, 0, c1 - c0 - 1)
groves = noise(120, 8)[ti, tj]                                                   # leafy trees hold out in groves, not one by one
cold = np.clip(1.15 - np.maximum(far[ti, tj], 0) / 420, 0, 1)
turn = leafy & inside & change[ti, tj] & ((cover[ti, tj] > 0.4) | (groves < cold))
turn |= leafy & inside & (far[ti, tj] <= 0)
pines = [protos.index("PineA"), protos.index("PineB")]
T[turn, 2] = np.where(np.random.default_rng(3782).random(turn.sum()) < 0.5, *pines)
T[turn, 3] *= 1.2
open(at("trees.bin"), "wb").write(zlib.compress(T.astype("<f4").tobytes(), 9))

# Low willows and fallen trunks in the tawny belt, in loose groups, clear of ways, water and everything placed.
ways = [tuple(p) for key in ("roads", "lanes") for rd in data.get(key) or [] for a, b in zip(np.array(rd["flat"], float).reshape(-1, 2), np.array(rd["flat"], float).reshape(-1, 2)[1:])
        for p in a + (b - a) * np.linspace(0, 1, max(2, int(np.hypot(*(b - a)) / 4)))[:, None]]
water = [(q[0], q[2]) for rv in data.get("rivers") or [] for q in np.array(rv["flat"], float).reshape(-1, 4)]
things = [(p["x"], p["z"]) for p in data["props"]] + [(p["x"], p["z"]) for p in world["placeList"]] + water
away, off = cKDTree(things), cKDTree(ways)
rng = np.random.default_rng(3781)
spots, added = [], []
where = np.argwhere((far > 15) & (far < 240) & (cover < 0.2) & (turf > 0.6) & (np.hypot(gx, gz) < 0.35) & (noise(70, 7) > 0.62))
for k in rng.permutation(len(where)):
    r, c = where[k]
    px, pz = x[r, c] + rng.uniform(-1, 1), z[r, c] + rng.uniform(-1, 1)
    if any((px - a) ** 2 + (pz - b) ** 2 < 12 ** 2 for a, b in spots) or away.query((px, pz))[0] < 9 or off.query((px, pz))[0] < 7:
        continue
    spots.append((px, pz))
    wood = rng.random() < 0.16
    s = float(rng.uniform(0.8, 1.15) if wood else rng.uniform(0.55, 1.05))
    i, j = int((pz + 4500) / D), int((px + 4500) / D)
    fz, fx = (pz + 4500) / D - i, (px + 4500) / D - j
    y = (height[i, j] * (1 - fx) + height[i, j + 1] * fx) * (1 - fz) + (height[i + 1, j] * (1 - fx) + height[i + 1, j + 1] * fx) * fz
    added.append({"m": "DeadFall" if wood else "BankWillow", "x": round(float(px), 2), "y": round(float(y) - 0.04, 3), "z": round(float(pz), 2),
                  "r": round(float(rng.uniform(0, 360)), 1), "s": [round(s, 2)] * 3, "col": 0, "c": MARK})
    if len(added) >= 260:
        break
data["props"] += added
json.dump(data, open(at("props.json"), "w", encoding="utf-8"))
print(f"snow line: {moved} cells repainted, {turn.sum()} leafy trees now pines, {len(added)} willows and fallen trunks in the belt")
