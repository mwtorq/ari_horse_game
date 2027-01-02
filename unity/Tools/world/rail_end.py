"""The field closes over the end of the old railroad at Juniper Junction (B1984, build 3770's "sink FAIL RailTrackOld"). The last length,
where the line was torn up, lay on the ground with its bed and ties 15 cm over it, so feet went into them, and its far end hung over
falling land. The ground now comes up to 9 cm under the ties along that length and runs on past it before it falls away.
Only ever raises the land, so a second run changes nothing; after rail_line.py: python3 -I rail_end.py <Assets/World/Data>"""
import json, math, os, sys, zlib
import numpy as np
from scipy import ndimage as ni

at = lambda name: os.path.join(sys.argv[1], name)
D, N = 9000.0 / 3840, 3841
data = json.load(open(at("props.json"), encoding="utf-8"))
old = [p for p in data["props"] if p["m"] == "RailTrackOld"]
if not old:
    sys.exit("rail end: no RailTrackOld in props.json")
q0 = np.cumsum(np.frombuffer(zlib.decompress(open(at("height.bin"), "rb").read()), "<u2").reshape(N, N).astype(np.int64), axis=1) & 0xFFFF
q1 = q0.copy()
for t in old:
    a = math.radians(t["r"])
    i, j = int((t["z"] + 4500) / D), int((t["x"] + 4500) / D)
    I, J = np.mgrid[i - 20:i + 21, j - 20:j + 21]
    dx, dz = J * D - 4500 - t["x"], I * D - 4500 - t["z"]
    s, w = dx * math.sin(a) + dz * math.cos(a), dx * math.cos(a) - dz * math.sin(a)            # along the line, toward the depot; across it
    top = t["y"] + 0.075 - np.maximum(0, abs(w) - 4.4) / 3.0 - np.maximum(0, -8.5 - s) / 6.5
    top = np.where(s > 6, t["y"] - 0.04 + 0.115 * np.clip((8.6 - s) / 2.6, 0, 1) - np.maximum(0, abs(w) - 4.4) / 3.0, top)
    up = np.where(s < 8.6, np.ceil((top + 60) / 700.0 * 65535).astype(np.int64), 0)
    q1[i - 20:i + 21, j - 20:j + 21] = np.maximum(q1[i - 20:i + 21, j - 20:j + 21], up)
n = int((q1 != q0).sum())
if n:
    dq = q1.copy()
    dq[:, 1:] = np.diff(q1, axis=1)
    open(at("height.bin"), "wb").write(zlib.compress(np.ascontiguousarray((dq & 0xFFFF).astype("<u2")).tobytes(), 9))
    h0, h1 = q0 / 65535 * 700.0 - 60, q1 / 65535 * 700.0 - 60
    for p in data["props"]:
        if min(math.hypot(p["x"] - t["x"], p["z"] - t["z"]) for t in old) < 45 and not p["m"].startswith("Rail") and p["m"] != "Boxcar":
            g0, g1 = (float(ni.map_coordinates(h, [[(p["z"] + 4500) / D], [(p["x"] + 4500) / D]], order=1)[0]) for h in (h0, h1))
            if abs(g1 - g0) > 0.01:
                p["y"] = round(p["y"] + g1 - g0, 3)
    json.dump(data, open(at("props.json"), "w", encoding="utf-8"))
print("rail end: %d points of land raised" % n)
