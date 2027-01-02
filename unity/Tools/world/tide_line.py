"""The main beach's tide line (B1984). shore_life.py dressed the harbors, the lighthouse and the cove; the long beach by the pier, with
the chairs and umbrellas, was one blank sheet of sand. Its sand is damp along the water now, and a broken line of weed and shells lies
where the last tide turned. Clear of the chairs, the boats and the pier. Done once (marker -23 in "c"), after smooth_shore.py:
python3 -I tide_line.py <Assets/World/Data>"""
import json, math, os, sys, zlib
import numpy as np
from scipy import ndimage as ni

at = lambda name: os.path.join(sys.argv[1], name)
data = json.load(open(at("props.json"), encoding="utf-8"))
props = data["props"]
MARK = -23
if any(p.get("c") == MARK for p in props):
    print("tide line: already there")
    sys.exit()
CX, CZ, REACH = -1690.0, 1950.0, 330.0
N, D, MEADOW, PATH, FOREST, BEACH = 3840, 9000.0 / 3840, 1, 2, 4, 6
H = (np.cumsum(np.frombuffer(zlib.decompress(open(at("height.bin"), "rb").read()), "<u2").reshape(N + 1, N + 1).astype(np.int64), axis=1) & 0xFFFF) / 65535.0 * 700.0 - 60.0
S = np.frombuffer(zlib.decompress(open(at("splat.bin"), "rb").read()), np.uint8).reshape(N, N, 10).copy()
rng = np.random.default_rng(1991)


def ground(x, z):
    fx, fz = (x + 4500) / D, (z + 4500) / D
    i, j = int(fz), int(fx)
    u, v = fx - j, fz - i
    return float((H[i, j] * (1 - u) + H[i, j + 1] * u) * (1 - v) + (H[i + 1, j] * (1 - u) + H[i + 1, j + 1] * u) * v)


i0, i1, j0, j1 = (int((v + 4500) / D) for v in (CZ - REACH, CZ + REACH, CX - REACH, CX + REACH))
Z, X = np.mgrid[i0:i1, j0:j1] * D - 4500 + D / 2
y = (H[i0:i1, j0:j1] + H[i0 + 1:i1 + 1, j0:j1] + H[i0:i1, j0 + 1:j1 + 1] + H[i0 + 1:i1 + 1, j0 + 1:j1 + 1]) / 4
lump = lambda size: (lambda f: (f - f.min()) / (f.max() - f.min()))(ni.gaussian_filter(rng.uniform(0, 1, y.shape), size / D))
w = S[i0:i1, j0:j1].astype(float)
sand = (w[..., BEACH] > 90) * np.clip((REACH - np.hypot(X - CX, Z - CZ)) / 60, 0, 1)
dry = ni.distance_transform_edt(y > 0.06) * D                                      # m from the water: the beach is too flat to go by height
turn = 8.5 + 5.5 * (lump(26) - 0.5) + 2.4 * (lump(9) - 0.5)
damp = np.clip((5.5 + 2.5 * lump(12) - dry) / 4, 0, 1) * 0.3 * sand
weed = np.clip(1 - abs(dry - turn) / 1.9, 0, 1) * np.clip(lump(6) * 2.6 - 0.9, 0, 1) * 0.4 * sand
take = w[..., BEACH].copy()
a, b = np.rint(take * damp), np.rint(take * (1 - damp) * weed)
w[..., BEACH] -= a + b
w[..., PATH] += a
w[..., FOREST] += b
assert w.max() < 256
S[i0:i1, j0:j1] = w.astype(np.uint8)

gz, gx = np.gradient(ni.gaussian_filter(dry, 2), D)
near = [(p["x"], p["z"], 3.2 if p["m"].startswith(("BeachChair", "BeachUmbrella")) else 2.2) for p in props if abs(p["x"] - CX) < REACH + 10 and abs(p["z"] - CZ) < REACH + 10 and p["m"] != "Pier"]
near += [(p["x"], p["z"], 9.0) for p in props if p["m"] == "Pier"]
near += [(q["x"], q["z"], 3.0) for key in ("people", "markers", "portals") for q in data.get(key) or [] if "x" in q and "z" in q]
near = np.array(near)
new, laid = [], []
spots = np.argwhere((abs(dry - turn) < 1.5) & (sand > 0.5) & (dry > 2))
rng.shuffle(spots)
for i, j in spots:
    x, z = X[i, j] + rng.uniform(-0.9, 0.9), Z[i, j] + rng.uniform(-0.9, 0.9)
    kind = "SeaWrack" if rng.uniform() < 0.68 else "ShellScatter"
    room = 4.6 if kind == "SeaWrack" else 3.4
    if any(math.hypot(x - q[0], z - q[1]) < room for q in laid) or (np.hypot(near[:, 0] - x, near[:, 1] - z) < near[:, 2]).any():
        continue
    if kind == "SeaWrack" and rng.uniform() < 0.3:                               # gaps: the sea leaves weed in heaps, not in a rope
        laid.append((x, z))
        continue
    along = math.degrees(math.atan2(-gx[i, j], -gz[i, j]))                        # its length lies along the water
    k = rng.uniform(0.75, 1.15)
    sink = 0.015 if kind == "SeaWrack" else 0.01
    new.append({"m": kind, "x": round(float(x), 2), "y": round(ground(x, z) - sink, 2), "z": round(float(z), 2), "r": round((along + rng.uniform(-14, 14) + 180 * int(rng.integers(2))) % 360, 1),
                "s": [round(float(k), 2)] * 3, "col": 0, "c": MARK})
    laid.append((x, z))
props += new
json.dump(data, open(at("props.json"), "w", encoding="utf-8"))
open(at("splat.bin"), "wb").write(zlib.compress(S.tobytes(), 9))
print("tide line: %d pieces" % len(new))
