"""World map data for the Unity mainland around the ranch (pass 1: land, regions, roads, trees).

Unity space throughout: meters, +X east, +Z north, +Y up. Sea level is y = 0.
The ranch terrain (unity/Assets/Ranch, 600 m, centered on the origin) is read only; this script builds the
15 x 15 tiles of 600 m around it (-4500..4500 m, about 5.6 mi a side), stitched to the ranch edges.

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
TILES = 15                         # 9 km, about 5.6 mi a side (user, Dec 23: "5.6ish miles each side")
HALF = TILE * TILES / 2            # 4500
RES = 256                          # height cells per tile (heightmap 257)
D = TILE / RES                     # 2.34375 m
N = TILES * RES + 1                # 3841 global height samples per side
FLOOR = -60.0                      # terrain tile y position (sea floor reference)
HSCALE = 700.0                     # terrain tile height range
SPLAT_RES = 256                    # alphamap cells per tile

LAYERS = ["grass", "meadow", "path", "field", "forest", "sand", "beach", "rock", "snow", "redrock"]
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
    # B175: everything a rider visits daily sits within about a minute's gallop (11.5 m/s) of the ranch; the
    # wilderness and the far regions stay vast beyond that ring.
    "town": [440.0, 30.0], "townR": 64.0,
    "farm_heather": [400.0, 520.0], "farm_arianna": [860.0, 470.0],
    "farm_liz": [390.0, -520.0], "farm_willow": [860.0, -460.0],
    # B401: "All show arenas should be closer together, like a show grounds". One grounds east of town, on an avenue
    # that runs east from the road fork: dressage and barrels on its north side, jumping and the track on its south.
    "showgrounds": [690.0, 12.0],
    "dressage": [640.0, 80.0], "jump": [630.0, -47.0],
    "racetrack": [735.0, -50.0], "racetrackR": [58.0, 34.0],
    "barrel": [722.0, 75.0],
    "forest": [-420.0, 1450.0], "darkForest": [1750.0, 1500.0],
    "cave": [-1055.0, 1930.0], "underwater": [-1750.0, 2350.0],
    "mercity": [-2300.0, 2500.0],          # hidden: deep sea floor (about 35 m down), reached only through the cave (B151)
    "mine": [2750.0, 2650.0], "city": [3450.0, 3350.0], "cityR": 430.0,   # B688: moved out 600 m with the world
    # B407, B408: a village at the end of the tundra road and one on the sand at the end of the desert road
    "village_winter": [2450.0, -2500.0], "village_desert": [-2750.0, -2950.0],   # desert village moved with the desert (B751)
    "desert": [-3150.0, -3250.0], "tundra": [3000.0, -3000.0],                    # desert pushed into the south-west corner (B751)
}

# Ocean on the west and north-west (the render's bay), mainland everywhere else (drive from NYC).
# B1110 (user, Dec 24: "the sea only 2 sq mi instead of current 6.2 sq mi", then "more sea-like but same size"):
# a gulf of the open ocean, about 2 sq mi, over the hidden sea city. The whole west edge between its two shores is
# open water, the shores run in from the edge past a lighthouse cape (north) and a driftwood cove (south), and its
# east end rounds the sea city at about 880 m, so the city floor stays 33-36 m down (B151: nothing shows from above).
# Gannet Rock, a small island, sits in the mouth. The old sea's land is filled by later blocks (B1111-B1119).
SEA_C, SEA_R, SEA_MW = (-2300.0, 2500.0), 880.0, 970.0      # the round east end's center and radius; the mouth's half width
_sx, _sz = SEA_C
_sea_e = -HALF - 60
_ra = lambda a_: SEA_R - 50 * max(0.0, math.sin(math.radians(2 * a_))) if a_ > 0 else SEA_R   # pulled in a little north-east (Gull Harbor)
OCEAN = ([(_sea_e, _sz + SEA_MW), (-4150, _sz + SEA_MW - 30), (-3750, _sz + SEA_MW - 60), (-3450, _sz + SEA_MW - 100),
          (-3330, _sz + SEA_MW - 250), (-3200, _sz + SEA_MW - 230), (-3080, _sz + SEA_MW - 80), (-2800, _sz + SEA_MW - 30),
          (-2550, _sz + SEA_R + 10)] +
         [(_sx + _ra(a_) * math.cos(math.radians(a_)), _sz + _ra(a_) * math.sin(math.radians(a_))) for a_ in range(90, -91, -15)] +
         [(-2600, _sz - SEA_R - 40), (-2900, _sz - SEA_MW - 60), (-3150, _sz - SEA_MW + 40), (-3500, _sz - SEA_MW - 20),
          (-3800, _sz - SEA_MW + 40), (-4150, _sz - SEA_MW + 10), (_sea_e, _sz - SEA_MW)])
GANNET = [(-4250, 2470), (-4130, 2600), (-3960, 2590), (-3880, 2480), (-3940, 2370), (-4120, 2350)]   # Gannet Rock
HEADLAND = (-3320.0, 3300.0)                                 # the lighthouse cape

# ------------------------------------------------------------------ masks
ocean = polygon_mask(OCEAN) & ~polygon_mask(GANNET)
sd = ndimage.distance_transform_edt(~ocean).astype(np.float32) * D - ndimage.distance_transform_edt(ocean).astype(np.float32) * D
_hl = np.exp(-(((X - HEADLAND[0]) / 450) ** 2 + ((Z - HEADLAND[1]) / 300) ** 2)).astype(np.float32)
sd += (fbm(700, 3, seed=1) * 150 + fbm(160, 2, seed=2) * 30) * (1 - 0.85 * _hl)   # ragged, natural shoreline (calmer on the headland)
_gn = polygon_mask(GANNET)                                   # the island keeps its shape through the noise
sd = np.where(_gn, np.maximum(sd, np.minimum(ndimage.distance_transform_edt(_gn).astype(np.float32) * D, 60.0)), sd)
print("sea %.2f km2 (%.2f sq mi)" % (float((sd < 0).sum()) * D * D / 1e6, float((sd < 0).sum()) * D * D / 2589988.0))
land = sd > 0
SD = sd                            # kept under a second name: a later loop reuses "sd" for shop doors

# The Beach (B1112): where the beach lane from the ranch's west gate meets the sea's south-east shore.
def _shore(x, z, dx, dz):
    n_ = math.hypot(dx, dz)
    for t_ in range(0, 1500, 4):
        px_, pz_ = x + dx / n_ * t_, z + dz / n_ * t_
        if SD[int((pz_ + HALF) / D), int((px_ + HALF) / D)] < 14:
            return [round(px_, 1), round(pz_, 1)]
    raise SystemExit("no shore found")
P["beach"] = _shore(-1450.0, 1750.0, -850.0, 750.0)
BEACH = P["beach"]
# The Beach place (B342): within about 300 m of the lane's end the shore is a wide, flat sand beach with low dunes.
beach_zone = 1 - smoothstep(190, 320, np.hypot(X - BEACH[0], Z - BEACH[1]))
print("shore margin (m)", {k_: int(sd[int((P[k_][1] + HALF) / D), int((P[k_][0] + HALF) / D)]) for k_ in ("racetrack", "barrel", "farm_liz", "town")})
print("beach", BEACH, "from the west gate %.0f m" % math.hypot(BEACH[0] + 300, BEACH[1] - 196))

# Dirt roads: town hub to every spoke, plus the long rides out to the far regions.
T = P["town"]
FORK = [570, 35]                                                                                     # east of town
ROADS = [
    {"pts": [[300, 18], [340, 22], [T[0] - 66, T[1]]], "w": 3.2},                                   # ranch gate -> town
    {"pts": [[T[0], T[1] + 66], [430, 250], [410, 400], P["farm_heather"]], "w": 2.8},
    {"pts": [FORK, [585, 200], [680, 340], [780, 420], P["farm_arianna"]], "w": 2.8},               # east-gate fork
    {"pts": [[T[0], T[1] - 66], [430, -250], [410, -400], P["farm_liz"]], "w": 2.8},
    {"pts": [FORK, [585, -190], [680, -330], [780, -410], P["farm_willow"]], "w": 2.8},
    {"pts": [[T[0] + 66, T[1]], FORK, [600, 36], [640, 36], [735, 36], [800, 36]], "w": 3.6},        # the show grounds avenue
    {"pts": [[640, 36], [640, 47]], "w": 3.0},                                                       # dressage gate (A end)
    {"pts": [[600, 36], [603, -20], [607, -46]], "w": 3.0},                                          # jump ring gate (west side)
    {"pts": [[722, 36], [722, 47]], "w": 3.0},                                                       # barrel pen gate
    {"pts": [[735, 36], [735, -6]], "w": 3.0},                                                       # track gate (north side)
    {"pts": [[-300, 196], [-360, 120], [-420, -60], [-440, -250], [-408, -445]], "w": 2.6},          # ranch west -> the beach lane
    {"pts": [[-150, -300], [-170, -360], [-185, -431], [-235, -425], [-300, -432], [-408, -445]], "w": 2.6},   # ranch south -> the west lane
    {"pts": [P["farm_heather"], [330, 850], [200, 1150], [-150, 1350], [-600, 1650], [-900, 1850], [P["cave"][0] + 40, P["cave"][1]]], "w": 2.4},
    {"pts": [P["farm_arianna"], [1250, 800], [1650, 1100], [1950, 1700], [2400, 2250], P["mine"], [3043, 2750], [3043, 2943]], "w": 3.0},   # ends at a street corner on the city's south-west edge (B674)
    {"pts": [P["farm_willow"], [1300, -850], [1700, -1300], [2150, -1900], [2600, -2350], [P["tundra"][0] - 500, P["tundra"][1] + 450]], "w": 2.6},
    {"pts": [P["farm_liz"], [150, -900], [-300, -1250], [-1100, -1600], [-1550, -2000], [P["desert"][0] + 700, P["desert"][1] + 550], P["village_desert"]], "w": 2.6},
    {"pts": [BEACH, [-1450, 1750], [-1250, 1350], [-1050, 900], [-750, 500], [-360, 120]], "w": 2.4},   # beach lane (B1112)
]
# The bigger world's new land (B676-B684, B688). Roads 17-24 (appended, so the older indices above stay).
P.update({
    "lighthouse": [-3320.0, 3300.0], "ruins": [705.0, 3390.0], "marsh": [-1530.0, 2880.0], "lake": [-150.0, 2750.0], "quarry": [1700.0, 3690.0], "ranger": [-240.0, 3610.0],
    # more for the mesa, tundra and desert, and the land the desert left (B750-B752)
    "arch": [-140.0, -2892.0], "hoodoos": [-520.0, -3120.0], "overlook": [890.0, -3390.0], "canyoncamp": [505.0, -3545.0],
    "falls": [1130.0, -3965.0], "oasis": [-3350.0, -3450.0], "well": [-2262.0, -2572.0], "igloos": [3000.0, -2672.0],
    "icelake": [3985.0, -2720.0], "trapper": [3878.0, -2590.0], "aurora": [3310.0, -2472.0], "windmills": [-1900.0, -1420.0],
    "fairground": [1250.0, -430.0], "xc": [1650.0, -700.0], "orchard": [2700.0, -520.0], "lookout": [3420.0, -420.0],
    "hills": [3050.0, -350.0], "canyon": [650.0, -3500.0], "pines": [3550.0, 1450.0], "logcamp": [3250.0, 1420.0],
    "pass": [4050.0, -1720.0], "hut": [4130.0, -1650.0],
})
ROADS += [
    {"pts": [[-900, 1850], [-850, 2250], [-1100, 2650], [-1400, 2950], [-1560, 3270], [-1800, 3480], [-1950, 3700]], "w": 2.4},   # 17 north coast road
    {"pts": [[800, 36], [1050, -60], [1350, -250], [1800, -360], [2250, -330], [2700, -250], [3100, -170], [3420, -230]], "w": 2.8},  # 18 east road
    {"pts": [[150, -900], [250, -1400], [380, -1900], [450, -2350], [560, -2800], [650, -3150]], "w": 2.6},    # 19 south road
    {"pts": [[1950, 1700], [2400, 1600], [2850, 1530], [3250, 1450]], "w": 2.6},                        # 20 logging road
    {"pts": [[2600, -2350], [3000, -2160], [3400, -2010], [3700, -1930], [3950, -1820], [3760, -1760], [3980, -1680], [4130, -1660]], "w": 2.4},  # 21 the pass: switchbacks to the hut
    {"pts": [[-1950, 3700], [-2500, 3760], [-3000, 3650], [-3260, 3480], [-3315, 3335]], "w": 2.2},       # 22 lighthouse lane, round the north shore to the cape (B1111)
    {"pts": [[900, 3050], [790, 3230], [712, 3372]], "w": 2.2},                                           # 23 ruins lane (off the north road)
    {"pts": [[1350, -250], [1270, -360]], "w": 2.4},                                                      # 24 fairground gate
    {"pts": [[3100, -170], [3300, -330], [3405, -400]], "w": 2.2},                                         # 25 lookout lane
    # The north (user, Dec 23: "north hasn't been filled out yet?"): a road from Pine Hollow along the foothills
    # to the city's west side, with Fernhill, Mirror Lake and the castle ruins on it.
    {"pts": [[200, 1150], [330, 1700], [480, 2300], [620, 2800], [900, 3050], [1500, 3180], [2100, 3300], [2545, 3460]], "w": 2.8},   # 26 north road
    {"pts": [[480, 2300], [250, 2600], [45, 2752]], "w": 2.2},                                             # 27 lake lane
    {"pts": [[1500, 3180], [1620, 3450], [1692, 3640]], "w": 2.4},                                         # 28 quarry lane
    {"pts": [[620, 2800], [350, 3100], [0, 3400], [-225, 3590]], "w": 2.0},                                # 29 ranger trail
    {"pts": [[-1550, -2000], [-1200, -2450], [-800, -2750], [-400, -2880], [-100, -2900], [300, -3200], [500, -3550], [900, -3700],
             [1118, -3945]], "w": 2.6},                                                                    # 30 mesa road, on through the canyon
    {"pts": [[2450, -2500], [2800, -2600], [3000, -2650], [3300, -2450], [3800, -2420], [3890, -2570]], "w": 2.2},   # 31 tundra trail
    {"pts": [[650, -3150], [800, -3250], [884, -3378]], "w": 2.0},                                         # 32 mesa overlook trail
    {"pts": [[-2750, -2950], [-3050, -3200], [-3322, -3430]], "w": 2.0},                                   # 33 oasis track
    {"pts": [[-1100, -1600], [-1800, -1500], [-2450, -1250], [-2850, -1000]], "w": 2.4},                   # 34 south-west coast road
]
# --- the east ridge (B1020-B1029): Hillside Chapel above Timber Pond, Ridge Vineyard and its winery on the east
# slope, the Standing Stones on the hilltop. A lane runs from the east road's end north over the ridge to the logging
# camp, with short paths to each place (user, Dec 24: "Between Timber Pond and Hilltop Lookout needs some landmarks").
P.update({"chapel": [3348.0, 742.0], "winery": [3424.0, 330.0], "stones": [3185.0, 300.0], "vineyard": [3477.5, 300.0]})
RIDGE_LANE = {"pts": [[3420, -230], [3395, -60], [3372, 120], [3376, 290], [3362, 470], [3305, 640], [3290, 800],
                      [3245, 960], [3196, 1120], [3200, 1300], [3250, 1450]], "w": 2.4}
RIDGE_PATHS = [{"pts": [[3376, 300], [3300, 302], [3205, 300]], "w": 1.6},                      # to the standing stones
               {"pts": [[3297, 742], [3336, 742]], "w": 1.6},                                    # to the chapel door
               {"pts": [[3374, 330], [3413, 330]], "w": 1.8},                                    # to the winery door
               # the farm's own tracks (B1685): to the farm shop, the equipment barn, the cellar, the bunkhouse, the house
               {"pts": [[3398, 330], [3398, 318]], "w": 1.8}, {"pts": [[3396, 330], [3396, 349]], "w": 2.2},
               {"pts": [[3403, 330], [3408, 346], [3416, 358]], "w": 1.8}, {"pts": [[3404, 330], [3411, 314], [3416, 301]], "w": 1.4},
               {"pts": [[3369, 384], [3388, 384]], "w": 1.4}]
ROADS += [RIDGE_LANE] + RIDGE_PATHS
# --- the old sea bed (B1112): with the sea down to about 2 sq mi, a prairie road runs west from the beach lane across
# the new land to the west coast road, with a lane north to Driftwood Cove on the sea's south shore.
SR0 = len(ROADS)                       # ROADS[SR0:SR0 + 11], wherever other blocks put theirs
ROADS += [
    {"pts": [[-750, 500], [-1100, 560], [-1600, 640], [-2000, 660], [-2500, 700], [-3000, 720], [-3500, 760], [-3950, 800]], "w": 2.6},   # SR0 prairie road
    {"pts": [[-3000, 720], [-2950, 1000], [-2900, 1200]], "w": 2.2},                                    # SR0 + 1 Driftwood Cove lane
    # the old sea bed's landmarks (B1113-B1119)
    {"pts": [[-3500, 760], [-3700, 500], [-3800, 200], [-3700, -150], [-3500, -300], [-3380, -100], [-3420, 300], [-3500, 760]], "w": 1.8},   # SR0 + 2 Endurance Trail loop
    {"pts": [[-440, -250], [-700, -230], [-830, -215]], "w": 2.0},                                      # SR0 + 3 Sunflower Fields lane
    {"pts": [[-750, 500], [-860, 360], [-965, 245]], "w": 2.2},                                        # SR0 + 4 Rodeo Grounds lane
    {"pts": [[-2500, 700], [-2480, 300], [-2470, -20]], "w": 2.2},                                     # SR0 + 5 Hunt Club lane
    {"pts": [[-2000, 660], [-2000, 760]], "w": 2.4},                                                   # SR0 + 6 Willowmere lane
    {"pts": [[-4012, -150], [-4095, -155]], "w": 2.0},                                                 # SR0 + 7 Cattle Drive Camp lane
    {"pts": [[-2500, 3760], [-2540, 3950], [-2590, 4080]], "w": 2.2},                                  # SR0 + 8 Bison Ranch lane
    {"pts": [[-3000, 3650], [-3400, 3800], [-3830, 3915]], "w": 1.8},                                  # SR0 + 9 Hawk Ridge trail
    {"pts": [[-2800, 3694], [-2800, 3858]], "w": 2.0},                                                 # SR0 + 10 Blackberry Homestead lane
]
P.update({"wildflats": [-3000.0, 420.0], "willowmere": [-2000.0, 770.0], "sunflowers": [-1000.0, -210.0], "rodeo": [-1000.0, 230.0],
          "huntclub": [-2500.0, -200.0], "bisonranch": [-2600.0, 4120.0], "cattlecamp": [-4120.0, -160.0], "hawkridge": [-3850.0, 3930.0],
          "blackberry": [-2800.0, 3880.0], "picnic": [-935.0, 700.0]})
SEA_PLACES = []                        # map places of the old sea bed (B1110-B1119), appended after every older place
ICE_R = 100.0                                         # the frozen lake's radius
LAKE_A, LAKE_B = 170.0, 110.0                         # Mirror Lake: half length (east-west) and half width
# The river (B677): from the east hills across the south to the sea, through a valley it has cut. Roads cross it at
# a covered bridge (the tundra road) and at two fords (the south road and the desert road).
RIVER = [(4480, -1450), (3900, -1560), (3300, -1650), (2700, -1700), (2100, -1640), (1500, -1880), (900, -2040),
         (380, -2130), (-200, -2050), (-800, -1860), (-1300, -1720), (-1900, -1380), (-2500, -1050), (-2900, -800),
         (-3150, -250), (-3300, 350), (-3350, 900), (-3400, 1560)]   # B1112: on north across the old sea bed to the sea
# West between the sea and the desert (B1010-B1019; user Dec 24: "Western map, south of sea, needs to be filled
# out", "North of desert"): a coast road on west from Seabreeze Farm to the fishing town of Westport and on to the
# Heron Marsh boardwalk, West Range Ranch down a lane south of it, and the Old Mission ruins on a trail north of
# the Old Well. Three roads, before the town lanes (nothing looks those up by index).
P.update({"westrange": [-3420.0, -1430.0], "heron": [-3350.0, 1500.0], "mission": [-2400.0, -2160.0],
          "linecamp": [-4000.0, -1880.0], "bluffs": [-3660.0, -2195.0], "cottonwood": [-3780.0, -1640.0]})
# Red Bluffs (B1016): a broken sandstone escarpment where the grass meets the desert, west of the mission.
BLUFF_LINE = [(-4350, -2300), (-3950, -2262), (-3650, -2252), (-3350, -2290), (-3050, -2350)]
WR0 = len(ROADS)                       # the west's roads are ROADS[WR0:WR0 + 3], wherever other blocks put theirs
ROADS += [
    {"pts": [[-2450, -1250], [-2950, -1185], [-3400, -1065], [-3800, -955], [-4060, -960], [-4020, -300], [-3990, 300], [-3950, 800],
             [-3950, 1200], [-3800, 1300], [-3600, 1330]], "w": 2.4},       # WR0 west coast road, on north to the sea (B1111)
    {"pts": [[-3400, -1065], [-3415, -1250], [-3420, -1362]], "w": 2.2},                                  # WR0 + 1 West Range Ranch lane
    {"pts": [[-2240, -2537], [-2290, -2420], [-2370, -2290], [-2395, -2196]], "w": 2.0},                  # WR0 + 2 mission trail
    {"pts": [[-3420, -1505], [-3600, -1640], [-3740, -1700], [-3965, -1850]], "w": 2.0},                  # WR0 + 3 cattle trail to the line camp
    {"pts": [[-3965, -1850], [-3900, -2010], [-3760, -2120], [-3665, -2160]], "w": 2.0},                  # WR0 + 4 on to the foot of the bluffs
]
# Small towns along the long roads (B523; user: "Expand the world to have additional small towns scattered around"):
# each sits 75 m off its road at a bend, with a lane in. (key, name, road, point on it, side, shops)
TOWNS = [("town_pine", "Pine Hollow", 12, 2, 1, [("Shop_Hank", "Hank's General Store"), ("Shop_Hazel", "Hazel's Bakery")]),
         ("town_copper", "Copper Creek", 13, 2, -1, [("Shop_Walt", "Walt's General Store"), ("Shop_Dot", "Dot's Diner")]),
         ("town_maple", "Maple Ridge", 14, 2, 1, [("Shop_Ruth", "Ruth's General Store"), ("Shop_Amos", "Amos's Tack")]),
         ("town_dry", "Dry Wells", 15, 2, -1, [("Shop_Earl", "Earl's General Store")]),
         ("town_bluebell", "Bluebell", 12, 4, -1, [("Shop_Lou", "Lou's General Store"), ("Shop_Pearl", "Pearl's Cafe")]),
         # B681/B683 (the bigger world): a fishing village on the north coast, an east-road market town and a rail stop
         ("town_gull", "Gull Harbor", 17, 4, 1, [("Shop_Marge", "Marge's Fish Market")]),
         ("town_east", "Eastfield", 18, 4, 1, [("Shop_Nell", "Nell's General Store"), ("Shop_Otis", "Otis's Feed and Seed")]),
         ("town_rail", "Juniper Junction", 19, 3, -1, [("Shop_Clem", "Clem's General Store"), ("Shop_Rhea", "Rhea's Diner")]),
         ("town_fern", "Fernhill", 26, 3, -1, [("Shop_Ada", "Ada's Bakery"), ("Shop_Wes", "Wes's Tack")]),
         ("town_sage", "Sagebrush", 30, 2, -1, [("Shop_Tess", "Tess's General Store"), ("Shop_Milo", "Milo's Cafe")])]
TOWN_IN = {}
# Each small town's middle is different (user: "Not all towns should have square/fountain", "Random other features
# instead"): a cobbled square with a fountain, a village green under a big shade tree, a windmill watering stop,
# a bare dirt crossroads with hay and barrels, and a flower garden.
TOWN_CENTRE = {"town_pine": "square", "town_copper": "green", "town_maple": "windmill", "town_dry": "crossroads",
               "town_bluebell": "garden", "town_gull": "green", "town_east": "square", "town_rail": "crossroads", "town_fern": "garden", "town_sage": "windmill"}
for key_, name_, ri_, pi_, side_, shops_ in TOWNS:
    pts_ = ROADS[ri_]["pts"]
    a_, b_ = pts_[pi_ - 1], pts_[pi_ + 1]
    dx_, dz_ = b_[0] - a_[0], b_[1] - a_[1]
    n_ = math.hypot(dx_, dz_)
    px_, pz_ = -dz_ / n_ * side_, dx_ / n_ * side_
    r0_ = pts_[pi_]
    P[key_] = [round(r0_[0] + px_ * 75.0, 1), round(r0_[1] + pz_ * 75.0, 1)]
    TOWN_IN[key_] = (float(r0_[0]), float(r0_[1]))
    ROADS.append({"pts": [list(r0_), P[key_]], "w": 2.4})
    print("small town", name_, P[key_])
# West between the sea and the desert (B1010-B1019): Westport, a fishing town off the west coast road on the sea
# side, with a fish market and a general store; its harbor is built with the other places further down.
TOWNS += [("town_westport", "Westport", WR0, 9, 1, [("Shop_Hal", "Hal's Fish Market"), ("Shop_Opal", "Opal's General Store")])]
TOWN_CENTRE["town_westport"] = "square"
for key_, name_, ri_, pi_, side_, shops_ in TOWNS[10:11]:
    pts_ = ROADS[ri_]["pts"]
    a_, b_ = pts_[pi_ - 1], pts_[pi_ + 1]
    dx_, dz_ = b_[0] - a_[0], b_[1] - a_[1]
    n_ = math.hypot(dx_, dz_)
    px_, pz_ = -dz_ / n_ * side_, dx_ / n_ * side_
    r0_ = pts_[pi_]
    P[key_] = [round(r0_[0] + px_ * 75.0, 1), round(r0_[1] + pz_ * 75.0, 1)]
    TOWN_IN[key_] = (float(r0_[0]), float(r0_[1]))
    ROADS.append({"pts": [list(r0_), P[key_]], "w": 2.4})
    print("small town", name_, P[key_])

desert = blob(*P["desert"], 900, 380, seed=5, soft=160) * smoothstep(0, 120, sd)   # dunes ramp in from the shore
tundra = blob(*P["tundra"], 1050, 330, seed=6, soft=180)
forest = blob(*P["forest"], 640, 260, seed=7, soft=140)
# B676 ("dark forest should be more substantial and differentiated"): bigger, with a third lobe toward the pine woods.
dark = np.maximum.reduce([blob(*P["darkForest"], 820, 260, seed=8, soft=90), blob(2500, 900, 520, 180, seed=9, soft=90),
                          blob(2150, 2050, 380, 150, seed=50, soft=90)])
# The new land (B677-B684): masks for the regions the roads above lead to.
marsh = blob(*P["marsh"], 300, 110, seed=51, soft=90) * smoothstep(10, 60, sd)
marsh = np.maximum(marsh, blob(*P["heron"], 250, 90, seed=81, soft=90) * smoothstep(10, 60, sd))   # Heron Marsh, west (B1013)
marsh_reeds = marsh                                                                # (the reeds' own dice still roll over the old outline)
# Gull Harbor keeps its own dry ground (B1668: "Gull Harbor house in water"): the Saltmarsh had sunk the whole town to
# a hand above the sea, with a tide pool under one house and the fish market.
marsh = marsh * smoothstep(75, 125, np.hypot(X - P["town_gull"][0], Z - P["town_gull"][1]))
_bluff_d = raster_lines([{"pts": [list(p_) for p_ in BLUFF_LINE], "w": 0.0}]) + 12 * fbm(70, 2, seed=83)
bluff = (1 - smoothstep(16, 30, _bluff_d)) * smoothstep(-0.35, -0.1, fbm(260, 2, seed=84))   # breaks in the line
hills = blob(*P["hills"], 720, 260, seed=52, soft=260)
canyon = blob(*P["canyon"], 820, 300, seed=53, soft=200)
pines = blob(*P["pines"], 600, 220, seed=54, soft=110)
oasis_e = ((X - P["oasis"][0]) / 26.0) ** 2 + ((Z - P["oasis"][1]) / 18.0) ** 2             # < 1 inside each pond
falls_e = ((X - P["falls"][0]) / 15.0) ** 2 + ((Z - P["falls"][1]) / 12.0) ** 2
ice_e = ((X - P["icelake"][0]) / ICE_R) ** 2 + ((Z - P["icelake"][1]) / ICE_R) ** 2
badland = blob(-650, -3050, 620, 260, seed=71, soft=200)                              # dry scrub between the desert and the mesas
lake_e = ((X - P["lake"][0]) / LAKE_A) ** 2 + ((Z - P["lake"][1]) / LAKE_B) ** 2      # < 1 inside Mirror Lake
ruin_knoll = np.exp(-(((X - P["ruins"][0]) / 160) ** 2 + ((Z - P["ruins"][1]) / 160) ** 2)).astype(np.float32)
# The city fills the north-east corner (B674, user Dec 23: "city should be 6x bigger than it is, taking up NE
# corner"): a box out to the corner's mountain rim, its south-west side cut on a diagonal so Hollis Farm and the
# gem mine stay in the country. city_sd is the distance outside its edge (negative inside).
CITY_BOX = (2500.0, 4440.0, 2450.0, 4440.0)
CITY_CUT = 5900.0                                     # x + z on the diagonal side
def city_sd_at(x, z):
    bx_ = np.maximum(CITY_BOX[0] - x, x - CITY_BOX[1])
    bz_ = np.maximum(CITY_BOX[2] - z, z - CITY_BOX[3])
    box_ = np.where((bx_ > 0) | (bz_ > 0), np.hypot(np.maximum(bx_, 0), np.maximum(bz_, 0)), np.maximum(bx_, bz_))
    return np.maximum(box_, (CITY_CUT - (x + z)) / math.sqrt(2.0))
city_sd = city_sd_at(X, Z)
city = 1 - smoothstep(-40, 40, city_sd)
print("city area %.2f km2" % (float((city_sd < 0).sum()) * D * D / 1e6))
CITY_PAD_EDGE = 30.0                                   # level ground runs this far past the city's edge
def pad_dist(name, c):
    """Distance used by the pad loops: a disc for every pad, the city's own outline for the city."""
    if name == "city":
        return city_sd + (P["cityR"] + CITY_PAD_EDGE) - CITY_PAD_EDGE
    return np.hypot(X - c[0], Z - c[1])
# City blocks (74 m grid from the city's center). Landmarks (B674) take whole blocks: Central Park (2 x 2 blocks of
# lawn, trees and a fountain), the City Hall clock-tower plaza and the City Arena; about one block in ten away from
# downtown is a small park. Parks are lawn, not pavement.
CITY_CELL = 74.0
CITY_MARKET_BLOCKS = ((-1, -1), (-2, -1), (-1, -2), (-2, -2), (0, -2))
CENTRAL_PARK = ((3, 3), (3, 4), (4, 3), (4, 4))
CITY_HALL = (0, 2)
CITY_HORSE_BLOCK = (-5, -5)                           # the horse market by the road in (B674)
CITY_HORSE_BLOCKS = ((-5, -6), (-4, -6), (-5, -5), (-4, -5))   # its grounds, a 2 x 2 group (B1080; south-west block first)
CITY_ARENA = ((-5, 5), (-5, 6), (-4, 5), (-4, 6))
OLD_TOWN = (-4, -3)                                    # low, older streets by the horse market and the road in from the country (user Dec 23: "old town should be closer to the horse market/the ranch towns/country area")
def city_block_xz(ci_, cj_):
    return P["city"][0] + ci_ * CITY_CELL, P["city"][1] + cj_ * CITY_CELL
# Landmark buildings (B674, user: "city needs substantially more landmarks", "it is a CITY"): model, map name, the
# block (or the south-west block of a 2 x 2 group) and the group size. Models: build_town_art.py LANDMARK_MODELS.
LANDMARKS = [("LmStation", "Union Station", (6, -3), 1), ("LmBusDepot", "Bus Terminal", (7, -3), 1),
             ("LmMuseum", "City Museum", (5, 3), 1), ("LmLibrary", "Public Library", (2, 4), 1),
             ("LmCourthouse", "Courthouse", (1, 3), 1), ("LmCathedral", "St. Mary's Cathedral", (-2, 3), 1),
             ("LmTheater", "Grand Theater", (2, -1), 1), ("LmOpera", "Opera House", (3, -1), 1),
             ("LmObsTower", "Observation Tower", (-1, 1), 1), ("LmStadium", "City Stadium", (8, 2), 2),
             ("LmEquestrian", "Equestrian Center", (-8, 3), 2), ("LmUniversity", "City University", (4, 8), 2),
             ("LmConservatory", "Botanic Garden", (6, 6), 1), ("LmMall", "Westgate Mall", (8, 8), 1),
             ("LmPolice", "Police Station", (-3, 1), 1), ("LmFire", "Fire Station", (-3, 2), 1),
             ("LmHospital", "City Hospital", (4, -5), 1), ("LmMarketHall", "Market Hall", (-3, -2), 1),
             ("LmMonument", "Liberty Monument", (5, 0), 1), ("LmGallery", "Art Gallery", (6, 3), 1),
             ("LmConvention", "Convention Center", (9, -1), 1), ("LmScience", "Science Center", (10, 5), 1),
             ("LmWaterTower", "Old Water Tower", (9, 9), 1), ("LmLanternGate", "Lantern District", (-6, 0), 1),
             ("LmCanal", "Canal Bridge", (-5, -1), 1),
             # the shop thread's landmark models (Data/landmarks.json, Tools/world/build_landmarks.py)
             ("LM_Skyscraper", "Liberty Tower", (-1, 0), 1), ("LM_GlassTower", "Harbor Point Tower", (2, 2), 1),
             ("LM_HotelTower", "Crown Hotel", (3, 1), 1), ("LM_ApartmentTowers", "Riverside Apartments", (-7, 1), 1),
             ("LM_DeptStore", "Department Store", (2, -3), 1), ("LM_Bank", "City Bank", (1, -1), 1),
             ("LM_PostOffice", "Post Office", (-2, -4), 1), ("LM_ConcertHall", "Concert Hall", (4, 1), 1),
             ("LM_Aquarium", "City Aquarium", (7, 5), 1), ("LM_FerrisWheel", "City Wheel", (5, 6), 1),
             ("LM_Observatory", "Observatory", (-9, 10), 1), ("LM_ParkingGarage", "City Parking Garage", (3, -3), 1),
             ("LM_TVTower", "TV Tower", (-9, 6), 1), ("LM_SportsCenter", "Sports Center", (10, -4), 2),
             ("LM_Zoo", "City Zoo", (-11, 7), 2), ("LM_Cinema", "Majestic Cinema", (1, -5), 1),
             ("LM_IceRink", "Ice Rink", (-2, 6), 1), ("LM_CityPool", "City Pool", (0, 6), 1),
             ("LM_Carousel", "Carousel Plaza", (2, 6), 1), ("LM_HorsePlaza", "Horse and Rider Plaza", (-4, -4), 1),
             ("LM_PetCenter", "Pet Adoption Center", (-3, -1), 1)]          # B1718
# Landmarks that came after the city was drawn: their block's old buildings are drawn and left out, so the rest of the
# city keeps its buildings, and they come last on the map so saved found-bits keep their order.
LATE_LANDMARKS = {"LM_PetCenter": (-3, -1)}
# The south-west block of every place that fills a 2 x 2 group: no street runs through it, so no street lamps in its middle
# (user, Dec 26: "why are there lights ON the pitch at futbol stadium?", B1662).
DOUBLE_GROUNDS = {l_[2] for l_ in LANDMARKS if l_[3] == 2} | {min(CITY_ARENA), min(CITY_HORSE_BLOCKS)}
LANDMARK_BLOCKS = {(l_[2][0] + a_, l_[2][1] + b_) for l_ in LANDMARKS if l_[0] not in LATE_LANDMARKS for a_ in range(l_[3]) for b_ in range(l_[3])}
for l_ in LANDMARKS:
    for a_ in range(l_[3]):
        for b_ in range(l_[3]):
            bx_, bz_ = city_block_xz(l_[2][0] + a_, l_[2][1] + b_)
            if float(city_sd_at(bx_, bz_)) > -45:
                raise SystemExit("landmark %s block outside the city" % l_[1])
rng_pk = np.random.default_rng(78)
CITY_PARKS = set()
for ci_ in range(-14, 15):
    for cj_ in range(-14, 15):
        bx_, bz_ = city_block_xz(ci_, cj_)
        if (rng_pk.random() < 0.1 and math.hypot(bx_ - P["city"][0], bz_ - P["city"][1]) > 420 and float(city_sd_at(bx_, bz_)) < -45
                and (ci_, cj_) not in CITY_MARKET_BLOCKS + CENTRAL_PARK + CITY_ARENA + (CITY_HALL, CITY_HORSE_BLOCK) + CITY_HORSE_BLOCKS
                and (ci_, cj_) not in LANDMARK_BLOCKS):
            CITY_PARKS.add((ci_, cj_))
# The city canal (user, Dec 24: "Canal Bridge should go over a canal", B1061): the Canal Bridge block's canal runs on
# through the blocks either side and under the two cross streets, and ends at each side in a stone culvert that
# takes it on under the city. Canal along x, 24 m between its walls, water 1 m below the paving.
CANAL_ROW = -1
CANAL_BLOCKS = ((-6, CANAL_ROW), (-5, CANAL_ROW), (-4, CANAL_ROW))
CANAL_Z = city_block_xz(0, CANAL_ROW)[1]
CANAL_X = (city_block_xz(-6, 0)[0] - 29.4, city_block_xz(-4, 0)[0] + 29.4)
CITY_LAWNS = sorted(CITY_PARKS) + list(CENTRAL_PARK) + [l_[2] for l_ in LANDMARKS if l_[0] == "LmConservatory"]
cliffs = np.exp(-(((X - P["cave"][0]) / 520) ** 2 + ((Z - P["cave"][1]) / 700) ** 2)).astype(np.float32)
north = smoothstep(HALF - 900, HALF - 100, Z) * smoothstep(-1400, -900, X)
east_edge = smoothstep(HALF - 700, HALF, X)
south_edge = smoothstep(-HALF + 700, -HALF, Z) * (1 - tundra) * (1 - desert)

road_d = raster_lines(ROADS)
road = 1.0 - smoothstep(2.6, 4.6, road_d)
road_shoulder = 1.0 - smoothstep(4.0, 16.0, road_d)
# The way to the city is a wide graded road for the truck (B409 "drive car to the city"): ranch gate, town, the
# fork, Arianna's farm, the mine, the city's south-west street corner.
DRIVE = [ROADS[0], ROADS[5], ROADS[2], next(r for r in ROADS if r["pts"][0] is P["farm_arianna"] and r["w"] == 3.0)]
drive_d = raster_lines(DRIVE)

# The desert village is laid out like a small town (user, Dec 25, 2026, B1479: "Desert village is a circle? Make
# organized like a small town like the main town"): a main street on from the road, a cross street half way, and
# lots facing the streets. u runs along the main street away from where the road comes in, v across it.
DESERT_IN = (-2450, -2650)                      # where the road comes from
DV_MAIN, DV_CROSS = (-52.0, 40.0), 32.0         # main street from u -52 to 40, cross street out to |v| 32
DV_LOTS = [(-25.0, 1), (-12.0, 1), (12.0, 1), (25.0, 1), (-25.0, -1), (-12.0, -1), (12.0, -1), (25.0, -1)]
DV_SET = 12.0                                   # house centers 12 m off the main street's center line
def desert_axes():
    V_ = P["village_desert"]
    a_ = math.atan2(V_[1] - DESERT_IN[1], V_[0] - DESERT_IN[0])
    return (math.cos(a_), math.sin(a_)), (-math.sin(a_), math.cos(a_))
def desert_xz(u, v):
    V_ = P["village_desert"]
    au_, av_ = desert_axes()
    return V_[0] + u * au_[0] + v * av_[0], V_[1] + u * au_[1] + v * av_[1]
# Every small town and the winter village too (user, Dec 26, 2026, B1669: "Gull Harbor should be arranged like a tiny
# town not a circle like we originally did for towns / Fix all towns not yet fixed in this way"): one main street on
# from the road, lots along both sides with every front door on a street, the shops together in the middle, and the
# town's own common (square, green, windmill, crossroads or garden) across the street from them. u runs along the
# main street away from the road, v across it; side is +1 or -1 for which side the common is on.
# Key: (side, home lots (u, which side: -1 the shops' side, +1 the common's), shop lots along the street,
#       "end" = a house closing the street, "side" = a side street with three homes, "sea" = the street goes on to the water)
TOWN_SET, TOWN_COMMON, TOWN_SIDE_U = 12.5, 21.0, 22.0
TOWN_PLAN = {
    "town_pine": (1, ((-35, -1), (-22, -1), (22, -1), (-22, 1), (22, 1), (35, 1)), (-7.5, 7.5), ""),
    "town_copper": (-1, ((-22, -1), (22, -1), (35, -1), (-35, 1), (-22, 1), (22, 1)), (-7.5, 7.5), ""),
    "town_maple": (1, ((-22, -1), (22, -1), (-35, 1), (-22, 1), (22, 1)), (-7.5, 7.5), "end"),
    "town_dry": (-1, ((-28, -1), (-15, -1), (15, -1), (-22, 1), (22, 1)), (0.0,), "end"),
    "town_bluebell": (-1, ((-35, -1), (-22, -1), (-22, 1)), (-7.5, 7.5), "side"),
    "town_gull": (1, ((-35, -1), (-22, -1), (-9, -1), (5, -1), (-22, 1), (22, 1)), (21.0,), "sea"),
    "town_east": (1, ((-22, -1), (-22, 1), (22, 1)), (-7.5, 7.5), "side"),
    "town_rail": (1, ((-35, -1), (-22, -1), (22, -1), (-22, 1), (22, 1), (35, 1)), (-7.5, 7.5), ""),
    "town_fern": (1, ((-22, -1), (-35, 1), (22, 1)), (-7.5, 7.5), "side"),
    "town_sage": (-1, ((-35, -1), (-22, -1), (22, -1), (-22, 1), (22, 1)), (-7.5, 7.5), "end"),
    "town_westport": (1, ((-35, -1), (-22, -1), (22, -1), (35, -1), (-22, 1), (22, 1)), (-7.5, 7.5), ""),
    "village_winter": (1, ((-28, -1), (-15, -1), (15, -1), (-22, 1), (22, 1)), (0.0,), "end"),
}
TOWN_IN["village_winter"] = (2600.0, -2350.0)
TOWN_CENTRE["village_winter"] = "winter"
def town_axes(key):
    """Unit vectors of a small town's u (along the main street, away from the road) and v (toward its common)."""
    V_ = P[key]
    a_ = math.atan2(V_[1] - TOWN_IN[key][1], V_[0] - TOWN_IN[key][0])
    sd_ = TOWN_PLAN[key][0]
    return (math.cos(a_), math.sin(a_)), (-math.sin(a_) * sd_, math.cos(a_) * sd_)
def town_xz(key, u, v):
    au_, av_ = town_axes(key)
    return P[key][0] + u * au_[0] + v * av_[0], P[key][1] + u * au_[1] + v * av_[1]
def street_lots(key):
    """(homes, shops) of a small town, each lot (u, v, the way its front door faces in u and v)."""
    _sd, homes_, shops_, kind_ = TOWN_PLAN[key]
    hs_ = [(float(u_), s_ * TOWN_SET, 0.0, -float(s_)) for u_, s_ in homes_]
    if kind_ == "end":
        hs_.append((50.0, 0.0, -1.0, 0.0))
    if kind_ == "side":
        hs_ += [(TOWN_SIDE_U + TOWN_SET, -20.5, -1.0, 0.0), (TOWN_SIDE_U + TOWN_SET, -33.5, -1.0, 0.0), (TOWN_SIDE_U - TOWN_SET, -33.5, 1.0, 0.0)]
    return hs_, [(float(u_), -TOWN_SET, 0.0, 1.0) for u_ in shops_]
GULL_SHORE = 97.0                               # u where Gull Harbor's main street meets the water and its pier starts
pads = [("town", P["town"], 100, 60), ("city", P["city"], P["cityR"] + 30, 80),
        ("village_winter", P["village_winter"], 62, 55), ("village_desert", P["village_desert"], 62, 55)]
pads += [(t_[0], P[t_[0]], 62, 55) for t_ in TOWNS]
pads += [("lighthouse", P["lighthouse"], 30, 30), ("ruins", P["ruins"], 42, 30), ("fairground", P["fairground"], 105, 60),
         ("logcamp", P["logcamp"], 55, 40), ("hut", P["hut"], 22, 25), ("quarry", P["quarry"], 50, 75), ("ranger", P["ranger"], 26, 30),
         ("igloos", P["igloos"], 22, 30), ("trapper", P["trapper"], 20, 26), ("overlook", P["overlook"], 15, 22),
         ("canyoncamp", P["canyoncamp"], 11, 14), ("well", P["well"], 10, 16), ("windmills", P["windmills"], 30, 40)]
for k in ["farm_heather", "farm_arianna", "farm_liz", "farm_willow"]:
    pads.append((k, P[k], 70, 50))
pads += [("showgrounds", P["showgrounds"], 165, 60), ("dressage", P["dressage"], 55, 40), ("jump", P["jump"], 55, 40), ("racetrack", P["racetrack"], 95, 50),
         ("barrel", P["barrel"], 40, 30), ("mine", P["mine"], 45, 40), ("cave", P["cave"], 30, 25),
         ("mercity", P["mercity"], 125, 60)]

# ------------------------------------------------------------------ height (meters above sea level)
h = 20 + 11 * fbm(1100, 3, seed=11) + 4.5 * fbm(300, 3, seed=12) + 1.0 * fbm(70, 2, seed=13)
h += 14 * np.maximum(0, fbm(700, 2, seed=14))                                   # rolling knolls
# The shoreline is a continuous gentle slope (B292): land starts 0.15 m above the water and the sea bed 0.15 m
# below it, with no noise in the first meters. It used to be a step from +1.2 m to -2 m (a bank to jump up).
h = np.where(land, h * smoothstep(0, 450, sd) + 0.15 + 1.05 * smoothstep(0, 40, sd) + 0.035 * np.clip(sd, 0, 60), h)
ocean_floor = -2.0 - 34 * smoothstep(0, 700, -sd) + 2.0 * fbm(200, 2, seed=15)
shore_bed = -0.15 - 0.045 * np.clip(-sd, 0, 200)
ocean_floor = shore_bed + (ocean_floor - shore_bed) * smoothstep(40, 160, -sd)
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
# Rideable (B518): broad ridges (fewer fine octaves) instead of the old knife-edge peaks.
rid = np.clip(1 - np.abs(fbm(620, 4, seed=19, gain=0.45)), 0, 1)
rise = smoothstep(0.0, 1.0, tundra) * (0.35 + 0.65 * smoothstep(-2000, -4100, Z + (X - 3000) * -0.4))
h += rise * (40 + 175 * rid ** 2.0)

# Far edges: Blue Ridge-style mountains north, hills east and south (the edge of the playable land).
h += north * (120 + 230 * (1 - np.abs(fbm(450, 4, seed=20)))) * smoothstep(5, 120, sd)
h += east_edge * (60 + 120 * (1 - np.abs(fbm(400, 3, seed=21))))
h += south_edge * (50 + 90 * (1 - np.abs(fbm(400, 3, seed=22))))
# The mountain pass by the tundra (B684): a knot of peaks north-east of the tundra that the pass road climbs in
# switchbacks to a saddle with a mountain hut.
passm = blob(3950.0, -1900.0, 650, 220, seed=60, soft=220)
h += passm * (35 + 85 * (1 - np.abs(fbm(300, 3, seed=61))))
h += dark * 10 * np.abs(fbm(260, 2, seed=23))                                    # a little relief under the pines
# The new land (B677-B684). Hill country east (B678): long rolling hills, with a high round hill for the lookout.
h += hills * (18 + 22 * np.clip(fbm(430, 3, seed=55) + 0.4, 0, None) + 14 * (1 - np.abs(fbm(260, 3, seed=56))))
h += 34 * np.exp(-(((X - P["lookout"][0]) / 260) ** 2 + ((Z - P["lookout"][1]) / 240) ** 2))
h += 16 * ruin_knoll                                                             # the castle ruins stand on a knoll (B683)
# Canyon and mesa land south (B679): flat-topped mesas in two tiers with steep sides, and a winding canyon cut
# through the middle of them.
_mn = fbm(520, 3, seed=57) + 0.35 * fbm(140, 2, seed=58)
_tier = smoothstep(0.02, 0.07, _mn) + 0.7 * smoothstep(0.30, 0.34, _mn)
CANYON_LINE = [(-100, -2900), (300, -3200), (500, -3550), (900, -3700), (1200, -4050)]
_cdist = raster_lines([{"pts": [list(p_) for p_ in CANYON_LINE], "w": 0.0}])
_cut = (1 - smoothstep(14, 40, _cdist + 12 * fbm(90, 2, seed=59)))
mesa_core = smoothstep(0.35, 0.7, canyon)
h = h + mesa_core * (14 + 42 * _tier) - canyon * 26 * _cut

# Rolling hills (B517): the open land between the regions rolls in long low hills, away from the ranch, the town,
# the show grounds and the city, which keep their level ground.
hill_keep = smoothstep(450, 850, np.hypot(X, Z)) * (1 - city) * (1 - 0.7 * desert) * smoothstep(40, 220, sd) * (1 - cliffs)
for c_, r_ in ((P["town"], 230), (P["showgrounds"], 280)):
    hill_keep = hill_keep * smoothstep(r_, r_ + 260, np.hypot(X - c_[0], Z - c_[1]))
for _n, c_, r_, f_ in pads:                         # yards sit on their own level ground, not on a hillside
    hill_keep = hill_keep * smoothstep(r_ + f_, r_ + f_ + 220, pad_dist(_n, c_))
h += hill_keep * 22 * np.clip(fbm(520, 3, seed=24) + 0.3, 0, None)

# Nothing a horse can't climb (B518): outside the far edge mountains and the sea cliffs by the cave, no slope is
# steeper than 28 degrees. Peaks and ridges are cut down to cones of that slope; valleys stay as they are. The
# tundra's mountains were 33 degrees at the median and 58 at the 90th percentile.
def limit_slope(hh, deg, iters):
    k_ = math.tan(math.radians(deg)) * D
    g_ = hh.copy()
    for _ in range(iters):
        g_ = np.minimum(g_, ndimage.minimum_filter(g_, size=3) + k_)
    return g_
_free = (1 - np.clip(north + east_edge + south_edge, 0, 1)) * (1 - cliffs * smoothstep(8, 40, sd)) * (1 - mesa_core)
_lim = ndimage.gaussian_filter(limit_slope(h.astype(np.float32), 28.0, 220), 9 / D)   # blur: no flat facets
h = h * (1 - _free) + _lim * _free
_gy, _gx = np.gradient(h, D)
print("slopes after limit: tundra p50/p90/max %.1f %.1f %.1f" % tuple(np.percentile(np.degrees(np.arctan(np.hypot(_gx, _gy)))[tundra > 0.5], [50, 90, 100])))

# Pads: level ground for the town, farms, venues; roads cut a gentle bench.
# More caves (B343). Only the north-west cave (P["cave"]) has the passage to the sea city; the others end in rock.
# Each site is the nearest spot to its rough position that is on land, off the roads and pads, and not too steep.
_gy, _gx = np.gradient(ndimage.gaussian_filter(h, 12 / D), D)
_slope0 = np.degrees(np.arctan(np.hypot(_gx, _gy)))
_rgy, _rgx = np.gradient(ndimage.gaussian_filter(np.minimum(road_d, 600).astype(np.float32), 20 / D), D)
SPURS = []
_dgy, _dgx = np.gradient(ndimage.gaussian_filter(np.minimum(road_d, 600).astype(np.float32), 3 / D), D)
def _spur(x, z):
    """A path from (x, z) down the distance field to the nearest road."""
    pts_ = [[round(x, 1), round(z, 1)]]
    for _ in range(80):
        i_, j_ = int((z + HALF) / D), int((x + HALF) / D)
        if road_d[i_, j_] < 2.5:
            break
        gx_, gz_ = float(_dgx[i_, j_]), float(_dgy[i_, j_])
        gl_ = math.hypot(gx_, gz_)
        if gl_ < 1e-4:
            break
        x, z = x - 4.0 * gx_ / gl_, z - 4.0 * gz_ / gl_
        pts_.append([round(x, 1), round(z, 1)])
    return pts_[::3] + ([pts_[-1]] if (len(pts_) - 1) % 3 else [])

CAVES = []                      # (key, map name, mouth position, yaw the mouth looks along)
for key_, label_, (nx_, nz_) in [("cave_pine", "Pine Hollow Cave", (1620, 1380)), ("cave_frost", "Frost Cave", (2600, -2630)),
                                 ("cave_canyon", "Canyon Cave", (-2850, -2900)), ("cave_cliff", "Sea Cliff Cave", (-1180, 1450)),
                                 ("cave_hill", "Hilltop Cave", (250, 1600)), ("cave_fox", "Fox Hollow Cave", (250, -1150)),
                                 # The Gem Mine (B1454): its adit opens into a hill behind the headframe, off the city road
                                 # (the mine's own map place stays "Gem Mine" at P["mine"]; this one adds no map place)
                                 ("cave_gem", "Gem Mine", (P["mine"][0] - 0.786 * 62, P["mine"][1] + 0.618 * 62))]:
    # In sight of a road (B405): the mouths used to sit up to 420 m off it, unseen behind the trees.
    ok_ = (sd > 140) & (road_d > 48) & (road_d < 85) & (_slope0 < 14) & (np.hypot(X - nx_, Z - nz_) < 900)
    for _n, c_, r_, _f in pads:
        if key_ == "cave_gem" and _n == "mine":            # the mine's adit belongs beside its own yard
            ok_ &= pad_dist(_n, c_) > r_ + 4
            continue
        ok_ &= pad_dist(_n, c_) > r_ + 70
    if not ok_.any():
        raise SystemExit("no site for " + key_)
    k_ = int(np.argmin(np.where(ok_, np.hypot(X - nx_, Z - nz_), 1e9)))
    ci_, cj_ = divmod(k_, N)
    fx_, fz_ = -float(_rgx[ci_, cj_]), -float(_rgy[ci_, cj_])          # toward the nearest road
    fl_ = math.hypot(fx_, fz_)
    if fl_ < 1e-4:
        fx_, fz_, fl_ = -float(X[ci_, cj_]), -float(Z[ci_, cj_]), math.hypot(float(X[ci_, cj_]), float(Z[ci_, cj_]))
    fx_, fz_ = fx_ / fl_, fz_ / fl_
    mouth_ = [round(float(X[ci_, cj_]), 1), round(float(Z[ci_, cj_]), 1)]
    # A level apron in front of the mouth; the hill it opens into is raised behind it below (B517).
    P[key_] = [round(mouth_[0] + 8 * fx_, 1), round(mouth_[1] + 8 * fz_, 1)]
    pads.append((key_, P[key_], 13, 14))
    CAVES.append((key_, label_, mouth_, math.degrees(math.atan2(fx_, fz_))))
    print("cave", key_, mouth_, "road %.0f m" % road_d[ci_, cj_])
    SPURS.append(_spur(mouth_[0] + 7 * fx_, mouth_[1] + 7 * fz_))

# Caves open into hills (B517): behind each side cave the land rises into a long hill. Around the mouth its face is
# a rock cliff about 11 m high, and the flanks slope gently enough to ride up and over.
for key_, label_, mouth_, yaw_ in CAVES:
    fx_, fz_ = math.sin(math.radians(yaw_)), math.cos(math.radians(yaw_))
    into_ = -((X - mouth_[0]) * fx_ + (Z - mouth_[1]) * fz_)          # meters into the hill, behind the mouth
    side_ = -(X - mouth_[0]) * fz_ + (Z - mouth_[1]) * fx_
    body_ = np.exp(-((into_ - 55) / 62) ** 2 - (side_ / 90) ** 2)
    cliff_ = 1 - smoothstep(16, 34, np.abs(side_))                        # the steep face spans the mouth
    face_ = smoothstep(-3, 9, into_) * cliff_ + smoothstep(-55, 30, into_) * (1 - cliff_)
    rough_ = 1 + 0.18 * fbm(40, 2, seed=70 + len(key_)) * cliff_
    h += 27 * body_ * face_ * rough_ * smoothstep(12, 45, road_d)
    print("cave hill", key_, "face %.1f m" % float(27 * np.exp(-(55 / 62) ** 2)))

# Homesteads (B406): small farms scattered along the far roads, where the people who live there put the player up
# for the night. Each sits beside a road on its own level yard, with a lane to the door.
_river_d0 = raster_lines([{"pts": [list(p_) for p_ in RIVER], "w": 0.0}])   # homesteads keep clear of the river valley
HOMES = []                      # (key, name, yard center, yaw the house looks along, price in coins)
for k_, (name_, price_, (nx_, nz_)) in enumerate([
        ("Miller Homestead", 8, (60, 1250)), ("Birch Creek Farm", 10, (-750, 1750)), ("Dawson Homestead", 12, (1500, 980)),
        ("Hollis Farm", 15, (2850, 2780)), ("Tanner Homestead", 7, (1500, -1080)), ("Snowline Farm", 14, (2400, -2100)),
        ("Abbott Homestead", 5, (-100, -1080)), ("Dry Creek Farm", 11, (-1400, -1950)), ("Calloway Homestead", 9, (1900, 1550)),
        ("Whitfield Farm", 6, (-520, -700)),
        # the bigger world's new land (B681)
        ("Heron Homestead", 7, (-1250, 2450)), ("Pike Homestead", 9, (1900, -150)), ("Mesa View Farm", 10, (700, -2800)),
        ("Timber Ridge Farm", 12, (2700, 1450)), ("Lakeside Homestead", 8, (330, 2450)), ("Foothill Farm", 11, (1500, 3080)),
        ("Coyote Ranch", 9, (-1120, -2330)), ("Seabreeze Farm", 8, (-2150, -1330))]):
    key_ = "home_%d" % (k_ + 1)
    ok_ = (sd > 160) & (road_d > 40) & (road_d < 60) & (_slope0 < 8) & (np.hypot(X - nx_, Z - nz_) < 700) & (_river_d0 > 160) & (lake_e > 6)
    for _n, c_, r_, _f in pads:
        ok_ &= pad_dist(_n, c_) > r_ + 130
    if not ok_.any():
        raise SystemExit("no site for " + key_)
    kk_ = int(np.argmin(np.where(ok_, np.hypot(X - nx_, Z - nz_), 1e9)))
    ci_, cj_ = divmod(kk_, N)
    fx_, fz_ = -float(_rgx[ci_, cj_]), -float(_rgy[ci_, cj_])
    fl_ = math.hypot(fx_, fz_) or 1.0
    fx_, fz_ = fx_ / fl_, fz_ / fl_
    P[key_] = [round(float(X[ci_, cj_]), 1), round(float(Z[ci_, cj_]), 1)]
    pads.append((key_, P[key_], 44, 34))
    HOMES.append((key_, name_, P[key_], math.degrees(math.atan2(fx_, fz_)), price_))
    print("home", key_, name_, P[key_], "road %.0f m" % road_d[ci_, cj_])
    SPURS.append(_spur(P[key_][0] + 9 * fx_, P[key_][1] + 9 * fz_))

# West between the sea and the desert (B1010-B1019): two homesteads on the west coast road (HOMES[18:20]), and
# level ground for West Range Ranch and the Old Mission.
for k_, (name_, price_, (nx_, nz_)) in enumerate([("Gannet Homestead", 8, (-3080, -1100)), ("Larkspur Farm", 10, (-3640, -1060))]):
    key_ = "home_%d" % (len(HOMES) + 1)
    ok_ = (sd > 160) & (road_d > 40) & (road_d < 60) & (_slope0 < 8) & (np.hypot(X - nx_, Z - nz_) < 700) & (_river_d0 > 160) & (lake_e > 6)
    for _n, c_, r_, _f in pads + [("westrange", P["westrange"], 75, 50)]:
        ok_ &= pad_dist(_n, c_) > r_ + 130
    if not ok_.any():
        raise SystemExit("no site for " + key_)
    kk_ = int(np.argmin(np.where(ok_, np.hypot(X - nx_, Z - nz_), 1e9)))
    ci_, cj_ = divmod(kk_, N)
    fx_, fz_ = -float(_rgx[ci_, cj_]), -float(_rgy[ci_, cj_])
    fl_ = math.hypot(fx_, fz_) or 1.0
    fx_, fz_ = fx_ / fl_, fz_ / fl_
    P[key_] = [round(float(X[ci_, cj_]), 1), round(float(Z[ci_, cj_]), 1)]
    pads.append((key_, P[key_], 44, 34))
    HOMES.append((key_, name_, P[key_], math.degrees(math.atan2(fx_, fz_)), price_))
    print("home", key_, name_, P[key_], "road %.0f m" % road_d[ci_, cj_])
    SPURS.append(_spur(P[key_][0] + 9 * fx_, P[key_][1] + 9 * fz_))
pads += [("westrange", P["westrange"], 75, 50), ("mission", P["mission"], 34, 30), ("linecamp", P["linecamp"], 26, 26)]
pads += [("willowmere", [P["willowmere"][0], P["willowmere"][1] + 26], 55, 40), ("rodeo", P["rodeo"], 48, 35), ("huntclub", P["huntclub"], 135, 60),
         ("bisonranch", [P["bisonranch"][0], P["bisonranch"][1] + 20], 65, 40), ("blackberry", P["blackberry"], 32, 25),
         ("cattlecamp", P["cattlecamp"], 28, 20)]                       # the old sea bed (B1113-B1119)

# The paths to the caves and homesteads join the roads from here on.
ROADS += [{"pts": pts_, "w": 1.8} for pts_ in SPURS if len(pts_) > 1]
road_d = raster_lines(ROADS)
road = np.maximum(1.0 - smoothstep(2.6, 4.6, road_d), 1.0 - smoothstep(4.6, 6.6, drive_d))
road_shoulder = np.maximum(1.0 - smoothstep(4.0, 16.0, road_d), 1.0 - smoothstep(6.5, 22.0, drive_d))

smooth = ndimage.gaussian_filter(h, 40 / D)
for name, c, r, fall in pads:
    if name == "mine":                     # a tighter level yard, so the Gem Mine's hill keeps its face (B1454)
        r, fall = 34, 14
    d = pad_dist(name, c)
    w = 1 - smoothstep(r, r + fall, d)
    ci, cj = int((c[1] + HALF) / D), int((c[0] + HALF) / D)
    target = float(smooth[ci, cj])
    if name in ("dressage", "jump", "racetrack", "barrel"):          # the whole show grounds is one level (B401)
        ci, cj = int((P["showgrounds"][1] + HALF) / D), int((P["showgrounds"][0] + HALF) / D)
        target = float(smooth[ci, cj])
    if name.startswith("cave"):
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
# Carry the ranch's edge slope a little way out (it ends at a constant otherwise, and the kink showed as a fold in
# the ground from the air): the outward slope over the last ~5 m, eased off over about 30 m (at most 4 m of rise).
_rs = ndimage.gaussian_filter(rsub, 0.7)
_gz, _gx = np.gradient(_rs, D)
_ux = np.where(out_d > 0, (X - cx) / np.maximum(out_d, 1e-6), 0.0)
_uz = np.where(out_d > 0, (Z - cz) / np.maximum(out_d, 1e-6), 0.0)
_ri_in = np.clip(ri - np.round(_uz).astype(int), 0, n_r - 1)
_rj_in = np.clip(rj - np.round(_ux).astype(int), 0, n_r - 1)
_g_out = np.clip(_gx[_ri_in, _rj_in] * _ux + _gz[_ri_in, _rj_in] * _uz, -0.15, 0.15)
edge_h = edge_h + _g_out * 30.0 * (1 - np.exp(-out_d / 30.0))
# Edge extension alone streaks outward; blur it with distance so the hills flow out of the ranch naturally.
e_blur = ndimage.gaussian_filter(edge_h, 60 / D)
edge_h = edge_h * (1 - smoothstep(0, 90, out_d)) + e_blur * smoothstep(0, 90, out_d)
wb = smoothstep(0, 360, out_d)
h = edge_h * (1 - wb) + h * wb
# The stitch above tilts the land out to 360 m from the ranch, which reaches the town, the near farms and the
# venues: level each of them again so every building sits on its floor and every arena is flat.
# The town goes last and is square (its street grid runs out to 68 m, B520): the show grounds' falloff reached into
# its east end and stood Rosa's and Juan's barns a meter into a rise.
def _home_r1(h_, c, r, fall, target):
    """Outer edge of a homestead's leveling (B521 follow-up): wide enough that the ramp from the yard to the land
    round it stays under about 12% (Whitfield Farm's lane climbed at 39% where the yard sat 8 m above the coast)."""
    th_ = np.linspace(0, 2 * np.pi, 48, endpoint=False)
    rr_ = r + fall * 0.7
    ii_ = np.clip(((c[1] + rr_ * np.sin(th_) + HALF) / D).astype(int), 0, N - 1)
    jj_ = np.clip(((c[0] + rr_ * np.cos(th_) + HALF) / D).astype(int), 0, N - 1)
    dh_ = float(np.max(np.abs(h_[ii_, jj_] - target)))
    return r * 0.9 + max(r * 0.1 + fall * 0.7, dh_ / 0.08)
for name, c, r, fall in sorted(pads, key=lambda p_: p_[0] == "town"):
    if name in ("city", "mine", "mercity") or name.startswith("cave"):
        continue
    r0, r1 = (74, 112) if name == "town" else (r * 0.9, r + fall * 0.7)
    if name.startswith("home"):
        r1 = _home_r1(h, c, r, fall, float(h[int((c[1] + HALF) / D), int((c[0] + HALF) / D)]))
    d_p = np.maximum(np.abs(X - c[0]), np.abs(Z - c[1])) if name == "town" else np.hypot(X - c[0], Z - c[1])
    w_p = 1 - smoothstep(r0, r1, d_p)
    h = h * (1 - w_p) + float(h[int((c[1] + HALF) / D), int((c[0] + HALF) / D)]) * w_p
# The east ridge's yards (B1020): leveled here on their own, not as pads, because a pad also smooths away the
# rolling hills for 250 m round it and would flatten the ridge itself.
# Ridge Vineyard's farm (B1685): model, middle, way its front faces (degrees), all on one level yard round the winery.
RIDGE_FARM = [("RidgeTasting", (3398.0, 308.0), 0.0), ("RidgeBarn", (3396.0, 356.0), 180.0), ("RidgeCellar", (3428.0, 358.0), -90.0),
              ("RidgeBunkhouse", (3424.0, 300.0), -90.0), ("RidgeHouse", (3396.0, 384.0), -90.0)]
# Ridge Vineyard's fields (B2560): the lavender's middle x, row spacing, rows and the middles of its 8 m stretches (a lane crosses at z 242);
# the hay meadow's stacks. ridge_ground.py has the same numbers.
LAVENDER = (3439.0, 2.8, 9, (226.0, 234.0, 250.0, 258.0))
HAY_STACKS = ((3464, 232), (3478, 234), (3493, 231), (3470, 219), (3486, 218), (3478, 206), (3497, 207))
RIDGE_YARD = 68.8                                       # the yard's height, between the lane (70.5 m) and the vines (65.5 m)
RIDGE_PADS = [("chapel", P["chapel"], 26, 26), ("stones", P["stones"], 15, 20)]
RIDGE_PADS += [(m_, c_, r_, 22) for (m_, c_, f_), r_ in zip(RIDGE_FARM, (17, 16, 20, 15, 16))] + [("winery", P["winery"], 20, 20)]
for name, c, r, fall in RIDGE_PADS:
    w_p = 1 - smoothstep(r * 0.9, r + fall * 0.7, np.hypot(X - c[0], Z - c[1]))
    top_ = float(h[int((c[1] + HALF) / D), int((c[0] + HALF) / D)]) if name in ("chapel", "stones") else RIDGE_YARD
    h = h * (1 - w_p) + top_ * w_p
# Shore (B292). The stitch above lifts the sea bed near the ranch (it left sea bed above the water at the beach), so
# pin the waterline to the shoreline everywhere: sea bed no higher than a 4.5% slope down from -0.15 m, land no
# lower than a 2% slope up from +0.15 m. Cliffs and hills stay as they are (these are only a cap and a floor).
h = np.where(sd < 0, np.minimum(h, -0.15 - 0.045 * np.clip(-sd, 0, 60)), np.maximum(h, 0.15 + 0.02 * np.clip(sd, 0, 40)))
# The Beach place (B342): 100 m of nearly flat sand, then low dunes, then the land behind; shallow water to wade in.
dune = 1.4 * smoothstep(55, 85, sd) * (1 - smoothstep(125, 165, sd)) * (0.35 + 0.65 * np.abs(fbm(38, 2, seed=61)))
beach_prof = np.where(sd > 0, 0.15 + 0.02 * sd + dune, -0.15 + 0.045 * sd)
beach_w = beach_zone * smoothstep(-110, -60, sd) * (1 - smoothstep(120, 175, sd))
h = h * (1 - beach_w) + beach_prof * beach_w
# The beach blend above reaches Whitfield Farm (home_10, by the coast lane) and tipped its yard 0.8 m below the house
# door: level the homesteads once more, last.
for name, c, r, fall in pads:
    if name.startswith("home"):
        t_ = float(h[int((c[1] + HALF) / D), int((c[0] + HALF) / D)])
        r1_ = _home_r1(h, c, r, fall, t_)
        w_p = 1 - smoothstep(r * 0.9, r1_, np.hypot(X - c[0], Z - c[1]))
        h = h * (1 - w_p) + t_ * w_p
        if r1_ > r + fall * 0.7 + 1:
            print("homestead", name, "leveling widened to %.0f m" % r1_)
# The tundra road (B521 follow-up) climbed at up to 40% where it crosses the rises: cut and fill along it so the
# grade stays under 14%, carried 14 m to each side; its two ends stay put.
def grade_road(hh, pts, label, cap=0.14, keep=40):
    """Cut and fill along a road so its grade stays under cap, carried 6-15 m to each side; the ends stay put."""
    _tr = np.array(pts, np.float64)
    _s = np.concatenate([[0], np.cumsum(np.hypot(*(_tr[1:] - _tr[:-1]).T))])
    _ss = np.arange(0, _s[-1], 2.0)
    _px, _pz = np.interp(_ss, _s, _tr[:, 0]), np.interp(_ss, _s, _tr[:, 1])
    _ii, _jj = np.clip(((_pz + HALF) / D).astype(int), 0, N - 1), np.clip(((_px + HALF) / D).astype(int), 0, N - 1)
    _prof = hh[_ii, _jj].astype(np.float64)
    _t = _prof.copy()
    keep = min(keep, len(_t) // 4)
    for _ in range(150000):
        _d = np.diff(_t)
        _ex = np.sign(_d) * np.maximum(np.abs(_d) - cap * 2.0, 0)
        if np.abs(_ex).max() < 0.003:
            break
        _t[:-1] += 0.25 * _ex
        _t[1:] -= 0.25 * _ex
        _t[:keep] = _prof[:keep]
        _t[-keep:] = _prof[-keep:]
    _dl = (_t - _prof).astype(np.float32)
    _acc = np.zeros((N, N), np.float32)
    _wt = np.zeros((N, N), np.float32)
    _wmax = np.zeros((N, N), np.float32)
    for k_ in np.nonzero(np.abs(_dl) > 0.02)[0]:
        sl_ = (slice(max(_ii[k_] - 7, 0), _ii[k_] + 8), slice(max(_jj[k_] - 7, 0), _jj[k_] + 8))
        w_ = (1 - smoothstep(6.0, 15.0, np.hypot(X[sl_] - _px[k_], Z[sl_] - _pz[k_]))).astype(np.float32)
        _acc[sl_] += w_ * _dl[k_]
        _wt[sl_] += w_
        _wmax[sl_] = np.maximum(_wmax[sl_], w_)
    _wk = int(np.argmax(np.abs(np.diff(_t))))
    print("%s: worst grade %.0f%% -> %.0f%% along it (at %.0f, %.0f, sample %d of %d)" % (label, 100 * np.abs(np.diff(_prof)).max() / 2.0,
          100 * np.abs(np.diff(_t)).max() / 2.0, _px[_wk], _pz[_wk], _wk, len(_t)))
    return hh + _wmax * np.where(_wt > 0, _acc / np.maximum(_wt, 1e-6), 0.0)
h = grade_road(h, ROADS[14]["pts"], "tundra road", keep=6)
for ri_, lab_ in ((17, "north coast road"), (18, "east road"), (19, "south road"), (20, "logging road"), (21, "pass road"),
                  (22, "lighthouse lane"), (25, "lookout lane"), (26, "north road"), (23, "ruins lane"), (28, "quarry lane"), (29, "ranger trail"), (30, "mesa road"), (31, "tundra trail"),
                  (32, "overlook trail"), (34, "coast road")):
    h = grade_road(h, ROADS[ri_]["pts"], lab_, keep=2 if ri_ in (21, 30, 31, 32) else 10)
h = grade_road(h, RIDGE_LANE["pts"], "ridge lane", keep=10)                       # the east ridge (B1020)
# The marsh (B683 pick 7): low wet ground a hand above the sea, with shallow open pools among the reeds.
_mh = 0.45 + 0.55 * fbm(70, 2, seed=62) + 0.3 * fbm(25, 1, seed=63)
_mh = np.where(fbm(110, 2, seed=64) < -0.12, -0.35 + 0.1 * fbm(30, 1, seed=65), _mh)       # pools
_mw = smoothstep(0.15, 0.6, marsh)
h = h * (1 - _mw) + _mh * _mw
h += bluff * (22 + 9 * fbm(90, 2, seed=85))                                     # Red Bluffs (B1016), before the trails
for ri_, lab_ in ((WR0, "west coast road"), (WR0 + 1, "West Range lane"), (WR0 + 2, "mission trail"), (WR0 + 3, "cattle trail"),
                  (WR0 + 4, "bluffs trail")):   # the west (B1010-B1019)
    h = grade_road(h, ROADS[ri_]["pts"], lab_, keep=10 if ri_ == WR0 else 2)
# The river (B677). Its surface follows the ground down from the east hills to the sea, never rising; the bed is
# 0.9 m below it (a horse wades across), and the valley sides rise from the banks at about 9 degrees.
def yaw_to(dx, dz):
    return math.degrees(math.atan2(dx, dz))
def _crossing(a_pts, b_pts):
    """First point where two polylines cross, with the segment direction of the first."""
    for i_ in range(len(a_pts) - 1):
        p1, p2 = np.array(a_pts[i_], float), np.array(a_pts[i_ + 1], float)
        for j_ in range(len(b_pts) - 1):
            q1, q2 = np.array(b_pts[j_], float), np.array(b_pts[j_ + 1], float)
            r_, s_ = p2 - p1, q2 - q1
            den_ = r_[0] * s_[1] - r_[1] * s_[0]
            if abs(den_) < 1e-9:
                continue
            t_ = ((q1 - p1)[0] * s_[1] - (q1 - p1)[1] * s_[0]) / den_
            u_ = ((q1 - p1)[0] * r_[1] - (q1 - p1)[1] * r_[0]) / den_
            if 0 <= t_ <= 1 and 0 <= u_ <= 1:
                return p1 + t_ * r_, r_ / np.linalg.norm(r_)
    return None, None
_rv = np.array(RIVER, np.float64)
_rs = np.concatenate([[0], np.cumsum(np.hypot(*(_rv[1:] - _rv[:-1]).T))])
_rss = np.arange(0, _rs[-1], 3.0)
RX, RZ = np.interp(_rss, _rs, _rv[:, 0]), np.interp(_rss, _rs, _rv[:, 1])
RX = RX + 28 * np.sin(_rss / 97.0) + 14 * np.sin(_rss / 41.0 + 1.3)             # meanders
RZ = RZ + 28 * np.cos(_rss / 113.0) + 14 * np.sin(_rss / 37.0)
_ri = np.clip(((RZ + HALF) / D).astype(int), 0, N - 1)
_rj = np.clip(((RX + HALF) / D).astype(int), 0, N - 1)
_g = ndimage.gaussian_filter1d(h[_ri, _rj].astype(np.float64), 60)
RSURF = np.minimum.accumulate(_g) - 1.2
RSURF = np.minimum(RSURF, np.maximum(-0.3, (len(RSURF) - 1 - np.arange(len(RSURF))) * 0.012 - 0.3))   # reach the sea level at the mouth
RIVW = 6.5 + 4.5 * _rss / _rss[-1]                                               # half width, wider downstream
FORDS = []
for ri_ in (19, 15, SR0):                                                     # the south road, the desert road, the prairie road
    c_, _dir = _crossing(ROADS[ri_]["pts"], [[x_, z_] for x_, z_ in zip(RX, RZ)])
    if c_ is not None:
        FORDS.append((float(c_[0]), float(c_[1])))
BRIDGE, BRIDGE_DIR = _crossing(ROADS[14]["pts"], [[x_, z_] for x_, z_ in zip(RX, RZ)])
def near_line(dist, reach, lines):
    """Exact distance to a set of center lines, and each line's own values there, for the cells within `reach`. Marking
    the line on the 2.3 m grid first put it up to 1.7 m off and in steps, and a brook 3 m wide came out as a row of
    puddles with grass between them (user, Dec 26: "Orchard Brook is broken up"; B1686). lines: (x, z, [values])."""
    from scipy.spatial import cKDTree
    xs_, zs_, vs_ = [], [], None
    for lx_, lz_, vals_ in lines:
        s_ = np.concatenate([[0], np.cumsum(np.hypot(np.diff(lx_), np.diff(lz_)))])
        u_ = np.arange(0, s_[-1], 0.4)
        xs_.append(np.interp(u_, s_, lx_)); zs_.append(np.interp(u_, s_, lz_))
        got_ = [np.interp(u_, s_, v_) for v_ in vals_]
        vs_ = [[g_] for g_ in got_] if vs_ is None else [a_ + [g_] for a_, g_ in zip(vs_, got_)]
    at_ = np.nonzero(dist < reach)
    d_, k_ = cKDTree(np.column_stack([np.concatenate(xs_), np.concatenate(zs_)])).query(np.column_stack([X[at_], Z[at_]]), workers=-1)
    return at_, d_.astype(np.float32), [np.concatenate(v_)[k_].astype(np.float32) for v_ in vs_]
_mark = np.zeros((N, N), bool)
_mark[_ri, _rj] = True
_rdist, (_ni, _nj) = ndimage.distance_transform_edt(~_mark, return_indices=True)
_rdist = _rdist.astype(np.float32) * D
_ix = -np.ones((N, N), np.int32)
_ix[_ri, _rj] = np.arange(len(_ri))
_near = _ix[_ni, _nj]
_surf = RSURF[_near].astype(np.float32)
_w = RIVW[_near].astype(np.float32)
_at_r, _d_r, (_s_r, _w_r) = near_line(_rdist, 410.0, [(RX, RZ, [RSURF, RIVW])])
_rdist[_at_r], _surf[_at_r], _w[_at_r] = _d_r, _s_r, _w_r
del _at_r, _d_r, _s_r, _w_r
_depth = np.full((N, N), 0.9, np.float32)
for fx_, fz_ in FORDS:                                                        # fords: wide and shallow
    _f = 1 - smoothstep(10.0, 30.0, np.hypot(X - fx_, Z - fz_))
    _depth = _depth * (1 - _f) + 0.32 * _f
    _w = _w * (1 - _f) + (_w + 5.0) * _f
# The bed runs a little past the river's half width, and then the bank stands over the water on both sides: where the
# land beside it lay lower than the water, the water's edge hung in the air (B1686).
_core = _w + 1.2
_bed = _surf - _depth * (1 - (np.minimum(_rdist, _core) / _core) ** 2)
# Under Windmill Ridge the river used to vanish into the hill for 170 m, because the ridge kept its ground (B1686): it
# runs through in a short gorge there, with banks steep enough to leave the windmills standing where they are.
_gorge = 1 - smoothstep(60, 130, np.hypot(X - P["windmills"][0], Z - P["windmills"][1]))
_valley = _surf + 0.3 + np.maximum(_rdist - _core, 0) * (0.16 + 0.34 * _gorge)
_inriver = _rdist < _core
_newh = np.where(_inriver, _bed, np.maximum(np.minimum(h, _valley), _surf + 0.3 - np.maximum(_rdist - _core - 5.0, 0) * 0.15))
_rw = 1 - smoothstep(250.0, 400.0, _rdist)                                   # only near the river
for _n, c_, r_, f_ in pads:                                                   # and never under a yard or a town
    if _n != "windmills":
        _rw = _rw * smoothstep(r_ + 10, r_ + f_ + 60, pad_dist(_n, c_))
h = h * (1 - _rw) + _newh * _rw
RIVER_SURF = np.where(_inriver, _surf, -1e3).astype(np.float32)               # for the water depth map
# Mirror Lake (the north): a shallow oval lake a horse can wade, in a gentle bowl below the foothills.
_le = np.sqrt(lake_e)
LAKE_Y = float(np.percentile(h[(lake_e > 1.0) & (lake_e < 1.4)], 10)) - 0.3
_lbowl = np.where(lake_e < 1, LAKE_Y - 1.0 * (1 - lake_e) ** 0.7, np.minimum(h, LAKE_Y + 0.25 + (_le - 1) * LAKE_B * 0.12))
_lw = 1 - smoothstep(1.0, 3.2, _le)
h = h * (1 - _lw) + _lbowl * _lw
RIVER_SURF = np.maximum(RIVER_SURF, np.where(lake_e < 1, LAKE_Y, -1e3)).astype(np.float32)
print("lake surface %.1f m" % LAKE_Y)
def pond(e_, size, depth, reach):
    """Level a pond inside the ellipse e_ < 1 (depth m deep at the middle) and ease the ground down to it. Returns its surface."""
    global h
    le_ = np.sqrt(e_)
    y_ = float(np.percentile(h[(e_ > 1.0) & (e_ < 1.5)], 10)) - 0.3
    bowl_ = np.where(e_ < 1, y_ - depth * (1 - e_) ** 0.7, np.minimum(h, y_ + 0.25 + (le_ - 1) * size * 0.12))
    w_ = 1 - smoothstep(1.0, reach, le_)
    h = h * (1 - w_) + bowl_ * w_
    return y_
OASIS_Y = pond(oasis_e, 18.0, 0.9, 2.6)               # the desert oasis
FALLS_Y = pond(falls_e, 12.0, 0.8, 1.5)               # the pool under the hidden waterfall
ICE_Y = pond(ice_e, ICE_R, 0.0, 2.2)                  # the frozen lake: flat, no water
RIVER_SURF = np.maximum(RIVER_SURF, np.where(oasis_e < 1, OASIS_Y, -1e3)).astype(np.float32)
RIVER_SURF = np.maximum(RIVER_SURF, np.where(falls_e < 1, FALLS_Y, -1e3)).astype(np.float32)
print("oasis %.1f m, falls pool %.1f m, frozen lake %.1f m" % (OASIS_Y, FALLS_Y, ICE_Y))
def _pond_ribbon(c_, a_, b_, y_):
    return {"flat": [float(round(v_, 2)) for t_ in np.arange(-a_ + 1, a_ - 0.5, 3.0)
                     for v_ in (c_[0] + t_, y_, c_[1], b_ * math.sqrt(max(0.0, 1 - (t_ / a_) ** 2)))]}
# ---- creeks, a second river and ponds (B753; user: "Need small to medium water features throughout the landscape -
# small creeks, a river or two, small lakes. Particularly to allow your horse to drink"). Every one is fresh water
# a horse wades into and drinks from (RanchHorse drinks wherever WorldSea reports water; these go into "rivers").
# Few in the desert (one spring), one pond at the tundra's edge; none in the city or on the ranch.
# Channels: (name, control points from source to mouth, half width at source and mouth, depth, kind)
WATER_CHANNELS = [
    ("Fern River", [(300, 4180), (180, 3800), (60, 3450), (-40, 3080), (-10, 2780)], 3.0, 4.5, 0.75, "in"),      # the north rim into Mirror Lake
    ("Fern River", [(-305, 2752), (-620, 2830), (-950, 2930), (-1250, 3000), (-1500, 3030), (-1760, 2960)], 4.5, 6.5, 0.8, "out"),  # out of the lake to the sea
    ("Calloway Brook", [(2600, 2000), (2380, 1650), (2160, 1250), (2050, 900), (1993, 590)], 1.6, 2.4, 0.5, ""),   # through the Dark Forest's east edge to Copper Pond
    ("Orchard Brook", [(3350, -430), (3080, -800), (2800, -1150), (2520, -1450), (2380, -1640)], 1.6, 2.6, 0.5, ""),  # the east hills to the river
    ("Fox Run", [(600, -1100), (580, -1350), (550, -1650), (520, -1990)], 1.5, 2.3, 0.5, ""),                      # past Fox Hollow to the river
    ("Pine Brook", [(-150, 1000), (-260, 800), (-380, 590), (-480, 400), (-600, 260), (-680, 190), (-950, 350), (-1250, 700),
                    (-1500, 1150), (-1750, 1500), (-2020, 1720)], 1.5, 2.6, 0.5, "sea"),     # the west woods, then on across the old sea bed to the sea (B1112)
]
WATER_PONDS = [("Copper Pond", (1993, 545), 55, 38), ("Ranger Pond", (-643, 3279), 30, 22), ("Hollis Pond", (2250, 2186), 34, 24),
               ("Timber Pond", (3279, 1157), 50, 34), ("Eastfield Pond", (3536, -643), 28, 20), ("Tanner Pond", (1093, -1286), 36, 24),
               ("Whitfield Pond", (-420, -820), 22, 16), ("Juniper Pond", (-514, -2700), 34, 24), ("Mesa Tank", (1157, -2893), 16, 12),
               ("Coyote Spring", (-1479, -2443), 13, 9), ("Castle Pond", (514, 3214), 36, 24), ("Black Pond", (1286, 1479), 40, 28),
               ("Snowmelt Pond", (2571, -3086), 26, 18)]
_wpad = np.ones((N, N), np.float32)                     # 1 away from every yard, town and the city; 0 on them
for _n, c_, r_, f_ in pads:
    _wpad = np.minimum(_wpad, smoothstep(r_ + 10, r_ + f_ + 60, pad_dist(_n, c_)).astype(np.float32))
_wpad = np.minimum(_wpad, np.maximum(np.abs(X) > 380, np.abs(Z) > 380).astype(np.float32))   # the ranch keeps its own land
def _at(a_, x_, z_):
    return a_[int(np.clip((z_ + HALF) / D, 0, N - 1)), int(np.clip((x_ + HALF) / D, 0, N - 1))]
WATER_PLACES = []
pond_ribbons = []
_wet_e = np.full((N, N), 9.0, np.float32)               # the smallest pond ellipse value anywhere (< 1 inside a pond)
for name_, (px_, pz_), a_, b_ in WATER_PONDS:
    best_ = None
    for rr_ in (0, 30, 60, 90, 120, 160, 200, 250, 300):            # nudge a pond off a road, a yard or a steep bank
        for k_ in range(1 if rr_ == 0 else 12):
            cx_, cz_ = px_ + rr_ * math.cos(k_ * math.pi / 6), pz_ + rr_ * math.sin(k_ * math.pi / 6)
            i0_, i1_ = int((cz_ - a_ * 1.6 + HALF) / D), int((cz_ + a_ * 1.6 + HALF) / D)
            j0_, j1_ = int((cx_ - a_ * 1.6 + HALF) / D), int((cx_ + a_ * 1.6 + HALF) / D)
            if min(i0_, j0_) < 0 or max(i1_, j1_) >= N:
                continue
            if road_d[i0_:i1_, j0_:j1_].min() < 8 or _wpad[i0_:i1_, j0_:j1_].min() < 0.97 or h[i0_:i1_, j0_:j1_].min() < 4.0:
                continue
            spread_ = float(np.ptp(h[i0_:i1_, j0_:j1_]))
            if spread_ < 3.0 + 0.1 * a_:
                best_ = (cx_, cz_, spread_)
                break
        if best_ is not None:
            break
    if best_ is None:
        print("pond skipped (no flat spot):", name_)
        continue
    cx_, cz_, _sp = best_
    e_ = ((X - cx_) / a_) ** 2 + ((Z - cz_) / b_) ** 2
    y_ = pond(e_, float(a_), 0.85 if a_ > 20 else 0.6, 2.4)
    RIVER_SURF = np.maximum(RIVER_SURF, np.where(e_ < 1, y_, -1e3)).astype(np.float32)
    _wet_e = np.minimum(_wet_e, e_)
    pond_ribbons.append(_pond_ribbon((cx_, cz_), float(a_), float(b_), y_))
    WATER_PLACES.append((name_, float(cx_), float(cz_), 0))
    print("pond %s at (%.0f, %.0f) %.1f m, moved %.0f m, bank spread %.1f m" % (name_, cx_, cz_, y_, math.hypot(cx_ - px_, cz_ - pz_), _sp))
# Cottonwood Spring (B1017): a small spring-fed pond on the cattle trail, where the herds and your horse drink.
_cwx, _cwz = P["cottonwood"]
_cwe = ((X - _cwx) / 24.0) ** 2 + ((Z - _cwz) / 16.0) ** 2
COTTON_Y = pond(_cwe, 24.0, 0.7, 2.4)
RIVER_SURF = np.maximum(RIVER_SURF, np.where(_cwe < 1, COTTON_Y, -1e3)).astype(np.float32)
_wet_e = np.minimum(_wet_e, _cwe)
pond_ribbons.append(_pond_ribbon((_cwx, _cwz), 24.0, 16.0, COTTON_Y))
print("Cottonwood Spring %.1f m" % COTTON_Y)
# Willowmere's mere (B1201): the little pond behind the hamlet that gives it its name, where horses drink.
_wmx, _wmz = P["willowmere"][0], P["willowmere"][1] + 84
_wme = ((X - _wmx) / 18.0) ** 2 + ((Z - _wmz) / 12.0) ** 2
MERE_Y = pond(_wme, 18.0, 0.6, 2.4)
RIVER_SURF = np.maximum(RIVER_SURF, np.where(_wme < 1, MERE_Y, -1e3)).astype(np.float32)
_wet_e = np.minimum(_wet_e, _wme)
pond_ribbons.append(_pond_ribbon((_wmx, _wmz), 18.0, 12.0, MERE_Y))
print("Willowmere mere %.1f m" % MERE_Y)
_CX, _CZ, _CS, _CW, _CD, _CK = [], [], [], [], [], []
_road_segs = [(np.array(r_["pts"][k_], float), np.array(r_["pts"][k_ + 1], float)) for r_ in ROADS for k_ in range(len(r_["pts"]) - 1)]
for ci_, (name_, pts_, w0_, w1_, dep_, kind_) in enumerate(WATER_CHANNELS):
    pv_ = np.array(pts_, np.float64)
    s_ = np.concatenate([[0], np.cumsum(np.hypot(*(pv_[1:] - pv_[:-1]).T))])
    ss_ = np.arange(0, s_[-1], 3.0)
    cx_, cz_ = np.interp(ss_, s_, pv_[:, 0]), np.interp(ss_, s_, pv_[:, 1])
    taper_ = np.clip(np.minimum(ss_, s_[-1] - ss_) / 80.0, 0, 1)                       # the ends stay where they were put
    amp_ = 9.0 if w1_ < 3 else 16.0
    cx_ = cx_ + taper_ * (amp_ * np.sin(ss_ / 61.0 + ci_) + amp_ * 0.45 * np.sin(ss_ / 23.0 + 2 * ci_))   # meanders
    cz_ = cz_ + taper_ * (amp_ * np.cos(ss_ / 73.0 + ci_) + amp_ * 0.45 * np.sin(ss_ / 29.0 + 3 * ci_))
    tx_, tz_ = np.gradient(cx_), np.gradient(cz_)
    tl_ = np.maximum(np.hypot(tx_, tz_), 1e-6)
    # the lowest ground within 8 m to either side, so on a hillside the brook lies in the land and not on its edge (B1686)
    raw_ = np.min([[_at(h, x_ - o_ * b_ / l_, z_ + o_ * a_ / l_) for x_, z_, a_, b_, l_ in zip(cx_, cz_, tx_, tz_, tl_)]
                   for o_ in (-8.0, -4.0, 0.0, 4.0, 8.0)], axis=0).astype(np.float64)
    g_ = ndimage.gaussian_filter1d(raw_, 8)
    sf_ = np.minimum.accumulate(np.minimum(g_, raw_)) - (0.6 if w1_ < 3 else 0.9)       # never runs uphill, never above its banks
    if kind_ == "in":
        sf_ = np.minimum(sf_, LAKE_Y + 0.3 * (len(sf_) - 1 - np.arange(len(sf_))))     # comes down to the lake's level
    if kind_ == "out":
        sf_ = np.minimum(sf_, LAKE_Y - 0.05)
    if kind_ in ("out", "sea"):
        sf_ = np.minimum(sf_, np.maximum(-0.3, (len(sf_) - 1 - np.arange(len(sf_))) * 0.08 - 0.3))    # meets the sea
    w_ = w0_ + (w1_ - w0_) * ss_ / ss_[-1]
    d_ = np.full(len(ss_), dep_)
    nf_ = 0
    for k_ in range(0, len(ss_) - 5, 5):                 # fords where a road crosses: wide and shallow
        p1_, p2_ = np.array([cx_[k_], cz_[k_]]), np.array([cx_[k_ + 5], cz_[k_ + 5]])
        for q1_, q2_ in _road_segs:
            r2_, t2_ = p2_ - p1_, q2_ - q1_
            den_ = r2_[0] * t2_[1] - r2_[1] * t2_[0]
            if abs(den_) < 1e-9:
                continue
            t_ = ((q1_ - p1_)[0] * t2_[1] - (q1_ - p1_)[1] * t2_[0]) / den_
            u_ = ((q1_ - p1_)[0] * r2_[1] - (q1_ - p1_)[1] * r2_[0]) / den_
            if 0 <= t_ <= 1 and 0 <= u_ <= 1:
                fx_, fz_ = p1_ + t_ * r2_
                f_ = 1 - smoothstep(6.0, 18.0, np.hypot(cx_ - fx_, cz_ - fz_))
                d_ = d_ * (1 - f_) + 0.22 * f_
                w_ = w_ + 2.0 * f_
                nf_ += 1
    _CX.append(cx_); _CZ.append(cz_); _CS.append(sf_); _CW.append(w_); _CD.append(d_); _CK.append(np.full(len(ss_), ci_))
    print("channel %s: %.2f km, surface %.0f -> %.0f m, %d fords" % (name_, ss_[-1] / 1000, sf_[0], sf_[-1], nf_))
_CX, _CZ, _CS, _CW, _CD, _CK = [np.concatenate(a_) for a_ in (_CX, _CZ, _CS, _CW, _CD, _CK)]
_ci = np.clip(((_CZ + HALF) / D).astype(int), 0, N - 1)
_cj = np.clip(((_CX + HALF) / D).astype(int), 0, N - 1)
_cmark = np.zeros((N, N), bool)
_cmark[_ci, _cj] = True
_cdist, (_cni, _cnj) = ndimage.distance_transform_edt(~_cmark, return_indices=True)
_cdist = _cdist.astype(np.float32) * D
_cix = -np.ones((N, N), np.int32)
_cix[_ci, _cj] = np.arange(len(_ci))
_cnear = _cix[_cni, _cnj]
del _cni, _cnj, _cix
_csurf = _CS[_cnear].astype(np.float32)
_cw = _CW[_cnear].astype(np.float32)
_cdep = _CD[_cnear].astype(np.float32)
_at_c, _d_c, (_s_c, _w_c, _p_c) = near_line(_cdist, 75.0, [(_CX[_CK == k_], _CZ[_CK == k_], [_CS[_CK == k_], _CW[_CK == k_], _CD[_CK == k_]])
                                                         for k_ in range(len(WATER_CHANNELS))])
_cdist[_at_c], _csurf[_at_c], _cw[_at_c], _cdep[_at_c] = _d_c, _s_c, _w_c, _p_c
del _at_c, _d_c, _s_c, _w_c, _p_c
# A brook is narrow for a ground grid 2.3 m wide, so its bed is cut wide enough (BED past its half width) that every
# ground point beside its middle line lies under the water, and its banks stand over the water on both sides (B1686).
BED = 1.6
_ccore = _cw + BED
_cin = _cdist < _ccore
_cbed = _csurf - _cdep * (1 - (np.minimum(_cdist, _ccore) / _ccore) ** 2)
_cwt = (1 - smoothstep(35.0, 70.0, _cdist)) * _wpad
_cbank = np.maximum(np.minimum(h, _csurf + 0.25 + np.maximum(_cdist - _ccore, 0) * 0.2), _csurf + 0.25 - np.maximum(_cdist - _ccore - 5.0, 0) * 0.2)
h = h * (1 - _cwt) + np.where(_cin, _cbed, _cbank) * _cwt
_cin &= _cwt > 0.97
RIVER_SURF = np.maximum(RIVER_SURF, np.where(_cin, _csurf, -1e3)).astype(np.float32)
del _cbank, _cbed, _cdep
del _cnear
channel_ribbons = []
for ci_, (name_, _p, _w0, _w1, _d, kind_) in enumerate(WATER_CHANNELS):
    sel_ = np.nonzero(_CK == ci_)[0]
    ok_ = np.array([_at(_wpad, _CX[k_], _CZ[k_]) > 0.97 for k_ in sel_])
    run_ = []
    for k_, good_ in zip(sel_, ok_):                     # a gap where a yard or a town keeps its ground
        if good_:
            run_.append(k_)
        if (not good_ or k_ == sel_[-1]) and len(run_) > 3:
            channel_ribbons.append({"flat": [float(round(v_, 2)) for q_ in run_ for v_ in (_CX[q_], _CS[q_], _CZ[q_], _CW[q_] + BED + 2.6)]})     # its edges run on into the banks
        if not good_:
            run_ = []
    print("channel %s: %.0f%% in water" % (name_, 100.0 * ok_.mean()))
    if kind_ != "in":
        mid_ = sel_[len(sel_) // 2]
        WATER_PLACES.append((name_, float(_CX[mid_]), float(_CZ[mid_]), 0))
# Where the Old Stone Bridge crosses Pine Brook (B1119, B1683): 16 m downstream of the prairie road's ford.
_pb = [k_ for k_, w_ in enumerate(WATER_CHANNELS) if w_[0] == "Pine Brook"][0]
_pbs = np.nonzero(_CK == _pb)[0]
_sbc, _sbd = _crossing(ROADS[SR0]["pts"], [[float(_CX[k_]), float(_CZ[k_])] for k_ in _pbs])
STONE_BRIDGE = None
if _sbc is not None:
    _k = int(_pbs[int(np.argmin(np.hypot(_CX[_pbs] - _sbc[0], _CZ[_pbs] - _sbc[1])))])
    _k = int(min(_k + 5, _pbs[-1] - 6))
    _fd = np.array([_CX[_k + 3] - _CX[_k - 3], _CZ[_k + 3] - _CZ[_k - 3]], np.float64)
    _fd /= max(1e-6, float(np.linalg.norm(_fd)))
    STONE_BRIDGE = (float(_CX[_k]), float(_CZ[_k]), yaw_to(-_fd[1], _fd[0]), float(_CS[_k]))
# Small towns stand on level, dry ground (B1668): later passes (the marsh, the trails) had tilted two of them. Gull
# Harbor's street runs on down an easy slope to the water, through the bank that had buried its pier.
for key_ in TOWN_PLAN:
    c_ = P[key_]
    d_ = np.hypot(X - c_[0], Z - c_[1])
    in_town_ = d_ < 58
    if float(np.ptp(h[in_town_])) < 0.1 and key_ != "town_gull":
        continue
    t_ = max(float(np.median(h[in_town_])), 2.6)
    w_ = 1 - smoothstep(62, 100, d_)
    if key_ == "town_gull":
        _au, _av = town_axes(key_)
        _u = (X - c_[0]) * _au[0] + (Z - c_[1]) * _au[1]
        _v = (X - c_[0]) * _av[0] + (Z - c_[1]) * _av[1]
        t_ = 2.8
        w_ = np.maximum(w_, (1 - smoothstep(30, 62, np.abs(_v))) * (_u > 0) * (1 - smoothstep(130, 170, _u)))
        t_ = np.interp(_u, [58, GULL_SHORE - 6, GULL_SHORE + 6, GULL_SHORE + 30, 175], [t_, 0.45, -0.35, -2.7, -4.5]).astype(np.float32)
    h = h * (1 - w_) + t_ * w_
    print("small town leveled again:", key_, "at %.1f m" % float(h[int((c_[1] + HALF) / D), int((c_[0] + HALF) / D)]))
# The Mountain Hut's yard is level: the road's grading had tipped it, and the porch steps stood in the air (B1688).
_hd = np.hypot(X - P["hut"][0], Z - P["hut"][1])
_hy = float(np.median(h[_hd < 9]))
h = h * smoothstep(13, 30, _hd) + _hy * (1 - smoothstep(13, 30, _hd))
# The old quarry under the north rim: the hillside behind the yard is cut into stepped benches of bare rock.
_qd = np.hypot(X - P["quarry"][0], Z - (P["quarry"][1] + 20))
_qf = float(h[int((P["quarry"][1] + HALF) / D), int((P["quarry"][0] + HALF) / D)])
quarry_cut = (_qd < 135) & (Z > P["quarry"][1] - 25)
h = np.where(quarry_cut, np.minimum(h, _qf + 7.0 * np.floor(np.maximum(_qd - 52, 0) / 19.0)), h)
quarry_rock = quarry_cut & (_qd > 46)
# Into the quarry (B1679, user: "can go in Old Quarry - like a mine, etc."): haul ramps 7 m wide climb from the yard to
# the first bench, on to the second and the third; a round pit 22 m deep (user, Dec 26: "deeper") is sunk in the yard, with a ramp
# winding down its wall in two turns, past a bench half way; and a gallery (CAVES' "cave_quarry") runs into the hill from the foot of the face. Ramps start and end with
# 5 m on the level, and climb about 1 in 7 at the steepest.
_qt = np.degrees(np.arctan2(Z - (P["quarry"][1] + 20), X - P["quarry"][0]))
QUARRY_RAMPS = [(71.0, 48.0, 104.0), (90.0, 58.0, 106.0), (109.0, 128.0, 92.0)]      # (inner radius, start and end angle)
for k_, (r0_, a0_, a1_) in enumerate(QUARRY_RAMPS):
    long_ = abs(math.radians(a1_ - a0_)) * (r0_ + 3.5)
    along_ = (_qt - a0_) / (a1_ - a0_) * long_
    on_ = (_qd >= r0_ - 0.6) & (_qd < r0_ + 7.0) & (along_ >= 0) & (along_ <= long_)
    h = np.where(on_, np.minimum(h, _qf + 7.0 * (k_ + np.clip((along_ - 5.0) / (long_ - 10.0), 0, 1))), h)
QUARRY_PIT, PIT_R, PIT_DEEP = (P["quarry"][0] + 6.0, P["quarry"][1] + 22.0), 40.0, 22.0
_pd = np.hypot(X - QUARRY_PIT[0], Z - QUARRY_PIT[1])
_pa = (np.degrees(np.arctan2(Z - QUARRY_PIT[1], X - QUARRY_PIT[0])) + 100.0) % 360.0       # 0 at the south rim, by the lane
_p1 = math.radians(170.0) * 36.0                                # the first turn, 32 to 40 m out: down to a bench at half depth
_p2 = math.radians(205.0) * 28.0                                # the second, 24 to 32 m out, from that bench to the floor
_pd1 = np.where(_pa < 170.0, np.clip((_pa / 170.0 * _p1 - 5.0) / (_p1 - 10.0), 0, 1), 1.0)
_pa2 = (_pa - 185.0) % 360.0
_pd2 = np.where(_pa2 < 205.0, np.clip((_pa2 / 205.0 * _p2 - 8.0) / (_p2 - 13.0), 0, 1), 1.0)
_ptread = np.where(_pd >= 32.0, 0.5 * _pd1, np.where(_pd >= 24.0, 0.5 + 0.5 * _pd2, 1.0))
h = np.where(_pd < PIT_R, _qf - PIT_DEEP * _ptread, h)
quarry_rock |= (_pd < PIT_R + 2.5) & (_pd > 21.5)
# The yard and the pit's floor are trodden stone dust, not lawn (seen in build 3393's pictures of the cut stone).
quarry_yard = np.where(quarry_cut & (_qd < 71), 1.0, 1 - smoothstep(44, 62, np.hypot(X - P["quarry"][0], Z - P["quarry"][1] - 12) + 9 * fbm(14, 3, seed=1679)))
_ga = math.radians(118.0)                                       # the gallery's mouth: between the first ramp's top and the west side
_gm = [round(P["quarry"][0] + 69.0 * math.cos(_ga), 1), round(P["quarry"][1] + 20 + 69.0 * math.sin(_ga), 1)]
P["cave_quarry"] = [round(_gm[0] - 8 * math.cos(_ga), 1), round(_gm[1] - 8 * math.sin(_ga), 1)]
CAVES.append(("cave_quarry", "Old Quarry", _gm, math.degrees(math.atan2(-math.cos(_ga), -math.sin(_ga)))))
print("river: %.1f km, surface %.0f m at the source, %d fords, bridge at %s" % (_rss[-1] / 1000, RSURF[0], len(FORDS),
      None if BRIDGE is None else (round(float(BRIDGE[0])), round(float(BRIDGE[1])))))
# Side caves (user, Dec 23: "Hilltop Cave - can't enter?"): the hills raised behind the mouths (B517) filled the
# tunnels with ground, so the floor stood up to 13 m high inside them. Cut a level floor through each tunnel.
for key_, label_, mouth_, yaw_ in CAVES:
    fx_, fz_ = math.sin(math.radians(yaw_)), math.cos(math.radians(yaw_))
    into_ = -((X - mouth_[0]) * fx_ + (Z - mouth_[1]) * fz_)
    side_ = -(X - mouth_[0]) * fz_ + (Z - mouth_[1]) * fx_
    fl_ = float(h[int((P[key_][1] + HALF) / D), int((P[key_][0] + HALF) / D)])
    w_ = (1 - smoothstep(3.2, 6.0, np.abs(side_))) * (1 - smoothstep(11.0, 15.0, into_)) * smoothstep(-12.0, -8.0, into_)
    before_ = float(np.max(np.where(w_ > 0.99, h - fl_, -99)))
    h = np.where(w_ > 0, h * (1 - w_) + np.minimum(h, fl_) * w_, h)
    print("cave floor", key_, "highest ground in the tunnel %.1f m above the mouth, now %.1f m" % (before_, float(np.max(np.where(w_ > 0.99, h - fl_, -99)))))

# Explorable caves (B524, user: "Need to be able to fully explore caves"): each side cave goes on as a passage with
# chambers (Tools/world/cave_layout.py, the CaveSystem<k> models). Keep at least 2.8 m of hill over it; the ground
# is opened where the passage runs through it (terrain holes, written to world.json and set by WorldBuilder).
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import cave_layout
CAVE_FLOOR = {}
for k_, (key_, label_, mouth_, yaw_) in enumerate(CAVES):
    L_ = cave_layout.layout(k_ + 1)
    fl_ = float(h[int((P[key_][1] + HALF) / D), int((P[key_][0] + HALF) / D)])
    CAVE_FLOOR[key_] = fl_
    fx_, fz_ = math.sin(math.radians(yaw_)), math.cos(math.radians(yaw_))
    rx_, rz_ = fz_, -fx_
    raised_ = 0.0
    for (bx_, by_, zf_, w_, hg_) in L_["stations"][7:] + [t_ for b_ in L_["branches"] for t_ in b_]:
        wx_, wz_ = mouth_[0] - bx_ * rx_ - by_ * fx_, mouth_[1] - bx_ * rz_ - by_ * fz_
        ci_, cj_ = int((wz_ + HALF) / D), int((wx_ + HALF) / D)
        n_ = int((w_ / 2 + 10) / D) + 1
        sl_ = (slice(ci_ - n_, ci_ + n_ + 1), slice(cj_ - n_, cj_ + n_ + 1))
        d_ = np.hypot(X[sl_] - wx_, Z[sl_] - wz_)
        wt_ = 1 - smoothstep(w_ / 2 + 1.5, w_ / 2 + 9.0, d_)
        top_ = fl_ + zf_ + hg_ + 2.8
        new_ = np.maximum(h[sl_], h[sl_] * (1 - wt_) + top_ * wt_)
        raised_ = max(raised_, float((new_ - h[sl_]).max()))
        h[sl_] = new_
    print("cave system", key_, "floor %.1f m, hill raised up to %.1f m over it" % (fl_, raised_))
    # The hill over the passage also rose over the mouth's own tunnel, leaving a ledge 5-8 m in that a horse can't
    # step up (user, Dec 25: "Canyon Cave - there is some obstruction making it hard to enter"; B1423): cut the
    # tunnel floor level again, as before the hill went up. Level both ways: a dip just short of the cave's own
    # floor is a ledge too (the build's walk-in check found 0.4-0.6 m steps up at Canyon and Sea Cliff Cave).
    into_ = -((X - mouth_[0]) * fx_ + (Z - mouth_[1]) * fz_)
    side_ = -(X - mouth_[0]) * fz_ + (Z - mouth_[1]) * fx_
    w_ = (1 - smoothstep(3.2, 6.0, np.abs(side_))) * (1 - smoothstep(11.0, 15.0, into_)) * smoothstep(-12.0, -8.0, into_)
    h = np.where(w_ > 0, h * (1 - w_) + fl_ * w_, h)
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
          [900, 950], [1500, 300], [300, -1300], [900, -1200], [-700, -700], [1700, -600],
          [800, 2350], [1250, 2750], [150, 2100]]:        # the north road's farms
    for _ in range(9):
        fx, fz = c[0] + fr.uniform(-380, 380), c[1] + fr.uniform(-320, 320)
        if np.hypot(fx - P["town"][0], fz - P["town"][1]) < 160 or (abs(fx) < 340 and abs(fz) < 340):
            continue
        if np.hypot(fx - P["showgrounds"][0], fz - P["showgrounds"][1]) < 260:
            continue
        field_centers.append((fx, fz, fr.uniform(40, 95), fr.uniform(30, 70), fr.uniform(0, 3.14), fr.integers(0, 2)))
field_centers.append((P["sunflowers"][0], P["sunflowers"][1], 62.0, 40.0, 0.0, 1))   # Sunflower Fields (B1116)
for fx, fz, a_, b_, ang, kind in field_centers:
    ca, sa = math.cos(ang), math.sin(ang)
    lx = (X - fx) * ca + (Z - fz) * sa
    lz = -(X - fx) * sa + (Z - fz) * ca
    m = (1 - smoothstep(a_ - 3, a_ + 3, np.abs(lx))) * (1 - smoothstep(b_ - 3, b_ + 3, np.abs(lz)))
    fields = np.maximum(fields, m * (1.0 if kind else 0.55))
# Yards stay yards: no crop plots and no hedgerow trees on any pad (trees stood inside the farm barns).
pad_clear = np.ones((N, N), np.float32)
for name, c, r, fall in pads:
    if name != "mercity":
        pad_clear *= smoothstep(r, r + 15, pad_dist(name, c))
fields *= (1 - forest) * (1 - dark) * (1 - desert) * (1 - tundra) * smoothstep(60, 140, sd) * pad_clear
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
beach = (1 - smoothstep(45, 85 + 25 * fbm(120, 2, seed=32), sd)) * (1 - cliffs * smoothstep(10, 30, sd))
W[L["beach"]] = np.where(sd < 4, 3.0, beach * 3.0)
rock = smoothstep(26, 40, slope) + cliffs * smoothstep(12, 30, sd) * smoothstep(14, 26, slope) * 2
W[L["rock"]] = rock * 3.0 * (1 - 0.75 * tundra)
snow = np.maximum(tundra * smoothstep(0.2, 0.7, tundra), smoothstep(165, 250, h + 25 * n1))
W[L["snow"]] = snow * 3.5 * (1 - smoothstep(34, 48, slope) * 0.7)
# The new land (B676-B684): the canyon's mesas are bare rock and sand, the marsh is rough wet meadow with mud,
# the river banks are sand and gravel, the pine woods carry a needle floor, the pass is rock above the trees.
_bare = mesa_core * (0.5 + 0.5 * smoothstep(8, 22, slope))
W[L["rock"]] += _bare * 4.0 + canyon * _cut * 3.0
W[L["sand"]] += canyon * 2.2 * (1 - _cut)
for k_ in ("grass", "meadow", "field"):
    W[L[k_]] *= 1 - 0.85 * smoothstep(0.2, 0.6, canyon)
# Red Rock Canyon is red (B679): its cliffs and benches take the red sandstone layer in place of gray rock.
_cz = smoothstep(0.12, 0.45, canyon)
W[L["redrock"]] = W[L["rock"]] * _cz * 1.3 + _cz * smoothstep(7, 20, slope) * 3.0 + canyon * 0.9
W[L["rock"]] *= 1 - _cz
# No pale sand blotches on the canyon walls (style thread, Dec 24): inside the canyon, sand fades out on steep
# slopes, so the walls stay red sandstone and only the floor and gentle benches are sandy.
W[L["sand"]] *= 1 - _cz * smoothstep(10, 25, slope)
# The dry scrub the desert left behind (B751): sandy ground with red rock on its slopes and few trees. The oasis
# has a green rim, and the frozen lake's shore is snow.
for k_ in ("grass", "meadow", "forest", "field"):
    W[L[k_]] *= 1 - 0.7 * smoothstep(0.2, 0.6, badland)
W[L["sand"]] += badland * 1.6
W[L["redrock"]] += badland * (0.25 + 0.6 * smoothstep(4, 14, slope))
_bz = smoothstep(0.1, 0.5, bluff)                                                # Red Bluffs (B1016): red sandstone
W[L["redrock"]] += _bz * (0.6 + 3.0 * smoothstep(8, 24, slope)) + W[L["rock"]] * _bz
W[L["rock"]] *= 1 - _bz
_bk = _bz * smoothstep(3, 12, slope)                                              # the bluff banks are bare red rock,
for k_ in ("grass", "meadow", "sand", "field", "forest"):                         # not pale sand or turf
    W[L[k_]] *= 1 - 0.9 * _bk
W[L["redrock"]] += _bk * 2.0
_bf = (1 - smoothstep(30, 50, _bluff_d)) * smoothstep(-0.45, -0.05, fbm(90, 3, seed=1016))   # the foot of the banks: fallen red
for k_ in ("grass", "meadow", "sand", "field", "forest"):                         # scree and bare red earth, not pale sand,
    W[L[k_]] *= 1 - 0.85 * _bf                                                    # breaking up into the grass
W[L["redrock"]] += _bf * 1.8
W[L["meadow"]] += ((oasis_e > 1.0) & (oasis_e < 5.0)) * 4.0
W[L["snow"]] += (ice_e < 1.5) * 5.0
W[L["meadow"]] += _mw * 3.0
W[L["beach"]] += (1 - smoothstep(0.0, 4.0, _rdist - _w)) * _rw * 4.0 + (lake_e < 1.12) * 4.0
W[L["meadow"]] += (1 - smoothstep(0.0, 6.0, _cdist - _cw)) * _cwt * 3.0 + ((_wet_e > 0.9) & (_wet_e < 1.6)) * 3.0   # green banks (B753)
W[L["forest"]] += pines * 1.4
W[L["rock"]] += passm * smoothstep(90, 140, h) * 2.5 + quarry_rock * 9.0
W[L["path"]] = road * 6.0 + _mw * 1.6 * smoothstep(0.1, 0.4, fbm(40, 2, seed=66))   # mud in the marsh
_qpit = _pd < PIT_R
for k_ in LAYERS:                                                # the old quarry's yard and pit are bare: no lawn between the stones
    if k_ not in ("rock", "path"):
        W[L[k_]] *= 1 - np.maximum(quarry_yard, quarry_rock)
W[L["path"]] += quarry_yard * ~quarry_rock * np.where(_qpit, 3.0, 7.0)
W[L["rock"]] += quarry_yard * ~quarry_rock * np.where(_qpit, 6.0, 1.5)
# A brook's bed is pebbles and mud, not turf: the grass showed right through the water (B1686).
_cbd = (1 - smoothstep(0.2, 1.8, _cdist - _ccore)) * _cwt
for k_ in ("grass", "meadow", "forest", "field"):
    W[L[k_]] *= 1 - 0.96 * _cbd
W[L["beach"]] += _cbd * (1.6 + 1.6 * smoothstep(-0.1, 0.25, fbm(14, 2, seed=1686)))
W[L["path"]] += _cbd * 1.8
W[L["path"]] += (1 - smoothstep(0.0, 1.5, _cdist - _cw)) * _cwt * 1.5 + ((_wet_e > 0.85) & (_wet_e < 1.08)) * 2.0     # a muddy edge
_csm = np.clip((_cwe - 0.85) / 0.2, 0, 1) * np.clip((1.6 - _cwe) / 0.45, 0, 1) * np.clip((X - _cwx - 2) / 10.0, 0, 1)
W[L["path"]] += (_csm * _csm * (3 - 2 * _csm)) * 1.6                              # Cottonwood Spring: trampled where the herds drink, fading softly into the grass
_mfa = math.atan2(ROADS[WR0 + 2]["pts"][-2][0] - P["mission"][0], ROADS[WR0 + 2]["pts"][-2][1] - P["mission"][1])
_mfc0 = (P["mission"][0] + 28.0 * math.sin(_mfa), P["mission"][1] + 28.0 * math.cos(_mfa))   # the forecourt before the church door
for (_wx, _wz), _wr0, _wr1, _ww, _wsd in ((P["mission"], 10.0, 24.0, 3.0, 1014), (_mfc0, 7.0, 19.0, 3.0, 1114), (P["linecamp"], 11.0, 25.0, 3.0, 1018),
                                         ((P["cottonwood"][0] + 40.0, P["cottonwood"][1] - 42.0), 2.5, 9.0, 2.2, 0),
                                         ((-3373.4, -1409.3), 2.5, 9.0, 2.2, 0)):
    _wd = np.hypot(X - _wx, Z - _wz)                                              # worn bare ground (B1014, B1017, B1018): the
    _wm = 1 - smoothstep(_wr0, _wr1, _wd)                                         # mission's yard and nave, the line camp's
    if _wsd:                                                                      # yard, and a trodden ring round each
        _wm = _wm * (0.35 + 0.65 * smoothstep(-0.25, 0.3, fbm(11, 3, seed=_wsd)))                  # windpump's stock tank
    W[L["path"]] += _wm * _ww
    for k_ in ("grass", "meadow", "field", "forest"):                             # (the turf itself is worn away there, or
        W[L[k_]] *= 1 - 0.9 * np.clip(_wm, 0, 1)                                  # the meadow outweighs the bare ground)
_lca = math.radians(math.degrees(math.atan2(ROADS[WR0 + 3]["pts"][-2][0] - P["linecamp"][0], ROADS[WR0 + 3]["pts"][-2][1] - P["linecamp"][1])))
_lcx = P["linecamp"][0] + 13 * math.cos(_lca) - 11 * math.sin(_lca)               # the Line Camp's corral (B1018): trodden to bare
_lcz = P["linecamp"][1] - 13 * math.sin(_lca) - 11 * math.cos(_lca)               # dirt by the horses kept in it
_lcm = 1 - smoothstep(6.5, 10.5, np.hypot(X - _lcx, Z - _lcz))
W[L["path"]] += _lcm * 3.0
def _lcl(lx_, lz_):                                                            # a point in the Line Camp's own frame
    return (P["linecamp"][0] + lx_ * math.cos(_lca) + lz_ * math.sin(_lca), P["linecamp"][1] - lx_ * math.sin(_lca) + lz_ * math.cos(_lca))
for (ax_, az_), (bx_, bz_) in ((_lcl(-6, 11), _lcl(-2, 13)), (_lcl(-6, 11), _lcl(8, -3.5)), (_lcl(-6, 4), _lcl(-16, -20)),
                               (_lcl(-6, 11), _lcl(-15, -4)), (_lcl(-6, 11), _lcl(4, 9))):    # footpaths worn from the cabin door
    _px, _pz = bx_ - ax_, bz_ - az_                                               # to the fire, the corral gate, the outhouse,
    _pt = np.clip(((X - ax_) * _px + (Z - az_) * _pz) / (_px * _px + _pz * _pz), 0, 1)   # the woodpile and the hitch rail
    _lcm = np.maximum(_lcm, 1 - smoothstep(0.5, 1.4, np.hypot(X - ax_ - _pt * _px, Z - az_ - _pt * _pz)))
    W[L["path"]] += (1 - smoothstep(0.5, 1.4, np.hypot(X - ax_ - _pt * _px, Z - az_ - _pt * _pz))) * 3.0
for k_ in ("grass", "meadow", "field", "forest"):
    W[L[k_]] *= 1 - 0.9 * _lcm
_bf2 = (1 - smoothstep(48, 105, _bluff_d)) * smoothstep(-0.2, 0.25, fbm(38, 3, seed=2116))
_bf2 = np.maximum(_bf2, (1 - smoothstep(52, 74, _bluff_d)) * (0.75 + 0.25 * smoothstep(-0.3, 0.3, fbm(9, 2, seed=2118))))   # unbroken next to the scree
_bf2 = _bf2 * smoothstep(-0.35, -0.1, fbm(260, 2, seed=84))                       # (only where the line stands)
for k_ in ("grass", "meadow", "field", "forest"):                             # Red Bluffs (B1016): dry red earth and bare
    W[L[k_]] *= 1 - 0.9 * _bf2                                                    # dirt fading out into the grass beyond the scree
W[L["redrock"]] += _bf2 * 2.4
W[L["path"]] += _bf2 * 0.9 * smoothstep(-0.1, 0.4, fbm(17, 2, seed=2117))
d_city = np.hypot(X - P["city"][0], Z - P["city"][1])
city_ground = 1 - smoothstep(-8, 22, city_sd)                  # bare ground under the city's street plates
for ci_, cj_ in CITY_LAWNS:                                     # parks are lawn (B674)
    bx_, bz_ = city_block_xz(ci_, cj_)
    j0_, j1_ = int((bx_ - 40 + HALF) / D), int((bx_ + 40 + HALF) / D) + 1
    i0_, i1_ = int((bz_ - 40 + HALF) / D), int((bz_ + 40 + HALF) / D) + 1
    city_ground[i0_:i1_, j0_:j1_] = 0.0
W[L["path"]] += city_ground * 9.0
for k_ in ("grass", "meadow", "forest", "field"):
    W[L[k_]] *= 1 - city_ground
for name, c, r, fall in pads:
    if name in ("town", "city", "mercity") or name.startswith("cave"):
        continue
    d = np.hypot(X - c[0], Z - c[1])
    if name == "village_desert":                                       # a sand square, not a lawn
        yard_ = 1 - smoothstep(r * 1.2, r * 2.2, d)
        W[L["sand"]] += yard_ * 6.0
        for k_ in ("grass", "meadow", "field", "forest"):
            W[L[k_]] *= 1 - yard_
        # its streets (B1479): packed dirt along the main street and the cross street
        _au, _av = desert_axes()
        _u = (X - c[0]) * _au[0] + (Z - c[1]) * _au[1]
        _v = (X - c[0]) * _av[0] + (Z - c[1]) * _av[1]
        _st = np.maximum((1 - smoothstep(3.2, 5.0, np.abs(_v))) * (1 - smoothstep(DV_MAIN[1], DV_MAIN[1] + 4, _u)) * (1 - smoothstep(-DV_MAIN[0], -DV_MAIN[0] + 4, -_u)),
                         (1 - smoothstep(2.4, 4.0, np.abs(_u))) * (1 - smoothstep(DV_CROSS, DV_CROSS + 4, np.abs(_v))))
        W[L["path"]] += _st * 9.0
        W[L["sand"]] *= 1 - _st * 0.85
        continue
    if name in ("mission", "linecamp"):                                # worn bare yards (B1014, B1018), not mown lawns
        continue
    if name in ("village_winter", "igloos"):                           # snow lies here: green under it read as turquoise ice (B2092)
        continue
    W[L["meadow"]] += (1 - smoothstep(r * 0.6, r, d)) * 1.2           # mown yards
# Town street grid (B520), used by the ground paint here and the buildings further down.
MAIN_Z, SHOP_SET, LANE = 12.5, 6.5, 47.0              # shop centers 12.5 m off Main Street's center line
TOWN_STREETS = [((-68, 0), (68, 0), 6.0), ((0, -68), (0, 68), 5.0),                  # (from, to, half width incl. walks)
                ((-LANE, -LANE), (-LANE, LANE), 3.0), ((LANE, -LANE), (LANE, LANE), 3.0),
                ((-LANE, -LANE), (LANE, -LANE), 3.0), ((-LANE, LANE), (LANE, LANE), 3.0)]
SHOP_LOTS = {"Gary's Tack Shop": (-25, 1), "Frank's Garden Center": (-36, 1), "Ray's Clothing": (25, 1),
             "Rosa's Horse Sales": (58.5, 1), "Mary's Treats": (-25, -1), "Mark's Equipment": (25, -1),
             "Juan's Breeding Barn": (56.5, -1)}
HOME_LOTS = ([(36, 1, 180.0), (-36, -1, 0.0), (36, -1, 0.0), (-56, 1, 180.0), (-56, -1, 0.0)] +       # on Main Street
             [(sx_ * 12.0, sz_ * zz_, -90.0 * sx_, "x") for sx_ in (-1, 1) for sz_ in (-1, 1) for zz_ in (25.0, 36.0)] +
             [(sx_ * xx_, sz_ * 37.5, 0.0 if sz_ > 0 else 180.0, "z") for sx_ in (-1, 1) for sz_ in (-1, 1) for xx_ in (25.0, 36.0)])
def town_footprints():
    """(local x, local z, half width, half depth) of every town building, axis-aligned (all face along the grid)."""
    out = [(0.0, 0.0, 0.0, 0.0)][:0]
    for name, (lx, side) in SHOP_LOTS.items():
        out.append((lx, side * MAIN_Z, 8.5 if name.startswith("Rosa") else 6.5 if name.startswith("Juan") else 5.0, 5.5))
    for lot in HOME_LOTS:
        lx, lz = (lot[0], lot[1] * MAIN_Z) if len(lot) == 3 else (lot[0], lot[1])
        out.append((lx, lz, 5.5, 5.0) if len(lot) == 4 and lot[3] == "x" else (lx, lz, 5.0, 5.5))
    out.append((11.0, 11.0, 3.5, 3.5))                # clock tower
    return out

d_town = np.hypot(X - P["town"][0], Z - P["town"][1])
lx_, lz_ = X - P["town"][0], Z - P["town"][1]
inside = 1 - smoothstep(64, 70, np.maximum(np.abs(lx_), np.abs(lz_)))          # the town grid is square
streets = 1 - smoothstep(17.5, 19.5, d_town)                                                     # the square
for (ax_, az_), (bx_, bz_), hw_ in TOWN_STREETS:                                                 # streets and lanes
    if az_ == bz_:
        d_ = np.where((lx_ > ax_) & (lx_ < bx_), np.abs(lz_ - az_), 99.0)
    else:
        d_ = np.where((lz_ > az_) & (lz_ < bz_), np.abs(lx_ - ax_), 99.0)
    pad_ = 2.6 if hw_ >= 5.0 else 0.0                # paved streets: bare out past the walks (grass cells are 2.3 m)
    streets = np.maximum(streets, 1 - smoothstep(hw_ + pad_ - 0.6, hw_ + pad_ + 0.6, d_))
W[L["path"]] += streets * 6.0
for fx_, fz_, hw_, hd_ in town_footprints():                         # bare earth under the buildings (no grass indoors)
    W[L["path"]] += ((1 - smoothstep(hw_ + 0.5, hw_ + 2.0, np.abs(lx_ - fx_))) *
                     (1 - smoothstep(hd_ + 0.5, hd_ + 2.0, np.abs(lz_ - fz_)))) * 12.0
W[L["meadow"]] += inside * 1.5                                                                   # mown yards and gardens
W[L["grass"]] *= 1 - inside * 0.5
# Small towns (B1669): packed earth along the main and side streets, a walk to each front door, the common's cobbles or
# bare dirt, and none of the grass indoors. The streets' edges wander so they read as trodden ground, not a painted line.
for key_ in TOWN_PLAN:
    V = P[key_]
    tx_, tz_ = X - V[0], Z - V[1]
    near_ = (np.abs(tx_) < 115) & (np.abs(tz_) < 115)
    _au, _av = town_axes(key_)
    _u, _v = tx_ * _au[0] + tz_ * _au[1], tx_ * _av[0] + tz_ * _av[1]
    centre_, kind_ = TOWN_CENTRE[key_], TOWN_PLAN[key_][3]
    paved_ = centre_ == "square"
    hw_ = 6.2 if paved_ else 3.4
    wob_ = 0.0 if paved_ else 0.35 * np.sin(_u * 0.31 + 1.3) + 0.25 * np.sin(_u * 0.83 + _v * 0.2)
    u1_ = {"end": 43.0, "sea": GULL_SHORE - 4, "": 50.0 if key_ == "town_rail" else 44.0, "side": 44.0}[kind_]
    bare_ = (1 - smoothstep(hw_, hw_ + 1.4, np.abs(_v) + wob_)) * smoothstep(-66, -58, _u) * (1 - smoothstep(u1_, u1_ + 4, _u))
    if kind_ == "side":
        bare_ = np.maximum(bare_, (1 - smoothstep(hw_ - (0.0 if paved_ else 0.5), hw_ + 0.9, np.abs(_u - TOWN_SIDE_U) + wob_)) * (_v < 0) * (1 - smoothstep(41.0, 45.0, -_v)))
    rc_ = np.hypot(_u, _v - TOWN_COMMON)
    if centre_ in ("square", "crossroads", "winter"):                          # cobbles (14.7 m) or bare dirt
        bare_ = np.maximum(bare_, 1 - smoothstep(16.0 if paved_ else 12.0, 17.4 if paved_ else 14.0, rc_))
    bare_ = np.maximum(bare_, (1 - smoothstep(1.2, 2.0, np.abs(_u))) * (_v > 0) * (1 - smoothstep(9.0, 10.0, _v)))      # the way into the common
    homes_, shops_ = street_lots(key_)
    for lu_, lv_, fu_, fv_ in homes_ + shops_:                                 # under each building, and its front walk
        bare_ = np.maximum(bare_, 1 - smoothstep(7.5, 9.0, np.hypot(_u - lu_, _v - lv_)) * 1.0)
        al_ = (_u - lu_) * fu_ + (_v - lv_) * fv_
        ac_ = np.abs((_u - lu_) * fv_ - (_v - lv_) * fu_)
        bare_ = np.maximum(bare_, (1 - smoothstep(0.7, 1.3, ac_)) * (al_ > 4) * (1 - smoothstep(9.5, 10.5, al_)) * 0.8)
    bare_ = bare_ * near_
    W[L["path"]] += bare_ * 12.0
    for k2_ in ("grass", "meadow", "forest", "snow") if key_ == "village_winter" else ("grass", "meadow", "forest"):
        W[L[k2_]] *= 1 - (0.7 if k2_ == "snow" else 0.95) * bare_
# Blackberry Homestead's kitchen garden (B1675): bare trodden earth inside the fence, and a walk from its gate to the house.
GARDEN_BB = (-24.4, -9.0, -9.4, 4.6, -4.5)                                    # fence: x from, x to, z from, z to, gate z; from the house
_bx, _bz = X - P["blackberry"][0], Z - P["blackberry"][1]
bare_ = np.where((_bx > GARDEN_BB[0]) & (_bx < GARDEN_BB[1]) & (_bz > GARDEN_BB[2]) & (_bz < GARDEN_BB[3]), 1.0, 0.0)
bare_ = np.maximum(bare_, np.where((_bx > GARDEN_BB[1] - 1) & (_bx < -4) & (np.abs(_bz - GARDEN_BB[4]) < 1.3), 0.9, 0.0))
W[L["path"]] += bare_ * 12.0
for k2_ in ("grass", "meadow", "forest"):
    W[L[k2_]] *= 1 - 0.95 * bare_
# A worn way off the prairie road, over the Old Stone Bridge and back to the road on the far bank (B1683).
if STONE_BRIDGE is not None:
    _ba = math.radians(STONE_BRIDGE[2])
    _bx, _bz = X - STONE_BRIDGE[0], Z - STONE_BRIDGE[1]
    _bl = _bx * math.sin(_ba) + _bz * math.cos(_ba)                                 # along the bridge
    _bo = _bx * math.cos(_ba) - _bz * math.sin(_ba)                                 # across it
    _rsd = 1.0 if (_sbc[0] - STONE_BRIDGE[0]) * math.cos(_ba) - (_sbc[1] - STONE_BRIDGE[1]) * math.sin(_ba) > 0 else -1.0    # the road's side
    bare_ = (1 - smoothstep(1.1, 2.0, np.abs(_bo))) * (np.abs(_bl) > 5.5) * (np.abs(_bl) < 13)
    _bt = np.maximum(np.abs(_bl) - 13, 0)                                             # then it bends over to the road
    bare_ = np.maximum(bare_, (1 - smoothstep(1.1, 2.0, np.abs(_bo - _rsd * _bt * 1.1))) * (np.abs(_bl) >= 13) * (np.abs(_bl) < 28) * (road_d > 1.5))
    W[L["path"]] += bare_ * 7.0
    for k2_ in ("grass", "meadow", "forest"):
        W[L[k2_]] *= 1 - 0.85 * bare_
# Show grounds: sand arenas; racetrack: a dirt oval with a grass infield.
def rect(c, hx, hz, soft=1.5):
    return (1 - smoothstep(hx - soft, hx + soft, np.abs(X - c[0]))) * (1 - smoothstep(hz - soft, hz + soft, np.abs(Z - c[1])))
ARENAS = {"dressage": (11.5, 31.5), "jump": (22, 37), "barrel": (19, 26)}
for k, (hx, hz) in ARENAS.items():
    W[L["sand"]] += rect(P[k], hx, hz) * 12.0
rx_, rz_ = P["racetrackR"]
el = np.hypot((X - P["racetrack"][0]) / rx_, (Z - P["racetrack"][1]) / rz_)
track_band = 1 - smoothstep(5.0, 6.5, np.abs(el - 1) * (rx_ + rz_) / 2)
W[L["path"]] += track_band * 10.0
# The Beach place: sand from the water to behind the dunes, no turf, and the lane fades out on the sand (B342).
beach_sand = beach_zone * (1 - smoothstep(120, 160, sd + 18 * fbm(60, 2, seed=62)))
W[L["beach"]] += beach_sand * 9.0
for k_ in ("grass", "meadow", "forest", "field"):
    W[L[k_]] *= 1 - 0.97 * beach_sand
W[L["path"]] *= 1 - 0.85 * beach_sand
# Sea bed: sand, never turf (the mer-city floor and the shallows showed grass through the water).
on_land = smoothstep(-8, -1, sd)
for k_ in ("grass", "meadow", "forest", "field"):
    W[L[k_]] *= on_land
W[L["beach"]] += (1 - on_land) * 3.0
W /= W.sum(axis=0, keepdims=True)

# ------------------------------------------------------------------ trees
PROTOS = ["TreeA", "TreeB", "TreeC", "TreeFarA", "TreeFarB", "PineA", "PineB", "AutumnA"]
PI = {k: i for i, k in enumerate(PROTOS)}
clear = np.ones((N, N), np.float32)
clear *= smoothstep(6, 14, road_d) * smoothstep(10, 19, drive_d)
for name, c, r, fall in pads:
    d = pad_dist(name, c)
    clear *= smoothstep(r, r + 15, d)
clear *= smoothstep(45, 95, sd) * (1 - desert) * (fields < 0.05)       # woods stop short of the sand (B342)
clear *= 1 - beach_zone * (1 - smoothstep(150, 200, sd))
clear *= (1 - 0.92 * _mw) * smoothstep(4.0, 14.0, _rdist - _w) * (lake_e > 1.2) * (~quarry_cut) * (oasis_e > 1.3) * (falls_e > 1.4) * (ice_e > 1.15) * (1 - 0.8 * badland) * smoothstep(4.0, 16.0, _cdist - _cw) * smoothstep(1.4, 2.6, _wet_e)                    # open marsh; no trees in the river
clear *= np.maximum(np.abs(X) > 330, np.abs(Z) > 330)            # the ranch places its own trees
# Ridge Vineyard (B1021): 14 rows of vines 3 m apart and 100 m long on the east slope; no trees among them.
VINE_ROWS, VINE_DX, VINE_SEGS = 14, 3.0, 5
_vy = P["vineyard"]
_vin = ((1 - smoothstep(VINE_ROWS * VINE_DX / 2 + 2, VINE_ROWS * VINE_DX / 2 + 8, np.abs(X - _vy[0])))
        * (1 - smoothstep(VINE_SEGS * 10 + 2, VINE_SEGS * 10 + 8, np.abs(Z - _vy[1])))).astype(np.float32)
clear *= 1 - _vin
for name, c, r, fall in RIDGE_PADS:                                                 # no trees in the yards
    clear *= smoothstep(r, r + 15, np.hypot(X - c[0], Z - c[1]))
# Bare floors under the chapel and the winery, so no grass grows through them (grass grows only where the ground
# is green; both buildings face west, yaw -90).
for c_, hx_, hz_ in ((P["chapel"], 10.5, 5.2), (P["winery"], 9.6, 6.8), ((3398, 309.4), 6.2, 6.2), ((3396, 356), 7.6, 5.0),
                     ((3426, 358), 9.6, 3.6), ((3422.8, 300), 5.0, 6.6), ((3394.6, 384), 6.4, 6.2)):
    _fl = ((np.abs(X - c_[0]) < hx_) & (np.abs(Z - c_[1]) < hz_)).astype(np.float32)
    W[L["path"]] += _fl * 8.0
groves = np.clip((fbm(240, 3, seed=40) + 0.12) * 3.4, 0, 1)         # woods between farms, not wall to wall
dens_broad = np.clip(forest * 1.0 + groves * 0.55 * (1 - dark), 0, 1) * (1 - tundra * 0.9)
dens_broad *= 1 - 0.88 * canyon
dens_pine = np.clip(dark * 1.25 + north * 0.85 * smoothstep(250, 180, h) + tundra * 0.12 * smoothstep(200, 120, h)
                    + pines * 1.15 + passm * 0.7 * smoothstep(150, 95, h), 0, 1.25) * (1 - 0.9 * canyon)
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
            # B676: the Dark Forest is old growth, with taller, heavier trees than any other wood
            s = tr.uniform(1.15, 1.95) if dark[ii[k], jj[k]] > 0.5 else tr.uniform(0.6, 1.5) * 0.95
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
            if road_d[i_, j_] < 8 or sd[i_, j_] < 20 or pad_clear[i_, j_] < 0.5:
                continue
            proto = [PI["TreeFarA"], PI["TreeFarB"], PI["TreeC"], PI["AutumnA"]][hr.integers(0, 4)]
            trees.append((wx, wz, proto, hr.uniform(0.75, 1.15), hr.uniform(0, 360)))
# Shade trees in the town's back yards and the corners of its blocks (B520), clear of buildings, streets and the square.
yt = np.random.default_rng(43)
_foot = town_footprints()
_town_trees = 0
for _lx in np.arange(-62, 63, 6.5):
    for _lz in np.arange(-62, 63, 6.5):
        tx_, tz_ = _lx + yt.uniform(-1.8, 1.8), _lz + yt.uniform(-1.8, 1.8)
        if math.hypot(tx_, tz_) < 24 or yt.uniform() > 0.42:
            continue
        if any(abs(tx_ - fx_) < hw_ + 3.5 and abs(tz_ - fz_) < hd_ + 3.5 for fx_, fz_, hw_, hd_ in _foot):
            continue
        if any((abs(tz_ - az_) < hw_ + 3.0 and ax_ - 3 < tx_ < bx_ + 3) if az_ == bz_ else
               (abs(tx_ - ax_) < hw_ + 3.0 and az_ - 3 < tz_ < bz_ + 3) for (ax_, az_), (bx_, bz_), hw_ in TOWN_STREETS):
            continue
        trees.append((P["town"][0] + tx_, P["town"][1] + tz_, [PI["TreeA"], PI["TreeB"], PI["TreeC"]][int(yt.integers(0, 3))],
                      yt.uniform(0.7, 0.95), yt.uniform(0, 360)))
        _town_trees += 1
print("town yard trees", _town_trees)
# Street trees in iron grates (B520 follow-up): along the town's cross street, and in front of each city store.
TOWN_STREET_TREES = [(sx_ * 4.3, sz_ * zz_) for sx_ in (-1, 1) for sz_ in (-1, 1) for zz_ in (30.5, 42.0)]
_cc, _cell = P["city"], 74.0
CITY_ZS = _cc[1] - 1.5 * _cell
CITY_SLOTS = [_cc[0] + bi_ * _cell + o_ for bi_ in (-2, -1) for o_ in (-19.5, -6.5, 6.5, 19.5)]
# B1090 (user: "businesses in the city should be more substantial than those in town"): Main Street's stores are
# city buildings sized to their trade (Tools/world/build_city_shops.py, widths in shop_rooms.json), standing wall to
# wall along each block's 60 m paving: (side, block, stores west to east). A block with frontage to spare keeps it as
# a lane at the side-street corner.
CITY_STORES = [(1, -2, [("Shop_Owen", "Owen's Tack"), ("Shop_Ida", "Ida's Horse Feed"), ("Shop_Finn", "Finn's Farrier")]),
               (1, -1, [("Shop_Nora", "Nora's Clothing"), ("Shop_Gwen", "Gwen's Gifts"), ("Shop_Jade", "Jade's Jewelers"),
                        ("Shop_Ben", "Ben's Books")]),
               (-1, -2, [("Shop_Vera", "Vera's Vet Clinic"), ("Shop_Gus", "Gus's Grocery")]),
               (-1, -1, [("Shop_Bea", "Bea's Bakery"), ("Shop_Cal", "Cal's Café"), ("Shop_Leo", "Leo's Diner")])]
try:
    with open(os.path.join(OUT, "shop_rooms.json")) as f_:
        _room_w = {r_["m"]: float(r_["w"]) for r_ in json.load(f_).get("shops", [])}
except (OSError, ValueError, KeyError):
    _room_w = {}
CITY_STORE_X = {}                                   # model -> (store center x, side)
for side_, bi_, row_ in CITY_STORES:
    ws_ = [_room_w.get(m_, 13.0) for m_, _n in row_]
    bc_ = _cc[0] + bi_ * _cell
    x_ = bc_ - 27.2 if bi_ == -2 else bc_ + 27.2 - sum(ws_)      # the spare frontage goes to the side-street corner
    for (m_, _n), w_ in zip(row_, ws_):
        CITY_STORE_X[m_] = (x_ + w_ / 2, side_)
        x_ += w_


def clear_of_doors(x, side, gap=1.8):
    """Slide a Main Street sidewalk or curb piece along the street so it stands clear of every store door."""
    for m_, (dx_, s_) in CITY_STORE_X.items():
        if s_ == side and abs(x - dx_) < gap:
            return dx_ + (gap if x >= dx_ else -gap)
    return x


CITY_STREET_TREES = [(clear_of_doors(x_ + 4.0, side_, 2.2), CITY_ZS + side_ * 7.9) for x_ in CITY_SLOTS for side_ in (-1, 1)]
for tx_, tz_ in TOWN_STREET_TREES:
    trees.append((P["town"][0] + tx_, P["town"][1] + tz_, PI["TreeB"], 0.62, yt.uniform(0, 360)))
for tx_, tz_ in CITY_STREET_TREES:
    trees.append((tx_, tz_, PI["TreeA"], 0.55, yt.uniform(0, 360)))
CANAL_TREE_X = [-6.0, 8.0, 19.0]                                              # places on the quays, clear of the other trees there
for ci_, cj_ in CITY_LAWNS:                                                   # park trees (B674)
    bx_, bz_ = city_block_xz(ci_, cj_)
    for k_ in range(9 if (ci_, cj_) in CENTRAL_PARK else 6):
        tx_, tz_ = bx_ + float(rng_pk.uniform(-26, 26)), bz_ + float(rng_pk.uniform(-26, 26))
        if (ci_, cj_) in CENTRAL_PARK and min(abs(tx_ - (P["city"][0] + 3.5 * CITY_CELL)), abs(tz_ - (P["city"][1] + 3.5 * CITY_CELL))) < 6:
            continue                                                          # the park's cross paths stay open
        if (ci_, cj_) in CANAL_BLOCKS and abs(tz_ - bz_) < 16.5:             # not in the canal, on its steps or in the planters (B1530)
            tx_, tz_ = bx_ + CANAL_TREE_X.pop(0), bz_ + math.copysign(23.5, tz_ - bz_)
        trees.append((tx_, tz_, [PI["TreeA"], PI["TreeB"], PI["TreeC"]][int(rng_pk.integers(0, 3))], float(rng_pk.uniform(0.6, 0.95)), float(rng_pk.uniform(0, 360))))
# Small towns (B1669): shade trees behind and between the lots, clear of the streets, the houses and the common.
yt.uniform(size=5 * 156 + 5)                    # (as many dice as the old rings of trees took, so the orchard stays put)
ytt_ = np.random.default_rng(1669)
for key_, *_rest in TOWNS:
    if TOWN_CENTRE[key_] == "green":                                         # one big old shade tree on the green
        trees.append((*town_xz(key_, 0.0, TOWN_COMMON), PI["TreeA"], 1.35, ytt_.uniform(0, 360)))
    elif TOWN_CENTRE[key_] == "garden":                                      # a young tree in the middle of the beds
        trees.append((*town_xz(key_, 0.0, TOWN_COMMON), PI["TreeB"], 0.6, ytt_.uniform(0, 360)))
    homes_, shops_ = street_lots(key_)
    kind_, set_ = TOWN_PLAN[key_][3], []
    for _t in range(400):
        if len(set_) >= 15:
            break
        tu_, tv_ = ytt_.uniform(-54, 54), ytt_.uniform(-46, 48)
        if math.hypot(tu_, tv_) > 58 or abs(tv_) < 9.0 or math.hypot(tu_, tv_ - TOWN_COMMON) < 18.5:
            continue
        if (kind_ == "side" and abs(tu_ - TOWN_SIDE_U) < 9 and tv_ < 0) or (key_ == "town_rail" and tu_ > 44) or (kind_ == "sea" and tu_ > 46):
            continue
        # clear of each lot: the building, its porch and its fenced back yard
        if any(abs((tu_ - u_) * fv_ - (tv_ - v_) * fu_) < 8.6 and -18.0 < (tu_ - u_) * fu_ + (tv_ - v_) * fv_ < 9.0 for u_, v_, fu_, fv_ in homes_ + shops_):
            continue
        if any(math.hypot(tu_ - a_, tv_ - b_) < 8.0 for a_, b_ in set_):
            continue
        set_.append((tu_, tv_))
        trees.append((*town_xz(key_, tu_, tv_), [PI["TreeA"], PI["TreeB"], PI["TreeC"]][int(ytt_.integers(0, 3))], ytt_.uniform(0.7, 0.95), ytt_.uniform(0, 360)))
    print("small town trees", key_, len(set_))
# The orchard on the east road (B678): rows of small fruit trees on the hillside below the road.
_oc = P["orchard"]
_on = 0
for a_ in range(-7, 8):
    for b_ in range(-5, 6):
        tx_, tz_ = _oc[0] + a_ * 7.5 + yt.uniform(-0.5, 0.5), _oc[1] + b_ * 7.0 + yt.uniform(-0.5, 0.5)
        i_, j_ = int((tz_ + HALF) / D), int((tx_ + HALF) / D)
        if road_d[i_, j_] < 9 or slope[i_, j_] > 16:
            continue
        trees.append((tx_, tz_, PI["TreeB"], yt.uniform(0.42, 0.55), yt.uniform(0, 360)))
        _on += 1
print("orchard trees", _on)
# Shade trees on the east ridge (B1020): an old oak by the churchyard gate, two at the winery, a few along the vines.
for tx_, tz_, pk_, ts_ in ((P["chapel"][0] - 6, P["chapel"][1] + 34, "TreeA", 1.45), (P["chapel"][0] + 24, P["chapel"][1] + 30, "TreeC", 1.1),
                           (3383, 398, "TreeB", 1.2), (3409, 294, "TreeA", 1.05),              # by the vintner's house and the bunkhouse
                           (3447, 378, "TreeC", 1.0), (P["vineyard"][0] + 30, P["vineyard"][1] - 60, "TreeB", 0.95)):
    trees.append((tx_, tz_, PI[pk_], ts_, yt.uniform(0, 360)))
# Cottonwood Spring and the Red Bluffs stand in open range (B1017, B1016): clear the forest round the spring
# (its own cottonwoods are added just below) and off the bluffs and their foot, so both read from the trail.
trees = [t_ for t_ in trees if math.hypot(t_[0] - P["cottonwood"][0], t_[1] - P["cottonwood"][1]) > 80
         and math.hypot(t_[0] - P["bluffs"][0], t_[1] - P["bluffs"][1]) > 150
         and bluff[int((t_[1] + HALF) / D), int((t_[0] + HALF) / D)] < 0.05]
_rcw = np.random.default_rng(1017)                    # Cottonwood Spring (B1017): big shade trees round the pond
for k_ in range(7):
    th_ = 2 * math.pi * k_ / 7 + float(_rcw.uniform(-0.3, 0.3))
    trees.append((P["cottonwood"][0] + math.cos(th_) * 24 * float(_rcw.uniform(1.5, 2.0)), P["cottonwood"][1] + math.sin(th_) * 16 * float(_rcw.uniform(1.7, 2.3)),
                  PI["TreeA"], float(_rcw.uniform(1.15, 1.5)), float(_rcw.uniform(0, 360))))
_r85 = np.random.default_rng(8517)                    # shade at the Line Camp (B1018) and two cottonwoods right at the
for lx_, lz_ in ((-26, -20), (-10, -30), (8, -28), (30, -24), (32, 2), (-30, 6)):            # spring's edge (B1017)
    lx_, lz_ = lx_ + float(_r85.uniform(-2, 2)), lz_ + float(_r85.uniform(-2, 2))
    trees.append((P["linecamp"][0] + lx_ * math.cos(_lca) + lz_ * math.sin(_lca), P["linecamp"][1] - lx_ * math.sin(_lca) + lz_ * math.cos(_lca),
                  PI["TreeA"], float(_r85.uniform(1.0, 1.4)), float(_r85.uniform(0, 360))))
for th_ in (2.2, 4.0):
    trees.append((P["cottonwood"][0] + math.cos(th_) * 24 * 1.22, P["cottonwood"][1] + math.sin(th_) * 16 * 1.3,
                  PI["TreeA"], float(_r85.uniform(1.2, 1.5)), float(_r85.uniform(0, 360))))
trees = [t_ for t_ in trees if math.hypot(t_[0] - P["heron"][0], t_[1] - P["heron"][1]) > 320
         or marsh[int((t_[1] + HALF) / D), int((t_[0] + HALF) / D)] < 0.15]       # Heron Marsh stays open (B1013)
for u_, v_, ts_ in ((-14, 14, 1.4), (12, 16, 1.25), (4, -22, 1.3)):           # Picnic Meadow's shade trees (B1119)
    trees.append((P["picnic"][0] + u_, P["picnic"][1] + v_, PI["TreeA"], ts_, yt.uniform(0, 360)))
trees = [t_ for t_ in trees if math.hypot(t_[0] - P["wildflats"][0], t_[1] - P["wildflats"][1]) > 400          # open range (B1113)
         and not (abs(t_[0] - P["sunflowers"][0]) < 170 and abs(t_[1] - P["sunflowers"][1]) < 100)        # the field (B1116)
         and math.hypot(t_[0] - P["huntclub"][0], t_[1] - P["huntclub"][1]) > 150                         # the polo field (B1118)
         and math.hypot(t_[0] - P["hawkridge"][0], t_[1] - P["hawkridge"][1]) > 45]                       # a clearing round the tower (B1119)
trees = np.array(trees, np.float32)
print("trees", len(trees), {p: int((trees[:, 2] == i).sum()) for i, p in enumerate(PROTOS)})

# Central Park bandshell (LmBandshell, placed below at the park center + 52 m, facing south): bare trodden ground
# under its footprint (18 x 28 m), so the lawn grass doesn't poke up through its low front steps.
_bs = (P["city"][0] + 3.5 * CITY_CELL, P["city"][1] + 3.5 * CITY_CELL + 52.0)
_bsm = (1 - smoothstep(9.0, 10.5, np.abs(X - _bs[0]))) * (1 - smoothstep(0.0, 1.5, np.maximum(_bs[1] - 12.0 - Z, Z - _bs[1] - 16.5)))
for k_ in range(len(LAYERS)):
    W[k_] *= 1 - 0.97 * _bsm
W[L["path"]] += _bsm * 3.0

# The canal's bed (B1061): the ground under it drops below the canal floor so the walls, the water and the floor of
# the canal pieces show; the walls hide the step.
_cxz = (int((P["city"][1] + HALF) / D), int((P["city"][0] + HALF) / D))
_canal_m = (np.abs(Z - CANAL_Z) < 12.3) & (X > CANAL_X[0] + 0.6) & (X < CANAL_X[1] - 0.6)
h[_canal_m] = float(h[_cxz]) - 3.45
print("canal bed samples", int(_canal_m.sum()))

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

# ------------------------------------------------------------------ props: town, farms, venues, signposts
# Placements for WorldBuilder (Assets/World/Data/props.json). Unity coords; yaw r in degrees turns the model's +Z
# (its front) toward (sin r, cos r). Models come from Tools/world/build_town_art.py; "ranch:" models are the
# ranch's generated prefabs. col: 0 none, 1 box collider per mesh, 2 mesh collider.
def ground(x, z):
    fi, fj = (z + HALF) / D, (x + HALF) / D
    i, j = int(np.clip(fi, 0, N - 2)), int(np.clip(fj, 0, N - 2))
    a, b = fi - i, fj - j
    return float(h[i, j] * (1 - a) * (1 - b) + h[i, j + 1] * (1 - a) * b + h[i + 1, j] * a * (1 - b) + h[i + 1, j + 1] * a * b)

props, sign_texts = [], []
_beds = [0]
def put(m, x, z, r=0.0, s=1.0, col=1, dy=0.0, cell=-1, y=None):
    if m == "GardenBed":                        # three plantings in turn (B1675): tomatoes and peppers, beans and roots, greens and strawberries
        m = ("GardenBed", "GardenBedRoots", "GardenBedGreens")[_beds[0] % 3]
        _beds[0] += 1
    sc = [s, s, s] if not isinstance(s, (list, tuple)) else list(s)
    props.append({"m": m, "x": round(x, 3), "y": round((ground(x, z) if y is None else y) + dy, 3), "z": round(z, 3),
                  "r": round(r % 360, 2), "s": [round(v, 4) for v in sc], "col": col, "c": cell})

def cell(text):
    if text not in sign_texts:
        sign_texts.append(text)
    return sign_texts.index(text)

# Where each shop's keeper stands (shop interiors thread, B603): shop_rooms.json gives a spot per model in Unity
# local x, z; shops it doesn't list keep (0, -3.45), just behind the counter.
try:
    with open(os.path.join(OUT, "shop_rooms.json")) as f_:
        SHOP_KEEP = {r_["m"]: tuple(r_["keeper"]) for r_ in json.load(f_).get("shops", []) if "keeper" in r_}
except (OSError, ValueError, KeyError):
    SHOP_KEEP = {}


def keeper_spot(model):
    return SHOP_KEEP.get(model, (0.0, -3.45))


def local(c, yaw, lx, lz):
    """Point at (lx, lz) in a frame at c whose +Z faces yaw."""
    a = math.radians(yaw)
    return c[0] + lx * math.cos(a) + lz * math.sin(a), c[1] - lx * math.sin(a) + lz * math.cos(a)

MI = 1609.344
def miles(a, b):
    d = math.hypot(b[0] - a[0], b[1] - a[1]) * 1.12 / MI          # roads wind a little
    return "%.1f mi" % max(0.1, round(d, 1))

def signpost(x, z, boards):
    """boards: [(name, (dest x, z), (aim x, z) or None)] -- each arrow points at aim (the road's next bend)."""
    put("Signpost", x, z, r=0, s=[1.5, 1.42, 1.5], col=1)
    for k, (name, dest, aim) in enumerate(boards):
        ax, az = aim if aim else dest
        yaw = yaw_to(ax - x, az - z) - 90.0       # board's arrow tip is its local +X
        put("SignBoard", x, z, r=yaw, s=2.0, col=0, dy=3.35 - 0.62 * k,       # big boards (B291)
             cell=cell(name + "|" + miles((x, z), dest)))

# --- town: (optional stone wall ring with 4 gates and towers,) plaza with fountain, clock tower, shops and homes
C = P["town"]
RW, SIDES = P["townR"] - 2.0, 32
seg = 2 * RW * math.sin(math.pi / SIDES)
base_y = ground(*C)
# User, Dec 19: "Remove the walls surrounding town" (B196). The town is open; its streets run straight out to the roads.
TOWN_WALLS = False
if TOWN_WALLS:
    for k in range(SIDES):
        th = 2 * math.pi * k / SIDES
        cx, cz = C[0] + RW * math.cos(th), C[1] + RW * math.sin(th)
        tang = (-math.sin(th), math.cos(th))
        yaw = yaw_to(*tang)
        if k % 8 == 0:                                   # gate side: arch in the middle, short walls each side
            # Sunk so the gate's stone sill is under the street; col 4 = side piers only, the archway stays open (B157).
            put("FortGate", cx, cz, r=yaw, s=[1.0, 0.92, 1.0], col=4, y=base_y - 0.7)
            for sgn in (-1, 1):
                fl = (seg - 7.41) / 2
                off = (7.41 + fl) / 2 * sgn
                put("FortWallShort", cx + tang[0] * off, cz + tang[1] * off, r=yaw, s=[1.0, 0.75, (fl + 0.3) / 7.41], col=1, y=base_y - 0.2)
        else:
            put("FortWall", cx, cz, r=yaw, s=[1.0, 0.75, (seg + 0.35) / 14.82], col=1, y=base_y - 0.2)
    for k in range(SIDES):
        if k % 8 in (1, 7) or k % 8 == 4:   # towers flank each gate, and one at each diagonal
            th = 2 * math.pi * (k + (0.22 if k % 8 == 7 else -0.22 if k % 8 == 1 else 0.0)) / SIDES    # clear of the archway
            if k % 8 == 4:
                th = 2 * math.pi * (k - 0.5) / SIDES
            put("FortTower", C[0] + (RW + 0.6) * math.cos(th), C[1] + (RW + 0.6) * math.sin(th), r=math.degrees(th), s=0.6,
                col=2, y=base_y - 0.3)
# The town (B520, user Dec 23: "realign positioning of buildings in town - they are a big circle now and instead should
# be more like an actual town, perhaps with small streets", "There should still be a confluence as town square"):
# Main Street runs east-west and Church Street north-south, both straight on from the four roads, and they meet at
# the round cobbled square with the fountain and the clock tower. The shops face Main Street from both sides with
# sidewalks in front; homes face the cross street and two back lanes, and side streets close the grid. TOWN_STREETS
# is read again by the ground paint below.
put("PlazaCobble", C[0], C[1], col=2, y=base_y + 0.16)      # proud of the terrain, which wobbles a few cm; col=2, so feet stand on the cobbles (B1758)
put("Fountain", C[0], C[1], col=2, y=base_y + 0.16)
for k in range(8):                                   # street lamps around the square
    th = 2 * math.pi * (k + 0.5) / 8
    put("StreetLamp", C[0] + 15.5 * math.cos(th), C[1] + 15.5 * math.sin(th), r=math.degrees(-th) + 90, col=1, y=base_y + 0.04)
put("ClockTower", C[0] + 11.0, C[1] + 11.0, r=yaw_to(-1, -1), col=2, y=base_y + 0.16)
town_lots = []                                        # (x, z, half width, half depth, yaw) for the bare earth paint
shop_doors = []
for name, (lx, side) in SHOP_LOTS.items():
    x, z = C[0] + lx, C[1] + side * MAIN_Z
    face = 180.0 if side > 0 else 0.0
    put("Shop_" + name.split("'")[0], x, z, r=face, col=5, y=base_y)        # col 5: enterable, boxes from colliders.json
    sx, sz = local((x, z), face, 0.0, 5.24)
    put("ShopSignBig", sx, sz, r=face, col=0, y=base_y + 4.78, cell=cell(name))     # the name board on the false front (B400)
    dx, dz = local((x, z), face, 0.0, 6.5)
    shop_doors.append({"name": name, "x": round(dx, 2), "z": round(dz, 2), "y": round(base_y, 2), "face": round(face, 1),
                       "cx": x, "cz": z})
    town_lots.append((x, z, 8.5 if name.startswith("Rosa") else 6.5 if name.startswith("Juan") else 5.0, 5.5, face))
rng_t = np.random.default_rng(77)
# Eight house colors (House1-8: the shop-interiors thread added yellow, gray-blue, barn red and sage, B521): each
# appears about evenly, and no two homes in a row repeat one.
_house_picks = []
for k_ in range(len(HOME_LOTS)):
    if k_ % 8 == 0:
        _bag = list(rng_t.permutation(8) + 1)
        if _house_picks and _bag[0] == _house_picks[-1]:
            _bag.append(_bag.pop(0))
    _house_picks.append(int(_bag[k_ % 8]))
for k_lot, lot in enumerate(HOME_LOTS):
    if len(lot) == 3:                                 # (x along Main Street, side, yaw)
        x, z, face = C[0] + lot[0], C[1] + lot[1] * MAIN_Z, lot[2]
    else:
        x, z, face = C[0] + lot[0], C[1] + lot[1], lot[2]
        if lot[3] == "z":                             # facing a back lane: the lane is past the home's front
            face = 0.0 if lot[1] > 0 else 180.0
    put("House%d" % _house_picks[k_lot], x, z, r=face + float(rng_t.uniform(-1.5, 1.5)), col=1, y=base_y)
    town_lots.append((x, z, 5.0, 5.5, face))
# Main Street sidewalk lamps, both sides, between the lots; a few barrels by the shop porches.
for lx in (-62, -51.5, -42, -30.5, 30.5, 42, 51.5):
    for side in (-1, 1):
        put("StreetLamp", C[0] + lx, C[1] + side * 5.3, r=0.0 if side < 0 else 180.0, col=1, y=base_y + 0.17)   # on the walk
# Paved Main Street and cross street (B520 follow-up): asphalt between curbs with concrete sidewalks, from the square
# out to the edge of town; the back lanes and side streets stay gravel.
for sgn in (-1, 1):
    for k in range(5):
        u_ = sgn * (21.0 + 10.0 * k)
        put("TownStreet", C[0] + u_, C[1], r=0.0, col=2, y=base_y)
        put("TownStreetB", C[0], C[1] + u_, r=90.0, col=2, y=base_y)
# Back yards (B520 follow-up): a white picket fence round the back of each home, as deep as the lot allows, and a
# raised vegetable bed in the deeper ones.
_yards = []
def _town_free(lx0, lx1, lz0, lz1, skip):
    for yx0, yx1, yz0, yz1 in _yards:                 # yards already fenced
        if lx0 < yx1 + 0.4 and lx1 > yx0 - 0.4 and lz0 < yz1 + 0.4 and lz1 > yz0 - 0.4:
            return False
    for i_, (fx_, fz_, hw_, hd_) in enumerate(town_footprints()):
        if i_ != skip and lx0 < fx_ + hw_ + 0.6 and lx1 > fx_ - hw_ - 0.6 and lz0 < fz_ + hd_ + 0.6 and lz1 > fz_ - hd_ - 0.6:
            return False
    for (ax_, az_), (bx_, bz_), hw_ in TOWN_STREETS:
        if az_ == bz_ and lx0 < bx_ and lx1 > ax_ and lz0 < az_ + hw_ + 0.5 and lz1 > az_ - hw_ - 0.5:
            return False
        if ax_ == bx_ and lz0 < bz_ and lz1 > az_ and lx0 < ax_ + hw_ + 0.5 and lx1 > ax_ - hw_ - 0.5:
            return False
    return math.hypot(min(max(0.0, lx0), lx1), min(max(0.0, lz0), lz1)) > 19      # clear of the square
n_fence = n_bed = 0
_feet = town_footprints()
for i_, (fx_, fz_, hw_, hd_) in enumerate(_feet):
    if i_ < len(SHOP_LOTS) or i_ >= len(SHOP_LOTS) + len(HOME_LOTS):
        continue
    lot = HOME_LOTS[i_ - len(SHOP_LOTS)]
    face = lot[2]
    bx_, bz_ = -math.sin(math.radians(face)), -math.cos(math.radians(face))       # out the back of the house
    along_x = abs(bx_) > 0.5
    half_w = (hd_ if along_x else hw_) + 0.3
    back0 = (hw_ if along_x else hd_)
    depth = 0.0
    for d_ in (8.0, 7.0, 6.0, 5.0, 4.0, 3.0):
        e0, e1 = back0, back0 + d_
        if along_x:
            xs_ = sorted((fx_ + bx_ * e0, fx_ + bx_ * e1)); zs2_ = (fz_ - half_w, fz_ + half_w)
        else:
            zs2_ = sorted((fz_ + bz_ * e0, fz_ + bz_ * e1)); xs_ = (fx_ - half_w, fx_ + half_w)
        if _town_free(xs_[0], xs_[1], zs2_[0], zs2_[1], i_):
            depth = d_
            _yards.append((xs_[0], xs_[1], zs2_[0], zs2_[1]))
            break
    if depth < 3.0:
        continue
    def _w(u, v):                                   # u across the lot, v out from the house's back wall
        if along_x:
            return C[0] + fx_ + bx_ * (back0 + v), C[1] + fz_ + u
        return C[0] + fx_ + u, C[1] + fz_ + bz_ * (back0 + v)
    corners = [_w(-half_w, 0.05), _w(-half_w, depth), _w(half_w, depth), _w(half_w, 0.05)]
    for a_, b_ in zip(corners, corners[1:]):
        L_ = math.hypot(b_[0] - a_[0], b_[1] - a_[1])
        n_ = max(1, int(round(L_ / 2.4)))
        ux_, uz_ = (b_[0] - a_[0]) / L_, (b_[1] - a_[1]) / L_
        for k_ in range(n_):
            t_ = (k_ + 0.5) * L_ / n_
            put("PicketFence", a_[0] + ux_ * t_, a_[1] + uz_ * t_, r=yaw_to(ux_, uz_) - 90.0, s=[L_ / n_ / 2.4, 1, 1], col=1, y=base_y)
            n_fence += 1
    if depth >= 5.0:
        gx_, gz_ = _w(0.0, depth / 2 + 0.3)
        put("GardenBed", gx_, gz_, r=0.0 if not along_x else 90.0, col=1, y=base_y)
        n_bed += 1
print("town yards: fence pieces", n_fence, "garden beds", n_bed)
# Where the paving meets the dirt roads: the asphalt breaks off in a ragged edge and the sidewalks ramp down.
put("TownStreetEnd", C[0] + 66.0, C[1], r=0.0, col=2, y=base_y)
put("TownStreetEnd", C[0] - 66.0, C[1], r=180.0, col=2, y=base_y)
put("TownStreetEndB", C[0], C[1] + 66.0, r=-90.0, col=2, y=base_y)
put("TownStreetEndB", C[0], C[1] - 66.0, r=90.0, col=2, y=base_y)
# Sidewalk life (B520 follow-up): a hitching rail at the curb in front of every shop, troughs by the horse shops,
# planters at the shop fronts, benches in front of the Main Street homes, a mailbox at every home's walk, geraniums
# by every front door and grates round the street trees.
walk_y = base_y + 0.15
for name, (lx, side) in SHOP_LOTS.items():
    x0, z0 = C[0] + lx, C[1] + side * 4.25
    out_ = 1.0 if lx > 0 else -1.0                    # away from the square
    # Beside the door, not in front of it: the door probe found the rail blocking every shop's doorway (run 51338868053).
    barn_ = name.startswith(("Rosa", "Juan"))        # wide barn doors: keep both well to the sides
    put("HitchRail", x0 - out_ * (5.6 if barn_ else 3.4), z0, r=0.0, col=1, y=walk_y)
    if name.startswith(("Rosa", "Juan", "Gary")):
        put("WaterTrough", x0 + out_ * (5.6 if barn_ else 3.0), z0, r=0.0, col=1, y=walk_y)
    else:
        put("Planter", x0 + out_ * 3.6, C[1] + side * 5.5, r=0.0, col=1, y=walk_y)
for lot in HOME_LOTS:
    lx, lz = (lot[0], lot[1] * MAIN_Z) if len(lot) == 3 else (lot[0], lot[1])
    face = lot[2]
    hx_, hz_ = C[0] + lx, C[1] + lz
    for sx_ in (-1.25, 1.25):
        px_, pz_ = local((hx_, hz_), face, sx_, 5.75)
        put("FlowerPot", px_, pz_, r=face, col=1, y=base_y + 0.02)
    if len(lot) == 3:                                 # on Main Street: a bench on the walk, and the mailbox at the curb
        bx_, bz_ = local((hx_, hz_), face, -2.6, 7.2)
        put("Bench", bx_, bz_, r=face, col=1, y=walk_y)
        mx_, mz_ = local((hx_, hz_), face, 2.8, 8.2)
        put("Mailbox", mx_, mz_, r=face, col=1, y=walk_y)
    elif lot[3] == "x":                               # on the cross street: mailbox at the curb
        mx_, mz_ = local((hx_, hz_), face, 2.8, 7.6)
        put("Mailbox", mx_, mz_, r=face, col=1, y=walk_y)
    else:                                             # on a back lane: mailbox at the lane's edge
        mx_, mz_ = local((hx_, hz_), face, 2.8, 7.3)
        put("Mailbox", mx_, mz_, r=face, col=1, y=base_y)
for tx_, tz_ in TOWN_STREET_TREES:
    put("TreeGrate", C[0] + tx_, C[1] + tz_, r=0.0, col=0, y=walk_y + 0.01)
# Parked pickups and an SUV or two at the Main Street curbs (B521), staggered so a rider still has room between
# them, and two on the cross street. Driving is on the right: cars on the south curb face east (+x).
# Each stands between doorways (the door probe found cars parked across home doors, run 51338868053).
TOWN_CARS = [(30.5, 1, "VehTruck_red"), (-46.0, 1, "VehTruck_white"), (47.0, 1, "VehCar_sage"),
             (-30.5, -1, "VehTruck_tan"), (46.0, -1, "VehCar_silver"), (-40.0, -1, "VehTruck_navy")]   # x -8 was on the square's cobbles, wheels sunk in
for lx, side, m_ in TOWN_CARS:
    put(m_, C[0] + lx, C[1] + side * 2.45, r=-90.0 if side > 0 else 90.0, col=1, y=base_y + 0.05)
put("VehTruck_forest", C[0] + 1.95, C[1] + 30.5, r=0.0, col=1, y=base_y + 0.05)
put("VehCar_maroon", C[0] - 1.95, C[1] - 30.5, r=180.0, col=1, y=base_y + 0.05)
# Street furniture (B521): green street name signs where the streets meet the lane round town, fire hydrants at
# the curbs, litter bins by the benches, and a line of wooden utility poles with sagging wires behind the north and
# south lanes.
for sx_, sz_, a_, b_ in ((5.6, 43.4, "@Elm St", "@North Ln"), (-5.6, -43.4, "@Elm St", "@South Ln")):
    put("StreetSign", C[0] + sx_, C[1] + sz_, r=90.0, col=1, y=ground(C[0] + sx_, C[1] + sz_), cell=cell(a_))
    put("StreetBlade", C[0] + sx_, C[1] + sz_, r=0.0, col=0, y=ground(C[0] + sx_, C[1] + sz_), cell=cell(b_))
for sx_, sz_, b_ in ((43.6, 6.6, "@East Ln"), (-43.6, -6.6, "@West Ln")):
    put("StreetSign", C[0] + sx_, C[1] + sz_, r=0.0, col=1, y=walk_y, cell=cell("@Main St"))
    put("StreetBlade", C[0] + sx_, C[1] + sz_, r=90.0, col=0, y=walk_y, cell=cell(b_))
for hx_, hz_ in ((47.0, 4.05), (-47.0, -4.05), (-30.5, -4.05), (3.6, 23.0), (-3.6, -40.0)):
    put("FireHydrant", C[0] + hx_, C[1] + hz_, r=0.0, col=1, y=walk_y)
for lot in HOME_LOTS[:5]:
    tx_, tz_ = local((C[0] + lot[0], C[1] + lot[1] * MAIN_Z), lot[2], -3.9, 7.3)
    put("TrashCan", tx_, tz_, r=0.0, col=1, y=walk_y)
for tx_, tz_ in ((-21.5, 7.4), (21.5, -7.4)):
    put("TrashCan", C[0] + tx_, C[1] + tz_, r=0.0, col=1, y=walk_y)
for pz_ in (-50.6, 50.6):
    for k_, px_ in enumerate((-45.0, -15.0, 15.0, 45.0)):
        put("UtilityPole", C[0] + px_, C[1] + pz_, r=0.0, col=1, y=ground(C[0] + px_, C[1] + pz_) - 0.05)
        if k_:
            y0_ = ground(C[0] + px_, C[1] + pz_) - 0.05
            put("PowerLine", C[0] + px_, C[1] + pz_, r=0.0, col=0, y=y0_)      # spans west to the last pole
# Road signs (B522; user: 'Signs indicating things like "horse crossing" in town'): horse crossing and speed limit
# on the four roads into town, yield at the square, stop where the lanes meet the streets, horse parking by the
# hitching rails. Each faces the traffic it is for, on that traffic's right (driving on the right).
for ex_, ez_, r_ in ((70.0, 7.6, 90.0), (-70.0, -7.6, -90.0), (-6.9, 70.0, 0.0), (6.9, -70.0, 180.0)):
    put("RoadSignSpeed", C[0] + ex_, C[1] + ez_, r=r_, col=1, y=ground(C[0] + ex_, C[1] + ez_))
    hx_, hz_ = (ex_ * 1.25, ez_) if abs(ex_) > 50 else (ex_, ez_ * 1.25)
    put("RoadSignHorse", C[0] + hx_, C[1] + hz_, r=r_, col=1, y=ground(C[0] + hx_, C[1] + hz_))
# The yield signs stand on the sidewalk by the curb: at 6.9 m two of them stood in the middle of a shop's boardwalk (B1773).
for yx_, yz_, r_ in ((23.5, 4.25, 90.0), (-23.5, -4.25, -90.0), (-3.75, 23.5, 0.0), (3.75, -23.5, 180.0)):
    put("RoadSignYield", C[0] + yx_, C[1] + yz_, r=r_, col=1, y=walk_y)
for sx_, sz_, r_ in ((8.0, 50.6, 90.0), (-8.0, 43.4, -90.0), (8.0, -43.4, 90.0), (-8.0, -50.6, -90.0)):
    put("RoadSignStop", C[0] + sx_, C[1] + sz_, r=r_, col=1, y=ground(C[0] + sx_, C[1] + sz_))
for name, (lx, side) in SHOP_LOTS.items():
    if name.startswith(("Gary", "Ray", "Mark", "Rosa", "Juan")):
        out_ = 1.0 if lx > 0 else -1.0
        px_ = lx - out_ * ((5.6 if name.startswith(("Rosa", "Juan")) else 3.4) + 1.6)
        put("RoadSignParking", C[0] + px_, C[1] + side * 4.25, r=0.0 if side < 0 else 180.0, col=1, y=walk_y)
# Road wear (B521): manhole covers on the center line, storm drains at the curbs, patched asphalt here and there.
road_y = base_y + 0.05
for mx_ in (-58.0, -33.0, 27.0, 52.0):
    put("ManholeCover", C[0] + mx_, C[1] + 0.3, r=0.0, col=0, y=road_y + 0.005)
for mz_ in (-50.0, 33.0, 55.0):
    put("ManholeCover", C[0] - 0.2, C[1] + mz_, r=0.0, col=0, y=road_y + 0.005)
for dx_, side in ((-41.0, 1), (-19.5 - 3.0, -1), (39.0, -1), (62.0, 1), (-63.0, -1)):
    put("StormDrain", C[0] + dx_, C[1] + side * 3.2, r=0.0, col=0, y=road_y + 0.004)
for px_, pz_, pr_ in ((-49.0, -1.2, 20.0), (34.0, 1.0, -70.0), (58.0, -0.6, 140.0), (0.8, -45.0, 80.0), (-0.5, 51.0, 10.0)):
    put("AsphaltPatch", C[0] + px_, C[1] + pz_, r=pr_, col=0, y=road_y + 0.003)
for lx, side in ((-30.9, 1), (19.1, 1), (-19.1, -1), (30.9, -1)):  # clear of the wider shop porches (B603)
    put("OakBarrel", C[0] + lx, C[1] + side * 6.6, r=float(rng_t.uniform(0, 360)), col=1, y=base_y)
# Where the people stand (B158): each shopkeeper at their shop door, background people around the plaza.
KEEPERS = {"Frank": "Townsfolk_Frank", "Rosa": "Townsfolk_Rosa", "Juan": "Townsfolk_Juan", "Mary": "Townsfolk_Mary",
           "Gary": "Townsfolk_Gary", "Ray": "Townsfolk_Ray", "Mark": "Townsfolk_Mark"}
people = []
for sd in shop_doors:
    first = sd["name"].split("'")[0]
    px, pz = local((sd["cx"], sd["cz"]), sd["face"], *keeper_spot("Shop_" + first))  # behind the counter, facing the door
    people.append({"name": KEEPERS[first], "x": round(px, 2), "z": round(pz, 2), "y": round(base_y + 0.2, 2), "face": sd["face"]})
for sd in shop_doors:
    del sd["cx"], sd["cz"]
for nm, ang, rad, turn in [("Background_Female_Adult_04", 200, 7.5, 0), ("Background_Male_Adult_05", 215, 8.2, 150),
                           ("Background_Female_Adult_08", 20, 9.0, 0), ("Background_Male_Adult_13", 110, 12.5, 40),
                           ("Background_Female_Adult_13", 290, 11.0, -30), ("Background_Wood_Male_01", 335, 13.5, 0)]:
    th = math.radians(ang)
    px, pz = C[0] + rad * math.cos(th), C[1] + rad * math.sin(th)
    people.append({"name": nm, "x": round(px, 2), "z": round(pz, 2), "y": round(base_y + 0.22, 2),          # on the cobbles
                   "face": round(yaw_to(C[0] - px, C[1] - pz) + turn, 1)})
signpost(C[0] + 9.5, C[1] - 9.5, [("Your Ranch", P["ranch"], (C[0] - 80, C[1])),
                                    ("Heather's Farm", P["farm_heather"], (C[0], C[1] + 80)),
                                    ("Liz's Farm", P["farm_liz"], (C[0], C[1] - 80)),
                                    ("Show Grounds", P["showgrounds"], (C[0] + 80, C[1])),
                                    ("Arianna's Farm", P["farm_arianna"], (C[0] + 80, C[1]))])

# --- signposts at forks and exits
signpost(318, 28, [("Wild Oaks", C, (C[0] - 66, C[1])), ("Your Ranch", P["ranch"], (270, 14))])
signpost(-318, 207, [("Beach", P["beach"], (-360, 120)), ("Your Ranch", P["ranch"], (-276, 184))])
signpost(-140, -318, [("Beach", P["beach"], (-170, -360)), ("Your Ranch", P["ranch"], (-118, -264))])
signpost(576, 45, [("Arianna's Farm", P["farm_arianna"], (585, 200)), ("Show Grounds", P["showgrounds"], (600, 36)),
                   ("Willow's Farm", P["farm_willow"], (585, -190)), ("Wild Oaks", C, (C[0] + 66, C[1]))])
signpost(-247, -437, [("Beach", P["beach"], (-300, -432)), ("Your Ranch", P["ranch"], (-185, -431))])
signpost(608, 44, [("Dressage Arena", P["dressage"], (640, 47)), ("Jump Ring", P["jump"], (603, -20)),
                   ("Barrel Pen", P["barrel"], (722, 47)), ("Racetrack", P["racetrack"], (735, -6)), ("Wild Oaks", C, (570, 35))])
signpost(680, 43, [("Barrel Pen", P["barrel"], (722, 47)), ("Racetrack", P["racetrack"], (735, -6)),
                   ("Dressage Arena", P["dressage"], (640, 47)), ("Jump Ring", P["jump"], (603, -20))])
put("FarmSign", 590, 28.5, r=270, col=1, cell=cell("Show Grounds"))            # at the entrance, facing riders from town
# The trail to the caves of the north-west is signed all the way (B402: "Where is cave to underwater city?").
signpost(P["farm_heather"][0] + 12, P["farm_heather"][1] - 30, [("Forest Trail", P["forest"], (330, 850)), ("Mossy Cave", P["cave"], (330, 850)),
                                                                ("Wild Oaks", C, (410, 400))])
signpost(208, 1158, [("Mossy Cave", P["cave"], (-150, 1350)), ("Heather's Farm", P["farm_heather"], (330, 850))])
signpost(-592, 1658, [("Mossy Cave", P["cave"], (-900, 1850)), ("Heather's Farm", P["farm_heather"], (-150, 1350))])
signpost(P["farm_arianna"][0] - 20, P["farm_arianna"][1] - 26, [("Gem Mine", P["mine"], (1250, 800)), ("City", P["city"], (1250, 800)),
                                                                ("Wild Oaks", C, (780, 420))])
signpost(P["farm_willow"][0] - 20, P["farm_willow"][1] + 26, [("Tundra", P["tundra"], (1300, -850)), ("Wild Oaks", C, (780, -410))])
signpost(P["farm_liz"][0] + 16, P["farm_liz"][1] + 28, [("Desert", P["desert"], (150, -900)), ("Wild Oaks", C, (410, -400))])

# --- the Beach place (B342): a pier with a rowboat, umbrellas and loungers, driftwood, rocks and dune grass
def sd_at(x, z):
    return float(SD[int(np.clip((z + HALF) / D, 0, N - 1)), int(np.clip((x + HALF) / D, 0, N - 1))])
_sds = ndimage.gaussian_filter(SD, 30 / D)
_bi, _bj = int((BEACH[1] + HALF) / D), int((BEACH[0] + HALF) / D)
b_in = np.array([_sds[_bi, _bj + 4] - _sds[_bi, _bj - 4], _sds[_bi + 4, _bj] - _sds[_bi - 4, _bj]], np.float64)
b_in /= np.linalg.norm(b_in)                                   # unit vector pointing inland (x, z)
b_al = np.array([-b_in[1], b_in[0]])                           # along the shore
def bp(u, v):
    """Beach frame: u meters along the shore, v meters inland of the lane's end (negative = toward the water)."""
    return float(BEACH[0] + b_al[0] * u + b_in[0] * v), float(BEACH[1] + b_al[1] * u + b_in[1] * v)
def to_sd(u, want, v0=0.0):
    """Walk in or out from (u, v0) to where the distance to the shoreline is `want`."""
    v = v0
    for _ in range(400):
        e = want - sd_at(*bp(u, v))
        if abs(e) < 1.0:
            break
        v += float(np.clip(e, -3, 3))
    return bp(u, v)
sea_yaw = yaw_to(-b_in[0], -b_in[1])                           # facing the water
put("FarmSign", *to_sd(7, 70), r=sea_yaw + 180, col=1, cell=cell("Beach"))
px_, pz_ = to_sd(48, 3)
def pier(x, z, r, y):
    """A pier with rope rails, and the ladder at its open far end (B1677): the deck is 0.85 m above the water, 30 m out."""
    put("Pier", x, z, r=r, col=2, y=y)
    put("PierLadder", *local((x, z), r, 0.8, 30.0), r=r, col=0, y=y + 0.85)         # not solid: a swimmer climbs it (RanchPlayer)
pier(px_, pz_, sea_yaw, 0.0)
bx_, bz_ = to_sd(36, 9)
put("Rowboat", bx_, bz_, r=sea_yaw + 28, col=1, dy=-0.05)
brng = np.random.default_rng(93)
for k_, (u_, sdw_) in enumerate([(-16, 26), (-31, 34), (-48, 24), (14, 30), (27, 38)]):
    ux_, uz_ = to_sd(u_, sdw_)
    put("BeachUmbrellaRed" if k_ % 2 == 0 else "BeachUmbrellaBlue", ux_, uz_, r=float(brng.uniform(0, 360)), col=0)
    for side_ in (-1, 1):
        if side_ == 1 and k_ % 2:
            continue
        put("BeachChair", ux_ + b_al[0] * 1.3 * side_ - b_in[0] * 0.5, uz_ + b_al[1] * 1.3 * side_ - b_in[1] * 0.5,
            r=sea_yaw + float(brng.uniform(-14, 14)), col=1)
n_drift = n_rock = n_grass = 0
for _ in range(4000):
    if n_drift >= 8 and n_rock >= 12 and n_grass >= 150:
        break
    u_, v_ = float(brng.uniform(-230, 230)), float(brng.uniform(-40, 190))
    x_, z_ = bp(u_, v_)
    if math.hypot(x_ - BEACH[0], z_ - BEACH[1]) > 250 or road_d[int((z_ + HALF) / D), int((x_ + HALF) / D)] < 5:
        continue
    d_ = sd_at(x_, z_)
    roll_ = float(brng.uniform())
    if n_drift < 8 and 6 < d_ < 45 and roll_ < 0.2:
        put("Driftwood", x_, z_, r=float(brng.uniform(0, 360)), s=float(brng.uniform(0.8, 1.5)), col=1, dy=-0.04)
        n_drift += 1
    elif n_rock < 12 and -4 < d_ < 30 and abs(u_) > 95 and roll_ < 0.5:
        put("BeachRock", x_, z_, r=float(brng.uniform(0, 360)), s=float(brng.uniform(0.7, 2.2)), col=1, dy=-0.15)
        n_rock += 1
    elif n_grass < 150 and 64 < d_ < 150:
        put("DuneGrass", x_, z_, r=float(brng.uniform(0, 360)), s=float(brng.uniform(0.8, 1.6)), col=0)
        n_grass += 1
print("beach props: driftwood", n_drift, "rocks", n_rock, "dune grass", n_grass, "inland", b_in.round(2))

# --- neighbor farms: house, barn, a silo or windmill, a rail paddock and haystacks (frame faces the road in)
FARMS = [("farm_heather", "Heather's Farm", (410, 400), "Windmill"), ("farm_arianna", "Arianna's Farm", (780, 420), "Silo"),
         ("farm_liz", "Liz's Farm", (410, -400), "Silo"), ("farm_willow", "Willow's Farm", (780, -410), "Windmill")]
def fence_line(a, b, model="FenceRail", seglen=None, gap=None, y=None):
    if seglen is None:                          # a picket piece is 2.4 m: laid every 3 m it left gaps ("And a random fence", B1675)
        seglen = 2.4 if model == "PicketFence" else 3.0
    L_ = math.hypot(b[0] - a[0], b[1] - a[1])
    n = max(1, int(round(L_ / seglen)))
    ux, uz = (b[0] - a[0]) / L_, (b[1] - a[1]) / L_
    yaw = yaw_to(ux, uz) - 90.0                 # segment runs along its local X
    for i in range(n):
        t0 = (i + 0.5) * L_ / n
        if gap and gap[0] <= t0 <= gap[1]:
            continue
        put(model, a[0] + ux * t0, a[1] + uz * t0, r=yaw, s=[L_ / n / seglen, 1, 1], col=1, y=y)
for key, name, came_from, tall in FARMS:
    F = P[key]
    face = yaw_to(came_from[0] - F[0], came_from[1] - F[1])
    put("ranch:House", *local(F, face, -16, 6), r=face + 180 + 15, col=2)
    put("ranch:Barn", *local(F, face, 18, -4), r=face - 90, col=2)
    tx_, tz_ = local(F, face, 30, -16)
    put(tall, tx_, tz_, r=face + 30, col=1)
    for k, (lx, lz) in enumerate([(9, -18), (12, -20), (10.5, -22.5)]):
        put("HayStack", *local(F, face, lx, lz), r=face + 40 * k, s=1.0, col=1)
    pc = local(F, face, -38, -24)        # beside the house: the paddock used to stand across the road that leaves the farm
    corners = [local(pc, face, -20, -13), local(pc, face, 20, -13), local(pc, face, 20, 13), local(pc, face, -20, 13)]
    for i in range(4):
        fence_line(corners[i], corners[(i + 1) % 4], gap=(17, 23) if i == 2 else None)
    put("FarmSign", *local(F, face, 8, 34), r=face, col=1, cell=cell(name))

# --- homesteads (B406): a house facing the road, a run-in shed, a small paddock, a name board at the lane
inns = []
for k_, (key_, name_, c_, yaw_, price_) in enumerate(HOMES):
    hy_ = ground(*c_)
    put("House%d" % (1 + k_ % 4), *local(c_, yaw_, 0, -2), r=yaw_, col=1, y=hy_)
    put("HomesteadShed", *local(c_, yaw_, 19, -6), r=yaw_ - 35, col=2, y=hy_)
    pc_ = local(c_, yaw_, -22, -6)
    cn_ = [local(pc_, yaw_, -11, -13), local(pc_, yaw_, 11, -13), local(pc_, yaw_, 11, 13), local(pc_, yaw_, -11, 13)]
    for i in range(4):
        fence_line(cn_[i], cn_[(i + 1) % 4], gap=(10, 14) if i == 2 else None)
    if k_ % 3 == 0:
        put("Windmill", *local(c_, yaw_, 24, -26), r=yaw_ + 30, col=1)
    elif k_ % 3 == 1:
        put("Silo", *local(c_, yaw_, 27, -22), r=yaw_, col=1)
    for lx_, lz_ in ((5.6, 4.2), (6.3, 4.4)):
        put("Barrel", *local(c_, yaw_, lx_, lz_), col=1)
    put("FarmSign", *local(c_, yaw_, 4.5, 14), r=yaw_, col=1, cell=cell(name_))
    dx_, dz_ = local(c_, yaw_, 0, 6)
    inns.append({"name": name_, "x": round(dx_, 2), "z": round(dz_, 2), "y": round(hy_, 2), "face": round(yaw_, 1), "price": price_})

# --- villages (B407, B408)
keepers = []                    # (place key, world x, z, yaw): someone behind each new store's counter
def store(model, name, x, z, face, y, key):
    put(model, x, z, r=face, col=5, y=y)
    sx_, sz_ = local((x, z), face, 0.0, 5.24)
    put("ShopSignBig", sx_, sz_, r=face, col=0, y=y + 4.78, cell=cell(name))
    dx_, dz_ = local((x, z), face, 0.0, 6.5)
    shop_doors.append({"name": name, "x": round(dx_, 2), "z": round(dz_, 2), "y": round(y, 2), "face": round(face, 1)})
    kx_, kz_ = local((x, z), face, *keeper_spot(model))
    keepers.append((key, kx_, kz_, face))
def town_face(key, fu, fv):
    au_, av_ = town_axes(key)
    return yaw_to(fu * au_[0] + fv * av_[0], fu * au_[1] + fv * av_[1])
# The winter village (B407, on streets since B1669): six snow-roofed homes and Greta's store along one street, a campfire
# with benches on its common, lamps down the street and the name board at the way in.
key_ = "village_winter"
vy_ = ground(*P[key_])
homes_, shops_ = street_lots(key_)
for k_, (u_, v_, fu_, fv_) in enumerate(homes_):
    put(["WinterHouse1", "WinterHouse2"][k_ % 2], *town_xz(key_, u_, v_), r=town_face(key_, fu_, fv_) + (k_ * 37 % 5 - 2), col=1, y=vy_)
u_, v_, fu_, fv_ = shops_[0]
store("Shop_Greta", "Greta's General Store", *town_xz(key_, u_, v_), town_face(key_, fu_, fv_), vy_, key_)
for u_, v_ in ((-7.5, -5.4), (7.5, -5.4), (-30.0, 5.4), (30.0, 5.4)):
    put("StreetLamp", *town_xz(key_, u_, v_), r=town_face(key_, 0.0, -math.copysign(1.0, v_)), col=1, y=vy_ + 0.02)
put("Campfire", *town_xz(key_, 0.0, TOWN_COMMON - 3), col=1, y=vy_)
for k_ in range(3):
    th_ = math.pi / 2 * k_
    put("Bench", *town_xz(key_, 4.2 * math.cos(th_), TOWN_COMMON - 3 + 4.2 * math.sin(th_)), r=town_face(key_, -math.cos(th_), -math.sin(th_)), col=1, y=vy_)
for lu_, lv_ in ((8.6, 19.6), (10.0, 18.2), (10.9, 19.7)):
    put("Barrel", *town_xz(key_, lu_, lv_), col=1, y=vy_)
put("HitchRail", *town_xz(key_, 5.2, -4.4), r=town_face(key_, 0.0, 1.0), col=1, y=vy_)
put("FarmSign", *town_xz(key_, -50.0, 6.5), r=town_face(key_, -1.0, 0.0), col=1, cell=cell("Winter Village"))
# The desert village (B1479): the same six homes and Diego's Trading Post, now on lots along a main street and a
# cross street, each facing its street, with lamps at the crossroads and the village's name board at the way in.
V = P["village_desert"]
vy_ = ground(*V)
_au, _av = desert_axes()
_homes = ["DesertHouse1", "DesertHouse2"]
_hk = 0
for k_, (u_, side_) in enumerate(DV_LOTS):
    x_, z_ = desert_xz(u_, side_ * DV_SET)
    face_ = yaw_to(-side_ * _av[0], -side_ * _av[1])                 # front door to the street
    if (u_, side_) == (-12.0, 1):
        store("Shop_Diego", "Diego's Trading Post", x_, z_, face_, vy_, "village_desert")
        hx_, hz_ = desert_xz(u_ - 4.6, side_ * 4.6)            # on the store side of the street's edging stones
        put("HitchRail", hx_, hz_, r=face_, col=1, y=vy_)
    elif (u_, side_) == (25.0, -1):                                  # the open lot: barrels by the street
        for lu_, lv_ in ((-1.2, 0.6), (0.2, -0.8), (1.1, 0.7)):
            bx_, bz_ = desert_xz(u_ + lu_, side_ * (DV_SET - 3.0) + lv_)
            put("Barrel", bx_, bz_, col=1, y=vy_)
    else:
        put(_homes[_hk % 2], x_, z_, r=face_ + (_hk * 37 % 5 - 2), col=1, y=vy_)
        _hk += 1
# the streets themselves (pass 2): packed earth pieces darker than the sand, with wheel ruts and edging stones,
# 10 m each; the crossing piece has no edging, and the cross street starts at the main street's edge
_street_yaw = yaw_to(_au[0], _au[1]) - 90.0                          # the model runs along its local x
for k_ in range(-5, 5):
    sx_, sz_ = desert_xz(k_ * 10.0, 0.0)
    put("DesertStreetX" if k_ == 0 else "DesertStreet", sx_, sz_, r=_street_yaw, col=0, y=vy_)
for sv_ in (-1, 1):
    for k_ in range(2):                                              # ends with the last lots
        sx_, sz_ = desert_xz(0.0, sv_ * (3.6 + 5.0 + 10.0 * k_))
        put("DesertStreet", sx_, sz_, r=_street_yaw + 90.0, col=0, y=vy_)
for su_ in (-1, 1):                                                  # lamps at the four corners of the crossroads
    for sv_ in (-1, 1):
        lx_, lz_ = desert_xz(su_ * 5.2, sv_ * 5.6)
        put("StreetLamp", lx_, lz_, r=yaw_to(-sv_ * _av[0], -sv_ * _av[1]), col=1, y=vy_ + 0.02)
ex_, ez_ = desert_xz(DV_MAIN[0] + 6.0, 6.5)
put("FarmSign", ex_, ez_, r=yaw_to(-_au[0], -_au[1]), col=1, cell=cell("Desert Village"))
# Small towns (B523, on streets since B1669): homes in all eight colors with picket-fenced back yards, one or two shops
# side by side with hitching rails, lamps along the street, each town's own common across from the shops, and the
# town's name board at the lane.
rng_st = np.random.default_rng(523)
for key_, vname_, _ri, _pi, _sd, shops_ in TOWNS:
    V = P[key_]
    vy_ = ground(*V)
    came_ = TOWN_IN[key_]
    in_ = math.atan2(came_[1] - V[1], came_[0] - V[0])
    colors_ = list(rng_st.permutation(8) + 1)
    homes_, lots_ = street_lots(key_)
    kind_ = TOWN_PLAN[key_][3]
    for (u_, v_, fu_, fv_), (model_, sname_) in zip(lots_, shops_):
        x_, z_ = town_xz(key_, u_, v_)
        face_ = town_face(key_, fu_, fv_)
        store(model_, sname_, x_, z_, face_, vy_, key_)
        put("HitchRail", *local((x_, z_), face_, -3.4, 8.2), r=face_, col=1, y=vy_ + (0.13 if TOWN_CENTRE[key_] == "square" else 0.0))
        for lx_ in (-2.6, 2.6):
            put("FlowerPot", *local((x_, z_), face_, lx_, 5.9), r=face_, col=1, y=vy_ + 0.02)
    for k_, (u_, v_, fu_, fv_) in enumerate(homes_):
        x_, z_ = town_xz(key_, u_, v_)
        face_ = town_face(key_, fu_, fv_)
        put("House%d" % colors_[k_ % 8], x_, z_, r=face_ + float(rng_st.uniform(-1.5, 1.5)), col=1, y=vy_)
        put("Mailbox", *local((x_, z_), face_, 2.8, 7.3), r=face_, col=1, y=vy_)
        # a picket-fenced back yard with a garden bed, as in the main town
        cs_ = [local((x_, z_), face_, a_, b_) for a_, b_ in ((-5.8, -5.2), (-5.8, -14.5), (5.8, -14.5), (5.8, -5.2))]
        for a_, b_ in zip(cs_, cs_[1:]):
            L_ = math.hypot(b_[0] - a_[0], b_[1] - a_[1])
            n_ = max(1, int(round(L_ / 2.4)))
            ux_, uz_ = (b_[0] - a_[0]) / L_, (b_[1] - a_[1]) / L_
            for j_ in range(n_):
                t_ = (j_ + 0.5) * L_ / n_
                put("PicketFence", a_[0] + ux_ * t_, a_[1] + uz_ * t_, r=yaw_to(ux_, uz_) - 90.0, s=[L_ / n_ / 2.4, 1, 1], col=1, y=vy_)
        put("GardenBed", *local((x_, z_), face_, 0.0, -10.2), r=face_ + 90, col=1, y=vy_)
    for u_, v_ in ((-15.0, -5.6), (15.0, -5.6), (-28.5, 5.6), (28.5, 5.6)):    # lamps down the street
        put("StreetLamp", *town_xz(key_, u_, v_), r=town_face(key_, 0.0, -math.copysign(1.0, v_)), col=1, y=vy_ + 0.02)
    # a pickup or car parked along the street, past the last lot on the common's side
    put(["VehTruck_red", "VehTruck_white", "VehTruck_tan", "VehTruck_forest", "VehCar_silver", "VehCar_navy"][int(rng_st.integers(6))],
        *town_xz(key_, -46.0, -5.4), r=town_face(key_, 1.0, 0.0), col=1, y=vy_ + 0.05)
    if TOWN_CENTRE[key_] == "square":                                          # a paved main street, fading into the dirt road at both ends
        for k_ in range(8):
            put("TownStreetB", *town_xz(key_, -35.0 + 10.0 * k_, 0.0), r=-math.degrees(in_), col=2, y=vy_)
        put("TownStreetEndB", *town_xz(key_, -40.0, 0.0), r=-math.degrees(in_), col=2, y=vy_)
        put("TownStreetEndB", *town_xz(key_, 40.0, 0.0), r=-math.degrees(in_) + 180, col=2, y=vy_)
        if kind_ == "side":
            au_, av_ = town_axes(key_)
            sr_ = -math.degrees(math.atan2(-av_[1], -av_[0]))                  # local x down the side street, away from the main one
            for k_ in range(3):
                put("TownStreetB", *town_xz(key_, TOWN_SIDE_U, -10.0 - 10.0 * k_), r=sr_, col=2, y=vy_)
            put("TownStreetEndB", *town_xz(key_, TOWN_SIDE_U, -35.0), r=sr_, col=2, y=vy_)
    ax_ = town_axes(key_)
    for tag_, (cu_, cv_), (qu_, qv_), eye_ in (("", (-58, -1.5), (0, 2), 2.6), ("-air", (-58, -34), (2, 3), 36.0)):
        print('CAMERA ("world-streets-%s%s", new Vector2(%.1ff, %.1ff), new Vector2(%.1ff, %.1ff), %sf),' % (
            (key_[5:], tag_) + town_xz(key_, cu_, cv_) + town_xz(key_, qu_, qv_) + (eye_,)))
    # the common: everything below is placed round its middle, open toward the street
    V = town_xz(key_, 0.0, TOWN_COMMON)
    in_ = math.atan2(-ax_[1][1], -ax_[1][0])
    centre_ = TOWN_CENTRE[key_]
    print("small town %s centre %s camera (%.1f, %.1f) -> (%.1f, %.1f)" % (key_, centre_, V[0] + 30 * math.cos(in_ + 0.25),
          V[1] + 30 * math.sin(in_ + 0.25), V[0], V[1]))
    def at_(rr_, th_):
        return V[0] + rr_ * math.cos(in_ + th_), V[1] + rr_ * math.sin(in_ + th_)
    up_ = 0.16 if centre_ == "square" else 0.0
    if centre_ == "square":
        # a cobbled square with a small fountain
        put("PlazaCobble", V[0], V[1], s=[0.8, 1.0, 0.8], col=2, y=vy_ + 0.16)
        put("Fountain", V[0], V[1], s=0.6, col=2, y=vy_ + 0.16)
    elif centre_ == "green":
        # a village green: benches round a big shade tree, inside a low split-rail fence open toward the road
        for k_ in range(4):
            th_ = math.pi / 4 + math.pi / 2 * k_
            put("Bench", *at_(6.5, th_), r=math.degrees(-(in_ + th_)) - 90, col=1, y=vy_)
        corners_ = [at_(13.0, math.pi / 4 + math.pi / 2 * k_) for k_ in range(4)]
        for k_ in range(4):
            fence_line(corners_[k_], corners_[(k_ + 1) % 4], gap=(5.5, 12.9) if k_ == 3 else None)
    elif centre_ == "windmill":
        # a watering stop: a windmill pumping into two troughs, with hitch rails and a hay stack
        put("Windmill", *at_(0.0, 0.0), r=math.degrees(-in_) + 30, s=0.7, col=1, y=vy_)
        for th_ in (math.pi / 2, -math.pi / 2):
            put("WaterTrough", *at_(5.5, th_), r=math.degrees(-in_), col=1, y=vy_)
            put("HitchRail", *at_(9.0, th_), r=math.degrees(-in_), col=1, y=vy_)
        put("HayStack", *at_(7.0, math.pi), r=float(rng_st.uniform(0, 360)), col=1, y=vy_)
    elif centre_ == "crossroads":
        # a bare dirt crossroads: hay, barrels, a trough and rails for tying up, and an old cart track feel
        put("HayStack", *at_(5.0, 2.4), r=float(rng_st.uniform(0, 360)), col=1, y=vy_)
        put("HayStack", *at_(6.2, 2.9), r=float(rng_st.uniform(0, 360)), s=0.8, col=1, y=vy_)
        put("WaterTrough", *at_(4.5, -1.2), r=math.degrees(-in_) + 70, col=1, y=vy_)
        for k_ in range(2):
            put("HitchRail", *at_(8.0, -0.4 - 1.6 * k_), r=math.degrees(-(in_ - 0.4 - 1.6 * k_)) + 90, col=1, y=vy_)
    else:
        # a flower garden: beds in a ring round a young tree, planters and benches
        for k_ in range(6):
            th_ = math.pi / 6 + math.pi / 3 * k_
            put("GardenBed", *at_(6.0, th_), r=math.degrees(-(in_ + th_)), col=1, y=vy_)
        for k_ in range(3):
            th_ = math.pi / 3 + 2 * math.pi / 3 * k_
            put("Bench", *at_(10.0, th_), r=math.degrees(-(in_ + th_)) - 90, col=1, y=vy_)
            put("Planter", *at_(10.0, th_ + 0.35), r=math.degrees(-(in_ + th_)), col=1, y=vy_)
    if centre_ in ("square", "garden", "green"):
        for k_ in range(4):
            th_ = in_ + math.pi / 4 + math.pi / 2 * k_
            put("StreetLamp", V[0] + 11 * math.cos(th_), V[1] + 11 * math.sin(th_), r=math.degrees(-th_) + 90, col=1, y=vy_ + up_ + 0.02)
    if centre_ in ("square", "green"):
        put("WaterTrough", *at_(8.0, math.pi / 2), r=math.degrees(-in_), col=1, y=vy_ + up_)
    if centre_ in ("square", "windmill"):
        bx_, bz_ = V[0] + 7.0 * math.cos(in_ + math.pi), V[1] + 7.0 * math.sin(in_ + math.pi)
        if centre_ == "windmill":
            bx_, bz_ = at_(11.0, math.pi)
        put("Bench", bx_, bz_, r=yaw_to(math.cos(in_), math.sin(in_)), col=1, y=vy_ + up_)
        put("TrashCan", bx_ + 1.6 * math.cos(in_ + math.pi / 2), bz_ + 1.6 * math.sin(in_ + math.pi / 2), col=1, y=vy_ + up_)
    if centre_ in ("square", "crossroads"):
        for lx_, lz_ in ((-1.2, 0.6), (0.9, -0.9), (0.2, 1.4)):
            put("Barrel", V[0] + lx_ - 10.0 * math.cos(in_ + math.pi / 2), V[1] + lz_ - 10.0 * math.sin(in_ + math.pi / 2), col=1, y=vy_ + up_)
    # more life in the middle (B673): flower pots, a parked pickup, barrels and a signpost, each to suit the middle
    trucks_ = ["VehTruck_red", "VehTruck_white", "VehTruck_tan", "VehTruck_forest", "VehCar_silver", "VehCar_navy"]
    if centre_ == "square":
        for k_ in range(4):
            put("FlowerPot", *at_(4.3, math.pi / 4 + math.pi / 2 * k_), col=1, y=vy_ + up_ + 0.02)
    elif centre_ == "green":
        for k_ in range(6):
            put("FlowerPot", *at_(2.7, math.pi / 3 * k_ + 0.3), col=1, y=vy_ + 0.02)
        for k_ in range(4):
            put("Planter", *at_(14.4, math.pi / 4 + math.pi / 2 * k_), r=math.degrees(-(in_ + math.pi / 4 + math.pi / 2 * k_)), col=1, y=vy_)
    elif centre_ == "windmill":
        cx_, cz_ = at_(13.0, -2.5)                                             # a small rail corral with hay in it
        cs_ = [local((cx_, cz_), math.degrees(-in_), u_, v_) for u_, v_ in ((-5, -4), (5, -4), (5, 4), (-5, 4))]
        for k_ in range(4):
            fence_line(cs_[k_], cs_[(k_ + 1) % 4], gap=(3.0, 6.0) if k_ == 0 else None)
        put("HayStack", cx_, cz_, r=float(rng_st.uniform(0, 360)), s=0.7, col=1, y=vy_)
        for k_ in range(3):
            put("Barrel", *at_(6.3 + 0.7 * k_, math.pi / 2 + 0.45 + 0.08 * k_), col=1, y=vy_)
        put(trucks_[int(rng_st.integers(6))], *at_(12.5, 1.9), r=math.degrees(-(in_ + 1.9)) + 90, col=1, y=vy_ + 0.05)
    elif centre_ == "crossroads":
        signpost(*at_(1.2, 0.8), [("Wild Oaks", P["town"], None)])
        for th_ in (0.9, -2.3):
            put("StreetLamp", *at_(9.5, th_), r=math.degrees(-(in_ + th_)) + 90, col=1, y=vy_ + 0.02)
        put("Bench", *at_(9.0, 1.6), r=math.degrees(-(in_ + 1.6)) - 90, col=1, y=vy_)
        put(trucks_[int(rng_st.integers(6))], *at_(12.0, -1.0), r=math.degrees(-(in_ - 1.0)) + 90, col=1, y=vy_ + 0.05)
    else:
        for k_ in range(6):
            put("FlowerPot", *at_(8.2, math.pi / 3 * k_), col=1, y=vy_ + 0.02)
        for k_ in range(2):
            put("Planter", *at_(2.8, math.pi * k_ + 0.6), r=math.degrees(-(in_ + math.pi * k_)), col=1, y=vy_)
    V = P[key_]
    in_ = math.atan2(came_[1] - V[1], came_[0] - V[0])
    put("FarmSign", *town_xz(key_, -52.0, 7.0), r=yaw_to(math.cos(in_), math.sin(in_)), col=1, cell=cell(vname_))
    sx_, sz_ = came_[0] + 6.0 * math.cos(in_ + 2.4), came_[1] + 6.0 * math.sin(in_ + 2.4)
    put("RoadSignSpeed", sx_, sz_, r=yaw_to(-math.cos(in_), -math.sin(in_)), col=1)

# --- show grounds: dressage arena (20 x 60), jump ring (40 x 70, one course), barrel pen (cloverleaf)
Dc = P["dressage"]
for (a, b) in [((-10, -30), (-10, 30)), ((-10, 30), (10, 30)), ((10, 30), (10, -30)), ((10, -30), (-10, -30))]:
    pa, pb = (Dc[0] + a[0], Dc[1] + a[1]), (Dc[0] + b[0], Dc[1] + b[1])
    fence_line(pa, pb, model="ArenaBoard", seglen=2.0, gap=(8.6, 11.4) if a == (10, -30) else None)
# each letter stands square to its rail, facing into the arena (B1879)
for L_, (lx, lz) in zip("AKEHCMBF", [(0, -31.5), (-11.5, -24), (-11.5, 0), (-11.5, 24), (0, 31.5), (11.5, 24), (11.5, 0), (11.5, -24)]):
    put("ArenaLetter", Dc[0] + lx, Dc[1] + lz, r=yaw_to(-lx, -lz if lx == 0 else 0), col=1, cell=cell("#" + L_))
put("JudgeBox", Dc[0], Dc[1] + 36, r=180, col=1)
Jc = P["jump"]
jc = [(-20, -35), (20, -35), (20, 35), (-20, 35)]
for i in range(4):
    a, b = jc[i], jc[(i + 1) % 4]
    fence_line((Jc[0] + a[0], Jc[1] + a[1]), (Jc[0] + b[0], Jc[1] + b[1]), gap=(30, 38) if i == 3 else None)
# A jumping course built like a real one (user, Dec 25 and 27: "jumping fences are not logically positioned"; B1578):
# three straight lines of two fences, four or five canter strides apart, with a wide turn round the end of the ring
# between them. This is course 0 of Ranch.JumpCourse, which lays out a new one for each round; jump_courses.py draws and
# checks them all. go_ = the way the rider goes, degrees clockwise from north. The fences' planted front faces the rider.
COURSE = [("JumpVertical", 13.5, -9, 0), ("JumpOxer", 13.5, 9, 0), ("JumpVertical", -13.5, 10.8, 180),
          ("JumpOxer", -13.5, -10.8, 180), ("JumpVertical", 5.14, -8.21, 329), ("JumpOxer", -4.14, 7.21, 329)]
for n_, (m, lx, lz, go_) in enumerate(COURSE):
    put(m, Jc[0] + lx, Jc[1] + lz, r=go_ + 180, col=3)       # col 3: a Ranch.RanchJump with its rail collider
    a_ = math.radians(go_)                                     # its number: at the rider's right, a little before the fence
    put("JumpNumber%d" % (n_ + 1), Jc[0] + lx + 3.0 * math.cos(a_) - 0.7 * math.sin(a_),
        Jc[1] + lz - 3.0 * math.sin(a_) - 0.7 * math.cos(a_), r=go_ + 180, col=0)
put("JumpStart", Jc[0] + 13.5, Jc[1] + -22, r=180, col=0)
put("JumpFinish", Jc[0] + -9.03, Jc[1] + 15.36, r=329 + 180, col=0)
Bc = P["barrel"]
bcn = [(-17.5, -25), (17.5, -25), (17.5, 25), (-17.5, 25)]
for i in range(4):
    a, b = bcn[i], bcn[(i + 1) % 4]
    fence_line((Bc[0] + a[0], Bc[1] + a[1]), (Bc[0] + b[0], Bc[1] + b[1]), gap=(14, 21) if i == 0 else None)
for lx, lz in [(-8, 4), (8, 4), (0, 18)]:
    put("Barrel", Bc[0] + lx, Bc[1] + lz, col=1)

# --- racetrack: white inner and outer rails around the dirt oval, a grandstand on the south side
Rc, (rx_, rz_) = P["racetrack"], P["racetrackR"]
for off, gapdeg in ((-6.5, (80, 100)), (6.5, (78, 102))):           # the gate is on the north side, on the avenue
    ax_, az_ = rx_ + off, rz_ + off
    n = int(2 * math.pi * math.sqrt((ax_ ** 2 + az_ ** 2) / 2) / 3.0)
    pts = [(Rc[0] + ax_ * math.cos(2 * math.pi * i / n), Rc[1] + az_ * math.sin(2 * math.pi * i / n)) for i in range(n + 1)]
    for i in range(n):
        deg = 360.0 * (i + 0.5) / n
        lo, hi = gapdeg
        if (lo <= deg <= hi) or (lo < 0 and deg >= 360 + lo) or (lo > hi and (deg >= lo or deg <= hi)):
            continue
        (x0, z0), (x1, z1) = pts[i], pts[i + 1]
        Ls = math.hypot(x1 - x0, z1 - z0)
        put("TrackRail", (x0 + x1) / 2, (z0 + z1) / 2, r=yaw_to(x1 - x0, z1 - z0) - 90, s=[Ls / 3.0, 1, 1], col=1)
put("Grandstand", Rc[0], Rc[1] - rz_ - 15, r=0, col=2)

# Named empty markers for the ranch thread's timed shows (race and barrel rounds): face = yaw of the marker's forward.
def marker(name, x, z, face=0.0):
    return {"name": name, "x": round(x, 2), "y": round(ground(x, z), 2), "z": round(z, 2), "face": face}
# Names on the player's map (shown once that part of the map is uncovered). The sea city is flagged hidden: it is
# drawn only after the player has been inside it.
map_places = [{"name": n, "x": float(P[k][0]), "z": float(P[k][1]), "hidden": k == "mercity"} for n, k in [
    ("Your Ranch", "ranch"), ("Town", "town"), ("Heather's Farm", "farm_heather"), ("Arianna's Farm", "farm_arianna"),
    ("Liz's Farm", "farm_liz"), ("Willow's Farm", "farm_willow"), ("Dressage Arena", "dressage"), ("Jump Ring", "jump"),
    ("Racetrack", "racetrack"), ("Barrel Pen", "barrel"), ("Beach", "beach"), ("Forest", "forest"),
    ("Dark Forest", "darkForest"), ("Cave", "cave"), ("Gem Mine", "mine"), ("City", "city"), ("Desert", "desert"),
    ("Tundra", "tundra"), ("Sea City", "mercity")]]
# Regions are found by stepping inside them (B675, user Dec 23): their rough radius goes with the place.
REGION_R = {"Forest": 640.0, "Dark Forest": 820.0, "Desert": 900.0, "Tundra": 1050.0, "City": 750.0, "Beach": 120.0}
for mp_ in map_places:
    if mp_["name"] in REGION_R:
        mp_["r"] = REGION_R[mp_["name"]]
# All caves are marked on the map from the start with the same marker (B345). The first cave keeps the data name
# "Cave" (other code looks it up) and shows a name like the rest, so nothing tells the caves apart.
for mp_ in map_places:
    if mp_["name"] == "Cave":
        mp_["cave"], mp_["label"] = True, "Mossy Cave"
    if mp_["name"] == "Town":                 # user, Dec 25, 2026 (B1478): "Main town should be called Wild Oaks now";
        mp_["label"] = "Wild Oaks"            # the data name stays "Town", which other code looks up
# Appended after the sea city so the saved "found places" bits keep their meaning (WorldMap stores them by index).
map_places += [{"name": label_, "x": float(mouth_[0]), "z": float(mouth_[1]), "hidden": False, "cave": True} for _k, label_, mouth_, _y in CAVES if _k not in ("cave_gem", "cave_quarry")]
map_places += [{"name": name_, "x": float(c_[0]), "z": float(c_[1]), "hidden": False} for _k, name_, c_, _y, _p in HOMES[:10]]
map_places += [{"name": "Winter Village", "x": P["village_winter"][0], "z": P["village_winter"][1], "hidden": False},
               {"name": "Desert Village", "x": P["village_desert"][0], "z": P["village_desert"][1], "hidden": False}]
markers = [marker("RaceStart", Rc[0], Rc[1] - rz_, 90.0),          # finish line before the grandstand; counter-clockwise
           marker("RaceCenter", Rc[0], Rc[1]),
           marker("BarrelStart", Bc[0], Bc[1] - 25.0, 0.0),        # the pen's gate (south side), facing in
           marker("Barrel 1", Bc[0] + 8, Bc[1] + 4), marker("Barrel 2", Bc[0] - 8, Bc[1] + 4),
           marker("Barrel 3", Bc[0], Bc[1] + 18)]

# Lanes across the ranch tile from its drive (Unity (0, 16)) to the three world road heads. WorldTown paints them
# into the ranch terrain at build time (dirt layer, grass cleared). Routed clear of the ranch trees and fences.
LANES = [[[0, 16], [60, 20], [130, 14], [210, 18], [270, 14], [306, 18]],
         [[0, 16], [-12, 32], [-30, 46], [-80, 50], [-132, 48], [-205, 116], [-276, 184], [-306, 196]],
         [[0, 16], [-24, 20], [-52, -4], [-88, -4], [-112, -16], [-156, -64], [-158, -96], [-164, -118], [-162, -134], [-148, -150], [-146, -166], [-140, -178], [-140, -212], [-116, -236], [-118, -264], [-150, -306]]]
# --- pass 3 landmarks: gem mine (timber headframe by the city road), the cave mouth in the NW, the city in the NE
Mn = P["mine"]
m_al = (0.618, 0.786)                                          # the road's direction through the mine
m_pp = (-m_al[1], m_al[0])                                     # to the road's left (north-west)
m_y = ground(*Mn)
hf = (Mn[0] + m_pp[0] * 24 + m_al[0] * 5, Mn[1] + m_pp[1] * 24 + m_al[1] * 5)   # clear of the path to the mine, which its winding house half covered
put("MineHeadframe", hf[0], hf[1], r=yaw_to(-m_pp[0], -m_pp[1]), col=1, y=m_y)
for along, back, turn in ((-21, 20, 0), (20, 26, 90)):
    put("MineShed", Mn[0] + m_pp[0] * back + m_al[0] * along, Mn[1] + m_pp[1] * back + m_al[1] * along,
        r=yaw_to(-m_pp[0], -m_pp[1]) + turn, col=1, y=m_y)
for dist in (6.0, 12.0):
    put("MineTrack", hf[0] - m_pp[0] * dist, hf[1] - m_pp[1] * dist, r=yaw_to(*m_pp) - 90.0, col=2, y=m_y + 0.02)
for dist in (5.2, 9.4, 13.0):
    put("OreCart", hf[0] - m_pp[0] * dist, hf[1] - m_pp[1] * dist, r=yaw_to(*m_pp), col=1, y=m_y + 0.2)
put("FarmSign", Mn[0] + m_pp[0] * 7 - m_al[0] * 8, Mn[1] + m_pp[1] * 7 - m_al[1] * 8, r=yaw_to(-m_pp[0], -m_pp[1]), col=1,
    y=m_y, cell=cell("Gem Mine"))
signpost(Mn[0] - m_pp[0] * 7 + m_al[0] * 6, Mn[1] - m_pp[1] * 7 + m_al[1] * 6,
         [("City", P["city"], (3043, 2750)), ("Arianna's Farm", P["farm_arianna"], (1950, 1700))])

Cv = P["cave"]
put("CaveMouth", Cv[0] + 16, Cv[1], r=90, col=2, y=ground(*Cv) - 0.35)      # the mouth looks east, up the trail
# A quiet clue for those who walk up to it (B402): a faint sea-green glow far back in the tunnel and bits of coral
# washed up at the mouth. Nothing on the map or the signs says more than "Mossy Cave".
put("MerLamp", Cv[0] + 16 - 7.3, Cv[1] + 1.3, r=0, s=0.45, col=0, y=ground(*Cv) - 0.2)
for dx_, dz_, r_ in ((4.5, 2.6, 20), (6.0, -2.9, 140), (9.0, 3.4, 250)):
    put("Coral", Cv[0] + 16 + dx_, Cv[1] + dz_, r=r_, s=0.22, col=0, dy=-0.05)
# More caves (B343): the same rock outcrop, turned and sized differently, with no passage. Nothing tells them apart
# from the one that leads to the sea city.
for k_, (key_, label_, mouth_, yaw_) in enumerate(CAVES):
    # open behind, at full size so its tunnel meets the cave beyond (B524)
    if key_ != "cave_quarry":                       # the quarry's gallery has its own portal of cut stone (B1679)
        put("CaveMouthOpen", mouth_[0], mouth_[1], r=yaw_, col=2, y=ground(*P[key_]) - 0.35)
    put("CaveSystem%d" % (k_ + 1), mouth_[0], mouth_[1], r=yaw_, col=2, y=CAVE_FLOOR[key_] - 0.03,
        cell=cell("Gem Mine") if key_ == "cave_gem" else cell("Old Quarry") if key_ == "cave_quarry" else -1)      # the name board over the portal

Ct = P["city"]
c_y = ground(*Ct)
rng_c = np.random.default_rng(77)
CELL = 74.0
LOW, MID, TALL = ["CityLow1", "CityLow2", "CityLow3"], ["CityMid1", "CityMid2", "CityMid3"], ["CityTower1", "CityTower2", "CityTower3"]
n_city = 0
n_blocks, n_parks = 0, 0
for ci_ in range(-14, 15):
    for cj_ in range(-14, 15):
        bx_, bz_ = Ct[0] + ci_ * CELL, Ct[1] + cj_ * CELL
        dc = math.hypot(bx_ - Ct[0], bz_ - Ct[1])
        if float(city_sd_at(bx_, bz_)) > -45:          # whole blocks only, inside the city's edge
            continue
        n_blocks += 1
        # Lawns and the canal have no paved block, but the streets round them do run by (B1867): their half of the street.
        if (ci_, cj_) in CENTRAL_PARK:                # a corner each, its two streets at local +x and +z
            put("CityLawnCorner", bx_, bz_, r={(4, 4): 0.0, (4, 3): 90.0, (3, 3): 180.0, (3, 4): 270.0}[(ci_, cj_)], col=2, y=c_y + 0.05)
            continue
        if (ci_, cj_) in CANAL_BLOCKS:
            put("CityCanalBlock" if ci_ == -5 else "CityCanalEnd", bx_, bz_, r=180.0 if ci_ == -4 else 0.0, col=2, y=c_y + 0.05)
        elif (ci_, cj_) in CITY_PARKS:
            put("CityLawnBlock", bx_, bz_, col=2, y=c_y + 0.05)
        if (ci_, cj_) in CITY_PARKS:                  # a small park now and then, away from downtown
            for ox_ in (-12.0, 12.0):
                if (ci_, cj_) in CANAL_BLOCKS:            # by the canal: on the quay, looking at the water (B1061)
                    put("Bench", bx_ + ox_, bz_ + 15.0, r=180.0, col=1, y=c_y + 0.2)
                    continue
                put("Bench", bx_ + ox_, bz_, r=90.0 if ox_ < 0 else -90.0, col=1, y=c_y + 0.2)
            n_parks += 1
            continue
        if (ci_, cj_) not in CANAL_BLOCKS:            # the canal blocks have their own quays (B1061)
            put("CityBlock", bx_, bz_, col=1, y=c_y + 0.05)
        # Street lamps on two opposite corners of every paved block (B756): along each street that is a lamp about
        # every 37 m, on alternating sides. They light up after dark (World.WorldLamps).
        for sg_ in (-1.0, 1.0):
            if ((ci_, cj_) if sg_ > 0 else (ci_ - 1, cj_ - 1)) in DOUBLE_GROUNDS:   # B1662: not in the middle of one place's grounds
                continue
            if (ci_, cj_) == (-5, 6) and sg_ > 0:              # the arena's stables stand on this corner
                continue
            put("StreetLamp", bx_ + sg_ * 29.1, bz_ + sg_ * 29.1, r=45.0 if sg_ > 0 else 225.0, col=1, y=c_y + 0.25)
        if (ci_, cj_) in CITY_MARKET_BLOCKS + CITY_ARENA + (CITY_HALL, CITY_HORSE_BLOCK) or (ci_, cj_) in LANDMARK_BLOCKS:   # market, horse market (B409), more places (B510), landmarks
            continue
        if math.hypot(ci_ - OLD_TOWN[0], cj_ - OLD_TOWN[1]) < 1.6:      # Old Town: a full row of low old buildings
            picks = [(sx * 15.0, sz * 15.0, LOW) for sx in (-1, 1) for sz in (-1, 1)]
        elif dc < 260 or (ci_ in (1, 2) and cj_ in (0, 1)):
            picks = [(0.0, 0.0, TALL)] if rng_c.random() < 0.7 else [(-15.0, -15.0, MID), (14.0, 14.0, TALL)]
        elif dc < 620:
            picks = [(sx * 15.0, sz * 15.0, MID if rng_c.random() < 0.65 else LOW)
                     for sx in (-1, 1) for sz in (-1, 1) if rng_c.random() < 0.7]
        else:
            picks = [(sx * 15.0, sz * 15.0, LOW) for sx in (-1, 1) for sz in (-1, 1) if rng_c.random() < 0.6]
        for ox, oz, kind in picks:
            m_, r_ = kind[int(rng_c.integers(0, 3))], 90.0 * int(rng_c.integers(0, 4))
            if (ci_, cj_) in CANAL_BLOCKS:                # the canal runs through here (the draws stay, so the rest of the city keeps its buildings)
                continue
            if (ci_, cj_) in CITY_HORSE_BLOCKS or (ci_, cj_) in LATE_LANDMARKS.values():          # the horse market grounds (B1080): drawn, not built, likewise
                continue
            put(m_, bx_ + ox, bz_ + oz, r=r_, col=1, y=c_y + 0.2)
            n_city += 1
print("city blocks", n_blocks, "parks", n_parks, "buildings", n_city)
# The canal pieces (B1061): a quay block each side of the Canal Bridge, ending in culverts, and the two cross streets
# on stone road bridges. Rowboats tied up at the quays; the water is a ribbon like the rivers (horses drink there).
for ci_, model_, yaw_ in ((-6, "CanalEnd", 180.0), (-4, "CanalEnd", 0.0)):          # the culverts at the far ends (B1867: they stood against the bridge)
    bx_, _bz = city_block_xz(ci_, CANAL_ROW)
    put(model_, bx_, CANAL_Z, r=yaw_, col=2, y=c_y + 0.26)
for sx_ in (city_block_xz(-6, 0)[0] + 37.0, city_block_xz(-5, 0)[0] + 37.0):
    put("CanalStreetBridge", sx_, CANAL_Z, col=2, y=c_y + 0.02)
for bx_, dz_, yaw_ in ((city_block_xz(-6, 0)[0] + 14.0, -9.6, 84.0), (city_block_xz(-4, 0)[0] - 11.0, 9.4, 265.0), (city_block_xz(-4, 0)[0] + 2.0, 9.6, 272.0)):
    put("Rowboat", bx_, CANAL_Z + dz_, r=yaw_, col=1, y=c_y - 0.86)
# Lamps along both quays of the end blocks, with planters between them (B1061 second pass).
for ci_ in (-6, -4):
    bx_ = city_block_xz(ci_, 0)[0]
    for k_ in range(4):
        x_ = bx_ - 22.5 + 15.0 * k_
        for sz_ in (-1, 1):
            put("StreetLamp", x_, CANAL_Z + sz_ * 14.4, r=0.0 if sz_ < 0 else 180.0, col=1, y=c_y + 0.26)
            if k_ < 3:
                put("Planter", x_ + 7.5, CANAL_Z + sz_ * 14.2, col=1, y=c_y + 0.26)
CANAL_RIBBON = {"flat": [float(round(v_, 2)) for x_ in np.linspace(CANAL_X[0] + 0.6, CANAL_X[1] - 0.6, 12) for v_ in (x_, c_y - 0.98, CANAL_Z, 11.4)]}
# Two of the shop thread's walk-in buildings stand in for a filler building (PR 485): the downtown office tower and
# the Old Town tavern take the place of the tower and the low house the city grid puts on those lots.
for q_ in props:
    for old_, new_, (qx_, qz_) in (("CityTower3", "LM_DowntownTower", (P["city"][0] + 15.0, P["city"][1] + 15.0)),
                                   ("CityLow1", "LM_OldTownHall", (city_block_xz(*OLD_TOWN)[0] - 15.0, city_block_xz(*OLD_TOWN)[1] - 15.0))):
        if q_["m"] == old_ and abs(q_["x"] - qx_) < 0.5 and abs(q_["z"] - qz_) < 0.5:
            q_["m"] = new_
            q_["y"] = round(q_["y"] + 0.06, 3)                # its floor sits on the paving top
            q_["col"] = 2                                     # its own mesh collider, so the doors are open (the filler's box filled it)
# City landmarks (B674): found on the map like every other place (WorldMap shows a place once it has been seen).
Cp = (P["city"][0] + 3.5 * CITY_CELL, P["city"][1] + 3.5 * CITY_CELL)           # Central Park
put("Fountain", Cp[0], Cp[1], col=2, y=c_y + 0.05)
for k_ in range(8):
    th_ = 2 * math.pi * (k_ + 0.5) / 8
    put("StreetLamp", Cp[0] + 13 * math.cos(th_), Cp[1] + 13 * math.sin(th_), r=math.degrees(-th_) + 90, col=1, y=c_y + 0.05)
    put("Bench", Cp[0] + 17 * math.cos(th_), Cp[1] + 17 * math.sin(th_), r=math.degrees(-th_) - 90, col=1, y=c_y + 0.05)
for k_ in range(4):
    put("FlowerPot", Cp[0] + 8 * math.cos(math.pi / 2 * k_), Cp[1] + 8 * math.sin(math.pi / 2 * k_), col=1, y=c_y + 0.07)
Ch = city_block_xz(*CITY_HALL)                                                # City Hall: clock tower on a cobbled plaza
put("PlazaCobble", Ch[0], Ch[1], col=2, y=c_y + 0.16)
put("LM_CityHall", Ch[0], Ch[1] + 12, r=180, col=2, y=c_y + 0.26)  # the walk-in City Hall (PR 485) fronts the plaza
put("ClockTower", Ch[0] + 24, Ch[1] - 22, r=180, col=2, y=c_y + 0.16)
for ox_ in (-14.0, 14.0):
    put("Bench", Ch[0] + ox_, Ch[1] - 20, r=180, col=1, y=c_y + 0.16)
    rng_c.integers(0, 3)                                                 # keeps the city's other random picks as they were
Ca = (P["city"][0] - 4.5 * CITY_CELL, P["city"][1] + 5.5 * CITY_CELL)          # City Arena: a show ring with stands
put("LM_CityArena", Ca[0], Ca[1], r=180, col=2, y=c_y + 0.26)             # ring, stands, gateway and lawns in one model (B1674)
put("LM_ArenaHall", Ca[0], Ca[1] + 60, r=180, col=2, y=c_y + 0.26)        # the arena's stables and cafe face the ring
put("LM_ParkPavilion", Cp[0], Cp[1] - 48, r=0, col=2, y=c_y + 0.05)       # the park cafe looks up the lawn at the fountain
LM_DOOR = {r_["m"]: r_["door"][1] for r_ in json.load(open(os.path.join(OUT, "landmarks.json")))["landmarks"] if "door" in r_} \
    if os.path.exists(os.path.join(OUT, "landmarks.json")) else {}
landmark_doors = []                                    # entrances for the people thread (props.json "landmarks")
for model_, name_, (li_, lj_), n_ in LANDMARKS:
    lx_, lz_ = city_block_xz(li_ + (n_ - 1) / 2, lj_ + (n_ - 1) / 2)
    face_ = 180.0 if lj_ > 0 else 0.0                      # fronts look back toward downtown
    put(model_, lx_, lz_, r=face_, col=2, y=c_y + 0.26)     # on the paving top (CityBlock plate top is c_y + 0.25)
    dx_, dz_ = local((lx_, lz_), face_, 0.0, LM_DOOR.get(model_, 26.0 * n_))
    landmark_doors.append({"name": name_, "model": model_, "x": round(float(lx_), 2), "z": round(float(lz_), 2),
                           "doorX": round(float(dx_), 2), "doorZ": round(float(dz_), 2), "face": face_, "blocks": n_})
    if model_ in ("LmEquestrian",):                       # the outdoor ring is fenced
        ox_, oz_ = local((lx_, lz_), face_, -18.0, 24.0)
        cs_ = [local((ox_, oz_), face_, u_, v_) for u_, v_ in ((-32, -22), (32, -22), (32, 22), (-32, 22))]
        for k_ in range(4):
            fence_line(cs_[k_], cs_[(k_ + 1) % 4], gap=(4.0, 8.0) if k_ == 0 else None)
    if model_ in ("LmMuseum", "LmLibrary", "LmCourthouse", "LmTheater", "LmHospital", "LmMonument"):
        for u_ in (-14.0, 14.0):
            lpx_, lpz_ = local((lx_, lz_), face_, u_, 26.0)
            put("StreetLamp", lpx_, lpz_, r=face_, col=1, y=c_y + 0.2)
put("LmBandshell", Cp[0], Cp[1] + 52.0, r=180.0, col=2, y=c_y + 0.05)
for model_, name_, (lx_, lz_), face_ in (("LM_CityHall", "City Hall", (Ch[0], Ch[1] + 12), 180.0),
                                        ("LM_ArenaHall", "City Arena Stables", (Ca[0], Ca[1] + 60), 180.0),
                                        ("LM_ParkPavilion", "Central Park Pavilion", (Cp[0], Cp[1] - 48), 0.0)):
    dx_, dz_ = local((lx_, lz_), face_, 0.0, LM_DOOR.get(model_, 10.0))
    landmark_doors.append({"name": name_, "model": model_, "x": round(float(lx_), 2), "z": round(float(lz_), 2),
                           "doorX": round(float(dx_), 2), "doorZ": round(float(dz_), 2), "face": face_, "blocks": 1})
CITY_LANDMARKS = [("Central Park", Cp), ("City Hall", Ch), ("City Arena", Ca), ("Downtown", (P["city"][0] + 37.0, P["city"][1] + 37.0)),
                  ("Old Town", city_block_xz(*OLD_TOWN))]
_lm_at = [(name_, city_block_xz(li_ + (n_ - 1) / 2, lj_ + (n_ - 1) / 2)) for _m, name_, (li_, lj_), n_ in LANDMARKS if _m not in LATE_LANDMARKS]
CITY_LANDMARKS += _lm_at[:25] + [("Bandshell", (Cp[0], Cp[1] + 52.0))] + _lm_at[25:]   # saved found-bits keep their order
# Main Street (B519; was a market square with stores facing four ways, B409/B510): the city's stores stand side by
# side along one street a block south-west of the center, facing each other across it like a real shopping street,
# with sidewalks, lamps and benches, and city buildings behind them. The Grand Hotel closes the street's east end and
# the horse market's yard lies behind its store.
my_ = c_y + 0.2
zs_ = Ct[1] - 1.5 * CELL                              # the street's center line
slots_ = [Ct[0] + bi_ * CELL + o_ for bi_ in (-2, -1) for o_ in (-19.5, -6.5, 6.5, 19.5)]   # street furniture spacing
street_store_xz = {}
for side_, _bi, row_ in CITY_STORES:                  # B1090: city buildings wall to wall (CITY_STORE_X)
    face_ = 180.0 if side_ > 0 else 0.0              # storefronts look across the street
    z_ = zs_ + side_ * 16.0                           # every front on the same building line, 11 m from the center
    for model_, name_ in row_:
        x_ = CITY_STORE_X[model_][0]
        store(model_, name_, x_, z_, face_, my_, "city_market")
        street_store_xz[name_] = (x_, z_)
for side_ in (-1, 1):
    face_ = 180.0 if side_ > 0 else 0.0
    for x_ in slots_[:-1]:
        lx_ = clear_of_doors(x_ + 6.5, side_)
        put("StreetLamp", lx_, zs_ + side_ * 9.2, r=face_, col=1, y=my_)
        if int(x_ + 6.5) % 2 == 0:
            put("Barrel", clear_of_doors(lx_ + 1.8, side_), zs_ + side_ * 9.6, r=face_, col=1, y=my_)
for tx_, tz_ in CITY_STREET_TREES:
    put("TreeGrate", tx_, tz_, r=0.0, col=0, y=c_y + 0.26)
for x_ in slots_:
    for side_ in (-1, 1):
        put("Planter", clear_of_doors(x_ - 3.4, side_), zs_ + side_ * 8.6, r=0.0, col=1, y=my_)
for cx_ in (Ct[0] - 2.5 * CELL + 8.5, Ct[0] - 1.5 * CELL - 8.5, Ct[0] - 1.5 * CELL + 8.5, Ct[0] - 0.5 * CELL - 8.5):
    put("Crosswalk", cx_, zs_, r=90.0, col=0, y=c_y + 0.11)              # across Main Street at each corner
# Cars parked along both curbs of Main Street (B521), one per store front with a few gaps, clear of the crosswalks.
CITY_PAINTS = ["VehCar_silver", "VehCar_navy", "VehCar_white", "VehTruck_gray", "VehCar_black", "VehCar_maroon",
               "VehCar_tan", "VehTruck_white", "VehCar_sage", "VehTruck_red"]
rng_v = np.random.default_rng(21)
n_cars = 0
# the city jobs' hitch rails (Ida's Horse Feed, Vera's Vet Clinic, the police station): no car parked in front of
# a tied horse (city jobs thread, Dec 24: a parked SUV hid the delivery horse at Ida's)
HITCH_RAILS = [(3303.0, 3245.6), (3278.0, 3232.4), (3226.0, 3393.0), (3220.0, 3393.0)]
for side_ in (-1, 1):
    for i_, x_ in enumerate(slots_):
        # between two store doors, not across one (the door probe, run 51338868053), and clear of the crosswalks
        if i_ % 4 == 3 or rng_v.random() < 0.2:
            continue
        cx_ = clear_of_doors(x_ + 6.5 + float(rng_v.uniform(-0.6, 0.6)), side_, 3.2)
        cz_ = zs_ + side_ * 5.9
        if any(math.hypot(cx_ - hx, cz_ - hz) < 4.5 for hx, hz in HITCH_RAILS):
            continue
        put(CITY_PAINTS[n_cars % len(CITY_PAINTS)], cx_, cz_,
            r=-90.0 if side_ > 0 else 90.0, col=1, y=c_y + 0.10)
        n_cars += 1
print("city parked cars", n_cars)
# Traffic signals, street name signs, hydrants and litter bins (B521) at Main Street's three corners.
for k_, ix_ in enumerate((Ct[0] - 2.5 * CELL, Ct[0] - 1.5 * CELL, Ct[0] - 0.5 * CELL)):
    corners_ = [(7.6, -7.6, 0.0), (-7.6, 7.6, 180.0)] + ([(7.6, 7.6, -90.0), (-7.6, -7.6, 90.0)] if k_ == 1 else [])
    for ox_, oz_, r_ in corners_:
        # col 2: the pole and arm as they are. As one box (col 1) the mast arm's 4.6 m reach became an unseen wall across the lane (B1962).
        put("TrafficLight", ix_ + ox_, zs_ + oz_, r=r_, col=2, y=my_)
    sx_, sz_ = ix_ + 8.0, zs_ + 9.4
    put("StreetSign", sx_, sz_, r=0.0, col=1, y=my_, cell=cell("@Main St"))
    put("StreetBlade", sx_, sz_, r=90.0, col=0, y=my_, cell=cell(("@2nd Ave", "@3rd Ave", "@4th Ave")[k_]))
for x_ in slots_[1::2]:
    for side_ in (-1, 1):
        put("FireHydrant", clear_of_doors(x_ - 9.0, side_), zs_ + side_ * 7.5, r=0.0, col=1, y=my_)
for x_ in slots_[::2]:
    for side_ in (-1, 1):
        put("TrashCan", clear_of_doors(x_ + 7.6, side_), zs_ + side_ * 7.8, r=0.0, col=1, y=my_)
for k_, x_ in enumerate(slots_):
    put("ManholeCover", x_ + 3.0, zs_ + (1.8 if k_ % 2 else -2.2), r=0.0, col=0, y=c_y + 0.105)
    if k_ % 2 == 0:
        put("StormDrain", x_ - 6.5, zs_ + (6.75 if k_ % 4 else -6.75), r=0.0, col=0, y=c_y + 0.104)
    if k_ % 3 == 1:
        put("AsphaltPatch", x_ - 2.0, zs_ + (3.2 if k_ % 2 else -3.4), r=float(30 * k_), col=0, y=c_y + 0.103)
for sz_ in (-8.5, 8.5):
    put("Crosswalk", Ct[0] - 1.5 * CELL, zs_ + sz_, r=0.0, col=0, y=c_y + 0.11)   # across the side street
# city buildings on the back halves of the street's blocks
for bi_, bj_ in ((-2, -1), (-1, -1), (-2, -2), (-1, -2)):
    bx_, bz_ = Ct[0] + bi_ * CELL, Ct[1] + bj_ * CELL
    back_ = 1 if bj_ == -1 else -1
    for ox_ in (-15.0, 15.0):
        put(MID[int(rng_c.integers(0, 3))], bx_ + ox_, bz_ + back_ * 16.0, r=180.0 if back_ < 0 else 0.0, col=1, y=c_y + 0.2)
Mk = (Ct[0] - 1.5 * CELL, zs_)
# The City Horse Market stands on the city's south-west edge, on the corner where the road from the country comes in
# (user, Dec 23: "city horse market should be more on the sw edge of the city than it is now"). Since B1080 (user,
# Dec 24: "city horse market needs to be MUCH bigger and more substantial") it is market grounds on a 2 x 2 group of
# blocks: one model, LM_HorseMarket (Tools/world/build_horse_market.py), holds the gate where the road ends, the sale
# hall with its auction ring, two stable barns, four paddocks, a try-out arena, a round pen, the farrier's shed, the hay
# barn, wash racks, the bunkhouse and parked trailers; the dealer's store stands just inside the gate as the market
# office (its ShopDoor opens the horse list). hm(bx, by) turns the model's own Blender x, y into world x, z.
HMc = city_block_xz(CITY_HORSE_BLOCKS[0][0] + 0.5, CITY_HORSE_BLOCKS[0][1] + 0.5)
HM_YAW = -90.0                                           # the model's front (its gate) faces west, toward the road
hm_y = c_y + 0.26                                        # on the paving top, like the landmarks
def hm(bx, by):
    return local(HMc, HM_YAW, -bx, -by)
put("LM_HorseMarket", HMc[0], HMc[1], r=HM_YAW, col=2, y=hm_y)
Hx_, Hz_ = hm(-14.0, -50.0)
store("Shop_Horse", "City Horse Market", Hx_, Hz_, 180.0, hm_y, "city_market")
Hm = (Hx_, Hz_)
for k_, by_ in enumerate((-58.0, -44.0, -30.0, -16.0, -2.0, 12.0)):     # lamps along the drive, lit after dark
    bx_ = 5.6 if k_ % 2 else -5.6
    put("StreetLamp", *hm(bx_, by_), r=0.0 if bx_ > 0 else 180.0, col=1, y=hm_y)
for bx_, by_ in ((-6.5, -30.0), (-6.5, -2.0), (6.2, -40.0), (6.2, -12.0), (-6.5, 18.0)):   # hitching rails by the drive
    put("HitchRail", *hm(bx_, by_), r=0.0, col=1, y=hm_y)
for bx_, by_ in ((-6.8, -22.0), (6.4, -26.0), (6.4, 4.0), (24.5, 15.0), (-14.0, 20.0)):   # water troughs
    put("WaterTrough", *hm(bx_, by_), r=0.0, col=1, y=hm_y)
# Heavy-duty pickups hitched to the trailers in the model (B1979: "For horse trailers, incorporate more heavy duty trucks
# hauling them"); they are half a meter longer behind the cab than the town pickups, so they stand that much farther on.
for (bx_, by_, tr_), hd_ in zip(((-44.7, -56.0, 180.0), (-44.7, -48.0, 180.0), (-32.7, -58.0, 180.0), (36.7, -58.0, 0.0),
                                 (36.7, -50.0, 0.0), (58.0, 22.2, 90.0)),
                                ("VehTruckHD_white", "VehTruckHS_gray", "VehTruckHS_red", "VehTruckHD_red", "VehTruckHS_white", "VehTruckHD_gray")):   # HD dual rear wheels, HS single ("Not all trucks should be dually")
    put(hd_, *hm(bx_, by_), r=tr_, col=1, y=hm_y)
for by_ in (34.0, 50.0):                                                # two jumps in the try-out arena
    put("JumpVertical", *hm(32.0, by_), r=90.0, col=3, y=hm_y)
for bx_, by_ in ((-9.0, -61.5), (9.0, -61.5), (-24.0, -34.5), (-24.0, -40.0)):  # flower barrels at the gate and the hall
    put("Barrel", *hm(bx_, by_), col=1, y=hm_y)
for bx_, by_ in ((-10.0, -33.0), (10.0, -32.0)):
    put("Bench", *hm(bx_, by_), r=90.0 if bx_ < 0 else -90.0, col=1, y=hm_y)
P["city_market"] = [float(Mk[0]), float(Mk[1])]
# The Grand Hotel at the east end of the street, on its own block, with a fountain in front.
Ho = (Ct[0], zs_ - 22.0)
put("Shop_Hotel", Ho[0], Ho[1], r=0, col=5, y=my_)
hx_, hz_ = local((Ho[0], Ho[1]), 0, 0.0, 5.24)
put("ShopSignBig", hx_, hz_, r=0, col=0, y=my_ + 4.78, cell=cell("Grand Hotel"))
hdx_, hdz_ = local((Ho[0], Ho[1]), 0, 0.0, 6.5)
inns.append({"name": "Grand Hotel", "x": round(hdx_, 2), "z": round(hdz_, 2), "y": round(my_, 2), "face": 0.0, "price": 15})
# No camping in the city (user, Dec 24: "cannot camp in the city - need to stay at hotels/horse markets/etc.",
# B1060): the Crown Hotel and the City Horse Market's bunkhouse take guests too.
for n_, price_ in (("Crown Hotel", 20),):
    _d = next((d_ for d_ in landmark_doors if d_["name"] == n_), None) or next(d_ for d_ in shop_doors if d_["name"] == n_)
    inns.append({"name": n_, "x": round(float(_d.get("doorX", _d["x"])), 2), "z": round(float(_d.get("doorZ", _d["z"])), 2),
                 "y": round(my_, 2), "face": round(float(_d["face"]), 1), "price": price_})
# The City Horse Market's guests sleep in its bunkhouse (B1080): the spot is on its porch, by the door onto the drive.
_bk = hm(15.6, -51.0)
inns.append({"name": "City Horse Market", "x": round(_bk[0], 2), "z": round(_bk[1], 2), "y": round(hm_y, 2), "face": 0.0, "price": 10})
put("Fountain", Ho[0], zs_ + 16.0, col=2, y=my_)
for k_ in range(6):
    th_ = 2 * math.pi * (k_ + 0.5) / 6
    put("StreetLamp", Ho[0] + 11 * math.cos(th_), zs_ + 16.0 + 11 * math.sin(th_), r=math.degrees(-th_) + 90, col=1, y=my_)
for ox_ in (-15.0, 15.0):
    put(MID[int(rng_c.integers(0, 3))], Ct[0] + ox_, Ct[1] - 2 * CELL - 16.0, r=180.0, col=1, y=c_y + 0.2)
P["city_hotel"] = [float(Ho[0]), float(Ho[1])]
signpost(3038.0, 2926.0, [("City Market", Mk, (3043.0, 3017.0)), ("Gem Mine", P["mine"], (3043, 2750))])   # outside the market gate
P["city_horse_yard"] = [round(v_, 2) for v_ in hm(-39.0, 40.0)]   # the paddock alley
# City places on the map once found, so they can be traveled to (B513); appended so earlier found-bits keep their index
map_places += [{"name": "City Market", "x": P["city_market"][0], "z": P["city_market"][1], "hidden": False},
               {"name": "City Horse Market", "x": float(Hm[0]), "z": float(Hm[1]), "hidden": False},
               {"name": "Grand Hotel", "x": P["city_hotel"][0], "z": P["city_hotel"][1], "hidden": False}]
map_places += [{"name": t_[1], "x": P[t_[0]][0], "z": P[t_[0]][1], "hidden": False} for t_ in TOWNS[:5]]   # small towns (B523)
_CITY_LANDMARKS_LATE = [{"name": n_, "x": float(c_[0]), "z": float(c_[1]), "hidden": False} for n_, c_ in CITY_LANDMARKS]

# --- the bigger world's new places (B676-B684, B688): what stands at the ends of the new roads
rng_cp = np.random.default_rng(688)
COUNTRY_PLACES = []                      # (map name, x, z, region radius or 0), appended last to the map places
def board(name, x, z, toward):
    put("FarmSign", x, z, r=yaw_to(toward[0] - x, toward[1] - z), col=1, cell=cell(name))
# Lighthouse on the headland (B683 pick 1), its door toward the lane, rocks below it.
Lh = P["lighthouse"]
lane_ = ROADS[22]["pts"]
put("Lighthouse", Lh[0], Lh[1], r=yaw_to(lane_[-2][0] - Lh[0], lane_[-2][1] - Lh[1]), col=2)   # door toward the lane's last bend (B1111)
board("Point Lookout Light", lane_[0][0] + 8, lane_[0][1] - 6, lane_[0])
for k_ in range(14):
    th_ = rng_cp.uniform(0, 2 * math.pi)
    x_, z_ = Lh[0] + math.cos(th_) * rng_cp.uniform(40, 120), Lh[1] + math.sin(th_) * rng_cp.uniform(40, 120)
    if 0 < SD[int((z_ + HALF) / D), int((x_ + HALF) / D)] < 30:
        put("BeachRock", x_, z_, r=float(rng_cp.uniform(0, 360)), s=float(rng_cp.uniform(1.2, 3.0)), col=1, dy=-0.2)
COUNTRY_PLACES.append(("Point Lookout Light", Lh[0], Lh[1], 0))
# Gull Harbor (B683 pick 2): the town's main street runs down to its harbor (B1668: the pier stood inside a bank): a
# pier with boats tied along it, a boat drawn up on the shore, net sheds, fish-drying racks and barrels.
_ga = town_axes("town_gull")[0]
hp_ = list(town_xz("town_gull", GULL_SHORE, 0.0))
hy_ = yaw_to(*_ga)
pier(hp_[0], hp_[1], hy_, 0.0)
for bu_, bv_, bt_ in ((-4.2, 12.0, 8), (4.3, 19.0, -6), (-4.4, 26.0, 14)):
    put("Rowboat", *local(hp_, hy_, bu_, bv_), r=hy_ + bt_, col=1, y=-0.05)
put("Rowboat", *local(hp_, hy_, 13.0, -9.0), r=hy_ + 160, col=1, dy=0.02)
for k_ in range(6):
    bx_, bz_ = local(hp_, hy_, (5.5, -5.5, 6.4, -6.6, 5.9, -5.2)[k_] + 0.05 * rng_cp.uniform(-12, 12), -rng_cp.uniform(4, 14))
    put("Barrel" if k_ % 3 else "LobsterPots", bx_, bz_, r=float(rng_cp.uniform(0, 360)), col=1)
for bu_, bv_ in ((-17.0, -18.0), (18.0, -20.0)):
    put("NetShed", *local(hp_, hy_, bu_, bv_), r=hy_ + 180, col=2)
for bu_ in (-9.5, 9.5):
    put("FishRack", *local(hp_, hy_, bu_, -20.0), r=hy_ + 90, col=1)
# The marsh (B683 pick 7): reeds in clumps, a boardwalk-like pier into a pool, a few dead snags.
Mh = P["marsh"]
_nr = 0
for k_ in range(260):
    x_, z_ = Mh[0] + rng_cp.uniform(-300, 300), Mh[1] + rng_cp.uniform(-300, 300)
    i_, j_ = int((z_ + HALF) / D), int((x_ + HALF) / D)
    if marsh_reeds[i_, j_] < 0.4 or road_d[i_, j_] < 8:
        continue
    _rr, _rs = float(rng_cp.uniform(0, 360)), float(rng_cp.uniform(1.1, 2.0))
    if marsh[i_, j_] < 0.4:
        continue                                                         # Gull Harbor's own ground (B1668)
    put("DuneGrass", x_, z_, r=_rr, s=_rs, col=0, dy=-0.05)
    _nr += 1
board("Saltmarsh", *local(ROADS[17]["pts"][2], 0, 9, 0), Mh)
COUNTRY_PLACES.append(("Saltmarsh", Mh[0], Mh[1], 300.0))
# Castle ruins on their knoll (B683 pick 4): a broken curtain wall round a court, two shattered towers (models: ruins_art.py,
# B1551). The gateway stands on the far side of the court from the lane, with the tall and the fallen lengths between.
RUIN_RING = {0: "RuinWallB", 1: "RuinWall", 2: "RuinWallC", 3: "RuinWallB", 5: "RuinWallC"}
Rn = P["ruins"]
for k_ in range(6):
    th_ = 2 * math.pi * k_ / 6 + 0.3
    if k_ == 4:
        continue                                                         # the fallen side, toward the lane
    x_, z_ = Rn[0] + 24 * math.cos(th_), Rn[1] + 24 * math.sin(th_)
    put(RUIN_RING[k_], x_, z_, r=math.degrees(-th_) + 90 + float(rng_cp.uniform(-6, 6)), col=2, dy=-0.3)
for th_ in (0.3 + math.pi / 6, 0.3 + 7 * math.pi / 6):
    rng_cp.uniform(0, 360)                                               # (keeps the places after this one where they were)
    put("RuinTower", Rn[0] + 27 * math.cos(th_), Rn[1] + 27 * math.sin(th_), r=yaw_to(-math.cos(th_), -math.sin(th_)), col=2, dy=-0.3)   # door to the court
board("Castle Ruins", ROADS[23]["pts"][0][0] - 8, ROADS[23]["pts"][0][1] + 6, Rn)
# Mirror Lake: a pier and a rowboat at the lane's end, benches to sit by the water.
Lkc = P["lake"]
_le_ = ROADS[27]["pts"][-1]
pier(Lkc[0] + LAKE_A - 2, Lkc[1], -90, LAKE_Y)
put("Rowboat", Lkc[0] + LAKE_A - 14, Lkc[1] + 9, r=-60, col=1, y=LAKE_Y - 0.05)
for k_ in (-1, 1):
    put("Bench", _le_[0] + 4, _le_[1] + 9 * k_, r=-90, col=1)
board("Mirror Lake", _le_[0] + 12, _le_[1] + 14, Lkc)
LATE_PLACES = [("Mirror Lake", Lkc[0], Lkc[1], 0)]         # the north (B711): after the country places, so found-bits keep their index
# The old quarry: a yard under stepped rock benches, with a shed, cart rails and cut stone lying about.
Qy = P["quarry"]
put("HomesteadShed", Qy[0] - 44, Qy[1] - 10, r=90, col=2)
_gk, _gmouth, _gyaw = next((i_, c_[2], c_[3]) for i_, c_ in enumerate(CAVES) if c_[0] == "cave_quarry")
_gfx, _gfz = math.sin(math.radians(_gyaw)), math.cos(math.radians(_gyaw))
put("RailTrack", _gmouth[0] + 7.2 * _gfx, _gmouth[1] + 7.2 * _gfz, r=_gyaw, col=1)          # out of the gallery onto the yard (B1679)
for k_ in range(2):
    put("RailTrack", Qy[0] - 46, Qy[1] + 12 + 12 * k_, r=0, col=1)                          # an old siding by the shed
def _quarry_way(x_, z_, by_=2.5):
    """True on the quarry's ramps, in its pit or before its gallery, where a loose rock would be in the way."""
    q_, a_ = math.hypot(x_ - Qy[0], z_ - Qy[1] - 20), math.degrees(math.atan2(z_ - Qy[1] - 20, x_ - Qy[0]))
    for r0_, a0_, a1_ in QUARRY_RAMPS:
        m_ = math.degrees((by_ + 6) / q_)
        if r0_ - by_ - 4 < q_ < r0_ + 7 + by_ and min(a0_, a1_) - m_ < a_ < max(a0_, a1_) + m_:
            return True
    return math.hypot(x_ - QUARRY_PIT[0], z_ - QUARRY_PIT[1]) < PIT_R + by_ + 1 or math.hypot(x_ - QUARRY_PIT[0] - PIT_R - 6, z_ - QUARRY_PIT[1]) < 13 + by_ or (abs(a_ - 118) < 12 and 45 < q_ < 92)
for k_ in range(26):
    th_ = rng_cp.uniform(0.15, math.pi - 0.15)
    rr_ = rng_cp.uniform(30, 125)
    x_, z_ = Qy[0] + math.cos(th_) * rr_, Qy[1] + 20 + math.sin(th_) * rr_
    r_, s_ = float(rng_cp.uniform(0, 360)), float(rng_cp.uniform(1.5, 4.0))
    if not _quarry_way(x_, z_, s_):
        put("QuarryRubble", x_, z_, r=r_, s=s_, col=1, dy=-0.25)
# The quarry at work: a derrick on the rim, swung out over the pit, and sawn blocks stacked round the yard, on the
# pit's floor and along the outer edge of the benches.
put("QuarryDerrick", QUARRY_PIT[0] + PIT_R + 2.5, QUARRY_PIT[1] + 3.0, r=yaw_to(-1.0, -0.1), col=2)
for bx_, bz_, r_ in ((-41, -21, 20), (-45, -12, 95), (41, -22, 60), (47, -14, 10), (24, -41, 80), (4, 5, 30), (-9, 11, 110), (15, -3, 150), (-24, 28, 140)):
    put("QuarryBlocks", QUARRY_PIT[0] + bx_, QUARRY_PIT[1] + bz_, r=float(r_), col=2)
for a_, q_ in ((78, 86), (66, 86.5), (90, 105), (112, 105), (76, 123.5), (104, 124)):
    x_, z_ = Qy[0] + math.cos(math.radians(a_)) * q_, Qy[1] + 20 + math.sin(math.radians(a_)) * q_
    put("QuarryBlocks", x_, z_, r=90.0 - a_, col=2)
# A fishing spot on the river (B677): a bench, a campfire and a rowboat on the bank a third of the way down.
_fk = len(RX) // 3
_ftx, _ftz = RX[_fk + 2] - RX[_fk - 2], RZ[_fk + 2] - RZ[_fk - 2]
_fl = math.hypot(_ftx, _ftz)
_fnx, _fnz = -_ftz / _fl, _ftx / _fl                      # across the river
_fw = float(RIVW[_fk]) if hasattr(RIVW, "__len__") else float(RIVW)
_fbx, _fbz = RX[_fk] + _fnx * (_fw + 5), RZ[_fk] + _fnz * (_fw + 5)
put("Campfire", _fbx + _fnx * 8, _fbz + _fnz * 8, col=1)
put("Bench", _fbx + _fnx * 5 + _ftx / _fl * 4, _fbz + _fnz * 5 + _ftz / _fl * 4, r=yaw_to(-_fnx, -_fnz), col=1)
put("Rowboat", RX[_fk] + _fnx * (_fw - 1.5) + _ftx / _fl * 7, RZ[_fk] + _fnz * (_fw - 1.5) + _ftz / _fl * 7, r=yaw_to(_ftx, _ftz), col=1, y=float(RSURF[_fk]) - 0.05)
board("Fishing Spot", _fbx + _fnx * 12, _fbz + _fnz * 12, (RX[_fk], RZ[_fk]))
LATE_PLACES.append(("Fisher's Bend", float(_fbx), float(_fbz), 0))
# ---- more for the mesa, the tundra and the desert, and the land the desert left (B750-B752)
_pond_rivers = [_pond_ribbon(P["oasis"], 26.0, 18.0, OASIS_Y), _pond_ribbon(P["falls"], 15.0, 12.0, FALLS_Y)]
# Mesa: a stone arch over the road at the canyon mouth, a field of rock spires, a camp on the canyon floor,
# an overlook up a trail, and the hidden waterfall at the canyon's head.
_mr = ROADS[30]["pts"]
put("RockArch", P["arch"][0], P["arch"][1], r=yaw_to(_mr[4][0] - _mr[3][0], _mr[4][1] - _mr[3][1]), col=2, dy=-0.3)   # the span stands across the road, so you ride under it (it stood along the road: B1984)
board("Stone Arch", P["arch"][0] - 26, P["arch"][1] + 9, P["arch"])
LATE_PLACES.append(("Stone Arch", P["arch"][0], P["arch"][1], 0))
Hd = P["hoodoos"]
for k_ in range(13):
    th_, rr_ = rng_cp.uniform(0, 2 * math.pi), rng_cp.uniform(6, 75)
    put("Hoodoo", Hd[0] + math.cos(th_) * rr_, Hd[1] + math.sin(th_) * rr_, r=float(rng_cp.uniform(0, 360)),
        s=float(rng_cp.uniform(0.55, 1.5)), col=2, dy=-0.3)
board("Hoodoo Garden", _mr[3][0] - 30, _mr[3][1] - 9, Hd)
LATE_PLACES.append(("Hoodoo Garden", Hd[0], Hd[1], 0))
Cc = P["canyoncamp"]
# The tents stand on the terrace that camp_pad.py levels north and east of the road's bend (B1984: they stood on
# the bank, doors in the air), 3.5 m east of the place's middle so the west tent clears the road.
for k_ in range(3):
    put("CampTent", Cc[0] - 1.5 + 5 * k_, Cc[1] + 4.5, r=180.0 + 20 * (k_ - 1), col=1)
put("Campfire", Cc[0] + 3.5, Cc[1] - 1.2, col=1)
put("HitchRail", Cc[0] + 7, Cc[1] - 5, r=90, col=1)
LATE_PLACES.append(("Canyon Camp", Cc[0], Cc[1], 0))
Ov = P["overlook"]
put("Cairn", Ov[0] + 5, Ov[1] - 4, s=1.4, col=1)
put("Bench", Ov[0], Ov[1] - 8, r=180, col=1)
put("HitchRail", Ov[0] - 8, Ov[1] + 2, r=0, col=1)
board("Mesa Overlook", ROADS[32]["pts"][0][0] + 8, ROADS[32]["pts"][0][1] - 8, Ov)
LATE_PLACES.append(("Mesa Overlook", Ov[0], Ov[1], 0))
Fl = P["falls"]
_fdx, _fdz = _mr[-1][0] - _mr[-2][0], _mr[-1][1] - _mr[-2][1]
_fdl = math.hypot(_fdx, _fdz)
put("Waterfall", Fl[0] + _fdx / _fdl * 13.5, Fl[1] + _fdz / _fdl * 13.5, r=yaw_to(-_fdx, -_fdz), col=2, y=FALLS_Y)
LATE_PLACES.append(("Hidden Falls", Fl[0], Fl[1], 0))
# Desert (the least): an oasis with palms at the end of a track, and an old well with a wagon wreck by the road.
Oa = P["oasis"]
for k_ in range(8):
    th_ = 2 * math.pi * k_ / 8 + float(rng_cp.uniform(-0.25, 0.25))
    put("Palm", Oa[0] + math.cos(th_) * 26 * 1.45, Oa[1] + math.sin(th_) * 18 * 1.45, r=float(rng_cp.uniform(0, 360)),
        s=float(rng_cp.uniform(0.85, 1.25)), col=1)
for k_ in range(34):
    th_, f_ = rng_cp.uniform(0, 2 * math.pi), rng_cp.uniform(1.08, 1.9)
    put("DuneGrass", Oa[0] + math.cos(th_) * 26 * f_, Oa[1] + math.sin(th_) * 18 * f_, r=float(rng_cp.uniform(0, 360)),
        s=float(rng_cp.uniform(0.9, 1.6)), col=0)
board("Oasis", *desert_xz(DV_MAIN[1] + 4.0, 5.5), Oa)          # at the far end of the desert village's main street, where the track goes on (B1479)
LATE_PLACES.append(("Oasis", Oa[0], Oa[1], 0))
Wl = P["well"]
put("StoneWell", Wl[0], Wl[1], r=30, col=2)
put("WagonWreck", Wl[0] + 7, Wl[1] - 4, r=115, col=2)
LATE_PLACES.append(("Old Well", Wl[0], Wl[1], 0))
# Tundra: an igloo camp, a lookout, a frozen lake with ice-fishing huts and a trapper's cabin, on a trail of cairns.
_tt = ROADS[31]["pts"]
Ig = P["igloos"]
for k_, (u_, v_) in enumerate(((-8, -6), (2, -10), (10, -3))):
    put("Igloo", Ig[0] + u_, Ig[1] + v_, r=yaw_to(-u_, 8 - v_), col=2)
put("Campfire", Ig[0] + 1, Ig[1] + 4, col=1)
LATE_PLACES.append(("Igloo Camp", Ig[0], Ig[1], 0))
put("LookoutTower", P["aurora"][0], P["aurora"][1], r=10, col=2)
LATE_PLACES.append(("Aurora Lookout", P["aurora"][0], P["aurora"][1], 0))
Il = P["icelake"]
put("FrozenLake", Il[0], Il[1], col=1, y=ICE_Y + 0.02)
for k_, (u_, v_) in enumerate(((-40, 10), (-12, -35), (25, 20), (48, -18))):
    put("IceHut", Il[0] + u_, Il[1] + v_, r=float(rng_cp.uniform(0, 360)), col=2, y=ICE_Y + 0.08)
LATE_PLACES.append(("Frozen Lake", Il[0], Il[1], 0))
Tp = P["trapper"]
# The log cabins stand low (user, Dec 26, the Mountain Hut "raised on a stone base"; B1688): the model has a deep footing for a
# slope, and on level ground its floor stood 1.26 m up. Sunk 0.84 m, the floor is two easy steps over the yard.
HUT_SINK = -0.84
put("MountainHut", Tp[0], Tp[1], r=yaw_to(Il[0] - Tp[0], Il[1] - Tp[1]), col=2, dy=HUT_SINK)
put("LogPile", Tp[0] - 12, Tp[1] + 6, r=40, col=2)
put("Campfire", Tp[0] + 9, Tp[1] - 8, col=1)
board("Frozen Lake", _tt[-2][0] + 8, _tt[-2][1] - 8, Il)
LATE_PLACES.append(("Trapper's Cabin", Tp[0], Tp[1], 0))
for k_ in range(1, len(_tt) - 1):
    put("Cairn", _tt[k_][0] + 5, _tt[k_][1] + 5, s=1.3, col=1)
board("Tundra Trail", _tt[0][0] + 70, _tt[0][1] - 26, _tt[1])
# North-east of the desert, toward the sea's south shore (B752): three windmills on a rise by the coast road,
# and a cove of driftwood where the road meets the shore.
Wm = P["windmills"]
for k_ in range(3):
    put("Windmill", Wm[0] - 16 + 16 * k_, Wm[1] + 6 * (k_ % 2), r=200.0 + 15 * k_, col=1)
board("Windmill Ridge", Wm[0] + 30, Wm[1] - 70, Wm)
LATE_PLACES.append(("Windmill Ridge", Wm[0], Wm[1], 0))
_cv = [-2900.0, 1200.0]                 # B1111: the cove moved to the sea's south shore with the sea
_cz_ = float(_cv[1])
while _cz_ < 2400 and SD[int((_cz_ + HALF) / D), int((_cv[0] + HALF) / D)] > 12:
    _cz_ += 4.0
for k_ in range(14):
    put("Driftwood", _cv[0] + float(rng_cp.uniform(-45, 45)), _cz_ + float(rng_cp.uniform(-6, 10)), r=float(rng_cp.uniform(0, 360)),
        s=float(rng_cp.uniform(0.9, 1.8)), col=1, dy=-0.04)
put("Rowboat", _cv[0] + 6, _cz_ + 9, r=35, col=1)
put("Rowboat", _cv[0] - 9, _cz_ + 7, r=-20, col=1)
put("Campfire", _cv[0], _cz_ - 14, col=1)
board("Driftwood Cove", _cv[0] + 8, float(_cv[1]) - 6, (_cv[0], _cz_))
LATE_PLACES.append(("Driftwood Cove", float(_cv[0]), _cz_, 0))
board("Old Quarry", ROADS[28]["pts"][0][0] + 8, ROADS[28]["pts"][0][1] + 8, Qy)
LATE_PLACES.append(("Old Quarry", Qy[0], Qy[1], 0))
# The ranger station: a cabin and a fire lookout at the foot of the north rim, at the end of a trail.
Rg = P["ranger"]
_rt = ROADS[29]["pts"]
put("MountainHut", Rg[0], Rg[1], r=yaw_to(_rt[-2][0] - Rg[0], _rt[-2][1] - Rg[1]), col=2, dy=HUT_SINK)
put("LookoutTower", Rg[0] - 16, Rg[1] + 10, r=20, col=2)
put("Campfire", Rg[0] + 10, Rg[1] - 10, col=1)
put("HitchRail", Rg[0] + 14, Rg[1] + 2, r=90, col=1)
board("Ranger Station", _rt[0][0] - 8, _rt[0][1] + 8, Rg)
LATE_PLACES.append(("Ranger Station", Rg[0], Rg[1], 0))
_lake_river = ({"flat": [float(round(v_, 2)) for t_ in np.arange(-LAKE_A + 2, LAKE_A - 1, 6.0)
                        for v_ in (Lkc[0] + t_, LAKE_Y, Lkc[1], LAKE_B * math.sqrt(max(0.0, 1 - (t_ / LAKE_A) ** 2)))]})
COUNTRY_PLACES.append(("Castle Ruins", Rn[0], Rn[1], 0))
# The river (B677): the covered bridge where the tundra road crosses it, fords where two more roads do.
if BRIDGE is not None:
    put("CoveredBridge", float(BRIDGE[0]), float(BRIDGE[1]), r=yaw_to(float(BRIDGE_DIR[0]), float(BRIDGE_DIR[1])), col=2,
        y=float(RSURF[int(np.argmin(np.hypot(RX - BRIDGE[0], RZ - BRIDGE[1])))]) + 1.15)   # deck level with the banks at its ends
    COUNTRY_PLACES.append(("Covered Bridge", float(BRIDGE[0]), float(BRIDGE[1]), 0))
for k_, (fx_, fz_) in enumerate(FORDS[:2]):
    COUNTRY_PLACES.append((["Juniper Ford", "Dry Creek Ford"][k_], fx_, fz_, 0))
COUNTRY_PLACES.append(("River Valley", float(RX[len(RX) // 2]), float(RZ[len(RZ) // 2]), 0))
rivers = [{"flat": [float(round(v_, 2)) for k_ in range(0, len(RX), 3) for v_ in (RX[k_], RSURF[k_], RZ[k_],
          RIVW[k_] + 3.4 + (5.0 if any(math.hypot(RX[k_] - fx_, RZ[k_] - fz_) < 20 for fx_, fz_ in FORDS) else 0.0))]}]
rivers.append(_lake_river)
rivers += _pond_rivers
rivers += channel_ribbons + pond_ribbons              # creeks, the Fern River and the ponds (B753)
# Every river and brook is one unbroken stream (B1686): under its middle line the ground lies below the water.
for rb_ in rivers[:1] + channel_ribbons:
    f_ = np.array(rb_["flat"]).reshape(-1, 4)
    dry_ = [(round(float(p_[0])), round(float(p_[2]))) for a_, b_ in zip(f_, f_[1:]) for t_ in (0.0, 0.33, 0.67)
            for p_ in [a_ + (b_ - a_) * t_] if ground(p_[0], p_[2]) > p_[1] - 0.04]
    print("stream from (%.0f, %.0f): %d of %d points dry %s" % (f_[0][0], f_[0][2], len(dry_), 3 * len(f_), dry_[:6]))
    if len(dry_) > 6:
        raise SystemExit("a brook is broken up: " + str(dry_[:20]))
# Mossy stones along the brooks' edges and reeds here and there (B1686), clear of the fords and the stone bridge.
rng_br = np.random.default_rng(1686)
_nst = 0
for ci_ in range(len(WATER_CHANNELS)):
    sel_ = np.nonzero(_CK == ci_)[0]
    for n_, k_ in enumerate(sel_[4:-4:8]):
        side_, turn_, reed_ = (1 if n_ % 2 else -1), float(rng_br.uniform(-12, 12)), rng_br.random() < 0.35
        if _at(_wpad, _CX[k_], _CZ[k_]) < 0.98 or _at(road_d, _CX[k_], _CZ[k_]) < 11 or (STONE_BRIDGE and math.hypot(_CX[k_] - STONE_BRIDGE[0], _CZ[k_] - STONE_BRIDGE[1]) < 14):
            continue
        tx_, tz_ = _CX[k_ + 2] - _CX[k_ - 2], _CZ[k_ + 2] - _CZ[k_ - 2]
        tl_ = math.hypot(tx_, tz_)
        off_ = side_ * (_CW[k_] + 0.9)
        put("BrookStones", _CX[k_] - tz_ / tl_ * off_, _CZ[k_] + tx_ / tl_ * off_, r=yaw_to(tx_, tz_) + turn_ + (180 if side_ < 0 else 0),
            s=float(rng_br.uniform(0.8, 1.25)), col=0, y=float(_CS[k_]))
        if reed_:
            off_ = -side_ * (_CW[k_] + 1.7)
            put("Reeds", _CX[k_] - tz_ / tl_ * off_, _CZ[k_] + tx_ / tl_ * off_, r=float(rng_br.uniform(0, 360)), s=float(rng_br.uniform(0.7, 1.0)), col=0, dy=-0.05)
        _nst += 1
print("brook stones:", _nst)
rivers.append(CANAL_RIBBON)                           # the city canal (B1061)
# ---- West between the sea and the desert (B1010-B1019; user Dec 24: "Western map, south of sea, needs to be filled
# out", "North of desert"). Map places go in WEST_PLACES, appended after everything older.
WEST_PLACES = [("Westport", P["town_westport"][0], P["town_westport"][1], 0)]
rng_w = np.random.default_rng(1010)
_wr = ROADS[WR0]["pts"]
signpost(_wr[0][0] - 8, _wr[0][1] + 10, [("Westport", P["town_westport"], _wr[1]), ("Seabreeze Farm", P["home_18"], ROADS[34]["pts"][1])])
signpost(_wr[2][0] + 10, _wr[2][1] - 9, [("West Range Ranch", P["westrange"], ROADS[WR0 + 1]["pts"][1]), ("Westport", P["town_westport"], _wr[3])])
# Westport harbor (B1011): a long pier with boats tied up and drawn up on the shingle, weathered net sheds along
# the shore, fish-drying racks, barrels and crates, and lobster pots stacked by the sheds.
Wp = P["town_westport"]
_ws = [Wp[0] - TOWN_IN["town_westport"][0], Wp[1] - TOWN_IN["town_westport"][1]]
_wsl = math.hypot(*_ws)
_ws = [_ws[0] / _wsl, _ws[1] / _wsl]
wp_ = _shore(Wp[0], Wp[1], _ws[0], _ws[1])
wy_ = yaw_to(_ws[0], _ws[1])
pier(wp_[0], wp_[1], wy_, 0.0)
for k_, (u_, v_, t_) in enumerate(((-4.2, 12.0, 8), (4.3, 19.0, -6), (-4.4, 26.0, 14))):   # boats tied along the pier
    put("Rowboat", *local(wp_, wy_, u_, v_), r=wy_ + t_, col=1, y=-0.05)
for k_, (u_, v_) in enumerate(((-16.0, -4.0), (-21.0, -6.5), (15.0, -5.0))):              # boats drawn up on the shore
    gx_, gz_ = local(wp_, wy_, u_, v_)
    put("Rowboat", gx_, gz_, r=wy_ + 180 + float(rng_w.uniform(-20, 20)), col=1, dy=0.02)
for k_, u_ in enumerate((-34.0, -46.0, 30.0, 42.0)):                                        # net sheds along the shore
    gx_, gz_ = local(wp_, wy_, u_, -16.0 - 3 * (k_ % 2))
    if SD[int((gz_ + HALF) / D), int((gx_ + HALF) / D)] > 6:
        put("NetShed", gx_, gz_, r=wy_ + 180 + float(rng_w.uniform(-6, 6)), col=2)
for u_ in (-8.0, 7.0):
    put("FishRack", *local(wp_, wy_, u_, -20.0), r=wy_ + 90, col=1)
for k_ in range(9):
    gx_, gz_ = local(wp_, wy_, float(rng_w.choice((-1, 1)) * rng_w.uniform(3.0, 12.0)), -float(rng_w.uniform(5, 13)))
    put("Barrel" if k_ % 3 else "LobsterPots", gx_, gz_, r=float(rng_w.uniform(0, 360)), col=1)
for k_ in range(10):
    th_ = rng_w.uniform(0, 2 * math.pi)
    gx_, gz_ = wp_[0] + math.cos(th_) * rng_w.uniform(55, 110), wp_[1] + math.sin(th_) * rng_w.uniform(55, 110)
    if 0 < SD[int((gz_ + HALF) / D), int((gx_ + HALF) / D)] < 25:
        put("BeachRock", gx_, gz_, r=float(rng_w.uniform(0, 360)), s=float(rng_w.uniform(1.0, 2.4)), col=1, dy=-0.2)
board("Westport Harbor", *local(wp_, wy_, 3.5, -9.0), Wp)
WEST_PLACES.append(("Westport Harbor", wp_[0], wp_[1], 0))
# West Range Ranch (B1012): a working cattle-and-horse ranch at the end of its lane. A house (stay the night), a big
# barn you can walk into, two corrals, a round pen, a windmill over a stock tank, hay, and a hitch rail.
Wr = P["westrange"]
_wl = ROADS[WR0 + 1]["pts"]
wf_ = yaw_to(_wl[-2][0] - Wr[0], _wl[-2][1] - Wr[1])                  # the ranch faces up its lane
wry_ = ground(*Wr)
_wh = local(Wr, wf_, -24, 8)
put("House5", *_wh, r=wf_, col=1, y=wry_)
dx_, dz_ = local(_wh, wf_, 0, 8)
inns.append({"name": "West Range Ranch", "x": round(dx_, 2), "z": round(dz_, 2), "y": round(wry_, 2), "face": round(wf_, 1), "price": 12})
put("ranch:Barn", *local(Wr, wf_, 22, -6), r=wf_ - 90, col=2)
put("WindPump", *local(Wr, wf_, 46, 22), r=wf_ + 25, col=1)   # an American steel windpump
put("SaltLick", *local(Wr, wf_, 51, 27), r=wf_, col=1)
put("WaterTrough", *local(Wr, wf_, 43, 16), r=wf_ + 90, col=1)
for k_, (lx_, lz_) in enumerate(((8, -30), (11, -32.5), (9.5, -35), (5, -33))):
    put("HayStack", *local(Wr, wf_, lx_, lz_), r=wf_ + 35 * k_, col=1)
for lx0_, lx1_ in ((-48, -14), (-10, 18)):                                    # two corrals behind the house and barn
    cn_ = [local(Wr, wf_, lx0_, -26), local(Wr, wf_, lx1_, -26), local(Wr, wf_, lx1_, -56), local(Wr, wf_, lx0_, -56)]
    for i in range(4):
        fence_line(cn_[i], cn_[(i + 1) % 4], gap=(13, 18) if i == 0 else None)
    put("WaterTrough", *local(Wr, wf_, (lx0_ + lx1_) / 2, -50), r=wf_, col=1)
_rp = local(Wr, wf_, 44, -36)                                                 # the round pen, 18 m across
for k_ in range(20):
    if k_ == 15:
        continue                                                              # its gate, toward the barn
    a0_, a1_ = 2 * math.pi * k_ / 20, 2 * math.pi * (k_ + 1) / 20
    fence_line((_rp[0] + 9 * math.cos(a0_), _rp[1] + 9 * math.sin(a0_)), (_rp[0] + 9 * math.cos(a1_), _rp[1] + 9 * math.sin(a1_)))
put("HitchRail", *local(Wr, wf_, -2, 14), r=wf_ + 90, col=1)
for lx_, lz_ in ((-15, 15), (-14, 16.2)):
    put("Barrel", *local(Wr, wf_, lx_, lz_), col=1)
put("FarmSign", *local(Wr, wf_, 6, 62), r=wf_, col=1, cell=cell("West Range Ranch"))
fence_line(local(Wr, wf_, -60, 60), local(Wr, wf_, -3, 60))                   # rail fence along the front, gap at the lane
fence_line(local(Wr, wf_, 3, 60), local(Wr, wf_, 60, 60))
WEST_PLACES.append(("West Range Ranch", Wr[0], Wr[1], 0))
# Heron Marsh (B1013): reeds round open pools on the coast past Westport, a plank boardwalk on posts from the road's
# end out over the wet ground, and a bird blind at its far end looking across the water.
Hm = P["heron"]
_he = _wr[-1]
_hv = (Hm[0] - _he[0], Hm[1] - _he[1])                   # B1111: the marsh moved to the river mouth by the new sea
_hn = math.hypot(*_hv)
_bw = [(_he[0] + _hv[0] * f_ - _hv[1] / _hn * 22 * math.sin(f_ * 2 * math.pi), _he[1] + _hv[1] * f_ + _hv[0] / _hn * 22 * math.sin(f_ * 2 * math.pi))
       for f_ in (0.12, 0.35, 0.6, 0.85)] + [(Hm[0] - _hv[0] / _hn * 36, Hm[1] - _hv[1] / _hn * 36)]
_bwn = 0
for a_, b_ in zip(_bw[:-1], _bw[1:]):
    sl_ = math.hypot(b_[0] - a_[0], b_[1] - a_[1])
    n_ = max(1, int(round(sl_ / 6.0)))
    for t_ in range(n_):
        f_ = (t_ + 0.5) / n_
        x_, z_ = a_[0] + (b_[0] - a_[0]) * f_, a_[1] + (b_[1] - a_[1]) * f_
        put("Boardwalk", x_, z_, r=yaw_to(b_[0] - a_[0], b_[1] - a_[1]), s=[1.0, 1.0, sl_ / n_ / 6.0], col=2,
            y=max(ground(x_, z_), 0.0) + 0.3)
        _bwn += 1
_bl = _bw[-1]
put("BirdBlind", _bl[0], _bl[1], r=yaw_to(Hm[0] - _bl[0], Hm[1] - _bl[1]), col=2, y=max(ground(*_bl), 0.0) + 0.3)
_hr = 0
for k_ in range(240):
    x_, z_ = Hm[0] + rng_w.uniform(-260, 260), Hm[1] + rng_w.uniform(-260, 260)
    i_, j_ = int((z_ + HALF) / D), int((x_ + HALF) / D)
    if marsh[i_, j_] < 0.4 or road_d[i_, j_] < 8 or min(math.hypot(x_ - bx_, z_ - bz_) for bx_, bz_ in _bw) < 5:
        continue
    put("DuneGrass", x_, z_, r=float(rng_w.uniform(0, 360)), s=float(rng_w.uniform(1.1, 2.0)), col=0, dy=-0.05)
    _hr += 1
board("Heron Marsh", _he[0] - 10, _he[1] + 8, Hm)
put("Bench", _he[0] - 18, _he[1] + 4, r=yaw_to(Hm[0] - _he[0], Hm[1] - _he[1]), col=1)
WEST_PLACES.append(("Heron Marsh", Hm[0], Hm[1], 250.0))
# The Old Mission (B1014): the adobe church front with its bell gable still standing, the broken walls of the nave
# behind it and of the cloister beside it, fallen adobe and stone, on a rise at the desert's edge.
Ms = P["mission"]
_mt = ROADS[WR0 + 2]["pts"]
mf_ = yaw_to(_mt[-2][0] - Ms[0], _mt[-2][1] - Ms[1])                  # the church door looks down the trail
_mfc = local(Ms, mf_, 0, 14)
put("MissionFacade", *_mfc, r=mf_, col=2, dy=-0.2)
for lz_, lx_, rr_ in ((7, -5.6, 90), (-1, -5.6, 90), (-9, -5.7, 90), (7, 5.6, -90), (-4, 5.8, -90), (-14, 0.5, 0)):
    if (lz_, lx_) == (-4, 5.8):
        continue                                                              # a gap where the nave wall fell
    put("AdobeWall", *local(Ms, mf_, lx_, lz_), r=mf_ + rr_ + float(rng_w.uniform(-4, 4)), col=2, dy=-0.25)
for lx_, lz_, rr_ in ((14, 4, 0), (20, -6, 90), (14, -14, 0)):                # the cloister beside it
    put("AdobeWall", *local(Ms, mf_, lx_, lz_), r=mf_ + rr_, s=[0.8, 0.8, 0.8], col=2, dy=-0.25)
for k_ in range(14):
    th_, rr_ = rng_w.uniform(0, 2 * math.pi), rng_w.uniform(4, 26)
    put("BeachRock", Ms[0] + math.cos(th_) * rr_, Ms[1] + math.sin(th_) * rr_, r=float(rng_w.uniform(0, 360)),
        s=float(rng_w.uniform(0.5, 1.2)), col=1, dy=-0.15)
for k_ in range(18):
    th_, rr_ = rng_w.uniform(0, 2 * math.pi), rng_w.uniform(10, 45)
    put("DuneGrass", Ms[0] + math.cos(th_) * rr_, Ms[1] + math.sin(th_) * rr_, r=float(rng_w.uniform(0, 360)),
        s=float(rng_w.uniform(0.8, 1.3)), col=0)
_rmc = np.random.default_rng(3014)
for lx_, lz_ in ((-13, 8), (-15.5, 4.5), (-12.5, 1), (-16, -2), (-13.5, -6)):    # the old churchyard: leaning wooden crosses
    put("WoodCross", *local(Ms, mf_, lx_ + float(_rmc.uniform(-0.6, 0.6)), lz_), r=mf_ + float(_rmc.uniform(-14, 14)),
        s=float(_rmc.uniform(0.85, 1.1)), col=0, dy=-0.05)
_r86 = np.random.default_rng(8514)                                            # the forecourt (B1014): the old well, yuccas and
put("StoneWell", *local(Ms, mf_, 9.5, 24), r=mf_ + 20, col=2)                 # dry grass, and a low wall round the churchyard
for lx_, lz_, rr_ in ((-19.5, 3, 90), (-14, 11.5, 0), (-14, -9.5, 0)):
    put("AdobeWall", *local(Ms, mf_, lx_, lz_), r=mf_ + rr_, s=[0.9, 0.45, 0.9], col=2, dy=-0.2)
for k_ in range(12):
    th_, rr_ = float(_r86.uniform(0, 2 * math.pi)), float(_r86.uniform(13, 34))
    lx_, lz_ = rr_ * math.cos(th_), rr_ * math.sin(th_) + 6
    if (abs(lx_) < 8 and lz_ < 17) or (abs(lx_) < 4.5) or (10 < lx_ < 23 and -17 < lz_ < 7) or (-22 < lx_ < -9 and -12 < lz_ < 14) \
            or math.hypot(lx_ - 9.5, lz_ - 24) < 2.5:
        continue                                                              # clear of the walls, the well and the way to the door
    put("Yucca", *local(Ms, mf_, lx_, lz_), r=float(_r86.uniform(0, 360)), s=float(_r86.uniform(0.7, 1.25)), col=0, dy=-0.05)
_r91 = np.random.default_rng(9114)                                            # low broken walls down both sides of the
for lx_, lz_, sc_ in ((-12.5, 20, 0.5), (-12.5, 29, 0.38), (12.5, 20, 0.42), (12.5, 29, 0.5)):   # forecourt, a wrecked cart
    put("AdobeWall", *local(Ms, mf_, lx_, lz_), r=mf_ + 90 + float(_r91.uniform(-4, 4)), s=[0.95, sc_, 0.9], col=2, dy=-0.2)
put("WagonWreck", *local(Ms, mf_, -8.5, 24), r=mf_ + 65, col=1)
for k_ in range(16):                                                          # and dry bunch grass along the walls
    lx_ = float(_r91.choice((-1, 1))) * float(_r91.uniform(10.5, 15))
    put("DuneGrass", *local(Ms, mf_, lx_, float(_r91.uniform(15, 36))), r=float(_r91.uniform(0, 360)), s=float(_r91.uniform(0.8, 1.3)), col=0)
board("Old Mission", _mt[0][0] - 8, _mt[0][1] + 8, Ms)
WEST_PLACES.append(("Old Mission", Ms[0], Ms[1], 0))
WEST_PLACES += [(name_, c_[0], c_[1], 0) for _k, name_, c_, _y, _p in HOMES[18:20]]
# The line camp (B1018): a cowhands' log cabin out on the range at the end of the cattle trail, with a small corral,
# a trough, hay, a woodpile and a fire ring. You can sleep in the bunkhouse for a few coins.
Lc = P["linecamp"]
_lt = ROADS[WR0 + 3]["pts"]
lf_ = yaw_to(_lt[-2][0] - Lc[0], _lt[-2][1] - Lc[1])
lcy_ = ground(*Lc)
_lh = local(Lc, lf_, -6, 4)
put("MountainHut", *_lh, r=lf_, col=2, y=lcy_ + HUT_SINK)
dx_, dz_ = local(_lh, lf_, 0, 7)
inns.append({"name": "Line Camp", "x": round(dx_, 2), "z": round(dz_, 2), "y": round(lcy_, 2), "face": round(lf_, 1), "price": 4})
cn_ = [local(Lc, lf_, 6, -4), local(Lc, lf_, 20, -4), local(Lc, lf_, 20, -18), local(Lc, lf_, 6, -18)]
for i in range(4):
    fence_line(cn_[i], cn_[(i + 1) % 4], gap=(5, 9) if i == 0 else None)
put("WaterTrough", *local(Lc, lf_, 13, -16), r=lf_, col=1)
put("HayStack", *local(Lc, lf_, 23, -8), r=lf_ + 20, col=1)
put("LogPile", *local(Lc, lf_, -15, -2), r=lf_ + 80, col=2)
put("Campfire", *local(Lc, lf_, -2, 13), col=1)
put("Bench", *local(Lc, lf_, -5, 15), r=lf_ + 180, col=1)
put("HitchRail", *local(Lc, lf_, 4, 8), r=lf_ + 90, col=1)
put("ChuckWagon", *local(Lc, lf_, 6, 14), r=lf_ + 70, col=2)                # the cook's wagon by the fire
put("SaddleShed", *local(Lc, lf_, -17, -10), r=lf_ + 90, col=2)              # tack lean-to by the woodpile
for bx_, bz_ in ((1.0, 2.0), (1.9, 2.6)):                                    # water barrels by the door
    put("Barrel", *local(Lc, lf_, bx_, bz_), r=lf_ + 15 + 40 * bx_, col=1)
put("CampKit", *local(Lc, lf_, -2, 13), r=lf_ + 30, s=1.15, col=2)                   # bedrolls, coffee pot and dutch oven round the fire; solid, or feet sink into the bedding
_r87 = np.random.default_rng(8518)                                            # rough grass left standing along the corral
for k_ in range(14):                                                          # rails and round the cabin, a second woodpile
    i_ = k_ % 4
    t_ = float(_r87.uniform(0.08, 0.92))
    put("DuneGrass", cn_[i_][0] + (cn_[(i_ + 1) % 4][0] - cn_[i_][0]) * t_ + float(_r87.uniform(-0.5, 0.5)),
        cn_[i_][1] + (cn_[(i_ + 1) % 4][1] - cn_[i_][1]) * t_ + float(_r87.uniform(-0.5, 0.5)),
        r=float(_r87.uniform(0, 360)), s=float(_r87.uniform(0.8, 1.3)), col=0)
for lx_, lz_ in ((-22, -4), (-11, -1.5), (0.5, -2.5), (3, -12)):
    put("DuneGrass", *local(Lc, lf_, lx_, lz_), r=float(_r87.uniform(0, 360)), s=float(_r87.uniform(0.9, 1.4)), col=0)
put("LogPile", *local(Lc, lf_, 0.5, -7.5), r=lf_ + 90, s=0.6, col=1)
put("Outhouse", *local(Lc, lf_, -16, -20), r=lf_ + 20, col=2)                 # the camp's outhouse, off behind the cabin
put("Clothesline", *local(Lc, lf_, -7, -13), r=lf_ + 5, col=1)               # washing hung out to dry
put("CampYardKit", *local(Lc, lf_, 12.5, 3.5), r=lf_ + 180, col=1)             # chopping block, washstand, saddle rack by the corral
put("Barrel", *local(Lc, lf_, 16.6, 2.6), r=lf_ + 40, col=1)                   # a rain barrel by the washstand
_r89 = np.random.default_rng(8519)                                            # dry grass that nobody treads, along the foot of the walls and
for x0_, z0_, x1_, z1_, n_ in ((-10.9, 7.6, -10.9, 0.4, 6), (-10.4, -0.2, -1.6, -0.2, 9), (-1.1, 0.2, -1.1, 6.4, 4),      # rails (B2558): the cabin's back and sides,
                               (-18.95, -12.4, -18.95, -7.6, 5), (-17.3, -20.9, -17.2, -19.2, 2), (-17.0, -21.3, -14.8, -21.2, 3),      # the saddle shed and the outhouse,
                               (-16.6, -5.5, -13.2, -5.4, 3), (6.3, -18.45, 19.8, -18.45, 9), (20.45, -17.5, 20.45, -4.4, 8)):             # the woodpile and the far side of the corral
    for k_ in range(n_):
        t_ = (k_ + float(_r89.uniform(0.1, 0.9))) / n_
        put("DuneGrass", *local(Lc, lf_, x0_ + (x1_ - x0_) * t_ + float(_r89.uniform(-0.22, 0.22)), z0_ + (z1_ - z0_) * t_ + float(_r89.uniform(-0.22, 0.22))),
            r=float(_r89.uniform(0, 360)), s=float(_r89.uniform(0.65, 1.25)), col=0, dy=-0.03)
board("Line Camp", _lt[-2][0] + 6, _lt[-2][1] + 6, Lc)
WEST_PLACES.append(("Line Camp", Lc[0], Lc[1], 0))
# Cottonwood Spring (B1017): big old shade trees round the pond (with the other trees), a trough and a windmill
# pump where the cattle trail passes.
Cw = P["cottonwood"]
put("WindPump", *local(Cw, 0, 40, -42), r=210, col=1)
# (the windpump's round stock tank waters the herds here; the old wooden trough is gone)
_rcs = np.random.default_rng(1117)                                            # reeds and sedge round the
for k_ in range(26):                                                          # spring's quiet north and west
    th_ = float(_rcs.uniform(0.35, 1.9)) * math.pi                            # sides, stones at the water's edge
    rr_ = float(_rcs.uniform(0.96, 1.12))
    put("DuneGrass", Cw[0] + math.cos(th_) * 24 * rr_, Cw[1] + math.sin(th_) * 16 * rr_, r=float(_rcs.uniform(0, 360)),
        s=float(_rcs.uniform(0.9, 1.5)), col=0, dy=-0.15)
for k_ in range(7):
    th_ = float(_rcs.uniform(0, 2 * math.pi))
    put("BeachRock", Cw[0] + math.cos(th_) * 24 * 1.04, Cw[1] + math.sin(th_) * 16 * 1.04, r=float(_rcs.uniform(0, 360)),
        s=float(_rcs.uniform(0.35, 0.7)), col=0, dy=-0.2)
for k_ in range(16):                                                          # cattails standing in the shallows
    th_ = float(_rcs.uniform(0.3, 1.95)) * math.pi
    rr_ = float(_rcs.uniform(0.86, 0.99))
    put("Cattails", Cw[0] + math.cos(th_) * 24 * rr_, Cw[1] + math.sin(th_) * 16 * rr_, r=float(_rcs.uniform(0, 360)),
        s=float(_rcs.uniform(0.85, 1.25)), col=0, dy=-0.35)
put("Driftwood", Cw[0] - 20, Cw[1] + 13.5, r=35, s=1.6, col=1, dy=-0.1)      # a fallen cottonwood limb at the edge
put("SaltLick", *local(Cw, 0, 45, -37), r=20, col=1)                          # salt for the herds by the tank
_r88 = np.random.default_rng(8517)                                            # bigger stones and more reeds on the spring's
for k_ in range(9):                                                           # bare south and east shores
    th_ = float(_r88.uniform(-0.55, 0.3)) * math.pi
    put("BeachRock", Cw[0] + math.cos(th_) * 24 * 1.06, Cw[1] + math.sin(th_) * 16 * 1.06, r=float(_r88.uniform(0, 360)),
        s=float(_r88.uniform(0.6, 1.3)), col=1, dy=-0.25)
for k_ in range(12):
    th_ = float(_r88.uniform(-0.6, 0.25)) * math.pi
    rr_ = float(_r88.uniform(0.9, 1.0))
    put("Reeds", Cw[0] + math.cos(th_) * 24 * rr_, Cw[1] + math.sin(th_) * 16 * rr_, r=float(_r88.uniform(0, 360)),
        s=float(_r88.uniform(0.9, 1.4)), col=0, dy=-0.3)
for wp_ in (local(Cw, 0, 40, -42), (-3373.4, -1409.3)):                       # each windpump: rough grass and stones at the
    for k_ in range(9):                                                       # edge of the trodden ring
        th_, rr_ = float(_r88.uniform(0, 2 * math.pi)), float(_r88.uniform(7.0, 10.5))
        put("DuneGrass" if k_ % 3 else "BeachRock", wp_[0] + math.cos(th_) * rr_, wp_[1] + math.sin(th_) * rr_,
            r=float(_r88.uniform(0, 360)), s=float(_r88.uniform(0.8, 1.3)) if k_ % 3 else float(_r88.uniform(0.3, 0.6)),
            col=0, dy=0.0 if k_ % 3 else -0.15)
board("Cottonwood Spring", _lt[2][0] + 6, _lt[2][1] - 6, Cw)
WEST_PLACES.append(("Cottonwood Spring", Cw[0], Cw[1], 0))
# Red Bluffs (B1016): fallen blocks and spires of red sandstone at the foot of the escarpment, and a cairn, bench and
# hitch rail where the trail ends.
Bf = P["bluffs"]
for k_ in range(22):
    x_ = float(rng_w.uniform(-4300, -3100))
    i_ = int(np.argmin([abs(x_ - p_[0]) for p_ in BLUFF_LINE]))
    zl_ = float(np.interp(x_, [p_[0] for p_ in BLUFF_LINE], [p_[1] for p_ in BLUFF_LINE]))
    z_ = zl_ + float(rng_w.uniform(34, 70))
    if road_d[int((z_ + HALF) / D), int((x_ + HALF) / D)] < 10:
        continue
    hr_, hs_ = float(rng_w.uniform(0, 360)), float(rng_w.uniform(0.5, 1.3))        # fallen sandstone boulders, half sunk in the
    put("BeachRock", x_, z_, r=hr_, s=[2.6 * hs_, 1.9 * hs_, 2.2 * hs_], col=2, dy=-0.55 * hs_)   # turf (they were mushroom spires)
_r90 = np.random.default_rng(9016)                                            # piles of fallen rock right against the ledges
for k_ in range(60):
    x_ = float(_r90.uniform(BLUFF_LINE[0][0] + 20, BLUFF_LINE[-1][0] - 20))
    zl_ = float(np.interp(x_, [p_[0] for p_ in BLUFF_LINE], [p_[1] for p_ in BLUFF_LINE]))
    z_ = zl_ + float(_r90.choice((-1, 1))) * float(_r90.uniform(26, 31))
    if road_d[int((z_ + HALF) / D), int((x_ + HALF) / D)] < 6 or bluff[int((zl_ + HALF) / D), int((x_ + HALF) / D)] < 0.5:
        continue
    for j_ in range(3):
        put("BeachRock", x_ + float(_r90.uniform(-2.2, 2.2)), z_ + float(_r90.uniform(-2.2, 2.2)), r=float(_r90.uniform(0, 360)),
            s=float(_r90.uniform(0.6, 1.7)), col=1 if j_ == 0 else 0, dy=-0.25)
_r92 = np.random.default_rng(9216)                                            # yuccas and bunch grass thinning out across
for k_ in range(150):                                                         # the dry ground beyond the scree
    x_ = float(_r92.uniform(BLUFF_LINE[0][0] + 20, BLUFF_LINE[-1][0] - 20))
    zl_ = float(np.interp(x_, [p_[0] for p_ in BLUFF_LINE], [p_[1] for p_ in BLUFF_LINE]))
    z_ = zl_ + float(_r92.choice((-1, 1))) * float(_r92.uniform(46, 95))
    u_, v_ = float(_r92.uniform(0, 360)), float(_r92.uniform(0, 1))
    if road_d[int((z_ + HALF) / D), int((x_ + HALF) / D)] < 6 or bluff[int((zl_ + HALF) / D), int((x_ + HALF) / D)] < 0.5:
        continue
    put("Yucca" if k_ % 3 == 0 else "DuneGrass", x_, z_, r=u_, s=0.8 + 0.6 * v_, col=0, dy=-0.05 if k_ % 3 == 0 else 0.0)
_r89 = np.random.default_rng(8516)                                            # the foot of the bluffs (B1016): fallen rock,
for k_ in range(170):                                                         # yuccas and dry grass in the red scree
    x_ = float(_r89.uniform(BLUFF_LINE[0][0] + 20, BLUFF_LINE[-1][0] - 20))
    zl_ = float(np.interp(x_, [p_[0] for p_ in BLUFF_LINE], [p_[1] for p_ in BLUFF_LINE]))
    z_ = zl_ + float(_r89.choice((-1, 1))) * float(_r89.uniform(27, 46))
    u_, v_ = float(_r89.uniform(0, 360)), float(_r89.uniform(0, 1))
    if road_d[int((z_ + HALF) / D), int((x_ + HALF) / D)] < 6 or bluff[int((zl_ + HALF) / D), int((x_ + HALF) / D)] < 0.5:
        continue
    if k_ % 3 == 0:
        put("BeachRock", x_, z_, r=u_, s=0.5 + 1.3 * v_ * v_, col=1 if v_ > 0.6 else 0, dy=-0.2)
    elif k_ % 3 == 1:
        put("Yucca", x_, z_, r=u_, s=0.7 + 0.6 * v_, col=0, dy=-0.05)
    else:
        put("DuneGrass", x_, z_, r=u_, s=0.9 + 0.6 * v_, col=0)
# Layered sandstone faces set into both slopes of the escarpment where it stands (B1016), so its sides read as
# bedded rock, not a smooth red bank.
_bxs, _bzs = [p_[0] for p_ in BLUFF_LINE], [p_[1] for p_ in BLUFF_LINE]
_bln = 0
for x_ in np.arange(BLUFF_LINE[0][0] + 20, BLUFF_LINE[-1][0] - 20, 17.0):
    for sd_ in (1, -1):
        xx_ = float(x_ + rng_w.uniform(-5, 5))
        zl_ = float(np.interp(xx_, _bxs, _bzs))
        if bluff[int((zl_ + HALF) / D), int((xx_ + HALF) / D)] < 0.7:
            continue
        yaw_ = math.degrees(math.atan2(np.interp(xx_ + 5, _bxs, _bzs) - np.interp(xx_ - 5, _bxs, _bzs), 10.0))
        for d_, s_ in ((22.5, 1.25), (17.0, 1.0)):
            sc_, dd_ = s_ * float(rng_w.uniform(0.85, 1.15)), d_ + float(rng_w.uniform(-1.5, 1.5))
            bx_ = xx_ + float(rng_w.uniform(-3, 3))                               # its foot sits on the lower side
            y_ = ground(bx_, zl_ + sd_ * (dd_ + 3.4 * sc_)) - 0.6
            sy_ = min(0.8 * sc_, (ground(bx_, zl_) - 2.5 - y_) / 9.0)             # its top stays under the crest,
            if sy_ < 0.3:                                                         # so it reads as a band of rock
                continue                                                          # in the bank, not stacked on top
            put("BluffLedge", bx_, zl_ + sd_ * dd_, r=-yaw_ + float(rng_w.uniform(-8, 8)), s=[sc_, sy_, sc_], col=2, y=y_)
            _bln += 1
_rbl = np.random.default_rng(1016)                                                # lower down the long slope: a third,
for x_ in np.arange(BLUFF_LINE[0][0] + 28, BLUFF_LINE[-1][0] - 28, 23.0):        # broken row of ledges and fallen
    for sd_ in (1, -1):                                                           # boulders, so the bank isn't one smear
        xx_ = float(x_ + _rbl.uniform(-7, 7))
        zl_ = float(np.interp(xx_, _bxs, _bzs))
        yaw_ = math.degrees(math.atan2(np.interp(xx_ + 5, _bxs, _bzs) - np.interp(xx_ - 5, _bxs, _bzs), 10.0))
        dd_, sc_ = 29.0 + float(_rbl.uniform(-2, 2)), 1.1 * float(_rbl.uniform(0.8, 1.1))
        zz_ = zl_ + sd_ * dd_
        if bluff[int((zz_ + HALF) / D), int((xx_ + HALF) / D)] < 0.35:
            continue
        y_ = ground(xx_, zz_ + sd_ * 3.4 * sc_) - 0.6
        sy_ = min(0.7 * sc_, (ground(xx_, zl_ + sd_ * 17.0) - 2.0 - y_) / 9.0)
        if sy_ >= 0.3 and _rbl.uniform() < 0.7:
            put("BluffLedge", xx_, zz_, r=-yaw_ + float(_rbl.uniform(-10, 10)), s=[sc_, sy_, sc_], col=2, y=y_)
            _bln += 1
        for k_ in range(int(_rbl.integers(1, 4))):                                # boulders fallen to the foot
            rx_, rz_ = xx_ + float(_rbl.uniform(-9, 9)), zl_ + sd_ * float(_rbl.uniform(34, 44))
            if bluff[int((rz_ + HALF) / D), int((rx_ + HALF) / D)] < 0.1:
                continue
            put("BeachRock", rx_, rz_, r=float(_rbl.uniform(0, 360)), s=float(_rbl.uniform(0.9, 1.8)), col=2, dy=-0.3)
_rbf = np.random.default_rng(2016)                                                # between those: more ledges, so the rock
for x_ in np.arange(BLUFF_LINE[0][0] + 28.5, BLUFF_LINE[-1][0] - 20, 17.0):      # runs as an unbroken band along the
    for sd_ in (1, -1):                                                           # bank and hides the smeared slope
        xx_ = float(x_ + _rbf.uniform(-3, 3))
        zl_ = float(np.interp(xx_, _bxs, _bzs))
        if bluff[int((zl_ + HALF) / D), int((xx_ + HALF) / D)] < 0.5:
            continue
        yaw_ = math.degrees(math.atan2(np.interp(xx_ + 5, _bxs, _bzs) - np.interp(xx_ - 5, _bxs, _bzs), 10.0))
        for d_, s_ in ((25.0, 1.2), (19.5, 1.05), (13.5, 0.9)):
            sc_, dd_ = s_ * float(_rbf.uniform(0.85, 1.15)), d_ + float(_rbf.uniform(-1.2, 1.2))
            y_ = ground(xx_, zl_ + sd_ * (dd_ + 3.4 * sc_)) - 0.6
            sy_ = min(0.8 * sc_, (ground(xx_, zl_) - 2.0 - y_) / 9.0)
            if sy_ < 0.22:
                continue
            put("BluffLedge", xx_, zl_ + sd_ * dd_, r=-yaw_ + float(_rbf.uniform(-6, 6)), s=[sc_, sy_, sc_], col=2, y=y_)
            _bln += 1
_rbg = np.random.default_rng(2216)                                                # a low squat row at the foot of each bank,
for x_ in np.arange(BLUFF_LINE[0][0] + 33.0, BLUFF_LINE[-1][0] - 20, 26.0):      # over the smeared pale slope under the band
    for sd_ in (1, -1):
        xx_ = float(x_ + _rbg.uniform(-4, 4))
        zl_ = float(np.interp(xx_, _bxs, _bzs))
        if bluff[int((zl_ + HALF) / D), int((xx_ + HALF) / D)] < 0.5:
            continue
        yaw_ = math.degrees(math.atan2(np.interp(xx_ + 5, _bxs, _bzs) - np.interp(xx_ - 5, _bxs, _bzs), 10.0))
        sc_, dd_ = 1.3 * float(_rbg.uniform(0.85, 1.15)), 31.5 + float(_rbg.uniform(-1.5, 1.5))
        y_ = ground(xx_, zl_ + sd_ * (dd_ + 3.4 * sc_)) - 0.6
        sy_ = min(0.55 * sc_, (ground(xx_, zl_) - 2.0 - y_) / 9.0)
        if sy_ < 0.22:
            continue
        put("BluffLedge", xx_, zl_ + sd_ * dd_, r=-yaw_ + float(_rbg.uniform(-6, 6)), s=[sc_, sy_, sc_], col=2, y=y_)
        _bln += 1
print("bluff ledges", _bln)
_bt = ROADS[WR0 + 4]["pts"][-1]
put("Cairn", _bt[0] - 6, _bt[1] - 6, s=1.3, col=1)
put("Bench", _bt[0] + 5, _bt[1] + 2, r=180, col=1)
put("HitchRail", _bt[0] - 9, _bt[1] + 4, r=90, col=1)
board("Red Bluffs", _bt[0] + 3, _bt[1] + 9, (_bt[0], _bt[1] - 60))
WEST_PLACES.append(("Red Bluffs", Bf[0], Bf[1], 0))
print("west places", len(WEST_PLACES), "boardwalk pieces", _bwn, "marsh reeds", _hr)

# The county fairground and the cross-country course (B682): show barns, vendor tents, a grandstand on a ring,
# and a loop of logs and brush fences across the meadow beyond it.
Fg = P["fairground"]
fy_ = yaw_to(ROADS[24]["pts"][0][0] - Fg[0], ROADS[24]["pts"][0][1] - Fg[1])
cs_ = [local(Fg, fy_, u_, v_) for u_, v_ in ((-35, -20), (35, -20), (35, 30), (-35, 30))]
for k_ in range(4):
    fence_line(cs_[k_], cs_[(k_ + 1) % 4], gap=(4.0, 8.0) if k_ == 0 else None)
put("Grandstand", *local(Fg, fy_, 0, -32), r=fy_, col=2)                     # its benches look over the ring (they looked away from it, B1984)
for k_ in range(6):
    tx_, tz_ = local(Fg, fy_, -45 + 18 * k_, 52)
    put("FairTent", tx_, tz_, r=fy_ + 180, col=2)
for u_ in (-60, 60):
    put("HomesteadShed", *local(Fg, fy_, u_, 10), r=fy_ + (90 if u_ < 0 else -90), col=2)
for k_ in range(8):
    put("HayStack", *local(Fg, fy_, -70 + 20 * k_, -55), r=float(rng_cp.uniform(0, 360)), col=1)
board("County Fairground", *ROADS[24]["pts"][0], Fg)
COUNTRY_PLACES.append(("County Fairground", Fg[0], Fg[1], 0))
# The course itself is stood at scene build (B1690: WorldTown.CrossCountry.cs, from CrossCountryLayout.cs), not from here.
Xc = P["xc"]
rng_cp.uniform(size=24)     # the draws of the 12 plain fences that stood here, so everything after keeps its place
COUNTRY_PLACES.append(("Cross-Country Course", Xc[0], Xc[1], 0))
# Hill country (B678): the orchard below the east road and the lookout tower on the high round hill.
COUNTRY_PLACES.append(("Hill Country", P["hills"][0], P["hills"][1], 700.0))
Oc = P["orchard"]
board("Eastfield Orchard", Oc[0], Oc[1] + 62, ROADS[18]["pts"][5])
put("HomesteadShed", Oc[0] + 64, Oc[1] + 10, r=-90, col=2)
COUNTRY_PLACES.append(("Eastfield Orchard", Oc[0], Oc[1], 0))
Lk = P["lookout"]
_lk = ROADS[25]["pts"][-1]
put("LookoutTower", _lk[0] + 9, _lk[1] - 9, r=45, col=2)
COUNTRY_PLACES.append(("Hilltop Lookout", _lk[0] + 9, _lk[1] - 9, 0))
# --- the east ridge between Timber Pond and Hilltop Lookout (B1020-B1029; models in ridge_art.py). Its places go
# last on the map (EAST_PLACES, after the north's places) so every older found-bit keeps its index.
EAST_PLACES = []
rng_e = np.random.default_rng(1020)
signpost(RIDGE_LANE["pts"][0][0] + 7, RIDGE_LANE["pts"][0][1] + 6,
         [("Ridge Vineyard", P["winery"], RIDGE_LANE["pts"][1]), ("Standing Stones", P["stones"], RIDGE_LANE["pts"][1]),
          ("Hillside Chapel", P["chapel"], RIDGE_LANE["pts"][1]), ("Timber Pond", (3279, 1157), RIDGE_LANE["pts"][1])])
signpost(RIDGE_LANE["pts"][-2][0] + 6, RIDGE_LANE["pts"][-2][1] - 6,
         [("Hillside Chapel", P["chapel"], RIDGE_LANE["pts"][-3]), ("Ridge Vineyard", P["winery"], RIDGE_LANE["pts"][-3])])
# Hillside Chapel (B1020): the white chapel looks west down its path to the lane, over Timber Pond; the churchyard
# lies on its north side inside a white picket fence, open toward the lane, with rows of old headstones.
Hc = P["chapel"]
put("RidgeChapel", Hc[0], Hc[1], r=-90.0, col=5)
board("Hillside Chapel", RIDGE_PATHS[1]["pts"][0][0] + 3, RIDGE_PATHS[1]["pts"][0][1] - 5, Hc)
_cy0, _cy1, _cx0, _cx1 = Hc[1] + 7.0, Hc[1] + 29.0, Hc[0] - 12.0, Hc[0] + 12.0
fence_line((_cx0, _cy0), (_cx1, _cy0), "PicketFence", 2.4)
fence_line((_cx1, _cy0), (_cx1, _cy1), "PicketFence", 2.4)
fence_line((_cx1, _cy1), (_cx0, _cy1), "PicketFence", 2.4)
fence_line((_cx0, _cy1), (_cx0, _cy0), "PicketFence", 2.4, gap=(8.5, 13.5))          # the gate toward the lane
_ng = 0
for row_ in range(4):
    for k_ in range(7):
        if rng_e.uniform() < 0.18:
            continue
        gx_ = _cx0 + 4.0 + k_ * 2.7 + rng_e.uniform(-0.25, 0.25)
        gz_ = _cy0 + 4.5 + row_ * 4.6 + rng_e.uniform(-0.3, 0.3)
        kind_ = ["GraveRound", "GraveRound", "GraveCross", "GraveSlab"][int(rng_e.integers(0, 4))]
        put(kind_, gx_, gz_, r=-90.0 + float(rng_e.uniform(-6, 6)), s=float(rng_e.uniform(0.85, 1.15)), col=1, dy=-0.05)
        _ng += 1
put("Bench", _cx0 + 3.0, _cy1 - 2.0, r=135.0, col=1)
put("Bench", Hc[0] - 14.0, Hc[1] - 7.0, r=-90.0, col=1)                                  # by the path, looking at the pond
EAST_PLACES.append(("Hillside Chapel", Hc[0], Hc[1], 0))
# Ridge Vineyard (B1021): the stone winery barn at the top of the slope, its door toward the lane, and below it
# 14 rows of trellised vines running along the slope; a grape cart and barrels in the yard.
Wy = P["winery"]
put("RidgeWinery", Wy[0], Wy[1], r=-90.0, col=5)
board("Ridge Vineyard", RIDGE_PATHS[2]["pts"][0][0] + 3, RIDGE_PATHS[2]["pts"][0][1] + 6, Wy)
put("GrapeCart", Wy[0] - 13.0, Wy[1] - 6.5, r=-60.0, col=1)
for k_, (bx_, bz_) in enumerate(((-10.0, 6.0), (-10.5, 6.9), (-9.6, 6.9), (-9.7, -6.2))):
    put("OakBarrel", Wy[0] + bx_, Wy[1] + bz_, r=float(rng_e.uniform(0, 360)), col=1)
put("Bench", Wy[0] - 10.0, Wy[1] + 3.6, r=-90.0, col=1)
# The farm round the yard (B1685): tasting room and farm shop, equipment barn, barrel cellar, bunkhouse, the vintner's
# house (vineyard_art.py; walk-in, their boxes in colliders.json), and picked grapes waiting by the winery door.
for m_, c_, f_ in RIDGE_FARM:
    put(m_, c_[0], c_[1], r=f_, col=5)
_ft = RIDGE_FARM[0]
put("ShopSign", *local(_ft[1], _ft[2], 0.0, 6.80), r=_ft[2], col=0, y=ground(*_ft[1]) + 3.52, cell=cell("Farm Shop"))
for k_, (bx_, bz_) in enumerate(((-9.6, -3.9), (-9.6, -4.4), (-10.3, -4.1))):
    put("GrapeCrate", Wy[0] + bx_, Wy[1] + bz_, r=[90, 87, 96][k_], col=1)
_vy = P["vineyard"]
_nv = 0
for a_ in range(VINE_ROWS):
    for b_ in range(VINE_SEGS):
        vx_ = _vy[0] + (a_ - (VINE_ROWS - 1) / 2) * VINE_DX
        vz_ = _vy[1] + (b_ - (VINE_SEGS - 1) / 2) * 20.0
        put("VineRowA" if (a_ + b_) % 2 else "VineRowB", vx_, vz_, r=180.0 * int(rng_e.integers(0, 2)), col=0, dy=-0.05)
        _nv += 1
EAST_PLACES.append(("Ridge Vineyard", _vy[0], _vy[1], 0))
# The fields round the farm (B2560): from the air it was one plain lawn up to the vines' fence. A bush rose at both ends of
# every vine row, a lavender field with a cross lane to ride through, short lavender rows along the drive, and a mown hay
# meadow with its stacks. ridge_ground.py paints their soil and stubble. Their own random numbers, so nothing else moves.
_r90 = np.random.default_rng(8520)
for a_ in range(VINE_ROWS):
    for e_ in (-1, 1):
        put("RosePink" if (a_ + (e_ > 0)) % 3 == 1 else "RoseRed", _vy[0] + (a_ - (VINE_ROWS - 1) / 2) * VINE_DX, _vy[1] + e_ * (VINE_SEGS * 10.0 + 0.25),
            r=180.0 * int(_r90.integers(0, 2)), s=float(_r90.uniform(0.88, 1.08)), col=0)
for a_ in range(LAVENDER[2]):
    for lz_ in LAVENDER[3]:
        put("LavenderRow", LAVENDER[0] + (a_ - (LAVENDER[2] - 1) / 2) * LAVENDER[1], lz_, r=180.0 * int(_r90.integers(0, 2)), col=0)
for lx_, lz_ in ((3387.0, 323.6), (3385.5, 336.6)):
    put("LavenderRow", lx_, lz_, r=90.0, col=0)
for hx_, hz_ in HAY_STACKS:
    put("HayStack", hx_, hz_, r=float(_r90.uniform(-8, 8)), col=1)
# Standing Stones (B1022): an old ring of twelve stones on the hilltop, one fallen, a low flat stone in the middle.
St = P["stones"]
board("Standing Stones", RIDGE_PATHS[0]["pts"][0][0] - 4, RIDGE_PATHS[0]["pts"][0][1] + 6, St)
rng_e.uniform(0, 360)                                                                       # (keeps the later draws as they were)
put("AltarStone", St[0], St[1], r=90.0, s=1.2, col=2)
for k_ in range(12):
    # Half a step round from due east, so the rising sun comes in between the first and the last stone, the two tallest,
    # and reaches the altar stone (B1692).
    th_ = 2 * math.pi * (k_ + 0.5) / 12 + float(rng_e.uniform(-0.05, 0.05)) * (0.3 if k_ in (0, 11) else 1.0)
    rr_ = 10.5 + float(rng_e.uniform(-0.4, 0.4))
    x_, z_ = St[0] + rr_ * math.cos(th_), St[1] + rr_ * math.sin(th_)
    face_ = yaw_to(St[0] - x_, St[1] - z_)
    if k_ == 7:                                                                            # the fallen one, lying outward
        put("StandingStoneFallen", x_ + 1.5 * math.cos(th_), z_ + 1.5 * math.sin(th_), r=face_ + 180 + float(rng_e.uniform(-15, 15)), s=1.3, col=2)
        continue
    turn_, size_ = float(rng_e.uniform(-12, 12)), float(rng_e.uniform(1.2, 1.5))
    if k_ in (0, 11):
        turn_, size_ = turn_ * 0.3, 1.75
    put("StandingStoneA" if k_ in (0, 11) else ["StandingStoneA", "StandingStoneB", "StandingStoneC"][k_ % 3], x_, z_, r=face_ + turn_, s=size_, col=2)
EAST_PLACES.append(("Standing Stones", St[0], St[1], 0))
print("east ridge: graves", _ng, "vine rows", _nv)
# Canyon and mesa land (B679).
COUNTRY_PLACES.append(("Red Rock Canyon", P["canyon"][0], P["canyon"][1], 800.0))
# Pine woods and the logging camp (B680): a sawmill, log piles and a bunkhouse in a clearing.
COUNTRY_PLACES.append(("Pine Woods", P["pines"][0], P["pines"][1], 600.0))
Lc = P["logcamp"]
ly_ = yaw_to(ROADS[20]["pts"][-1][0] - Lc[0], ROADS[20]["pts"][-1][1] - Lc[1])
put("Sawmill", *local(Lc, ly_, 0, -6), r=ly_, col=2)
for k_ in range(5):
    put("LogPile", *local(Lc, ly_, -28 + 14 * k_, -32), r=ly_ + float(rng_cp.uniform(-8, 8)), col=2)
put("HomesteadShed", *local(Lc, ly_, 30, 6), r=ly_ - 90, col=2)
put("Campfire", *local(Lc, ly_, 18, 22), col=1)
board("Logging Camp", *ROADS[20]["pts"][-1], Lc)
COUNTRY_PLACES.append(("Logging Camp", Lc[0], Lc[1], 0))
# The mountain pass (B684): the hut at the saddle.
Ht = P["hut"]
put("MountainHut", Ht[0], Ht[1], r=yaw_to(ROADS[21]["pts"][-2][0] - Ht[0], ROADS[21]["pts"][-2][1] - Ht[1]), col=2, dy=HUT_SINK)
put("Campfire", Ht[0] - 8, Ht[1] - 9, col=1)
board("Mountain Pass", *ROADS[21]["pts"][1], P["pass"])
COUNTRY_PLACES.append(("Mountain Pass", P["pass"][0], P["pass"][1], 0))
COUNTRY_PLACES.append(("Mountain Hut", Ht[0], Ht[1], 0))
# Juniper Junction's rail stop (B681): a depot with its platform on a short stretch of track by the town.
Jj = P["town_rail"]
_in = math.atan2(TOWN_IN["town_rail"][1] - Jj[1], TOWN_IN["town_rail"][0] - Jj[0])
sx_, sz_ = Jj[0] - 60 * math.cos(_in), Jj[1] - 60 * math.sin(_in)
ty_ = math.degrees(math.atan2(math.cos(_in), -math.sin(_in)))               # the track runs across the way in
sy_ = ground(sx_, sz_)
put("RailStation", sx_, sz_, r=ty_ + 90, col=2, y=sy_)
for k_ in range(-8, 9):
    rx_, rz_ = local((sx_, sz_), ty_ + 90, 0, 0)
    tx_, tz_ = sx_ + k_ * 12 * math.sin(math.radians(ty_)), sz_ + k_ * 12 * math.cos(math.radians(ty_))
    tx_, tz_ = local((tx_, tz_), ty_ + 90, 0, -2.6)
    put("RailTrack", tx_, tz_, r=ty_, col=0, dy=0.02)
COUNTRY_PLACES.append(("Juniper Junction Depot", sx_, sz_, 0))
# The Dark Forest (B676): fallen trunks and old stumps on its floor.
_nd = 0
for k_ in range(900):
    x_, z_ = rng_cp.uniform(900, 2900), rng_cp.uniform(400, 2500)
    i_, j_ = int((z_ + HALF) / D), int((x_ + HALF) / D)
    if dark[i_, j_] < 0.6 or road_d[i_, j_] < 10 or pad_clear[i_, j_] < 0.5:
        continue
    put("XcLog", x_, z_, r=float(rng_cp.uniform(0, 360)), s=[float(rng_cp.uniform(1.0, 1.8)), 1.0, 1.0], col=1, dy=-0.55)
    _nd += 1
print("country places", len(COUNTRY_PLACES), "reeds", _nr, "deadfall", _nd)

# --- the hidden mer-city on the deep sea floor. Nothing of it reaches the surface: the water is opaque below 2 m and
# its color stops changing below 16 m; the tallest spire ends 14 m under the surface. The only way in is the cave.
Mc = P["mercity"]
mc_y = ground(*Mc)
rng_m = np.random.default_rng(5)
put("MerPlaza", Mc[0], Mc[1], col=2, y=mc_y + 0.05)
# Every dome is a walk-in room of its own (B528): build_town_art writes their wall and furniture boxes.
for k, room in enumerate(["Home", "Pearl", "Library", "Tea", "Shrine", "Loom"]):
    th = math.radians(60 * k + 30)
    x, z = Mc[0] + 30 * math.cos(th), Mc[1] + 30 * math.sin(th)
    put("MerDome" + room, x, z, r=yaw_to(Mc[0] - x, Mc[1] - z), s=float(rng_m.uniform(0.95, 1.15)), col=5, y=mc_y)
for th_deg, rad in ((90, 52), (270, 52), (180, 58)):
    th = math.radians(th_deg)
    x, z = Mc[0] + rad * math.cos(th), Mc[1] + rad * math.sin(th)
    put("MerSpire", x, z, r=yaw_to(Mc[0] - x, Mc[1] - z), s=1.15 if th_deg == 180 else 1.0, col=5, y=mc_y)
# --- the old sea bed's landmarks (B1113-B1119; user, Dec 24: "fill out with proposed new landmarks where the sea
# previously was", "new landmarks are good"). Map places go in SEA_PLACES, after every older place.
rng_sb = np.random.default_rng(1113)
def _road_pt(ri_, k_):
    return ROADS[ri_]["pts"][k_]
# Wild Horse Flats (B1113): open range south of the prairie road, a stone stock tank and a well, no trees.
Wf = P["wildflats"]
put("StoneWell", Wf[0] + 20, Wf[1] + 40, r=15, col=2)
for k_, (u_, v_) in enumerate(((32, 36), (8, 52))):
    put("WaterTrough", Wf[0] + u_, Wf[1] + v_, r=70 + 40 * k_, col=1)
for k_ in range(6):
    th_ = 2 * math.pi * k_ / 6
    put("Cairn", Wf[0] + 330 * math.cos(th_), Wf[1] + 300 * math.sin(th_), s=1.2, col=1)
board("Wild Horse Flats", Wf[0] + 14, ROADS[SR0]["pts"][5][1] - 10, Wf)
SEA_PLACES.append(("Wild Horse Flats", Wf[0], Wf[1], 380.0))
# Endurance Trail (B1114): a 2-mile loop off the prairie road, a cairn every 150 m, water and a hitch rail at the start.
_et = ROADS[SR0 + 2]["pts"]
_es = np.array(_et, np.float64)
_el = np.concatenate([[0], np.cumsum(np.hypot(*(_es[1:] - _es[:-1]).T))])
for d_ in np.arange(150.0, _el[-1] - 60, 150.0):
    x_, z_ = float(np.interp(d_, _el, _es[:, 0])), float(np.interp(d_, _el, _es[:, 1]))
    put("Cairn", x_ + 4, z_ + 4, s=1.1, col=1)
_e0 = _et[0]
board("Endurance Trail", _e0[0] - 10, _e0[1] - 12, _et[1])
put("WaterTrough", _e0[0] - 16, _e0[1] - 20, r=90, col=1)
put("HitchRail", _e0[0] - 8, _e0[1] - 26, r=0, col=1)
put("Bench", _e0[0] - 26, _e0[1] - 16, r=45, col=1)
print("endurance trail %.2f mi" % (_el[-1] / MI))
SEA_PLACES.append(("Endurance Trail", _e0[0], _e0[1], 0))
# Willowmere (B1115): a hamlet of four houses round a green with a well, willows and benches, one house an inn.
Wm_ = P["willowmere"]
wmy_ = ground(*Wm_)
for k_, (hm_, u_, v_, f_) in enumerate((("House2", -24, 12, 90), ("House3", 24, 14, -90), ("House4", -18, 40, 160), ("House6", 20, 42, 200))):
    hx_, hz_ = Wm_[0] + u_, Wm_[1] + v_
    put(hm_, hx_, hz_, r=f_, col=2, y=wmy_)
    if k_ == 0:
        dx_, dz_ = local((hx_, hz_), f_, 0, 8)
        inns.append({"name": "Willowmere", "x": round(dx_, 2), "z": round(dz_, 2), "y": round(wmy_, 2), "face": round(f_, 1), "price": 8})
put("StoneWell", Wm_[0], Wm_[1] + 26, r=20, col=2, y=wmy_)
# Two shops face each other across the green: Faye's general store on the west side, Lottie's tea room on the east.
for mdl_, nm_, u_, v_, f_ in (("Shop_Faye", "Faye's General Store", -36, 27, 90), ("Shop_Lottie", "Lottie's Tea Room", 36, 28, -90)):
    sx_, sz_ = Wm_[0] + u_, Wm_[1] + v_
    store(mdl_, nm_, sx_, sz_, f_, wmy_, "willowmere")
    hx_, hz_ = local((sx_, sz_), f_, -4.6, 8.6)
    put("HitchRail", hx_, hz_, r=f_, col=1, y=wmy_)
    for lx_ in (-2.6, 2.6):
        fx_, fz_ = local((sx_, sz_), f_, lx_, 5.9)
        put("FlowerPot", fx_, fz_, r=f_, col=1, y=wmy_ + 0.02)
for u_, v_, f_ in ((-8, 20, 0), (8, 32, 180)):
    put("Bench", Wm_[0] + u_, Wm_[1] + v_, r=f_, col=1, y=wmy_)
put("Mailbox", Wm_[0] + 4, Wm_[1] + 2, r=180, col=1)
for k_ in (0, 1, 3, 4):                                  # a picket fence along the front, open at the lane
    fence_line((Wm_[0] - 40 + 16 * k_, Wm_[1] - 2), (Wm_[0] - 28 + 16 * k_, Wm_[1] - 2), model="PicketFence")
# B1201: life on the green: lamps, barrels and crates by the store, planters by the tea room, garden beds by
# the houses, and reeds, stones and a bench at the mere behind the hamlet.
for u_, v_ in ((-12, 26), (12, 26)):
    put("StreetLamp", Wm_[0] + u_, Wm_[1] + v_, r=0, col=1, y=wmy_ + 0.02)
for lx_, lz_, mdl_, sc_ in ((5.8, 6.9, "LogPile", 0.45), (-5.8, 6.6, "HayStack", 0.6), (-6.6, 8.2, "HayStack", 0.45)):
    bx_, bz_ = local((Wm_[0] - 36, Wm_[1] + 27), 90, lx_, lz_)          # firewood and hay for sale by the store
    put(mdl_, bx_, bz_, r=float(lx_ * 37 % 360), s=sc_, col=1, y=wmy_)
for lx_ in (-5.4, 5.4):
    px_, pz_ = local((Wm_[0] + 36, Wm_[1] + 28), -90, lx_, 6.4)
    put("Planter", px_, pz_, r=-90, col=1, y=wmy_ + 0.02)
for u_, v_, f_ in ((-24, 12, 90), (24, 14, -90), (-18, 40, 160), (20, 42, 200)):
    gx_, gz_ = local((Wm_[0] + u_, Wm_[1] + v_), f_, 4.2, 6.6)
    put("GardenBed", gx_, gz_, r=f_, col=0, y=wmy_ + 0.02)
_rwm = np.random.default_rng(1201)
for k_ in range(40):                                             # reed beds with cattails, thickest on the far bank
    th_ = float(_rwm.uniform(0, 2 * math.pi))
    if math.sin(th_) < -0.55:                                   # the south bank, toward the hamlet, stays open
        continue
    rr_ = float(_rwm.uniform(0.94, 1.1))
    put("Reeds", _wmx + math.cos(th_) * 18 * rr_, _wmz + math.sin(th_) * 12 * rr_, r=float(_rwm.uniform(0, 360)),
        s=float(_rwm.uniform(0.8, 1.25)), col=0, dy=-0.1)
for k_ in range(6):
    th_ = float(_rwm.uniform(0, 2 * math.pi))
    put("BeachRock", _wmx + math.cos(th_) * 18 * 1.04, _wmz + math.sin(th_) * 12 * 1.04, r=float(_rwm.uniform(0, 360)),
        s=float(_rwm.uniform(0.35, 0.7)), col=0, dy=-0.2)
put("Bench", _wmx, _wmz - 16.5, r=0, col=1)
board("Willowmere", Wm_[0] + 10, ROADS[SR0]["pts"][3][1] + 10, Wm_)
SEA_PLACES.append(("Willowmere", Wm_[0], Wm_[1] + 26, 0))
# Sunflower Fields (B1116): rows of tall sunflowers in a golden field at the end of a lane off the ranch's west lane.
Sf = P["sunflowers"]
_n_sf = 0
for a_ in np.arange(-50.0, 51.0, 5.0):               # close rows, a full stand: about 240 clumps (iPad triangle budget)
    for b_ in np.arange(-30.0, 31.0, 4.0):
        if rng_sb.random() < 0.72:
            x_, z_ = Sf[0] + a_ + float(rng_sb.uniform(-1, 1)), Sf[1] + b_ + float(rng_sb.uniform(-0.8, 0.8))
            if road_d[int((z_ + HALF) / D), int((x_ + HALF) / D)] > 6:
                put("Sunflower", x_, z_, r=180 + float(rng_sb.uniform(-25, 25)), s=float(rng_sb.uniform(0.85, 1.15)), col=0)
                _n_sf += 1
_sl = ROADS[SR0 + 3]["pts"]
board("Sunflower Fields", _sl[-1][0] + 8, _sl[-1][1] + 10, Sf)
print("sunflowers", _n_sf)
SEA_PLACES.append(("Sunflower Fields", Sf[0], Sf[1], 160.0))
# Rodeo Grounds (B1117): a rail-fenced arena with three barrels, a grandstand, a judge's box, pens and a hitch rail.
Ro = P["rodeo"]
roy_ = ground(*Ro)
_rc = [(Ro[0] - 30, Ro[1] - 20), (Ro[0] + 30, Ro[1] - 20), (Ro[0] + 30, Ro[1] + 20), (Ro[0] - 30, Ro[1] + 20)]
for i in range(4):
    fence_line(_rc[i], _rc[(i + 1) % 4], gap=(26, 34) if i == 1 else None)
for u_, v_ in ((-14, -8), (14, -8), (0, 12)):
    put("Barrel", Ro[0] + u_, Ro[1] + v_, col=1, y=roy_)
put("Grandstand", Ro[0], Ro[1] - 32, r=0, col=2, y=roy_)
put("JudgeBox", Ro[0] - 36, Ro[1] + 4, r=90, col=2, y=roy_)
for k_ in range(2):
    pc_ = [(Ro[0] + 36 + 14 * k_, Ro[1] + 6), (Ro[0] + 48 + 14 * k_, Ro[1] + 6), (Ro[0] + 48 + 14 * k_, Ro[1] + 20), (Ro[0] + 36 + 14 * k_, Ro[1] + 20)]
    for i in range(4):
        fence_line(pc_[i], pc_[(i + 1) % 4])
put("HitchRail", Ro[0] + 40, Ro[1] - 12, r=90, col=1)
put("WaterTrough", Ro[0] + 44, Ro[1] - 4, r=0, col=1)
_rl = ROADS[SR0 + 4]["pts"]
board("Rodeo Grounds", _rl[0][0] - 8, _rl[0][1] - 8, Ro)
SEA_PLACES.append(("Rodeo Grounds", Ro[0], Ro[1], 0))
# Hunt Club and Polo Field (B1118): a clubhouse, a polo field with goals at each end and a hunt course of brush fences
# and logs across the open country round it.
Hc_ = P["huntclub"]
hcy_ = ground(*Hc_)
put("House5", Hc_[0] - 40, Hc_[1] + 150, r=180, col=2)
put("HitchRail", Hc_[0] - 30, Hc_[1] + 138, r=90, col=1)
put("WaterTrough", Hc_[0] - 52, Hc_[1] + 136, r=0, col=1)
for sz_ in (-1, 1):
    for sx_ in (-3.65, 3.65):
        put("PoloGoal", Hc_[0] + sx_, Hc_[1] + sz_ * 120, col=1, y=hcy_)
for sx_ in (-50, 50):                                   # rails down both sidelines mark out the field
    fence_line((Hc_[0] + sx_, Hc_[1] - 125), (Hc_[0] + sx_, Hc_[1] + 125), model="FenceRail")
for k_ in range(10):
    th_ = 2 * math.pi * k_ / 10 + 0.2
    x_, z_ = Hc_[0] + 260 * math.cos(th_), Hc_[1] + 210 * math.sin(th_)
    put("XcBrush" if k_ % 2 else "XcLog", x_, z_, r=math.degrees(-th_), col=2)
board("Hunt Club & Polo Field", ROADS[SR0 + 5]["pts"][0][0] + 10, ROADS[SR0 + 5]["pts"][0][1] - 10, Hc_)
SEA_PLACES.append(("Hunt Club & Polo Field", Hc_[0], Hc_[1], 140.0))
# Bison Ranch (B1119): a ranch on the high ground north of the sea, a house, a shed, a big corral, hay and a windmill.
Br_ = P["bisonranch"]
bry_ = ground(*Br_)
put("House6", Br_[0] - 22, Br_[1] - 10, r=180, col=2, y=bry_)
dx_, dz_ = local((Br_[0] - 22, Br_[1] - 10), 180, 0, 8)
inns.append({"name": "Bison Ranch", "x": round(dx_, 2), "z": round(dz_, 2), "y": round(bry_, 2), "face": 180.0, "price": 10})
put("HomesteadShed", Br_[0] + 18, Br_[1] - 6, r=180, col=2, y=bry_)
put("Windmill", Br_[0] + 40, Br_[1] + 30, r=200, col=1)
put("WaterTrough", Br_[0] + 36, Br_[1] + 24, r=90, col=1)
_bc = [(Br_[0] - 50, Br_[1] + 14), (Br_[0] + 30, Br_[1] + 14), (Br_[0] + 30, Br_[1] + 70), (Br_[0] - 50, Br_[1] + 70)]
for i in range(4):
    fence_line(_bc[i], _bc[(i + 1) % 4], gap=(36, 44) if i == 0 else None)
for k_ in range(4):
    put("HayStack", Br_[0] - 44 + 6 * k_, Br_[1] - 24, r=30 * k_, col=1)
rng_bi = np.random.default_rng(1117)                    # the herd: seven bison grazing in the corral (Bison.fbx)
for u_, v_ in ((-38, 24), (-26, 34), (-14, 22), (-30, 52), (-8, 46), (6, 30), (16, 58)):
    put("Bison", Br_[0] + u_ + float(rng_bi.uniform(-2, 2)), Br_[1] + v_ + float(rng_bi.uniform(-2, 2)),
        r=float(rng_bi.uniform(0, 360)), s=float(rng_bi.uniform(0.92, 1.06)), col=1)
board("Bison Ranch", ROADS[SR0 + 8]["pts"][-1][0] + 8, ROADS[SR0 + 8]["pts"][-1][1] - 10, Br_)
SEA_PLACES.append(("Bison Ranch", Br_[0], Br_[1], 0))
# Cattle Drive Camp (B1119): a drovers' camp off the west coast road, two tents, a fire, a rope corral and water.
Cd_ = P["cattlecamp"]
for u_, v_, f_ in ((-8, 6, 120), (6, 10, 220)):
    put("CampTent", Cd_[0] + u_, Cd_[1] + v_, r=f_, col=2)
put("Campfire", Cd_[0], Cd_[1], col=1)
put("WagonWreck", Cd_[0] - 14, Cd_[1] - 8, r=70, col=2)
_cc = [(Cd_[0] + 14, Cd_[1] - 16), (Cd_[0] + 40, Cd_[1] - 16), (Cd_[0] + 40, Cd_[1] + 12), (Cd_[0] + 14, Cd_[1] + 12)]
for i in range(4):
    fence_line(_cc[i], _cc[(i + 1) % 4], gap=(10, 16) if i == 3 else None)
put("WaterTrough", Cd_[0] + 27, Cd_[1] - 2, r=0, col=1)
inns.append({"name": "Cattle Drive Camp", "x": round(Cd_[0] - 3, 2), "z": round(Cd_[1] + 2, 2), "y": round(ground(*Cd_), 2), "face": 0.0, "price": 3})
board("Cattle Drive Camp", ROADS[SR0 + 7]["pts"][0][0] - 8, ROADS[SR0 + 7]["pts"][0][1] + 8, Cd_)
SEA_PLACES.append(("Cattle Drive Camp", Cd_[0], Cd_[1], 0))
# Old Stone Bridge (B1119, B1683): a fieldstone arch over Pine Brook, 16 m downstream of the prairie road's ford. The
# model's zero is the brook's surface; its deck runs down into both banks.
if STONE_BRIDGE is not None:
    sbx_, sbz_, sby_, sbw_ = STONE_BRIDGE
    put("StoneBridgeRuin", sbx_, sbz_, r=sby_, col=2, y=sbw_)
    _sa = math.radians(sby_)
    for e_ in (-1, 1):                                       # the deck must meet the ground between the posts
        gap_ = [ground(sbx_ + e_ * t_ * math.sin(_sa), sbz_ + e_ * t_ * math.cos(_sa)) - (sbw_ + 2.55 - 0.0095 * t_ * t_) for t_ in (6.0, 10.6)]
        print("old stone bridge end %+d: ground against the deck %.2f m at 6 m, %.2f m at 10.6 m" % (e_, *gap_))
        if gap_[1] < 0.05:
            raise SystemExit("the Old Stone Bridge's end hangs over the ground")
    print("old stone bridge", round(sbx_), round(sbz_))
    SEA_PLACES.append(("Old Stone Bridge", sbx_, sbz_, 0))
# Hawk Ridge Overlook (B1119): a timber lookout on the high ground above the sea's mouth, a bench and a cairn.
Hk_ = P["hawkridge"]
put("LookoutTower", Hk_[0], Hk_[1], r=200, col=2)
put("Bench", Hk_[0] - 6, Hk_[1] - 12, r=200, col=1)
put("Cairn", Hk_[0] + 10, Hk_[1] - 8, s=1.4, col=1)
board("Hawk Ridge Overlook", ROADS[SR0 + 9]["pts"][0][0] - 8, ROADS[SR0 + 9]["pts"][0][1] + 8, Hk_)
SEA_PLACES.append(("Hawk Ridge Overlook", Hk_[0], Hk_[1], 0))
# Blackberry Homestead (B1119): a cabin with a bramble patch and a kitchen garden, where you can stay the night.
Bb_ = P["blackberry"]
bby_ = ground(*Bb_)
put("House7", Bb_[0], Bb_[1], r=180, col=2, y=bby_)
dx_, dz_ = local(Bb_, 180, 0, 8)
inns.append({"name": "Blackberry Homestead", "x": round(dx_, 2), "z": round(dz_, 2), "y": round(bby_, 2), "face": 180.0, "price": 6})
put("HomesteadShed", Bb_[0] + 20, Bb_[1] + 6, r=200, col=2, y=bby_)
rng_sb.uniform(size=64)                          # (as many dice as the old bramble patch of brush jumps took, so the places after it stay put)
# The kitchen garden beside the house (B1675, user: "weirdly random garden boxes?", "And a random fence"): six raised beds
# in two rows either side of a path, two rows of blackberries on trellises behind them, a rain barrel, and one unbroken
# picket fence round it all with an open gate toward the house.
gx0_, gx1_, gz0_, gz1_, gate_ = (GARDEN_BB[k_] + Bb_[k_ // 2 if k_ < 4 else 1] for k_ in range(5))
for u_ in (-21.4, -17.2, -13.0):
    put("GardenBed", Bb_[0] + u_, Bb_[1] - 2.0, r=0, col=1, y=bby_)
    put("GardenBed", Bb_[0] + u_, Bb_[1] - 7.0, r=0, col=1, y=bby_)
for v_ in (0.9, 3.0):
    for k_ in range(4):
        put("BerryRow", Bb_[0] - 21.9 + 3.0 * k_, Bb_[1] + v_, r=0, col=1, y=bby_)
put("Barrel", gx1_ - 0.8, gz1_ - 0.8, col=1, y=bby_)
for a_, b_ in (((gx1_, gate_ - 0.65), (gx1_, gz0_)), ((gx1_, gz0_), (gx0_, gz0_)), ((gx0_, gz0_), (gx0_, gz1_)), ((gx0_, gz1_), (gx1_, gz1_)), ((gx1_, gz1_), (gx1_, gate_ + 0.65))):
    fence_line(a_, b_, model="PicketFence", y=bby_)
put("PicketGate", gx1_, gate_, r=yaw_to(0, 1) - 90.0, col=0, y=bby_)
board("Blackberry Homestead", ROADS[SR0 + 10]["pts"][0][0] + 8, ROADS[SR0 + 10]["pts"][0][1] + 6, Bb_)
SEA_PLACES.append(("Blackberry Homestead", Bb_[0], Bb_[1], 0))
# Picnic Meadow (B1119): benches under three big shade trees beside the beach lane, with a trash can.
Pm_ = P["picnic"]
for k_, (u_, v_, f_) in enumerate(((-10, 0, 30), (8, 6, 200), (0, -12, 110), (14, -8, 280))):
    put("Bench", Pm_[0] + u_, Pm_[1] + v_, r=f_, col=1)
put("TrashCan", Pm_[0] + 18, Pm_[1] + 2, col=1)
board("Picnic Meadow", Pm_[0] + 26, Pm_[1] - 14, Pm_)
SEA_PLACES.append(("Picnic Meadow", Pm_[0], Pm_[1], 120.0))
# More places out on the sea floor (B529), on the diagonals between the spires and the processional way.
MER_SPOTS = {}
for name, deg, rad in (("Shell Theater", 45, 80), ("Coral Garden", 135, 80), ("Kelp Stables", 225, 80), ("Sunken Ship", 315, 88)):
    th = math.radians(deg)
    MER_SPOTS[name] = (Mc[0] + rad * math.cos(th), Mc[1] + rad * math.sin(th))
# on the map once the sea city is found; appended last so earlier places keep their found-bit
map_places += [{"name": n_, "x": float(v_[0]), "z": float(v_[1]), "hidden": True} for n_, v_ in MER_SPOTS.items()]
map_places += _CITY_LANDMARKS_LATE                    # city landmarks (B674), last so earlier found-bits keep their index
# The bigger world's new places (B676-B684, B688), after everything older for the same reason.
map_places += [{"name": t_[1], "x": P[t_[0]][0], "z": P[t_[0]][1], "hidden": False} for t_ in TOWNS[5:8]]
map_places += [{"name": name_, "x": float(c_[0]), "z": float(c_[1]), "hidden": False} for _k, name_, c_, _y, _p in HOMES[10:14]]
_north_late = ([(t_[1], P[t_[0]][0], P[t_[0]][1], 0) for t_ in TOWNS[8:10]] + [(name_, c_[0], c_[1], 0) for _k, name_, c_, _y, _p in HOMES[14:18]]
               + LATE_PLACES + WATER_PLACES)                          # the north (B711), after PR 434's places
for n_, x_, z_, r_ in COUNTRY_PLACES + _north_late:
    map_places.append({"name": n_, "x": float(x_), "z": float(z_), "hidden": False, **({"r": float(r_)} if r_ else {})})
for n_, x_, z_, r_ in EAST_PLACES:                                    # the east ridge (B1020), after every older place
    map_places.append({"name": n_, "x": float(x_), "z": float(z_), "hidden": False, **({"r": float(r_)} if r_ else {})})
if len(map_places) > 210:
    raise SystemExit("too many map places for WorldMap.MaxPlaces (210): %d" % len(map_places))
print("map places", len(map_places))
for n_, x_, z_, r_ in WEST_PLACES:                      # the west (B1010-B1019), after every older place
    map_places.append({"name": n_, "x": float(x_), "z": float(z_), "hidden": False, **({"r": float(r_)} if r_ else {})})
if len(map_places) > 210:
    raise SystemExit("too many map places for WorldMap.MaxPlaces (210): %d" % len(map_places))
print("map places with the west", len(map_places))
rng_sea = np.random.default_rng(1110)                 # Gannet Rock (B1110): bare rock and sea grass, a seabird island
for k_ in range(60):
    x_, z_ = -4065.0 + float(rng_sea.uniform(-170, 170)), 2480.0 + float(rng_sea.uniform(-120, 120))
    sd_ = SD[int((z_ + HALF) / D), int((x_ + HALF) / D)]
    if sd_ > 2:
        if k_ % 3:
            put("BeachRock", x_, z_, r=float(rng_sea.uniform(0, 360)), s=float(rng_sea.uniform(1.4, 3.6)), col=1, dy=-0.25)
        else:
            put("DuneGrass", x_, z_, r=float(rng_sea.uniform(0, 360)), s=float(rng_sea.uniform(1.0, 1.6)), col=0, dy=-0.05)
if len(FORDS) > 2:
    SEA_PLACES.insert(0, ("Prairie Ford", FORDS[2][0], FORDS[2][1], 0))
SEA_PLACES.insert(0, ("Gannet Rock", -4065.0, 2480.0, 0))
for n_, x_, z_, r_ in SEA_PLACES:                       # the old sea bed (B1110-B1119), after every older place
    map_places.append({"name": n_, "x": float(x_), "z": float(z_), "hidden": False, **({"r": float(r_)} if r_ else {})})
for m_, name_, (li_, lj_), n_ in LANDMARKS:               # landmarks added since (B1718), after every older place
    if m_ in LATE_LANDMARKS:
        c_ = city_block_xz(li_ + (n_ - 1) / 2, lj_ + (n_ - 1) / 2)
        map_places.append({"name": name_, "x": float(c_[0]), "z": float(c_[1]), "hidden": False})
if len(map_places) > 210:
    raise SystemExit("too many map places for WorldMap.MaxPlaces (210): %d" % len(map_places))
print("map places with the old sea bed", len(map_places))
for name, model in (("Shell Theater", "MerTheater"), ("Kelp Stables", "MerStable")):
    x, z = MER_SPOTS[name]
    put(model, x, z, r=yaw_to(Mc[0] - x, Mc[1] - z), col=2, y=mc_y)          # open side toward the city
x, z = MER_SPOTS["Sunken Ship"]
put("MerWreck", x, z, r=yaw_to(Mc[0] - x, Mc[1] - z) + 75, col=2, y=mc_y)
x, z = MER_SPOTS["Kelp Stables"]
for sx in (-1, 1):
    put("MerLamp", *local((x, z), yaw_to(Mc[0] - x, Mc[1] - z), sx * 8.5, 4.0), col=1, y=mc_y)
gx, gz = MER_SPOTS["Coral Garden"]                         # a ring of big corals round a broken column, lamps and seats
for k in range(11):
    th = math.radians(360 * k / 11 + 8)
    put("Coral", gx + 9.5 * math.cos(th), gz + 9.5 * math.sin(th), r=float(rng_m.uniform(0, 360)), s=float(rng_m.uniform(2.6, 3.8)), col=0, y=mc_y)
for k in range(4):
    th = math.radians(90 * k + 45)
    put("MerLamp", gx + 5.5 * math.cos(th), gz + 5.5 * math.sin(th), col=1, y=mc_y)
    put("MerColumnBroken", gx + 3.6 * math.cos(th + 0.6), gz + 3.6 * math.sin(th + 0.6), r=float(math.degrees(-th)), col=1, y=mc_y)
put("MerColumn", gx, gz, col=1, y=mc_y)
for k in range(5):
    th = math.radians(72 * k)
    put("Kelp", gx + 13.5 * math.cos(th), gz + 13.5 * math.sin(th), r=float(rng_m.uniform(0, 360)), s=1.3, col=0, y=mc_y)
def mer_clear(x, z):
    return all((x - a) ** 2 + (z - b) ** 2 > 15.0 ** 2 for a, b in MER_SPOTS.values())
for dist in (22, 44, 66):                                   # the processional way from the cave (east) to the plaza
    put("MerArch", Mc[0] + dist, Mc[1], r=90, col=0, y=mc_y)
for dist in range(18, 80, 8):
    for sz in (-1, 1):
        if dist % 16 == 2:
            put("MerLamp", Mc[0] + dist, Mc[1] + sz * 5.2, col=1, y=mc_y)
        else:
            put("MerColumnBroken" if rng_m.random() < 0.3 else "MerColumn", Mc[0] + dist, Mc[1] + sz * 6.2,
                r=float(rng_m.uniform(0, 360)), col=1, y=mc_y)
for k in range(12):
    th = math.radians(30 * k + 15)
    put("MerLamp", Mc[0] + 16.6 * math.cos(th), Mc[1] + 16.6 * math.sin(th), col=1, y=mc_y)
for _ in range(90):
    th, rad = rng_m.uniform(0, 2 * math.pi), rng_m.uniform(40, 118)
    x, z = Mc[0] + rad * math.cos(th), Mc[1] + rad * math.sin(th)
    if abs(z - Mc[1]) < 9 and x > Mc[0] or not mer_clear(x, z):
        continue
    put("Kelp", x, z, r=float(rng_m.uniform(0, 360)), s=float(rng_m.uniform(0.8, 1.5)), col=0, y=mc_y)
for _ in range(60):
    th, rad = rng_m.uniform(0, 2 * math.pi), rng_m.uniform(19, 110)
    x, z = Mc[0] + rad * math.cos(th), Mc[1] + rad * math.sin(th)
    if abs(z - Mc[1]) < 5 and x > Mc[0] or not mer_clear(x, z):
        continue
    put("Coral", x, z, r=float(rng_m.uniform(0, 360)), s=float(rng_m.uniform(1.2, 3.0)), col=0, y=mc_y)
# Rocks on the sea floor (B686: the bare, flat floor round the plaza): boulder groups in a broken ring just outside
# the plaza's lamps, clear of the processional way and of the six paths to the dome doors, then boulders and
# smaller stones scattered out through the city. Their own random stream, so nothing placed above moves.
rng_mr = np.random.default_rng(686)
def _mer_rock():
    """The scanned sea-floor boulders (build_sea_rocks.py), taken in turn; no draw from rng_mr, so the layout stays put."""
    return "MerBoulder%d" % (1 + len(props) % 2)
_mer_keep = ([(Mc[0] + 30 * math.cos(math.radians(60 * k_ + 30)), Mc[1] + 30 * math.sin(math.radians(60 * k_ + 30)), 12.0) for k_ in range(6)]
             + [(Mc[0] + r_ * math.cos(math.radians(d_)), Mc[1] + r_ * math.sin(math.radians(d_)), 11.0) for d_, r_ in ((90, 52), (270, 52), (180, 58))]
             + [(sea_x_, Mc[1], 14.0) for sea_x_ in (Mc[0] + 92.0,)])
def mer_rock_ok(x, z):
    if abs(z - Mc[1]) < 9.5 and x > Mc[0] or not mer_clear(x, z):
        return False
    return all((x - a_) ** 2 + (z - b_) ** 2 > r_ ** 2 for a_, b_, r_ in _mer_keep)
_n_mr = 0
for k_ in range(18):
    deg_ = 20 * k_ + 10 + float(rng_mr.uniform(-4, 4))
    if min(abs((deg_ - d_ + 180) % 360 - 180) for d_ in (0, 30, 90, 150, 210, 270, 330)) < 8.5:
        continue                                              # the way in from the cave and the paths to the domes stay open
    rad_ = float(rng_mr.uniform(18.6, 21.5))
    x, z = Mc[0] + rad_ * math.cos(math.radians(deg_)), Mc[1] + rad_ * math.sin(math.radians(deg_))
    put(_mer_rock(), x, z, r=float(rng_mr.uniform(0, 360)), s=float(rng_mr.uniform(1.3, 2.4)), col=1, y=mc_y - 0.18)
    for _j in range(int(rng_mr.integers(1, 4))):              # a few small stones beside each group
        a_, d_ = float(rng_mr.uniform(0, 2 * math.pi)), float(rng_mr.uniform(1.6, 3.2))
        put(_mer_rock(), x + d_ * math.cos(a_), z + d_ * math.sin(a_), r=float(rng_mr.uniform(0, 360)), s=float(rng_mr.uniform(0.35, 0.7)), col=0, y=mc_y - 0.06)
    _n_mr += 1
for _ in range(150):
    th, rad = float(rng_mr.uniform(0, 2 * math.pi)), float(rng_mr.uniform(24, 116))
    x, z = Mc[0] + rad * math.cos(th), Mc[1] + rad * math.sin(th)
    if not mer_rock_ok(x, z):
        continue
    big_ = rng_mr.random() < 0.35
    put(_mer_rock(), x, z, r=float(rng_mr.uniform(0, 360)), s=float(rng_mr.uniform(1.6, 3.4) if big_ else rng_mr.uniform(0.4, 1.1)),
        col=1 if big_ else 0, y=mc_y - (0.25 if big_ else 0.08))
    _n_mr += 1
print("sea city rocks", _n_mr)
# The passage: the back of the land cave drops you at the mer-city's own cave mouth, and that one takes you back up.
sea_cave = (Mc[0] + 92.0, Mc[1])
put("CaveMouth", sea_cave[0], sea_cave[1], r=270, col=2, y=mc_y - 0.35)       # its mouth looks west, down the way
land_mouth = (Cv[0] + 16.0, Cv[1])
cave_y = ground(*Cv)
portals = [
    {"x": land_mouth[0] - 6.4, "y": cave_y + 1.6, "z": land_mouth[1], "sx": 1.6, "sy": 3.6, "sz": 4.2,
     "tx": sea_cave[0] - 7.0, "ty": mc_y + 0.3, "tz": sea_cave[1], "yaw": 270.0},
    {"x": sea_cave[0] + 6.4, "y": mc_y + 1.6, "z": sea_cave[1], "sx": 1.6, "sy": 3.6, "sz": 4.2,
     "tx": land_mouth[0] + 7.0, "ty": cave_y + 0.3, "tz": land_mouth[1], "yaw": 90.0},
]
sea = {"x": float(Mc[0]), "z": float(Mc[1]), "r": 122.0, "y": float(mc_y)}

# Zones where wild herds must not appear (World.WorldZones.WildOk at runtime): every establishment and road.
zones = [{"x": float(c[0]), "z": float(c[1]), "r": float(r)} for name, c, r, fall in pads if name != "city"]
zones += [{"x": float(zx_), "z": float(zz_), "r": 300.0} for zx_ in np.arange(CITY_BOX[0] + 150, CITY_BOX[1], 280.0)
          for zz_ in np.arange(CITY_BOX[2] + 150, CITY_BOX[3], 280.0) if float(city_sd_at(zx_, zz_)) < 120]
road_flat = [{"flat": [float(v) for pt in rd["pts"] for v in pt]} for rd in ROADS] + \
            [{"flat": [float(v) for pt in ln for v in pt]} for ln in LANES]
json.dump({"props": props, "signs": sign_texts, "shops": shop_doors, "people": people, "zones": zones, "roads": road_flat,
           "portals": portals, "sea": sea, "inns": inns, "markers": markers, "mapPlaces": map_places, "half": float(HALF),
           "landmarks": landmark_doors, "rivers": rivers,
           "gloom": [{"x": float(P["darkForest"][0]), "z": float(P["darkForest"][1]), "r": 700.0}, {"x": 2500.0, "z": 900.0, "r": 440.0},
                     {"x": 2150.0, "z": 2050.0, "r": 310.0}],            # the Dark Forest's sound zones (B676)
           "lanes": [{"flat": [float(v) for pt in ln for v in pt]} for ln in LANES]}, open(os.path.join(OUT, "props.json"), "w"))
print("props", len(props), "signs", len(sign_texts))

# Terrain holes where a cave passage runs through the ground (B524): grid cells (i = z row, j = x column).
holes = []
for k_, (key_, label_, mouth_, yaw_) in enumerate(CAVES):
    st_ = np.array(cave_layout.all_stations(cave_layout.layout(k_ + 1)))
    fl_ = CAVE_FLOOR[key_]
    fx_, fz_ = math.sin(math.radians(yaw_)), math.cos(math.radians(yaw_))
    ci_, cj_ = int((mouth_[1] + HALF) / D), int((mouth_[0] + HALF) / D)
    n_ = int(115 / D)
    I_, J_ = np.mgrid[ci_ - n_:ci_ + n_, cj_ - n_:cj_ + n_]
    cx_, cz_ = X[I_, J_] + D / 2, Z[I_, J_] + D / 2
    by_ = -((cx_ - mouth_[0]) * fx_ + (cz_ - mouth_[1]) * fz_)
    bx_ = -(cx_ - mouth_[0]) * fz_ + (cz_ - mouth_[1]) * fx_
    dd_ = (bx_[..., None] - st_[:, 0]) ** 2 + (by_[..., None] - st_[:, 1]) ** 2
    near_ = np.argmin(dd_, axis=-1)
    lat_ = np.sqrt(np.min(dd_, axis=-1))
    floor_ = fl_ + st_[near_, 2]
    roof_ = floor_ + st_[near_, 4]
    hmin_ = np.minimum.reduce([h[I_, J_], h[I_ + 1, J_], h[I_, J_ + 1], h[I_ + 1, J_ + 1]])
    hmax_ = np.maximum.reduce([h[I_, J_], h[I_ + 1, J_], h[I_, J_ + 1], h[I_ + 1, J_ + 1]])
    sel_ = (by_ > 7.6) & (lat_ < st_[near_, 3] / 2 + 0.6) & (hmax_ > floor_ - 0.25) & (hmin_ < roof_ + 1.0)
    for i_, j_ in zip(I_[sel_], J_[sel_]):
        holes += [int(i_), int(j_)]
    print("cave holes", key_, int(sel_.sum()), "cells")

meta = {
    "holes": holes,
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
_wdep = np.maximum(np.clip(-h, 0, 40), np.clip(RIVER_SURF - h, 0, 40))      # the river is shaded by the same map (B677)
dep = ndimage.map_coordinates(_wdep / 40.0, np.meshgrid(cw, cw, indexing="ij"), order=1)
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

# The player's world map (Assets/World/Art/Textures/world_map.jpg, north up) and the preview are the same painting:
# ground colors by layer with soft relief, sea by depth (flat beyond 30 m, so the hidden sea city leaves no trace),
# and a dot per third tree.
MAP_PX = 2048
col = np.array([[0.36, 0.52, 0.20], [0.50, 0.58, 0.26], [0.55, 0.45, 0.32], [0.80, 0.70, 0.30],
                [0.22, 0.28, 0.14], [0.86, 0.74, 0.50], [0.90, 0.84, 0.66], [0.48, 0.46, 0.44], [0.95, 0.96, 0.98], [0.72, 0.38, 0.26]])
rgb = np.tensordot(np.moveaxis(W, 0, -1), col, axes=1)
ls = np.clip(0.75 + (-gx * 0.6 + gy * 0.6) * 1.2, 0.35, 1.3)[..., None]
rgb = rgb * ls
water = ((h < 0) | (RIVER_SURF > h) | ((_cdist < 4.5) & (_cwt > 0.9)))[..., None]   # the rivers and creeks show on the map too
deep = np.clip(-h / 30, 0, 1)[..., None]
rgb = np.where(water, (1 - deep) * np.array([0.25, 0.70, 0.75]) + deep * np.array([0.05, 0.30, 0.55]), rgb)
img = np.clip(rgb[::-1] * 255, 0, 255).astype(np.uint8)    # north up
im = Image.fromarray(img).resize((MAP_PX, MAP_PX), Image.LANCZOS)
px = im.load()
for x, z, p, s, r in trees[::3]:
    u, v = int((x + HALF) / (2 * HALF) * MAP_PX), int((HALF - z) / (2 * HALF) * MAP_PX)
    if 0 <= u < MAP_PX and 0 <= v < MAP_PX:
        px[u, v] = (12, 26, 12) if p in (5, 6) else ((150, 90, 30) if p == 7 else (40, 70, 25))
# roads, the town and the show grounds drawn on top, so the map reads as a map
from PIL import ImageDraw as _MapDraw
_d = _MapDraw.Draw(im)
def _uv(x, z):
    return ((x + HALF) / (2 * HALF) * MAP_PX, (HALF - z) / (2 * HALF) * MAP_PX)
for _w, _c in ((5, (112, 96, 70)), (3, (226, 204, 156))):
    for rd in ROADS:
        _d.line([_uv(x, z) for x, z in rd["pts"]], fill=_c, width=_w, joint="curve")
_u, _v = _uv(*P["town"])
_r = 64 / (2 * HALF) * MAP_PX
_d.ellipse((_u - _r, _v - _r, _u + _r, _v + _r), fill=(196, 186, 170))        # open town: no outline, it read as a wall
for _k in ("dressage", "jump", "barrel", "racetrack"):
    _u, _v = _uv(*P[_k])
    _r = (58 if _k == "racetrack" else 30) / (2 * HALF) * MAP_PX
    _d.rectangle((_u - _r, _v - _r * 0.6, _u + _r, _v + _r * 0.6), fill=(214, 190, 140), outline=(110, 86, 60))
for _k in [k for k in P if k.startswith("farm_")]:
    _u, _v = _uv(*P[_k])
    _d.rectangle((_u - 4, _v - 3, _u + 4, _v + 3), fill=(150, 52, 40), outline=(60, 30, 24))
im.save(os.path.join(OUT, "..", "Art", "Textures", "world_map.jpg"), quality=86)
if PREVIEW:
    im.resize((1300, 1300), Image.LANCZOS).save(PREVIEW)
    print("preview", PREVIEW)

# Places added since, on the finished data, so nothing above moves (B1919-B1921): two more farms, two more shops in Wild Oaks.
import subprocess
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "late_places.py"), OUT], check=True)
# The outer half of the streets on the city's edge (B1957): added to the finished data the same way.
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "city_rim.py"), OUT], check=True)
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "map_lanes.py"), OUT], check=True)
# The Mountain Hut stands on a craggy spur its lane can climb, in place of a smooth 135 m bell (B1984, build 3748).
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "hut_hill.py"), OUT], check=True)
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "map_hut.py"), OUT], check=True)
# Ravines and bare rock on the mountains, pines instead of leafy trees up high and in the snow (B1984, build 3756).
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "mountain_ravines.py"), OUT], check=True)
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "mountain_trees.py"), OUT], check=True)
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "forest_lanes.py"), OUT], check=True)
# Ridge Vineyard: tilled soil under the vines and worn dirt at the farm doors (B1984).
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "ridge_ground.py"), OUT], check=True)
# The desert village's street: troughs, rails, barrels, a wagon, hay and a well beside it (B1984).
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "desert_life.py"), OUT], check=True)
# Packed earth under the walk-in cabins, so no grass comes up through their floors (B1984).
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "floor_ground.py"), OUT], check=True)
# Fuller grounds at the old sea floor's landmarks (B1984): added to the finished data the same way.
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "seabed_life.py"), OUT], check=True)
# The world's edge behind the city: a wooded bank in place of a bare rock rim (B1984).
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "edge_green.py"), OUT], check=True)
# Trampled ground along the front of the County Fair's stalls (B1984).
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "fair_ground.py"), OUT], check=True)
# Meadow down to the brooks' waterline in place of two even sand strips (B1984).
# Spring heads where a brook starts or stops in open land, and the Rodeo Grounds brook joined up (B1984, build 3748).
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "brook_heads.py"), OUT], check=True)
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "brook_banks.py"), OUT], check=True)
# Sand lying in soft drifts over the red rock country, in place of one even orange (B1984).
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "desert_drifts.py"), OUT], check=True)
# Low scrub in place of forest trees on the desert's sand and red rock (B1984).
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "desert_scrub.py"), OUT], check=True)
# Red slickrock spreading from the foot of the rock spires, the Stone Arch and the waterfall (B1984).
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "red_aprons.py"), OUT], check=True)
# Rough grass on the bare verge between the city's outer street and the bluffs (B1984).
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "city_verge.py"), OUT], check=True)
# The oasis: a damp bank, lush grass and a ragged edge on the sand instead of one ruled lawn (B1984)
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "oasis_ground.py"), OUT], check=True)
# Ridge pasture: hedgerows and lone shade trees in the open green west of the vineyard (B1984)
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "ridge_trees.py"), OUT], check=True)
# Canyon camp: a level terrace for the tents, cut into the bank beside the road (B1984)
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "camp_pad.py"), OUT], check=True)
# Canyon camp: trodden dirt around the fire and tents, no lawn tufts on the slickrock (B1984)
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "camp_ground.py"), OUT], check=True)
# No road gravel on the steep red cliffs: the rock under it shows (B1984, build 3756, canyon camp).
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "steep_dirt.py"), OUT], check=True)
# The old well: trodden dirt at the well and thin dry grass around it instead of a thick lawn (B1984)
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "well_ground.py"), OUT], check=True)
# Canyon country: stretches of bedded rock wall against the smooth red cliffs (B1984)
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "canyon_walls.py"), OUT], check=True)
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "wall_gaps.py"), OUT], check=True)
# Fallen rock under the canyon walls, around the rock spires and by the Stone Arch (B1984, build 3748).
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "desert_rocks.py"), OUT], check=True)
# Bunch grass, yucca and small stones at the foot of the cliffs and in the shelter of fallen rock (B1984, build 3756).
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "canyon_plants.py"), OUT], check=True)
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "falls_bank.py"), OUT], check=True)
# Damp sand, weed, driftwood, stones and marram on the beaches people visit (B1984, build 3756).
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "shore_life.py"), OUT], check=True)
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "marram_drifts.py"), OUT], check=True)
# Gannet Rock and the lighthouse cape with natural shores, no brown discs on the sea bed (B1984, build 3766).
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "sea_shapes.py"), OUT], check=True)
# Darker gravel in broad stretches across the open sand (B1984, build 3748).
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "sand_drifts.py"), OUT], check=True)
# Dry washes and low brush on the floor of the red canyons (B1984, build 3756).
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "canyon_floor.py"), OUT], check=True)
# Ridge Vineyard: a post-and-wire fence with a gate around the vines (B1984)
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "vine_fence.py"), OUT], check=True)
# Desert village: trodden earth around the houses, yard walls, a windpump and palms at the well (B1984)
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "desert_yards.py"), OUT], check=True)
# Tracks over open sand wander and are half swept over, in place of ruler-straight gray bands (B1984, build 3756).
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "desert_track.py"), OUT], check=True)
# Tongues of turf between ragged outcrops on the river bluffs, in place of one even gray band (B1984, build 3748).
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "turf_banks.py"), OUT], check=True)
# Open grassland: drifts of dry and lush tone, so a pasture seen from far is not one even green (B1984). Last of the ground paint.
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "green_drifts.py"), OUT], check=True)
# Reed beds, mud and sedge along the two marshes' pools, and no trees standing in them (B1984, build 3756).
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "reed_shores.py"), OUT], check=True)
# A darker floor under closed woods, after every other ground paint (B1984; proposed by the Ridge thread).
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "wood_shade.py"), OUT], check=True)
# No straight seam where the two passes above stop at the old sea floor's box (B1984).
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "soft_seams.py"), OUT], check=True)
# Needles, ferns and fallen trunks on the floor of the dark forest (B1984, build 3756).
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "dark_floor.py"), OUT], check=True)
# Willows and a few trees around every spring (B1984, build 3765).
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "spring_thickets.py"), OUT], check=True)
# Willows, ferns, reeds and stones along the brooks (B1984, build 3766).
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "brook_life.py"), OUT], check=True)
# Sedge drifts, a second row of reeds and low willows over the two marshes' wet ground (B1984).
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "marsh_growth.py"), OUT], check=True)
# The snow country's edge breaks up in patches and tawny grass, with pines in place of leafy trees (B1984).
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "snow_line.py"), OUT], check=True)
# And the desert's, the sagebrush country's and the canyon's: patches of sand in dry grass, sagebrush in place of trees.
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "dry_line.py"), OUT], check=True)
# Woods of old and young trees, and shrubs, ferns and fallen trunks along their edges by the roads (B1984).
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "tree_ages.py"), OUT], check=True)
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "wood_edges.py"), OUT], check=True)
# Fallen masonry, shrubs and trodden ground at the Castle Ruins (B1984).
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "ruin_yard.py"), OUT], check=True)
# Fallen blocks and red grit at the foot of the red cliffs (B1984).
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "wall_talus.py"), OUT], check=True)
# Drifts of sagebrush around the desert places (B1984, build 3765).
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "sage_flats.py"), OUT], check=True)
# B1984: and, thinner, over the whole dry country: brush in the low ground, junipers over the red hills
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "dry_country_scrub.py"), OUT], check=True)
# The slope over each cave's mouth closed again: the sky showed through the last of its openings (B1984, build 3765).
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "cave_caps.py"), OUT], check=True)
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "cave_thresholds.py"), OUT], check=True)
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "cave_hills.py"), OUT], check=True)
# No even wash of grass paint in the desert and on the sea's shore, which drew the sand olive (B1984, build 3765).
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "dry_sand.py"), OUT], check=True)
# Dunes on the bar of sand between the Saltmarsh and the sea (B1984, build 3766).
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "barrier_dunes.py"), OUT], check=True)
# Worn paths, shrubs, a clothesline and shade trees at the country homesteads (B1984).
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "homestead_yards.py"), OUT], check=True)
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "front_lawns.py"), OUT], check=True)
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "snow_patches.py"), OUT], check=True)
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "cold_rim.py"), OUT], check=True)
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "mill_yard.py"), OUT], check=True)
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "worn_grounds.py"), OUT], check=True)
# Concession wagons, strings of lamps and a trodden walk at the County Fair (B1984).
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "fair_midway.py"), OUT], check=True)
# Fenced yards, woodsheds, firewood and two cutters in the Winter Village (B1984).
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "winter_yards.py"), OUT], check=True)
# The railroad ends at a bumping post short of the houses, and the other way where the old line was torn up (B1984).
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "rail_line.py"), OUT], check=True)
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "rail_end.py"), OUT], check=True)
# Churned earth, stumps and heaps of limbs at the logging camp (B1984).
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "log_yard.py"), OUT], check=True)
# No yellow rim of dry grass beside dirt lanes and yards (B1984, build 3756). Last of all the ground paint.
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "lane_edges.py"), OUT], check=True)
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "quarry_edge.py"), OUT], check=True)
# The sea's edge runs smoothly along the beaches, not in 2 m steps (B1984).
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "smooth_shore.py"), OUT], check=True)
# Coves and points along every pond and lake in place of exact ovals, then the water's depth from the finished ground (B1984).
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "brook_bends.py"), OUT], check=True)
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "soft_land.py"), OUT], check=True)
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "pond_shores.py"), OUT], check=True)
# Crop fields side by side along the roads, with hedgerows, in place of plots at odd angles over each other (B1984).
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "farm_fields.py"), OUT], check=True)
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "bluff_gaps.py"), OUT], check=True)
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "wall_gaps.py"), OUT], check=True)
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "upper_beds.py"), OUT], check=True)
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "slope_blocks.py"), OUT], check=True)
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "overlook_edge.py"), OUT], check=True)
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "quarry_stone.py"), OUT], check=True)
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "river_woods.py"), OUT], check=True)
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "open_country.py"), OUT], check=True)
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "clear_views.py"), OUT], check=True)
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "farm_lanes.py"), OUT], check=True)
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "barn_yards.py"), OUT], check=True)
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "tide_line.py"), OUT], check=True)
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "chimney_smoke.py"), OUT], check=True)
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "mesa_tank.py"), OUT], check=True)
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "harbor_boats.py"), OUT], check=True)
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "street_ends.py"), OUT], check=True)
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "sea_way.py"), OUT], check=True)
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "tidy_up.py"), OUT], check=True)
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "snowy_roads.py"), OUT], check=True)
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "level_pads.py"), OUT], check=True)
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "fence_ends.py"), OUT], check=True)
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "desert_stone.py"), OUT], check=True)
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "marsh_floor.py"), OUT], check=True)
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "lane_edges.py"), OUT], check=True)
# again, on the new shores: its plants find the water's edge by themselves and the first set is taken out
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "seabed_life.py"), OUT], check=True)
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "water_joins.py"), OUT], check=True)
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "pond_ends.py"), OUT], check=True)
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "snow_pond.py"), OUT], check=True)
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "junction_yard.py"), OUT], check=True)
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "polo_turf.py"), OUT], check=True)
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "log_benches.py"), OUT], check=True)
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "juniper_shore.py"), OUT], check=True)
# The red country's edge thins out, the sandy patches fray, the Oasis is green only by its water, the snow's edge frays, and trees stand along the world's edge (B1984).
for _tool in ("red_rim.py", "patch_edges.py", "oasis_dry.py", "desert_scrub.py", "snow_edges.py", "rim_woods.py", "footing.py", "cave_dress.py", "town_sides.py", "mixed_woods.py", "leaf_floor.py", "tundra_cover.py", "dry_washes.py", "hill_grass.py", "wall_feet.py", "homestead_kinds.py", "porch_life.py", "town_backs.py", "town_squares.py", "chimney_smoke.py"):
    subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), _tool), OUT], check=True)
# Red Bluffs: broken caprock over the walls, fallen rock at their foot, grass and sagebrush on the flat (B2578).
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "red_bluffs.py"), OUT], check=True)
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "water_depth.py"), OUT], check=True)
# The map screen's painting, from the finished land (B1984).
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "map_ground.py"), OUT], check=True)
