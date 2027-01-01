"""Trees in the Ridge's open pasture (B1984, build 3738): from the air the pasture west of Ridge Vineyard was one flat
sheet of green 300 m across. Three hedgerows of trees now cross it and lone shade trees stand in it, as on grazed
land, clear of every road, building and the vines. Patches trees.bin; runs at the end of make_world.py:
python3 -I ridge_trees.py <Assets/World/Data>
It plants nothing when its first tree is already there, so a second run changes nothing.
"""
import json, math, os, sys, zlib
import numpy as np

OUT = sys.argv[1]
data = json.load(open(os.path.join(OUT, "props.json"), encoding="utf-8"))
HALF = float(data.get("half", 4500))
trees = np.frombuffer(zlib.decompress(open(os.path.join(OUT, "trees.bin"), "rb").read()), "<f4").reshape(-1, 5).copy()
raw = zlib.decompress(open(os.path.join(OUT, "splat.bin"), "rb").read())
S = int(round((len(raw) / 10) ** 0.5))
splat = np.frombuffer(raw, np.uint8).reshape(S, S, 10)
X0, X1, Z0, Z1 = 3110.0, 3335.0, -60.0, 340.0
rng = np.random.default_rng(3743)
want = []
# hedgerows: (from, to); a tree every 7 to 12 m with gaps, a little off the line
for (ax, az), (bx, bz) in (((3125, 60), (3300, 20)), ((3215, 35), (3240, 300)), ((3120, 215), (3330, 255))):
    ln, t = math.hypot(bx - ax, bz - az), 0.0
    while t < ln:
        if rng.random() > 0.18:
            want.append((ax + (bx - ax) * t / ln + rng.normal(0, 1.6), az + (bz - az) * t / ln + rng.normal(0, 1.6), rng.uniform(0.75, 1.15)))
        t += rng.uniform(7.0, 12.0)
for _ in range(34):                                                                           # lone shade trees and pairs
    x, z = rng.uniform(X0, X1), rng.uniform(Z0, Z1)
    want.append((x, z, rng.uniform(0.9, 1.3)))
    if rng.random() < 0.35:
        want.append((x + rng.uniform(5, 9), z + rng.uniform(-6, 6), rng.uniform(0.7, 1.0)))
near = [(p["x"], p["z"]) for p in data["props"] if X0 - 40 < p["x"] < X1 + 40 and Z0 - 40 < p["z"] < Z1 + 40]
segs = []
for rd in list(data.get("roads", [])) + list(data.get("lanes", []) or []) + list(data.get("rivers", []) or []):
    f = rd.get("flat", []) if isinstance(rd, dict) else []
    segs += [q for q in zip(f[0::2], f[1::2], f[2::2], f[3::2]) if min(q[0], q[2]) < X1 + 30 and max(q[0], q[2]) > X0 - 30 and min(q[1], q[3]) < Z1 + 30 and max(q[1], q[3]) > Z0 - 30]
def off(x, z, q):
    t = max(0.0, min(1.0, ((x - q[0]) * (q[2] - q[0]) + (z - q[1]) * (q[3] - q[1])) / max((q[2] - q[0]) ** 2 + (q[3] - q[1]) ** 2, 1e-6)))
    return math.hypot(x - q[0] - t * (q[2] - q[0]), z - q[1] - t * (q[3] - q[1]))
box = trees[(trees[:, 0] > X0 - 10) & (trees[:, 0] < X1 + 10) & (trees[:, 1] > Z0 - 10) & (trees[:, 1] < Z1 + 10)]
new = []
for x, z, sc in want:
    c = splat[int((z + HALF) / (2 * HALF) * S), int((x + HALF) / (2 * HALF) * S)]
    if int(c[0]) + int(c[1]) + int(c[3]) < 215:                                               # only on open grass
        continue
    if any(math.hypot(x - px, z - pz) < 12.0 for px, pz in near) or any(off(x, z, q) < 12.0 for q in segs):
        continue
    if len(box) and np.hypot(box[:, 0] - x, box[:, 1] - z).min() < 5.0:
        continue
    if any(math.hypot(x - n[0], z - n[1]) < 4.5 for n in new):
        continue
    new.append((x, z, float(rng.integers(0, 3)), sc, rng.uniform(0, 360)))
if new and len(box) and np.hypot(box[:, 0] - np.float32(new[0][0]), box[:, 1] - np.float32(new[0][1])).min() < 0.01:
    new = []
if new:
    trees = np.concatenate([trees, np.array(new, "<f4")])
    open(os.path.join(OUT, "trees.bin"), "wb").write(zlib.compress(trees.astype("<f4").tobytes(), 9))
print("ridge trees: %d trees planted in the pasture" % len(new))
