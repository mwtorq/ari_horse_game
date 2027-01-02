"""Where waters meet, and pond rims (B1984). Two brooks met a lake and the big river 4 to 6 m too low: their beds cut through the
bank, so the edge of the higher water hung in the air over them, and the brook ran on beneath it. Their last 60 m now climb to it as
rapids over stones, the bank between is whole again, and the lake and river have their floor back. Pond and brook rims that stood a
hand's width over the grass get the ground brought up to them. Whatever stands on ground that rises goes up with it.
Flag "waterjoins" in props.json, which a second run finds. Before water_depth.py: python3 -I water_joins.py <Assets/World/Data>"""
import json, math, os, sys, zlib
import numpy as np

at = lambda n: os.path.join(sys.argv[1], n)
data = json.load(open(at("props.json"), encoding="utf-8"))
if data.get("waterjoins"):
    print("water joins: already there")
    sys.exit()
N, D = 3841, 9000.0 / 3840
h = -60.0 + (np.cumsum(np.frombuffer(zlib.decompress(open(at("height.bin"), "rb").read()), "<u2").reshape(N, N).astype(np.int64), axis=1) & 0xFFFF) / 65535.0 * 700.0
was = h.copy()
T = np.frombuffer(zlib.decompress(open(at("trees.bin"), "rb").read()), "<f4").reshape(-1, 5)


def H(g, x, z):
    fx, fz = (x + 4500) / D, (z + 4500) / D
    i, j = min(N - 2, max(0, int(fz))), min(N - 2, max(0, int(fx)))
    u, v = fx - j, fz - i
    return float((g[i, j] * (1 - u) + g[i, j + 1] * u) * (1 - v) + (g[i + 1, j] * (1 - u) + g[i + 1, j + 1] * u) * v)


def meets(p, f):
    """How high the water of f stands at p, None outside it."""
    for a, b in zip(f[:-1], f[1:]):
        dx, dz = b[0] - a[0], b[2] - a[2]
        t = ((p[0] - a[0]) * dx + (p[2] - a[2]) * dz) / max(dx * dx + dz * dz, 1e-6)
        if 0 <= t <= 1 and math.hypot(p[0] - a[0] - t * dx, p[2] - a[2] - t * dz) < a[3] + t * (b[3] - a[3]):
            return a[1] + t * (b[1] - a[1])
    return None


def cells(x, z, r):
    i0, i1 = max(0, int((z - r + 4500) / D)), min(N, int((z + r + 4500) / D) + 2)
    j0, j1 = max(0, int((x - r + 4500) / D)), min(N, int((x + r + 4500) / D) + 2)
    gz, gx = np.mgrid[i0:i1, j0:j1]
    return (slice(i0, i1), slice(j0, j1)), gx * D - 4500, gz * D - 4500


def along(f, gx, gz):
    """Distance to the line f, and its level and half width at the nearest point."""
    d, lv, w = np.full(gx.shape, 1e9), np.zeros(gx.shape), np.ones(gx.shape)
    for a, b in zip(f[:-1], f[1:]):
        dx, dz = b[0] - a[0], b[2] - a[2]
        t = np.clip(((gx - a[0]) * dx + (gz - a[2]) * dz) / max(dx * dx + dz * dz, 1e-6), 0, 1)
        q = np.hypot(gx - a[0] - t * dx, gz - a[2] - t * dz)
        m = q < d
        d[m], lv[m], w[m] = q[m], (a[1] + t * (b[1] - a[1]))[m], (a[3] + t * (b[3] - a[3]))[m]
    return d, lv, w


flow = [np.array(r["flat"] if isinstance(r, dict) else r, float).reshape(-1, 4) for r in data["rivers"]]
rng = np.random.default_rng(3773)
mouths, stones, told = [], [], []
for n, f in enumerate(flow):
    for tail in (True, False):
        g = f[::-1] if tail else f                                                # g[0]: the end that may lie in other water
        into = next((m for m, o in enumerate(flow) if m != n and meets(g[0], o) is not None and meets(g[0], o) - g[0][1] > 0.5), None)
        if into is None:
            continue
        k = next(q for q in range(len(g)) if meets(g[q], flow[into]) is None)     # the first point outside it
        level = meets(g[k - 1], flow[into]) - 0.02
        g = g[max(0, k - 2):].copy()                                              # only its mouth stays under the other water
        s = np.concatenate([[0], np.cumsum(np.hypot(np.diff(g[:, 0]), np.diff(g[:, 2])))]) - 24.0
        run = 60.0 if level - g[0][1] > 2 else 30.0
        t = np.clip(s / run, 0, 1)
        g[:, 1] = np.maximum(g[:, 1], g[:, 1] + (level - g[:, 1]) * (1 - t * t * (3 - 2 * t)))
        m = s < run + 12                                                          # level for 24 m, past the last of the other rim, then down
        part = g[m]
        mid, R = part[:, [0, 2]].mean(0), np.hypot(*(part[:, [0, 2]] - part[:, [0, 2]].mean(0)).T).max() + 34
        sl, gx, gz = cells(mid[0], mid[1], R)
        o = flow[into]
        near = o[np.hypot(o[:, 0] - mid[0], o[:, 2] - mid[1]) < R + 160]
        dq = np.full(gx.shape, 1e9)                                               # the other water's floor and banks
        inside, top = np.zeros(gx.shape, bool), np.full(gx.shape, level + 0.02)
        for a, b in zip(near[:-1], near[1:]):
            dx, dz = b[0] - a[0], b[2] - a[2]
            e = ((gx - a[0]) * dx + (gz - a[2]) * dz) / max(dx * dx + dz * dz, 1e-6)
            q = np.hypot(gx - a[0] - np.clip(e, 0, 1) * dx, gz - a[2] - np.clip(e, 0, 1) * dz) - (a[3] + np.clip(e, 0, 1) * (b[3] - a[3]))
            dq = np.minimum(dq, q)
        d, lv, w = along(part, gx, gz)
        floor = np.where(dq < 0, level - np.minimum(1.5, 0.05 - 0.28 * dq), level + 0.22 - 0.10 * np.maximum(0, dq - 3))      # bank 3 m wide, then falling off
        own = np.where(d < w, lv - 0.6 + 0.64 * (d / w) ** 2, np.where(d < w + 3, lv + 0.06 + 0.07 * (d - w), lv + 0.27 - 0.13 * (d - w - 3)))
        floor = np.where(dq < 12, floor, -99.0)
        new = np.where((d < w) & (dq > -1.5), own, np.maximum(own, floor))
        h[sl] = np.maximum(h[sl], new)
        g = g[::-1] if tail else g
        flow[n] = f = g
        mouths.append((part, float(w.max())))
        for q in range(0, len(part), 1):                                           # stones in the rapids
            if 2 < s[q] < run and rng.uniform() < 0.55:
                a = part[min(q + 1, len(part) - 1)] - part[max(q - 1, 0)]
                L = math.hypot(a[0], a[2]) or 1
                e = float(rng.uniform(-0.95, 0.95)) * part[q][3]
                stones.append((part[q][0] + a[2] / L * e, part[q][2] - a[0] / L * e, part[q][1]))
        told.append((n, into, round(level - float(g[:, 1].min()), 1), len(part)))
# rims that hang over the grass
rims = 0
for n, f in enumerate(flow):
    if len(f) == 12 and f[:, 3].std() < 0.5 and f[:, 1].std() < 0.01 and abs(f[0][0] - 3000) < 400:          # the city's canal has walls
        continue
    for k in range(len(f)):
        a, b = f[max(0, k - 1)], f[min(len(f) - 1, k + 1)]
        L = math.hypot(b[0] - a[0], b[2] - a[2]) or 1
        for s in (-1, 1):
            x, z, lv = f[k][0] + s * (b[2] - a[2]) / L * f[k][3], f[k][2] - s * (b[0] - a[0]) / L * f[k][3], f[k][1]
            g = lv - H(h, x, z)
            if not 0.02 < g < 7 or any(np.hypot(p[:, 0] - x, p[:, 2] - z).min() < w + 1 for p, w in mouths if g > 0.3) or any(m != n and meets((x, lv, z), o) is not None for m, o in enumerate(flow)):
                continue
            sl, gx, gz = cells(x, z, 9)
            q = np.hypot(gx - x, gz - z)
            h[sl] = np.maximum(h[sl], np.where(q < 2.9, lv + 0.07, np.where(q < 9, lv + 0.07 - 0.16 * (q - 2.9), -99)))
            rims += 1
rise = h - was
up = np.argwhere(rise > 0.01)
moved = 0
for p in data["props"]:
    i, j = int((p["z"] + 4500) / D), int((p["x"] + 4500) / D)
    if 0 <= i < N - 1 and 0 <= j < N - 1 and rise[i:i + 2, j:j + 2].max() > 0.01:
        e = H(h, p["x"], p["z"]) - H(was, p["x"], p["z"])
        if e > 0.01:
            p["y"] = round(p["y"] + e, 3)
            moved += 1
like = next(p for p in data["props"] if p["m"] == "BrookStones")
for x, z, lv in stones:
    data["props"].append({"m": "BrookStones", "x": round(x, 2), "y": round(min(H(h, x, z), lv) - 0.05, 2), "z": round(z, 2), "r": round(float(rng.uniform(0, 360)), 1), "s": [round(float(rng.uniform(0.8, 1.35)), 2)] * 3, "col": like["col"], "c": -19})
for r, f in zip(data["rivers"], flow):
    r["flat"] = [round(float(v), 2) for v in f.ravel()]
data["waterjoins"] = 1
v = np.clip(np.round((h + 60.0) / 700.0 * 65535.0), 0, 65535).astype(np.int64)
keep = (np.cumsum(np.frombuffer(zlib.decompress(open(at("height.bin"), "rb").read()), "<u2").reshape(N, N).astype(np.int64), axis=1) & 0xFFFF)
v = np.where(rise > 0, v, keep)
open(at("height.bin"), "wb").write(zlib.compress((np.diff(v, axis=1, prepend=0) & 0xFFFF).astype("<u2").tobytes(), 9))
json.dump(data, open(at("props.json"), "w", encoding="utf-8"))
print("water joins: brook, water it meets, climb, points:", told, "| %d rims raised, %d cells of ground, most %.1f m, %d things lifted, %d stones" % (rims, len(up), rise.max(), moved, len(stones)))
