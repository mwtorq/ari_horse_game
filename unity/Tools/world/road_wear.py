"""Where the country roads and the ranch's lanes are worn by wheels and hoofs (the towns' streets had it from street_wear.py;
a road between them was one flat brown from edge to edge). Follows the middle of the dirt as it is really painted, not the
straight lines of the plan, and says how worn each stretch is: nothing on bridges, grass or paving, nothing where a town's own
street takes over. Writes Assets/World/Data/road_wear.json; WorldStreetWear.cs lays street_wear.png along it.
Run from unity/ after anything changes the roads or splat.bin: python3 -I Tools/world/road_wear.py
"""
import json, math, os, zlib
import numpy as np
from scipy.ndimage import gaussian_filter1d, map_coordinates

DATA = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "Assets", "World", "Data")
STEP, PIECE, HALF, PATH, RANCH = 4.0, 24, 4500.0, 2, 300.0
load = lambda f: json.load(open(os.path.join(DATA, f), encoding="utf-8"))
raw = zlib.decompress(open(os.path.join(DATA, "splat.bin"), "rb").read())
S = int(round((len(raw) / 10) ** 0.5))
dirt = np.frombuffer(raw, np.uint8).reshape(S, S, 10)[..., PATH].astype(np.float32)
props = load("props.json")
streets = [(l["from"], l["to"]) for s in load("town_streets.json")["streets"] for l in s["lines"] if not l["snow"]]
paved = np.array([(p["x"], p["z"]) for p in props["props"] if p["m"].startswith("TownStreet")])


def weight(x, z):
    return map_coordinates(dirt, [(z + HALF) / (2 * HALF) * S - 0.5, (x + HALF) / (2 * HALF) * S - 0.5], order=1, mode="nearest")


def curve(p, step=0.5):
    """The same Catmull-Rom curve as WorldTown.Smooth, which paints the ranch's lanes."""
    p = [np.array(q, float) for q in p]
    out = []
    for i in range(len(p) - 1):
        a, b, c, d = p[max(0, i - 1)], p[i], p[i + 1], p[min(len(p) - 1, i + 2)]
        n = max(1, math.ceil(np.linalg.norm(c - b) / step))
        for k in range(n):
            t = k / n
            out.append(0.5 * (2 * b + (c - a) * t + (2 * a - 5 * b + 4 * c - d) * t * t + (3 * b - a - 3 * c + d) * t ** 3))
    return np.array(out + [p[-1]])


def even(p):
    """Points a step apart along a line."""
    at = np.r_[0, np.cumsum(np.hypot(*np.diff(p, axis=0).T))]
    n = max(2, int(round(at[-1] / STEP)) + 1)
    return np.stack([np.interp(np.linspace(0, at[-1], n), at, p[:, k]) for k in (0, 1)], 1), at[-1]


def side(p):
    d = np.gradient(p, axis=0)
    d /= np.maximum(np.hypot(*d.T), 1e-6)[:, None]
    return np.stack([d[:, 1], -d[:, 0]], 1)


def near(p, a, b):
    a, b = np.array(a), np.array(b)
    t = np.clip(((p - a) @ (b - a)) / max(1e-6, (b - a) @ (b - a)), 0, 1)
    return np.hypot(*(p - a - t[:, None] * (b - a)).T)


ramp = lambda a, b, v: np.clip((v - a) / (b - a), 0, 1)
rng = np.random.default_rng(2285)
pieces, total = [], 0.0
# The ranch yard's own drive, to the porch and to the barn (make_data.py paths; its x and y run the other way from Unity's x
# and z), is narrower than a road: only the middle of the picture is laid there, `half` meters to each side.
yard = json.load(open(os.path.join(DATA, "..", "..", "Ranch", "Data", "layout.json"), encoding="utf-8"))["paths"]
for line, ranch, half in [(np.array(r["pts"], float), False, 0) for r in load("world.json")["roads"]] + \
                         [(curve(np.array(l["flat"], float).reshape(-1, 2)), True, 0) for l in props["lanes"]] + \
                         [(curve(-np.array(q["points"], float)), True, round(q["half"] + 0.35, 2)) for q in yard]:
    p, length = even(line)
    if length < 16:
        continue
    if ranch:
        ok = ramp(0, 8, np.arange(len(p)) * STEP) * (np.abs(p).max(1) < RANCH + 2)
    else:
        off = np.arange(-4.5, 4.6, 0.5)
        r = side(p)
        w = np.stack([weight(p[:, 0] + r[:, 0] * o, p[:, 1] + r[:, 1] * o) for o in off], 1)
        mid = (w * off).sum(1) / np.maximum(w.sum(1), 1)
        mid = np.where(w.sum(1) > 600, mid, 0)
        p = p + r * gaussian_filter1d(np.clip(mid, -1.6, 1.6), 3, mode="nearest")[:, None]        # easy bends, no zigzag at the corners
        p[1:-1] = gaussian_filter1d(p, 1.2, axis=0, mode="nearest")[1:-1]
        ok = ramp(70, 150, weight(p[:, 0], p[:, 1])) * (np.abs(p).max(1) >= RANCH - 2)
    for a, b in streets:
        ok = ok * ramp(3.5, 9, near(p, a, b))
    if len(paved):
        ok = ok * ramp(7, 12, np.hypot(p[:, None, 0] - paved[None, :, 0], p[:, None, 1] - paved[None, :, 1]).min(1))
    ends = np.minimum(np.arange(len(p)), np.arange(len(p))[::-1]) * STEP
    some = gaussian_filter1d(rng.standard_normal(len(p) + 40), 5)[20:20 + len(p)]
    ok = ok * ramp(0, 7, ends) * np.clip(0.8 + 0.9 * some, 0.45, 1.0)                                # deep in the soft places, faint on the hard
    for k in range(0, len(p) - 1, PIECE):
        q, o = p[k:k + PIECE + 1], ok[k:k + PIECE + 1]
        if len(q) < 2 or o.max() < 0.05:
            continue
        # the line's direction at each point goes along too, so two pieces meet without a step
        d = side(p)[k:k + PIECE + 1]
        pieces.append({"start": round(k * length / (len(p) - 1), 2), "step": round(length / (len(p) - 1), 4),
                       "half": half, "p": [round(float(v), 2) for row in np.c_[q, d, o] for v in row]})
        total += (len(q) - 1) * STEP
json.dump({"pieces": pieces}, open(os.path.join(DATA, "road_wear.json"), "w"), separators=(",", ":"))
print("RESULT road wear: %.1f km in %d pieces, mean %.2f" % (total / 1000, len(pieces), np.mean([v for q in pieces for v in q["p"][4::5]])))
