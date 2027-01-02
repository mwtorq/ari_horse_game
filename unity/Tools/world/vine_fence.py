"""A fence around the Ridge Vineyard's vines (B1984, build 3743: the vine block lay in the lawn as a bare rectangle).
Post-and-wire runs (VineFence, 6 m, the East ridge thread's model) stand end to end 3.5 m outside the rows, with an
open five-bar gate (VineGate) in the west side toward the winery. Appends to props.json; runs at the end of
make_world.py:
python3 -I vine_fence.py <Assets/World/Data>
It places nothing when the fence is already there, so a second run changes nothing.
"""
import json, math, os, sys, zlib
import numpy as np

OUT = sys.argv[1]
path = os.path.join(OUT, "props.json")
data = json.load(open(path, encoding="utf-8"))
rows = [p for p in data["props"] if p["m"].startswith("VineRow")]
if not rows or any(p["m"] == "VineFence" for p in data["props"]):
    print("vine fence: nothing to place")
    sys.exit(0)
HALF = float(data.get("half", 4500))
raw = zlib.decompress(open(os.path.join(OUT, "height.bin"), "rb").read())
N = int(round((len(raw) / 2) ** 0.5))
h = -60.0 + (np.cumsum(np.frombuffer(raw, "<u2").reshape(N, N).astype(np.int64), axis=1) & 0xFFFF) / 65535.0 * 700.0
D = 2 * HALF / (N - 1)
def H(x, z):
    fx, fz = (x + HALF) / D, (z + HALF) / D
    i, j = int(fz), int(fx)
    a, b = fx - j, fz - i
    return float((h[i, j] * (1 - a) + h[i, j + 1] * a) * (1 - b) + (h[i + 1, j] * (1 - a) + h[i + 1, j + 1] * a) * b)
x0, x1 = min(p["x"] for p in rows) - 3.5, max(p["x"] for p in rows) + 3.5                      # rows stand 3 m apart along x
z0, z1 = min(p["z"] for p in rows) - 13.5, max(p["z"] for p in rows) + 13.5                    # each row piece is 20 m long along z
gate_z = round((z0 + z1) / 2 - 3.0, 1)
new = []
def side(ax, az, bx, bz, yaw):
    """Runs end to end from a to b; a run's posts are at its start and its middle, the next run's first post closes it."""
    ln = math.hypot(bx - ax, bz - az)
    n = max(1, round(ln / 6.0))
    for k in range(n):
        t = (k + 0.5) / n
        x, z = ax + (bx - ax) * t, az + (bz - az) * t
        new.append({"m": "VineFence", "x": round(x, 2), "y": round(H(x, z), 2), "z": round(z, 2), "r": yaw, "s": [1.0, 1.0, round(ln / n / 6.0, 4)], "col": 0, "c": -1})
side(x0, z0, x0, gate_z - 1.8, 0.0)                                                            # west side, going north, up to the gate
new.append({"m": "VineGate", "x": round(x0, 2), "y": round(H(x0, gate_z), 2), "z": gate_z, "r": 0.0, "s": [1.0, 1.0, 1.0], "col": 0, "c": -1})
side(x0, gate_z + 1.8, x0, z1, 0.0)
side(x0, z1, x1, z1, 90.0)                                                                     # north side, going east
side(x1, z1, x1, z0, 180.0)                                                                    # east side, going south
side(x1, z0, x0, z0, 270.0)                                                                    # south side, going west
data["props"] += new
json.dump(data, open(path, "w", encoding="utf-8"))
print("vine fence: %d runs and a gate around x %.1f to %.1f, z %.1f to %.1f; gate at z %.1f" % (len(new) - 1, x0, x1, z0, z1, gate_z))
