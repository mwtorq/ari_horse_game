"""Dry washes over the desert's flats (B1984): the sand country was one wide smooth pan with nothing for the eye to follow. Where rain
would run off the land, found from the heights themselves, there is now a shallow winding bed of clean pale sand between low cut banks,
small ones joining into bigger ones downhill, with a thin line of dry grass along them. No plant is added: the brush that stood in a bed or
near one stands on its banks, where the last water is. Clear of roads, buildings, ponds and everything placed.
Done once (flag "drywashes" in props.json): python3 -I dry_washes.py <Assets/World/Data>"""
import heapq, json, math, os, sys, zlib
import numpy as np
from scipy import ndimage

at = lambda name: os.path.join(sys.argv[1], name)
data = json.load(open(at("props.json"), encoding="utf-8"))
if data.get("drywashes"):
    print("dry washes: already there")
    sys.exit()
N, D = 3840, 9000.0 / 3840
T = np.frombuffer(zlib.decompress(open(at("trees.bin"), "rb").read()), "<f4").reshape(-1, 5).copy()
S = np.frombuffer(zlib.decompress(open(at("splat.bin"), "rb").read()), np.uint8).reshape(N, N, 10).copy()
V = (np.cumsum(np.frombuffer(zlib.decompress(open(at("height.bin"), "rb").read()), "<u2").reshape(N + 1, N + 1).astype(np.int64), axis=1) & 0xFFFF)
cell = lambda m: int((m + 4500) / D)
I0, I1, J0, J1 = cell(-4420), cell(-2150), cell(-4420), cell(2000)            # the dry south-west
h = (V[I0:I1, J0:J1] / 65535.0 * 700.0 - 60.0).astype(np.float32)
s = S[I0:I1, J0:J1]
R, C = h.shape
rng = np.random.default_rng(1986)


def waves(size):
    c = rng.random((R // size + 4, C // size + 4)).astype(np.float32)
    return ndimage.zoom(c, size, order=3)[:R, :C]


# ---- where the land may be cut: open sand, away from everything that stands or is laid there
free = np.ones((R, C), bool)


def block(x, z, r):
    i, j, k = int((z + 4500) / D) - I0, int((x + 4500) / D) - J0, int(math.ceil(r / D))
    if -k <= i < R + k and -k <= j < C + k:
        free[max(0, i - k):max(0, i + k + 1), max(0, j - k):max(0, j + k + 1)] = False


small = ("CanyonGrass", "Yucca", "DuneGrass")
for p in data["props"]:
    block(p["x"], p["z"], 6.0 if p["m"] in small else 24.0 if p["m"] in ("CanyonWall", "PlazaCobble") else 15.0)
for key in ("signs", "people", "portals", "inns", "markers", "mapPlaces", "landmarks", "shops", "zones"):
    for p in data.get(key) or []:
        if isinstance(p, dict) and "x" in p and "z" in p:
            block(p["x"], p["z"], 20.0)
for key in ("roads", "lanes", "rivers"):
    for rd in data.get(key) or []:
        f = rd.get("flat", []) if isinstance(rd, dict) else []
        step = 4 if key == "rivers" else 2
        pts = [(f[k], f[k + (2 if step == 4 else 1)], f[k + 3] + 16.0 if step == 4 else 14.0) for k in range(0, len(f) - step + 1, step)]
        for (a, b, r), (c, d, r2) in zip(pts, pts[1:]):
            n = max(1, int(math.hypot(c - a, d - b) / 4))
            for q in range(n + 1):
                block(a + (c - a) * q / n, b + (d - b) * q / n, r)
dry = ndimage.gaussian_filter(s[..., 5].astype(np.float32) + 0.55 * s[..., 9], 9) / 255
gz, gx = np.gradient(h, D)
open_ = np.clip((dry - 0.5) * 5, 0, 1) * np.clip((0.42 - ndimage.gaussian_filter(np.hypot(gx, gz), 3)) * 6, 0, 1) * (h > 3)
open_ *= np.clip((0.5 - ndimage.gaussian_filter(s[..., 9].astype(np.float32), 12) / 255) * 6, 0, 1)     # the red canyon floor has its own washes
open_ *= np.clip(ndimage.distance_transform_edt(free) * D / 14.0, 0, 1)
open_ = ndimage.gaussian_filter(open_.astype(np.float32), 2.0) * free

# ---- where the rain runs: hollows filled to their lip, every cell drains to the neighbor the water reaches first. On the level the way is
# easier here and harder there, so the beds wind and join; by the heights alone they ran over the pan as straight as streets.
g = ndimage.gaussian_filter(h, 3)[::2, ::2] + (waves(26)[::2, ::2] - 0.5) * 2.6 + (waves(9)[::2, ::2] - 0.5) * 0.9
r2, c2 = g.shape
hard = (0.004 * np.exp(5.5 * (0.5 * waves(7)[::2, ::2] + 0.3 * waves(17)[::2, ::2] + 0.2 * waves(3)[::2, ::2] - 0.5) * 2.0)).astype(float)
flood, down, seen, order, heap = g.copy(), np.full((r2, c2), -1, np.int64), np.zeros((r2, c2), bool), [], []
for i in range(r2):
    for j in (range(c2) if i in (0, r2 - 1) else (0, c2 - 1)):
        heapq.heappush(heap, (float(g[i, j]), i, j)); seen[i, j] = True
while heap:
    v, i, j = heapq.heappop(heap)
    order.append(i * c2 + j)
    for a, b in ((-1, 0), (1, 0), (0, -1), (0, 1), (-1, -1), (-1, 1), (1, -1), (1, 1)):
        y, x = i + a, j + b
        if 0 <= y < r2 and 0 <= x < c2 and not seen[y, x]:
            seen[y, x] = True; down[y, x] = i * c2 + j
            heapq.heappush(heap, (max(float(g[y, x]), v) + hard[y, x] * (1.414 if a and b else 1.0), y, x))
acc, flat_down = np.ones(r2 * c2), down.ravel()
for k in reversed(order):
    if flat_down[k] >= 0:
        acc[flat_down[k]] += acc[k]
# ---- the beds as lines, from each spring down, their corners worn round
AREA = (2 * D) ** 2
need = 34000.0 / AREA                                                           # 3.4 hectares of land above it make a wash
big = acc >= need
feeds = np.zeros(r2 * c2, bool)
src = np.nonzero(big)[0]
feeds[flat_down[src][flat_down[src] >= 0]] = True
beds, done = [], np.zeros(r2 * c2, bool)
for k in sorted(src[~feeds[src]], key=lambda q: -acc[q]):
    line = []
    while k >= 0:
        line.append(k)
        if done[k]:
            break
        done[k] = True
        k = flat_down[k]
    if len(line) > 12:
        beds.append(line)
deep, near, wide = np.zeros((R, C), np.float32), np.full((R, C), 1e3, np.float32), np.zeros((R, C), np.float32)
for line in beds:
    q = np.array(line)
    p = np.stack([(q // c2) * 2.0, (q % c2) * 2.0], 1)
    w = np.clip(1.5 + 1.25 * np.log2(acc[q] / need), 1.5, 5.6)                   # half the bed's width, meters
    last = p[-1].copy()
    for a in (0, 1):
        p[:, a] = ndimage.gaussian_filter1d(p[:, a], 2.6, mode="nearest")
    d = np.gradient(p, axis=0)
    d /= np.hypot(d[:, 0], d[:, 1])[:, None] + 1e-6
    swing = ndimage.gaussian_filter1d(rng.normal(0, 1, len(q)), 3.2, mode="nearest")
    swing *= (1.0 + 0.45 * w) / D / (swing.std() + 1e-6) * np.clip(np.minimum(np.arange(len(q)), np.arange(len(q))[::-1]) / 7.0, 0, 1)
    p = p + np.stack([-d[:, 1], d[:, 0]], 1) * swing[:, None]                  # and they swing from side to side as they go
    p[-1] = last
    pinch = ndimage.gaussian_filter1d(rng.normal(0, 1, len(q)), 2.5, mode="nearest")
    w = ndimage.gaussian_filter1d(w, 6, mode="nearest") * np.clip(1 + 0.32 * pinch / (pinch.std() + 1e-6), 0.5, 1.7) * np.clip(np.arange(len(q)) / 14.0, 0.25, 1)
    for (a, b), (c, d), wa, wb in zip(p[:-1], p[1:], w[:-1], w[1:]):
        k = 9
        i0, i1, j0, j1 = [int(v) for v in (max(0, min(a, c) - k), min(R, max(a, c) + k + 1), max(0, min(b, d) - k), min(C, max(b, d) + k + 1))]
        y, x = np.mgrid[i0:i1, j0:j1].astype(np.float32)
        t = np.clip(((y - a) * (c - a) + (x - b) * (d - b)) / max(1e-6, (c - a) ** 2 + (d - b) ** 2), 0, 1)
        away = np.hypot(y - a - t * (c - a), x - b - t * (d - b)) * D
        ww = wa + (wb - wa) * t
        n_, w_ = near[i0:i1, j0:j1], wide[i0:i1, j0:j1]
        less = away - ww < n_ - w_
        n_[less], w_[less] = away[less], ww[less]
out = near - wide + (waves(5) - 0.5) * 2.2                                      # meters outside the bed; its edge wanders
depth = np.clip(0.28 + 0.16 * wide, 0, 1.25) * np.clip(1 - (out - 0.2) / 3.2, 0, 1) ** 1.4 * open_
lip = 0.16 * np.exp(-((out - 4.6) / 1.8) ** 2) * open_ * (wide > 0)             # sand thrown up along the bank
new = h - depth + lip
touched = np.abs(new - h) > 0.01
part = V[I0:I1, J0:J1]
part[touched] = np.clip(np.round((new[touched] + 60.0) / 700.0 * 65535.0), 0, 65535).astype(np.int64)
# ---- paint
before = s.copy()
sandy = before[..., 5].astype(int) + before[..., 9]                              # a small pine is laid as a juniper where this is over 140
bed = np.clip(1 - (out + 0.3) / 1.6, 0, 1) * open_ * (wide > 0) * np.clip(2.6 * (0.6 * waves(5) + 0.4 * waves(3)) - 0.75, 0.08, 1)     # bars of sand lie in it
bank = np.exp(-((out - 1.9) / 1.3) ** 2) * open_ * (wide > 0) * (0.25 + 0.5 * waves(13).clip(0, 1))
green = np.exp(-((out - 6.5) / 4.0) ** 2) * open_ * (wide > 2.0) * np.clip((waves(21) - 0.35) * 2, 0, 1) * 0.36
f = s.astype(np.float32)
for amount, layer in ((green, 3), (bank * 0.75, 2), (bed * 0.5, 6)):
    f *= (1 - amount)[..., None]
    f[..., layer] += 255 * amount
on = (bed + bank + green) > 0.02
v = f[on]
v = np.floor(v)
v[np.arange(len(v)), v.argmax(1)] += s[on].sum(1) - v.sum(1)
s[on] = np.clip(v, 0, 255).astype(np.uint8)
# ---- the brush moves to the banks
iy, ix = ndimage.distance_transform_edt((wide == 0) | (near > 1.5), return_indices=True)[1]
moved = 0
taken = set((round(x), round(z)) for x, z in T[:, :2])
for n in np.nonzero((T[:, 0] > -4400) & (T[:, 0] < 1980) & (T[:, 1] > -4400) & (T[:, 1] < -2170))[0]:
    x, z, kind, size = T[n, :4]
    if not (kind <= 2 and size < 0.2 or 5 <= kind <= 6 and size < 0.4 and sandy[int((z + 4500) / D) - I0, int((x + 4500) / D) - J0] > 140):
        continue
    i, j = int((z + 4500) / D) - I0, int((x + 4500) / D) - J0
    if open_[i, j] < 0.3:
        continue
    a, b = iy[i, j], ix[i, j]                                                  # the nearest point of a bed
    far = math.hypot(a - i, b - j) * D
    half = float(wide[a, b])
    inside = far < half + 1.0
    if not inside and (far > 70 or rng.random() > 0.5):
        continue
    for _ in range(8):
        side = math.atan2(i - a, j - b) + rng.normal(0, 0.5) if far > 1 else rng.uniform(0, 2 * math.pi)
        reach = half + 1.6 + rng.exponential(2.6)
        px, pz = (b + J0 + 0.5) * D - 4500 + math.cos(side) * reach, (a + I0 + 0.5) * D - 4500 + math.sin(side) * reach
        u, v_ = int((pz + 4500) / D) - I0, int((px + 4500) / D) - J0
        if 0 <= u < R and 0 <= v_ < C and free[u, v_] and out[u, v_] > 0.9 and (kind < 5 or sandy[u, v_] > 160) and (round(px), round(pz)) not in taken:
            T[n, 0], T[n, 1] = px, pz
            taken.add((round(px), round(pz)))
            moved += 1
            break
for x, z, kind, size in T[:, :4]:                                                # the ground under a juniper stays sand, or it would be laid as a spruce
    i, j = int((z + 4500) / D) - I0, int((x + 4500) / D) - J0
    if kind >= 5 and size < 0.4 and 0 <= i < R and 0 <= j < C and sandy[i, j] > 140 and int(s[i, j, 5]) + int(s[i, j, 9]) <= 150:
        s[i, j] = before[i, j]
data["drywashes"] = len(beds)
row = np.diff(V, axis=1, prepend=0) & 0xFFFF
open(at("height.bin"), "wb").write(zlib.compress(row.astype("<u2").tobytes(), 9))
open(at("splat.bin"), "wb").write(zlib.compress(S.tobytes(), 9))
open(at("trees.bin"), "wb").write(zlib.compress(T.astype("<f4").tobytes(), 9))
json.dump(data, open(at("props.json"), "w", encoding="utf-8"))
print("dry washes: %d beds, %.1f km cut, deepest %.2f m, %d cells painted, %d plants moved to the banks" %
      (len(beds), ((out < 0) & (open_ > 0.3)).sum() * D * D / 6.0 / 1000, depth.max(), on.sum(), moved))
