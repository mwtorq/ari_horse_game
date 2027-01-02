"""Town benches of cast iron and slats stood in the wild (B1984): at the Line Camp, Red Bluffs, Hawk Ridge and the Wild Flats they are
split logs on two logs. Finds nothing on a second run: python3 -I log_benches.py <Assets/World/Data>"""
import json, math, os, sys

at = lambda name: os.path.join(sys.argv[1], name)
data = json.load(open(at("props.json"), encoding="utf-8"))
places = {p["name"]: p for p in json.load(open(at("world.json"), encoding="utf-8"))["placeList"]}
n = 0
for p in data["props"]:
    if p["m"] == "Bench" and any(math.hypot(p["x"] - places[q]["x"], p["z"] - places[q]["z"]) < 45 for q in ("linecamp", "bluffs", "hawkridge", "wildflats")):
        p["m"] = "LogBench"
        n += 1
if n:
    json.dump(data, open(at("props.json"), "w", encoding="utf-8"))
print("log benches: %d changed" % n)
