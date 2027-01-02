"""Snow country's own shores (B1984): Snowmelt Pond lay blue and green-reeded in deep snow, with a lawn around it, and leafy
willows stood in the drifts. The pond gets its shelf of ice (SnowmeltIce.fbx, cut to its shore) and last year's dead
reeds, the ground around it is snow with a little mud, and every willow in the snow is bare. A second run finds nothing to do:
python3 -I snow_pond.py <Assets/World/Data>"""
import json, math, os, sys, zlib
import numpy as np

at = lambda name: os.path.join(sys.argv[1], name)
data = json.load(open(at("props.json"), encoding="utf-8"))
S = np.frombuffer(zlib.decompress(open(at("splat.bin"), "rb").read()), np.uint8).reshape(3840, 3840, 10).copy()
D, MEADOW, PATH, FOREST, SNOW = 9000.0 / 3840, 1, 2, 4, 8
X, Z = 2573.0, -3386.0                                                            # SNOWMELT in build_town_art.py
cell = lambda v: int((v + 4500) / D)
swapped = 0
for p in data["props"]:
    near = math.hypot(p["x"] - X, p["z"] - Z) < 60
    to = {"BankWillow": "BankWillowBare"}.get(p["m"]) if near or S[cell(p["z"]), cell(p["x"]), SNOW] > 150 else None
    if near and p["m"] in ("Reeds", "Cattails", "ReedBed"):
        to = "ReedsWinter"
    if to:
        p["m"] = to
        swapped += 1
water = next(r["flat"][1] for r in data["rivers"] if len(r["flat"]) < 240 and math.hypot(r["flat"][len(r["flat"]) // 8 * 4] - X, r["flat"][len(r["flat"]) // 8 * 4 + 2] - Z) < 9)
if not any(p["m"] == "SnowmeltIce" for p in data["props"]):
    data["props"].append({"m": "SnowmeltIce", "x": X, "y": round(water, 3), "z": Z, "r": 0, "s": [1.0] * 3, "col": 0, "c": -26})
    swapped += 1
i, j = cell(Z), cell(X)
part = S[i - 26:i + 27, j - 26:j + 27]
green = part[..., MEADOW].astype(int) + part[..., FOREST]
if green.max() > 8:
    mud = part[..., PATH].astype(int)
    keep = mud * 45 // 100
    part[..., SNOW] = np.minimum(part[..., SNOW].astype(int) + green + mud - keep, 255).astype(np.uint8)
    part[..., PATH] = keep.astype(np.uint8)
    part[..., MEADOW] = part[..., FOREST] = 0
    open(at("splat.bin"), "wb").write(zlib.compress(S.tobytes(), 9))
    swapped += 1
if swapped:
    json.dump(data, open(at("props.json"), "w", encoding="utf-8"))
print("snow pond: %d changes" % swapped)
