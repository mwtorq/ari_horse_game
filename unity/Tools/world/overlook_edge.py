"""The edge of the canyon overlook (B1984): the slope right under the lookout was one smooth red apron. Ledges half sunk in it,
loose stones below them, dry grass and yuccas in the cracks; all low, so the view stays open. Rows have "c": -20, which a second
run finds. After slope_blocks.py: python3 -I overlook_edge.py <Assets/World/Data>"""
import json, math, os, sys, zlib
import numpy as np

path = os.path.join(sys.argv[1], "props.json")
data = json.load(open(path, encoding="utf-8"))
props = data["props"]
if any(p.get("c") == -20 for p in props):
    print("overlook edge: already there")
    sys.exit()
h = (np.cumsum(np.frombuffer(zlib.decompress(open(os.path.join(sys.argv[1], "height.bin"), "rb").read()), "<u2").reshape(3841, 3841).astype(np.int64), axis=1) & 0xFFFF) / 65535.0 * 700.0 - 60.0
D = 9000.0 / 3840
EYE, LOOK = (870.0, -3370.0), (650.0, -3550.0)


def H(x, z):
    fx, fz = (x + 4500) / D, (z + 4500) / D
    i, j = int(fz), int(fx)
    u, v = fx - j, fz - i
    return float((h[i, j] * (1 - u) + h[i, j + 1] * u) * (1 - v) + (h[i + 1, j] * (1 - u) + h[i + 1, j + 1] * u) * v)


d = math.dist(EYE, LOOK)
f = ((LOOK[0] - EYE[0]) / d, (LOOK[1] - EYE[1]) / d)
rng = np.random.default_rng(2020)
new = []


def put(m, ahead, right, k, deep):
    x, z = EYE[0] + f[0] * ahead + f[1] * right, EYE[1] + f[1] * ahead - f[0] * right
    low = min(H(x + 0.8 * k * math.cos(t), z + 0.8 * k * math.sin(t)) for t in np.arange(8) * math.pi / 4)
    new.append({"m": m, "x": round(x, 2), "y": round(max(low, H(x, z) - deep - 0.25 * k), 2), "z": round(z, 2), "r": round(float(rng.uniform(0, 360)), 1),
                "s": [round(k, 2)] * 3, "col": 2 if k > 0.45 and m.startswith("Red") else 0, "c": -20})


if "--look" in sys.argv:
    for a in range(0, 24, 3):
        print(a, [round(H(EYE[0] + f[0] * a + f[1] * r, EYE[1] + f[1] * a - f[0] * r) - H(*EYE), 1) for r in range(-15, 16, 3)])
    sys.exit()
for a, r, k in ((6.2, -5.2, 0.5), (8.2, -7.6, 0.62), (10.5, -6.2, 0.5), (11.5, -9.8, 0.75), (6.0, -9.5, 0.55), (14.5, -11.5, 0.8), (14.0, -7.8, 0.55)):
    put("RedSlab", a, r, k, 0.1)
    for n in range(5):                                              # what broke off it, downhill (to the right of the view)
        put("RedBoulders", a + rng.normal(0, 1.1), r + rng.uniform(0.6, 2.6), float(rng.uniform(0.08, 0.26)), 0.03)
    for n in range(3):
        put("CanyonGrass", a + rng.normal(0, 0.9), r - rng.uniform(0.4, 1.4), float(rng.uniform(0.5, 0.9)), 0.03)
for a, r, k in ((7.4, -6.3, 0.6), (9.8, -8.9, 0.8), (12.8, -8.4, 0.7)):
    put("Yucca", a, r, k, 0.03)
data["props"] = props + new
json.dump(data, open(path, "w", encoding="utf-8"))
print("overlook edge: %d" % len(new))
