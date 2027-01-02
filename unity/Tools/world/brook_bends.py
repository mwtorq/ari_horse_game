"""Brooks that wander (B1984). Five brooks crossed the country as straight ditches, a mile long with hardly a bend. Here the
land on both sides is drawn sideways in bends of 110 to 210 m, with the brook, its banks, its plants and the trees in it, so
nothing about the water itself changes. Roads, bridges, buildings, the ends of each brook and everything by them stay where
they are. The note "bends" in props.json stops a second run; soft_land.py comes after it, then the plants and the depth picture.
python3 -I brook_bends.py <Assets/World/Data>
"""
import json, os, sys, zlib
import numpy as np
from scipy import ndimage as ni
from scipy.spatial import cKDTree

OUT = sys.argv[1]
at = lambda name: os.path.join(OUT, name)
D, HALF, N = 9000.0 / 3840, 4500.0, 3841
LOOSE = ("BrookStones", "Reeds", "ReedBed", "ReedBelt", "Cattails", "BankWillow", "FernPatch", "DeadFall", "BeachRock", "DuneGrass", "CanyonGrass", "Driftwood", "Bramble")
data = json.load(open(at("props.json"), encoding="utf-8"))
if data.get("bends"):
    print("brook bends: already done")
    sys.exit(0)
q0 = np.cumsum(np.frombuffer(zlib.decompress(open(at("height.bin"), "rb").read()), "<u2").reshape(N, N).astype(np.int64), axis=1) & 0xFFFF
h = q0 / 65535 * 700.0 - 60
h0 = h.copy()
splat = np.frombuffer(zlib.decompress(open(at("splat.bin"), "rb").read()), np.uint8).reshape(N - 1, N - 1, 10).copy()
T = np.frombuffer(zlib.decompress(open(at("trees.bin"), "rb").read()), "<f4").reshape(-1, 5).copy()
rng = np.random.default_rng(2207)
smooth = lambda a, b, v: (lambda t: t * t * (3 - 2 * t))(np.clip((v - a) / (b - a), 0, 1))


def along(flat, step=4.0):
    f = np.array(flat, float).reshape(-1, 2)
    return np.concatenate([a + (b - a) * (np.arange(max(1, int(np.hypot(*(b - a)) / step))) / max(1, int(np.hypot(*(b - a)) / step)))[:, None] for a, b in zip(f, f[1:])] + [f[-1:]])


still = [along(rd["flat"]) for key in ("roads", "lanes") for rd in data.get(key) or []]
still.append(np.array([(p["x"], p["z"]) for p in data["props"] if p["m"] not in LOOSE]))
still += [np.array([(p["x"], p["z"]) for p in data.get(key) or [] if "x" in p]).reshape(-1, 2) for key in ("people", "markers", "inns", "shops", "portals")]
still = np.concatenate(still)
main = max(data["rivers"], key=lambda r: len(r["flat"]))
bent, loose_, woods = 0, 0, 0
for rv in data["rivers"]:
    f = np.array(rv["flat"], float).reshape(-1, 4)
    size = np.hypot(np.diff(f[:, 0]), np.diff(f[:, 2])).sum()
    if rv is main or size < 600 or f[:, 1].max() > 120 or np.ptp(f[:, 1]) < 0.3 or f[:, 3].max() > 9.5:
        continue
    far = np.r_[0, np.cumsum(np.hypot(np.diff(f[:, 0]), np.diff(f[:, 2])))]
    s = np.arange(0, far[-1], 3.0)
    line = np.c_[np.interp(s, far, f[:, 0]), np.interp(s, far, f[:, 2])]
    axis = np.c_[ni.gaussian_filter1d(line[:, 0], 22, mode="nearest"), ni.gaussian_filter1d(line[:, 1], 22, mode="nearest")]
    go = np.gradient(axis, axis=0)
    go /= np.hypot(*go.T)[:, None]
    turn = np.abs(np.gradient(np.unwrap(np.arctan2(go[:, 1], go[:, 0])))) / 3.0                # no bends where the brook itself turns a corner
    lag = np.cumsum(3.0 * 2 * np.pi / np.clip(155 + 38 * (lambda v: v / v.std())(ni.gaussian_filter1d(rng.normal(size=len(s)), 40)), 105, 225)) + rng.uniform(0, 6)
    swing = np.clip(0.95 + 0.3 * (lambda v: v / v.std())(ni.gaussian_filter1d(rng.normal(size=len(s)), 30)), 0.35, 1.5)
    gap = cKDTree(still).query(line)[0]
    gap = ni.gaussian_filter1d(ni.minimum_filter1d(gap, 15), 8)
    A = 16.0 * swing * np.sin(lag) * smooth(25, 110, s) * smooth(25, 110, far[-1] - s) * (1 - smooth(0.0025, 0.006, ni.gaussian_filter1d(turn, 8))) * smooth(14, 60, gap)
    # the other waters keep their place
    other = np.concatenate([np.array(r["flat"], float).reshape(-1, 4)[:, [0, 2]] for r in data["rivers"] if r is not rv])
    A *= smooth(30, 110, cKDTree(other).query(line)[0])
    tree, hold = cKDTree(axis), cKDTree(still)

    def drift(p):
        """How far the land at p goes sideways."""
        d, k = tree.query(p)
        room = smooth(6, 40, hold.query(p)[0])
        e = A[k] * (1 - smooth(20, 100, d)) * np.where(d < 12, 1, room)
        return go[k][:, ::-1] * np.array([-1.0, 1.0]) * e[:, None]

    R = 125
    i0, i1 = int((line[:, 1].min() - R + HALF) / D), int((line[:, 1].max() + R + HALF) / D) + 1
    j0, j1 = int((line[:, 0].min() - R + HALF) / D), int((line[:, 0].max() + R + HALF) / D) + 1
    z, x = np.mgrid[i0:i1, j0:j1] * D - HALF
    p = np.c_[x.ravel(), z.ravel()]
    near = tree.query(p, distance_upper_bound=R)[0] < R
    p = p[near]
    q = p.copy()
    for _ in range(9):                                                        # which place came to p
        q = p - drift(q)
    gone = np.hypot(*(q - p).T) > 0.02
    cells = np.flatnonzero(near)[gone]
    i, j = cells // x.shape[1] + i0, cells % x.shape[1] + j0
    h[i, j] = ni.map_coordinates(h0, [(q[gone, 1] + HALF) / D, (q[gone, 0] + HALF) / D], order=1)
    for layer in range(10):                                                   # the paint's cells lie half a step over
        was = splat[..., layer].astype(np.float32)
        splat[i, j, layer] = np.round(ni.map_coordinates(was, [(q[gone, 1] + HALF) / D, (q[gone, 0] + HALF) / D], order=1))
    o = line + drift(line)
    u = f[:, [0, 2]] + drift(f[:, [0, 2]])
    f[:, 0], f[:, 2] = u[:, 0], u[:, 1]
    rv["flat"] = [round(float(v), 2) for v in f.ravel()]
    for pr in data["props"]:
        if pr["m"] in LOOSE:
            a = np.array([[pr["x"], pr["z"]]])
            if tree.query(a)[0][0] < R:
                b = drift(a)[0]
                if abs(b).max() > 0.02:
                    pr["x"], pr["z"] = round(pr["x"] + float(b[0]), 2), round(pr["z"] + float(b[1]), 2)
                    loose_ += 1
    close = np.flatnonzero(tree.query(T[:, :2].astype(float), distance_upper_bound=R)[0] < R)
    T[close, :2] += drift(T[close, :2].astype(float)).astype("<f4")
    woods += len(close)
    bent += 1
    print(f"  a brook of {far[-1]:.0f} m: {np.abs(A).max():.0f} m to the side at most, now {np.hypot(np.diff(f[:, 0]), np.diff(f[:, 2])).sum():.0f} m long")

q1 = np.where(np.abs(h - h0) > 0.004, np.round(np.clip((h + 60) / 700, 0, 1) * 65535).astype(np.int64), q0)
d = q1.copy()
d[:, 1:] = np.diff(q1, axis=1)
data["bends"] = 1
assert splat.astype(int).sum(-1).min() > 200 and splat.astype(int).sum(-1).max() < 265
open(at("height.bin"), "wb").write(zlib.compress(np.ascontiguousarray((d & 0xFFFF).astype("<u2")).tobytes(), 9))
open(at("splat.bin"), "wb").write(zlib.compress(splat.tobytes(), 9))
open(at("trees.bin"), "wb").write(zlib.compress(T.astype("<f4").tobytes(), 9))
json.dump(data, open(at("props.json"), "w", encoding="utf-8"))
print(f"brook bends: {bent} brooks, {(q1 != q0).sum()} points of ground, {loose_} plants and stones and {woods} trees beside them")
