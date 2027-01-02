"""The desert village's streets, open at both ends: they run out into the sand (DesertStreetEnd) in place of square cut ends (B1984).
A second run finds them: python3 -I street_ends.py <Assets/World/Data>"""
import json, math, os, sys

path = os.path.join(sys.argv[1], "props.json")
data = json.load(open(path, encoding="utf-8"))
if any(p["m"] == "DesertStreetEnd" for p in data["props"]):
    print("street ends: already there")
    sys.exit()
street = [p for p in data["props"] if p["m"] in ("DesertStreet", "DesertStreetX")]
new = []
for p in street:
    for turn in (0.0, 180.0) + ((90.0, 270.0) if p["m"] == "DesertStreetX" else ()):
        a = math.radians(p["r"] + turn)
        dx, dz = -math.cos(a), math.sin(a)                                      # the way the model's +x points in the world
        x, z = p["x"] + 5 * dx, p["z"] + 5 * dz
        if any(q is not p and math.hypot(q["x"] - x - 5 * dx, q["z"] - z - 5 * dz) < 4 for q in street) or p["m"] == "DesertStreetX":
            continue
        if any(q is not p and math.hypot(q["x"] - x, q["z"] - z) < 4.9 for q in street):      # it meets the crossing
            continue
        new.append({"m": "DesertStreetEnd", "x": round(x, 3), "y": p["y"], "z": round(z, 3), "r": (p["r"] + turn) % 360, "s": [1.0, 1.0, 1.0], "col": 0, "c": -1})
data["props"] += new
# The yard walls stood across the side streets and a palm in the main street: a gateway for the one, the verge for the other.
X = next(p for p in street if p["m"] == "DesertStreetX")
k = math.sqrt(0.5)
for p in data["props"]:
    dx, dz = p["x"] - X["x"], p["z"] - X["z"]
    a, b = (dx + dz) * k, (dx - dz) * k                                          # along the main street, and across it
    if abs(a) > 60 or abs(b) > 40:
        continue
    if p["m"] == "AdobeWall" and abs(abs(b) - 25) < 1 and abs(a) < 7:
        a = 8.4 if a > 0 else -8.4
    elif p["m"] == "Palm" and abs(b) < 4.5:
        b = -5.8 if b < 0 else 5.8
    else:
        continue
    p["x"], p["z"] = round(X["x"] + (a + b) * k, 2), round(X["z"] + (a - b) * k, 2)
json.dump(data, open(path, "w", encoding="utf-8"))
print("street ends: %d" % len(new), [(n["x"], n["z"], n["r"]) for n in new])
