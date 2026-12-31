"""Life along the desert village's street (B1984, user Dec 30 2026: "Move anything below 85% to at leaat 85% realism").

The street was bare between its edging stones and the porches. This stands water troughs, hitching rails, barrels,
a parked wagon, hay and a stone well on the open strip beside the street, clear of every door and of whatever is
already there. Run after make_world.py (which calls it); it only adds to props.json, and adds nothing twice.

    python3 -I Tools/world/desert_life.py Assets/World/Data
"""
import json, math, os, sys

OUT = sys.argv[1]
path = os.path.join(OUT, "props.json")
data = json.load(open(path, encoding="utf-8"))
props = data["props"]

X = [p for p in props if p["m"] == "DesertStreetX"]
if len(X) != 1:
    print("desert life: no desert street crossing, nothing added")
    sys.exit(0)
X = X[0]
main = [p for p in props if p["m"] == "DesertStreet" and abs((p["r"] - X["r"] + 180) % 360 - 180) < 1]
far = max(main, key=lambda p: math.hypot(p["x"] - X["x"], p["z"] - X["z"]))          # the piece at u = -50: the way in
d = math.hypot(far["x"] - X["x"], far["z"] - X["z"])
au = (-(far["x"] - X["x"]) / d, -(far["z"] - X["z"]) / d)
av = (-au[1], au[0])
R, Y = X["r"], X["y"]


def xz(u, v):
    return X["x"] + u * au[0] + v * av[0], X["z"] + u * au[1] + v * av[1]


# (model, u along the street, v across it, turn from the street's own heading)
LIFE = [("WaterTrough", -19.6, 4.7, 0), ("WaterTrough", 18.5, -4.7, 0), ("WaterTrough", -31.0, -4.7, 0),
        ("HitchRail", 15.5, -4.5, 0), ("HitchRail", 28.5, 4.5, 0), ("HitchRail", -28.0, -4.5, 0),
        ("Barrel", -22.4, 4.9, 0), ("Barrel", -23.1, 5.2, 0), ("Barrel", 20.6, -4.9, 0), ("Barrel", 17.2, 5.0, 0), ("Barrel", 17.9, 5.3, 0),
        ("Barrel", -8.4, -5.1, 0), ("Barrel", 31.2, 5.0, 0), ("Barrel", 31.9, 4.8, 0),
        ("OakBarrel", 8.4, 5.2, 0), ("OakBarrel", -17.0, -5.2, 0), ("OakBarrel", 33.0, -5.0, 0),
        ("ChuckWagon", 36.5, 6.6, 0), ("HayStack", -34.5, 6.0, 30), ("HayStack", 39.5, -6.2, 75), ("StoneWell", -40.0, -8.5, 0)]
CLEAR = {"ChuckWagon": 3.2, "StoneWell": 2.2, "HayStack": 2.0, "HitchRail": 1.8, "WaterTrough": 1.6}
SKIP = ("DesertStreet", "Terrain", "Grass")
near = [p for p in props if math.hypot(p["x"] - X["x"], p["z"] - X["z"]) < 80 and not p["m"].startswith(SKIP)]
like = {}
for p in props:
    like.setdefault(p["m"], p)
added = skipped = 0
for model, u, v, turn in LIFE:
    if model not in like:
        continue
    x, z = xz(u, v)
    if any(p["m"] == model and math.hypot(p["x"] - x, p["z"] - z) < 0.05 for p in near):
        continue                                                                      # already there from an earlier run
    if any(math.hypot(p["x"] - x, p["z"] - z) < CLEAR.get(model, 0.62) + (0.0 if "Barrel" in p["m"] else 0.9 if p.get("col") else 0.0) for p in near):
        skipped += 1
        print("  no room for", model, u, v)
        continue
    q = {"m": model, "x": round(x, 3), "y": Y, "z": round(z, 3), "r": round((R + turn) % 360, 1), "s": [1.0, 1.0, 1.0], "col": like[model]["col"], "c": -1}
    props.append(q)
    near.append(q)
    added += 1
if added:
    json.dump(data, open(path, "w", encoding="utf-8"))
print("desert life: %d props added, %d left out for want of room" % (added, skipped))
