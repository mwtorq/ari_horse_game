"""Porches people use (B1984): every frame house in the small towns and on the homesteads had a deep, empty porch. Most now have
a rocker or two or a bench against the wall, looking at the street, and some a pot of flowers by a post. The way to the
door stays open. Every chair and bench can be sat on (B1444). Marker -34, placed once; after homestead_kinds.py:
python3 -I porch_life.py <Assets/World/Data>
"""
import json, math, os, random, re, sys

path = os.path.join(sys.argv[1], "props.json")
data = json.load(open(path, encoding="utf-8"))
props = data["props"]
MARK, FLOOR = -34, 0.09                                                                      # the porch's boards, over the house's own zero
if any(p.get("c") == MARK for p in props):
    print("porch life: already there")
    sys.exit(0)
stands = [(q["x"], q["z"]) for key in ("people", "markers") for q in data.get(key) or []]
new, homes = [], 0
for h in [p for p in props if re.fullmatch(r"House\d", p["m"]) and p["s"][0] == 1]:
    homes += 1
    rng = random.Random(int(h["x"] * 19 + h["z"] * 23))
    a = math.radians(h["r"])
    near = [p for p in props if p is not h and math.hypot(p["x"] - h["x"], p["z"] - h["z"]) < 12]

    def put(m, x, z, turn, room):
        wx, wz = h["x"] + x * math.cos(a) + z * math.sin(a), h["z"] - x * math.sin(a) + z * math.cos(a)
        if any(math.hypot(p["x"] - wx, p["z"] - wz) < room + 0.25 for p in near) or any(math.hypot(p["x"] - wx, p["z"] - wz) < room for p in new[-4:]) \
                or any(math.hypot(b - wx, c - wz) < room + 0.5 for b, c in stands):
            return
        new.append({"m": m, "x": round(wx, 3), "y": round(h["y"] + FLOOR, 3), "z": round(wz, 3), "r": round((h["r"] + turn) % 360, 1), "s": [1.0, 1.0, 1.0], "col": 1, "c": MARK})

    side, pick = rng.choice((-1, 1)), rng.random()
    if pick < 0.42:                                                                          # two rockers turned a little to each other
        x = side * rng.uniform(2.55, 2.75)
        put("PorchChair", x, 5.66, side * -rng.uniform(4, 14), 0.5)
        put("PorchChair", x + side * 1.15, 5.66, side * -rng.uniform(10, 24), 0.5)
    elif pick < 0.62:
        put("PorchChair", side * rng.uniform(2.6, 3.6), 5.66, rng.uniform(-12, 12), 0.5)
    elif pick < 0.84:
        put("Bench", side * 3.05, 5.52, 0, 0.9)
    if rng.random() < 0.6:
        put("FlowerPot", -side * rng.uniform(1.35, 1.5), 6.28, rng.uniform(0, 360), 0.3)
    if rng.random() < 0.35:
        put("FlowerPot", -side * rng.uniform(3.8, 4.1), 6.28, rng.uniform(0, 360), 0.3)
props += new
json.dump(data, open(path, "w", encoding="utf-8"))
print("porch life: %d houses, %s" % (homes, {m: sum(p["m"] == m for p in new) for m in ("PorchChair", "Bench", "FlowerPot")}))
