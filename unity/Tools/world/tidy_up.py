"""Small faults a check of every prop against every tree and road found (B1984): a pine grew up through the lookout tower over
the snow country, two small trees stood in the town's vegetable beds, and the road to the Line Camp ended at its corral's closed
rails, which now have an opening there. Runs near the end of make_world.py; a second run finds nothing to do.
python3 -I tidy_up.py <Assets/World/Data>
"""
import json, math, os, sys, zlib
import numpy as np

OUT = sys.argv[1]
at = lambda name: os.path.join(OUT, name)
data = json.load(open(at("props.json"), encoding="utf-8"))
T = np.frombuffer(zlib.decompress(open(at("trees.bin"), "rb").read()), "<f4").reshape(-1, 5)
drop = np.zeros(len(T), bool)
for p in data["props"]:
    reach = {"LookoutTower": 4.2, "GardenBed": 1.5, "GardenBedRoots": 1.5, "GardenBedGreens": 1.5}.get(p["m"])
    if reach:
        drop |= np.hypot(T[:, 0] - p["x"], T[:, 1] - p["z"]) < reach
ends = [(r["flat"][-2], r["flat"][-1]) for r in data["roads"]]
camp = [p for p in data["props"] if p["m"] in ("ChuckWagon", "CampTent")]
shut = []
for x, z in ends:
    if not any(math.hypot(p["x"] - x, p["z"] - z) < 60 for p in camp):
        continue
    shut += [p for p in data["props"] if p["m"] == "FenceRail" and math.hypot(p["x"] - x, p["z"] - z) < 18
             and any(math.hypot(p["x"] - a, p["z"] - b) < 1.9 for r in data["roads"] if (r["flat"][-2], r["flat"][-1]) == (x, z)
                     for k in range(0, len(r["flat"]) - 2, 2) for t in np.linspace(0, 1, 80).tolist()
                     for a, b in [(r["flat"][k] + (r["flat"][k + 2] - r["flat"][k]) * t, r["flat"][k + 1] + (r["flat"][k + 3] - r["flat"][k + 1]) * t)])]
if drop.any():
    open(at("trees.bin"), "wb").write(zlib.compress(T[~drop].astype("<f4").tobytes(), 9))
if shut:
    data["props"] = [p for p in data["props"] if not any(p is q for q in shut)]
    json.dump(data, open(at("props.json"), "w", encoding="utf-8"))
print("tidy up: %d trees out of towers and beds, %d rails opened for a road" % (int(drop.sum()), len(shut)))
