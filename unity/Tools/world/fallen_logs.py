"""The Dark Forest's fallen trunks lay level at any angle, so on a slope one end hung in the air and the other was under the ground (B2515).
Each one that did is turned across the slope, where a trunk comes to rest, and set down on the ground; one that goes
through a standing tree is moved beside it. Finds nothing on a second run:
python3 -I fallen_logs.py <Assets/World/Data>"""
import json, math, os, sys, zlib

import numpy as np

at = lambda name: os.path.join(sys.argv[1], name)
H = (np.cumsum(np.frombuffer(zlib.decompress(open(at("height.bin"), "rb").read()), "<u2").reshape(3841, 3841).astype(np.int64), axis=1) & 0xFFFF) / 65535.0 * 700.0 - 60
D, HALF = 9000.0 / 3840, 4500.0
LENGTH, UNDER, OVER = 2.4, 0.75 - 0.42, 0.75 + 0.42          # the trunk of c_xclog: half its length, its underside and its top
data = json.load(open(at("props.json"), encoding="utf-8"))


def ground(x, z):
    fi, fj = (z + HALF) / D, (x + HALF) / D
    i, j = int(fi), int(fj)
    u, v = fj - j, fi - i
    return (H[i, j] * (1 - u) + H[i, j + 1] * u) * (1 - v) + (H[i + 1, j] * (1 - u) + H[i + 1, j + 1] * u) * v


def along(x, z, half, r):
    a = math.radians(r)
    return [ground(x + math.cos(a) * half * t, z - math.sin(a) * half * t) for t in (-1, -0.75, -0.5, -0.25, 0, 0.25, 0.5, 0.75, 1)]


trees = np.frombuffer(zlib.decompress(open(at("trees.bin"), "rb").read()), "<f4").reshape(-1, 5)
cells = {}
for t in trees[(np.abs(trees[:, 0] - 1900) < 1100) & (np.abs(trees[:, 1] - 1450) < 1150)]:
    cells.setdefault((int(t[0] // 8), int(t[1] // 8)), []).append((float(t[0]), float(t[1]), 0.5 + 0.22 * float(t[3])))      # with the room its trunk and the log's need


def room(x, z, half, r):
    """How much the log is clear of the nearest standing tree; below 0 it goes through one."""
    a, best = math.radians(r), 9.0
    c, s = math.cos(a), -math.sin(a)
    for i in range(int(x // 8) - 1, int(x // 8) + 2):
        for j in range(int(z // 8) - 1, int(z // 8) + 2):
            for tx, tz, need in cells.get((i, j), ()):
                k = max(-half, min(half, (tx - x) * c + (tz - z) * s))
                best = min(best, math.hypot(tx - x - k * c, tz - z - k * s) - need)
    return best


n, hit, left, worst, before = 0, 0, 0, 0.0, 0.0
logs = [p for p in data["props"] if p["m"] == "XcLog" and p["col"] == 1]
for p in logs:
    half = LENGTH * p["s"][0]
    g = along(p["x"], p["z"], half, p["r"])
    air, hidden, clear = p["y"] + UNDER - min(g), max(g) - p["y"] - OVER, room(p["x"], p["z"], half, p["r"])
    before = max(before, air)
    hit += clear < 0
    if air > 0.12 or hidden > -0.25 or clear < 0:
        best = None
        for away in (0, 0.5, 1, 1.5, 2, 3):
            for side in range(0, 360, 45) if away else (0,):
                x, z = p["x"] + away * math.cos(math.radians(side)), p["z"] + away * math.sin(math.radians(side))
                for t in range(-90, 90, 6 if away else 3):
                    if room(x, z, half, p["r"] + t) < 0:
                        continue
                    g = along(x, z, half, p["r"] + t)
                    cost = max(g) - min(g) + abs(t) * 0.0005 + away * 0.05
                    if best is None or cost < best[0]:
                        best = (cost, x, z, t, g)
        if best is None:
            left += 1
            continue
        _, x, z, t, g = best
        p["x"], p["z"], p["r"] = round(x, 3), round(z, 3), round((p["r"] + t) % 360, 2)
        p["y"] = round(min(min(g) - UNDER + 0.06, sum(g) / len(g) - 0.55), 3)
        n += 1
    worst = max(worst, p["y"] + UNDER - min(along(p["x"], p["z"], half, p["r"])))
if n:
    json.dump(data, open(at("props.json"), "w", encoding="utf-8"))
print("fallen logs: %d of %d moved (%d went through a standing tree, %d could not be freed); most air under an end %.2f m, was %.2f m" % (n, len(logs), hit, left, worst, before))
