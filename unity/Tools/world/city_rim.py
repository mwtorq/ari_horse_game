"""The outer half of the streets on the city's edge (B1957, user Dec 30 2026: "Road lane ends in dirt").

Every 74 m city cell brings its own half of the streets round it, so a street on the edge of the city had only its
inner half, and at each step of the edge a lane ran out into dirt. This gives every cell just outside the city the
missing halves: CityRoadSide along each side that faces a street cell, CityRoadCorner at each crossing it shares
with one. Run after make_world.py and late_places.py (make_world.py calls it); it only adds to props.json, and adds
nothing twice.

    python3 -I Tools/world/city_rim.py Assets/World/Data
"""
import json, os, sys, zlib
import numpy as np

OUT = sys.argv[1]
HALF, D, N = 4500.0, 600.0 / 256, 3841
FLOOR, HSCALE = -60.0, 700.0
CELL = 74.0
STREET = ("CityBlock", "CityLawn", "CityCanal")          # cells that bring street halves of their own

path = os.path.join(OUT, "props.json")
data = json.load(open(path, encoding="utf-8"))
props = data["props"]
world = json.load(open(os.path.join(OUT, "world.json"), encoding="utf-8"))
Ct = world["places"]["city"]
hq = np.cumsum(np.frombuffer(zlib.decompress(open(os.path.join(OUT, "height.bin"), "rb").read()), "<u2").reshape(N, N).astype(np.int64), axis=1) & 0xFFFF
h = hq / 65535.0 * HSCALE + FLOOR


def ground(x, z):
    fi, fj = (z + HALF) / D, (x + HALF) / D
    i, j = int(fi), int(fj)
    a, b = fi - i, fj - j
    return float(h[i, j] * (1 - a) * (1 - b) + h[i, j + 1] * (1 - a) * b + h[i + 1, j] * a * (1 - b) + h[i + 1, j + 1] * a * b)


props[:] = [p for p in props if not p["m"].startswith("CityRoad")]
cells = {}
for p in props:
    if p["m"].startswith(STREET):
        cells[(round((p["x"] - Ct[0]) / CELL), round((p["z"] - Ct[1]) / CELL))] = p["y"]
# side: (cell step, turn) with the model's street at its own +z; corner: the model's corner at its own +x, +z
SIDES = (((0, 1), 0.0), ((1, 0), 90.0), ((0, -1), 180.0), ((-1, 0), 270.0))
CORNERS = (((1, 1), 0.0), ((1, -1), 90.0), ((-1, -1), 180.0), ((-1, 1), 270.0))
n_side = n_corner = n_moved = 0
worst = 0.0
rim = set()
for (ci, cj) in cells:
    for di in (-1, 0, 1):
        for dj in (-1, 0, 1):
            if (ci + di, cj + dj) not in cells:
                rim.add((ci + di, cj + dj))
for (ci, cj) in sorted(rim):
    x, z = Ct[0] + ci * CELL, Ct[1] + cj * CELL
    for (di, dj), turn in SIDES:
        y = cells.get((ci + di, cj + dj))
        if y is None:
            continue
        props.append({"m": "CityRoadSide", "x": round(x, 3), "y": y, "z": round(z, 3), "r": turn, "s": [1.0, 1.0, 1.0], "col": 2, "c": -1})
        n_side += 1
        # a signpost that stood where the lane now runs steps back onto the ground beside it
        for q in props:
            if q["m"] in ("Signpost", "SignBoard"):
                along, off = ((q["x"] - x), (q["z"] - z) * dj) if di == 0 else ((q["z"] - z), (q["x"] - x) * di)
                if abs(along) < 30.6 and 29.0 < off < 37.6:
                    q["x" if dj == 0 else "z"] = round((x if dj == 0 else z) + (di if dj == 0 else dj) * 27.6, 3)
                    n_moved += 1
        for t in (-28.0, 0.0, 28.0):                      # how far the land under the lane is from the street's level
            gx, gz = x + di * 33.5 + (t if di == 0 else 0.0), z + dj * 33.5 + (t if dj == 0 else 0.0)
            worst = max(worst, abs(ground(gx, gz) - (y - 0.05)))
    for (di, dj), turn in CORNERS:
        ys = [cells[c] for c in ((ci + di, cj + dj), (ci + di, cj), (ci, cj + dj)) if c in cells]
        if not ys:
            continue
        props.append({"m": "CityRoadCorner", "x": round(x, 3), "y": ys[0], "z": round(z, 3), "r": turn, "s": [1.0, 1.0, 1.0], "col": 2, "c": -1})
        n_corner += 1
        worst = max(worst, abs(ground(x + di * 33.5, z + dj * 33.5) - (ys[0] - 0.05)))
json.dump(data, open(path, "w"))
print("city rim: %d street cells, %d cells beside them, %d street sides, %d crossing corners; land under them within %.2f m of street level; %d signpost pieces moved off the lane"
      % (len(cells), len(rim), n_side, n_corner, worst, n_moved))
