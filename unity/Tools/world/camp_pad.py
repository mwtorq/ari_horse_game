"""Level ground for the Canyon Camp's tents (B1984): the camp's pad was meant to be level for 11 m around, but the
canyon's shaping and the road's grading came after it, and only the road's own bed stayed flat. The three tents stood
on a bank that climbs 1 m in 3, each with its door side up to 1 m in the air and its back buried. This cuts a level
terrace into the bank north and east of the road's bend, on the level of the road beside it, with a cut bank behind
it, and sets the camp's tents, fire and rail on the ground. The road's bed is left as it is (the terrace keeps 5 m
from the road's middle). Patches height.bin and props.json; runs at the end of make_world.py, before camp_ground.py:
python3 -I camp_pad.py <Assets/World/Data>
The terrace is one level and the bank only ever cuts, so a second run changes nothing.
"""
import json, math, os, sys, zlib
import numpy as np
from scipy import ndimage

OUT = sys.argv[1]
path = os.path.join(OUT, "props.json")
data = json.load(open(path, encoding="utf-8"))
HALF = float(data.get("half", 4500))
camp = [m for m in data.get("mapPlaces") or [] if m.get("name") == "Canyon Camp"]
if not camp:
    print("camp pad: no Canyon Camp")
    sys.exit(0)
cx, cz = camp[0]["x"], camp[0]["z"]
raw = zlib.decompress(open(os.path.join(OUT, "height.bin"), "rb").read())
N = int(round((len(raw) / 2) ** 0.5))
q = np.cumsum(np.frombuffer(raw, "<u2").reshape(N, N).astype(np.int64), axis=1) & 0xFFFF
FLOOR, HSCALE = -60.0, 700.0
D = 2 * HALF / (N - 1)
R = 18                                                                                         # cells around the camp that are looked at
ci, cj = int(round((cz + HALF) / D)), int(round((cx + HALF) / D))
win = (slice(ci - R, ci + R + 1), slice(cj - R, cj + R + 1))
h = q[win] / 65535.0 * HSCALE + FLOOR
Z, X = np.mgrid[ci - R:ci + R + 1, cj - R:cj + R + 1]
X, Z = -HALF + X * D, -HALF + Z * D
segs = []
for key in ("roads", "lanes"):
    for rd in data.get(key) or []:
        f = rd.get("flat", []) if isinstance(rd, dict) else []
        segs += [s for s in zip(f[0::2], f[1::2], f[2::2], f[3::2])
                 if min(s[0], s[2]) < cx + 80 and max(s[0], s[2]) > cx - 80 and min(s[1], s[3]) < cz + 80 and max(s[1], s[3]) > cz - 80]
road = np.full(X.shape, 1e9)
for ax, az, bx, bz in segs:
    t = np.clip(((X - ax) * (bx - ax) + (Z - az) * (bz - az)) / max((bx - ax) ** 2 + (bz - az) ** 2, 1e-6), 0, 1)
    road = np.minimum(road, np.hypot(X - ax - t * (bx - ax), Z - az - t * (bz - az)))
# The terrace: from 6.5 m west of the camp's middle to 11.5 m east of it, from 4.5 m south of it to 9 m north.
# It keeps 5 m from the road's middle: a height point is 2.3 m from the next, so the road's own bed (2.5 m each side)
# is not moved at all.
terrace = (X > cx - 6.5) & (X < cx + 11.5) & (Z > cz - 4.5) & (Z < cz + 9.0) & (road > 5.0)
shoulder = (road > 2.5) & (road <= 5.0) & (np.hypot(X - cx, Z - cz) < 16.0)
if not terrace.any() or not shoulder.any():
    print("camp pad: no room for a terrace")
    sys.exit(0)
level = float(np.percentile(h[shoulder], 30))                                                  # the road's shoulder, its lower side: these points are never moved
away = ndimage.distance_transform_edt(~terrace) * D
# Behind it a cut bank of about 63 degrees: steep, so the cut stays within 3 m of the terrace and the cliffs
# beyond keep their shape (at 48 degrees it took up to 16 m off the cliff to the northeast).
new = np.where(terrace, level, np.minimum(h, level + 2.0 * away))
qn = np.round(np.clip((new - FLOOR) / HSCALE, 0, 1) * 65535).astype(np.int64)
moved = int((qn != q[win]).sum())
if moved:
    q[win] = qn
    d = q.copy()
    d[:, 1:] = np.diff(q, axis=1)
    open(os.path.join(OUT, "height.bin"), "wb").write(zlib.compress(np.ascontiguousarray((d & 0xFFFF).astype("<u2")).tobytes(), 9))
hh = q / 65535.0 * HSCALE + FLOOR
def H(x, z):
    fx, fz = (x + HALF) / D, (z + HALF) / D
    i, j = int(fz), int(fx)
    a, b = fx - j, fz - i
    return float((hh[i, j] * (1 - a) + hh[i, j + 1] * a) * (1 - b) + (hh[i + 1, j] * (1 - a) + hh[i + 1, j + 1] * a) * b)
# The camp's own things stand on the ground as it now is.
set_ = 0
for p in data["props"]:
    if p["m"] in ("CampTent", "Campfire", "HitchRail") and abs(p["x"] - cx) < 14 and abs(p["z"] - cz) < 12:
        y = round(H(p["x"], p["z"]), 3)
        if abs(p["y"] - y) > 0.0005:
            p["y"] = y
            set_ += 1
if set_:
    json.dump(data, open(path, "w", encoding="utf-8"))
print("camp pad: %d height points leveled or cut (terrace at %.1f m), %d things set on the ground" % (moved, level, set_))
