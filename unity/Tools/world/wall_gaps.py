"""Closes the gaps in the red cliffs' rock walls (B1984, build 3766: between two stretches of bedded rock at the Red Bluffs and below
the overlook the bare slope showed as a smooth red chute). Where two walls face the same way, or nearly, and up to 24 m is
open between their ends, one more stands between them, as far out of the slope as they do. Clear of roads, streams and
everything placed. Run right after canyon_walls.py; a second run finds nothing left to close:
python3 -I wall_gaps.py <Assets/World/Data>
"""
import json, math, os, sys, zlib
import numpy as np

OUT = sys.argv[1]
path = os.path.join(OUT, "props.json")
data = json.load(open(path, encoding="utf-8"))
props = data["props"]
raw = zlib.decompress(open(os.path.join(OUT, "height.bin"), "rb").read())
N = int(round((len(raw) / 2) ** 0.5))
h = -60.0 + (np.cumsum(np.frombuffer(raw, "<u2").reshape(N, N).astype(np.int64), axis=1) & 0xFFFF) / 65535.0 * 700.0
D = 9000.0 / (N - 1)


def H(x, z):
    fx, fz = (x + 4500) / D, (z + 4500) / D
    i, j = min(N - 2, max(0, int(fz))), min(N - 2, max(0, int(fx)))
    a, b = fx - j, fz - i
    return float((h[i, j] * (1 - a) + h[i, j + 1] * a) * (1 - b) + (h[i + 1, j] * (1 - a) + h[i + 1, j + 1] * a) * b)


def at(w, lx, lz):
    a = math.radians(w["r"])
    return w["x"] + lx * math.cos(a) + lz * math.sin(a), w["z"] - lx * math.sin(a) + lz * math.cos(a)


HALF = 12.5                                              # model meters from a wall's middle to its end
FOOT = [(lx, lz) for lx in np.linspace(-12.5, 12.5, 11) for lz in (0.5, 2.0, 3.5, 5.0)]
walls = [p for p in props if p["m"] == "CanyonWall"]
ways = np.array([s for key in ("roads", "lanes", "rivers") for rd in data.get(key) or [] for f, n in [((rd["flat"], 2) if isinstance(rd, dict) else (rd, 4))]
                 for s in zip(f[0::n], f[(1 if n == 2 else 2)::n])])
small = ("BeachRock", "Yucca", "CanyonGrass", "DuneGrass", "RedBoulders", "RedSlab", "Sagebrush")
solid = np.array([(p["x"], p["z"]) for p in props if p["m"] not in small and p["m"] != "CanyonWall"] + [(q["x"], q["z"]) for key in ("people", "markers", "portals", "inns") for q in data.get(key) or []
                 if isinstance(q, dict) and "x" in q and "z" in q])
rise = lambda w, back: H(*at(w, 0, -back * w["s"][0])) - w["y"]
new, seen = [], 0
for a in walls:
    for side in (-1, 1):
        ea = at(a, side * HALF * a["s"][0], 1.5)
        best = None
        for b in walls:
            if b is a or abs((b["r"] - a["r"] + 180) % 360 - 180) > 38:
                continue
            eb = at(b, -side * HALF * b["s"][0], 1.5)
            gap = math.hypot(ea[0] - eb[0], ea[1] - eb[1])
            ahead = (b["x"] - a["x"]) * (at(a, side, 0)[0] - a["x"]) + (b["z"] - a["z"]) * (at(a, side, 0)[1] - a["z"])
            reach = HALF * (a["s"][0] + b["s"][0])
            if 2.5 < gap < 24 and ahead > reach and (best is None or gap < best[0]):
                best = (gap, b, eb)
        if best is None:
            continue
        gap, b, eb = best
        mx, mz = (ea[0] + eb[0]) / 2, (ea[1] + eb[1]) / 2
        if any(math.hypot(w["x"] - mx, w["z"] - mz) < HALF * w["s"][0] * 0.8 for w in walls + new):
            continue
        seen += 1
        s = min(max((gap / 2 + 4.5) / HALF, 0.8), 1.15 * max(a["s"][0], b["s"][0]))
        r = a["r"] + ((b["r"] - a["r"] + 180) % 360 - 180) / 2
        want = [(rise(a, k) + rise(b, k)) / 2 for k in (1.0, 3.5, 6.0)]
        found = None
        for t in np.arange(-2.0, 9.1, 0.5):                         # out of the slope until the ground behind it rises as it does behind its neighbors
            w = {"m": "CanyonWall", "x": mx, "z": mz, "r": r, "s": [s] * 3}
            w["x"], w["z"] = at(w, 0, t - 1.5)
            w["y"] = min(H(*at(w, lx * s, lz * s)) for lx, lz in FOOT) + 0.02 * s
            off = sum(abs(rise(w, k) - v) for k, v in zip((1.0, 3.5, 6.0), want)) + 0.35 * max(0, (a["y"] + b["y"]) / 2 - w["y"] - 2) + 0.15 * abs(t - 1)
            if found is None or off < found[0]:
                found = (off, w)
        off, w = found
        if rise(w, 6.0) < 3.5:                                       # no cliff behind: a way through or the end of the rock
            continue
        reach = HALF * s
        if np.hypot(ways[:, 0] - w["x"], ways[:, 1] - w["z"]).min() < reach + 7 or np.hypot(solid[:, 0] - w["x"], solid[:, 1] - w["z"]).min() < reach * 0.8 + 3:
            continue
        for k in ("x", "y", "z"):
            w[k] = round(w[k], 2)
        new.append({"m": "CanyonWall", "x": w["x"], "y": w["y"], "z": w["z"], "r": round((r + 180) % 360 - 180, 1), "s": [round(s, 3)] * 3, "col": 0, "c": -1})
if new:
    gone = [p for p in props if p["m"] in small and any(math.hypot(p["x"] - w["x"], p["z"] - w["z"]) < 0.75 * HALF * w["s"][0] and abs((p["x"] - w["x"]) * math.sin(math.radians(w["r"])) + (p["z"] - w["z"]) * math.cos(math.radians(w["r"]))) < 4.5 * w["s"][0] for w in new)]
    keep = {id(p) for p in gone}
    data["props"] = [p for p in props if id(p) not in keep] + new
    json.dump(data, open(path, "w", encoding="utf-8"))
    print("wall gaps: %d of %d closed, %d small things behind them gone" % (len(new), seen, len(gone)))
else:
    print("wall gaps: none closed (%d looked at)" % seen)
for w in new:
    print("  ", w["x"], w["z"], "scale", w["s"][0])
