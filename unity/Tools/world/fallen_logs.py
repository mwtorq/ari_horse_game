"""The Dark Forest's fallen trunks lay level at any angle, so on a slope one end hung in the air and the other was under the ground (B2515).
Each one that did is turned across the slope, where a trunk comes to rest, and set down on the ground. Finds nothing on a second run:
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


def along(p, r):
    a, half = math.radians(r), LENGTH * p["s"][0]
    return [ground(p["x"] + math.cos(a) * half * t, p["z"] - math.sin(a) * half * t) for t in (-1, -0.75, -0.5, -0.25, 0, 0.25, 0.5, 0.75, 1)]


n, worst, before = 0, 0.0, 0.0
logs = [p for p in data["props"] if p["m"] == "XcLog" and p["col"] == 1]
for p in logs:
    g = along(p, p["r"])
    air, hidden = p["y"] + UNDER - min(g), max(g) - p["y"] - OVER
    before = max(before, air)
    if air > 0.12 or hidden > -0.25:
        turns = [(max(s) - min(s) + abs(t) * 0.0005, t, s) for t in range(-90, 90, 3) for s in [along(p, p["r"] + t)]]
        _, t, g = min(turns)
        p["r"] = round((p["r"] + t) % 360, 2)
        p["y"] = round(min(min(g) - UNDER + 0.06, sum(g) / len(g) - 0.55), 3)
        n += 1
    worst = max(worst, p["y"] + UNDER - min(along(p, p["r"])))
if n:
    json.dump(data, open(at("props.json"), "w", encoding="utf-8"))
print("fallen logs: %d of %d turned across the slope; most air under an end %.2f m, was %.2f m" % (n, len(logs), worst, before))
