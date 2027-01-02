"""Ranch layout + terrain data for the Unity M1 scene (and the Blender preview).

All authored coordinates are Blender world space: meters, Z up, camera looking +Y.
The Unity generator maps Blender (x, y, z) -> Unity (-x, z, -y) and yaw -> -yaw,
which is the same mapping Unity applies to Blender FBX exports.

Run: python3 make_data.py <out_dir>
Writes layout.json, terrain_height.bytes (uint16), terrain_splat.bytes (uint8 x3),
grass_density.bytes (uint8 x3: lawn, tall grass, wildflowers). Raster rows/cols are stored in Unity terrain order.
"""
import json, math, os, random, sys
import numpy as np

OUT = sys.argv[1]
os.makedirs(OUT, exist_ok=True)

TERRAIN_SIZE = 600.0
TERRAIN_HEIGHT = 60.0
HEIGHT_RES = 513
SPLAT_RES = 1024
DETAIL_RES = 1024
GRASS_RADIUS = 110.0


def rot(px, py, deg):
    a = math.radians(deg)
    return px * math.cos(a) - py * math.sin(a), px * math.sin(a) + py * math.cos(a)


def place(local, center, deg):
    x, y = rot(local[0], local[1], deg)
    return [center[0] + x, center[1] + y]


HOUSE = {"pos": [-12.5, 25.0], "rot": 30.0}
BARN = {"pos": [20.0, 41.0], "rot": -42.0}
CAMERA = {"pos": [0.4, -9.0, 2.0], "target": [0.9, 30.0, 3.0], "fovY": 40.0}
house_steps = place((0, -7.4), HOUSE["pos"], HOUSE["rot"])
barn_door = place((0, -8.6), BARN["pos"], BARN["rot"])

# (points, half width in meters). The lane runs from under the camera to the porch steps and forks through the
# paddock gate to the barn doors, as in the concept frame.
GATE_A, GATE_B = [2.0, 5.3], [4.75, 2.98]
gate_mid = [(GATE_A[0] + GATE_B[0]) / 2, (GATE_A[1] + GATE_B[1]) / 2]
paths = [
    {"points": [[0.2, -16.0], [0.3, -6.0], [0.0, -1.0], [-1.2, 4.0], [-3.4, 9.5], [-6.0, 13.5], house_steps], "half": 1.55},
    {"points": [[0.2, -2.0], [1.6, 1.4], gate_mid, [6.0, 8.5], [9.5, 16.0], [12.5, 24.0],
                [barn_door[0] - 0.8, barn_door[1] - 3.5], barn_door], "half": 1.2},
]

fences = [
    # paddock: the gate sits right of the lane, the rail runs on toward the camera on the right and back to a
    # corner on the left, then away along the barn lane
    {"kind": "board", "points": [[16.6, -7.0], [12.0, -3.1], GATE_B]},
    {"kind": "gate", "points": [GATE_B, GATE_A]},
    {"kind": "board", "points": [GATE_A, [-0.6, 7.5], [1.2, 13.5], [4.2, 20.5], [7.0, 27.5], [8.5, 33.0]]},
    {"kind": "board", "points": [[16.6, -7.0], [30.0, 4.0], [38.0, 20.0], [36.0, 31.0]]},
    # picket fence in the left foreground and around the house yard
    {"kind": "picket", "points": [[-3.7, 2.4], [-7.6, 3.9], [-11.6, 5.6], [-15.5, 7.6], [-19.0, 10.4]]},
    {"kind": "picket", "points": [place((-9.5, -9.4), HOUSE["pos"], HOUSE["rot"]), place((-1.3, -9.4), HOUSE["pos"], HOUSE["rot"])]},
    {"kind": "picket", "points": [place((1.3, -9.4), HOUSE["pos"], HOUSE["rot"]), place((7.5, -9.4), HOUSE["pos"], HOUSE["rot"]),
                                  place((7.5, -3.0), HOUSE["pos"], HOUSE["rot"])]},
    # Closed paddocks and pastures with gates (B1902; user, Dec 29, 2026: fences "should be laid out in paddocks and pasture areas
    # with gates"): each run starts at one post of its gate and goes round to the other. "part" is the run whose repair covers
    # this piece too, and "horses" marks a gate that opens for horses walking themselves to a barn wing.
    # 7 the back pasture, 8 the west paddock beside the house, 9 the yard fence from the home pasture to the barn, 10 the east paddock
    {"kind": "board", "points": [[-4.4, 66.0], [22.0, 66.0], [22.0, 90.0], [-32.0, 90.0], [-32.0, 66.0], [-8.0, 66.0]]},
    {"kind": "board", "points": [[-34.0, 29.6], [-34.0, 44.0], [-62.0, 44.0], [-62.0, 12.0], [-34.0, 12.0], [-34.0, 26.0]]},
    # B1964 (user, Dec 30, 2026: "Line up fence closer to end of barn"): this fence met the lean-to wall 4.4 m short of the
    # barn's back end. It now turns a square corner and runs in line with that end.
    {"kind": "board", "points": [[36.0, 31.0], [38.86, 34.18], [36.79, 36.04]]},
    {"kind": "board", "points": [[44.0, 43.6], [44.0, 62.0], [74.0, 62.0], [74.0, 36.0], [44.0, 36.0], [44.0, 40.0]]},
    # the home pasture's two gates to the barn's corners, with the short rails that meet its walls, then the gates of 7, 8 and 10
    {"kind": "gate", "points": [[8.5, 33.0], [9.52, 36.45]], "part": 2, "horses": True},
    {"kind": "board", "points": [[9.52, 36.45], [10.05, 38.24]], "part": 2},
    {"kind": "gate", "points": [[36.79, 36.04], [34.12, 38.45]], "part": 9, "horses": True},
    {"kind": "board", "points": [[34.12, 38.45], [32.68, 39.75]], "part": 9},
    {"kind": "gate", "points": [[-8.0, 66.0], [-4.4, 66.0]], "part": 7},
    {"kind": "gate", "points": [[-34.0, 26.0], [-34.0, 29.6]], "part": 8},
    {"kind": "gate", "points": [[44.0, 40.0], [44.0, 43.6]], "part": 10},
]

rng = random.Random(11)
trees = [
    {"model": "TreeHero", "pos": [-6.2, 2.0], "rot": 20, "scale": 1.0},
    # behind and beside the house
    {"model": "TreeB", "pos": [-31.0, 33.0], "rot": 80, "scale": 1.05},
    {"model": "TreeA", "pos": [-25.0, 47.0], "rot": 10, "scale": 1.1},
    # two big round trees right of center, smaller ones by the house; the gap between shows the fields
    {"model": "TreeB", "pos": [6.0, 70.0], "rot": 140, "scale": 1.3},
    {"model": "TreeA", "pos": [15.5, 64.0], "rot": 200, "scale": 1.15},
    {"model": "TreeC", "pos": [-19.0, 84.0], "rot": 300, "scale": 1.2},
    {"model": "TreeA", "pos": [-27.0, 92.0], "rot": 45, "scale": 1.1},
    # right of the barn
    {"model": "TreeB", "pos": [42.0, 50.0], "rot": 120, "scale": 1.2},
    {"model": "TreeA", "pos": [51.0, 38.0], "rot": 250, "scale": 1.1},
    {"model": "TreeC", "pos": [33.0, 62.0], "rot": 15, "scale": 1.1},
]


def treeline(p0, p1, n, jitter=5.0, scale=(1.0, 1.5)):
    for i in range(n):
        t = (i + rng.uniform(0.15, 0.85)) / n
        trees.append({"model": rng.choice(["TreeFarA", "TreeFarB"]),
                      "pos": [p0[0] + (p1[0] - p0[0]) * t + rng.uniform(-jitter, jitter), p0[1] + (p1[1] - p0[1]) * t + rng.uniform(-jitter, jitter)],
                      "rot": rng.uniform(0, 360), "scale": rng.uniform(*scale)})


# hedgerows along the field edges and the wooded ridges behind them
treeline((-120, 96), (-30, 112), 11)
treeline((-22, 118), (70, 104), 12)
treeline((62, 78), (150, 112), 10)
treeline((-170, 150), (-40, 176), 15, 8, (1.3, 1.9))
treeline((-40, 172), (120, 158), 18, 8, (1.3, 1.9))
treeline((110, 150), (240, 190), 12, 8, (1.3, 1.9))
treeline((-230, 230), (0, 262), 22, 12, (1.6, 2.3))
treeline((0, 258), (240, 240), 22, 12, (1.6, 2.3))
treeline((-90, 40), (-150, 110), 8, 6)
treeline((75, 20), (140, 70), 8, 6)

shrubs = []
# Garden bushes, chest high at most (B1926): at up to 1.5 times the old, bigger model they stood over a rider's head.
for i, (px, py, model, sc) in enumerate([(-4.9, -6.9, "ShrubBloom", 1.0), (-3.0, -7.1, "ShrubGreen", 0.85), (-1.7, -7.3, "ShrubBloom", 0.8),
                                         (1.8, -7.3, "ShrubBloom", 0.85), (3.2, -7.1, "ShrubGreen", 1.0), (5.0, -6.9, "ShrubBloom", 0.95),
                                         (-6.6, -4.2, "ShrubGreen", 1.15), (6.9, -3.6, "ShrubGreen", 1.1), (-8.6, -6.0, "ShrubBloom", 0.9),
                                         (-9.9, -3.7, "ShrubGreen", 1.05)]):       # the last one stands clear of the mudroom's steps (B1929)
    shrubs.append({"model": model, "pos": place((px, py), HOUSE["pos"], HOUSE["rot"]), "rot": rng.uniform(0, 360), "scale": sc})
for (x, y, model, sc) in [(-4.6, 3.4, "ShrubBloom", 0.7), (-12.5, 6.9, "ShrubGreen", 0.85), (-0.2, 8.6, "ShrubGreen", 0.65)]:
    shrubs.append({"model": model, "pos": [x, y], "rot": rng.uniform(0, 360), "scale": sc})

DETAILS = [
    {"model": "GrassLawn", "minW": 0.85, "maxW": 1.35, "minH": 0.7, "maxH": 1.25},
    {"model": "GrassTall", "minW": 0.8, "maxW": 1.3, "minH": 0.65, "maxH": 1.2},
    {"model": "Wildflowers", "minW": 0.8, "maxW": 1.2, "minH": 0.75, "maxH": 1.15},
]

layout = {
    "terrain": {"size": TERRAIN_SIZE, "height": TERRAIN_HEIGHT, "heightRes": HEIGHT_RES,
                "splatRes": SPLAT_RES, "detailRes": DETAIL_RES, "grassDistance": 85.0},
    "camera": CAMERA,
    "sun": {"dir": [0.36, 0.74, -0.57], "intensity": 1.0, "color": [1.0, 0.955, 0.87]},
    "house": HOUSE, "barn": BARN,
    "fences": fences, "trees": trees, "shrubs": shrubs, "paths": paths, "details": DETAILS,
    # The paint horse stands just right of the gate, side on to the opening view; the Akhal-Teke is deeper in the paddock.
    "horses": [
        {"model": "PaintHorse", "name": "Paint", "data": "horse_paint", "pos": [9.5, 7.0], "rot": 80.0, "seatY": 1.58, "legSpread": 14.0},
        {"model": "AkhalTekeHorse", "name": "Akhal-Teke", "data": "horse_akhal", "pos": [17.0, 13.0], "rot": -150.0, "seatY": 1.62, "legSpread": 13.0},
    ],
    # Care props and practice jumps in the paddock.
    "props": [{"model": "WaterTrough", "kind": "trough", "pos": [13.0, 9.0], "rot": 20.0}, {"model": "WaterPump", "kind": "pump", "pos": [14.7, 9.9], "rot": 110.0}, {"model": "HayStack", "kind": "hay", "pos": [7.4, 13.6], "rot": -25.0}, {"model": "JumpRail", "kind": "jump", "pos": [21.0, 6.5], "rot": 60.0}, {"model": "JumpRail", "kind": "jump", "pos": [26.5, 17.0], "rot": 100.0}],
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


def value_noise(X, Y, scale, seed, seamless=False):
    r = np.random.default_rng(seed)
    g = r.random((64, 64))
    if seamless:
        # The lattice wraps at 63 (the % below), so its last row and column must equal its first; otherwise the
        # land breaks into a cliff where x or y crosses 0 (an 11 m step north of the ranch, seasons thread, Dec 24).
        g[:, 63] = g[:, 0]
        g[63, :] = g[0, :]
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
    # level yard, then long low swells and wooded ridges like the fields behind the farm in the concept
    def land(seamless):
        swell = smoothstep(55, 150, r) * (3.0 + 5.0 * value_noise(X, Y, 70, 1, seamless))
        ridge = smoothstep(120, 280, r) * (4 + 15 * value_noise(X, Y, 95, 8, seamless) + 5 * value_noise(X, Y, 31, 2, seamless))
        roll = 0.45 * (value_noise(X, Y, 20, 3, seamless) - 0.5) * smoothstep(14, 45, r)
        return 1.0 + swell + ridge + roll
    # The yard and everything built round it keep the land they were placed on; past about 120 m the seamless
    # lattice takes over, which removes the cliffs out on the hills.
    w = smoothstep(105.0, 150.0, r)
    h = land(False) * (1 - w) + land(True) * w
    # Nearer in, the old lattice's seams on x = 0 and y = 0 still step by up to a meter or two: ramp across them.
    s = X[0]
    k0, k1 = int(np.argmin(np.abs(s + 10))), int(np.argmin(np.abs(s - 10)))
    t = smoothstep(0.0, 1.0, (s[k0:k1 + 1] - s[k0]) / (s[k1] - s[k0]))
    keep = smoothstep(55.0, 75.0, r)                       # the yard and the near paddocks stay as built
    across = h[:, [k0]] * (1 - t) + h[:, [k1]] * t
    h[:, k0:k1 + 1] = h[:, k0:k1 + 1] * (1 - keep[:, k0:k1 + 1]) + across * keep[:, k0:k1 + 1]
    down = h[[k0], :] * (1 - t[:, None]) + h[[k1], :] * t[:, None]
    h[k0:k1 + 1, :] = h[k0:k1 + 1, :] * (1 - keep[k0:k1 + 1, :]) + down * keep[k0:k1 + 1, :]
    # The world's tiles around the ranch have half as many samples along the shared edge (every second one of
    # these). Put each in-between sample of the four border rows on the straight line between its neighbors, so
    # the two grounds meet without a line of hairline gaps (seen from the air as white specks).
    for edge in (h[0], h[-1], h[:, 0], h[:, -1]):
        edge[1:-1:2] = 0.5 * (edge[0:-2:2] + edge[2::2])
    return np.clip(h, 0, TERRAIN_HEIGHT - 1)


H = heights(HEIGHT_RES)
(np.round(H[::-1, ::-1] / TERRAIN_HEIGHT * 65535).astype("<u2")).tofile(os.path.join(OUT, "terrain_height.bytes"))


def path_field(X, Y):
    """0..1 dirt weight: wide lane with ragged, grass-nibbled edges and a faint grassy crown down the middle."""
    w = np.zeros(X.shape)
    for p in paths:
        d = seg_dist(X, Y, p["points"])
        edge = p["half"] * (0.84 + 0.34 * value_noise(X, Y, 2.6, 4) + 0.12 * value_noise(X, Y, 0.9, 12))
        lane = 1 - smoothstep(edge - 0.35, edge + 0.55, d)
        crown = smoothstep(0.62, 0.85, value_noise(X, Y, 1.7, 9)) * (1 - smoothstep(0.25, 0.75, d)) * 0.75
        w = np.maximum(w, lane * (1 - crown))
    return np.clip(w, 0, 1)


def path_dist(X, Y):
    return np.min([seg_dist(X, Y, p["points"]) - p["half"] for p in paths], axis=0)


def fence_dist(X, Y):
    return np.min([seg_dist(X, Y, f_["points"]) for i, f_ in enumerate(fences) if f_["kind"] != "gate" or i == 1], axis=0)     # no long grass in a gateway


X, Y = grid(SPLAT_RES)
path = path_field(X, Y)
# worn dirt in the gateway and at the barn doors
path = np.maximum(path, 0.8 * (1 - smoothstep(1.2, 3.2, np.hypot(X - barn_door[0], Y - barn_door[1]))))
tone = smoothstep(0.3, 0.72, 0.6 * value_noise(X, Y, 26, 5) + 0.4 * value_noise(X, Y, 7, 13))
lawn2 = tone * (1 - path)
grass = np.clip(1 - path - lawn2, 0, 1)
splat = np.stack([grass, path, lawn2], -1)[::-1, ::-1]
(np.round(splat * 255).astype(np.uint8)).tofile(os.path.join(OUT, "terrain_splat.bytes"))

X, Y = grid(DETAIL_RES)
pd = path_dist(X, Y)
fd = fence_dist(X, Y)
near = np.hypot(X - 2, Y - 10) < GRASS_RADIUS
# Grass grows up to the house as it does to any old house (B2282): one box round house, porch, wing and steps left a mown-looking
# ring up to 4 m wide with a straight edge (build 3766, house-front). The parts by themselves now, in the house's own meters,
# with a ragged hand's breadth to spare.
HOUSE_PARTS = ((-5.25, -3.75, 5.25, 3.75), (-5.25, -6.15, 5.25, -3.75), (-8.85, -2.2, -5.25, 3.0), (-0.95, -7.2, 0.95, -6.1),
               (5.2, -2.5, 7.5, -0.7), (-11.0, -1.5, -8.8, 2.3))          # body, porch, wing, front steps, side steps, mudroom steps
house_edge = 0.15 + 0.35 * value_noise(X, Y, 1.4, 31)
in_house = np.zeros(X.shape, bool)
for x0, y0, x1, y1 in HOUSE_PARTS:
    at = place(((x0 + x1) / 2, (y0 + y1) / 2), HOUSE["pos"], HOUSE["rot"])
    in_house |= footprint_mask(X, Y, at, HOUSE["rot"], (x1 - x0) / 2 + house_edge, (y1 - y0) / 2 + house_edge)
blocked = in_house | footprint_mask(X, Y, BARN["pos"], BARN["rot"], 11.0, 9.5)
n = value_noise(X, Y, 6, 6)
n2 = value_noise(X, Y, 2.2, 14)
rnd = np.random.default_rng(7).random(X.shape)
rnd2 = np.random.default_rng(8).random(X.shape)
open_ground = near & ~blocked
# cover thins out toward the lane over a ragged meter or so, never a hard cell-aligned edge
# (B436) over a wider, noisier band (about 2.5 m), so clumps scatter out toward the dirt instead of ending in a
# line: in winter, snow on the clump bases showed that line as a white, step-shaped edge
n3 = value_noise(X, Y, 1.1, 21)
on_grass = smoothstep(-0.3, 2.6, pd + 1.2 * (n3 - 0.5) + 0.5 * (n2 - 0.5)) * \
    (rnd2 < smoothstep(-0.6, 2.2, pd + 0.8 * (n3 - 0.5))).astype(float)
# short lawn fuzz everywhere off the lane
lawn = np.where(open_ground, np.floor(on_grass * (2.1 + 1.2 * n) + rnd * 0.8), 0)
# Two ramps multiplied left the first meter and a half beside the lane with no tufts at all: a band of bare, bright
# ground between dirt and lawn (build 3765, season-yard-spring and -summer). Within 2.6 m of the lane the short lawn
# starts where the painted dirt thins out (path_field), as single tufts, and is full about 1 m on; chance decides each
# tuft, so the edge is still no line.
dirt = path_field(X, Y)
verge = (1 - smoothstep(0.1, 0.75, dirt + 0.5 * (n3 - 0.5))) * smoothstep(-1.1, 0.5, pd + 0.8 * (n3 - 0.5))
fringe = np.floor(verge * (1.8 + 1.0 * n) + rnd2 * np.minimum(1, verge * 4)) * (dirt < 0.6)
lawn = np.where(open_ground & (pd < 2.6), np.maximum(lawn, fringe), lawn)
# long grass where a mower cannot reach: fence lines, the tree foot, the lane shoulders and the rough foreground corners
hero = np.hypot(X - trees[0]["pos"][0], Y - trees[0]["pos"][1])
rough = (1 - smoothstep(0.25, 0.95, fd)) * 1.6
rough += (1 - smoothstep(0.8, 2.4, hero)) * 1.2
rough += (1 - smoothstep(0.1, 0.9, pd)) * smoothstep(0.55, 0.8, n2) * 0.7
rough += smoothstep(0.66, 0.86, n) * smoothstep(8, 20, np.hypot(X - 14, Y - 6)) * 0.8      # paddock tussocks
rough += (1 - smoothstep(3.5, 7.5, np.hypot((X + 5.5) / 1.4, Y + 3.0))) * 0.8             # left foreground bank
rough += (1 - smoothstep(1.5, 4.0, np.hypot(X - 8.5, Y + 4.0))) * 0.8                      # right foreground by the rail
tall = np.where(open_ground, np.floor(on_grass * rough + rnd * 0.75), 0)
# wildflowers: the bank under the big tree and along the picket fence, a few strays elsewhere
bank = (1 - smoothstep(3.0, 7.0, np.hypot((X + 5.5) / 1.4, Y + 3.0)))
flo = bank * 0.9 + (1 - smoothstep(0.3, 1.2, fd)) * (X < -2) * 0.9 + (n2 > 0.8) * (n > 0.5) * 0.3
fl = np.where(open_ground & (pd > 0.5), np.floor(flo * 0.9 + rnd * 0.62), 0)
dens = np.stack([lawn, tall, fl], -1).clip(0, 6)[::-1, ::-1].astype(np.uint8)
dens.tofile(os.path.join(OUT, "grass_density.bytes"))
print("terrain h range", H.min(), H.max(), "lawn", int(lawn.sum()), "tall", int(tall.sum()), "flowers", int(fl.sum()))
