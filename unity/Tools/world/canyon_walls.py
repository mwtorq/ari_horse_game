"""Rock walls on the red cliffs (B1984, build 3743): the mesas and canyon sides by the canyon camp, the overlook and
the canyon view were smooth ramps with the rock picture stretched down them; the height map is too coarse to carry
ledges (a 40 m cliff is two height cells wide). Stretches of bedded canyon wall (the CanyonWall model) now stand
against the steepest red slopes there, each at the cliff's foot, facing out, scaled to the cliff's height, and clear
of every road, stream and thing placed. Appends to props.json; runs at the end of make_world.py:
python3 -I canyon_walls.py <Assets/World/Data>
When the world already has canyon walls it places none: it makes sure of their col value and that each sits on the
ground under its whole foot, so a second run changes nothing. The walls are solid all the same: WorldTown.cs gives each one mesh collider from its own beds.
"""
import json, math, os, sys, zlib
import numpy as np

OUT = sys.argv[1]
path = os.path.join(OUT, "props.json")
data = json.load(open(path, encoding="utf-8"))
COL = 0                 # WorldTown.cs gives each wall one mesh collider from its beds (build 3747: sink check, B1758); col 2 would add 20
HALF = float(data.get("half", 4500))
raw = zlib.decompress(open(os.path.join(OUT, "height.bin"), "rb").read())
N = int(round((len(raw) / 2) ** 0.5))
h = -60.0 + (np.cumsum(np.frombuffer(raw, "<u2").reshape(N, N).astype(np.int64), axis=1) & 0xFFFF) / 65535.0 * 700.0
D = 2 * HALF / (N - 1)
def H(x, z):
    fx, fz = (x + HALF) / D, (z + HALF) / D
    i, j = min(N - 2, max(0, int(fz))), min(N - 2, max(0, int(fx)))
    a, b = fx - j, fz - i
    return (h[i, j] * (1 - a) + h[i, j + 1] * a) * (1 - b) + (h[i + 1, j] * (1 - a) + h[i + 1, j + 1] * a) * b


# A wall is placed by the ground at the middle of its foot, but it is 27 model meters long: along a cliff that turns
# or steps down, one end hung in the air (11 of the first 90 stood 3 to 20 m clear of the ground at an end). Every
# wall is seated on the lowest ground under its foot. One that would have to sink by more than a fifth of its height
# is made smaller about its foot first, and taken away if even the smallest size will not sit.
FOOT = [(lx, lz) for lx in np.linspace(-12.5, 12.5, 11) for lz in (0.5, 2.0, 3.5, 5.0)]         # model meters: along the wall, out from its face
def hang(x, y, z, r, sc):
    """How far the wall's base stands over the lowest ground under its foot, in meters."""
    ca, sa = math.cos(math.radians(r)), math.sin(math.radians(r))
    return y - min(H(x + (lx * ca + lz * sa) * sc, z + (-lx * sa + lz * ca) * sc) for lx, lz in FOOT)
def seat(w):
    """Seats one wall. Returns it (changed in place when it had to move), or None when it cannot sit."""
    r, sc0 = w["r"], w["s"][0]
    ca, sa = math.cos(math.radians(r)), math.sin(math.radians(r))
    fx, fz = w["x"] + sa * 3.0 * sc0, w["z"] + ca * 3.0 * sc0                                  # the middle of its foot
    for sc in (sc0, sc0 * 0.8, sc0 * 0.65, sc0 * 0.5, 0.75):
        sc = round(max(sc, 0.75), 3)
        x, z = (w["x"], w["z"]) if sc == sc0 else (round(fx - sa * 3.0 * sc, 2), round(fz - ca * 3.0 * sc, 2))
        y = w["y"] if sc == sc0 else round(float(H(fx, fz)) - 1.2 * sc, 2)
        drop = hang(x, y, z, r, sc) - 0.3
        if drop <= 0.05:
            if sc != sc0:
                w.update(x=x, y=y, z=z, s=[sc] * 3)
            return w
        if drop <= 0.2 * 15.5 * sc:
            w.update(x=x, y=round(y - drop, 2), z=z, s=[sc] * 3)
            return w
    return None


old = [p for p in data["props"] if p["m"] == "CanyonWall"]
if old:
    before = json.dumps(old)
    fixed = [p for p in old if p.get("col") != COL]
    for p in fixed:
        p["col"] = COL
    gone = [p for p in old if seat(p) is None]
    if gone:
        data["props"] = [p for p in data["props"] if not any(p is g for g in gone)]
    if json.dumps(old) != before or gone:
        json.dump(data, open(path, "w", encoding="utf-8"))
    moved = sum(1 for a, b in zip(json.loads(before), old) if a != b)                          # a wall taken away is left as it was
    print("canyon walls: already placed; %d of %d set to col %d, %d seated lower or made smaller, %d taken away" % (len(fixed), len(old), COL, moved, len(gone)))
    sys.exit(0)
sraw = zlib.decompress(open(os.path.join(OUT, "splat.bin"), "rb").read())
S = int(round((len(sraw) / 10) ** 0.5))
red = np.frombuffer(sraw, np.uint8).reshape(S, S, 10)[..., 9]
VIEWS = ((505.0, -3541.0), (760.0, -3460.0), (450.0, -3200.0))                                 # canyon camp, overlook, canyon view
X0, X1, Z0, Z1 = 50.0, 1250.0, -3950.0, -2750.0
j0, j1, i0, i1 = int((X0 + HALF) / D), int((X1 + HALF) / D), int((Z0 + HALF) / D), int((Z1 + HALF) / D)
sub = h[i0:i1, j0:j1]
gz, gx = np.gradient(sub, D)
slope = np.hypot(gx, gz)
def redat(x, z):
    return red[min(S - 1, int((z + HALF) / (2 * HALF) * S)), min(S - 1, int((x + HALF) / (2 * HALF) * S))]
near = [(p["x"], p["z"]) for p in data["props"] if X0 - 60 < p["x"] < X1 + 60 and Z0 - 60 < p["z"] < Z1 + 60]
for key in ("signs", "people", "portals", "inns", "markers", "mapPlaces", "landmarks"):
    near += [(p["x"], p["z"]) for p in data.get(key) or [] if isinstance(p, dict) and "x" in p and "z" in p]
near += [(870.0, -3370.0), (507.0, -3557.0), (250.0, -2900.0), (505.0, -3541.0)]                 # where the views are taken from: keep them open
segs = []
for key in ("roads", "lanes", "rivers"):
    for rd in data.get(key) or []:
        f = rd.get("flat", []) if isinstance(rd, dict) else []
        segs += [q for q in zip(f[0::2], f[1::2], f[2::2], f[3::2]) if min(q[0], q[2]) < X1 + 60 and max(q[0], q[2]) > X0 - 60 and min(q[1], q[3]) < Z1 + 60 and max(q[1], q[3]) > Z0 - 60]
def off(x, z, q):
    t = max(0.0, min(1.0, ((x - q[0]) * (q[2] - q[0]) + (z - q[1]) * (q[3] - q[1])) / max((q[2] - q[0]) ** 2 + (q[3] - q[1]) ** 2, 1e-6)))
    return math.hypot(x - q[0] - t * (q[2] - q[0]), z - q[1] - t * (q[3] - q[1]))
I, J = np.nonzero(slope > 0.7)
cand = []
for i, j in zip(I.tolist(), J.tolist()):
    x, z = -HALF + (j0 + j) * D, -HALF + (i0 + i) * D
    cand.append((min(math.hypot(x - vx, z - vz) for vx, vz in VIEWS) - 40.0 * slope[i, j], x, z, i, j))
cand.sort()
rng = np.random.default_rng(3747)
walls = []
for _, x, z, i, j in cand:
    if len(walls) >= 90:
        break
    g = math.hypot(gx[i, j], gz[i, j])
    dx, dz = -gx[i, j] / g, -gz[i, j] / g                                                      # downhill, out of the cliff
    fx, fz, top = x, z, H(x, z)
    for _s in range(40):                                                                       # down to the cliff's foot
        nx, nz = fx + dx * 2.0, fz + dz * 2.0
        if H(fx, fz) - H(nx, nz) < 0.8:
            break
        fx, fz = nx, nz
    tx, tz = x, z
    for _s in range(40):                                                                       # and up to its brow
        nx, nz = tx - dx * 2.0, tz - dz * 2.0
        if H(nx, nz) - H(tx, tz) < 0.8:
            break
        tx, tz = nx, nz
    tall = H(tx, tz) - H(fx, fz)
    if tall < 10.0 or int(redat(fx, fz)) + int(redat(tx, tz)) < 200:
        continue
    sc = float(np.clip(tall / 15.0, 0.75, 2.4))
    if any(math.hypot(fx - w["x"], fz - w["z"]) < 17.0 * (sc + w["s"][0]) * 0.5 for w in walls):
        continue
    if any(math.hypot(fx - px, fz - pz) < 14.0 * sc + 10.0 for px, pz in near) or any(off(fx, fz, q) < 14.0 * sc + 8.0 for q in segs):
        continue
    bx, bz = fx - dx * 3.0 * sc, fz - dz * 3.0 * sc                                            # its back set into the slope
    wall = seat({"m": "CanyonWall", "x": round(bx, 2), "y": round(float(H(fx, fz)) - 1.2 * sc, 2), "z": round(bz, 2),
                 "r": round(math.degrees(math.atan2(dx, dz)) + float(rng.uniform(-7, 7)), 1), "s": [round(sc, 3)] * 3, "col": COL, "c": -1})
    if wall is not None:
        walls.append(wall)
data["props"] += walls
json.dump(data, open(path, "w", encoding="utf-8"))
print("canyon walls: %d stretches of rock wall placed (cliffs %d to %d m tall)" % (len(walls), round(15 * min(w["s"][0] for w in walls)) if walls else 0, round(15 * max(w["s"][0] for w in walls)) if walls else 0))
