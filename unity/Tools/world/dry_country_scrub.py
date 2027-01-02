"""Scrub over the whole dry country (B1984): sage_flats.py grew it only within 400 m of the places, so the red hills' tops, the benches
between the cliffs and the long flats were smooth bare ground from any distance. Sagebrush in uneven drifts, thicker at the foot of
slopes and in low ground where rain gathers, thin on the tops, with a juniper here and there. Clear of roads, water, buildings and every
picture's own view. Done once (flag "desertscrub" in props.json): python3 -I dry_country_scrub.py <Assets/World/Data>"""
import json, math, os, re, sys, zlib
import numpy as np
from scipy import ndimage

at = lambda name: os.path.join(sys.argv[1], name)
data = json.load(open(at("props.json"), encoding="utf-8"))
if data.get("desertscrub"):
    print("dry country scrub: already grown")
    sys.exit()
T = np.frombuffer(zlib.decompress(open(at("trees.bin"), "rb").read()), "<f4").reshape(-1, 5)
S = np.frombuffer(zlib.decompress(open(at("splat.bin"), "rb").read()), np.uint8).reshape(3840, 3840, 10)
h = (np.cumsum(np.frombuffer(zlib.decompress(open(at("height.bin"), "rb").read()), "<u2").reshape(3841, 3841).astype(np.int64), axis=1) & 0xFFFF) / 65535.0 * 700.0 - 60.0
N, D = 3840, 9000.0 / 3840
h = h[:N, :N].astype(np.float32)
dry = S[..., 5].astype(np.float32) + S[..., 9]
ok = (dry > 150) & (S[..., 2] < 60) & (S[..., 6] < 30) & (S[..., 8] < 20) & (h > 2)
ok &= ndimage.uniform_filter(dry, 41) > 105                                   # the dry country itself, not a sandy lane or a beach
gz, gx = np.gradient(h, D)
steep = np.hypot(gx, gz)
hillside = ok & (steep < 0.95)
ok &= steep < 0.72
busy = np.zeros((N, N), np.uint8)


def block(x, z, r):
    i, j, k = int((z + 4500) / D), int((x + 4500) / D), int(math.ceil(r / D))
    if 0 <= i < N and 0 <= j < N:
        busy[max(0, i - k):i + k + 1, max(0, j - k):j + k + 1] = 1


for p in data["props"]:
    block(p["x"], p["z"], {"CanyonWall": 9.0, "PlazaCobble": 20.0, "BluffLedge": 5.0}.get(p["m"], 1.0 if p["m"] in ("CanyonGrass", "Yucca", "DuneGrass", "RedSlab", "RedBoulders") else 6.0))
for key in ("signs", "people", "portals", "inns", "markers", "mapPlaces", "landmarks"):
    for p in data.get(key) or []:
        if isinstance(p, dict) and "x" in p and "z" in p:
            block(p["x"], p["z"], 7.0)
for key in ("roads", "lanes", "rivers"):
    for rd in data.get(key) or []:
        f = rd.get("flat", []) if isinstance(rd, dict) else []
        step = 4 if key == "rivers" else 2
        pts = [(f[k], f[k + (2 if step == 4 else 1)], f[k + 3] + 2.0 if step == 4 else 5.5) for k in range(0, len(f) - step + 1, step)]
        for (a, b, r), (c, d, r2) in zip(pts, pts[1:]):
            n = max(1, int(math.hypot(c - a, d - b) / 3))
            for q in range(n + 1):
                block(a + (c - a) * q / n, b + (d - b) * q / n, r)
code = open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "../../Assets/World/Editor/WorldBuilder.cs"), encoding="utf-8").read()
v = r"new Vector2\((-?[\d.]+)f, (-?[\d.]+)f\)"
for a, b, c, d in re.findall(v + r", " + v, code):                            # nothing within 12 m before a picture's camera
    a, b, c, d = map(float, (a, b, c, d))
    l = math.hypot(c - a, d - b) or 1
    for q in range(0, 13, 2):
        block(a + (c - a) * q / l, b + (d - b) * q / l, 1.5 + q * 0.35)
rng = np.random.default_rng(1985)


def waves(size):
    c = rng.random((N // size + 3, N // size + 3)).astype(np.float32)
    return ndimage.zoom(c, size, order=1)[:N, :N]


low = np.clip((ndimage.uniform_filter(h, 31) - h) / 5.0, -0.25, 1.0)         # lower than the land around it: rain gathers there
foot = np.clip(ndimage.maximum_filter(steep, 9) - 0.7, 0, 0.6) * (steep < 0.45)
drift = np.clip((waves(38) * 0.55 + waves(11) * 0.45 - 0.44) * 3.6, 0, 1)
hill = (S[..., 9] > 120) * np.clip((steep - 0.10) * 2.2, 0, 0.45)                # the red hills' own slopes, which stood quite bare
chance = drift * np.clip(0.34 + 0.45 * low + 0.7 * foot + hill, 0.10, 0.95)
free = ok & (busy == 0)
take = free & (rng.random((N, N)) < chance * 0.072)
I, J = np.nonzero(take)
new, used = [], set()
for i, j in zip(I, J):
    for k in range(1 + int(rng.random() ** 2 * 4)):                           # one bush, or a few together
        x = -4500 + (j + 0.5) * D + (rng.normal(0, 2.6) if k else 0)
        z = -4500 + (i + 0.5) * D + (rng.normal(0, 2.6) if k else 0)
        a, b = int((z + 4500) / D), int((x + 4500) / D)
        if max(abs(x), abs(z)) > 4330 or not free[a, b] or (int(x), int(z)) in used:
            continue
        used.add((int(x), int(z)))
        if k == 0 and rng.random() < (0.16 if hill[i, j] > 0.1 else 0.07):
            new.append((x, z, int(rng.integers(5, 7)), rng.uniform(0.17, 0.33), rng.uniform(0, 360)))
        else:
            new.append((x, z, int(rng.integers(0, 3)), rng.uniform(0.055, 0.15), rng.uniform(0, 360)))
# Junipers over the red hills in loose stands, the one plant there that is big enough to be seen from across the canyon.
stand = np.clip((waves(52) * 0.6 + waves(17) * 0.4 - 0.40) * 3.2, 0.05, 1) * (S[..., 9] > 110) * np.where(steep > 0.45, 1.8, 1.0)
I, J = np.nonzero(hillside & (busy == 0) & (rng.random((N, N)) < stand * 0.016))
got = {}
for i, j in zip(I, J):
    x, z = -4500 + (j + rng.random()) * D, -4500 + (i + rng.random()) * D
    cell = (int(x // 8), int(z // 8))
    if max(abs(x), abs(z)) > 4330 or any((cell[0] + a, cell[1] + b) in got for a in (-1, 0, 1) for b in (-1, 0, 1)):
        continue
    got[cell] = 1
    new.append((x, z, int(rng.integers(5, 7)), rng.uniform(0.15, 0.34), rng.uniform(0, 360)))
T = np.concatenate([T, np.array(new, np.float32)])
data["desertscrub"] = len(new)
json.dump(data, open(at("props.json"), "w", encoding="utf-8"))
open(at("trees.bin"), "wb").write(zlib.compress(T.astype("<f4").tobytes(), 9))
print("dry country scrub: %d plants, %d junipers, over %.1f sq km" % (len(new), sum(n[2] > 4 for n in new), ok.mean() * 81))
