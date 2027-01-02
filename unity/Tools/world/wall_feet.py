"""No canyon wall hangs over the ground (B1984): a wall stands level, and where the land falls away under it the foot of a few pieces was
left in the air. Each one is let down until the underside of its body is in the ground; the broken ends still jut out, as
undercut rock does. Only ever lowers a piece, and a second run finds nothing to do: python3 -I wall_feet.py <Assets/World/Data>"""
import json, math, os, sys, zlib
import numpy as np

at = lambda name: os.path.join(sys.argv[1], name)
# the lowest point of the CanyonWall model in every 1.4 m of its length, without its two ends: x, y, z
LOW = np.array([(-10.8, -0.7, -3.8), (-10.3, -0.6, -3.6), (-8.2, -2.3, -2.8), (-7.2, -2.5, -3.4), (-5.2, -3.6, -3.5), (-4.9, -3.5, -4.1),
                (-2.9, -4.0, -3.8), (-1.2, -3.6, -4.4), (-0.6, -4.0, -3.8), (0.7, -3.3, -3.4), (3.2, -2.8, -2.9), (3.7, -2.9, -3.3), (5.5,
                -2.4, -3.1), (7.3, -1.7, -2.5), (7.7, -1.3, -3.2), (9.2, -0.4, 1.2), (11.0, -0.5, 0.5)])
data = json.load(open(at("props.json"), encoding="utf-8"))
h = (np.cumsum(np.frombuffer(zlib.decompress(open(at("height.bin"), "rb").read()), "<u2").reshape(3841, 3841).astype(np.int64), axis=1) & 0xFFFF) / 65535.0 * 700.0 - 60.0
D = 9000.0 / 3840


def H(x, z):
    u, v = (x + 4500) / D, (z + 4500) / D
    b, a = np.floor(u).astype(int), np.floor(v).astype(int)
    f, g = u - b, v - a
    return (h[a, b] * (1 - f) + h[a, b + 1] * f) * (1 - g) + (h[a + 1, b] * (1 - f) + h[a + 1, b + 1] * f) * g


done = []
for p in data["props"]:
    if p["m"] != "CanyonWall":
        continue
    c, s = math.cos(math.radians(p["r"])), math.sin(math.radians(p["r"]))
    q = LOW * np.array(p["s"], float)
    air = float((p["y"] + q[:, 1] - H(p["x"] + c * q[:, 0] + s * q[:, 2], p["z"] - s * q[:, 0] + c * q[:, 2])).max())
    if air > -0.25:
        p["y"] = round(p["y"] - air - 0.5, 2)
        done.append("%.0f, %.0f by %.1f m" % (p["x"], p["z"], air + 0.5))
if done:
    json.dump(data, open(at("props.json"), "w", encoding="utf-8"))
print("wall feet: %d canyon walls let down" % len(done), "; ".join(done))
