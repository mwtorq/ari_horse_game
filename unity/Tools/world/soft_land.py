"""Land without stamped shapes (B1984). Every village, farm and homestead stood on a level disc with a sharp round rim, and
the river's valley was two flat planes folded at each of its points. Here each disc's edge wanders and the ground runs out
from it in one soft curve, and the valley's sides get spurs and hollows that grow with the distance from the water. What
stands on the ground keeps its ground; plants, stones and fence rails near it move up or down with theirs. The water's edge
stays as it is. The note "softland" in props.json stops a second run.
python3 -I soft_land.py <Assets/World/Data>
"""
import json, os, sys, zlib
import numpy as np
from scipy import ndimage as ni
from scipy import sparse as sp
from scipy.sparse.linalg import spsolve
from scipy.spatial import cKDTree

OUT = sys.argv[1]
at = lambda name: os.path.join(OUT, name)
D, HALF, N = 9000.0 / 3840, 4500.0, 3841
GOES = ("BrookStones", "Reeds", "ReedBed", "ReedBelt", "Cattails", "BankWillow", "FernPatch", "DeadFall", "BeachRock", "DuneGrass", "CanyonGrass", "Driftwood", "FenceRail",
        "YardShrubA", "YardShrubB", "Bramble", "Sunflower", "HayStack", "SaltPatch", "BlackberryRow")
BIG = ("House", "Barn", "Shop", "Store", "Church", "Chapel", "Mill", "Silo", "Hall", "Stable", "Hut", "Tower", "Cabin", "Inn", "Lodge", "Depot", "School", "Station", "Tent", "Ruin", "Wall")
KEEP = ("city", "icelake", "quarry", "lake", "ranch", "igloos", "mine", "cave", "trapper", "lighthouse", "ruins")
data = json.load(open(at("props.json"), encoding="utf-8"))
if data.get("softland"):
    print("soft land: already done")
    sys.exit(0)
places = {k: v for k, v in json.load(open(at("world.json"), encoding="utf-8"))["places"].items() if isinstance(v, list) and len(v) > 1}
q0 = np.cumsum(np.frombuffer(zlib.decompress(open(at("height.bin"), "rb").read()), "<u2").reshape(N, N).astype(np.int64), axis=1) & 0xFFFF
h0 = q0 / 65535 * 700.0 - 60
h = h0.copy()
rng = np.random.default_rng(1961)
smooth = lambda a, b, v: (lambda t: t * t * (3 - 2 * t))(np.clip((v - a) / (b - a), 0, 1))


def noise(shape, sigma):
    n = ni.gaussian_filter(rng.normal(size=shape), sigma)
    return n / max(n.std(), 1e-9)


def span(g, free):
    """The smoothest surface over the free cells between what is held around them: the one that bends least."""
    free = free.copy()
    free[:2], free[-2:], free[:, :2], free[:, -2:] = False, False, False, False
    idx, cells, W = np.full(g.size, -1), np.flatnonzero(free), g.shape[1]
    idx[cells] = np.arange(len(cells))
    sten = {0: 20, 1: -8, -1: -8, W: -8, -W: -8, W + 1: 2, W - 1: 2, -W + 1: 2, -W - 1: 2, 2: 1, -2: 1, 2 * W: 1, -2 * W: 1}
    rows, cols, vals, rhs, gr = [], [], [], np.zeros(len(cells)), g.ravel()
    for s, v in sten.items():
        t = idx[cells + s]
        ok = t >= 0
        rows.append(np.flatnonzero(ok)); cols.append(t[ok]); vals.append(np.full(ok.sum(), float(v)))
        rhs[~ok] -= v * gr[cells + s][~ok]
    A = sp.csc_matrix((np.concatenate(vals), (np.concatenate(rows), np.concatenate(cols))), shape=(len(cells),) * 2)
    new = g.copy()
    new.ravel()[cells] = spsolve(A, rhs)
    return new


# what stands on the ground: nothing under it moves
pin = np.zeros((N, N), bool)
disk = {r: np.hypot(*np.mgrid[-r:r + 1, -r:r + 1]) <= r + 0.3 for r in (2, 3, 6)}


def hold(x, z, r):
    i, j = int(round((z + HALF) / D)), int(round((x + HALF) / D))
    if 7 < i < N - 8 and 7 < j < N - 8:
        pin[i - r:i + r + 1, j - r:j + r + 1] |= disk[r]


big = lambda p: p.get("col") in (2, 5) or any(b in p["m"] for b in BIG) or max(p["s"]) > 5
for p in data["props"]:
    if big(p):
        hold(p["x"], p["z"], 6)
for key in ("people", "markers", "inns", "shops", "portals"):
    for p in data.get(key) or []:
        if isinstance(p, dict) and "x" in p and "z" in p:
            hold(p["x"], p["z"], 2)

firm = pin.copy()                                                            # in the valleys only these hold the ground; the rest goes with it
for p in data["props"]:
    if p["m"] not in GOES and not big(p):
        hold(p["x"], p["z"], 2)

# the water and its banks
runs = []
water = np.zeros((N, N), bool)
for rv in data["rivers"]:
    f = np.array(rv["flat"], float).reshape(-1, 4)
    pts = [f[:1]]
    for a, b in zip(f, f[1:]):
        k = max(1, int(np.hypot(b[0] - a[0], b[2] - a[2]) / 4))
        pts.append(a + (b - a) * (np.arange(1, k + 1) / k)[:, None])
    pts = np.concatenate(pts)
    if len(pts) > 100 and np.ptp(f[:, 1]) > 0.5:
        runs.append(pts)
    for x, y, z, w in pts:
        r = int((w + 9) / D) + 1
        i, j = int((z + HALF) / D), int((x + HALF) / D)
        a, b = slice(max(0, i - r), i + r + 2), slice(max(0, j - r), j + r + 2)
        gz, gx = np.ogrid[a.start:min(N, a.stop), b.start:min(N, b.stop)]
        water[a, b] |= np.hypot(gz - (z + HALF) / D, gx - (x + HALF) / D) < (w + 9) / D
pin |= water | (h < 1.2)
firm |= water | (h < 1.2)

# 1. the level discs
flat = (ni.maximum_filter(h, 3) - ni.minimum_filter(h, 3)) < 0.03
flat = ni.binary_opening(flat & (h > 0.3), iterations=2)
lab, n = ni.label(flat)
area, boxes, discs = np.bincount(lab.ravel()), ni.find_objects(lab), 0
for c in np.argsort(-area):
    if c == 0 or area[c] < 340:
        continue
    m = lab[boxes[c - 1]] == c
    ci, cj = ni.center_of_mass(m)
    cx, cz = (cj + boxes[c - 1][1].start) * D - HALF, (ci + boxes[c - 1][0].start) * D - HALF
    name = min(places, key=lambda q: np.hypot(places[q][0] - cx, places[q][1] - cz))
    if np.hypot(places[name][0] - cx, places[name][1] - cz) > 32 or name.startswith(KEEP):
        continue
    G = 36
    a, b = (slice(max(3, s.start - G), min(N - 3, s.stop + G)) for s in boxes[c - 1])
    core = ni.binary_fill_holes(ni.binary_dilation(lab[a, b] == c, iterations=1))
    out, inn = ni.distance_transform_edt(~core) * D, ni.distance_transform_edt(core) * D
    wander = noise(core.shape, 7) * 0.7 + noise(core.shape, 3) * 0.3
    eats = np.clip(3.5 + 5 * wander, 0, 11) * (0 if name in ("town", "showgrounds") else 1)
    free = ((inn > 0) & (inn < eats)) | ((out > 0) & (out < np.clip(46 + 13 * noise(core.shape, 9), 24, 74)))
    free &= ~pin[a, b]
    lump = noise(core.shape, 9) * 0.22 + noise(core.shape, 4.5) * 0.05
    g = h[a, b]
    new = span(g, free)
    new += lump * smooth(0, 14, ni.distance_transform_edt(free) * D)
    if np.abs(new - g).max() > 3.2:                                            # cut into a mountain's side: it stays as it was
        continue
    h[a, b] = new
    discs += 1

# 2. the valleys: the land as it would be with no water in it, and a valley worn into that
level = ni.binary_opening((ni.maximum_filter(h, 3) - ni.minimum_filter(h, 3)) < 0.03, iterations=3) & (h > 0.3)
spurs = 0
for pts in runs:
    R = 320
    i0, i1 = max(0, int((pts[:, 2].min() - R + HALF) / D)), min(N, int((pts[:, 2].max() + R + HALF) / D))
    j0, j1 = max(0, int((pts[:, 0].min() - R + HALF) / D)), min(N, int((pts[:, 0].max() + R + HALF) / D))
    z, x = np.mgrid[i0:i1, j0:j1] * D - HALF
    d, k = cKDTree(pts[:, [0, 2]]).query(np.c_[x.ravel(), z.ravel()], distance_upper_bound=R)
    hit = np.isfinite(d).reshape(x.shape)
    d, k = np.where(hit.ravel(), d, 0).reshape(x.shape), np.where(hit.ravel(), k, 0).reshape(x.shape)
    g = h[i0:i1, j0:j1].copy()
    off = d - pts[k, 3]
    wy = ni.gaussian_filter(pts[:, 1], 3, mode="nearest")[k]
    over = g - wy
    gy, gx = np.gradient(ni.gaussian_filter(g, 1.0), D)
    steep = np.hypot(gx, gy)
    # a made slope: one tilt over 16 m and more, straight up from the water, and joined to its bank
    away = (gx * (x - pts[k, 0]) + gy * (z - pts[k, 2])) / np.maximum(steep * d, 1e-3)
    sway = np.sqrt(sum(np.maximum(ni.uniform_filter(c * c, 7) - ni.uniform_filter(c, 7) ** 2, 0) for c in (gx, gy)))
    plane = hit & (off > 4) & (over > 0.6) & (steep > 0.09) & (steep < 0.46) & (sway < 0.04) & (away > 0.7)
    plane = ni.binary_opening(plane, iterations=1)
    part, _ = ni.label(plane | (hit & (off < 16)))
    plane &= np.isin(part, np.unique(part[hit & (off < 14)]))
    made = ni.binary_opening(plane, iterations=3) | (hit & (off < 14))
    made = ni.binary_fill_holes(ni.binary_closing(np.pad(made, 20), disk[6], iterations=3))[20:-20, 20:-20]           # with the folds between them
    made = ni.binary_dilation(made, disk[6])
    wild = ni.gaussian_filter((ni.binary_dilation(steep > 0.5, iterations=4) & ~made | (z > 3650)).astype(float), 3.0)
    C = 4                                                                     # the open land is worked out on a coarser net
    n0, n1 = g.shape[0] // C, g.shape[1] // C
    box = lambda v: v[:n0 * C, :n1 * C].reshape(n0, C, n1, C).mean((1, 3))
    gone = box(made.astype(float)) > 0
    bare = box(np.where(made, 0, g)) / np.maximum(box((~made).astype(float)), 1e-6)
    open_ = span(bare, gone)
    open_ = np.clip(open_, bare[~gone].min(), bare[~gone].max()) + gone * noise(gone.shape, 5) * 1.3
    fine = ni.zoom(open_, C, order=1, mode="nearest", grid_mode=True)
    land = g.copy()
    take = ni.gaussian_filter(ni.binary_dilation(made, iterations=3).astype(float), 2.5)[:n0 * C, :n1 * C]
    land[:n0 * C, :n1 * C] = g[:n0 * C, :n1 * C] * (1 - take) + ni.gaussian_filter(fine, 3.0) * take
    rise = np.maximum(ni.gaussian_filter(land, 8.0) - wy, 1.0)
    swell = noise(g.shape, 17) * 0.36 + noise(g.shape, 8) * 0.17                  # spurs and hollows
    wide = np.clip(ni.gaussian_filter(np.clip(rise * 6.0, 26, 250) * np.exp(swell), 4.0), 20, 300)
    t = np.clip(off / wide, 0, 1)
    valley = wy + 0.1 + (land - wy - 0.1) * (1 - (1 - t) ** 1.7)
    blunt = smooth(12, 40, off)
    valley = ni.gaussian_filter(valley, 1.5) * (1 - blunt) + ni.gaussian_filter(valley, 5.0) * blunt
    # only where a slope was made, or where the worn valley is lower than the land; never where the land lies under the water
    reach = ni.gaussian_filter(ni.binary_dilation(made, iterations=10).astype(float), 5.0)
    held = firm[i0:i1, j0:j1]
    room = smooth(0, 18, ni.distance_transform_edt(~held) * D) * smooth(0, 55, ni.distance_transform_edt(~level[i0:i1, j0:j1]) * D)
    east = smooth(3650, 3900, x)
    # up in the mountains the valley keeps its steep sides: only their folds go soft and ribs stand out of them
    high = smooth(2600, 2800, x) * hit * (1 - smooth(R - 70, R - 5, d)) * smooth(6, 30, off) * room
    fold = np.abs(ni.gaussian_laplace(g, 1.6)) > 0.05
    fold = smooth(0.1, 0.6, ni.gaussian_filter(ni.binary_dilation(fold & (off < 260), iterations=5).astype(float), 3.0)) * high
    ribs = (noise(g.shape, 13) * 1.5 + noise(g.shape, 5) * 0.5) * np.clip(over * 0.05, 0, 1.6) * ni.gaussian_filter(made.astype(float), 3.0) * high * east
    craggy = g * (1 - fold) + ni.gaussian_filter(g, 4.5) * fold + ribs
    room = room * reach * smooth(0.6, 3.0, ni.gaussian_filter(land, 5.0) - wy) * hit * (1 - smooth(R - 70, R - 5, d)) * (1 - smooth(0.02, 0.5, wild)) * (1 - east)
    h[i0:i1, j0:j1] = craggy * (1 - room) + valley * room
    spurs += int((np.abs(h[i0:i1, j0:j1] - g) > 0.2).sum())

# 3. the roads through them climb evenly
clear = ni.distance_transform_edt(~firm) * D
for rd in (data.get("roads") or []) + (data.get("lanes") or []):
    f = np.array(rd["flat"], float).reshape(-1, 2)
    q = np.concatenate([a + (b - a) * (np.arange(max(1, int(np.hypot(*(b - a)) / 3))) / max(1, int(np.hypot(*(b - a)) / 3)))[:, None] for a, b in zip(f, f[1:])] + [f[-1:]])
    look = lambda v: ni.map_coordinates(v, [(q[:, 1] + HALF) / D, (q[:, 0] + HALF) / D], order=1, mode="nearest")
    went_ = np.abs(look(h - h0)) > 0.25
    if len(q) < 8 or not went_.any():
        continue
    way = look(h)
    c = np.clip(ni.gaussian_filter1d(ni.binary_dilation(went_, iterations=8).astype(float), 5) * 1.2, 0, 1) * smooth(0, 22, look(clear))
    push = (ni.gaussian_filter1d(way, 14, mode="nearest") - way) * c
    i0, i1 = max(0, int((q[:, 1].min() - 30 + HALF) / D)), min(N, int((q[:, 1].max() + 30 + HALF) / D))
    j0, j1 = max(0, int((q[:, 0].min() - 30 + HALF) / D)), min(N, int((q[:, 0].max() + 30 + HALF) / D))
    z, x = np.mgrid[i0:i1, j0:j1] * D - HALF
    d, k = cKDTree(q).query(np.c_[x.ravel(), z.ravel()], distance_upper_bound=30)
    hit = np.isfinite(d)
    add = np.zeros(x.size)
    add[hit] = push[k[hit]] * (1 - smooth(5, 28, d[hit]))
    h[i0:i1, j0:j1] += ni.gaussian_filter(add.reshape(x.shape), 1.2) * smooth(0, 10, clear[i0:i1, j0:j1])

shift = h - h0
shift[np.abs(shift) < 0.004] = 0
went = 0
for p in data["props"]:
    if not big(p):
        up = float(ni.map_coordinates(shift, [[(p["z"] + HALF) / D], [(p["x"] + HALF) / D]], order=1, mode="nearest")[0])
        if abs(up) > 0.003:
            p["y"] = round(p["y"] + up, 3)
            went += 1
q1 = np.where(shift != 0, np.round(np.clip((h + 60) / 700, 0, 1) * 65535).astype(np.int64), q0)
dq = q1.copy()
dq[:, 1:] = np.diff(q1, axis=1)
data["softland"] = 1
open(at("height.bin"), "wb").write(zlib.compress(np.ascontiguousarray((dq & 0xFFFF).astype("<u2")).tobytes(), 9))
json.dump(data, open(at("props.json"), "w", encoding="utf-8"))
print(f"soft land: {discs} level discs with wandering edges, {spurs} points of valley side, {(q1 != q0).sum()} points of ground in all, {went} plants, stones and rails moved with it; most up {shift.max():.1f} m, most down {shift.min():.1f} m")
