"""Working boats and gear in the harbors (B1984, build 3769: a short pier, two rowboats and a great deal of empty sand). At each
sea pier a fishing sloop lies alongside and two or three ride at their moorings off it, where the water is deep enough, and
heaps of net, rope, fish boxes and oars lie on the shore by the pier's foot. Flag "harborboats" in props.json, which a second run
finds: python3 -I harbor_boats.py <Assets/World/Data>
"""
import json, math, os, sys, zlib
import numpy as np

path = os.path.join(sys.argv[1], "props.json")
data = json.load(open(path, encoding="utf-8"))
if data.get("harborboats"):
    print("harbor boats: already there")
    sys.exit()
raw = zlib.decompress(open(os.path.join(sys.argv[1], "height.bin"), "rb").read())
N = 3841
h = -60.0 + (np.cumsum(np.frombuffer(raw, "<u2").reshape(N, N).astype(np.int64), axis=1) & 0xFFFF) / 65535.0 * 700.0


def H(x, z):
    fx, fz = (x + 4500) / 9000 * (N - 1), (z + 4500) / 9000 * (N - 1)
    i, j = int(fz), int(fx)
    a, b = fx - j, fz - i
    return float((h[i, j] * (1 - a) + h[i, j + 1] * a) * (1 - b) + (h[i + 1, j] * (1 - a) + h[i + 1, j + 1] * a) * b)


rng = np.random.default_rng(1561)
everything = [(p["x"], p["z"], p["m"]) for p in data["props"]] + [(q["x"], q["z"], key) for key in ("people", "markers", "portals", "inns", "signs") for q in data.get(key) or [] if isinstance(q, dict) and "x" in q]
new = []


def free(x, z, r):
    return all(math.hypot(q[0] - x, q[1] - z) > (r + 2.0 if q[2] == "FishingSloop" else r) for q in everything if q[2] not in ("DuneGrass", "MarramClump", "Pier", "PierLadder") and abs(q[0] - x) < 20 and abs(q[1] - z) < 20)


def put(m, x, z, r, y, col):
    new.append({"m": m, "x": round(x, 2), "y": round(y, 2), "z": round(z, 2), "r": round(r % 360, 1), "s": [1.0, 1.0, 1.0], "col": col, "c": -1})
    everything.append((x, z, m))


for pier in [p for p in data["props"] if p["m"] == "Pier" and H(p["x"] + 60 * math.sin(math.radians(p["r"])), p["z"] + 60 * math.cos(math.radians(p["r"]))) < -1.0]:
    a = math.radians(pier["r"])
    ux, uz = math.sin(a), math.cos(a)                                          # out to sea
    wx, wz = uz, -ux                                                            # along the shore
    at = lambda out, along: (pier["x"] + ux * out + wx * along, pier["z"] + uz * out + wz * along)
    boats = gear = 0
    done = False
    for out in np.arange(20.0, 29.0, 1.0):                                     # alongside
        for side in (1, -1):
            x, z = at(out, side * 3.4)
            deep = max(H(*at(out + k, side * 3.4)) for k in (-3.5, 0, 3.5))
            if not done and deep < -0.62 and free(x, z, 4.6):
                put("FishingSloop", x, z, pier["r"] + (180 if side > 0 else 0), 0.0, 2)
                boats, done = boats + 1, True
    wind = pier["r"] + 35.0
    for along, out0 in ((-17.0, 38.0), (15.0, 46.0), (40.0, 41.0)):             # at their moorings, bows to the wind
        for out in np.arange(out0, out0 + 50, 3.0):
            x, z = at(out, along)
            if max(H(x + 4.5 * math.cos(k), z + 4.5 * math.sin(k)) for k in np.arange(0, 6.3, 0.8)) < -1.15 and free(x, z, 9.0):
                put("FishingSloop", x, z, wind + rng.uniform(-9, 9), 0.0, 2)
                boats += 1
                break
    for _ in range(400):
        if gear >= 4:
            break
        out, along = rng.uniform(-22, 6), rng.uniform(-26, 26)
        x, z = at(out, along)
        y = [H(x + 2.0 * math.cos(k), z + 2.0 * math.sin(k)) for k in np.arange(0, 6.3, 0.8)]
        if min(y) < 0.75 or max(y) - min(y) > 0.55 or abs(along) < 5.0 or not free(x, z, 4.2) or any(q["m"] == "HarborGear" and math.hypot(q["x"] - x, q["z"] - z) < 9 for q in new):
            continue
        put("HarborGear", x, z, rng.uniform(0, 360), float(np.mean(y)) - 0.04, 2)
        gear += 1
    print("harbor boats: pier at %d, %d: %d sloops, %d heaps of gear" % (pier["x"], pier["z"], boats, gear))
gone = [p for p in data["props"] if p["m"] in ("DuneGrass", "MarramClump") and any(q["m"] == "HarborGear" and math.hypot(p["x"] - q["x"], p["z"] - q["z"]) < 2.4 for q in new)]
away = {id(p) for p in gone}
data["props"] = [p for p in data["props"] if id(p) not in away] + new
data["harborboats"] = 1
json.dump(data, open(path, "w", encoding="utf-8"))
