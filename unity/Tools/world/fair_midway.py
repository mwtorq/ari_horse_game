"""The County Fair's midway (B1984). Six stalls stood in a row on open lawn. The ground between them and the ring is now the
fair's walk: three concession wagons across from the stalls with their backs to the ring's rail, strings of lamps and pennants
on poles over it from end to end, and grass trodden thin where the crowd goes, thickest along both rows of counters.
Runs near the end of make_world.py; a second run finds the wagons and leaves everything as it is.
python3 -I fair_midway.py <Assets/World/Data>
"""
import json, math, os, sys, zlib
import numpy as np
from scipy import ndimage as ni

OUT = sys.argv[1]
at = lambda name: os.path.join(OUT, name)
D, HALF, N, M = 9000.0 / 3840, 4500.0, 3841, 3840
GRASS, MEADOW, PATH = 0, 1, 2
data = json.load(open(at("props.json"), encoding="utf-8"))
props = data["props"]
if any(p["m"] == "FairWagon" for p in props):
    print("fair midway: already there")
    sys.exit(0)
F = json.load(open(at("world.json"), encoding="utf-8"))["places"]["fairground"]
stalls = sorted((p for p in props if p["m"] == "FairTent" and math.hypot(p["x"] - F[0], p["z"] - F[1]) < 95), key=lambda p: p["x"])
turn = math.radians(stalls[0]["r"] - 180)
U, V = np.array((math.cos(turn), -math.sin(turn))), np.array((math.sin(turn), math.cos(turn)))          # along the stalls; from the ring to the stalls
h = (np.cumsum(np.frombuffer(zlib.decompress(open(at("height.bin"), "rb").read()), "<u2").reshape(N, N).astype(np.int64), axis=1) & 0xFFFF) / 65535 * 700.0 - 60
ground = lambda x, z: float(ni.map_coordinates(h, [[(z + HALF) / D], [(x + HALF) / D]], order=1)[0])
spot = lambda u, v: (float(F[0] + u * U[0] + v * V[0]), float(F[1] + u * U[1] + v * V[1]))


def put(model, u, v, r, feet, col=2):
    x, z = spot(u, v)
    y = min(ground(*spot(u + a, v + b)) for a, b in feet)
    props.append({"m": model, "x": round(x, 3), "y": round(y, 3), "z": round(z, 3), "r": round((math.degrees(turn) + r) % 360, 2), "s": [1.0, 1.0, 1.0], "col": col, "c": -1})


wagons = [(-27.0, 34.4, 3.0), (-8.5, 34.1, -2.5), (46.0, 34.5, 2.0)]
for u, v, r in wagons:
    put("FairWagon", u, v, r, [(a, b) for a in (-2, 0, 2) for b in (-1, 1)])
for k in range(7):
    put("FairLights", -54 + 18 * k, 42.6, 0, [(0, -5.5), (0, 5.5)])

S = np.frombuffer(zlib.decompress(open(at("splat.bin"), "rb").read()), np.uint8).reshape(M, M, 10).copy()
i0, i1, j0, j1 = int((F[1] - 110 + HALF) / D), int((F[1] + 110 + HALF) / D), int((F[0] - 110 + HALF) / D), int((F[0] + 110 + HALF) / D)
gz, gx = (np.arange(i0, i1) + 0.5) * D - HALF, (np.arange(j0, j1) + 0.5) * D - HALF
X, Z = np.meshgrid(gx, gz)
u, v = (X - F[0]) * U[0] + (Z - F[1]) * U[1], (X - F[0]) * V[0] + (Z - F[1]) * V[1]
rng = np.random.default_rng(1852)
wave = lambda s: (lambda q: q / q.std())(ni.gaussian_filter(rng.normal(size=X.shape), s))
rag = wave(1.2) * 0.5 + wave(3.0) * 0.5
step = lambda a, b, q: (lambda t: t * t * (3 - 2 * t))(np.clip((q - a) / (b - a), 0, 1))
walk = step(-3.2, 2.4, 5.4 - np.abs(v - 42.4) + rag * 1.5) * step(-9, 6, 57 - np.abs(u) + rag * 5)        # the whole walk, ragged at its edges
much = walk * np.clip(0.5 + 0.17 * rag, 0.2, 0.8)
for (a, b, _) in wagons:
    much = np.maximum(much, 0.82 * step(3.6, 1.0, np.hypot((u - a) / 1.3, v - b - 3.0) + rag * 0.5))      # bare at each counter
for p in stalls:
    a, b = (p["x"] - F[0]) * U[0] + (p["z"] - F[1]) * U[1], (p["x"] - F[0]) * V[0] + (p["z"] - F[1]) * V[1]
    much = np.maximum(much, 0.8 * step(4.0, 1.2, np.hypot((u - a) / 1.4, v - b + 4.0) + rag * 0.5))
cur = S[i0:i1, j0:j1].astype(np.float64)
green = cur[..., GRASS] + cur[..., MEADOW]
add = np.minimum(np.clip(much * 255 - cur[..., PATH], 0, None), green)
keep = np.where(green > 0, (green - add) / np.maximum(green, 1e-6), 1)
cur[..., GRASS] *= keep
cur[..., MEADOW] *= keep
cur[..., PATH] += add
S[i0:i1, j0:j1] = np.clip(np.round(cur), 0, 255).astype(np.uint8)
open(at("splat.bin"), "wb").write(zlib.compress(S.tobytes(), 9))
json.dump(data, open(at("props.json"), "w", encoding="utf-8"))
print("fair midway: 3 wagons, 7 strings of lamps, %d cells trodden" % int((add > 5).sum()))
