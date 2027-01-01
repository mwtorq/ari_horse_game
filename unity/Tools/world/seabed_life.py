"""Fuller grounds at the landmarks on the old sea floor (B1984, user Dec 30 2026: "Move anything below 85% to at
least 85% realism"; the places read as a few props on an empty meadow).

Adds what such a place has in use, from models the game already has: a windpump, salt licks and scattered rock at
Wild Horse Flats; a fire ring, firewood, a rail and a trough at Picnic Meadow; a second bench, a rail, a fire ring
and rock outcrops at Hawk Ridge; hay, a barrel, a bench and a second rail at the Hunt Club; a chuck wagon, firewood,
hay, a rail and a salt lick at Cattle Drive Camp; salt licks, firewood and a barrel at Bison Ranch; hay and benches at
the Rodeo Grounds. Run after make_world.py and its other post-passes (make_world.py calls it); it only adds to
props.json, marks what it adds ("life": "seabed") and replaces its own props on a rerun, so nothing is added twice.
A prop that would stand within 2.6 m of anything already placed (3.4 m of a fence rail or a bison) is left out.

    python3 -I Tools/world/seabed_life.py Assets/World/Data
"""
import json, math, os, random, sys, zlib
import numpy as np

OUT = sys.argv[1]
HALF, D, N = 4500.0, 600.0 / 256, 3841
FLOOR, HSCALE = -60.0, 700.0

path = os.path.join(OUT, "props.json")
data = json.load(open(path, encoding="utf-8"))
props = data["props"]
P = json.load(open(os.path.join(OUT, "world.json"), encoding="utf-8"))["places"]
hq = np.cumsum(np.frombuffer(zlib.decompress(open(os.path.join(OUT, "height.bin"), "rb").read()), "<u2").reshape(N, N).astype(np.int64), axis=1) & 0xFFFF
h = hq / 65535.0 * HSCALE + FLOOR


def ground(x, z):
    fi, fj = (z + HALF) / D, (x + HALF) / D
    i, j = int(fi), int(fj)
    a, b = fi - i, fj - j
    return float(h[i, j] * (1 - a) * (1 - b) + h[i, j + 1] * (1 - a) * b + h[i + 1, j] * a * (1 - b) + h[i + 1, j + 1] * a * b)


props[:] = [p for p in props if p.get("life") != "seabed"]
like = {}                                            # each model's collider kind and color slot, as make_world.py places it
for p in props:
    like.setdefault(p["m"], (p.get("col", 0), p.get("c", -1)))
like.setdefault("PoloScore", (1, -1))            # a box collider, as the goals have
like.setdefault("PoloLines", (0, -1))            # new with this pass: flat chalk, nothing to bump into
rnd = random.Random(1984)
# (place, model, east, north, turn, size, sunk)
ADD = [
    ("wildflats", "WindPump", 26, 58, 0, 1.0, 0.0), ("wildflats", "SaltLick", 14, 46, 30, 1.0, 0.0), ("wildflats", "SaltLick", 37, 44, 200, 1.0, 0.0),
    ("wildflats", "HitchRail", 10, 37, 15, 1.0, 0.0), ("wildflats", "Bench", 25, 33, 195, 1.0, 0.0),
    ("picnic", "Campfire", 2, -2, 0, 1.0, 0.0), ("picnic", "LogPile", 5.5, -4.5, 60, 0.4, 0.0), ("picnic", "Barrel", 16.5, 5, 0, 1.0, 0.0),
    ("picnic", "HitchRail", -18, 10, 30, 1.0, 0.0), ("picnic", "WaterTrough", -22, 15, 30, 1.0, 0.0),
    ("hawkridge", "Bench", 7, -12, 160, 1.0, 0.0), ("hawkridge", "HitchRail", -13, -6, 110, 1.0, 0.0), ("hawkridge", "Campfire", 11, -19, 0, 1.0, 0.0),
    ("hawkridge", "LogPile", 14, -21.5, 100, 0.4, 0.0),
    ("huntclub", "HayStack", -36, 145, 20, 0.6, 0.0), ("huntclub", "Barrel", -26, 143, 0, 1.0, 0.0), ("huntclub", "Bench", -44, 141, 0, 1.0, 0.0),
    ("huntclub", "HitchRail", -30, 131, 90, 1.0, 0.0), ("huntclub", "SaltLick", -56, 131, 0, 1.0, 0.0),
    ("cattlecamp", "ChuckWagon", -19, -17, 40, 1.0, 0.0), ("cattlecamp", "LogPile", 4.5, -5, 30, 0.4, 0.0), ("cattlecamp", "Barrel", -10, -3, 0, 1.0, 0.0),
    ("cattlecamp", "HitchRail", 19, -17, 0, 1.0, 0.0), ("cattlecamp", "SaltLick", 31, 4, 0, 1.0, 0.0), ("cattlecamp", "HayStack", 22, -9, 70, 0.6, 0.0),
    ("bisonranch", "SaltLick", -20, 41, 0, 1.0, 0.0), ("bisonranch", "SaltLick", 1, 39, 90, 1.0, 0.0), ("bisonranch", "Barrel", 23, -2.5, 0, 1.0, 0.0),
    ("bisonranch", "LogPile", 13.5, -9.5, 0, 0.5, 0.0),
    ("rodeo", "HayStack", 47, -17, 10, 0.7, 0.0), ("rodeo", "HayStack", 49.5, -13.5, 80, 0.5, 0.0), ("rodeo", "Bench", 35, -25, 0, 1.0, 0.0),
    ("rodeo", "Bench", 30, -25, 0, 1.0, 0.0),
    # The polo field (B1984) was an empty lawn with four goal posts: a stand and two tents on the west sideline, benches on
    # the east one, and rails, a trough and hay for the ponies behind the stand.
    ("huntclub", "Grandstand", -66, 0, 90, 1.0, 0.0), ("huntclub", "FairTent", -62, 42, 90, 1.0, 0.0), ("huntclub", "FairTent", -62, -42, 90, 1.0, 0.0),
    ("huntclub", "Bench", 56, 14, 270, 1.0, 0.0), ("huntclub", "Bench", 56, 0, 270, 1.0, 0.0), ("huntclub", "Bench", 56, -14, 270, 1.0, 0.0),
    ("huntclub", "HitchRail", -78, 24, 0, 1.0, 0.0), ("huntclub", "HitchRail", -78, -24, 0, 1.0, 0.0), ("huntclub", "WaterTrough", -80, 0, 90, 1.0, 0.0),
    ("huntclub", "HayStack", -82, 34, 40, 0.6, 0.0), ("huntclub", "Barrel", -58, 60, 0, 1.0, 0.0), ("huntclub", "Barrel", -58, -60, 0, 1.0, 0.0),
    ("huntclub", "PoloLines", 0, 0, 0, 1.0, 0.0),
    ("huntclub", "PoloScore", 54, 60, 0, 1.0, 0.0), ("huntclub", "PoloScore", 54, -60, 0, 1.0, 0.0),   # scoreboards outside the east rail                       # chalk lines on the mown field
]
# Willowmere (B1984, fifth pass: the village read as four bare houses on a lawn): each house gets its mailbox at the
# lane, pots by the door and a barrel at the side; the green gets a trough by Faye's rail and two more benches.
for hx, hz, hr in ((-24, 12, 90), (24, 14, 270), (-18, 40, 160), (20, 42, 200)):
    fx, fz = math.sin(math.radians(hr)), math.cos(math.radians(hr))         # the house's front, Unity yaw
    sx, sz = fz, -fx                                                         # and its right side
    for model, out, side, turn in (("Mailbox", 10.0, 3.2, hr), ("FlowerPot", 7.4, 1.7, hr), ("FlowerPot", 7.4, -1.7, hr), ("Barrel", 0.0, 6.6, 0)):   # the houses are 10 by 12.2 m
        ADD.append(("willowmere", model, round(hx + fx * out + sx * side, 1), round(hz + fz * out + sz * side, 1), float(turn), 1.0, 0.0))
ADD += [("willowmere", "WaterTrough", -24.0, 36.5, 90, 1.0, 0.0), ("willowmere", "Bench", -6.0, 50.0, 180, 1.0, 0.0), ("willowmere", "Bench", 6.0, 8.0, 0, 1.0, 0.0),
        # the Rodeo Grounds and Cattle Drive Camp in use: barrels set out for a run, rails and water for the horses, a third tent
        ("rodeo", "Barrel", 8, 12, 0, 1.0, 0.0), ("rodeo", "Barrel", -8, 12, 0, 1.0, 0.0), ("rodeo", "Barrel", 0, -10, 0, 1.0, 0.0),
        ("rodeo", "HitchRail", 40, 5, 90, 1.0, 0.0), ("rodeo", "WaterTrough", 42, 12, 90, 1.0, 0.0), ("rodeo", "HayStack", 44, 20, 30, 0.6, 0.0),
        ("cattlecamp", "CampTent", -30, 6, 120, 1.0, 0.0), ("cattlecamp", "Bench", 0, 6, 0, 1.0, 0.0), ("cattlecamp", "Barrel", -21, -11, 0, 1.0, 0.0),
        ("hawkridge", "Barrel", -10, -10, 0, 1.0, 0.0), ("hawkridge", "WaterTrough", -15, -2, 110, 1.0, 0.0),
        # fifth pass (B1984): from a distance these four still read as a few props on a lawn. A second stand and two
        # show tents at the rodeo, another tent, hay and a wind pump at the cattle camp, a ranger's tent and a second
        # cairn at Hawk Ridge, a herder's tent with hay and a barrel by the well on the flats.
        ("rodeo", "Grandstand", 27, -32, 0, 1.0, 0.0), ("rodeo", "FairTent", -24, -32, 0, 1.0, 0.0), ("rodeo", "FairTent", -36, -31, 0, 1.0, 0.0),
        ("rodeo", "Bench", -37, -10, 90, 1.0, 0.0), ("rodeo", "Bench", -37, -16, 90, 1.0, 0.0), ("rodeo", "HayStack", 44, -26, 50, 0.6, 0.0),
        ("cattlecamp", "CampTent", -4, -21, 30, 1.0, 0.0), ("cattlecamp", "HayStack", 36, -22, 20, 0.7, 0.0), ("cattlecamp", "WindPump", 46, -26, 0, 1.0, 0.0),
        ("hawkridge", "CampTent", 17, -13, 200, 1.0, 0.0), ("hawkridge", "Cairn", -19, 9, 0, 0.8, 0.0),
        ("wildflats", "CampTent", 42, 53, 200, 1.0, 0.08), ("wildflats", "HayStack", 37, 52, 60, 0.6, 0.0), ("wildflats", "Barrel", 23, 43, 0, 1.0, 0.0)]
for place, count, r0, r1, s0, s1 in (("wildflats", 14, 22, 150, 0.6, 1.7), ("hawkridge", 9, 9, 34, 0.5, 1.5)):   # weathered rock in the grass
    for _ in range(count):
        a, r = rnd.uniform(0, 2 * math.pi), rnd.uniform(r0, r1)
        ADD.append((place, "BeachRock", round(r * math.cos(a), 1), round(r * math.sin(a), 1), round(rnd.uniform(0, 360), 1), round(rnd.uniform(s0, s1), 2), 0.22))

added, skipped = 0, []
for place, model, dx, dz, turn, size, sunk in ADD:
    if place not in P or model not in like:
        skipped.append((place, model, "no such place or model"))
        continue
    x, z = P[place][0] + dx, P[place][1] + dz
    clear = True
    for p in props:
        far = 3.4 if p["m"] in ("FenceRail", "Bison", "PicketFence") else 2.6
        if abs(p["x"] - x) < far and abs(p["z"] - z) < far:
            clear = False
            break
    if not clear:
        skipped.append((place, model, "something stands there"))
        continue
    col, c = like[model]
    props.append({"m": model, "x": round(x, 3), "y": round(ground(x, z) - sunk * size, 3), "z": round(z, 3), "r": float(turn), "s": [size, size, size],
                  "col": col, "c": c, "life": "seabed"})
    added += 1
json.dump(data, open(path, "w"))

# The polo field is mown lawn, not a wildflower meadow (B1984, third pass): inside its fence the ground is all short
# grass, and so are 6 m of sideline beyond it. Sets the same weights each run.
if "huntclub" in P:
    LAYERS = 10
    sp = os.path.join(OUT, "splat.bin")
    raw = zlib.decompress(open(sp, "rb").read())
    S = int(round((len(raw) / LAYERS) ** 0.5))
    splat = np.frombuffer(raw, np.uint8).reshape(S, S, LAYERS).copy()
    DS = 2 * HALF / S
    cx, cz = P["huntclub"][0], P["huntclub"][1]
    i0, i1 = int((cz - 123 + HALF) / DS), int((cz + 123 + HALF) / DS) + 1
    j0, j1 = int((cx - 56 + HALF) / DS), int((cx + 56 + HALF) / DS) + 1
    lawn = np.zeros(LAYERS, np.uint8)
    lawn[0] = 255                                    # layer 0 is "grass", the short lawn
    before = splat[i0:i1, j0:j1].copy()
    splat[i0:i1, j0:j1] = lawn
    if not np.array_equal(before, splat[i0:i1, j0:j1]):
        open(sp, "wb").write(zlib.compress(np.ascontiguousarray(splat).tobytes(), 9))
    print("seabed life: polo field mown, %d ground cells" % ((i1 - i0) * (j1 - j0)))
# Willowmere stood in an untrodden wildflower meadow (B1984, fourth pass): its green is kept short, and worn earth
# paths run from the lane to the well, around it, and across to the two shops and each house door. Sets the same
# weights each run: the green's cells are written whole, then the paths over them.
if "willowmere" in P:
    LAYERS = 10
    sp = os.path.join(OUT, "splat.bin")
    raw = zlib.decompress(open(sp, "rb").read())
    S = int(round((len(raw) / LAYERS) ** 0.5))
    splat = np.frombuffer(raw, np.uint8).reshape(S, S, LAYERS).copy()
    DS = 2 * HALF / S
    wx, wz = P["willowmere"]
    i0, i1 = int((wz - 9 + HALF) / DS), int((wz + 58 + HALF) / DS) + 1
    j0, j1 = int((wx - 46 + HALF) / DS), int((wx + 46 + HALF) / DS) + 1
    zz, xx = np.meshgrid((np.arange(i0, i1) + 0.5) * DS - HALF - wz, (np.arange(j0, j1) + 0.5) * DS - HALF - wx, indexing="ij")
    def seg(ax, az, bx, bz):
        t = np.clip(((xx - ax) * (bx - ax) + (zz - az) * (bz - az)) / max((bx - ax) ** 2 + (bz - az) ** 2, 1e-6), 0, 1)
        return np.hypot(xx - ax - t * (bx - ax), zz - az - t * (bz - az))
    d = np.minimum.reduce([seg(0, -9, 0, 21), np.abs(np.hypot(xx, zz - 26) - 5.0),                 # the lane in, a ring around the well
                           seg(-5, 26, -29, 27), seg(5, 26, 29, 28),                                # to Faye's and Lottie's doors
                           seg(-4, 12, -17, 12), seg(4, 14, 17, 14), seg(-3, 30, -12, 37), seg(3, 30, 13, 38)])   # to the four houses
    w = np.clip(1.5 - d / 1.6, 0, 1) * 0.85
    cell = np.zeros((i1 - i0, j1 - j0, LAYERS), np.float64)
    cell[..., 0] = 255 * (1 - w)                       # layer 0 "grass", the short lawn
    cell[..., 2] = 255 * w                             # layer 2 "path", worn earth
    new = np.round(cell).astype(np.uint8)
    if not np.array_equal(splat[i0:i1, j0:j1], new):
        splat[i0:i1, j0:j1] = new
        open(sp, "wb").write(zlib.compress(np.ascontiguousarray(splat).tobytes(), 9))
    print("seabed life: Willowmere green mown with paths, %d ground cells" % ((i1 - i0) * (j1 - j0)))
print("seabed life: %d props added, %d left out %s" % (added, len(skipped), skipped))
