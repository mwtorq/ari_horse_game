"""The bare rim between a dirt lane or yard and the lawn (B1984, build 3756's Ridge yard): no tufts grow there, and the
dry-grass drifts ran right up to the dirt, so every lane had a bright yellow-green outline. Beside dirt the dry grass now
gives way to plain grass and a little dark earth, a yard or two wide and uneven. Crop fields keep their own ground.
Changes splat.bin; runs after green_drifts.py in make_world.py: python3 -I lane_edges.py <Assets/World/Data>
Dry grass is only brought down to a level and dark earth up to one, so a second run changes nothing.
"""
import os, sys, zlib
import numpy as np

OUT = sys.argv[1]
GRASS, MEADOW, PATH, FIELD, FOREST, SAND, BEACH, ROCK, SNOW, RED = range(10)
path = os.path.join(OUT, "splat.bin")
raw = zlib.decompress(open(path, "rb").read())
S = int(round((len(raw) / 10) ** 0.5))
splat = np.frombuffer(raw, np.uint8).reshape(S, S, 10).copy()
dirt = splat[..., PATH]
near = dirt > 70                                                   # within two cells (under 5 m) of worn dirt
for _ in range(2):
    e = near.copy()
    e[1:] |= near[:-1]; e[:-1] |= near[1:]; e[:, 1:] |= near[:, :-1]; e[:, :-1] |= near[:, 1:]
    near = e
touch = np.zeros((S, S), bool)
touch[1:-1, 1:-1] = (dirt[:-2, 1:-1] > 70) | (dirt[2:, 1:-1] > 70) | (dirt[1:-1, :-2] > 70) | (dirt[1:-1, 2:] > 70) | (dirt[1:-1, 1:-1] > 25)
turf = splat[..., :4].astype(np.int32).sum(-1) - dirt + splat[..., FOREST]
fleck = np.random.default_rng(3758).random((S, S), np.float32)
other = splat[..., SAND].astype(np.int32) + splat[..., BEACH] + splat[..., ROCK] + splat[..., SNOW] + splat[..., RED]
ok = near & (dirt < 215) & (other < 25) & (splat[..., FIELD] < 185)
D = 9000.0 / S
for cx, cz in ((-1530.0, 2880.0), (-3350.0, 1500.0)):              # the two marshes' mud and sedge are reed_shores.py's
    i, j = np.ogrid[:S, :S]
    ok &= np.hypot((j + 0.5) * D - 4500 - cx, (i + 0.5) * D - 4500 - cz) > 345.0
cur = splat[ok].astype(np.int32)
t, f, on = turf[ok], fleck[ok], touch[ok]
take = np.maximum(0, cur[:, FIELD] - np.floor(t * np.where(on, 0.05, 0.16 + 0.12 * f)).astype(np.int32))
cur[:, FIELD] -= take
cur[:, GRASS] += take
need = np.where(on, np.maximum(0, np.floor(t * (0.14 + 0.2 * f)).astype(np.int32) - cur[:, FOREST]), 0)
for layer in (MEADOW, GRASS):
    give = np.minimum(need, cur[:, layer])
    cur[:, layer] -= give
    cur[:, FOREST] += give
    need = need - give
n = int((cur != splat[ok]).any(-1).sum())
if n:
    splat[ok] = cur.astype(np.uint8)
    open(path, "wb").write(zlib.compress(np.ascontiguousarray(splat).tobytes(), 9))
print("lane edges: %d cells of dry-grass rim beside dirt calmed (%.1f%% of the world)" % (n, 100.0 * n / S / S))
