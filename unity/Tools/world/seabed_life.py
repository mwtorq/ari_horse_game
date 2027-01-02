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
import bisect, json, math, os, random, sys, zlib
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
like.setdefault("OakBarrel", like.get("Barrel", (1, -1)))
like.setdefault("PoloScore", (1, -1))            # a box collider, as the goals have
like.setdefault("PorchChair", (1, -1))
like.setdefault("PoloRack", (1, -1))
like.setdefault("YardShrubA", (1, -1))           # Willowmere's shrubs (build_yard_shrubs.py): a box, so nobody rides through them
like.setdefault("YardShrubB", (1, -1))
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
    ("huntclub", "HayStack", -28, 148, 20, 0.9, 0.0), ("huntclub", "Barrel", -26, 143, 0, 1.0, 0.0), ("huntclub", "Bench", -44, 141, 0, 1.0, 0.0),
    ("huntclub", "HitchRail", -30, 131, 90, 1.0, 0.0), ("huntclub", "SaltLick", -56, 131, 0, 1.0, 0.0),
    ("cattlecamp", "ChuckWagon", -19, -17, 40, 1.0, 0.0), ("cattlecamp", "LogPile", 4.5, -5, 30, 0.4, 0.0), ("cattlecamp", "Barrel", -10, -3, 0, 1.0, 0.0),
    ("cattlecamp", "HitchRail", 19, -17, 0, 1.0, 0.0), ("cattlecamp", "SaltLick", 31, 4, 0, 1.0, 0.0), ("cattlecamp", "HayStack", 22, -9, 70, 0.9, 0.0),
    ("bisonranch", "SaltLick", -20, 41, 0, 1.0, 0.0), ("bisonranch", "SaltLick", 1, 39, 90, 1.0, 0.0), ("bisonranch", "Barrel", 23, -2.5, 0, 1.0, 0.0),
    ("bisonranch", "LogPile", 13.5, -9.5, 0, 0.5, 0.0),
    ("rodeo", "HayStack", 47, -17, 10, 0.9, 0.0), ("rodeo", "HayStack", 49.5, -13.5, 80, 0.9, 0.0), ("rodeo", "Bench", 35, -25, 0, 1.0, 0.0),
    ("rodeo", "Bench", 30, -25, 0, 1.0, 0.0),
    # The polo field (B1984) was an empty lawn with four goal posts: a stand and two tents on the west sideline, benches on
    # the east one, and rails, a trough and hay for the ponies behind the stand.
    ("huntclub", "Grandstand", -66, 0, 90, 1.0, 0.0), ("huntclub", "FairTent", -62, 42, 90, 1.0, 0.0), ("huntclub", "FairTent", -62, -42, 90, 1.0, 0.0),
    ("huntclub", "Bench", 56, 14, 270, 1.0, 0.0), ("huntclub", "Bench", 56, 0, 270, 1.0, 0.0), ("huntclub", "Bench", 56, -14, 270, 1.0, 0.0),
    ("huntclub", "HitchRail", -78, 24, 0, 1.0, 0.0), ("huntclub", "HitchRail", -78, -24, 0, 1.0, 0.0), ("huntclub", "WaterTrough", -80, 0, 90, 1.0, 0.0),
    ("huntclub", "HayStack", -82, 34, 40, 0.9, 0.0), ("huntclub", "Barrel", -58, 60, 0, 1.0, 0.0), ("huntclub", "Barrel", -58, -60, 0, 1.0, 0.0),
    ("huntclub", "PoloLines", 0, 0, 0, 1.0, 0.0),
    ("huntclub", "PoloRack", -32.6, 134.2, 82, 1.0, 0.0), ("huntclub", "PoloRack", 57.0, 21.5, 270, 1.0, 0.0),       # the players' mallets, balls and trunk: by the ponies behind the north goal, and by the east benches
    ("huntclub", "PoloScore", 54, 60, 0, 1.0, 0.0), ("huntclub", "PoloScore", 54, -60, 0, 1.0, 0.0),   # scoreboards outside the east rail                       # chalk lines on the mown field
]
# Willowmere (B1984, fifth pass: the village read as four bare houses on a lawn): each house gets its mailbox at the
# lane, pots by the door and a barrel at the side; the green gets a trough by Faye's rail and two more benches.
for hx, hz, hr in ((-24, 12, 90), (24, 14, 270), (-18, 40, 160), (20, 42, 200)):
    fx, fz = math.sin(math.radians(hr)), math.cos(math.radians(hr))         # the house's front, Unity yaw
    sx, sz = fz, -fx                                                         # and its right side
    for model, out, side, turn in (("Mailbox", 10.0, 3.2, hr), ("FlowerPot", 7.4, 1.7, hr), ("FlowerPot", 7.4, -1.7, hr), ("Barrel", 0.0, 6.6, 0)):   # the houses are 10 by 12.2 m
        ADD.append(("willowmere", model, round(hx + fx * out + sx * side, 1), round(hz + fz * out + sz * side, 1), float(turn), 1.0, 0.0))
    # seventh pass: shrubs at the foot of both side walls (4.8 m out), a round one at the front corner, low ones behind
    # it; the right wall keeps its barrel
    for side in (-1, 1):
        for model, out in (("YardShrubA", 4.3), ("YardShrubB", 2.1)) + ((("YardShrubB", -0.6),) if side < 0 else ()) + (("YardShrubB" if side > 0 else "YardShrubA", -3.3),):
            ADD.append(("willowmere", model, round(hx + fx * out + sx * side * 5.65, 2), round(hz + fz * out + sz * side * 5.65, 2), float((hr + 90 + 180 * (side > 0) + 4 * out) % 360), 1.0, 0.0))
ADD += [("willowmere", "WaterTrough", -24.0, 36.5, 90, 1.0, 0.0), ("willowmere", "Bench", -6.0, 50.0, 180, 1.0, 0.0), ("willowmere", "Bench", 6.0, 8.0, 0, 1.0, 0.0),
        # sixth pass: what stands behind a house: washing on a line, an outhouse, a rain barrel at the tea room
        ("willowmere", "Clothesline", -35.0, 8.0, 0, 1.0, 0.0), ("willowmere", "Outhouse", 36.5, 8.5, 270, 1.0, 0.0),
        ("willowmere", "Clothesline", -21.6, 49.9, 250, 1.0, 0.0), ("willowmere", "Outhouse", 23.6, 51.9, 200, 1.0, 0.0),
        ("willowmere", "OakBarrel", 29.8, 36.5, 0, 1.0, 0.0),
        # the Rodeo Grounds and Cattle Drive Camp in use: barrels set out for a run, rails and water for the horses, a third tent
        ("rodeo", "Barrel", 8, 12, 0, 1.0, 0.0), ("rodeo", "Barrel", -8, 12, 0, 1.0, 0.0), ("rodeo", "Barrel", 0, -10, 0, 1.0, 0.0),
        ("rodeo", "HitchRail", 40, 5, 90, 1.0, 0.0), ("rodeo", "WaterTrough", 42, 12, 90, 1.0, 0.0), ("rodeo", "HayStack", 44, 20, 30, 0.9, 0.0),
        ("cattlecamp", "CampTent", -30, 6, 120, 1.0, 0.0), ("cattlecamp", "LogBench", -0.6, 2.9, 345, 1.0, 0.02), ("cattlecamp", "LogBench", -2.8, -1.5, 62, 1.0, 0.02), ("cattlecamp", "LogBench", 2.9, 1.0, 74, 0.95, 0.02), ("cattlecamp", "Barrel", -21, -11, 0, 1.0, 0.0),
        ("hawkridge", "Barrel", -10, -10, 0, 1.0, 0.0), ("hawkridge", "WaterTrough", -15, -2, 110, 1.0, 0.0),
        # fifth pass (B1984): from a distance these four still read as a few props on a lawn. A second stand and two
        # show tents at the rodeo, another tent, hay and a wind pump at the cattle camp, a ranger's tent and a second
        # cairn at Hawk Ridge, a herder's tent with hay and a barrel by the well on the flats.
        ("rodeo", "Grandstand", 27, -32, 0, 1.0, 0.0), ("rodeo", "FairTent", -24, -32, 0, 1.0, 0.0), ("rodeo", "FairTent", -36, -31, 0, 1.0, 0.0),
        ("rodeo", "Bench", -37, -10, 90, 1.0, 0.0), ("rodeo", "Bench", -37, -16, 90, 1.0, 0.0), ("rodeo", "HayStack", 44, -26, 50, 0.9, 0.0),
        ("cattlecamp", "CampTent", -4, -21, 30, 1.0, 0.0), ("cattlecamp", "HayStack", 36, -22, 20, 0.9, 0.0), ("cattlecamp", "WindPump", 46, -26, 0, 1.0, 0.0),
        ("hawkridge", "CampTent", 17, -13, 200, 1.0, 0.0), ("hawkridge", "Cairn", -19, 9, 0, 0.8, 0.0),
        ("wildflats", "CampTent", 42, 53, 200, 1.0, 0.08), ("wildflats", "HayStack", 37, 52, 60, 0.9, 0.0), ("wildflats", "Barrel", 23, 43, 0, 1.0, 0.0)]
# Picnic Meadow had benches and no table, and no one's picnic on the grass (B1984, build 3756).
for m_ in ("PicnicTable", "PicnicSpread", "XcFlags", "LogBench"):
    like.setdefault(m_, (1 if m_ in ("PicnicTable", "LogBench") else 0, -1))
ADD += [("picnic", "PicnicTable", 15.0, -2.6, 25, 1.0, 0.0), ("picnic", "PicnicTable", 6.5, -11.5, 340, 1.0, 0.0), ("picnic", "PicnicTable", -5.0, 7.0, 80, 1.0, 0.0),
        ("picnic", "PicnicSpread", 19.5, -6.5, 200, 1.0, 0.0), ("picnic", "PicnicSpread", 11.0, 13.0, 75, 1.0, 0.0)]
# Sunflower Fields (B1984, build 3756: clumps four metres apart on bright yellow stubble). make_world.py's clumps make way
# for drilled rows that fill the field, facing east to the lane you come by, with a riding alley down the middle and one
# across it, and dark worked soil between them (WORN below).
if "sunflowers" in P:
    props[:] = [p for p in props if p["m"] != "Sunflower"]
    sx, sz = P["sunflowers"][0], P["sunflowers"][1]
    sun = random.Random(1116)
    near_ = [p for p in props if abs(p["x"] - sx) < 70 and abs(p["z"] - sz) < 50]
    sunflowers = 0
    for i in range(33):
        for j in range(14):
            dx, dz = -52.0 + 3.25 * i, -30.9 + 4.5 * j + (2.2 if j > 6 else 0.0)
            if abs(dx) < 2.0 or (abs(dx) > 50 and sun.random() < 0.4) or (abs(dz) > 28 and sun.random() < 0.25):
                continue
            x, z = sx + dx + sun.uniform(-0.1, 0.1), sz + dz + sun.uniform(-0.15, 0.15)
            if any(abs(p["x"] - x) < 3.6 and abs(p["z"] - z) < 4.2 for p in near_):
                continue
            props.append({"m": "Sunflower", "x": round(x, 3), "y": round(ground(x, z), 3), "z": round(z, 3), "r": round(90 + sun.uniform(-3, 3), 2),
                          "s": [round(v, 3) for v in [sun.uniform(0.94, 1.08)] * 3], "col": 0, "c": -1, "life": "seabed"})
            sunflowers += 1
    print("seabed life:", sunflowers, "blocks of sunflowers in rows")
# Blackberry Homestead's front yard (B1984): the lane stopped short in the grass and nothing stood before the porch. A
# trodden walk to the door (WORN below), wild blackberry thickets, wash on the line, shrubs at the porch's corners and
# firewood by the wall. The lodging's stall and rail find their own clear spot beside them (WorldTown.Lodging.cs).
for m_ in ("LaundryLine", "Bramble", "YardShrubA", "YardShrubB"):
    like.setdefault(m_, (0, -1))
ADD += [("blackberry", "YardShrubA", 5.7, -6.2, 30, 1.0, 0.03), ("blackberry", "YardShrubB", -5.8, -6.2, 200, 0.95, 0.03), ("blackberry", "LaundryLine", 10.5, 4.5, 78, 1.0, 0.0),
        ("blackberry", "Bramble", 17.2, -9.0, 20, 1.0, 0.02), ("blackberry", "Bramble", 20.2, -10.6, 130, 1.15, 0.02), ("blackberry", "Bramble", 23.2, -9.0, 260, 0.95, 0.02),
        ("blackberry", "Bramble", -28.0, -6.5, 80, 1.1, 0.02), ("blackberry", "Bramble", -28.5, -3.2, 190, 0.95, 0.02), ("blackberry", "Bramble", -6.5, -21.0, 300, 0.9, 0.02),
        ("blackberry", "Bramble", 7.2, -19.5, 45, 1.05, 0.02), ("blackberry", "LogPile", 6.6, 0.5, 90, 0.45, 0.0),
        # pots by the steps, and the well with a bench in the shade of a tree (set below)
        ("blackberry", "FlowerPot", 1.75, -7.5, 0, 1.0, 0.0), ("blackberry", "FlowerPot", -1.75, -7.5, 70, 0.95, 0.0),
        ("blackberry", "StoneWell", 9.8, -8.6, 25, 0.9, 0.0), ("blackberry", "PorchChair", 2.15, -5.75, 189, 1.0, -0.09), ("blackberry", "PorchChair", 3.35, -5.75, 172, 1.0, -0.09),
        # two rockers on the porch, whose floor is 9 cm up
        ("blackberry", "Bench", 13.6, -4.6, 205, 1.0, 0.0)]
# Hawk Ridge read as a lawn with a tower on it (B1984): a ledge of bedrock breaks out of the grass beside the tower, with
# blackberry growing in its lee.
ADD += [("hawkridge", "BeachRock", -7.0, 13.0, 20, 2.6, 0.45), ("hawkridge", "BeachRock", -4.0, 15.0, 110, 3.3, 0.6), ("hawkridge", "BeachRock", -0.9, 12.6, 200, 2.4, 0.4),
        ("hawkridge", "BeachRock", 2.4, 14.8, 290, 2.9, 0.5), ("hawkridge", "BeachRock", -3.2, 18.4, 65, 2.2, 0.4), ("hawkridge", "BeachRock", 5.8, 17.2, 150, 1.9, 0.35),
        ("hawkridge", "Bramble", -10.2, 15.8, 40, 0.9, 0.02), ("hawkridge", "Bramble", 5.6, 13.2, 210, 0.8, 0.02)]
# The Endurance Trail's start (B1984): the sign and the trough stood in the middle of the trail itself. They stand beside
# it now, with a vet's tent, hay, a second bench and a barrel, and flags either side of the trail where a ride sets out.
START = (-3500.0, 760.0)
P.setdefault("endurance", list(START))
for p in props:
    for model, x0, z0, x1, z1 in (("FarmSign", -10, -12, 9.5, -10), ("WaterTrough", -16, -20, -9, -32)):
        if p["m"] == model and math.hypot(p["x"] - START[0] - x0, p["z"] - START[1] - z0) < 0.6:
            p["x"], p["z"] = round(START[0] + x1, 3), round(START[1] + z1, 3)
            p["y"] = round(ground(p["x"], p["z"]), 3)
ADD += [("endurance", "FairTent", 17.5, -24.0, 270, 1.0, 0.0), ("endurance", "XcFlags", 1.0, -17.0, 0, 1.0, 0.0), ("endurance", "HayStack", -3.5, -34.0, 25, 0.9, 0.0),
        ("endurance", "Bench", 11.5, -16.0, 90, 1.0, 0.0), ("endurance", "Barrel", 11.0, -19.5, 0, 1.0, 0.0), ("endurance", "CampTent", -11.0, -40.0, 20, 1.0, 0.0),
        ("endurance", "LogPile", -6.0, -21.5, 80, 0.4, 0.0), ("endurance", "BeachRock", 23.0, -13.0, 40, 0.9, 0.22), ("endurance", "BeachRock", 25.4, -15.9, 190, 0.5, 0.22)]
for place, count, r0, r1, s0, s1 in (("wildflats", 14, 22, 150, 0.6, 1.7), ("hawkridge", 9, 9, 34, 0.5, 1.5)):   # weathered rock in the grass
    for _ in range(count):
        a, r = rnd.uniform(0, 2 * math.pi), rnd.uniform(r0, r1)
        ADD.append((place, "BeachRock", round(r * math.cos(a), 1), round(r * math.sin(a), 1), round(rnd.uniform(0, 360), 1), round(rnd.uniform(s0, s1), 2), 0.22))

added, skipped = 0, []
for place, model, dx, dz, turn, size, sunk in ADD:
    if model == "Barrel" and place != "rodeo":       # build 3748: the blue steel drum read as modern plastic at a cattle camp; only the rodeo's racing barrels stay
        model = "OakBarrel"
    if place not in P or model not in like:
        skipped.append((place, model, "no such place or model"))
        continue
    x, z = P[place][0] + dx, P[place][1] + dz
    clear = True
    for p in props:
        far = 3.4 if p["m"] in ("FenceRail", "Bison", "PicketFence") else 2.6
        if model.startswith("YardShrub"):            # they stand close to a house and to each other
            far = 1.3
        if model == "PorchChair":
            far = 1.1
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

# Water's edge (B1984): the river at the old stone bridge and the oasis pool met bare ground in one hard line. Reeds and
# cattails now stand in clumps at the waterline with stones between them. Each spot is found by walking out from the
# water until the ground comes up to its surface.
def bank(x, z, dx, dz, wy, reach=30.0):
    t = 0.0
    while t < reach:
        if ground(x + dx * t, z + dz * t) >= wy - 0.04:
            return t
        t += 0.25
    return None


def edge_plant(x, z, rb):
    model = rb.choices(("Reeds", "Cattails", "BrookStones"), (0.58, 0.27, 0.15))[0]
    if model not in like or any(abs(q["x"] - x) < 1.5 and abs(q["z"] - z) < 1.5 for q in props):
        return 0
    size = round(rb.uniform(0.75, 1.1), 2)
    col, c = like[model]
    props.append({"m": model, "x": round(x, 3), "y": round(ground(x, z) - 0.05 * size, 3), "z": round(z, 3), "r": round(rb.uniform(0, 360), 1),
                  "s": [size, size, size], "col": col, "c": c, "life": "seabed"})
    return 1


rb, edged = random.Random(2050), 0
BRIDGE = (-1149.0, 578.0)                            # StoneBridgeRuin
for rv in data.get("rivers", []):
    f = rv["flat"]
    pts = [f[k:k + 4] for k in range(0, len(f), 4)]
    for k in range(1, len(pts) - 1):
        x, wy, z, hw = pts[k]
        away = math.hypot(x - BRIDGE[0], z - BRIDGE[1])
        if away > 42 or away < 7.5:                  # this stretch of the river only, and not on the bridge's own footing
            continue
        tx, tz = pts[k + 1][0] - pts[k - 1][0], pts[k + 1][2] - pts[k - 1][2]
        tl = math.hypot(tx, tz) or 1.0
        for side in (-1, 1):
            if rb.random() > 0.66:
                continue
            nx, nz = -tz / tl * side, tx / tl * side
            t = bank(x, z, nx, nz, wy)
            if t is None:
                continue
            t += rb.uniform(-0.45, 0.25)               # in the shallows or just on the bank
            edged += edge_plant(x + nx * t, z + nz * t, rb)
    if "oasis" in P and math.hypot(pts[len(pts) // 2][0] - P["oasis"][0], pts[len(pts) // 2][2] - P["oasis"][1]) < 12:
        ox, oz, wy = P["oasis"][0], P["oasis"][1], pts[0][1]
        for k in range(44):
            th = 2 * math.pi * k / 44
            if math.sin(3 * th + 1.0) < -0.1 or rb.random() > 0.8:      # three stands around the pool, open shore between them
                continue
            t = bank(ox, oz, math.cos(th), math.sin(th), wy)
            if t is None:
                continue
            t += rb.uniform(-0.6, 0.2)
            edged += edge_plant(ox + math.cos(th) * t, oz + math.sin(th) * t, rb)
print(f"seabed_life: {edged} reeds, cattails and stones at the water's edge")
# Fern River's banks (B1984, build 3756): 10.7 km of water between two bare lawns read as a canal. Every 45 to 95 m one
# bank is grown over for a stretch: a bed or two of reeds, mossy stones between them and willow bushes up the bank. The
# ground rises 1 in 4 from the waterline all along the river, which is how the reed beds are built. Nothing within 14 m
# of anything already placed (bridges, landings, houses) or within 12 m of a road, so crossings and paths stay open.
rf, banks = random.Random(1987), 0
main = max(data.get("rivers", []), key=lambda r: len(r["flat"]), default=None)
if main is not None and len(main["flat"]) > 2000:
    f = main["flat"]
    pts = [f[k:k + 4] for k in range(0, len(f), 4)]
    taken = np.array([(p["x"], p["z"]) for p in props], np.float64)
    lanes = []
    for rd in data.get("roads", []):
        rp_ = list(zip(rd["flat"][::2], rd["flat"][1::2]))
        for a, b in zip(rp_, rp_[1:]):
            (ax, az), (bx, bz) = a, b
            n = max(1, int(math.hypot(bx - ax, bz - az) / 6))
            lanes += [(ax + (bx - ax) * q / n, az + (bz - az) * q / n) for q in range(n)]
    lanes = np.array(lanes or [(1e9, 1e9)], np.float64)

    def at_bank(run, side):
        """The waterline at this distance along the river, and the directions along the bank and up it."""
        k = min(len(pts) - 3, max(1, bisect.bisect_right(far, run) - 1))
        u = min(1.0, max(0.0, (run - far[k]) / max(1e-6, far[k + 1] - far[k])))
        x, wy, z, hw = (a + (b - a) * u for a, b in zip(pts[k], pts[k + 1]))
        tx, tz = pts[k + 1][0] - pts[k - 1][0], pts[k + 1][2] - pts[k - 1][2]
        tl = math.hypot(tx, tz) or 1.0
        nx, nz = -tz / tl * side, tx / tl * side
        t = bank(x, z, nx, nz, wy, hw + 4.0)
        return None if t is None or wy < 0.6 else (x + nx * t, z + nz * t, wy, tx / tl, tz / tl, nx, nz)

    def grow(model, x, wy, z, yaw, size, sunk=0.0):
        col, c = (0, -1) if model in ("ReedBed", "BrookStones") else (1, -1)
        props.append({"m": model, "x": round(x, 3), "y": round(wy - sunk, 3), "z": round(z, 3), "r": round(yaw % 360, 1), "s": [size, size, size], "col": col, "c": c, "life": "seabed"})

    far = [0.0]                                              # the distance along the river at each of its points
    for a, b in zip(pts, pts[1:]):
        far.append(far[-1] + math.hypot(b[0] - a[0], b[2] - a[2]))
    total = far[-1]
    for side in (-1, 1):
        run = rf.uniform(20, 50)
        while run < total - 30:
            along = 0.0
            for model in rf.choice((("ReedBed",), ("ReedBed", "ReedBed"), ("ReedBed", "BrookStones"), ("BrookStones", "ReedBed", "BankWillow"), ("ReedBed", "BankWillow"),
                                    ("BankWillow", "BankWillow", "ReedBed"), ("BankWillow",), ("ReedBed", "ReedBed", "BankWillow", "BrookStones"))):
                spot = at_bank(run + along, side)
                along += {"ReedBed": 7.0, "BrookStones": 5.0, "BankWillow": rf.uniform(2.6, 5.2)}[model]
                if spot is None:
                    continue
                x, z, wy, tx, tz, nx, nz = spot
                if np.hypot(taken[:, 0] - x, taken[:, 1] - z).min() < 14 or np.hypot(lanes[:, 0] - x, lanes[:, 1] - z).min() < 12:
                    continue
                inland = math.degrees(math.atan2(nz, nx))                     # the way up the bank, in the x-z plane
                if model == "ReedBed":                                        # its +y is the bank's side
                    grow(model, x, wy, z, 270 - inland, round(rf.uniform(0.85, 1.1), 2))
                elif model == "BrookStones":                                  # and the stones' +x
                    grow(model, x, wy, z, 180 - inland, round(rf.uniform(0.9, 1.3), 2))
                else:
                    up = rf.uniform(1.8, 4.5)
                    x, z = x + nx * up, z + nz * up
                    grow(model, x, ground(x, z), z, rf.uniform(0, 360), round(rf.uniform(0.7, 1.15), 2), 0.05)
                banks += 1
            run += along + rf.uniform(16, 52)
    print(f"seabed_life: {banks} reed beds, stones and willows along Fern River")
# Trees along the water (B1984, build 3766): where the rivers and brooks cross open country they ran between two lawns
# like canals. A river grows its own trees: every 45 to 130 m of open bank gets a group of two to six, close to the water
# and up the bank, of the kinds that grow nearest to it, old ones and saplings together. Nothing near a road, a building or
# a crossing, none on sand, snow or rock. Ours carry a whole-and-a-half turn and a size in 64ths, so a rerun takes them out
# and sets the same ones again.
rg, groves = random.Random(1990), []
if main is not None and len(main["flat"]) > 2000:
    tp = os.path.join(OUT, "trees.bin")
    had = np.frombuffer(zlib.decompress(open(tp, "rb").read()), "<f4").reshape(-1, 5)
    ours = (had[:, 4] % 1 == 0.5) & (had[:, 3] * 64 % 1 == 0)
    wild = had[~ours]
    growth = ("ReedBed", "ReedBelt", "Reeds", "Cattails", "BrookStones", "BankWillow", "FernPatch", "DuneGrass", "BeachRock", "SaltPatch")
    still = np.array([(p["x"], p["z"]) for p in props if p["m"] not in growth], np.float64)
    low = np.array([(p["x"], p["z"]) for p in props if p["m"] in growth], np.float64)
    lookouts = np.array([(757.0, -2074.0), (-363.9, 636.2), (-897.7, 2892.3)])            # views over the water that stay open
    lawn = np.frombuffer(zlib.decompress(open(os.path.join(OUT, "splat.bin"), "rb").read()), np.uint8)
    side_ = int(round((len(lawn) / 10) ** 0.5))
    lawn = lawn.reshape(side_, side_, 10)

    def green(x, z):
        i, j = int((z + 4500) / 9000 * side_), int((x + 4500) / 9000 * side_)
        cell = lawn[min(side_ - 1, max(0, i)), min(side_ - 1, max(0, j))].astype(int)
        return cell[0] + cell[1] + cell[4] > 190                                 # grass, meadow or forest floor

    if "blackberry" in P:                                                        # the homestead's yard trees: one over the bench, two at the back
        groves += [(P["blackberry"][0] + dx, P["blackberry"][1] + dz, kind, size, turn) for dx, dz, kind, size, turn in
                   ((14.8, -3.0, 1.0, 0.875, 120.5), (-7.5, 13.0, 0.0, 1.0, 40.5), (9.5, 15.0, 2.0, 0.9375, 250.5))]
    for rv in data.get("rivers", []):
        f = rv["flat"]
        pts = [f[k:k + 4] for k in range(0, len(f), 4)]
        ln = sum(math.hypot(b[0] - a[0], b[2] - a[2]) for a, b in zip(pts, pts[1:]))
        if ln < 400:
            continue
        far = [0.0]
        for a, b in zip(pts, pts[1:]):
            far.append(far[-1] + math.hypot(b[0] - a[0], b[2] - a[2]))
        for side in (-1, 1):
            run = rg.uniform(10, 90)
            while run < far[-1] - 20:
                spot, here = at_bank(run, side), run
                run += rg.uniform(45, 130)
                if spot is None:
                    continue
                x, z, wy, tx, tz, nx, nz = spot
                near = np.hypot(wild[:, 0] - x, wild[:, 1] - z)
                if near.min() < 16:                                              # woods stand here already
                    continue
                kin = wild[np.argsort(near)[:9]]
                if near[near.argsort()[8]] > 420:                                # no trees grow in this country
                    continue
                kind = rg.choice(list(kin[:, 2]))
                for k in range(rg.choice((2, 3, 3, 4, 6))):
                    along, up = rg.uniform(-16, 16), 2.6 + 15 * rg.random() ** 1.6
                    gx, gz = x + tx * along + nx * up, z + tz * along + nz * up
                    size = round(64 * float(rg.choice(list(kin[:, 3]))) * rg.choice((0.62, 0.8, 0.95, 1.1))) / 64
                    if (not green(gx, gz) or ground(gx, gz) < wy + 0.45 or np.hypot(lanes[:, 0] - gx, lanes[:, 1] - gz).min() < 11
                            or np.hypot(still[:, 0] - gx, still[:, 1] - gz).min() < 9 or np.hypot(low[:, 0] - gx, low[:, 1] - gz).min() < 2
                            or np.hypot(lookouts[:, 0] - gx, lookouts[:, 1] - gz).min() < 24
                            or any(math.hypot(q[0] - gx, q[1] - gz) < 3.6 for q in groves[-8:])):
                        continue
                    groves.append((gx, gz, kind if rg.random() < 0.8 else rg.choice(list(kin[:, 2])), min(1.890625, max(0.3125, size)), rg.randrange(360) + 0.5))
    # A pond out in an open meadow was a plain hole in a lawn (Copper Pond, build 3770): three groups of trees on its bank. Most
    # ponds lie among trees already, and the side its picture is taken from stays open.
    rp = random.Random(2711)
    lookouts = np.array([(1979.0, 430.5)])
    for rv in data.get("rivers", []):
        f = rv["flat"]
        pts = [f[k:k + 4] for k in range(0, len(f), 4)]
        ln = sum(math.hypot(b[0] - a[0], b[2] - a[2]) for a, b in zip(pts, pts[1:]))
        if rv is main or ln >= 130 or len(pts) < 9 or max(q[3] for q in pts) < 14 or pts[0][1] < 0.6:
            continue
        cx, wy, cz = pts[len(pts) // 2][:3]
        near = np.hypot(wild[:, 0] - cx, wild[:, 1] - cz)
        kin = wild[np.argsort(near)[:9]]
        if (near < ln / 2 + 25).sum() > 5 or np.sort(near)[8] > 420 or cz < -2300:
            continue
        th0 = rp.uniform(0, math.tau)
        for g in range(3):
            th, kind = th0 + g * rp.uniform(1.7, 2.3), rp.choice(list(kin[:, 2]))
            for k in range(rp.choice((6, 8, 9))):
                a = th + rp.uniform(-0.38, 0.38)
                t = bank(cx, cz, math.cos(a), math.sin(a), wy, ln / 2 + 8)
                if t is None:
                    continue
                t += 2.8 + 12 * rp.random() ** 1.5
                gx, gz = cx + t * math.cos(a), cz + t * math.sin(a)
                size = round(64 * float(rp.choice(list(kin[:, 3]))) * rp.choice((0.7, 1.0, 1.25, 1.5))) / 64
                if (not green(gx, gz) or ground(gx, gz) < wy + 0.4 or np.hypot(lanes[:, 0] - gx, lanes[:, 1] - gz).min() < 11
                        or np.hypot(still[:, 0] - gx, still[:, 1] - gz).min() < 9 or np.hypot(low[:, 0] - gx, low[:, 1] - gz).min() < 2
                        or np.hypot(lookouts[:, 0] - gx, lookouts[:, 1] - gz).min() < 20 or any(math.hypot(q[0] - gx, q[1] - gz) < 4.5 for q in groves[-12:])):
                    continue
                groves.append((gx, gz, kind if rp.random() < 0.7 else rp.choice(list(kin[:, 2])), min(1.890625, max(0.3125, size)), rp.randrange(360) + 0.5))
    now = np.concatenate([wild, np.array(groves, "<f4").reshape(-1, 5)]).astype("<f4")
    if now.shape != had.shape or not np.array_equal(now, had):
        open(tp, "wb").write(zlib.compress(now.tobytes(), 9))
print(f"seabed_life: {len(groves)} trees along the rivers and brooks and at Blackberry Homestead")
# The ponds and the brooks (B1984, build 3756): smooth pools and dark ribbons with nothing growing beside them. Each pond
# gets reed stands on part of its shore with cattails at their ends and stones between, the rest left open where horses
# come down to drink. Along a brook one bank is grown over every 25 to 65 m: cattails, reeds, mossy stones and a willow.
rw, shores = random.Random(1988), 0
if main is not None and len(main["flat"]) > 2000:
    solid = np.array([(p["x"], p["z"]) for p in props], np.float64)
    woods = np.frombuffer(zlib.decompress(open(os.path.join(OUT, "trees.bin"), "rb").read()), "<f4").reshape(-1, 5)

    def open_(x, z, far_=9.0):
        return np.hypot(solid[:, 0] - x, solid[:, 1] - z).min() > far_ and np.hypot(lanes[:, 0] - x, lanes[:, 1] - z).min() > 9

    def lay(x, z, wy, nx, nz, model):
        """One plant or bed at the waterline; (nx, nz) points up the bank. A reed bed only where the bank rises as the bed is built."""
        inland = math.degrees(math.atan2(nz, nx))
        rise = (ground(x + nx * 1.6, z + nz * 1.6) - ground(x - nx * 1.6, z - nz * 1.6)) / 3.2
        if model == "ReedBed" and not 0.14 < rise < 0.42:
            # A whole stand in place of the bed, clump by clump on the ground as it lies: one clump every 7 m read as
            # planted posts around the ponds (B1984, build 3770).
            made, a_ = 0, rw.uniform(-3.4, -2.8)
            while a_ < 3.3:
                back = rw.uniform(-0.9, 0.25) * (1 - 0.1 * abs(a_))
                px, pz = x - nz * a_ + nx * back, z + nx * a_ + nz * back
                gy = ground(px, pz)
                if wy - 0.55 < gy < wy + 0.3 and np.hypot(solid[:, 0] - px, solid[:, 1] - pz).min() > 3:
                    sz = round(rw.uniform(0.7, 1.15) * (1 - 0.06 * abs(a_)), 2)
                    props.append({"m": rw.choices(("Reeds", "Cattails"), (0.72, 0.28))[0], "x": round(px, 3), "y": round(gy - 0.05 * sz, 3), "z": round(pz, 3),
                                  "r": round(rw.uniform(0, 360), 1), "s": [sz, sz, sz], "col": 0, "c": -1, "life": "seabed"})
                    made += 1
                a_ += rw.uniform(0.75, 1.35)
            return made
        size = round(rw.uniform(0.85, 1.15), 2)
        if model == "ReedBed":
            grow(model, x, wy, z, 270 - inland, size)
        elif model == "BankWillow":
            up = rw.uniform(2.2, 4.5)
            x, z = x + nx * up, z + nz * up
            if np.hypot(woods[:, 0] - x, woods[:, 1] - z).min() < 3.0:            # not up into a tree's branches
                return 0
            grow(model, x, ground(x, z), z, rw.uniform(0, 360), round(size * 0.85, 2), 0.05)
        else:
            t = rw.uniform(-0.5, 0.2)
            x, z = x + nx * t, z + nz * t
            props.append({"m": model, "x": round(x, 3), "y": round(ground(x, z) - 0.05 * size, 3), "z": round(z, 3), "r": round(rw.uniform(0, 360), 1),
                          "s": [size, size, size], "col": 0, "c": -1, "life": "seabed"})
        return 1

    for rv in data.get("rivers", []):
        f = rv["flat"]
        pts = [f[k:k + 4] for k in range(0, len(f), 4)]
        ln = sum(math.hypot(b[0] - a[0], b[2] - a[2]) for a, b in zip(pts, pts[1:]))
        if rv is main or pts[0][1] < 0.6:
            continue
        if ln < 130 and len(pts) >= 9:                                          # a pond: one short, wide ribbon
            mid = pts[len(pts) // 2]
            cx, wy, cz = mid[0], mid[1], mid[2]
            if "oasis" in P and math.hypot(cx - P["oasis"][0], cz - P["oasis"][1]) < 12:
                continue
            phase, reach = rw.uniform(0, 6.28), ln / 2 + 8
            round_ = math.tau * math.sqrt(((ln / 2) ** 2 + mid[3] ** 2) / 2)
            n = int(round_ / 2.3)
            wait = 0
            for q in range(n):
                th = math.tau * q / n
                wave = math.sin(3 * th + phase) + 0.45 * math.sin(5 * th + 2 * phase)
                if wait > 0:
                    wait -= 1
                    continue
                if wave < -0.35 and rw.random() > 0.08:
                    continue
                nx, nz = math.cos(th), math.sin(th)
                t = bank(cx, cz, nx, nz, wy, reach)
                if t is None:
                    continue
                x, z = cx + nx * t, cz + nz * t
                if not open_(x, z):
                    continue
                ex, ez = nx / (ln / 2) ** 2, nz / mid[3] ** 2                       # the shore's own outward direction on the ellipse
                el = math.hypot(ex, ez)
                model = "BrookStones" if wave < 0.0 else rw.choices(("ReedBed", "Cattails", "Reeds", "BrookStones", "BankWillow"), (0.56, 0.20, 0.10, 0.07, 0.07))[0]
                shores += lay(x, z, wy, ex / el, ez / el, model)
                wait = 2 if model == "ReedBed" else rw.choice((0, 1))
        elif 400 < ln < 1900 and max(p[3] for p in pts) < 16:                       # a brook or the upper river
            far = [0.0]
            for a, b in zip(pts, pts[1:]):
                far.append(far[-1] + math.hypot(b[0] - a[0], b[2] - a[2]))
            for side in (-1, 1):
                run = rw.uniform(15, 60)
                while run < far[-1] - 20:
                    along = 0.0
                    for model in rw.choice((("Cattails", "Reeds"), ("BrookStones", "Cattails", "Reeds"), ("Reeds", "ReedBed", "Cattails"), ("BankWillow", "Cattails"),
                                            ("BrookStones", "BankWillow"), ("ReedBed", "BrookStones"), ("Reeds", "Cattails", "BrookStones", "BankWillow"))):
                        spot = at_bank(run + along, side)
                        along += {"ReedBed": 5.5, "BrookStones": 3.5, "BankWillow": 4.0}.get(model, 2.2)
                        if spot is None or not open_(spot[0], spot[1], 7.0):
                            continue
                        x, z, wy, tx, tz, nx, nz = spot
                        shores += lay(x, z, wy, nx, nz, model)
                    run += along + rw.uniform(22, 62)
# Gravel along the water (B1984, build 3766): between its reed beds Fern River met the bank in one ruled line. Bars of cobbles
# and pebbles now lie along the open waterline, two to six together and then bare bank again, and on both sides of the Old
# Stone Bridge. Only where the bank rises as the bar is built, clear of roads, crossings and everything placed.
rv_, bars = random.Random(1991), 0
if main is not None and len(main["flat"]) > 2000:
    firm = np.array([(p["x"], p["z"]) for p in props if p["m"] not in growth], np.float64)
    beds = np.array([(p["x"], p["z"]) for p in props if p["m"] in ("ReedBed", "BrookStones", "ReedBelt")], np.float64)
    for rv in data.get("rivers", []):
        f = rv["flat"]
        pts = [f[k:k + 4] for k in range(0, len(f), 4)]
        far = [0.0]
        for a, b in zip(pts, pts[1:]):
            far.append(far[-1] + math.hypot(b[0] - a[0], b[2] - a[2]))
        wide = far[-1] > 400 and sorted(q[3] for q in pts)[len(pts) // 2] > 7.5         # Fern River, above and below Mirror Lake
        if not wide and min(math.hypot(q[0] - BRIDGE[0], q[2] - BRIDGE[1]) for q in pts) > 40:
            continue
        for side in (-1, 1):
            run = rv_.uniform(5, 40)
            while run < far[-1] - 20:
                for k in range(rv_.choice((2, 3, 4, 6))):
                    spot = at_bank(run, side)
                    run += rv_.uniform(2.6, 3.5)
                    if spot is None:
                        continue
                    x, z, wy, tx, tz, nx, nz = spot
                    rise = (ground(x + nx * 1.2, z + nz * 1.2) - ground(x - nx * 0.8, z - nz * 0.8)) / 2.0
                    by = math.hypot(x - BRIDGE[0], z - BRIDGE[1]) < 48
                    if not wide and not by:
                        continue
                    if (not 0.13 < rise < 0.42 or np.hypot(firm[:, 0] - x, firm[:, 1] - z).min() < (3.4 if by else 6.5) or np.hypot(lanes[:, 0] - x, lanes[:, 1] - z).min() < (4.5 if by else 7)
                            or np.hypot(beds[:, 0] - x, beds[:, 1] - z).min() < (2.5 if by else 5.5)):
                        continue
                    big = round(rv_.uniform(0.9, 1.2), 2)
                    # how the real ground lies against the bar's own slope, over its whole length: it is set down to the
                    # lowest of it so that no stone hangs in the air, and left out where the bank is too uneven for that
                    off = [ground(x + nx * u - nz * v, z + nz * u + nx * v) - (wy + 0.28 * u) for u in (-0.4, 0.1, 0.6, 1.0) for v in (-1.4, -0.5, 0.5, 1.4)]
                    down = sorted(off)[3]
                    if down < -0.14 or sorted(off)[-4] - down > (0.2 if by else 0.12):
                        continue
                    props.append({"m": "BankGravel", "x": round(x, 3), "y": round(wy + max(-0.14, min(0.06, down)), 3), "z": round(z, 3), "r": round((180 - math.degrees(math.atan2(nz, nx)) + rv_.uniform(-3, 3)) % 360, 1),
                                  "s": [big, big, round(rv_.uniform(0.85, 1.15), 2)], "col": 0, "c": -1, "life": "seabed"})
                    bars += 1
                run += rv_.uniform(14, 44) if wide else rv_.uniform(0, 6)
# Trees the river has brought down (B1984, Fern River): a root plate up the bank, the trunk in the current. One every few hundred
# yards on either bank of the wide rivers, never where a road, a crossing, a dock or anything else stands, nor two near each other.
rt_, snags = random.Random(2703), []
stand_ = np.frombuffer(zlib.decompress(open(os.path.join(OUT, "trees.bin"), "rb").read()), "<f4").reshape(-1, 5)
if main is not None:
    firm = np.array([(p["x"], p["z"]) for p in props if p["m"] not in growth and p["m"] != "BankGravel"], np.float64)
    for rv in data.get("rivers", []):
        f = rv["flat"]
        pts = [f[k:k + 4] for k in range(0, len(f), 4)]
        far = [0.0]
        for a, b in zip(pts, pts[1:]):
            far.append(far[-1] + math.hypot(b[0] - a[0], b[2] - a[2]))
        if far[-1] < 400 or sorted(q[3] for q in pts)[len(pts) // 2] < 7.5:
            continue
        run = rt_.uniform(60, 140)
        # one is always where a rider comes down to Fern River, so the first try goes there
        k = min(range(len(pts)), key=lambda q: math.hypot(pts[q][0] + 920, pts[q][2] - 2896))
        first = far[k] if math.hypot(pts[k][0] + 920, pts[k][2] - 2896) < 15 else None
        while run < far[-1] - 40:
            side, done = rt_.choice((-1, 1)), False
            if first is not None:
                keep, run, side = run, first - 8, -1 if (at_bank(first, -1) or (0, 1e9))[1] < (at_bank(first, 1) or (0, 1e9))[1] else 1
            old = first is None and len(snags) % 5 in (1, 3)                                         # two in five are old trunks, smaller and bare, half under water
            for step in range(24):                                                # walks on along the river until the bank suits
                spot = at_bank(run + 4 * step, side)
                if spot is None:
                    continue
                x, z, wy, tx, tz, nx, nz = spot
                lie = [ground(x + nx * u, z + nz * u) - wy for u in (2.0, 2.9, -2.5, -5.5)]
                mx, mz = x - 2 * nx, z - 2 * nz
                if ((not 0.12 < ground(x + nx * 1.9, z + nz * 1.9) - wy < 0.55 or lie[2] > -0.15 or lie[3] > -0.25 if old else not 0.30 < lie[0] < 0.85 or not 0.45 < lie[1] < 1.15 or lie[2] > -0.25 or lie[3] > -0.55) or np.hypot(firm[:, 0] - mx, firm[:, 1] - mz).min() < 9
                        or np.hypot(lanes[:, 0] - mx, lanes[:, 1] - mz).min() < 16 or any(math.hypot(mx - q[0], mz - q[1]) < 75 for q in snags)
                        or any(np.hypot(stand_[:, 0] - x - nx * u, stand_[:, 1] - z - nz * u).min() < 2.4 for u in (-2, 0, 2, 4))):
                    continue
                big = round(rt_.uniform(0.88, 1.12), 2)
                # a few degrees downstream: the current has swung its top
                up_ = ground(x + nx * 1.9, z + nz * 1.9) - wy - 0.30 if old else lie[1] - 0.73 * big
                props.append({"m": "PondLog" if old else "RiverSnag", "x": round(x, 3), "y": round(wy + min(0.0, up_), 3), "z": round(z, 3), "r": round((180 - math.degrees(math.atan2(nz, nx)) + rt_.uniform(-18, 18)) % 360, 1),
                              "s": [big, big, big], "col": 1, "c": -1, "life": "seabed"})
                snags.append((mx, mz)); done = True
                # nothing else of the bank's growth stands in it
                props[:] = [p for p in props if p.get("life") != "seabed" or p["m"] not in growth and p["m"] != "BankGravel" or abs((p["x"] - x) * tx + (p["z"] - z) * tz) > 1.6 or not -7 < (p["x"] - x) * nx + (p["z"] - z) * nz < 4]
                break
            if first is not None:
                run, first = keep, None
                continue
            run += (4 * step if done else 0) + rt_.uniform(85, 250)
print(f"seabed_life: {len(snags)} fallen trees along the wide rivers", snags[:40])
# The rodeo's chutes at the arena's west end, their gates to the dirt and their walk along its fence (B1984).
if "rodeo" in P:
    x, z = P["rodeo"][0] - 26.6, P["rodeo"][1]
    low_ = min(ground(x - u, z + v) for u in (0.8, 1.9, 3.0) for v in (-4.6, 0.0, 4.6))
    props.append({"m": "RodeoChutes", "x": round(x, 3), "y": round(low_, 3), "z": round(z, 3), "r": 90.0, "s": [1, 1, 1], "col": 2, "c": -1, "life": "seabed"})
# A stew pot on its tripod over every campfire of the open country, with the coffee beside it (B1984). Not where the cooking
# side of the ring is already taken.
fires = 0
for p in [q for q in props if q["m"] == "Campfire"]:
    sz = p["s"][0]
    near_ = [q for q in props if q is not p and abs(q["x"] - p["x"]) < 4 and abs(q["z"] - p["z"]) < 4]
    for turn in range(0, 360, 30):
        w_ = math.radians(turn)                                                # the block stands 1.16 m out, at (-0.98, 0.62) of the model turned by w_ (Unity mirrors x)
        bx, bz = -0.98 * math.cos(w_) + 0.62 * math.sin(w_), 0.98 * math.sin(w_) + 0.62 * math.cos(w_)
        spots = [(p["x"] + k * bx, p["z"] + k * bz) for k in (1.0, 1.35)]
        if all(math.hypot(q["x"] - x, q["z"] - z) > 1.15 for q in near_ for x, z in spots) and abs(ground(*spots[0]) - p["y"]) < 0.12:
            props.append({"m": "CampTripod", "x": p["x"], "y": round(p["y"], 3), "z": p["z"], "r": float(turn), "s": [1, 1, 1], "col": 0, "c": -1, "life": "seabed"})
            fires += 1
            break
print(f"seabed_life: {fires} stew pots over the campfires")
# The ponds' open water (B1984): bare from bank to bank. Two drifts of water lilies lie in each pond's shallows and an old
# tree has fallen in from one bank. Not in the desert or the snow country, where neither grows.
rl, lilies, sunk = random.Random(2701), 0, 0
for rv in data.get("rivers", []):
    f = rv["flat"]
    pts = [f[k:k + 4] for k in range(0, len(f), 4)]
    ln = sum(math.hypot(b[0] - a[0], b[2] - a[2]) for a, b in zip(pts, pts[1:]))
    if rv is main or pts[0][1] < 0.6 or ln >= 130 or len(pts) < 9 or max(q[3] for q in pts) < 7:
        continue
    cx, wy, cz = pts[len(pts) // 2][:3]
    if cz < -2300 or ("oasis" in P and math.hypot(cx - P["oasis"][0], cz - P["oasis"][1]) < 12):
        continue
    th0, here = rl.uniform(0, math.tau), []
    for drift in range(2):
        th = th0 + drift * rl.uniform(2.2, 3.6)
        for k in range(rl.choice((4, 5, 7))):
            g = th + rl.gauss(0, 0.30)
            t = bank(cx, cz, math.cos(g), math.sin(g), wy, ln / 2 + 8)
            if t is None:
                continue
            t -= rl.uniform(2.4, 6.5)
            x, z = cx + t * math.cos(g), cz + t * math.sin(g)
            if t < 2 or any(math.hypot(x - q[0], z - q[1]) < 2.7 for q in here) or not all(wy - 1.5 < ground(x + 1.5 * math.cos(q), z + 1.5 * math.sin(q)) < wy - 0.10 for q in (0, 1.57, 3.14, 4.71)):
                continue
            size = round(rl.uniform(0.85, 1.25), 2)
            props.append({"m": "LilyPads", "x": round(x, 3), "y": round(wy + 0.045, 3), "z": round(z, 3), "r": round(rl.uniform(0, 360), 1), "s": [size, size, size], "col": 0, "c": -1, "life": "seabed"})
            here.append((x, z))
    for k in range(12):
        g = th0 + 1.4 + 0.5 * k
        nx, nz = math.cos(g), math.sin(g)
        t = bank(cx, cz, nx, nz, wy, ln / 2 + 8)
        if t is None or t < 7:
            continue
        x, z = cx + nx * t, cz + nz * t
        rise, drop = ground(x + 1.9 * nx, z + 1.9 * nz) - wy, wy - ground(x - 4.1 * nx, z - 4.1 * nz)
        if not 0.12 < rise < 0.55 or not 0.25 < drop or not open_(x, z, 5.0) or any(math.hypot(x - 2 * nx - q[0], z - 2 * nz - q[1]) < 4.6 for q in here):
            continue
        props.append({"m": "PondLog", "x": round(x, 3), "y": round(wy + min(0.0, rise - 0.30), 3), "z": round(z, 3), "r": round((180 - math.degrees(math.atan2(nz, nx))) % 360, 1), "s": [1, 1, 1], "col": 1, "c": -1, "life": "seabed"})
        sunk += 1
        break
    lilies += len(here)
print(f"seabed_life: {lilies} drifts of water lilies and {sunk} fallen trees in the ponds")
print(f"seabed_life: {bars} gravel bars along Fern River and by the Old Stone Bridge")
print(f"seabed_life: {shores} reeds, cattails, stones and willows around the ponds and along the brooks")
# Fords (B1984, build 3770): where a road wades a brook or the river it ran into plain water and out again. Each ford now has
# a line of stones along both edges of its track, closer downstream, and a depth post by the track on each bank. Found from
# the roads and the water as they lie, so it follows both.
flow_, fords, rf_ = [], 0, random.Random(1122)
for rv in data.get("rivers") or []:
    f = rv["flat"]
    if len(f) // 4 > 60 and f[1] - f[-3] > 0.5:
        flow_ += [(f[k], f[k + 1], f[k + 2], f[min(k + 4, len(f) - 4)] - f[max(k - 4, 0)], f[min(k + 6, len(f) - 2)] - f[max(k - 2, 2)]) for k in range(0, len(f), 4)]
if flow_:
    flow_ = np.array(flow_)
    for road in json.load(open(os.path.join(OUT, "world.json"), encoding="utf-8"))["roads"]:
        wade = []
        for (ax, az), (bx, bz) in zip(road["pts"], road["pts"][1:]):
            ln = math.hypot(bx - ax, bz - az)
            for k in range(int(ln * 2)):
                x, z = ax + (bx - ax) * k / (ln * 2), az + (bz - az) * k / (ln * 2)
                d_ = np.hypot(flow_[:, 0] - x, flow_[:, 2] - z)
                near_ = flow_[int(d_.argmin())]
                deep = float(near_[1]) - ground(x, z) if d_.min() < 20 else -1
                if deep > 0.02:
                    if wade and math.hypot(wade[-1][0] - x, wade[-1][1] - z) > 1.5:
                        wade.append(None)
                    wade.append((x, z, deep, float(near_[1]), (bx - ax) / ln, (bz - az) / ln, float(near_[3]), float(near_[4])))
        runs, run = [], []
        for w_ in wade + [None]:
            if w_ is None:
                runs.append(run)
                run = []
            else:
                run.append(w_)
        for run in runs:
            if len(run) < 8 or max(w_[2] for w_ in run) > 0.42:                # a splash, or a bridge over deep water
                continue
            ux, uz = run[len(run) // 2][4:6]
            vx, vz = -uz, ux                                                     # to the side of the road
            if vx * run[len(run) // 2][6] + vz * run[len(run) // 2][7] < 0:
                vx, vz = -vx, -vz                                                # v points downstream
            for side, gap, step in ((1, 1.3, 4.0), (-1, 1.5, 6.5)):
                out_, at_ = road["w"] + gap, 2.0
                while at_ < len(run) / 2 - 1.2:
                    x0, z0, _, wy = run[int(at_ * 2)][:4]
                    off = out_ + rf_.uniform(-0.15, 0.35)
                    x, z = x0 + vx * side * off, z0 + vz * side * off
                    if 0.06 < wy - ground(x, z) < 0.42:
                        props.append({"m": "FordStones", "x": round(x, 3), "y": round(wy, 3), "z": round(z, 3), "r": round((180 - math.degrees(math.atan2(vz * side, vx * side)) + rf_.uniform(-9, 9)) % 360, 1),
                                      "s": [1, 1, round(rf_.uniform(0.9, 1.08), 2)], "col": 0, "c": -1, "life": "seabed"})
                    at_ += step * rf_.uniform(0.9, 1.15)
            for end, way, side in ((run[0], -1, 1), (run[-1], 1, 1), (run[0], -1, -1), (run[-1], 1, -1)):
                if side != (1 if way < 0 else -1):                               # one on each bank, on a rider's right
                    continue
                x, z = end[0] + ux * way * 0.7 + vx * side * (road["w"] + 0.5), end[1] + uz * way * 0.7 + vz * side * (road["w"] + 0.5)
                if all(math.hypot(q["x"] - x, q["z"] - z) > 1.0 for q in props if abs(q["x"] - x) < 2):
                    props.append({"m": "FordPost", "x": round(x, 3), "y": round(ground(x, z), 3), "z": round(z, 3), "r": round((180 - math.degrees(math.atan2(uz, ux)) + rf_.uniform(-6, 6)) % 360, 1),
                                  "s": [1, 1, 1], "col": 1, "c": -1, "life": "seabed"})
            fords += 1
print(f"seabed_life: {fords} fords lined with stones")
# The oasis (B1984, build 3756): eight palms of one size stood evenly around the pool like lamp posts. Date palms grow
# in clumps from one root, so most of them get grown neighbors leaning apart and young ones at their feet.
rp, grove = random.Random(1985), 0
if "oasis" in P and "Palm" in like:
    ox, oz = P["oasis"]
    for p in [q for q in props if q["m"] == "Palm" and math.hypot(q["x"] - ox, q["z"] - oz) < 60]:
        kin = rp.choice((1, 2, 2, 3))
        a0 = rp.uniform(0, 360)
        for model, count, near, far, s0, s1 in (("Palm", kin, 2.2, 4.6, 0.62, 1.3), ("PalmYoung", rp.choice((1, 2, 3)), 1.5, 5.5, 0.55, 1.15)):
            for k in range(count):
                for _ in range(8):
                    a, r = math.radians(a0 + 360 * k / count + rp.uniform(-45, 45)), rp.uniform(near, far)
                    x, z = p["x"] + r * math.cos(a), p["z"] + r * math.sin(a)
                    clear = all(math.hypot(q["x"] - x, q["z"] - z) > (1.9 if model == "Palm" else 1.3) for q in props if q["m"] != "DuneGrass")
                    if clear and ground(x, z) > 14.56 + 0.35:      # on the bank, clear of the pool's edge
                        break
                else:
                    continue
                size = round(rp.uniform(s0, s1), 3)
                props.append({"m": model, "x": round(x, 3), "y": round(ground(x, z) - 0.05, 3), "z": round(z, 3),
                              "r": round((180 - math.degrees(a)) % 360, 1),                           # the trunk leans along the model's +x: away from its neighbor
                              "s": [size, size, size], "col": 1 if model == "Palm" else 0, "c": -1, "life": "seabed"})
                grove += 1
print(f"seabed_life: {grove} palms grown in around the oasis")
# Driftwood lay at any angle on sloping sand, so one end hung up to 14 cm in the air and the other was buried, and some logs
# ran through each other. The sea lays a log along the beach: each now lies within 14 degrees of level, clear of its
# neighbors. Worked out from where it lies, so a rerun changes nothing.
logs = [p for p in props if p["m"] == "Driftwood"]
rocks_ = [p for p in props if p["m"] in ("BeachRock", "Rowboat")]
for k, p in enumerate(logs):
    for _ in range(8):                                   # along the beach until it is clear of the logs before it
        gx, gz = ground(p["x"] + 1.5, p["z"]) - ground(p["x"] - 1.5, p["z"]), ground(p["x"], p["z"] + 1.5) - ground(p["x"], p["z"] - 1.5)
        flat = math.degrees(math.atan2(gx, gz)) if math.hypot(gx, gz) > 0.03 else p["r"]      # yaw that runs +x along the contour
        if all(math.hypot(q["x"] - p["x"], q["z"] - p["z"]) >= 1.55 * (q["s"][0] + p["s"][0]) for q in logs[:k]) \
                and all(math.hypot(q["x"] - p["x"], q["z"] - p["z"]) >= 1.5 * p["s"][0] + 0.9 * q["s"][0] for q in rocks_):
            break
        t = math.radians(flat)
        p["x"], p["z"] = round(p["x"] + 1.1 * math.cos(t), 3), round(p["z"] - 1.1 * math.sin(t), 3)
    rl = random.Random(f"{p['x']:.3f} {p['z']:.3f}")
    if math.hypot(gx, gz) > 0.03:
        p["r"] = round((flat + 180 * rl.randrange(2) + rl.uniform(-14, 14)) % 360, 1)
    t, sz = math.radians(p["r"]), p["s"][0]
    p["y"] = round(sum(ground(p["x"] + e * sz * math.cos(t), p["z"] - e * sz * math.sin(t)) for e in (-1.2, 0, 1.2)) / 3 - 0.03 * sz, 3)

# Driftwood Cove (B1984): clean sand that stopped at the lawn in one line. The last high tide's kelp, shells and sticks lie
# along the beach in broken stretches, and beach grass stands thick where the sand gives way to the lawn.
COVE, rc, tide = (-2900.0, 1444.0), random.Random(1444), 0
if "Driftwood" in like:
    def level(x, want, z=1475.0):                        # where the beach first comes up to a height, walking in from the sea
        while z > 1380.0:
            if ground(x, z) >= want:
                return z
            z -= 0.1
        return None

    def put(model, x, z, r, size, sunk, gap):
        global tide
        if any(math.hypot(q["x"] - x, q["z"] - z) < (gap + 1.7 if q["m"] in ("Driftwood", "Rowboat") else gap) for q in props):
            return
        if model in ("SeaWrack", "ShellScatter") and abs((ground(x, z - 0.9) - ground(x, z + 0.9)) / 1.8 - 0.083) > 0.012:
            return                                       # they are built for the beach's even slope, not for a dip or a step
        col, c = like.get(model, (0, -1))
        props.append({"m": model, "x": round(x, 3), "y": round(ground(x, z) - sunk, 3), "z": round(z, 3), "r": round(r % 360, 1), "s": [size, size, size],
                      "col": col, "c": c, "life": "seabed"})
        tide += 1
    # The last tide's line, a broken older one above it, and shells between them (build 3766: straight dashes in one row).
    # A wash leaves its weed in shallow bays, so each line swings down the beach and back every 7 to 13 m.
    def swing(x, seed):
        rs, a, b = random.Random(seed), COVE[0] - 60, 0.0
        while True:
            b = a + rs.uniform(7, 13)
            if x < b:
                return rs.uniform(0.5, 1.1) * (math.sin(math.pi * (x - a) / (b - a)) - 0.5)
            a = b
            rs.random()
    for want, x, far, seed, bare in ((0.50, COVE[0] - 52, 2.9, 3, 0.16), (1.02, COVE[0] - 47, 3.3, 8, 0.52)):
        while x < COVE[0] + 52:
            size = rc.uniform(0.62, 1.0)
            z0, z1 = level(x - 1.2, want), level(x + 1.2, want)
            if z0 and z1 and abs(z0 - z1) < 2.0:
                z0, z1 = z0 + swing(x - 1.2, seed), z1 + swing(x + 1.2, seed)
                put("SeaWrack", x, (z0 + z1) / 2 + rc.gauss(0, 0.12), -math.degrees(math.atan2(z1 - z0, 2.4)) + rc.uniform(-7, 7), round(size, 2), 0.008, 1.5)
            x += far * size * rc.uniform(0.95, 1.25) + (rc.uniform(2.5, 7.0) if rc.random() < bare else 0)
    for _ in range(150):
        x, want = COVE[0] + rc.uniform(-54, 54), rc.choice((0.25, 0.42, 0.62, 0.72, 0.85, 1.05, 1.3, 1.6))
        z = level(x, want)
        if z and math.sin(x * 0.31) + math.sin(x * 0.13 + want * 4) > rc.uniform(-1.4, 0.9):
            put("ShellScatter", x, z, rc.uniform(-14, 14), round(rc.uniform(0.75, 1.15), 2), 0.008, 1.3)
    raw_ = zlib.decompress(open(os.path.join(OUT, "splat.bin"), "rb").read())
    S_ = int(round((len(raw_) / 10) ** 0.5))
    sp_ = np.frombuffer(raw_, np.uint8).reshape(S_, S_, 10)
    sandy = lambda x, z: (int(sp_[int((z + HALF) * S_ / (2 * HALF)), int((x + HALF) * S_ / (2 * HALF)), 5]) + int(sp_[int((z + HALF) * S_ / (2 * HALF)), int((x + HALF) * S_ / (2 * HALF)), 6])) / 255
    x = COVE[0] - 62
    while x < COVE[0] + 62:
        z = 1440.0
        while z > 1340.0 and sandy(x, z) > 0.55:
            z -= 0.5
        if z > 1341.0:
            for _ in range(rc.randrange(2, 5)):
                put("MarramClump", x + rc.uniform(-1.6, 1.6), z + rc.gauss(0.6, 2.0), rc.uniform(0, 360), round(rc.uniform(0.8, 1.35), 2), 0.04, 0.8)
        x += rc.uniform(1.6, 4.2)
print(f"seabed_life: {tide} pieces of tide line and beach grass set out at Driftwood Cove")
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
    # Worn turf where play is hardest (fifth pass): both goal mouths and the throw-in spot at the center, where the
    # earth shows through the lawn.
    zz, xx = np.meshgrid((np.arange(i0, i1) + 0.5) * DS - HALF - cz, (np.arange(j0, j1) + 0.5) * DS - HALF - cx, indexing="ij")
    w = np.zeros(xx.shape)
    for gx, gz, rx, rz, top in ((0, 120, 7.5, 5.5, 0.55), (0, -120, 7.5, 5.5, 0.55), (0, 0, 5.0, 5.0, 0.3)):
        w = np.maximum(w, top * np.clip(1.0 - np.hypot((xx - gx) / rx, (zz - gz) / rz), 0, 1) ** 0.7)
    lawn = np.zeros((i1 - i0, j1 - j0, LAYERS), np.float64)
    lawn[..., 0] = 255 * (1 - w)                     # layer 0 is "grass", the short lawn
    # mowed up one band and down the next, 12 m each, as the rollers leave it: one band a little darker, one a little paler
    up = np.where((np.abs(xx) < 49) & (np.abs(zz) < 120.5), np.clip(np.sin(zz / 12.0 * math.pi) * 3.0, -1, 1), 0.0)
    for k, share in ((1, 0.90 * np.maximum(up, 0)), (3, 0.26 * np.maximum(-up, 0))):       # "meadow" is the darker turf, "field" the paler
        lawn[..., k] = 255 * (1 - w) * share
        lawn[..., 0] -= lawn[..., k]
    lawn[..., 2] = 255 * w                           # layer 2 is "path", worn earth
    before = splat[i0:i1, j0:j1].copy()
    splat[i0:i1, j0:j1] = np.round(lawn).astype(np.uint8)
    if not np.array_equal(before, splat[i0:i1, j0:j1]):
        open(sp, "wb").write(zlib.compress(np.ascontiguousarray(splat).tobytes(), 9))
    print("seabed life: polo field mowed, %d ground cells" % ((i1 - i0) * (j1 - j0)))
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
    print("seabed life: Willowmere green mowed with paths, %d ground cells" % ((i1 - i0) * (j1 - j0)))
# Shade trees on and around Willowmere's green (B1984, seventh pass): four houses and two shops stood without one tree
# among them. Clear of the paths, doors, lamps and the wash lines; a second run finds the first one there and adds none.
if "willowmere" in P:
    tp = os.path.join(OUT, "trees.bin")
    trees = np.frombuffer(zlib.decompress(open(tp, "rb").read()), "<f4").reshape(-1, 5)
    wx, wz = P["willowmere"]
    shade = [(wx + dx, wz + dz, kind, size, turn) for dx, dz, kind, size, turn in (
        (-10.5, 17.5, 0, 0.92, 40), (13.0, 9.5, 1, 0.84, 200), (4.0, 45.0, 2, 1.0, 110), (-7.0, 55.5, 1, 0.95, 300), (33.0, 45.0, 0, 1.05, 15),
        (-33.0, 45.0, 2, 1.0, 250), (-38.0, 14.5, 1, 1.0, 75), (37.5, 15.5, 2, 0.9, 160), (-13.0, 64.0, 0, 1.0, 330), (16.0, 61.0, 1, 1.05, 130))]
    if np.hypot(trees[:, 0] - shade[0][0], trees[:, 1] - shade[0][1]).min() > 0.05:
        close = [q for q in shade if np.hypot(trees[:, 0] - q[0], trees[:, 1] - q[1]).min() < 5.0
                 or any(abs(p["x"] - q[0]) < 2.4 and abs(p["z"] - q[1]) < 2.4 for p in props)]
        shade = [q for q in shade if q not in close]
        open(tp, "wb").write(zlib.compress(np.concatenate([trees, np.array(shade, "<f4")]).astype("<f4").tobytes(), 9))
        print("seabed life: %d shade trees at Willowmere, %d left out" % (len(shade), len(close)))
# Worn ground where feet and hooves fall every day (B1984, fifth pass): the rodeo arena and its pens, the cattle camp's
# pen and fire, the earth around every trough, windpump, rail and fire ring at these places. Grass right up to a
# trough or inside a working pen read as props set down on a lawn. Each cell's own mix of grass keeps its share of
# what is left; a cell that is already as the pass would make it is left alone, so a rerun changes nothing.
WORN = {
    "rodeo": [("rect", -29, -19, 29, 19, 0.92), ("rect", 36.6, 6.6, 47.4, 19.4, 0.8), ("rect", 50.6, 6.6, 61.4, 19.4, 0.8),
              ("rect", -30, -29, 40, -22, 0.45), ("disc", 42, 12, 3.5, 0.5), ("disc", 44, -4, 4.0, 0.55), ("disc", 40, -12, 3.5, 0.5)],
    "cattlecamp": [("rect", 14.6, -15.4, 39.4, 11.4, 0.8), ("disc", 0, 0, 7.0, 0.6), ("disc", -19, -15, 4.5, 0.4),
                   ("disc", 46, -26, 4.0, 0.5), ("seg", 0, 0, 14, -2, 1.3, 0.5)],
    "hawkridge": [("disc", 0, 0, 6.5, 0.6), ("disc", 11, -19, 3.8, 0.55), ("disc", -14, -4, 4.0, 0.5),
                  ("seg", 0, 0, -13, -6, 1.2, 0.5), ("seg", 0, 0, 11, -19, 1.2, 0.5)],
    "wildflats": [("disc", 32, 36, 5.0, 0.65), ("disc", 8, 52, 5.0, 0.65), ("disc", 26, 58, 5.0, 0.6), ("disc", 20, 40, 3.6, 0.5),
                  ("disc", 14, 46, 2.6, 0.5), ("disc", 37, 44, 2.6, 0.5), ("disc", 10, 37, 3.2, 0.45), ("seg", 20, 40, 32, 36, 1.2, 0.45)],
    "blackberry": [("seg", 0, -24, 0, -7, 1.3, 0.85), ("disc", 0, -8.5, 2.6, 0.7), ("seg", 1, -8.5, 7.5, -8.5, 0.9, 0.4), ("disc", 10.5, 4.5, 3.2, 0.3)],
    "sunflowers": [("rect", -60, -38, 60, 38, 0.74)],
    "picnic": [("disc", 2, -2, 5.5, 0.55), ("disc", -10, 0, 2.2, 0.4), ("disc", 8, 6, 2.2, 0.4), ("disc", 0, -12, 2.2, 0.4),
               ("disc", 14, -8, 2.2, 0.4), ("disc", -20, 12.5, 4.6, 0.5)],
    "bisonranch": [("disc", 36, 24, 5.5, 0.65), ("disc", -20, 41, 2.8, 0.5), ("disc", 1, 39, 2.8, 0.5), ("rect", -47, -27, -23, -21, 0.5),
                   # the herd rolls in the same dry bowls year after year, and walks the same lines between them, the salt and the trough (B1984: the range read as a lawn)
                   ("disc", 9, 35, 3.6, 0.9), ("disc", -11, 51, 4.2, 0.92), ("disc", -33, 36, 3.4, 0.88), ("disc", 18, 61, 3.0, 0.85), ("disc", -40, 60, 3.2, 0.88), ("disc", -3, 25, 2.6, 0.8),
                   ("seg", 34, 26, 9, 35, 1.0, 0.55), ("seg", 9, 35, 1, 39, 0.9, 0.5), ("seg", 1, 39, -11, 51, 0.9, 0.5), ("seg", -11, 51, -20, 41, 0.9, 0.5), ("seg", -20, 41, -33, 36, 0.9, 0.5),
                   ("seg", -47.5, 17, 27, 17, 1.0, 0.45), ("seg", -47.5, 17, -47.5, 67, 1.0, 0.45)],
    "huntclub": [("disc", -30, 134.5, 5.5, 0.55), ("disc", -52, 136, 3.6, 0.5), ("disc", -78, 24, 4.2, 0.5), ("disc", -78, -24, 4.2, 0.5),
                 ("disc", -80, 0, 3.8, 0.55)],
}
if any(k in P for k in WORN):
    LAYERS = 10
    sp = os.path.join(OUT, "splat.bin")
    raw = zlib.decompress(open(sp, "rb").read())
    S = int(round((len(raw) / LAYERS) ** 0.5))
    splat = np.frombuffer(raw, np.uint8).reshape(S, S, LAYERS).copy()
    DS = 2 * HALF / S
    cells = 0
    for place, marks in WORN.items():
        if place not in P: continue
        px, pz = P[place][0], P[place][1]
        xs = [v for m in marks for v in ((m[1] - m[3], m[1] + m[3]) if m[0] == "disc" else (m[1], m[3]))]
        zs = [v for m in marks for v in ((m[2] - m[3], m[2] + m[3]) if m[0] == "disc" else (m[2], m[4]))]
        i0, i1 = int((pz + min(zs) - 4 + HALF) / DS), int((pz + max(zs) + 4 + HALF) / DS) + 1
        j0, j1 = int((px + min(xs) - 4 + HALF) / DS), int((px + max(xs) + 4 + HALF) / DS) + 1
        zz, xx = np.meshgrid((np.arange(i0, i1) + 0.5) * DS - HALF - pz, (np.arange(j0, j1) + 0.5) * DS - HALF - px, indexing="ij")
        w = np.zeros(xx.shape)
        for m in marks:
            if m[0] == "rect":            # full inside, fading over the last 2 m to the rails
                d = np.minimum.reduce([xx - m[1], m[3] - xx, zz - m[2], m[4] - zz])
                w = np.maximum(w, m[5] * np.clip(d / 2.0 + 0.5, 0, 1))
            elif m[0] == "disc":
                w = np.maximum(w, m[4] * np.clip(1.25 - np.hypot(xx - m[1], zz - m[2]) / m[3], 0, 1) ** 0.8)
            else:                         # a trodden line, half-width m[5]
                t = np.clip(((xx - m[1]) * (m[3] - m[1]) + (zz - m[2]) * (m[4] - m[2])) / max((m[3] - m[1]) ** 2 + (m[4] - m[2]) ** 2, 1e-6), 0, 1)
                d = np.hypot(xx - m[1] - t * (m[3] - m[1]), zz - m[2] - t * (m[4] - m[2]))
                w = np.maximum(w, m[6] * np.clip(1.5 - d / m[5], 0, 1))
        blk = splat[i0:i1, j0:j1].astype(np.float64)
        w = np.maximum(w, blk[..., 2] / 255.0)           # a lane already there keeps its earth
        rest = blk.copy(); rest[..., 2] = 0
        tot = rest.sum(-1, keepdims=True)
        rest = np.where(tot > 0, rest / np.maximum(tot, 1e-6), np.eye(LAYERS)[0])
        new = rest * (255.0 * (1 - w))[..., None]
        new[..., 2] = 255.0 * w
        if place == "sunflowers":        # worked soil, dark between the rows, in place of the bright stubble
            lump = np.sin(xx * 0.9 + 1.7 * np.sin(zz * 0.37)) * np.sin(zz * 0.8 + 1.3 * np.sin(xx * 0.45)) * 0.14
            new = np.where((w + lump > 0.37)[..., None], 255.0 * np.array([0, 0.10, 0.30, 0.10, 0.50, 0, 0, 0, 0, 0]), blk)
        new = np.round(new)
        same = np.abs(new - blk).max(-1) <= 2
        new[same] = blk[same]
        cells += int((~same).sum())
        splat[i0:i1, j0:j1] = new.astype(np.uint8)
    if cells:
        open(sp, "wb").write(zlib.compress(np.ascontiguousarray(splat).tobytes(), 9))
    print("seabed life: worn ground, %d cells changed" % cells)
# The prairie road comes down to its ford beside the Old Stone Bridge (B1984, build 3766): painted 8 m wide, it left the
# whole slope in the view of the bridge bare. Here it keeps a cart's width, and grass takes the rest of it in an uneven edge.
stone = [p for p in props if p["m"] == "StoneBridgeRuin"]
if stone:
    sp = os.path.join(OUT, "splat.bin")
    raw = zlib.decompress(open(sp, "rb").read())
    S = int(round((len(raw) / 10) ** 0.5))
    splat = np.frombuffer(raw, np.uint8).reshape(S, S, 10).copy()
    DS = 2 * HALF / S
    (ax, az), (bx, bz) = (-1100.0, 560.0), (-1600.0, 640.0)                    # this stretch of the road in make_world.py
    i0, i1 = int((BRIDGE[1] - 40 + HALF) / DS), int((BRIDGE[1] + 20 + HALF) / DS)
    j0, j1 = int((BRIDGE[0] - 46 + HALF) / DS), int((BRIDGE[0] + 46 + HALF) / DS)
    cells = 0
    for i in range(i0, i1):
        for j in range(j0, j1):
            x, z = (j + 0.5) * DS - HALF, (i + 0.5) * DS - HALF
            if ground(x, z) < stone[0]["y"] + 0.45:                                     # the brook's own bed and the wet edge
                continue
            d = abs((x - ax) * (bz - az) - (z - az) * (bx - ax)) / math.hypot(bx - ax, bz - az)
            if d > 9.0:
                continue
            edge = 1.9 + 0.5 * math.sin(x * 0.45) + 0.35 * math.sin(x * 1.1 + z * 0.7)
            keep = 0.80 * min(1.0, max(0.0, 1.0 - (d - edge) / 2.0))
            cell = splat[i, j].astype(float)
            bare = cell[2] + cell[6]                                           # worn earth and the brook's gravel, which ran up the slope too
            if bare <= 255.0 * keep + 4:
                continue
            free = bare - 255.0 * keep
            mead = 0.45 + 0.25 * math.sin(x * 0.31 + z * 0.23)
            cell[6] *= 1 - free / bare
            cell[2] *= 1 - free / bare
            cell[0] += free * (1 - mead)
            cell[1] += free * mead
            splat[i, j] = np.round(cell).clip(0, 255).astype(np.uint8)
            cells += 1
    if cells:
        open(sp, "wb").write(zlib.compress(np.ascontiguousarray(splat).tobytes(), 9))
    print("seabed life: the road's verge at the Old Stone Bridge, %d cells changed" % cells)
# The drive up to Blackberry Homestead is two wheels wide, with grass coming in from both sides (B1984, build 3770: a bare strip 9 m
# wide ran up to the porch and filled the lower half of the view).
sp = os.path.join(OUT, "splat.bin")
raw = zlib.decompress(open(sp, "rb").read())
S = int(round((len(raw) / 10) ** 0.5))
splat = np.frombuffer(raw, np.uint8).reshape(S, S, 10).copy()
DS, cells = 2 * HALF / S, 0
for i in range(int((3700 + HALF) / DS), int((3871 + HALF) / DS) + 1):
    for j in range(int((-2809 + HALF) / DS), int((-2790 + HALF) / DS) + 1):
        x, z = (j + 0.5) * DS - HALF, (i + 0.5) * DS - HALF
        d = abs(x + 2799.4 + 0.5 * math.sin(z * 0.11) + 0.35 * math.sin(z * 0.31 + 1.0))
        keep = 255.0 * 0.82 * min(1.0, max(0.0, 1.0 - (d - 0.75 - 0.35 * math.sin(z * 0.53)) / 1.9))
        keep = max(keep, 255.0 * 0.82 * min(1.0, max(0.0, (z - 3866.5) / 4.0)) * min(1.0, max(0.0, (5.5 - d) / 2.0)))      # it opens out before the porch steps
        cell = splat[i, j].astype(float)
        if cell[2] <= keep + 3:
            continue
        free, mead = cell[2] - keep, 0.35 + 0.2 * math.sin(x * 0.7 + z * 0.3)
        cell[2] = keep
        cell[0] += free * (1 - mead)
        cell[1] += free * mead
        splat[i, j] = np.round(cell).clip(0, 255).astype(np.uint8)
        cells += 1
if cells:
    open(sp, "wb").write(zlib.compress(np.ascontiguousarray(splat).tobytes(), 9))
print("seabed life: the drive at Blackberry Homestead, %d cells changed" % cells)
# The river's and the brooks' banks are earth, not a beach (B1984, build 3770): pale sand ran along both sides of Fern River like a resort's shore, and along Pine Brook. The
# sand stays as bars here and there; the rest is dark earth with the twigs and leaves the water leaves behind. Its mouth keeps its beach.
sp = os.path.join(OUT, "splat.bin")
raw = zlib.decompress(open(sp, "rb").read())
S = int(round((len(raw) / 10) ** 0.5))
splat = np.frombuffer(raw, np.uint8).reshape(S, S, 10).copy()
DS, earth = 2 * HALF / S, 0
for rv in data.get("rivers", []):
    f = np.array(rv["flat"], np.float64).reshape(-1, 4)
    if len(f) < 3 or np.hypot(np.diff(f[:, 0]), np.diff(f[:, 2])).sum() < 400:
        continue
    near_ = set()
    for x, y, z, w in f[f[:, 1] > 2.5]:
        reach = w + 9.0
        for i in range(int((z - reach + HALF) / DS), int((z + reach + HALF) / DS) + 1):
            for j in range(int((x - reach + HALF) / DS), int((x + reach + HALF) / DS) + 1):
                if 0 <= i < S and 0 <= j < S and math.hypot((j + 0.5) * DS - HALF - x, (i + 0.5) * DS - HALF - z) < reach:
                    near_.add((i, j))
    for i, j in near_:
        x, z = (j + 0.5) * DS - HALF, (i + 0.5) * DS - HALF
        bar = math.sin(x * 0.071 + 1.3 * math.sin(z * 0.043)) * math.sin(z * 0.083 + 1.1 * math.sin(x * 0.037))       # where the river drops its sand
        bar = 0.06 + 0.30 * min(1.0, max(0.0, bar * 2.2 - 0.5))
        cell = splat[i, j].astype(int)
        bare = cell[2] + cell[4] + cell[6]
        if cell[5] > 30 or cell[7] > 60 or cell[8] > 30 or cell[9] > 30:                             # not in the desert, on rock or in the snow
            continue
        if bare < 30 or cell[2] + cell[6] < 0.3 * bare or np.hypot(lanes[:, 0] - x, lanes[:, 1] - z).min() < 8:          # lawn, the woods' own floor, roads and fords
            continue
        new = cell.copy()                                               # a quarter dirt: less and ferns grow there, more keeps the sedge away
        new[4], new[2] = int(0.68 * bare * (1 - bar)), int(0.26 * bare)
        new[6] = bare - new[4] - new[2]
        if not np.array_equal(new, cell):
            splat[i, j] = new
            earth += 1
# The ponds' rims too: in places the lawn ran straight into the water in one line, in others a pale ring lay around it. Damp dark earth
# from under the water to a foot or so above it, wider and narrower as the bank flattens, grass showing through at its upper edge.
rims = 0
for rv in data.get("rivers", []):
    f = np.array(rv["flat"], np.float64).reshape(-1, 4)
    if len(f) < 9 or f[0, 1] < 0.6 or f[:, 3].max() < 7 or np.hypot(np.diff(f[:, 0]), np.diff(f[:, 2])).sum() >= 130:
        continue
    wy, reach = float(f[0, 1]), float(f[:, 3].max()) + 9.0
    for i in range(int((f[:, 2].min() - reach + HALF) / DS), int((f[:, 2].max() + reach + HALF) / DS) + 1):
        for j in range(int((f[:, 0].min() - reach + HALF) / DS), int((f[:, 0].max() + reach + HALF) / DS) + 1):
            if not (0 <= i < S and 0 <= j < S):
                continue
            x, z = (j + 0.5) * DS - HALF, (i + 0.5) * DS - HALF
            if (np.hypot(f[:, 0] - x, f[:, 2] - z) - f[:, 3]).min() > 9.0:
                continue
            up = ground(x, z) - wy
            wet = min(1.0, max(0.0, (0.62 + 0.22 * math.sin(x * 0.31 + 1.7 * math.sin(z * 0.23)) - up) / 0.5)) * min(1.0, max(0.0, (up + 2.2) / 0.8))
            cell = splat[i, j].astype(int)
            if wet < 0.05 or cell[5] > 30 or cell[7] > 60 or cell[8] > 30 or cell[9] > 30 or np.hypot(lanes[:, 0] - x, lanes[:, 1] - z).min() < 6:
                continue
            soft = cell[0] + cell[1] + cell[2] + cell[3] + cell[6]
            give = int(0.9 * wet * soft)                                            # what the earth takes over, from each in its share
            if give < 12 or cell[4] > 0.6 * (soft + cell[4]) * wet:
                continue
            new = cell.copy()
            for q in (0, 1, 2, 3, 6):
                new[q] = cell[q] - int(round(give * cell[q] / soft))
            new[2] += int(0.24 * give)
            new[4] += cell[[0, 1, 2, 3, 4, 6]].sum() - new[[0, 1, 2, 3, 4, 6]].sum()
            splat[i, j] = np.clip(new, 0, 255)
            rims += 1
print("seabed life: dark earth around the ponds, %d cells changed" % rims)
earth += rims
if earth:
    open(sp, "wb").write(zlib.compress(np.ascontiguousarray(splat).tobytes(), 9))
print("seabed life: dark earth on the banks of the river and the brooks, %d cells changed" % (earth - rims))
print("seabed life: %d props added, %d left out %s" % (added, len(skipped), skipped))
