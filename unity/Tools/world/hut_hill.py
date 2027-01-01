"""The Mountain Hut's hill (B1984, build 3748's pass still: the hut stood on a smooth gray bell 135 m high, straight up
out of the valley, and the lane to it ran into the bell's side at 65 degrees, so nobody could ride up). The hut keeps its
place on the map and now stands on a rocky spur 28 m over the valley: the lane climbs the spur's back at about 1 in 4,
its flanks fall away in gullies and crags, and pines and boulders gather around its foot. Changes height.bin, splat.bin,
trees.bin and the heights in props.json; runs in make_world.py after the brooks. A second run changes nothing:
python3 -I hut_hill.py <Assets/World/Data>
"""
import json, math, os, random, sys, zlib
import numpy as np

OUT = sys.argv[1]
FLOOR, HSCALE = -60.0, 700.0
at = lambda name: os.path.join(OUT, name)
data = json.load(open(at("props.json"), encoding="utf-8"))
HALF = float(data.get("half", 4500))
HUT = (4130.0, -1650.0)
LANE = ((3980.0, -1680.0), (4130.0, -1660.0))                     # the last leg of the pass road
UP, REACH = 28.0, 150.0
raw = zlib.decompress(open(at("height.bin"), "rb").read())
N = int(round((len(raw) / 2) ** 0.5))
q = np.cumsum(np.frombuffer(raw, "<u2").reshape(N, N).astype(np.int64), axis=1) & 0xFFFF
D = 2 * HALF / (N - 1)
i0, j0 = int((HUT[1] - 190 + HALF) / D), int((HUT[0] - 190 + HALF) / D)
K = int(380 / D) + 1
win = (slice(i0, i0 + K), slice(j0, j0 + K))
h = q[win] / 65535.0 * HSCALE + FLOOR
old = h.copy()
ci, cj = int(round((HUT[1] + HALF) / D)) - i0, int(round((HUT[0] + HALF) / D)) - j0
if h[ci, cj] < 150:
    left = [p for p in data["props"] if math.hypot(p["x"] - HUT[0], p["z"] - HUT[1]) < 30 and p["y"] > h[ci, cj] + 60]
    for p in left:                                                # props.json came back from before the hill was lowered
        p["y"] = round(p["y"] - 192.822 + float(h[ci, cj]), 3)
    if left:
        json.dump(data, open(at("props.json"), "w", encoding="utf-8"))
    print("hut hill: already a spur, the yard at %.1f m; %d things set down on it" % (h[ci, cj], len(left)))
    sys.exit(0)
Z, X = np.mgrid[i0:i0 + K, j0:j0 + K]
X, Z = X * D - HALF, Z * D - HALF
R = np.hypot(X - HUT[0], Z - HUT[1])


def noise(wave, seed):
    """Smooth noise, -1 to 1, its lumps about `wave` meters across."""
    rs = np.random.RandomState(seed)
    n = int(K * D / wave) + 4
    g = rs.uniform(-1, 1, (n, n))
    u, v = (X - X[0, 0]) / wave + 1, (Z - Z[0, 0]) / wave + 1
    a, b = np.floor(v).astype(int), np.floor(u).astype(int)
    fv, fu = v - a, u - b
    fv, fu = fv * fv * (3 - 2 * fv), fu * fu * (3 - 2 * fu)
    return (g[a, b] * (1 - fu) + g[a, b + 1] * fu) * (1 - fv) + (g[a + 1, b] * (1 - fu) + g[a + 1, b + 1] * fu) * fv


step = lambda a, b, t: np.clip((t - a) / (b - a), 0, 1) ** 2 * (3 - 2 * np.clip((t - a) / (b - a), 0, 1))
# 1. The valley floor as it would lie without the bell: filled in from the ground around it.
wet = np.full(X.shape, 1e9)                                      # meters from the river's water, along the north foot
level = np.zeros(X.shape)
for rv in data["rivers"]:
    f = np.array(rv["flat"], np.float64).reshape(-1, 4)
    for p in f[np.hypot(f[:, 0] - HUT[0], f[:, 2] - HUT[1]) < 240]:
        o = np.hypot(X - p[0], Z - p[2]) - p[3]
        level = np.where(o < wet, p[1], level)
        wet = np.minimum(wet, o)
hole = (R < 128) & (wet > 5.0)                                    # the river keeps its bed and its banks
h = np.where((R < 136) & (wet <= 5.0), np.minimum(h, level + 0.9 + 0.22 * np.maximum(wet, 0)), h)      # the bell's foot had stood in the bank
base = h.copy()
base[hole] = float(np.median(h[(R > 128) & (R < 136)]))
for _ in range(9000):
    base[1:-1, 1:-1] = np.where(hole[1:-1, 1:-1], 0.25 * (base[:-2, 1:-1] + base[2:, 1:-1] + base[1:-1, :-2] + base[1:-1, 2:]), base[1:-1, 1:-1])
base += hole * (1.6 * noise(38, 11) + 0.7 * noise(15, 12)) * step(128, 100, R) * step(5, 25, wet)
# 2. The spur: its back carries the lane, the yard is level, and its flanks fall at about 45 degrees.
(ax, az), (bx, bz) = LANE
l = math.hypot(bx - ax, bz - az)
t = np.clip(((X - ax) * (bx - ax) + (Z - az) * (bz - az)) / (l * l), 0, 1)
off = np.hypot(X - ax - t * (bx - ax), Z - az - t * (bz - az))
foot = float(h[int(round((az + HALF) / D)) - i0, int(round((ax + HALF) / D)) - j0])
top = foot + UP
along = np.clip((t * l - 16.0) / (l - 28.0), 0, 1)            # it starts where the valley ends, and is up at the yard's edge
crest = foot + UP * (along * 0.9 + 0.1 * step(0, 1, along))
side = np.minimum(off - 5.0, np.where(t > 0.5, R - 17.0 + 4.0 * noise(13, 21), 1e9))
side = np.maximum(side, 0)
slope = 0.95 + 0.45 * noise(46, 31) + 0.2 * noise(19, 32)
spur = crest - slope * side * (0.55 + 0.45 * step(0, 14, side))
# 3. Gullies and crags: noise drawn out downhill, the way water cuts a slope, and broken ledges across it.
k = 7.0
body = np.maximum(spur, base) + np.log1p(np.exp(-np.abs(spur - base) / (k / 2))) * (k / 2)       # the foot runs out into the valley
gz, gx = np.gradient(body, D)
m = np.maximum(np.hypot(gx, gz), 1e-4)
ux, uz = gx / m, gz / m
raw_n = np.abs(noise(11, 41)) * 1.4 - 0.45 + 0.5 * noise(6, 42)
streak, px, pz = np.zeros_like(body), X.copy(), Z.copy()
for way in (1, -1):
    px, pz = X.copy(), Z.copy()
    for _ in range(9):
        a = np.clip(np.rint((pz - Z[0, 0]) / D).astype(int), 0, K - 1)
        b = np.clip(np.rint((px - X[0, 0]) / D).astype(int), 0, K - 1)
        streak += raw_n[a, b]
        px, pz = px + way * ux[a, b] * 2.4, pz + way * uz[a, b] * 2.4
streak /= max(float(streak[R < 110].std()), 1e-6)
steep = step(4, 14, wet) * step(0.35, 0.85, m) * step(0.0, 9.0, side) * step(REACH, REACH - 30, R)
ledge = np.abs(((body + 2.5 * noise(24, 51)) / 6.5) % 1.0 - 0.5) * 2                            # a bench every 6.5 m or so
new = body + steep * (2.1 * np.clip(streak, -1.8, 1.8) + 1.7 * (ledge - 0.5) + 0.9 * noise(5, 52))
new = np.where(side <= 0, np.where(R < 17, top, crest), new)
keep = step(REACH, REACH - 22, R)
new = old * (1 - keep) + new * keep
new = np.where(wet <= 5.0, h, new)
far = R > 128                                                     # outside the bell only the spur's own foot may add
new = np.where(far & (spur < base - 8), old, new)
h = new
ground = lambda x, z: _bil(h, x, z)


def _bil(a, x, z):
    fx, fz = (x - X[0, 0]) / D, (z - Z[0, 0]) / D
    i, j = int(fz), int(fx)
    u, v = fx - j, fz - i
    return float((a[i, j] * (1 - u) + a[i, j + 1] * u) * (1 - v) + (a[i + 1, j] * (1 - u) + a[i + 1, j + 1] * u) * v)


q[win] = np.round(np.clip((h - FLOOR) / HSCALE, 0, 1) * 65535).astype(np.int64)
d = q.copy()
d[:, 1:] = np.diff(q, axis=1)
open(at("height.bin"), "wb").write(zlib.compress(np.ascontiguousarray((d & 0xFFFF).astype("<u2")).tobytes(), 9))
# 4. Whatever stood there goes with the ground.
set_ = 0
for key in ("props", "inns", "markers", "landmarks", "people", "shops"):
    for p in data.get(key) or []:
        if isinstance(p, dict) and "y" in p and "x" in p and math.hypot(p["x"] - HUT[0], p["z"] - HUT[1]) < REACH:
            p["y"] = round(p["y"] + ground(p["x"], p["z"]) - _bil(old, p["x"], p["z"]), 3)
            set_ += 1
# 5. Paint: bare rock where it is steep, turf and forest floor where it is not, the lane and the yard as they were.
GRASS, MEADOW, PATH, FOREST, ROCK, L = 0, 1, 2, 4, 7, 10
sp = np.frombuffer(zlib.decompress(open(at("splat.bin"), "rb").read()), np.uint8)
S = int(round((len(sp) / L) ** 0.5))
sp = sp.reshape(S, S, L).copy()
C = 2 * HALF / S
gz, gx = np.gradient(h, D)
m = np.hypot(gx, gz)
cells = sp[i0:i0 + K - 1, j0:j0 + K - 1]                          # the paint and height grids share their step
mid = lambda a: (a[:-1, :-1] + a[1:, :-1] + a[:-1, 1:] + a[1:, 1:]) / 4
M, RR, n1, n2 = mid(m), mid(R), mid(noise(17, 61)), mid(noise(7, 62))
rock = step(0.42, 0.8, M + 0.16 * n1 + 0.1 * n2)
forest = (1 - rock) * np.clip(0.25 + 0.45 * n1, 0, 0.6)
meadow = (1 - rock - forest) * np.clip(0.35 + 0.4 * n2, 0, 1)
want = np.zeros(cells.shape)
want[..., ROCK], want[..., FOREST], want[..., MEADOW] = rock, forest, meadow
want[..., GRASS] = 1 - rock - forest - meadow
lane = np.maximum(step(4.6, 2.2, mid(off)), step(13.0, 7.5, RR + 2.5 * n2))
want *= (1 - lane)[..., None]
want[..., PATH] += lane
blend = (step(146, 122, RR + 6 * n1) * step(4, 9, mid(wet)))[..., None]
mix = cells / np.maximum(cells.sum(-1, keepdims=True), 1) * (1 - blend) + want * blend
out = np.round(mix * 255).astype(np.int64)
top_layer = out.argmax(-1)
np.put_along_axis(out, top_layer[..., None], np.take_along_axis(out, top_layer[..., None], -1) + (255 - out.sum(-1, keepdims=True)), -1)
sp[i0:i0 + K - 1, j0:j0 + K - 1] = np.clip(out, 0, 255).astype(np.uint8)
open(at("splat.bin"), "wb").write(zlib.compress(sp.tobytes(), 9))
# 6. Pines on the ledges and around the foot, boulders under the crags.
rng = random.Random(4130)
trees = np.frombuffer(zlib.decompress(open(at("trees.bin"), "rb").read()), np.float32).reshape(-1, 5)
near = trees[np.hypot(trees[:, 0] - HUT[0], trees[:, 1] - HUT[1]) < 190]
spots, fresh = [(float(a[0]), float(a[1])) for a in near], []
pine = near[(near[:, 2] == 5) | (near[:, 2] == 6)]
size = float(np.median(pine[:, 3])) if len(pine) else 0.7
tries = 0
slope_at = lambda x, z: _bil(m, x, z)
def lane_off(x, z):
    t_ = max(0.0, min(1.0, ((x - ax) * (bx - ax) + (z - az) * (bz - az)) / (l * l)))
    return math.hypot(x - ax - t_ * (bx - ax), z - az - t_ * (bz - az))
while len(fresh) < 330 and tries < 9000:
    tries += 1
    a, r = rng.uniform(0, 2 * math.pi), 142 * math.sqrt(rng.random())
    x, z = HUT[0] + r * math.cos(a), HUT[1] + r * math.sin(a)
    if r < 24 or _bil(wet, x, z) < 6 or lane_off(x, z) < 8 or slope_at(x, z) > 0.75 or any((x - s[0]) ** 2 + (z - s[1]) ** 2 < 22 for s in spots):
        continue
    if slope_at(x, z) > 0.5 and rng.random() < 0.7:
        continue
    spots.append((x, z))
    fresh.append((x, z, rng.choice((5, 5, 6)), size * rng.uniform(0.55, 1.15), rng.uniform(0, 2 * math.pi)))
trees = np.vstack([trees, np.array(fresh, np.float32)])
open(at("trees.bin"), "wb").write(zlib.compress(np.ascontiguousarray(trees.astype("<f4")).tobytes(), 9))
json.dump(data, open(at("props.json"), "w", encoding="utf-8"))
line = [ground(ax + (bx - ax) * k_ / 60, az + (bz - az) * k_ / 60) for k_ in range(61)]
print("hut hill: yard at %.1f m (was %.1f), lane climbs %.0f m, steepest 1 in %.1f; %d things set down with the ground, %d pines" % (
    ground(*HUT), _bil(old, *HUT), line[-1] - line[0], (l / 60) / max(abs(b_ - a_) for a_, b_ in zip(line, line[1:])), set_, len(fresh)))
