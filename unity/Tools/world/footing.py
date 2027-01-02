"""Ground under things that hung out over the land's fall (B1984; nothing floats, B1434). The gem mine's winding house, a homestead
shed, two hay stacks and two signs stood level on sloping ground, with air under the low end: the ground there now rises to them
and runs out over 3 m. Red blocks lodged at a cliff's edge had a third of themselves over the drop: each moves back until the
ground carries it, or goes. Changes height.bin and props.json; a second run finds nothing: python3 -I footing.py <Assets/World/Data>"""
import json, math, os, sys, zlib
import numpy as np

at = lambda name: os.path.join(sys.argv[1], name)
data = json.load(open(at("props.json"), encoding="utf-8"))
props = data["props"]
N, D = 3841, 9000.0 / 3840
q = np.cumsum(np.frombuffer(zlib.decompress(open(at("height.bin"), "rb").read()), "<u2").reshape(N, N).astype(np.int64), axis=1) & 0xFFFF
h = q / 65535.0 * 700.0 - 60.0


def H(x, z):
    fx, fz = (np.asarray(x) + 4500) / D, (np.asarray(z) + 4500) / D
    j, i = np.clip(fx.astype(int), 0, N - 2), np.clip(fz.astype(int), 0, N - 2)
    a, b = fx - j, fz - i
    return (h[i, j] * (1 - a) + h[i, j + 1] * a) * (1 - b) + (h[i + 1, j] * (1 - a) + h[i + 1, j + 1] * a) * b


def feet(p, x0, x1, z0, z1, n=7):                                               # a grid over the model's footprint, in the world
    s, a = p["s"][0] if isinstance(p.get("s"), list) else p.get("s", 1.0), math.radians(p.get("r") or 0)
    X, Z = [v.ravel() * s for v in np.meshgrid(np.linspace(x0, x1, n), np.linspace(z0, z1, n))]
    return p["x"] + X * math.cos(a) + Z * math.sin(a), p["z"] - X * math.sin(a) + Z * math.cos(a)


# The footprint (Unity x and z) and how far under the prop's own height its foot may still be seen
STAND = {"MineHeadframe": (-3.3, 3.3, -15.3, -9.3, 0.02), "HomesteadShed": (-4.5, 3.7, -3.1, 4.1, 0.0), "HayStack": (-2.3, 2.2, -1.0, 1.1, 0.06), "FarmSign": (-1.4, 1.5, -0.1, 0.1, 0.1)}
raised = 0
for p in props:
    if p["m"] not in STAND:
        continue
    *box, deep = STAND[p["m"]]
    x, z = feet(p, *box)
    want = p["y"] - deep
    drop = want - H(x, z)
    if drop.max() < 0.08 or drop.max() > 1.6:
        continue
    i0, j0 = int((p["z"] + 4500) / D), int((p["x"] + 4500) / D)
    for i in range(i0 - 12, i0 + 13):
        for j in range(j0 - 12, j0 + 13):
            far = float(np.hypot(x - (j * D - 4500), z - (i * D - 4500)).min())
            low = want - max(0.0, far - D * 1.3) * 0.3                         # level to just past the walls, then down at a bank's slope
            if low - 1.3 < h[i, j] < low - 0.01 and far < 6.5:                   # a pit or a stream's bed beside it stays
                h[i, j] = low
                raised += 1
if raised:
    was = q / 65535.0 * 700.0 - 60.0
    q = np.round((h + 60.0) / 700.0 * 65535.0).astype(np.int64)
    d = np.diff(q, axis=1, prepend=0)
    open(at("height.bin"), "wb").write(zlib.compress(np.ascontiguousarray((d & 0xFFFF).astype("<u2")).tobytes(), 9))
    new = h
    for p in props:                                                            # what stands on the risen ground rises with it
        i, j = int(round((p["z"] + 4500) / D)), int(round((p["x"] + 4500) / D))
        if 0 <= i < N and 0 <= j < N and new[i, j] > was[i, j] + 0.02 and p["m"] not in STAND:
            h = was
            under = float(H(p["x"], p["z"]))
            h = new
            if abs(p["y"] - under) < 0.5:
                p["y"] = round(p["y"] + float(H(p["x"], p["z"])) - under, 3)
ROCK = {"RedSlab": (-2.1, 1.8, -1.1, 1.1), "RedBoulders": (-1.9, 2.1, -1.9, 1.5)}
moved, gone = 0, set()
for p in props:
    if p["m"] not in ROCK:
        continue
    s = p["s"][0] if isinstance(p.get("s"), list) else p.get("s", 1.0)
    over = lambda: float(np.percentile(p["y"] - 0.38 * s - H(*feet(p, *ROCK[p["m"]], 6)), 92))
    if over() < 0.7:
        continue
    x, z, y, best = p["x"], p["z"], p["y"], None
    for r in np.arange(1.0, 9.1, 1.0):
        for a in np.arange(0, 2 * math.pi, math.pi / 8):
            p["x"], p["z"] = x + r * math.cos(a), z + r * math.sin(a)
            g = H(*feet(p, *ROCK[p["m"]], 6))
            p["y"] = float(np.percentile(g, 25)) + 0.1 * s
            if g.max() - g.min() < 1.3 * s and over() < 0.35 and abs(p["y"] - y) < 6 and not any(o is not p and id(o) not in gone and abs(o["x"] - p["x"]) < 3 * s and abs(o["z"] - p["z"]) < 3 * s for o in props):
                best = (round(p["x"], 2), round(p["y"], 2), round(p["z"], 2))
                break
        if best:
            break
    if best:
        p["x"], p["y"], p["z"] = best
        moved += 1
    else:
        p["x"], p["y"], p["z"] = x, y, z
        gone.add(id(p))
if raised or moved or gone:
    data["props"] = [p for p in props if id(p) not in gone]
    json.dump(data, open(at("props.json"), "w", encoding="utf-8"))
print("footing: %d spots of ground raised, %d red blocks moved back from an edge, %d gone" % (raised, moved, len(gone)))
