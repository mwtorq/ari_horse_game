"""The world's edge behind the city (B1984): from the Observation Tower the last 30 m of ground behind the city showed
as a bare gray rock rim, doubled by the mirrored land past the edge. Here that rim becomes a wooded bank: its rock
paint turns to grass and woodland floor, and a belt of trees stands on it.
Patches splat.bin and trees.bin; runs at the end of make_world.py and does the same thing each time:
python3 -I edge_green.py <Assets/World/Data>
"""
import json, os, sys, zlib
import numpy as np

OUT = sys.argv[1]
LAYERS, GRASS, MEADOW, FOREST, ROCK = 10, 0, 1, 4, 7
HALF = float(json.load(open(os.path.join(OUT, "props.json"), encoding="utf-8")).get("half", 4500))
FROM, BAND = 2450.0, 45.0                     # the city's corner of the world: x and z past FROM, the last BAND meters
raw = zlib.decompress(open(os.path.join(OUT, "splat.bin"), "rb").read())
S = int(round((len(raw) / LAYERS) ** 0.5))
splat = np.frombuffer(raw, np.uint8).reshape(S, S, LAYERS).copy()
D = 2 * HALF / S
a = int((FROM + HALF) / D)
I, J = np.mgrid[a:S, a:S]
X, Z = -HALF + (J + 0.5) * D, -HALF + (I + 0.5) * D
rim = (X > HALF - BAND) | (Z > HALF - BAND)
fade = np.clip((np.minimum(X, Z) - FROM) / 150.0, 0, 1)           # eases in, so the rim does not change at a line
cur = splat[a:S, a:S].astype(np.float64) / 255
move = np.where(rim, np.maximum(cur[..., ROCK] - (1 - fade), 0), 0)   # rock is capped, so a second run moves none
cur[..., ROCK] -= move
cur[..., FOREST] += move * 0.5
cur[..., GRASS] += move * 0.32
cur[..., MEADOW] += move * 0.18
changed = int((move > 0.02).sum())
if changed:
    splat[a:S, a:S] = np.round(cur / np.maximum(cur.sum(-1, keepdims=True), 1e-6) * 255).astype(np.uint8)
    open(os.path.join(OUT, "splat.bin"), "wb").write(zlib.compress(np.ascontiguousarray(splat).tobytes(), 9))

# the belt of trees: x, z, kind, scale, yaw, in the kinds that already grow in this corner
trees = np.frombuffer(zlib.decompress(open(os.path.join(OUT, "trees.bin"), "rb").read()), "<f4").reshape(-1, 5)
BELT = 32.0
inbelt = lambda x, z: ((x > HALF - BELT) | (z > HALF - BELT)) & (x > FROM + 100) & (z > FROM + 100) & (x < HALF - 1.5) & (z < HALF - 1.5)
have = int(inbelt(trees[:, 0], trees[:, 1]).sum())
added = 0
if have < 200:                                                     # planted already: leave it
    near = trees[(trees[:, 0] > FROM) & (trees[:, 1] > FROM)]
    kinds, counts = np.unique(near[:, 2], return_counts=True)
    kinds = kinds[np.argsort(-counts)][:3]
    rng = np.random.default_rng(1984)
    new = []
    for along in np.arange(FROM + 100, HALF - 1.5, 7.0):
        for depth in (4.0, 12.0, 21.0, 29.0):
            for edge in (0, 1):                                    # the north edge, then the east edge
                u = along + rng.uniform(-3, 3)
                v = HALF - depth + rng.uniform(-3, 2.5)
                x, z = (u, v) if edge == 0 else (v, u)
                if inbelt(x, z) and rng.random() < 0.85:
                    new.append((x, z, kinds[int(rng.integers(len(kinds)))], rng.uniform(0.9, 1.6), rng.uniform(0, 360)))
    trees = np.concatenate([trees, np.array(new, "<f4")])
    added = len(new)
    open(os.path.join(OUT, "trees.bin"), "wb").write(zlib.compress(trees.astype("<f4").tobytes(), 9))
print("edge green: %d cells repainted, %d trees planted" % (changed, added))
