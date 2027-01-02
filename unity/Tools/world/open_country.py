"""Trees and brush in the open green country (B1984, build 3769: between the woods lay miles of even lawn, at the Ridge Vineyard
most of all). Spinneys of a dozen trees and single field trees stand where no tree grew for 60 m and more, and broken hedges of
brush run along the country roads and lanes. None near the ranch, a place, a crop field, a spring or anything placed.
Flag "opencountry" in props.json, which a second run finds: python3 -I open_country.py <Assets/World/Data>
"""
import json, math, os, re, sys, zlib
import numpy as np
from scipy.ndimage import distance_transform_edt
from scipy.spatial import cKDTree

OUT = sys.argv[1]
at = lambda name: os.path.join(OUT, name)
data = json.load(open(at("props.json"), encoding="utf-8"))
if data.get("opencountry"):
    print("open country: already there")
    sys.exit(0)
world = json.load(open(at("world.json"), encoding="utf-8"))
T = np.frombuffer(zlib.decompress(open(at("trees.bin"), "rb").read()), "<f4").reshape(-1, 5)
H = (np.cumsum(np.frombuffer(zlib.decompress(open(at("height.bin"), "rb").read()), "<u2").reshape(3841, 3841).astype(np.int64), axis=1) & 0xFFFF) / 65535.0 * 700.0 - 60.0
S = np.frombuffer(zlib.decompress(open(at("splat.bin"), "rb").read()), np.uint8).reshape(3840, 3840, 10)
D = 9000.0 / 3840
green = (S[..., 0].astype(int) + S[..., 1] > 215)
gz, gx = np.gradient(H, D)
steep = np.hypot(gx, gz)[:-1, :-1]
bare = np.ones((3840, 3840), bool)
ij = np.clip(((T[:, :2] + 4500) / D).astype(int), 0, 3839)
bare[ij[:, 1], ij[:, 0]] = False
lone = distance_transform_edt(bare) * D                                            # how far the nearest tree is
inner = distance_transform_edt(green) * D                                          # how far the green goes on

lines = []
for key in ("roads", "lanes"):
    for rd in data.get(key) or []:
        f = np.array(rd["flat"], float).reshape(-1, 2)
        s = np.concatenate(([0], np.cumsum(np.hypot(*np.diff(f, axis=0).T))))
        d = np.arange(0, s[-1], 2.0)
        if len(d) > 10:
            lines.append(np.stack((np.interp(d, s, f[:, 0]), np.interp(d, s, f[:, 1])), 1))
roads = cKDTree(np.vstack(lines))
SMALL = ("BankWillow", "Reeds", "ReedBelt", "ReedBed", "DuneGrass", "FernPatch", "BankGravel", "BrookStones", "Bramble", "MarramClump")
solid = cKDTree([(p["x"], p["z"]) for p in data["props"] if p["m"] not in SMALL] + [(q["x"], q["z"]) for key in ("people", "markers", "portals", "inns", "signs") for q in data.get(key) or [] if isinstance(q, dict) and "x" in q and "z" in q])
places = [(q["x"], q["z"]) for q in world["placeList"]] + [(q["x"], q["z"]) for q in data["mapPlaces"]]
apart = cKDTree(places)
cams = re.findall(r'new Vector2\((-?[\d.]+)f, (-?[\d.]+)f\), new Vector2\((-?[\d.]+)f, (-?[\d.]+)f\)', open(os.path.join(OUT, "../Editor/WorldBuilder.cs"), encoding="utf-8").read())
cams = np.array(cams, float)                                                       # the check pictures: nothing right in front of a lens
look = cams[:, 2:] - cams[:, :2]
look /= np.maximum(np.hypot(*look.T), 1e-6)[:, None]
fields = [f["flat"] if isinstance(f, dict) else f for f in data.get("fields") or []]
fields = np.array([f[:5] for f in fields], float)


def free(x, z, road=11.0, prop=8.0, place=60.0, deep=6.0):
    if max(abs(x), abs(z)) > 4250 or math.hypot(x, z) < 560:
        return False
    i, j = int((z + 4500) / D), int((x + 4500) / D)
    if not green[i, j] or inner[i, j] < deep or steep[i, j] > 0.8 or not 1.5 < H[i, j] < 130:
        return False
    if roads.query((x, z))[0] < road or solid.query((x, z))[0] < prop or apart.query((x, z))[0] < place:
        return False
    d = np.array((x, z)) - cams[:, :2]
    on, off = (d * look).sum(1), np.abs(d[:, 0] * look[:, 1] - d[:, 1] * look[:, 0])
    if ((np.hypot(*d.T) < 9) | ((on > 0) & (on < 42) & (off < 3 + on * 0.35))).any():
        return False
    d = np.array((x, z)) - fields[:, :2]
    c, s = np.cos(fields[:, 4]), np.sin(fields[:, 4])
    for s_ in (s, -s):                                                              # whichever way the angle is counted
        if ((np.abs(d[:, 0] * c + d[:, 1] * s_) < fields[:, 2] + 7) & (np.abs(d[:, 1] * c - d[:, 0] * s_) < fields[:, 3] + 7)).any():
            return False
    return True


there = {}


def room(x, z, r):
    a, b = int(x // 8), int(z // 8)
    if any(math.hypot(q[0] - x, q[1] - z) < r for i in (-1, 0, 1) for j in (-1, 0, 1) for q in there.get((a + i, b + j), ())):
        return False
    there.setdefault((a, b), []).append((x, z))
    return True


for x, z in T[:, :2]:
    there.setdefault((int(x // 8), int(z // 8)), []).append((x, z))
leafy = T[(T[:, 2] < 5) & (T[:, 3] >= 0.5)]
rng = np.random.default_rng(3478)
new = []


def plant(x, z, k, gap, **keep):
    if free(x, z, **keep) and room(x, z, gap):
        kin = leafy[rng.integers(len(leafy))]
        new.append((x, z, kin[2], float(kin[3]) * k, rng.uniform(0, 360)))


# spinneys and field trees
told = []
step = 62.0
for a in np.arange(-4200, 4200, step):
    for b in np.arange(-4200, 4200, step):
        x, z = a + rng.uniform(0, step), b + rng.uniform(0, step)
        i, j = int((z + 4500) / D), int((x + 4500) / D)
        if lone[i, j] < 38 or not free(x, z, road=16.0, prop=14.0, place=70.0):
            continue
        r = rng.random()
        if r < 0.36:                                                                # a field tree, full grown
            plant(x, z, rng.uniform(0.85, 1.1), 8)
        elif r < 0.66 and lone[i, j] > 48:                                          # a spinney: big in the middle, brush at the edge
            wide, long, turn = rng.uniform(7, 15), rng.uniform(1.2, 2.3), rng.uniform(0, math.pi)
            for _ in range(int(wide * 1.5)):
                u, v = rng.normal(0, 0.55, 2)
                q = math.hypot(u, v)
                p, w = u * wide * long, v * wide
                plant(x + p * math.cos(turn) - w * math.sin(turn), z + p * math.sin(turn) + w * math.cos(turn),
                      (rng.uniform(0.75, 1.05) if q < 0.7 else rng.uniform(0.32, 0.6)), 5.0 if q < 0.7 else 3.4)
            told.append((x, z))
        elif r < 0.76:                                                              # brush that the cattle left
            for _ in range(rng.integers(2, 5)):
                plant(x + rng.normal(0, 4.5), z + rng.normal(0, 4.5), rng.uniform(0.28, 0.42), 2.6)
fieldy = len(new)
# hedges along the roads and lanes, broken and uneven, with a tree grown up out of them here and there
for line in lines:
    for side in (-1, 1):
        k = int(rng.uniform(0, 30))
        while k < len(line) - 4:
            run = int(rng.uniform(9, 34))
            if rng.random() < 0.42:
                off = rng.uniform(8.5, 11.5)
                q = float(k)
                while q < min(k + run, len(line) - 3):
                    n = int(q)
                    t = line[min(len(line) - 1, n + 3)] - line[max(0, n - 3)]
                    L = math.hypot(*t)
                    if 2 < L < 14:
                        t /= L
                        x, z = line[n] + np.array((-t[1], t[0])) * side * (off + rng.normal(0, 0.7)) + t * rng.uniform(-0.6, 0.6)
                        big = rng.random() < 0.10
                        plant(x, z, rng.uniform(0.6, 0.9) if big else rng.uniform(0.24, 0.42), 4.0 if big else 2.1, road=8.0, prop=7.0, place=38.0, deep=2.0)
                    q += rng.uniform(1.1, 2.3)
            k += run + int(rng.uniform(12, 45))
T = np.vstack((T, np.array(new, "<f4")))
open(at("trees.bin"), "wb").write(zlib.compress(T.astype("<f4").tobytes(), 9))
data["opencountry"] = len(new)
json.dump(data, open(at("props.json"), "w", encoding="utf-8"))
print("open country: %d trees in %d spinneys and alone, %d in hedges" % (fieldy, len(told), len(new) - fieldy))
