"""Every country homestead gets a life of its own (B1984): the 20 of them were one yard set down 20 times, with the same bare lawn,
empty paddock and two barrels. By turns they are now a kitchen gardener's (raised beds behind a picket fence, a well), an
orchardist's (rows of young trees, a picnic table), a hay farmer's (stacks and a loaded wagon), a woodcutter's (logs, cordwood,
stumps) and a flower grower's (berry rows and sunflowers). The dry country has a wind pump, yuccas and an old wagon, the snow
country its woodpiles and a sleigh. The houses wear all eight paints, and the name board and the barrels stand in
different places. All have shade trees at the front, a trough and hay in the paddock and pots by the steps.

The six big farms, copies of each other too, get the same treatment beside their houses; their paint is in WorldTown.FarmPaint.cs.
Placed once (marker -33), on the level yard, clear of the lane, the paths, the door and the strip beside the house where the
build stands the stall and the hitching rail (WorldTown.Lodging.cs). After homestead_yards.py:
python3 -I homestead_kinds.py <Assets/World/Data>
"""
import json, math, os, random, re, sys, zlib
import numpy as np

at = lambda name: os.path.join(sys.argv[1], name)
MARK, LAYERS, PATH = -33, 10, 2
data = json.load(open(at("props.json"), encoding="utf-8"))
props = data["props"]
if any(p.get("c") == MARK for p in props):
    print("homestead kinds: already there")
    sys.exit(0)
T = np.frombuffer(zlib.decompress(open(at("trees.bin"), "rb").read()), "<f4").reshape(-1, 5)
H = (np.cumsum(np.frombuffer(zlib.decompress(open(at("height.bin"), "rb").read()), "<u2").reshape(3841, 3841).astype(np.int64), axis=1) & 0xFFFF) / 65535.0 * 700.0 - 60.0
splat = np.frombuffer(zlib.decompress(open(at("splat.bin"), "rb").read()), np.uint8).reshape(3840, 3840, LAYERS).copy()
D = 9000.0 / 3840


def ground(x, z):
    fx, fz = (x + 4500) / D, (z + 4500) / D
    i, j = int(fz), int(fx)
    u, v = fx - j, fz - i
    return float((H[i, j] * (1 - u) + H[i, j + 1] * u) * (1 - v) + (H[i + 1, j] * (1 - u) + H[i + 1, j + 1] * u) * v)


lanes = [np.array(rd["flat"], float).reshape(-1, 2) for key in ("roads", "lanes") for rd in data.get(key) or [] if len(rd.get("flat", [])) >= 4]
A, B = np.concatenate([l[:-1] for l in lanes]), np.concatenate([l[1:] for l in lanes])
along = np.maximum(((B - A) ** 2).sum(1), 1e-6)


def lane_point(x, z):
    """The nearest point of a road or lane."""
    t = np.clip(((np.array((x, z)) - A) * (B - A)).sum(1) / along, 0, 1)
    q = A + (B - A) * t[:, None]
    return q[int(np.hypot(q[:, 0] - x, q[:, 1] - z).argmin())]


def to_lane(x, z):
    t = np.clip(((np.array((x, z)) - A) * (B - A)).sum(1) / along, 0, 1)
    q = A + (B - A) * t[:, None]
    return float(np.hypot(q[:, 0] - x, q[:, 1] - z).min())


# the room each thing takes around its middle (m), and its collider: 1 a box, 2 its own shape
ROOM = {"HayStack": (2.4, 1), "HayWagon": (3.3, 2), "LogPile": (3.3, 2), "StoneWell": (2.3, 2), "XcCordwood": (2.1, 1), "Stumps": (3.2, 2), "Sunflower": (2.6, 0),
        "WaterTrough": (1.1, 1), "FlowerPot": (0.3, 1), "PicnicTable": (1.3, 1), "BerryRow": (1.7, 1), "WindPump": (3.9, 1), "WagonWreck": (3.6, 2), "Yucca": (0.8, 0),
        "SnowWoodpile": (2.8, 1), "Sleigh": (2.2, 1), "OakBarrel": (0.5, 1), "Bench": (1.0, 1), "SlashPile": (2.8, 2)}
known = {p["m"]: p["col"] for p in props}
BIG = {"HomesteadShed": 5.5, "Silo": 3.6, "Windmill": 4.5, "ranch:Barn": 14.0, "FarmSign": 1.5, "Clothesline": 3.4}
stands = [(q["x"], q["z"]) for key in ("people", "markers") for q in data.get(key) or []]
homes = [q for q in json.load(open(at("world.json"), encoding="utf-8"))["placeList"] if q["name"].startswith("home_")]
new, trees, painted, tally = [], [], 0, {}
farms = [p for p in props if p["m"] == "ranch:House"]
FARMS = ("flowers", "orchard", "garden", "wood", "hay", "garden")                             # Heather's, Arianna's, Liz's, Willow's, Maxenne's, Alexis'
for n_, q in enumerate(homes + farms):
    farm = n_ >= len(homes)
    house = q if farm else min((p for p in props if re.fullmatch(r"House\d", p["m"])), key=lambda p: math.hypot(p["x"] - q["x"], p["z"] - q["z"]))
    if math.hypot(house["x"] - q["x"], house["z"] - q["z"]) > 8:
        continue
    yaw = math.radians(house["r"])
    spot = lambda x, z: (q["x"] + x * math.cos(yaw) + z * math.sin(yaw), q["z"] - x * math.sin(yaw) + z * math.cos(yaw))
    rng = random.Random(1984 * 7 + n_ * 101)
    i, j = int((q["z"] + 4500) / D), int((q["x"] + 4500) / D)
    lay = splat[i - 9:i + 10, j - 9:j + 10].mean((0, 1))
    kind = "snow" if lay[8] > 90 else "desert" if lay[5] + lay[9] > 50 else ("garden", "hay", "flowers", "wood", "orchard")[n_ % 5]
    if farm:
        n_ -= len(homes)
        kind = FARMS[n_ % 6]
    tally[kind] = tally.get(kind, 0) + 1
    near = [p for p in props if math.hypot(p["x"] - q["x"], p["z"] - q["z"]) < 60]
    local = [(p, *(lambda dx, dz: (dx * math.cos(yaw) - dz * math.sin(yaw), dx * math.sin(yaw) + dz * math.cos(yaw)))(p["x"] - q["x"], p["z"] - q["z"])) for p in near]
    put = []
    door = np.array(spot(0, 8.4 if farm else 5.6))
    way = lane_point(*door) - door

    def in_view(x, z):
        """Within 12 m of the line from the lane to the front door: no tree there, the porch keeps its view."""
        w = np.array(spot(x, z)) - door
        t = np.clip((w * way).sum() / max((way * way).sum(), 1e-6), 0, 1)
        return np.hypot(*(w - way * t)) < 12.0

    # eight paints instead of four, the name board on either side of the path, the barrels by the porch, the shed or the back door
    if not farm:
        house["m"] = "House%d" % (1 + (n_ * 3 + n_ // 8) % 8)
    for p, px, pz in local:
        if p["m"] == "FarmSign" and not farm and math.hypot(px - 4.5, pz - 14) < 1.5 and n_ % 3 == 1:
            p["x"], p["z"] = (round(v, 3) for v in spot(-4.7, 13.6))
            p["y"] = round(ground(p["x"], p["z"]), 3)
    kegs = [p for p, px, pz in local if not farm and p["m"] in ("Barrel", "OakBarrel") and math.hypot(px - 6, pz - 4.3) < 1.5]
    for k, p in enumerate(kegs):
        if n_ % 3:
            x, z = ((6.2, -5.6 - 0.75 * k), (-6.3 - 0.1 * k, -5.0 - 0.8 * k))[n_ % 3 - 1]
            p["x"], p["z"] = (round(v, 3) for v in spot(x, z))
            p["y"] = round(ground(p["x"], p["z"]), 3)
    local = [(p, *(lambda dx, dz: (dx * math.cos(yaw) - dz * math.sin(yaw), dx * math.sin(yaw) + dz * math.cos(yaw)))(p["x"] - q["x"], p["z"] - q["z"])) for p in near]

    def free(x, z, r, paddock=False, slack=0.0):
        """x right of the door, z out of it, from the yard's middle."""
        if farm and (x < -11.5 + r or (z > 10.5 - r and x < 38) or z < -25 + r or (x < 12.5 + r and -6.5 - r < z < 11)):
            return False                                                                      # a big farm: barn and lane left, paddocks before and behind, the house
        if farm:
            pass
        elif not paddock and -34.5 < x < -9.5 + r and -20.5 - r < z < 8.5 + r:
            return False                                                                      # the paddock
        elif abs(x) < 17.5 + r and 2.5 - r < z < 13.5 + r:
            return False                                                                      # the front path, the stall and the rail
        elif abs(x) < 7.0 + r and -9.0 - r < z < 9.0 + r:
            return False                                                                      # the house
        wx, wz = spot(x, z)
        if to_lane(wx, wz) < r + 4.5 or any(math.hypot(a - wx, b - wz) < r + 1.5 for a, b in stands):
            return False
        for p, px, pz in local:
            if p is not house and math.hypot(px - x, pz - z) < r + (BIG.get(p["m"]) or (1.4 if p["m"].startswith("FenceRail") else 1.2)):
                return False
        if any(math.hypot(a - x, b - z) < r + c for a, b, c in put):
            return False
        d = np.hypot(T[:, 0] - wx, T[:, 1] - wz)
        if (d < r + 1.3).any():
            return False
        ys = [ground(*spot(x + a * r, z + b * r)) for a in (-.7, 0, .7) for b in (-.7, 0, .7)]
        return max(ys) - min(ys) < 0.10 * r + 0.12 + slack

    def add(m, x, z, r=0.0, s=1.0, room=None):
        wx, wz = spot(x, z)
        col = known.get(m, ROOM.get(m, (1, 1))[1]) if m not in ROOM else ROOM[m][1]
        rr = min(0.8, (room or ROOM.get(m, (1.0, 1))[0]) * 0.6)
        y = min(ground(*spot(x + a * rr, z + b * rr)) for a in (-1, 0, 1) for b in (-1, 0, 1))
        new.append({"m": m, "x": round(wx, 3), "y": round(y, 3), "z": round(wz, 3), "r": round((math.degrees(yaw) + r) % 360, 1), "s": [round(s, 3)] * 3, "col": col, "c": MARK})
        put.append((x, z, room or ROOM.get(m, (1.0, 1))[0]))

    def scatter(m, x0, x1, z0, z1, n=1, turn=None, s=(1.0, 1.0), paddock=False, tries=80):
        got = 0
        for _ in range(tries):
            if got >= n:
                break
            x, z = rng.uniform(x0, x1), rng.uniform(z0, z1)
            if free(x, z, ROOM[m][0], paddock):
                add(m, x, z, rng.uniform(0, 360) if turn is None else turn + rng.uniform(-8, 8), rng.uniform(*s))
                got += 1
        return got

    def block(w, d, places):
        """The first of the places where a plot w by d fits: its middle."""
        for x, z in places:
            cells = [(x + a * (w / 2 - 1.2), z + b * (d / 2 - 1.2)) for a in (-1, 0, 1) for b in (-1, 0, 1)]
            if all(free(a, b, 1.6, slack=0.1) for a, b in cells):
                return x, z
        return None

    def soil(x, z, rx, rz, much):
        """Bare earth under a plot, soft at its edge."""
        global painted
        wx, wz = spot(x, z)
        R = max(rx, rz) + 5
        i0, i1, j0, j1 = int((wz - R + 4500) / D), int((wz + R + 4500) / D) + 1, int((wx - R + 4500) / D), int((wx + R + 4500) / D) + 1
        I, J = np.mgrid[i0:i1, j0:j1]
        dx, dz = (J + .5) * D - 4500 - q["x"], (I + .5) * D - 4500 - q["z"]
        lx, lz = dx * math.cos(yaw) - dz * math.sin(yaw) - x, dx * math.sin(yaw) + dz * math.cos(yaw) - z
        k = much * np.clip(1.0 - np.maximum(np.abs(lx) - rx, np.abs(lz) - rz) / 2.0, 0, 1) * (0.8 + 0.2 * np.sin(lx * 1.7 + lz * 0.9))
        cur = splat[i0:i1, j0:j1].astype(float)
        add_ = np.maximum(k * 255 - cur[..., PATH], 0)
        rest = np.maximum(cur.sum(-1) - cur[..., PATH], 1e-6)
        f = np.clip(1 - add_ / rest, 0, 1)
        out = cur * f[..., None]
        out[..., PATH] = cur[..., PATH] + cur.sum(-1) - cur[..., PATH] - (out.sum(-1) - out[..., PATH])
        out = np.floor(out + 1e-6)
        out[..., PATH] += 255 - out.sum(-1)
        on = add_ > 3
        splat[i0:i1, j0:j1][on] = np.clip(out, 0, 255).astype(np.uint8)[on]
        painted += int(on.sum())

    YARD = [(x, z) for z in (-4, 0, -8, 3, -12, -16) for x in (20, 23, 26, 30, 34)]
    BACK = YARD if farm else [(x, z) for z in (-17, -19, -21, -24, -27) for x in (0, 3, -2, 6, 9, -4, 12)]
    FRONT = YARD if farm else [(s * x, z) for z in (17, 18.5, 20, 22) for x in (15, 18, 21, 24, 27) for s in ((1, -1) if n_ % 2 else (-1, 1))]
    SIDE = YARD if farm else [(x, z) for x in (17, 20, 23, 26) for z in (-17, -20, 14, 17, -24)]
    if kind == "garden":
        where = block(10.5, 8.6, (FRONT + SIDE + BACK) if n_ % 2 else (SIDE + FRONT + BACK))
        if where:
            cx, cz = where
            beds = ["GardenBed", "GardenBedGreens", "GardenBedRoots"]
            soil(cx, cz, 4.2, 3.2, 0.72)
            for a in (-1, 0, 1):
                for b in (-1, 1):
                    add(rng.choice(beds), cx + a * 3.0, cz + b * 1.35, rng.choice((0, 180)) + rng.uniform(-2, 2), 1.0, 0.1)
            # four sides of pickets, 2.4 m apiece, open for a gate in the middle of the side toward the house
            hw, hd, near_ = 4.8, 3.6, -1 if cz > 0 else 1
            for a in range(4):
                for b in (-1, 1):
                    if b == near_ and a == (1 if cx > 0 else 2):
                        continue
                    add("PicketFence", cx - hw + 1.2 + a * 2.4, cz + b * hd, 0 if b > 0 else 180, 1.0, 0.1)
            for a in range(3):
                for b in (-1, 1):
                    add("PicketFence", cx + b * hw, cz - hd + 1.2 + a * 2.4, 90 if b > 0 else 270, 1.0, 0.1)
            put.append((cx, cz, 6.4))
        scatter("StoneWell", 9, 24, -32, -12)
        scatter("Bench", 7.5, 12, -11, -4, turn=90)
    elif kind == "orchard":
        where = block(23, 16, BACK + [(x, z) for z in (-30, -34) for x in (0, 5, 10)])
        rows = where or (2, -24)
        for a in range(4):
            for b in range(3):
                x, z = rows[0] + (a - 1.5) * 6.6 + rng.uniform(-.25, .25), rows[1] + (b - 1) * 6.2 + rng.uniform(-.25, .25)
                if rng.random() > 0.06 and free(x, z, 2.0, slack=0.3):
                    wx, wz = spot(x, z)
                    trees.append((wx, wz, 1, rng.uniform(0.29, 0.37), rng.uniform(0, 360)))
                    put.append((x, z, 1.6))
        scatter("PicnicTable", -6, 14, 12, 19)
        scatter("OakBarrel", 8, 14, -13, -3, 3)
    elif kind == "hay":
        s_ = 1 if n_ % 2 else -1
        scatter("HayWagon", *sorted((s_ * 12, s_ * 24)), 13, 21, turn=s_ * 70)
        scatter("HayStack", 8, 26, -34, -14, 4)
        scatter("HayStack", *sorted((s_ * 10, s_ * 26)), 12, 21, 1)
    elif kind == "wood":
        scatter("LogPile", 8, 26, -34, -13, turn=90)
        scatter("XcCordwood", 7.5, 12, -12, -3, 2, turn=90)
        scatter("Stumps", -8, 24, -36, -14, 2)
        scatter("SlashPile", -8, 26, -38, -22, 1)
    elif kind == "flowers":
        where = block(9, 8, SIDE + BACK + FRONT)
        if where:
            soil(where[0], where[1], 3.6, 3.2, 0.55)
            for b in range(4):
                for a in (-1, 1):
                    add("BerryRow", where[0] + a * 1.7, where[1] + (b - 1.5) * 2.0, rng.uniform(-3, 3), rng.uniform(.9, 1.05), 0.1)
            put.append((where[0], where[1], 5.5))
        s_ = -1 if n_ % 2 else 1
        scatter("Sunflower", *sorted((s_ * 9, s_ * 24)), 12.5, 20, 3, turn=0, s=(.85, 1.0))
        scatter("Bench", -7, 14, 11.5, 17, turn=180)
    elif kind == "desert":
        scatter("WindPump", 8, 26, -34, -12)
        scatter("WagonWreck", *((10, 26) if n_ % 2 else (-26, -10)), 12, 22)
        scatter("Yucca", -24, 26, 11.5, 24, 6, s=(.8, 1.2))
        scatter("Yucca", -8, 26, -34, -11, 5, s=(.8, 1.2))
        scatter("OakBarrel", 7.5, 12, -11, -3, 2)
    elif kind == "snow":
        scatter("SnowWoodpile", 7.5, 14, -14, -3, 2, turn=90)
        scatter("Sleigh", 9, 22, 12, 20)
    if farm:
        # what the kinds above set before or behind a homestead goes beside a farm's house
        {"garden": lambda: (any(p["m"] == "StoneWell" and math.hypot(p["x"] - q["x"], p["z"] - q["z"]) < 60 for p in new) or scatter("StoneWell", 14, 40, -22, 7), scatter("Bench", 14, 30, -16, 7, turn=90), scatter("Sunflower", 14, 40, -23, 6, 2, turn=90)),
         "orchard": lambda: scatter("PicnicTable", 14, 38, -20, 7),
         "hay": lambda: (scatter("HayStack", 14, 42, -23, 6, 5), scatter("WagonWreck", 16, 40, -22, 5)),
         "wood": lambda: (scatter("LogPile", 15, 40, -22, 5), scatter("StoneWell", 14, 36, -22, 6), scatter("XcCordwood", 14, 24, -20, 4, 2, turn=0), scatter("Stumps", 16, 42, -22, 5)),
         "flowers": lambda: (scatter("Sunflower", 15, 40, -23, 6, 4, turn=90), scatter("Bench", 14, 30, -16, 7, turn=90))}[kind]()
        want = (1, 2, 1, 4, 3, 2)[n_ % 6]
        for _ in range(140):
            if want <= 0:
                break
            x, z = rng.uniform(-9, 44), rng.uniform(-23, 9)
            if (x > 17 or z < -15) and not in_view(x, z) and free(x, z, 3.4, slack=0.6):
                wx, wz = spot(x, z)
                trees.append((wx, wz, rng.choice((0, 1, 2)), rng.uniform(0.75, 1.15), rng.uniform(0, 360)))
                put.append((x, z, 6.0))
                want -= 1
        # the barnyard, set out to one plan six times over: hay, wagon and salt lick move out from the barn and along it, and turn
        barn = min((p for p in props if p["m"] == "ranch:Barn"), key=lambda p: math.hypot(p["x"] - q["x"], p["z"] - q["z"]))
        yard_ = [p for p in near if p.get("c") in (-22, -1) and p["m"] in ("HayStack", "HayWagon", "SaltLick") and math.hypot(p["x"] - barn["x"], p["z"] - barn["z"]) < 34]
        solid = [p for p in near if p not in yard_ and p is not barn]
        done_ = []
        for p in yard_:
            out = math.atan2(p["z"] - barn["z"], p["x"] - barn["x"])
            size = ROOM.get(p["m"], (0.7, 1))[0]
            for _ in range(60 if n_ else 0):
                go, side = rng.uniform(0.3, 5.5), rng.uniform(-6.5, 6.5)
                x, z = p["x"] + go * math.cos(out) - side * math.sin(out), p["z"] + go * math.sin(out) + side * math.cos(out)
                dx, dz = x - barn["x"], z - barn["z"]
                b = math.radians(barn["r"])
                bx, bz = dx * math.cos(b) - dz * math.sin(b), dx * math.sin(b) + dz * math.cos(b)
                if abs(bx) < 11.5 + size and abs(bz) < 11.5 + size:                            # off the barn and out of its doorways
                    continue
                if to_lane(x, z) < size + 3.2 or any(math.hypot(o["x"] - x, o["z"] - z) < size + BIG.get(o["m"], 1.5) for o in solid) or any(math.hypot(a - x, b_ - z) < size + c for a, b_, c in done_):
                    continue
                if any(math.hypot(a - x, b_ - z) < size + 1.5 for a, b_ in stands) or (np.hypot(T[:, 0] - x, T[:, 1] - z) < size + 1.3).any():
                    continue
                ys = [ground(x + a * size * .7, z + c * size * .7) for a in (-1, 0, 1) for c in (-1, 0, 1)]
                if max(ys) - min(ys) > 0.3:
                    continue
                p["x"], p["y"], p["z"], p["r"] = round(x, 3), round(min(ys), 3), round(z, 3), round(rng.uniform(0, 360), 1)
                break
            done_.append((p["x"], p["z"], size))
        for a in (-1, 1):
            add("FlowerPot", a * 1.7, 8.6, rng.uniform(0, 360), rng.uniform(.95, 1.15))
        continue
    # the paddock in use: a trough by the fence nearest the yard, hay thrown down, the ground trodden around them
    for _ in range(12):
        tx, tz = rng.uniform(-15.0, -13.7), rng.uniform(-14, 2)
        if free(tx, tz, 1.1, True):
            add("WaterTrough", tx, tz, 90 + rng.uniform(-4, 4))
            if kind != "snow":
                soil(tx - 1.6, tz, 1.6, 2.4, 0.66)
            break
    if kind != "snow":
        soil(-23, 5.6, 2.6, 2.6, 0.62)                                                        # its gateway, and a patch where the horses stand
        soil(rng.uniform(-28, -20), rng.uniform(-14, -6), rng.uniform(1.5, 3.5), rng.uniform(1.5, 3.0), 0.42)
    scatter("HayStack", -29, -17, -16, 4, 1, s=(.6, .75), paddock=True)
    if kind not in ("desert", "snow"):
        for a in (-1, 1):                                                                     # pots either side of the steps
            x, z = a * 1.6, 5.2
            add("FlowerPot", x, z, rng.uniform(0, 360), rng.uniform(.95, 1.15))
        for a in (-1, 1):                                                                     # and shrubs along the front of the porch
            for x in (2.7, 4.2):
                if rng.random() < 0.72:
                    k = rng.uniform(.7, .95)
                    add(rng.choice(("YardShrubA", "YardShrubB")), a * x + rng.uniform(-.2, .2), 5.35 + rng.uniform(-.1, .1), rng.uniform(0, 360), k, 0.5)
        want = 1 + n_ % 3
        for _ in range(90):                                                                   # big shade trees, never the same place twice
            if want <= 0:
                break
            x, z = (rng.choice((-1, 1)) * rng.uniform(13, 31), rng.uniform(12, 20)) if rng.random() < 0.5 else (rng.uniform(-9, 26), rng.uniform(-27, -12))
            if not in_view(x, z) and free(x, z, 3.4, slack=0.5):
                wx, wz = spot(x, z)
                trees.append((wx, wz, rng.choice((0, 1, 2)), rng.uniform(0.75, 1.1), rng.uniform(0, 360)))
                put.append((x, z, 6.0))
                want -= 1
props += new
json.dump(data, open(at("props.json"), "w", encoding="utf-8"))
if trees:
    open(at("trees.bin"), "wb").write(zlib.compress(np.concatenate([T, np.array(trees, np.float32)]).astype("<f4").tobytes(), 9))
if painted:
    open(at("splat.bin"), "wb").write(zlib.compress(np.ascontiguousarray(splat).tobytes(), 9))
count = {}
for p in new:
    count[p["m"]] = count.get(p["m"], 0) + 1
print("homestead kinds: %s; %d things, %d trees, %d cells of soil" % (tally, len(new), len(trees), painted), count)
