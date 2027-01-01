"""Ravines and bare rock on the mountains (B1984, build 3756, the mountain pass: every mountain was a smooth gray dome, like
a pile of dough). Real slopes are cut by water: gullies run straight down them, join smaller ones on the way and leave
ridges between. This cuts four sizes of gully (190, 90, 42 and 20 m apart) down every long slope, deeper the steeper it is, and
bares the rock where the new faces are steep. Places, roads, lanes, brooks, the shore and the red canyons (which have rock
walls of their own) keep their ground. Changes height.bin and splat.bin; a second run finds the gullies there and stops:
python3 -I mountain_ravines.py <Assets/World/Data>
"""
import json, math, os, sys, zlib
import numpy as np

OUT = sys.argv[1]
FLOOR, HSCALE, HALF = -60.0, 700.0, 4500.0
at = lambda name: os.path.join(OUT, name)
raw = zlib.decompress(open(at("height.bin"), "rb").read())
N = int(round((len(raw) / 2) ** 0.5))
q = np.cumsum(np.frombuffer(raw, "<u2").reshape(N, N).astype(np.int64), axis=1) & 0xFFFF
h = (q / 65535.0 * HSCALE + FLOOR).astype(np.float32)
D = 2 * HALF / (N - 1)
data = json.load(open(at("props.json"), encoding="utf-8"))


def blur(a, metres):
    """A soft average about `metres` wide: three running means each way."""
    r = max(1, int(round(metres / D / 2)))
    for axis in (0, 1):
        for _ in range(3):
            p = np.pad(a, [(r + 1, r) if k == axis else (0, 0) for k in (0, 1)], mode="edge").astype(np.float64).cumsum(axis)
            a = ((p[2 * r + 1:] - p[:-2 * r - 1]) if axis == 0 else (p[:, 2 * r + 1:] - p[:, :-2 * r - 1])).astype(np.float32) / (2 * r + 1)
    return a


smooth = lambda a, lo, hi: (lambda t: t * t * (3 - 2 * t))(np.clip((a - lo) / (hi - lo), 0, 1))
# ---- where: long slopes, away from everything that was placed or graded
keep = np.ones((N, N), np.float32)
idx = lambda v: (v + HALF) / D


def spare(x, z, full, fade):
    """No cutting within `full` metres of a point, all of it past `fade`."""
    r = int(fade / D) + 2
    ci, cj = int(idx(z)), int(idx(x))
    i0, i1, j0, j1 = max(0, ci - r), min(N, ci + r + 1), max(0, cj - r), min(N, cj + r + 1)
    if i0 >= i1 or j0 >= j1:
        return
    zz, xx = np.mgrid[i0:i1, j0:j1]
    d = np.hypot(xx - idx(x), zz - idx(z)) * D
    np.minimum(keep[i0:i1, j0:j1], smooth(d, full, fade), out=keep[i0:i1, j0:j1])


for p in data["props"]:
    spare(p["x"], p["z"], 22.0 * max(1.0, min(2.5, p["s"][0])), 70.0 * max(1.0, min(2.0, p["s"][0])))
for key in ("signs", "people", "portals", "inns", "markers", "mapPlaces", "landmarks", "shops"):
    for p in data.get(key) or []:
        if isinstance(p, dict) and "x" in p and "z" in p:
            spare(p["x"], p["z"], 30.0, 80.0)
for key, n in (("roads", 2), ("lanes", 2), ("rivers", 4)):
    for rd in data.get(key) or []:
        f = rd["flat"]
        pts = [(f[k], f[k + (2 if n == 4 else 1)], f[k + 3] if n == 4 else 4.0) for k in range(0, len(f) - n + 1, n)]
        for a, b in zip(pts, pts[1:]):
            steps = max(1, int(math.hypot(b[0] - a[0], b[1] - a[1]) / 8))
            for s in range(steps + 1):
                t = s / steps
                spare(a[0] + (b[0] - a[0]) * t, a[1] + (b[1] - a[1]) * t, 9.0 + a[2], 46.0 + a[2])
world = json.load(open(at("world.json"), encoding="utf-8"))
for p in world.get("placeList") or []:
    if isinstance(p, dict) and "x" in p and "z" in p:
        spare(p["x"], p["z"], 35.0, 90.0)
xs = np.arange(N) * D - HALF
X, Z = np.meshgrid(xs.astype(np.float32), xs.astype(np.float32))
keep *= 1 - smooth(-np.maximum(np.abs(X - 680) - 900, np.abs(Z + 3450) - 1000), 0, 120)          # the red canyons
keep *= smooth(h, 6.0, 20.0)                                                                  # the shore and the sea floor
keep *= 1 - ((X > 2350) & (Z > 2350))                                                         # the city
keep *= smooth(HALF - np.maximum(np.abs(X), np.abs(Z)), 5.0, 60.0)                            # the seam with the mountains past the edge
base = blur(h, 46.0)
gz, gx = np.gradient(base, D)
slope = np.hypot(gx, gz)
mask = keep * smooth(slope, 0.16, 0.42)
fine = np.abs(h - blur(h, 26.0))
rough = float(np.median(fine[mask > 0.6]))
if rough > 0.5:
    print("mountain ravines: already cut (%.2f m)" % rough)
    sys.exit(0)


def gullies(hh, size, seed):
    """Waves `size` m apart across the slope, so their troughs run down it: each cell of a grid adds its own wave around
    a scattered middle, blended softly into its neighbors', which makes the gullies fork and join."""
    b = blur(hh, size * 0.5)
    az, ax = np.gradient(b, D)
    n = np.maximum(np.hypot(ax, az), 1e-4)
    sx, sz = -az / n, ax / n                                                # across the slope
    cell = size * 1.35
    px, pz = X / cell, Z / cell
    ix, iz = np.floor(px), np.floor(pz)
    top, tot = np.zeros_like(hh), np.zeros_like(hh)
    rng = np.random.default_rng(seed)
    table = rng.random((3, 512, 512)).astype(np.float32)
    for a in (-1, 0, 1):
        for c in (-1, 0, 1):
            ci, cj = (iz + a).astype(np.int32) & 511, (ix + c).astype(np.int32) & 511
            dx = px - (ix + c + table[0][ci, cj])
            dz = pz - (iz + a + table[1][ci, cj])
            w = np.exp(-2.6 * (dx * dx + dz * dz))
            top += w * np.cos(2 * math.pi * ((dx * sx + dz * sz) * cell / size + table[2][ci, cj] * 0.5))
            tot += w
    f = top / np.maximum(tot, 1e-5)
    return f - 0.22 * (1 - f * f)                                           # narrower ridges, wider troughs: cut down, not piled up


new = h.copy()
steep = np.minimum(slope, 0.9)
for size, deep, seed in ((190.0, 0.065, 4), (90.0, 0.15, 1), (42.0, 0.115, 2), (20.0, 0.085, 3)):
    new += gullies(new, size, seed) * deep * size * steep * mask
crag = np.random.default_rng(5).standard_normal((N, N)).astype(np.float32)          # broken rock on the steepest faces
crag = blur(crag, 9.0) - blur(crag, 24.0)
new += np.clip(crag / crag.std(), -2, 2) * 1.1 * mask * smooth(slope, 0.6, 1.0)
gz, gx = np.gradient(new, D)
now = np.hypot(gx, gz)
moved = np.abs(new - h)
q2 = np.clip(np.rint((new - FLOOR) / HSCALE * 65535.0), 0, 65535).astype(np.int64)
q2 = np.where(moved < 0.02, q, q2)
delta = np.diff(q2, axis=1, prepend=0) & 0xFFFF
open(at("height.bin"), "wb").write(zlib.compress(delta.astype("<u2").tobytes(), 9))

# ---- bare rock on the steep new faces, earth and snow lying in the troughs
S = np.frombuffer(zlib.decompress(open(at("splat.bin"), "rb").read()), np.uint8).reshape(N - 1, N - 1, 10).copy()
ROCK, PATH = 7, 2
cut = lambda a: a[:-1, :-1]
low = np.clip((blur(new, 30.0) - new) / 2.5, -1, 1)                          # 1 in a trough, -1 on a ridge
want = (smooth(now - 0.16 * low, 0.62, 1.0) * mask * 0.85)
want = cut(want) * (S[..., PATH] < 30)
have = S[..., ROCK] / 255.0
add = np.clip(want - have, 0, 1)
on = add > 0.03
W = S[on].astype(np.float32)
a = add[on][:, None]
rest = np.maximum(255.0 - W[:, ROCK:ROCK + 1], 1.0)
W2 = W * (1 - a * 255.0 / rest)
W2[:, ROCK] = W[:, ROCK] + a[:, 0] * 255.0
W2 = np.clip(np.rint(W2), 0, 255)
W2[np.arange(len(W2)), W2.argmax(1)] += W.sum(1) - W2.sum(1)
S[on] = np.clip(W2, 0, 255).astype(np.uint8)
open(at("splat.bin"), "wb").write(zlib.compress(S.tobytes(), 9))
print("mountain ravines: roughness %.2f to %.2f m, %.1f%% of the land cut, deepest change %.1f m, %d cells bared to rock"
      % (rough, float(np.median(np.abs(new - blur(new, 26.0))[mask > 0.6])), 100 * float((moved > 0.3).mean()), float(moved.max()), int(on.sum())))
