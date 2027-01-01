"""Where a brook begins and ends (B1984, build 3748's hills still: a brook stopped square in the middle of a meadow).
A brook that starts or stops in open land now narrows over its last 14 m into a spring head: its banks close in round
the water, with rocks, reeds and cattails at the tip. And the brook beside the Rodeo Grounds, which lay dry for 90 m
because the grounds kept their level, runs through: its bed is dug again and it crosses the road as a ford, as the
other brooks do. Changes height.bin and props.json; runs in make_world.py before brook_banks.py:
python3 -I brook_heads.py <Assets/World/Data>
Ground is only ever raised at a tip and lowered in the dry bed, and rocks are laid once, so a second run changes nothing.
"""
import json, math, os, random, sys, zlib
import numpy as np

OUT = sys.argv[1]
FLOOR, HSCALE = -60.0, 700.0
path = os.path.join(OUT, "props.json")
data = json.load(open(path, encoding="utf-8"))
HALF = float(data.get("half", 4500))
raw = zlib.decompress(open(os.path.join(OUT, "height.bin"), "rb").read())
N = int(round((len(raw) / 2) ** 0.5))
q = np.cumsum(np.frombuffer(raw, "<u2").reshape(N, N).astype(np.int64), axis=1) & 0xFFFF
D = 2 * HALF / (N - 1)
h = q / 65535.0 * HSCALE + FLOOR
before = h.copy()
MARGIN = 2.6                                                      # a brook's ribbon runs this far into its banks (make_world.py)


def ground(x, z, a=None):
    a = h if a is None else a
    fx, fz = (x + HALF) / D, (z + HALF) / D
    i, j = int(fz), int(fx)
    u, v = fx - j, fz - i
    return float((a[i, j] * (1 - u) + a[i, j + 1] * u) * (1 - v) + (a[i + 1, j] * (1 - u) + a[i + 1, j + 1] * u) * v)


def window(x, z, r):
    i0, i1 = max(0, int((z - r + HALF) / D)), min(N, int((z + r + HALF) / D) + 2)
    j0, j1 = max(0, int((x - r + HALF) / D)), min(N, int((x + r + HALF) / D) + 2)
    Z, X = np.mgrid[i0:i1, j0:j1]
    return (slice(i0, i1), slice(j0, j1)), X * D - HALF, Z * D - HALF


def near_line(X, Z, pts):
    """Distance from each point to a line of (x, z) points, and how far along the line its nearest spot lies."""
    best, along, run = np.full(X.shape, 1e9), np.zeros(X.shape), 0.0
    for (ax, az), (bx, bz) in zip(pts, pts[1:]):
        l = max(math.hypot(bx - ax, bz - az), 1e-6)
        t = np.clip(((X - ax) * (bx - ax) + (Z - az) * (bz - az)) / (l * l), 0, 1)
        d = np.hypot(X - ax - t * (bx - ax), Z - az - t * (bz - az))
        along = np.where(d < best, run + t * l, along)
        best = np.minimum(best, d)
        run += l
    return best, along


lines = [np.array(r["flat"], np.float64).reshape(-1, 4) for r in data["rivers"]]
brook = [len(f) > 200 and float(np.median(f[:, 3])) < 9.0 and f[0][1] - f[-1][1] > 0.4 for f in lines]
# 1. The dry stretch: two brooks' ends at one level, 90 m apart, with the old bed winding between them.
joined = 0
WAY = [(-892.5, 311.0), (-900.0, 318.0), (-907.5, 324.5), (-915.0, 329.5), (-925.0, 335.0), (-935.0, 340.5), (-943.75, 346.25), (-950.0, 351.5)]
for a in range(len(lines)):
    for b in range(len(lines)):
        if a == b or not (brook[a] and brook[b]):
            continue
        e, s = lines[a][-1], lines[b][0]
        if not (20 < math.hypot(e[0] - s[0], e[2] - s[2]) < 120 and abs(e[1] - s[1]) < 0.06 and math.hypot(e[0] + 883, e[2] - 299.6) < 5):
            continue
        pts = [(e[0], e[2])] + WAY + [(s[0], s[2])]
        dig = [(x, z) for x, _, z, _ in lines[a][-7:]] + WAY + [(x, z) for x, _, z, _ in lines[b][:7]]   # past the low lip each end stopped at
        row = []
        for (ax, az), (bx, bz) in zip(pts, pts[1:]):
            n = max(1, int(round(math.hypot(bx - ax, bz - az) / 3.1)))
            row += [(ax + (bx - ax) * k / n, az + (bz - az) * k / n) for k in range(1, n + 1)]
        lines[a] = np.vstack([lines[a], [[x, e[1], z, e[3]] for x, z in row]])
        data["rivers"][a]["flat"] = [float(round(v, 2)) for v in lines[a].ravel()]
        joined += 1
        win, X, Z = window((e[0] + s[0]) / 2, (e[2] + s[2]) / 2, 75)
        d, _ = near_line(X, Z, dig)
        wet, _ = near_line(X, Z, [(x, z) for x, _, z, _ in lines[a][-len(row) - 30:]] + [(x, z) for x, _, z, _ in lines[b][:30]])   # no bank across the brook's own way
        core = e[3] - MARGIN
        bed = e[1] - 0.5 * (1 - (np.minimum(d, core) / core) ** 2)
        bank = np.maximum(h[win], e[1] + 0.25)
        h[win] = np.where(d < core, np.minimum(h[win], bed), np.where((d < core + 4.0) & (wet >= core), bank, h[win]))
# 2. The tips in open land.
tips, rocks = 0, 0
rng = random.Random(3763)
for k, f in enumerate(lines):
    if not brook[k]:
        continue
    for end in (0, 1):
        g = f if end == 0 else f[::-1]
        tip = g[0]
        others = [np.min(np.hypot(o[:, 0] - tip[0], o[:, 2] - tip[2]) - o[:, 3]) for j, o in enumerate(lines) if j != k]
        out = np.array([tip[0] - g[4][0], tip[2] - g[4][2]])
        out /= max(np.linalg.norm(out), 1e-6)
        if min(others) < 12 or tip[1] < 0 or ground(tip[0] + out[0] * 9, tip[2] + out[1] * 9, before) < tip[1] + 0.15:
            continue                                              # it runs into other water or the sea, or on down an open slope
        tips += 1
        if any(p["m"] == "BeachRock" and math.hypot(p["x"] - tip[0], p["z"] - tip[2]) < 9 for p in data["props"]):
            continue                                              # its head is laid
        pts = [(p[0], p[2]) for p in g[:14]]
        win, X, Z = window(tip[0], tip[2], 24)
        d, s = near_line(X, Z, pts)
        beyond = (X - tip[0]) * out[0] + (Z - tip[2]) * out[1] > 0
        core = tip[3] - MARGIN
        room = core * np.clip((s - 3.0) / 14.0, 0, 1) ** 0.7    # the water's half width, closing to nothing 3 m short of the tip
        room = np.where(beyond, 0.0, room)
        shut = (d > room) & (d < core + 2.5) & (s < 17.0)
        h[win] = np.where(shut, np.maximum(h[win], tip[1] + 0.14 + 0.07 * np.minimum(d - room, 3.0)), h[win])
        # The water's own strip ends where the water does: the build check wants every stream wet along its middle.
        cut = 0
        while cut < 8 and ground(g[cut][0], g[cut][2]) > g[cut][1] - 0.06:
            cut += 1
        if cut:
            # and narrows with it, so its end is a point among the rocks and not a cut edge
            far = np.concatenate([[0], np.cumsum(np.hypot(np.diff(g[:14, 0]), np.diff(g[:14, 2])))])
            g[:14, 3] = np.minimum(g[:14, 3], 0.5 + (tip[3] - 0.5) * np.clip((far - far[cut]) / 15.0, 0, 1) ** 0.7)
            lines[k] = f = (f[cut:] if end == 0 else f[:-cut]).copy()
            f[0 if end == 0 else -1, 1] = tip[1]                    # the same fall end to end: under 0.5 m a brook counts as still water
            data["rivers"][k]["flat"] = [float(round(v, 3)) for v in f.ravel()]
            tip = (f if end == 0 else f[::-1])[0]
        at = lambda back, side: (tip[0] - out[0] * back - out[1] * side, tip[2] - out[1] * back + out[0] * side)
        for back, side, size in ((-0.9, 0.2, 1.05), (0.9, 1.9, 0.7), (1.0, -1.9, 0.85), (4.6, 3.2, 0.55), (3.9, -3.2, 0.45), (-1.9, -1.5, 0.5), (8.0, -4.6, 0.6)):
            x, z = at(back + rng.uniform(-0.4, 0.4), side + rng.uniform(-0.3, 0.3))
            size *= rng.uniform(0.85, 1.2)
            data["props"].append({"m": "BeachRock", "x": round(x, 3), "y": round(ground(x, z) - 0.14 * size, 3), "z": round(z, 3),
                                  "r": round(rng.uniform(0, 360), 1), "s": [round(size, 3)] * 3, "col": 1 if size > 0.6 else 0, "c": -1})
            rocks += 1
        for m, back, side in (("Reeds", 2.8, 2.6), ("Cattails", 2.5, -2.7), ("Reeds", 6.2, -3.9), ("Cattails", 6.6, 3.9), ("Reeds", -0.6, 1.9)):
            x, z = at(back + rng.uniform(-0.3, 0.3), side + rng.uniform(-0.3, 0.3))
            data["props"].append({"m": m, "x": round(x, 3), "y": round(ground(x, z), 3), "z": round(z, 3),
                                  "r": round(rng.uniform(0, 360), 1), "s": [round(rng.uniform(0.75, 1.0), 3)] * 3, "col": 0, "c": -1})
            rocks += 1
qn = np.round(np.clip((h - FLOOR) / HSCALE, 0, 1) * 65535).astype(np.int64)
moved = int((qn != q).sum())
if moved:
    d = qn.copy()
    d[:, 1:] = np.diff(qn, axis=1)
    open(os.path.join(OUT, "height.bin"), "wb").write(zlib.compress(np.ascontiguousarray((d & 0xFFFF).astype("<u2")).tobytes(), 9))
# Whatever stood on ground that moved goes with it.
set_ = 0
if moved:
    for p in data["props"][:len(data["props"]) - rocks]:
        if p["m"] in ("BrookStones", "Reeds", "Cattails"):
            by = ground(p["x"], p["z"]) - ground(p["x"], p["z"], before)
            if abs(by) > 0.02:
                p["y"] = round(p["y"] + by, 3)
                set_ += 1
if rocks or joined or set_:
    json.dump(data, open(path, "w", encoding="utf-8"))
print("brook heads: %d tips in open land, %d height points moved, %d rocks and reeds laid, %d brooks joined, %d things moved with the ground" % (tips, moved, rocks, joined, set_))
