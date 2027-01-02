"""The sea city's paved way and its fallen columns (B1984): MerPaving under the arches from the plaza to the cave, MerFallen on the
open sand beside it. A second run finds them: python3 -I sea_way.py <Assets/World/Data>"""
import json, math, os, random, sys

path = os.path.join(sys.argv[1], "props.json")
data = json.load(open(path, encoding="utf-8"))
if any(p["m"] == "MerPaving" for p in data["props"]):
    print("sea way: already there")
    sys.exit()
plaza = next(p for p in data["props"] if p["m"] == "MerPlaza")
cx, cz, y = plaza["x"], plaza["z"], round(plaza["y"] - 0.05, 3)
data["props"].append({"m": "MerPaving", "x": cx + 46.0, "y": y, "z": cz, "r": 0.0, "s": [1.0, 1.0, 1.0], "col": 2, "c": -1})
big = [(p["x"], p["z"], 9.0 if p["m"].startswith(("MerDome", "MerTheater", "MerStable")) else 12.0 if p["m"] == "MerWreck" else 4.6)
       for p in data["props"] if math.hypot(p["x"] - cx, p["z"] - cz) < 130 and p["m"].startswith(("Mer", "Kelp", "Coral", "CaveMouth")) and not p["m"] == "MerPaving"]
rnd = random.Random(22)
told = 0
for n in range(4000):
    a, d = rnd.uniform(0, math.tau), rnd.uniform(24, 78)
    x, z = cx + d * math.cos(a), cz + d * math.sin(a)
    if abs(z - cz) < 9.5 and x > cx or any(math.hypot(x - q[0], z - q[1]) < q[2] for q in big):
        continue
    if math.hypot(x - (cx + 78), z - (cz - 4)) < 9:                                      # the check picture's camera
        continue
    data["props"].append({"m": "MerFallen", "x": round(x, 2), "y": y, "z": round(z, 2), "r": round(rnd.uniform(0, 360), 1), "s": [1.0, 1.0, 1.0], "col": 2, "c": -1})
    big.append((x, z, 17.0))
    told += 1
    if told == 9:
        break
json.dump(data, open(path, "w", encoding="utf-8"))
print("sea way: paved, %d fallen columns" % told)
