"""Mesa Tank as a stock pond (B1984): it was a bare pool between two red hills. A windpump with its stone tank stands by the water,
with a salt lick, and the ground between them, the shore and the way in is trampled to dust. Done once (marker -25 in "c"):
python3 -I mesa_tank.py <Assets/World/Data>"""
import json, math, os, sys, zlib
import numpy as np

at = lambda name: os.path.join(sys.argv[1], name)
data = json.load(open(at("props.json"), encoding="utf-8"))
props = data["props"]
if any(p.get("c") == -25 for p in props):
    print("mesa tank: already there")
    sys.exit()
H = (np.cumsum(np.frombuffer(zlib.decompress(open(at("height.bin"), "rb").read()), "<u2").reshape(3841, 3841).astype(np.int64), axis=1) & 0xFFFF) / 65535.0 * 700.0 - 60.0
splat = np.frombuffer(zlib.decompress(open(at("splat.bin"), "rb").read()), np.uint8).reshape(3840, 3840, 10).copy()
D, PATH = 9000.0 / 3840, 2
POND = (1131.0, -2878.0)


def ground(x, z):
    fx, fz = (x + 4500) / D, (z + 4500) / D
    i, j = int(fz), int(fx)
    u, v = fx - j, fz - i
    return float((H[i, j] * (1 - u) + H[i, j + 1] * u) * (1 - v) + (H[i + 1, j] * (1 - u) + H[i + 1, j + 1] * u) * v)


for m, x, z, r, room in (("WindPump", 1114.5, -2862.5, 130.0, 1.8), ("SaltLick", 1111.0, -2868.5, 35.0, 0.3)):
    low = min(ground(x + a, z + b) for a in (-room, 0, room) for b in (-room, 0, room))
    props.append({"m": m, "x": x, "y": round(low - 0.01, 3), "z": z, "r": r, "s": [1.0] * 3, "col": 1, "c": -25})
for p in props:                                                                   # the shore's stones are the red country's own, not gray
    if p["m"] == "BrookStones" and math.hypot(p["x"] - POND[0], p["z"] - POND[1]) < 30:
        p.update(m="RedBoulders", s=[0.32] * 3, y=round(ground(p["x"], p["z"]) - 0.06, 3))
# the trodden ground: around the pump, along the shore, and two narrow trails that leave it
rng = np.random.default_rng(1990)
i, j = int((POND[1] + 4500) / D), int((POND[0] + 4500) / D)
I, J = np.mgrid[i - 30:i + 31, j - 30:j + 31]
x, z = -4500 + (J + 0.5) * D, -4500 + (I + 0.5) * D


def trail(points, half):
    d = np.full(x.shape, 1e9)
    for (ax, az), (bx, bz) in zip(points, points[1:]):
        t = np.clip(((x - ax) * (bx - ax) + (z - az) * (bz - az)) / ((bx - ax) ** 2 + (bz - az) ** 2), 0, 1)
        d = np.minimum(d, np.hypot(x - ax - t * (bx - ax), z - az - t * (bz - az)))
    return np.clip((half + 2.5 - d) / 2.5, 0, 1)


shore = np.hypot(x - POND[0], z - POND[1])
want = np.clip((11 - np.hypot(x - 1114, z + 2865)) / 5, 0, 1)
want = np.maximum(want, 0.75 * np.clip((22 - shore) / 6, 0, 1))
want = np.maximum(want, 0.8 * trail([(1114, -2866), (1104, -2880), (1099, -2900), (1101, -2935)], 0.9))
want = np.maximum(want, 0.7 * trail([(1112, -2862), (1090, -2858), (1066, -2866)], 0.7))
want *= rng.uniform(0.6, 0.85, x.shape)
part = splat[i - 30:i + 31, j - 30:j + 31]
total = part.astype(int).sum(-1)
cur = np.round(part * (1 - want[..., None]))
cur[..., PATH] = 0
cur[..., PATH] = np.clip(total - cur.sum(-1), 0, 255)
on = want > 0.04
part[on] = cur.astype(np.uint8)[on]
json.dump(data, open(at("props.json"), "w", encoding="utf-8"))
open(at("splat.bin"), "wb").write(zlib.compress(splat.tobytes(), 9))
print("mesa tank: 2 things, %d cells of trodden ground" % on.sum())
