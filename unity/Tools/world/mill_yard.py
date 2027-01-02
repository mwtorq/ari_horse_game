"""The Three Windmills' yard and the Trapper's Cabin's (B1984: three mills and a cabin stood alone, with nobody's things about).
Carts, sacks' barrels and a rail by the mills; firewood, a shed, a sleigh and snow on the roofs (HutSnow) at the cabin.
Before worn_grounds.py, which treads the ground between them. A second run finds it: python3 -I mill_yard.py <Assets/World/Data>"""
import json, math, os, sys, zlib
import numpy as np

path = os.path.join(sys.argv[1], "props.json")
data = json.load(open(path, encoding="utf-8"))
P = json.load(open(os.path.join(sys.argv[1], "world.json"), encoding="utf-8"))["places"]
H = (np.cumsum(np.frombuffer(zlib.decompress(open(os.path.join(sys.argv[1], "height.bin"), "rb").read()), "<u2").reshape(3841, 3841).astype(np.int64), axis=1) & 0xFFFF) / 65535.0 * 700.0 - 60.0


def ground(x, z):
    fx, fz = (x + 4500) / 2.34375, (z + 4500) / 2.34375
    i, j = int(fz), int(fx)
    u, v = fx - j, fz - i
    return float((H[i, j] * (1 - u) + H[i, j + 1] * u) * (1 - v) + (H[i + 1, j] * (1 - u) + H[i + 1, j + 1] * u) * v)


first = {}
for p in data["props"]:
    first.setdefault(p["m"], p)
near = lambda c, r: [p for p in data["props"] if math.hypot(p["x"] - c[0], p["z"] - c[1]) < r]
told = []


def put(m, hub, x, z, turn, lift=None):
    """At (x, z) in the place of hub: x to its right, z out of its front."""
    a = math.radians(hub["r"])
    wx, wz = hub["x"] + x * math.cos(a) + z * math.sin(a), hub["z"] - x * math.sin(a) + z * math.cos(a)
    like = first[m] if m in first else {"col": 0, "c": -1}
    off = 0.0 if m not in first else max(-0.12, min(0.06, like["y"] - ground(like["x"], like["z"])))
    data["props"].append({"m": m, "x": round(wx, 2), "y": round(ground(wx, wz) + off if lift is None else lift, 2), "z": round(wz, 2), "r": round((hub["r"] + turn) % 360, 1), "s": [1.0, 1.0, 1.0], "col": like.get("col", 1), "c": like.get("c", -1)})
    told.append((m, round(wx, 1), round(wz, 1)))


if not any(p["m"] == "HutSnow" for p in data["props"]):
    mills = sorted((p for p in near(P["windmills"], 40) if p["m"] == "Windmill"), key=lambda p: p["x"])
    hut = next(p for p in near(P["trapper"], 20) if p["m"] == "MountainHut")
    put("ChuckWagon", mills[0], 8.5, 8.0, 62)
    put("OakBarrel", mills[0], 3.1, 5.6, 0)
    put("OakBarrel", mills[0], 3.9, 5.1, 40)
    put("HitchRail", mills[1], -6.6, 8.6, 0)
    put("WaterTrough", mills[1], -6.6, 11.4, 0)
    put("HayStack", mills[1], 8.2, 6.5, 30)
    put("Bench", mills[2], -3.4, 5.9, 0)
    put("OakBarrel", mills[2], 3.2, 5.4, 15)
    put("HutSnow", hut, 0, 0, 0, lift=hut["y"])
    data["props"] = [p for p in data["props"] if not (p["m"] == "LogPile" and p in near(P["trapper"], 20))]   # bare logs in deep snow: the snowed piles take their place
    put("SnowWoodpile", hut, -6.9, 0.6, 90)
    put("SnowWoodpile", hut, -6.9, -2.6, 90)
    put("SnowShed", hut, 9.5, -5.0, 0)
    put("Sleigh", hut, 8.0, 6.0, 25)
high = next((p for p in data["props"] if p["m"] == "MountainHut" and math.hypot(p["x"] - 4130, p["z"] + 1650) < 20), None)   # the Mountain Hut's bare lawn
if high and not any(p["m"] == "LogPile" for p in near((high["x"], high["z"]), 25)):
    put("LogPile", high, -7.6, -1.0, 90)
    put("HitchRail", high, 7.5, 8.5, 0)
    put("WaterTrough", high, 7.5, 11.2, 0)
    put("Stumps", high, -9.5, 9.0, 20)
    put("Cairn", high, 1.5, 17.0, 0)
    for k, (x, z) in enumerate(((-4.9, -4.6), (4.9, -4.4), (-5.6, 4.6))):
        put("YardShrubB" if k % 3 else "YardShrubA", high, x, z, 47 * k)
pen = P["barrel"]
steel = [p for p in data["props"] if p["m"] == "Barrel" and math.hypot(p["x"] - pen[0], p["z"] - pen[1]) > 60]
for p in steel:                                                                 # blue steel drums stood by every old cabin, shop and dock: oak there, steel only in the barrel pen
    p["m"] = "OakBarrel"
if steel:
    told.append("%d steel drums are oak barrels now" % len(steel))
if told:
    json.dump(data, open(path, "w", encoding="utf-8"))
print("mill yard:", told or "already there")
