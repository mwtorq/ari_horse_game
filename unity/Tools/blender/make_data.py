"""Ranch layout + terrain data for the Unity M1 scene (and the Blender preview).

All authored coordinates are Blender world space: meters, Z up, camera looking +Y.
The Unity generator maps Blender (x, y, z) -> Unity (-x, z, -y) and yaw -> -yaw,
which is the same mapping Unity applies to Blender FBX exports.

Run: python3 make_data.py <out_dir>
Writes layout.json, terrain_height.bytes (uint16), terrain_splat.bytes (uint8 x3),
grass_density.bytes (uint8 x2). Raster rows/cols are stored in Unity terrain order.
"""
import json, math, os, random, sys
import numpy as np

OUT = sys.argv[1]
os.makedirs(OUT, exist_ok=True)

TERRAIN_SIZE = 600.0
TERRAIN_HEIGHT = 60.0
HEIGHT_RES = 513
SPLAT_RES = 512
DETAIL_RES = 1024
GRASS_RADIUS = 150.0


def rot(px, py, deg):
    a = math.radians(deg)
    return px * math.cos(a) - py * math.sin(a), px * math.sin(a) + py * math.cos(a)


def place(local, center, deg):
    x, y = rot(local[0], local[1], deg)
    return [center[0] + x, center[1] + y]


HOUSE = {"pos": [-11.0, 30.0], "rot": 30.0}
BARN = {"pos": [28.0, 46.0], "rot": -20.0}
house_steps = place((0, -7.1), HOUSE["pos"], HOUSE["rot"])
barn_door = place((0, -9.0), BARN["pos"], BARN["rot"])

paths = [
    [[0.6, -9.0], [0.0, 0.0], [-1.0, 7.0], [-3.5, 13.0], [-7.0, 17.5], house_steps],
    [[-1.0, 7.5], [3.0, 14.0], [9.0, 22.0], [16.0, 30.0], [barn_door[0] - 1.0, barn_door[1] - 3.0], barn_door],
]

fences = [
    # paddock front with gate (right foreground), then along the barn lane
    {"kind": "board", "points": [[22.0, 5.0], [9.2, 6.6]]},
    {"kind": "gate", "points": [[9.2, 6.6], [5.6, 7.1]]},
    {"kind": "board", "points": [[5.6, 7.1], [2.4, 7.6], [5.0, 13.0], [10.5, 20.0], [17.5, 28.5], [22.0, 33.0]]},
    {"kind": "board", "points": [[30.0, 37.5], [44.0, 34.0], [52.0, 26.0]]},
    {"kind": "board", "points": [[22.0, 5.0], [36.0, 4.0]]},
    # left side of the lane toward the house
    {"kind": "picket", "points": [[-2.6, 5.5], [-9.0, 6.8], [-15.0, 8.8]]},
    # house yard picket fence
    {"kind": "picket", "points": [place((-6.5, -8.6), HOUSE["pos"], HOUSE["rot"]), place((-1.2, -8.6), HOUSE["pos"], HOUSE["rot"])]},
    {"kind": "picket", "points": [place((1.2, -8.6), HOUSE["pos"], HOUSE["rot"]), place((6.5, -8.6), HOUSE["pos"], HOUSE["rot"])]},
    # background pasture lines
    {"kind": "board", "points": [[-30.0, 52.0], [-6.0, 50.0], [14.0, 52.0]]},
    {"kind": "board", "points": [[-60.0, 70.0], [-28.0, 66.0]]},
    {"kind": "board", "points": [[44.0, 34.0], [70.0, 40.0], [92.0, 60.0]]},
]

trees = [
    {"model": "Tree02", "pos": [-7.5, 4.0], "rot": 20, "scale": 2.9},
    {"model": "Tree01", "pos": [-26.0, 40.0], "rot": 80, "scale": 2.6},
    {"model": "Tree02", "pos": [-1.0, 48.0], "rot": 140, "scale": 2.0},
    {"model": "Tree01", "pos": [10.0, 74.0], "rot": 10, "scale": 3.0},
    {"model": "Tree02", "pos": [17.0, 60.0], "rot": 200, "scale": 2.3},
    {"model": "Tree01", "pos": [42.0, 54.0], "rot": 300, "scale": 2.7},
    {"model": "Tree02", "pos": [52.0, 72.0], "rot": 45, "scale": 2.6},
    {"model": "Tree01", "pos": [-40.0, 18.0], "rot": 120, "scale": 2.8},
]
rng = random.Random(11)
for i in range(64):
    a = math.radians(rng.uniform(-80, 80) + 90)
    r = rng.uniform(85, 280)
    trees.append({"model": rng.choice(["Tree01Far", "Tree02Far"]), "pos": [r * math.cos(a), r * math.sin(a)],
                  "rot": rng.uniform(0, 360), "scale": rng.uniform(2.4, 3.4)})

shrubs = [{"pos": place(p, HOUSE["pos"], HOUSE["rot"]), "rot": rng.uniform(0, 360), "scale": rng.uniform(2.2, 3.0)}
          for p in [(-4.6, -6.7), (-3.2, -6.8), (3.2, -6.8), (4.6, -6.7), (-5.6, -2.0), (5.8, -1.0), (-6.0, -8.0)]]

layout = {
    "terrain": {"size": TERRAIN_SIZE, "height": TERRAIN_HEIGHT, "heightRes": HEIGHT_RES,
                "splatRes": SPLAT_RES, "detailRes": DETAIL_RES, "grassDistance": 70.0},
    "camera": {"pos": [0.8, -9.0, 1.7], "target": [3.0, 30.0, 3.4], "fovY": 40.0},
    "sun": {"dir": [0.55, 0.45, -0.70], "intensity": 2.4, "color": [1.0, 0.96, 0.88]},
    "house": HOUSE, "barn": BARN,
    "horse": {"pos": [4.6, 1.8], "rot": -78.0, "walkTo": [9.0, 3.2]},
    "fences": fences, "trees": trees, "shrubs": shrubs, "paths": paths,
}
# JsonUtility cannot read nested arrays, so Unity reads the flattened copy.
for f_ in fences:
    f_["flat"] = [c for pt in f_["points"] for c in pt]
with open(os.path.join(OUT, "layout.json"), "w") as f:
    json.dump(layout, f, indent=1)


def grid(res):
    s = np.linspace(-TERRAIN_SIZE / 2, TERRAIN_SIZE / 2, res)
    X, Y = np.meshgrid(s, s)  # rows = blender y, cols = blender x
    return X, Y


def seg_dist(X, Y, pts):
    d = np.full(X.shape, 1e9)
    for (x0, y0), (x1, y1) in zip(pts[:-1], pts[1:]):
        vx, vy = x1 - x0, y1 - y0
        t = np.clip(((X - x0) * vx + (Y - y0) * vy) / (vx * vx + vy * vy), 0, 1)
        d = np.minimum(d, np.hypot(X - (x0 + t * vx), Y - (y0 + t * vy)))
    return d


def value_noise(X, Y, scale, seed):
    r = np.random.default_rng(seed)
    g = r.random((64, 64))
    u, v = (X / scale) % 63, (Y / scale) % 63
    i, j = u.astype(int), v.astype(int)
    fu, fv = u - i, v - j
    fu, fv = fu * fu * (3 - 2 * fu), fv * fv * (3 - 2 * fv)
    a, b, c, d = g[j, i], g[j, i + 1], g[j + 1, i], g[j + 1, i + 1]
    return (a * (1 - fu) + b * fu) * (1 - fv) + (c * (1 - fu) + d * fu) * fv


def smoothstep(a, b, x):
    t = np.clip((x - a) / (b - a), 0, 1)
    return t * t * (3 - 2 * t)


def footprint_mask(X, Y, center, deg, hw, hd):
    lx, ly = X - center[0], Y - center[1]
    a = math.radians(-deg)
    rx, ry = lx * math.cos(a) - ly * math.sin(a), lx * math.sin(a) + ly * math.cos(a)
    return (np.abs(rx) < hw) & (np.abs(ry) < hd)


def heights(res):
    X, Y = grid(res)
    r = np.hypot(X - 5, Y - 25)
    hills = smoothstep(75, 230, r) * (6 + 16 * value_noise(X, Y, 55, 1) + 6 * value_noise(X, Y, 23, 2))
    roll = 0.5 * (value_noise(X, Y, 18, 3) - 0.5) * smoothstep(12, 40, r)
    h = 1.0 + hills + roll
    return np.clip(h, 0, TERRAIN_HEIGHT - 1)


H = heights(HEIGHT_RES)
(np.round(H[::-1, ::-1] / TERRAIN_HEIGHT * 65535).astype("<u2")).tofile(os.path.join(OUT, "terrain_height.bytes"))

X, Y = grid(SPLAT_RES)
pd = np.min([seg_dist(X, Y, p) for p in paths], axis=0)
edge = 1.1 + 0.5 * value_noise(X, Y, 3, 4)
path = 1 - smoothstep(edge, edge + 0.9, pd)
dry = np.clip(smoothstep(0.55, 0.8, value_noise(X, Y, 40, 5)) * 0.6 + smoothstep(90, 200, np.hypot(X, Y - 20)) * 0.3, 0, 1) * (1 - path)
grass = np.clip(1 - path - dry, 0, 1)
splat = np.stack([grass, path, dry], -1)[::-1, ::-1]
(np.round(splat * 255).astype(np.uint8)).tofile(os.path.join(OUT, "terrain_splat.bytes"))

X, Y = grid(DETAIL_RES)
pd = np.min([seg_dist(X, Y, p) for p in paths], axis=0)
near = np.hypot(X - 2, Y - 10) < GRASS_RADIUS
blocked = footprint_mask(X, Y, HOUSE["pos"], HOUSE["rot"], 6.0, 7.5) | footprint_mask(X, Y, BARN["pos"], BARN["rot"], 11.0, 9.5)
n = value_noise(X, Y, 6, 6)
rnd = np.random.default_rng(7).random(X.shape)
open_ground = near & ~blocked
g = np.where(open_ground, np.floor(smoothstep(1.4, 3.2, pd) * (1.2 + 1.6 * n) + rnd * 0.9), 0)
fl = np.where(open_ground & (pd > 2.5) & (rnd > 0.965) & (n > 0.55), 1, 0)
dens = np.stack([g, fl], -1).clip(0, 4)[::-1, ::-1].astype(np.uint8)
dens.tofile(os.path.join(OUT, "grass_density.bytes"))
print("terrain h range", H.min(), H.max(), "grass clumps", int(g.sum()), "flowers", int(fl.sum()))
