"""World map data for the Unity mainland around the ranch (pass 1: land, regions, roads, trees).

Unity space throughout: meters, +X east, +Z north, +Y up. Sea level is y = 0.
The ranch terrain (unity/Assets/Ranch, 600 m, centered on the origin) is read only; this script builds the
12 x 12 km... no: 13 x 13 tiles of 600 m around it (-3900..3900 m), stitched to the ranch edges.

Look target: media/concept-art/world-map-render.jpg. Placement anchor: media/concept-art/world-map-guide.jpg
(by the compass in docs/world-map-guide.md: desert SW, tundra SE, busy city NE, underwater NW).

Run:  python3 -I make_world.py <ranch_data_dir> <out_data_dir> [preview.png]
Writes world.json, height.bin, splat.bin, trees.bin (all little endian, deflate compressed).
"""
import json, math, os, sys, zlib
import numpy as np
from scipy import ndimage

RANCH_DATA, OUT = sys.argv[1], sys.argv[2]
PREVIEW = sys.argv[3] if len(sys.argv) > 3 else None
os.makedirs(OUT, exist_ok=True)

TILE = 600.0
TILES = 13
HALF = TILE * TILES / 2            # 3900
RES = 256                          # height cells per tile (heightmap 257)
D = TILE / RES                     # 2.34375 m
N = TILES * RES + 1                # 3329 global height samples per side
FLOOR = -60.0                      # terrain tile y position (sea floor reference)
HSCALE = 700.0                     # terrain tile height range
SPLAT_RES = 256                    # alphamap cells per tile

LAYERS = ["grass", "meadow", "path", "field", "forest", "sand", "beach", "rock", "snow"]
L = {k: i for i, k in enumerate(LAYERS)}

rng = np.random.default_rng(20261219)
xs = (-HALF + np.arange(N) * D).astype(np.float32)
X, Z = np.meshgrid(xs, xs)          # rows = z (south -> north), cols = x (west -> east)


def fbm(scale, octaves=4, seed=0, gain=0.5):
    """Smooth noise in [-1, 1]-ish: cubic-upsampled random grids, summed over octaves."""
    r = np.random.default_rng(seed)
    out = np.zeros((N, N), np.float32)
    amp, tot, s = 1.0, 0.0, scale
    for _ in range(octaves):
        g = max(4, int(math.ceil(2 * HALF / s)) + 4)
        grid = r.standard_normal((g, g)).astype(np.float32)
        up = ndimage.zoom(grid, (N + 2 * (N / g)) / g, order=3)[: N + 8, : N + 8]
        off = r.integers(0, 4)
        out += amp * up[off: off + N, off: off + N] * 0.6
        tot += amp
        amp *= gain
        s /= 2.0
    return out / tot


def smoothstep(a, b, v):
    t = np.clip((v - a) / (b - a), 0.0, 1.0)
    return t * t * (3 - 2 * t)


def blob(cx, cz, r, wobble, seed, soft=120.0):
    """Irregular region mask (1 inside): a domain-warped disc, so it never reads as a circle or a box."""
    wx = fbm(r * 0.9, 3, seed=seed * 7 + 1) * wobble * 1.6
    wz = fbm(r * 0.9, 3, seed=seed * 7 + 2) * wobble * 1.6
    d = np.hypot(X - cx + wx, Z - cz + wz)
    return 1.0 - smoothstep(r - soft, r + soft, d)


def raster_lines(lines, width_key="w"):
    """Distance (m) to the nearest road centerline, via a rasterized polyline + EDT."""
    from PIL import Image, ImageDraw
    img = Image.new("L", (N, N), 0)
    dr = ImageDraw.Draw(img)
    for ln in lines:
        pts = [((p[0] + HALF) / D, (p[1] + HALF) / D) for p in ln["pts"]]
        dr.line(pts, fill=255, width=1)
    m = np.array(img) > 0
    return ndimage.distance_transform_edt(~m).astype(np.float32) * D


def polygon_mask(pts):
    from PIL import Image, ImageDraw
    img = Image.new("L", (N, N), 0)
    ImageDraw.Draw(img).polygon([((p[0] + HALF) / D, (p[1] + HALF) / D) for p in pts], fill=255)
    return np.array(img) > 0


# ------------------------------------------------------------------ places (Unity x east, z north)
P = {
    "ranch": [0.0, 0.0],
    "town": [560.0, 30.0], "townR": 64.0,
    "farm_heather": [470.0, 930.0], "farm_arianna": [1320.0, 720.0],
    "farm_liz": [430.0, -880.0], "farm_willow": [1300.0, -780.0],
    "dressage": [1030.0, 150.0], "jump": [1030.0, -70.0],
    "racetrack": [-520.0, 210.0], "racetrackR": [58.0, 34.0],
    "barrel": [-420.0, -330.0],
    "forest": [-420.0, 1450.0], "darkForest": [1750.0, 1500.0],
    "cave": [-1130.0, 1930.0], "underwater": [-1750.0, 2350.0],
    "mine": [2150.0, 2050.0], "city": [2850.0, 2750.0], "cityR": 430.0,
    "desert": [-2150.0, -2250.0], "tundra": [2500.0, -2500.0],
}

# Ocean on the west and north-west (the render's bay), mainland everywhere else (drive from NYC).
OCEAN = [(-HALF - 50, -1150), (-2400, -1260), (-1750, -1030), (-1380, -720), (-1170, -260), (-1090, 300),
         (-1160, 820), (-1310, 1260), (-1230, 1680), (-1060, 1950), (-1240, 2260), (-1520, 2520), (-1380, 2920),
         (-1560, 3300), (-1820, HALF + 50), (-HALF - 50, HALF + 50)]

# Dirt roads: town hub to every spoke, plus the long rides out to the far regions.
T = P["town"]
ROADS = [
    {"pts": [[300, 18], [400, 26], [T[0] - 66, T[1]]], "w": 3.2},                                   # ranch gate -> town
    {"pts": [[T[0], T[1] + 66], [520, 400], [480, 700], P["farm_heather"]], "w": 2.8},
    {"pts": [[T[0] + 50, T[1] + 45], [900, 420], [1150, 600], P["farm_arianna"]], "w": 2.8},
    {"pts": [[T[0], T[1] - 66], [520, -350], [460, -650], P["farm_liz"]], "w": 2.8},
    {"pts": [[T[0] + 50, T[1] - 45], [880, -380], [1120, -620], P["farm_willow"]], "w": 2.8},
    {"pts": [[T[0] + 66, T[1]], [800, 40], [960, 40], P["dressage"]], "w": 3.0},
    {"pts": [[960, 40], P["jump"]], "w": 3.0},
    {"pts": [[-160, 300], [-300, 260], [-440, 230]], "w": 2.8},                                        # ranch west -> track
    {"pts": [[-150, -300], [-260, -320], [P["barrel"][0] + 30, P["barrel"][1]]], "w": 2.6},
    {"pts": [P["farm_heather"], [200, 1150], [-150, 1350], [-600, 1650], [-900, 1850], [P["cave"][0] + 40, P["cave"][1]]], "w": 2.4},
    {"pts": [P["farm_arianna"], [1650, 1100], [1950, 1700], P["mine"], [2500, 2400], [P["city"][0] - 300, P["city"][1] - 300]], "w": 3.0},
    {"pts": [P["farm_willow"], [1700, -1300], [2150, -1900], [P["tundra"][0] - 500, P["tundra"][1] + 450]], "w": 2.6},
    {"pts": [P["farm_liz"], [-300, -1250], [-1100, -1600], [P["desert"][0] + 700, P["desert"][1] + 550]], "w": 2.6},
    {"pts": [[-1150, -650], [-900, -500], [-600, -400], [-300, -300]], "w": 2.4},                     # coast lane
]

# ------------------------------------------------------------------ masks
ocean = polygon_mask(OCEAN)
sd = ndimage.distance_transform_edt(~ocean).astype(np.float32) * D - ndimage.distance_transform_edt(ocean).astype(np.float32) * D
sd += fbm(700, 3, seed=1) * 150 + fbm(160, 2, seed=2) * 30          # ragged, natural shoreline
land = sd > 0

desert = blob(*P["desert"], 900, 380, seed=5, soft=160) * smoothstep(-20, 40, sd)
tundra = blob(*P["tundra"], 1050, 330, seed=6, soft=180)
forest = blob(*P["forest"], 640, 260, seed=7, soft=140)
dark = np.maximum(blob(*P["darkForest"], 620, 220, seed=8, soft=90), blob(2500, 900, 380, 160, seed=9, soft=90))
city = blob(*P["city"], P["cityR"], 60, seed=10, soft=40)
cliffs = np.exp(-(((X - P["cave"][0]) / 520) ** 2 + ((Z - P["cave"][1]) / 700) ** 2)).astype(np.float32)
north = smoothstep(3000, 3800, Z) * smoothstep(-1400, -900, X)
east_edge = smoothstep(3200, 3900, X)
south_edge = smoothstep(-3200, -3900, Z) * (1 - tundra) * (1 - desert)

road_d = raster_lines(ROADS)
road = 1.0 - smoothstep(2.6, 4.6, road_d)
road_shoulder = 1.0 - smoothstep(4.0, 16.0, road_d)

pads = [("town", P["town"], 100, 60), ("city", P["city"], P["cityR"] + 30, 80)]
for k in ["farm_heather", "farm_arianna", "farm_liz", "farm_willow"]:
    pads.append((k, P[k], 70, 50))
pads += [("dressage", P["dressage"], 55, 40), ("jump", P["jump"], 55, 40), ("racetrack", P["racetrack"], 95, 50),
         ("barrel", P["barrel"], 40, 30), ("mine", P["mine"], 45, 40), ("cave", P["cave"], 30, 25)]

# ------------------------------------------------------------------ height (meters above sea level)
h = 20 + 11 * fbm(1100, 3, seed=11) + 4.5 * fbm(300, 3, seed=12) + 1.0 * fbm(70, 2, seed=13)
h += 14 * np.maximum(0, fbm(700, 2, seed=14))                                   # rolling knolls
h = np.where(land, h * smoothstep(0, 450, sd) + 1.2 + 0.035 * np.clip(sd, 0, 60), h)
ocean_floor = -2.0 - 34 * smoothstep(0, 700, -sd) + 2.0 * fbm(200, 2, seed=15)
h = np.where(land, h, ocean_floor)

# Rocky coastal ridge by the cave: the land rises to cliffs between the normal forest and the sea.
ridge = 46 * cliffs * smoothstep(8, 70, sd) * (0.75 + 0.5 * np.abs(fbm(160, 3, seed=16)))
h += ridge

# Desert: irregular dunes (asymmetric ridges, wind from the west).
a = math.radians(28)
u = (X * math.cos(a) + Z * math.sin(a)) / 52.0 + 2.6 * fbm(380, 2, seed=17)
dunes = 7.5 * np.abs(np.sin(u)) ** 1.6 + 5 * np.abs(fbm(220, 3, seed=18)) + 3
h = h * (1 - desert) + (np.maximum(h * 0.5, 6) + dunes) * desert

# Tundra: snowy rocky mountains rising to the south-east corner.
rid = np.clip(1 - np.abs(fbm(520, 5, seed=19, gain=0.55)), 0, 1)
rise = smoothstep(0.0, 1.0, tundra) * (0.35 + 0.65 * smoothstep(-1500, -3600, Z + (X - 2500) * -0.4))
h += rise * (40 + 260 * rid ** 2.2)

# Far edges: Blue Ridge-style mountains north, hills east and south (the edge of the playable land).
h += north * (120 + 230 * (1 - np.abs(fbm(450, 4, seed=20)))) * smoothstep(5, 120, sd)
h += east_edge * (60 + 120 * (1 - np.abs(fbm(400, 3, seed=21))))
h += south_edge * (50 + 90 * (1 - np.abs(fbm(400, 3, seed=22))))
h += dark * 10 * np.abs(fbm(260, 2, seed=23))                                    # a little relief under the pines

# Pads: level ground for the town, farms, venues; roads cut a gentle bench.
smooth = ndimage.gaussian_filter(h, 40 / D)
for name, c, r, fall in pads:
    d = np.hypot(X - c[0], Z - c[1])
    w = 1 - smoothstep(r, r + fall, d)
    ci, cj = int((c[1] + HALF) / D), int((c[0] + HALF) / D)
    target = float(smooth[ci, cj])
    if name == "cave":
        target = float(h[ci, cj])
    h = h * (1 - w) + target * w
road_level = ndimage.gaussian_filter(h, 14 / D)
h = h * (1 - road_shoulder * 0.85) + road_level * road_shoulder * 0.85

# Stitch to the ranch: its 600 m terrain sits at the origin (y 0, 60 m range, 513 samples, rows = z).
rmeta = json.load(open(os.path.join(RANCH_DATA, "layout.json")))["terrain"]
rres, rsize, rh = rmeta["heightRes"], rmeta["size"], rmeta["height"]
ranch = np.fromfile(os.path.join(RANCH_DATA, "terrain_height.bytes"), dtype="<u2").reshape(rres, rres).astype(np.float32) / 65535 * rh
# The ranch raster's rows run along Unity z, cols along Unity x, from the terrain's corner (-size/2, -size/2).
step = int(round((rres - 1) / (rsize / D)))                      # 2
i0 = int(round((-rsize / 2 + HALF) / D))
n_r = int(round(rsize / D)) + 1
rsub = ranch[::step, ::step][:n_r, :n_r]
# Distance outside the ranch square; heights there blend from the edge-extended ranch to the world.
cx = np.clip(X, -rsize / 2, rsize / 2)
cz = np.clip(Z, -rsize / 2, rsize / 2)
out_d = np.hypot(X - cx, Z - cz)
ri = np.clip(np.round((cz + rsize / 2) / D).astype(int), 0, n_r - 1)
rj = np.clip(np.round((cx + rsize / 2) / D).astype(int), 0, n_r - 1)
edge_h = rsub[ri, rj]
# Edge extension alone streaks outward; blur it with distance so the hills flow out of the ranch naturally.
e_blur = ndimage.gaussian_filter(edge_h, 60 / D)
edge_h = edge_h * (1 - smoothstep(0, 90, out_d)) + e_blur * smoothstep(0, 90, out_d)
wb = smoothstep(0, 360, out_d)
h = edge_h * (1 - wb) + h * wb
h[i0:i0 + n_r, i0:i0 + n_r] = rsub

# ------------------------------------------------------------------ splat weights
gy, gx = np.gradient(h, D)
slope = np.degrees(np.arctan(np.hypot(gx, gy)))
W = np.zeros((len(LAYERS), N, N), np.float32)
n1 = fbm(180, 3, seed=30)
W[L["grass"]] = 1.0
W[L["meadow"]] = np.clip(0.5 + 1.4 * n1, 0, 1) * 0.8
# Patchwork fields around farms and north of town (render), as rotated rectangles.
fields = np.zeros((N, N), np.float32)
fr = np.random.default_rng(31)
field_centers = []
for c in [P["farm_heather"], P["farm_arianna"], P["farm_liz"], P["farm_willow"], [100, 1100], [-150, 700],
          [900, 950], [1500, 300], [300, -1300], [900, -1200], [-700, -700], [1700, -600]]:
    for _ in range(9):
        fx, fz = c[0] + fr.uniform(-380, 380), c[1] + fr.uniform(-320, 320)
        if np.hypot(fx - P["town"][0], fz - P["town"][1]) < 160 or (abs(fx) < 340 and abs(fz) < 340):
            continue
        field_centers.append((fx, fz, fr.uniform(40, 95), fr.uniform(30, 70), fr.uniform(0, 3.14), fr.integers(0, 2)))
for fx, fz, a_, b_, ang, kind in field_centers:
    ca, sa = math.cos(ang), math.sin(ang)
    lx = (X - fx) * ca + (Z - fz) * sa
    lz = -(X - fx) * sa + (Z - fz) * ca
    m = (1 - smoothstep(a_ - 3, a_ + 3, np.abs(lx))) * (1 - smoothstep(b_ - 3, b_ + 3, np.abs(lz)))
    fields = np.maximum(fields, m * (1.0 if kind else 0.55))
fields *= (1 - forest) * (1 - dark) * (1 - desert) * (1 - tundra) * smoothstep(60, 140, sd)
# Golden grain fields (kind 1) cover their plots fully; kind 0 plots are green crops (meadow layer).
gold = smoothstep(0.7, 0.95, fields)
greenc = smoothstep(0.35, 0.5, fields) * (1 - gold)
W[L["field"]] = gold * 8.0 + greenc * 0.6
W[L["grass"]] *= 1 - 0.95 * np.maximum(gold, greenc)
W[L["meadow"]] = W[L["meadow"]] * (1 - gold) + greenc * 5.0
W[L["meadow"]] += (fields > 0) * (fields < 0.7) * 0.0
W[L["forest"]] = np.clip(forest * 1.3 + dark * 1.6 + north * 0.9, 0, 1.6) * (1 - desert)
W[L["sand"]] = desert * 3.0
dcore = smoothstep(0.12, 0.55, desert)
W[L["grass"]] *= (1 - dcore) * (1 - 0.9 * smoothstep(0.2, 0.6, tundra))
W[L["meadow"]] *= (1 - dcore) * (1 - smoothstep(0.2, 0.6, tundra))
beach = (1 - smoothstep(30, 60 + 25 * fbm(120, 2, seed=32), sd)) * (1 - cliffs * smoothstep(10, 30, sd))
W[L["beach"]] = np.where(sd < 4, 3.0, beach * 3.0)
rock = smoothstep(26, 40, slope) + cliffs * smoothstep(12, 30, sd) * smoothstep(14, 26, slope) * 2
W[L["rock"]] = rock * 3.0 * (1 - 0.75 * tundra)
snow = np.maximum(tundra * smoothstep(0.2, 0.7, tundra), smoothstep(165, 250, h + 25 * n1))
W[L["snow"]] = snow * 3.5 * (1 - smoothstep(34, 48, slope) * 0.7)
W[L["path"]] = road * 6.0 + city * 0.0
for name, c, r, fall in pads:
    if name in ("town", "city", "cave"):
        continue
    d = np.hypot(X - c[0], Z - c[1])
    W[L["meadow"]] += (1 - smoothstep(r * 0.6, r, d)) * 1.2           # mown yards
d_town = np.hypot(X - P["town"][0], Z - P["town"][1])
W[L["path"]] += (1 - smoothstep(P["townR"] - 6, P["townR"] + 4, d_town)) * 4.0     # packed town streets (pass 2 paves)
W /= W.sum(axis=0, keepdims=True)

# ------------------------------------------------------------------ trees
PROTOS = ["TreeA", "TreeB", "TreeC", "TreeFarA", "TreeFarB", "PineA", "PineB", "AutumnA"]
PI = {k: i for i, k in enumerate(PROTOS)}
clear = np.ones((N, N), np.float32)
clear *= smoothstep(6, 14, road_d)
for name, c, r, fall in pads:
    d = np.hypot(X - c[0], Z - c[1])
    clear *= smoothstep(r, r + 15, d)
clear *= smoothstep(15, 40, sd) * (1 - desert) * (fields < 0.05)
clear *= np.maximum(np.abs(X) > 330, np.abs(Z) > 330)            # the ranch places its own trees
groves = np.clip((fbm(240, 3, seed=40) + 0.12) * 3.4, 0, 1)         # woods between farms, not wall to wall
dens_broad = np.clip(forest * 1.0 + groves * 0.55 * (1 - dark), 0, 1) * (1 - tundra * 0.9)
dens_pine = np.clip(dark * 1.25 + north * 0.85 * smoothstep(250, 180, h) + tundra * 0.12 * smoothstep(200, 120, h), 0, 1.25)
dens_broad *= clear * smoothstep(36, 26, slope)
dens_pine *= clear * smoothstep(40, 28, slope) * (1 - snow * 0.6)

trees = []
tr = np.random.default_rng(41)
CELL = 7.0
cells = np.arange(-HALF, HALF, CELL)
gx_, gz_ = np.meshgrid(cells, cells)
gx_ = (gx_ + tr.uniform(0, CELL, gx_.shape)).ravel()
gz_ = (gz_ + tr.uniform(0, CELL, gz_.shape)).ravel()
ii = np.clip(((gz_ + HALF) / D).astype(int), 0, N - 1)
jj = np.clip(((gx_ + HALF) / D).astype(int), 0, N - 1)
roll = tr.uniform(0, 1, gx_.shape)
pb = dens_pine[ii, jj] * 0.95          # dark forest: tight packing (~1 tree / 50 m2)
bb = dens_broad[ii, jj] * 0.75         # normal forest: open glades, rounder crowns
is_pine = roll < pb
is_broad = (~is_pine) & (roll < pb + bb)
autumn = np.clip(forest[ii, jj] * 0.55 + 0.1, 0, 0.6)
pick = tr.uniform(0, 1, gx_.shape)
for mask, kinds in [(is_pine, None), (is_broad, None)]:
    idx = np.nonzero(mask)[0]
    for k in idx:
        if mask is is_pine:
            proto = PI["PineA"] if pick[k] < 0.55 else PI["PineB"]
            s = tr.uniform(0.6, 1.5) * (1.1 if dark[ii[k], jj[k]] > 0.5 else 0.95)
        else:
            if pick[k] < autumn[k]:
                proto = PI["AutumnA"]
            else:
                proto = [PI["TreeFarA"], PI["TreeFarB"], PI["TreeA"], PI["TreeB"], PI["TreeC"]][int(pick[k] * 97) % 5]
            s = tr.uniform(0.8, 1.25)
        trees.append((gx_[k], gz_[k], proto, s, tr.uniform(0, 360)))
# Hedgerows: tree lines along some field edges, as in the render's patchwork.
hr = np.random.default_rng(42)
for fx, fz, a_, b_, ang, kind in field_centers:
    ca, sa = math.cos(ang), math.sin(ang)
    for edge in range(4):
        if hr.uniform() > 0.45:
            continue
        L_ = a_ if edge < 2 else b_
        off = (b_ + 5) if edge < 2 else (a_ + 5)
        sgn = 1 if edge % 2 == 0 else -1
        for u_ in np.arange(-L_, L_, 7.5):
            if hr.uniform() < 0.25:
                continue
            lx, lz = (u_, sgn * off) if edge < 2 else (sgn * off, u_)
            wx = fx + lx * ca - lz * sa + hr.uniform(-1.5, 1.5)
            wz = fz + lx * sa + lz * ca + hr.uniform(-1.5, 1.5)
            i_, j_ = int((wz + HALF) / D), int((wx + HALF) / D)
            if not (0 <= i_ < N and 0 <= j_ < N) or clear[i_, j_] < 0.5 and fields[i_, j_] < 0.05:
                continue
            if road_d[i_, j_] < 8 or sd[i_, j_] < 20:
                continue
            proto = [PI["TreeFarA"], PI["TreeFarB"], PI["TreeC"], PI["AutumnA"]][hr.integers(0, 4)]
            trees.append((wx, wz, proto, hr.uniform(0.75, 1.15), hr.uniform(0, 360)))
trees = np.array(trees, np.float32)
print("trees", len(trees), {p: int((trees[:, 2] == i).sum()) for i, p in enumerate(PROTOS)})

# ------------------------------------------------------------------ write
def deflate(path, arr):
    raw = np.ascontiguousarray(arr).tobytes()
    comp = zlib.compress(raw, 9)
    open(path, "wb").write(comp)
    print(os.path.basename(path), len(raw) // 1024, "KB ->", len(comp) // 1024, "KB")

hq = np.clip((h - FLOOR) / HSCALE, 0, 1)
hq = np.round(hq * 65535).astype("<u2")
# Delta-code rows so the smooth heightfield compresses well.
delta = hq.astype(np.int32)
delta[:, 1:] = np.diff(delta, axis=1)
deflate(os.path.join(OUT, "height.bin"), (delta & 0xFFFF).astype("<u2"))

# Alphamap cells: TILES*SPLAT_RES per side, sampled at cell centers from the height-sample grid.
S = TILES * SPLAT_RES
cc = (np.arange(S) + 0.5) * (N - 1) / S
Wc = np.stack([ndimage.map_coordinates(W[k], np.meshgrid(cc, cc, indexing="ij"), order=1) for k in range(len(LAYERS))], -1)
Wc /= Wc.sum(axis=-1, keepdims=True)
deflate(os.path.join(OUT, "splat.bin"), np.round(Wc * 255).astype(np.uint8))
deflate(os.path.join(OUT, "trees.bin"), trees.astype("<f4"))

meta = {
    "tile": TILE, "tiles": TILES, "half": HALF, "heightRes": RES + 1, "splatRes": SPLAT_RES,
    "floor": FLOOR, "heightScale": HSCALE, "seaLevel": 0.0, "layers": LAYERS, "protos": PROTOS,
    "ranchTile": [TILES // 2, TILES // 2], "treeCount": int(len(trees)),
    "places": {k: v for k, v in P.items()}, "roads": ROADS,
    "placeList": [{"name": k, "x": float(v[0]), "z": float(v[1])} for k, v in P.items() if isinstance(v, list) and k != "racetrackR"],
}
json.dump(meta, open(os.path.join(OUT, "world.json"), "w"), indent=1)

# Water: depth below sea level over the whole world (R, 0..40 m), sampled by the water shader in world space so
# the sea shades from turquoise shallows to deep blue with no depth texture. Plus a tiling ripple normal map.
from PIL import Image
WD = 1024
cw = np.linspace(0, N - 1, WD)
# Image top row is v = 1 = north, so flip rows (array row 0 is south).
dep = ndimage.map_coordinates(np.clip(-h, 0, 40) / 40.0, np.meshgrid(cw, cw, indexing="ij"), order=1)
Image.fromarray(np.uint8(np.round(dep[::-1] * 255))).convert("RGB").save(os.path.join(OUT, "..", "Art", "Textures", "world_water_depth.png"))
NW = 512
fr = np.fft.fftfreq(NW)
KX, KY = np.meshgrid(fr, fr)
K = np.hypot(KX, KY) + 1e-6
spec = (np.random.default_rng(50).standard_normal((NW, NW)) + 1j * np.random.default_rng(51).standard_normal((NW, NW)))
spec *= np.exp(-((K - 0.035) / 0.03) ** 2) * (1 + 0.6 * np.cos(np.arctan2(KY, KX)) ** 2)
wave = np.real(np.fft.ifft2(spec))
wave /= np.abs(wave).max()
gy_, gx_ = np.gradient(wave)
nx, ny = -gx_ * 9, -gy_ * 9
nz = np.ones_like(nx)
ln = np.sqrt(nx * nx + ny * ny + nz * nz)
nrm = np.stack([nx / ln, ny / ln, nz / ln], -1) * 0.5 + 0.5
Image.fromarray(np.uint8(np.round(nrm * 255))).save(os.path.join(OUT, "..", "Art", "Textures", "world_water_ripple.png"))

if PREVIEW:
    from PIL import Image
    col = np.array([[0.36, 0.52, 0.20], [0.50, 0.58, 0.26], [0.55, 0.45, 0.32], [0.80, 0.70, 0.30],
                    [0.22, 0.28, 0.14], [0.86, 0.74, 0.50], [0.90, 0.84, 0.66], [0.48, 0.46, 0.44], [0.95, 0.96, 0.98]])
    rgb = np.tensordot(np.moveaxis(W, 0, -1), col, axes=1)
    ls = np.clip(0.75 + (-gx * 0.6 + gy * 0.6) * 1.2, 0.35, 1.3)[..., None]
    rgb = rgb * ls
    water = (h < 0)[..., None]
    deep = np.clip(-h / 30, 0, 1)[..., None]
    rgb = np.where(water, (1 - deep) * np.array([0.25, 0.70, 0.75]) + deep * np.array([0.05, 0.30, 0.55]), rgb)
    img = np.clip(rgb[::-1] * 255, 0, 255).astype(np.uint8)    # north up
    im = Image.fromarray(img).resize((1300, 1300), Image.LANCZOS)
    px = im.load()
    for x, z, p, s, r in trees[::3]:
        u, v = int((x + HALF) / (2 * HALF) * 1300), int((HALF - z) / (2 * HALF) * 1300)
        if 0 <= u < 1300 and 0 <= v < 1300:
            px[u, v] = (12, 26, 12) if p in (5, 6) else ((150, 90, 30) if p == 7 else (40, 70, 25))
    im.save(PREVIEW)
    print("preview", PREVIEW)
