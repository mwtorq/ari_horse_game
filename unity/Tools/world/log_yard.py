"""The logging camp worked in (B1984). Its sawmill, log decks and shed stood on clean lawn in an empty ring of grass. The
yard is now churned earth where logs are dragged and loaded, needle litter and grass where they are not; stumps of the felled
stand fill the clearing out to the trees, with heaps of limbs between them, and young pines come up along its edge.
Runs near the end of make_world.py; a second run finds the stumps and leaves everything as it is.
python3 -I log_yard.py <Assets/World/Data>
"""
import json, math, os, random, sys, zlib
import numpy as np
from scipy import ndimage as ni

OUT = sys.argv[1]
at = lambda name: os.path.join(OUT, name)
D, HALF, N, M = 9000.0 / 3840, 4500.0, 3841, 3840
GRASS, MEADOW, PATH, FOREST = 0, 1, 2, 4
data = json.load(open(at("props.json"), encoding="utf-8"))
props = data["props"]
if any(p["m"] == "Stumps" for p in props):
    print("log yard: already worked in")
    sys.exit(0)
C = json.load(open(at("world.json"), encoding="utf-8"))["places"]["logcamp"]
near = [p for p in props if math.hypot(p["x"] - C[0], p["z"] - C[1]) < 90]
mill = next(p for p in near if p["m"] == "Sawmill")
decks = [p for p in near if p["m"] == "LogPile"]
h = (np.cumsum(np.frombuffer(zlib.decompress(open(at("height.bin"), "rb").read()), "<u2").reshape(N, N).astype(np.int64), axis=1) & 0xFFFF) / 65535 * 700.0 - 60
T = np.frombuffer(zlib.decompress(open(at("trees.bin"), "rb").read()), "<f4").reshape(-1, 5)


def ground(x, z):
    fx, fz = (x + HALF) / D, (z + HALF) / D
    i, j = int(fz), int(fx)
    u, v = fx - j, fz - i
    return float((h[i, j] * (1 - u) + h[i, j + 1] * u) * (1 - v) + (h[i + 1, j] * (1 - u) + h[i + 1, j + 1] * u) * v)


ways = np.concatenate([np.array(r["flat"]).reshape(-1, 2)[:-1] + (np.diff(np.array(r["flat"]).reshape(-1, 2), axis=0)) * t
                       for r in data["roads"] + data["lanes"] for t in np.linspace(0, 1, 40)])
ways = ways[np.hypot(ways[:, 0] - C[0], ways[:, 1] - C[1]) < 140]
rng = random.Random(1420)
took, new, young = [], [], []
SIZE = {"Sawmill": 13.0, "LogPile": 6.5, "HomesteadShed": 7.0, "Campfire": 6.0, "FarmSign": 4.0}


def free(x, z, r):
    return (all(math.hypot(p["x"] - x, p["z"] - z) > r + SIZE.get(p["m"], 2.0) for p in near) and all(math.hypot(a - x, b - z) > r + c for a, b, c in took)
            and np.hypot(ways[:, 0] - x, ways[:, 1] - z).min() > r + 3.5 and np.hypot(T[:, 0] - x, T[:, 1] - z).min() > r + 1.0)


def scatter(model, many, lo, hi, r, gap):
    for _ in range(many * 40):
        if many == 0:
            break
        a, d = rng.uniform(0, math.tau), math.sqrt(rng.uniform(lo * lo, hi * hi))
        x, z = C[0] + d * math.cos(a), C[1] + d * math.sin(a)
        ys = [ground(x + u, z + v) for u in (-1.5, 0, 1.5) for v in (-1.5, 0, 1.5)]
        if not free(x, z, r) or max(ys) - min(ys) > 0.35:
            continue
        s = round(rng.uniform(0.85, 1.2), 3)
        new.append({"m": model, "x": round(x, 3), "y": round(min(ys), 3), "z": round(z, 3), "r": round(rng.uniform(0, 360), 1), "s": [s, s, s], "col": 2, "c": -1})
        took.append((x, z, r + gap))
        many -= 1


scatter("SlashPile", 5, 30, 58, 2.4, 9.0)
scatter("Stumps", 26, 20, 66, 2.6, 1.2)
for _ in range(600):                                                              # the edge of the stand, coming back
    if len(young) >= 34:
        break
    a, d = rng.uniform(0, math.tau), rng.uniform(42, 76)
    x, z = C[0] + d * math.cos(a), C[1] + d * math.sin(a)
    if free(x, z, 1.6):
        young.append((x, z, rng.choice((5, 6)), rng.uniform(0.3, 0.62), rng.uniform(0, 360)))
        took.append((x, z, 1.8))

S = np.frombuffer(zlib.decompress(open(at("splat.bin"), "rb").read()), np.uint8).reshape(M, M, 10).copy()
i0, i1, j0, j1 = (int(v) for v in ((C[1] - 95 + HALF) / D, (C[1] + 95 + HALF) / D, (C[0] - 95 + HALF) / D, (C[0] + 95 + HALF) / D))
X, Z = np.meshgrid((np.arange(j0, j1) + 0.5) * D - HALF, (np.arange(i0, i1) + 0.5) * D - HALF)
nrng = np.random.default_rng(1420)
wave = lambda s: (lambda q: q / q.std())(ni.gaussian_filter(nrng.normal(size=X.shape), s))
fine, broad = wave(1.3), wave(4.0)
step = lambda a, b, q: (lambda t: t * t * (3 - 2 * t))(np.clip((q - a) / (b - a), 0, 1))
earth = step(19, 9, np.hypot((X - mill["x"]) / 1.25, Z - mill["z"]) + 2.2 * fine + 2.0 * broad)           # around the mill
for p in decks:                                                                                            # and the drag trails to it
    ax, az, bx, bz = p["x"], p["z"], mill["x"], mill["z"]
    t = np.clip(((X - ax) * (bx - ax) + (Z - az) * (bz - az)) / ((bx - ax) ** 2 + (bz - az) ** 2), 0, 1)
    bow = 2.5 * np.sin(np.pi * t) * (1 if p["x"] < mill["x"] else -1)
    earth = np.maximum(earth, 0.9 * step(5.0, 1.6, np.hypot(X - ax - (bx - ax) * t - bow, Z - az - (bz - az) * t) + 0.9 * fine))
    earth = np.maximum(earth, 0.85 * step(8.5, 4.5, np.hypot((X - ax) / 1.3, Z - az) + 1.2 * fine))
litter = 0.62 * step(74, 50, np.hypot(X - C[0], Z - C[1]) + 5 * broad) * np.clip(0.55 + 0.3 * fine + 0.3 * broad, 0, 1)
for a, b, _ in took[:5]:
    litter = np.maximum(litter, 0.85 * step(4.5, 2.0, np.hypot(X - a, Z - b) + 0.7 * fine))
cur = S[i0:i1, j0:j1].astype(float)
for layer, want in ((FOREST, litter * (1 - earth)), (PATH, earth * np.clip(0.8 + 0.1 * fine, 0.5, 0.95))):
    give = cur[..., GRASS] + cur[..., MEADOW] + (cur[..., FOREST] if layer == PATH else 0)
    add = np.minimum(np.clip(want * 255 - cur[..., layer], 0, None), give)
    keep = np.where(give > 0, (give - add) / np.maximum(give, 1e-6), 1)
    for k in (GRASS, MEADOW) + ((FOREST,) if layer == PATH else ()):
        cur[..., k] *= keep
    cur[..., layer] += add
S[i0:i1, j0:j1] = np.clip(np.round(cur), 0, 255).astype(np.uint8)
open(at("splat.bin"), "wb").write(zlib.compress(S.tobytes(), 9))
props += new
json.dump(data, open(at("props.json"), "w", encoding="utf-8"))
open(at("trees.bin"), "wb").write(zlib.compress(np.concatenate([T, np.array(young, np.float32)]).astype("<f4").tobytes(), 9))
print("log yard: %d groups of stumps, %d heaps of limbs, %d young pines" % (sum(p["m"] == "Stumps" for p in new), sum(p["m"] == "SlashPile" for p in new), len(young)))
