"""The edge of the Old Quarry (B1984, build 3756): its bare rock ended on a ruler line across the meadow and a perfect half
circle up the hill, and grass was painted on the tall sheer face behind the benches. Now the sheer faces are rock, and turf
creeps back over the quarry's gentler sides in ragged tongues. The yard, the pit, the benches and the ramps stay bare.
Changes splat.bin; a second run changes nothing: python3 -I quarry_edge.py <Assets/World/Data>
"""
import os, sys, zlib
import numpy as np

OUT = sys.argv[1]
at = lambda name: os.path.join(OUT, name)
raw = zlib.decompress(open(at("height.bin"), "rb").read())
N = int(round((len(raw) / 2) ** 0.5))
h = -60.0 + (np.cumsum(np.frombuffer(raw, "<u2").reshape(N, N).astype(np.int64), axis=1) & 0xFFFF) / 65535.0 * 700.0
D = 9000.0 / (N - 1)
S = np.frombuffer(zlib.decompress(open(at("splat.bin"), "rb").read()), np.uint8).reshape(N - 1, N - 1, 10).copy()
GRASS, MEADOW, PATH, FOREST, ROCK = 0, 1, 2, 4, 7
CX, CZ, REACH = 1700.0, 3710.0, 190.0
xs = np.arange(N - 1) * D - 4500.0 + D / 2
i0, i1 = np.searchsorted(xs, [CZ - REACH, CZ + REACH])
j0, j1 = np.searchsorted(xs, [CX - REACH, CX + REACH])
X, Z = np.meshgrid(xs[j0:j1], xs[i0:i1])
gz, gx = np.gradient(h[i0:i1 + 1, j0:j1 + 1], D)
s = np.hypot(gx, gz)
steep = np.maximum.reduce([s[:-1, :-1], s[1:, :-1], s[:-1, 1:], s[1:, 1:]])
r = np.hypot(X - CX, Z - CZ)


def lumps(size, seed):
    t = np.random.default_rng(seed).random((65, 65))
    u, v = (X - CX + REACH) / size, (Z - CZ + REACH) / size
    a, b = np.floor(u).astype(int), np.floor(v).astype(int)
    f, g = u - a, v - b
    f, g = f * f * (3 - 2 * f), g * g * (3 - 2 * g)
    k = lambda i, j: t[j % 65, i % 65]
    return (k(a, b) * (1 - f) + k(a + 1, b) * f) * (1 - g) + (k(a, b + 1) * (1 - f) + k(a + 1, b + 1) * f) * g


w = S[i0:i1, j0:j1].astype(np.int64)
before = w.copy()
noise = 0.6 * lumps(34, 1) + 0.4 * lumps(11, 2)
# turf over the gentle sides: outside the yard (72 m from the middle), more of it the farther out, none on a bench's drop
side = np.clip((r - 74) / 46, 0, 1) * np.clip((0.62 - steep) / 0.25, 0, 1)
side = np.where((Z > CZ + 20) & (r < 131), 0.45 * side, side)                            # the benches themselves only get tufts
front = np.clip((CZ - 12 - Z) / 26, 0, 1) * np.clip((r - 46) / 22, 0, 1) * np.clip((0.62 - steep) / 0.25, 0, 1)
turf = np.clip((np.maximum(side, front) * 1.5 + noise - 1.02) / 0.22, 0, 1)
most = np.rint(255 * (1 - 0.93 * turf)).astype(np.int64)                                  # the most rock left there
give = np.maximum(w[..., ROCK] - most, 0) * (w[..., PATH] < 60)
give[give < 5] = 0
w[..., ROCK] -= give
w[..., GRASS] += give - give // 3
w[..., MEADOW] += give // 3
# sheer faces are bare
need = np.rint(235 * np.clip((steep - 0.95) / 0.3, 0, 1) * np.clip((175 - r) / 20, 0, 1)).astype(np.int64)
green = w[..., GRASS] + w[..., MEADOW] + w[..., FOREST]
take = np.minimum(np.maximum(need - w[..., ROCK], 0), green)
take[take < 5] = 0
for k in (GRASS, MEADOW, FOREST):
    part = np.minimum(w[..., k], take)
    w[..., k] -= part
    w[..., ROCK] += part
    take = take - part
changed = int((w != before).any(-1).sum())
if changed:
    S[i0:i1, j0:j1] = w.clip(0, 255).astype(np.uint8)
    open(at("splat.bin"), "wb").write(zlib.compress(S.tobytes(), 9))
print("quarry edge: %d cells of turf and bare face repainted" % changed)

# ---- what grows on the benches: young pines, as on the hill over them. Round leafy crowns on bare ledges read as lollipops
# (build 3765).
t = np.frombuffer(zlib.decompress(open(at("trees.bin"), "rb").read()), "<f4").reshape(-1, 5).copy()
far = np.hypot(t[:, 0] - CX, t[:, 1] - CZ)
leafy = ((far < 150) | (far < 200) & (t[:, 1] > CZ + 20)) & ~np.isin(t[:, 2], (5, 6))
if leafy.any():
    k = np.nonzero(leafy)[0]
    t[k, 2] = 5 + (k % 2)
    t[k, 3] = 0.34 + 0.3 * ((k * 7919) % 101) / 100.0
    open(at("trees.bin"), "wb").write(zlib.compress(t.tobytes(), 9))
print("quarry edge: %d leafy trees on the benches are young pines now" % int(leafy.sum()))
