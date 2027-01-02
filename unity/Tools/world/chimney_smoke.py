"""Smoke over the chimneys (B1984): the Winter Village lay under deep snow with every house cold. Each house of the snow country
smokes all year, and every other home elsewhere while winter's snow is on the ground. The rows carry marker -24 and are laid
afresh each time, so it can run twice: python3 -I chimney_smoke.py <Assets/World/Data>"""
import json, math, os, sys

path = os.path.join(sys.argv[1], "props.json")
data = json.load(open(path, encoding="utf-8"))
props = [p for p in data["props"] if p.get("c") != -24]
# the top of each model's chimney in Unity's local x, y, z (measured on the built models)
TOP = {"WinterHouse1": (2.47, 11.22, -1.5), "WinterHouse2": (-2.47, 11.52, -1.5), "MountainHut": (-3.0, 7.0, -2.0)}
TOP.update({"House%d" % k: ((2.47 if k % 2 else -2.47), y, -1.5) for k, y in enumerate((11.12, 11.42, 11.02, 11.52, 11.22, 11.42, 11.12, 11.62), 1)})
COLD = {"WinterHouse1", "WinterHouse2", "MountainHut"}
new, homes = [], 0
for p in props:
    if p["m"] not in TOP:
        continue
    if p["m"] not in COLD:
        homes += 1
        if homes % 2:
            continue
    (lx, ly, lz), k, a = TOP[p["m"]], p["s"][1], math.radians(p["r"])
    lx, lz = lx * p["s"][0], lz * p["s"][2]
    new.append({"m": "ChimneySmoke" if p["m"] in COLD else "ChimneySmokeWinter", "x": round(p["x"] + lx * math.cos(a) + lz * math.sin(a), 2),
                "y": round(p["y"] + ly * k - 0.05, 2), "z": round(p["z"] - lx * math.sin(a) + lz * math.cos(a), 2), "r": 0, "s": [1, 1, 1], "col": 0, "c": -24})
data["props"] = props + new
json.dump(data, open(path, "w", encoding="utf-8"))
print("chimney smoke:", sum(q["m"] == "ChimneySmoke" for q in new), "in the snow country,", sum(q["m"] != "ChimneySmoke" for q in new), "in winter only")
