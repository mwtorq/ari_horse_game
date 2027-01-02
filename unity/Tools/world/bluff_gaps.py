"""Cuts the Red Bluffs into three buttes (B1984, build 3769: one wall of rock ran 370 m with a ruled line for a top, like a dam).
Two dry washes go right through the ridge, wide enough to ride, with bedded rock down both sides, and the tops step down from
butte to butte. Changes height.bin and props.json and sets "bluffgaps" there, which a second run finds:
python3 -I bluff_gaps.py <Assets/World/Data>
"""
import json, math, os, sys, zlib
import numpy as np

OUT = sys.argv[1]
path, hpath = os.path.join(OUT, "props.json"), os.path.join(OUT, "height.bin")
data = json.load(open(path, encoding="utf-8"))
gray = [p for p in data["props"] if p["m"] == "BeachRock" and -4450 < p["x"] < -2950 and -2480 < p["z"] < -2120]
for n, p in enumerate(gray):                                     # gray sea rocks lay on the red ground
    p["m"], p["s"] = ("RedSlab", "RedBoulders")[n % 2], [round(0.9 + 0.07 * (n % 7), 2)] * 3
if gray:
    json.dump(data, open(path, "w", encoding="utf-8"))
    print("bluff gaps: %d gray rocks became red ones" % len(gray))
if data.get("bluffgaps"):
    print("bluff gaps: already cut")
    sys.exit()
raw = zlib.decompress(open(hpath, "rb").read())
N = int(round((len(raw) / 2) ** 0.5))
q = (np.cumsum(np.frombuffer(raw, "<u2").reshape(N, N).astype(np.int64), axis=1) & 0xFFFF)
D = 9000.0 / (N - 1)
old = q / 65535.0 * 700.0 - 60.0
h = old.copy()


def at(g, x, z):
    fx, fz = (x + 4500) / D, (z + 4500) / D
    i, j = int(fz), int(fx)
    a, b = fx - j, fz - i
    return float((g[i, j] * (1 - a) + g[i, j + 1] * a) * (1 - b) + (g[i + 1, j] * (1 - a) + g[i + 1, j + 1] * a) * b)


NORTH, SOUTH = -2216.0, -2297.0                                  # level ground on both sides of the ridge
GAPS = [(-3795.5, 11.0), (-3711.5, 11.0)]                       # middle of each wash and half its floor
STEPS = [(-4000, 9), (-3914, 9), (-3906, 0), (-3866, 0), (-3858, 6), (-3836, 6), (-3830, 2), (-3760, 2), (-3752, 0), (-3656, 0), (-3650, 5), (-3630, 5), (-3624, 8), (-3590, 8), (-3570, 4)]
drop = lambda x: float(np.interp(x, [s[0] for s in STEPS], [s[1] for s in STEPS]))
mid = lambda c, z: c + 2.5 * math.sin((z - NORTH) / 81.0 * 2 * math.pi)        # the wash bends a little

c = np.arange(N) * D - 4500
j0, j1 = np.searchsorted(c, (-4000, -3560))
i0, i1 = np.searchsorted(c, (SOUTH, NORTH))
for i in range(i0, i1):
    for j in range(j0, j1):
        x, z = c[j], c[i]
        t = (z - SOUTH) / (NORTH - SOUTH)
        floor = at(old, x, SOUTH) * (1 - t) + at(old, x, NORTH) * t
        up = old[i, j] - floor
        if up < 1.5:
            continue
        full = at(old, x, max(SOUTH + 25, min(NORTH - 25, z))) - floor
        ragged = 0.8 * math.sin(x * 0.19 + z * 0.11) + 0.5 * math.sin(x * 0.43 - z * 0.31)
        up *= max(0.25, 1 - max(0.0, drop(x) + (ragged if full > 8 else 0)) / max(full, 8.0))
        for g, half in GAPS:
            s = min(1.0, max(0.0, (abs(x - mid(g, z)) - half) / 5.0))
            up *= s * s * (3 - 2 * s)
        h[i, j] = floor + up
nq = q.copy()
ch = np.abs(h - old) > 0.02
nq[ch] = np.round((h[ch] + 60) / 700 * 65535).astype(np.int64)
new = nq / 65535.0 * 700.0 - 60.0

FOOT = [(lx, lz) for lx in np.linspace(-12.5, 12.5, 11) for lz in (0.5, 2.0, 3.5, 5.0)]


def wall(x, z, r, s):
    a = math.radians(r)
    low = min(at(new, x + (lx * math.cos(a) + lz * math.sin(a)) * s, z + (-lx * math.sin(a) + lz * math.cos(a)) * s) for lx, lz in FOOT)
    return {"m": "CanyonWall", "x": round(x, 2), "y": round(low + 0.02, 2), "z": round(z, 2), "r": r, "s": [s] * 3, "col": 0, "c": -1}


near = lambda p: p["m"] == "CanyonWall" and -4000 < p["x"] < -3560 and -2310 < p["z"] < -2210
GONE = [(-3719.36, -2224.99), (-3691.82, -2225.29), (-3796.96, -2222.08), (-3773.47, -2222.22), (-3700.97, -2281.58), (-3726.47, -2282.46), (-3788.04, -2288.07), (-3813.2, -2285.76)]
before = len(data["props"])
data["props"] = [p for p in data["props"] if not (p["m"] == "CanyonWall" and any(math.hypot(p["x"] - x, p["z"] - z) < 0.5 for x, z in GONE))]
if before - len(data["props"]) != len(GONE):                      # a world built again from nothing: look at it and set GONE anew
    print("bluff gaps: NOT CUT, the walls stand elsewhere (%d of %d found)" % (before - len(data["props"]), len(GONE)))
    sys.exit()
fresh = [wall(-3684.0, -2225.6, -8.0, 1.16), wall(-3768.5, -2222.8, -3.0, 1.1), wall(-3690.0, -2282.6, 176.0, 1.1), wall(-3735.0, -2283.6, 181.0, 1.1), wall(-3820.5, -2286.8, 172.0, 0.95)]
for g, half in GAPS:                                             # both sides of each wash, two stretches a side
    for z, turn in ((-2242.0, 5.0), (-2268.0, -6.0)):
        m = mid(g, z)
        for side in (-1, 1):
            x = m + side * (half + 3.2)
            tall = at(new, x + side * 7, z) - at(new, m, z)
            fresh.append(wall(x, z, round(-90.0 * side + turn, 1), round(min(1.35, max(0.95, tall / 15.0)), 3)))
sunk = 0
for p in data["props"]:
    if near(p):
        p["y"] = round(p["y"] - drop(p["x"]), 2)
        sunk += 1
    elif -4000 < p["x"] < -3560 and -2300 < p["z"] < -2214:
        p["y"] = round(p["y"] + at(new, p["x"], p["z"]) - at(old, p["x"], p["z"]), 3)
for p in fresh[:5]:
    p["y"] = round(p["y"] - drop(p["x"]), 2)
data["props"] += fresh
data["bluffgaps"] = 1
json.dump(data, open(path, "w", encoding="utf-8"))
dq = np.diff(nq, axis=1, prepend=0)
open(hpath, "wb").write(zlib.compress(np.ascontiguousarray((dq & 0xFFFF).astype("<u2")).tobytes(), 9))
print("bluff gaps: two washes cut, %d ground points changed, %d walls set lower, %d new" % (int(ch.sum()), sunk, len(fresh)))
