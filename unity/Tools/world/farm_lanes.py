"""Rail fences along the way in to each of the six big farms (B1984): a lane crossed open lawn and nothing said where the farm began.
Both sides are fenced from the farmyard out past the name board, with an opening into the pasture on each side; no panel stands near a
tree, a building, another lane or a place where someone waits. Done once (marker -21 in "c"), after clear_views.py
and before fence_ends.py, which closes each run with a post:
python3 -I farm_lanes.py <Assets/World/Data>"""
import json, math, os, sys, zlib
import numpy as np

at = lambda name: os.path.join(sys.argv[1], name)
data = json.load(open(at("props.json"), encoding="utf-8"))
props = data["props"]
if any(p.get("c") == -21 for p in props):
    print("farm lanes: already there")
    sys.exit()
H = (np.cumsum(np.frombuffer(zlib.decompress(open(at("height.bin"), "rb").read()), "<u2").reshape(3841, 3841).astype(np.int64), axis=1) & 0xFFFF) / 65535.0 * 700.0 - 60.0
T = np.frombuffer(zlib.decompress(open(at("trees.bin"), "rb").read()), "<f4").reshape(-1, 5)
D, MARK, LONG, SIDE = 9000.0 / 3840, -21, 3.0, 5.6


def ground(x, z):
    fx, fz = (x + 4500) / D, (z + 4500) / D
    i, j = int(fz), int(fx)
    u, v = fx - j, fz - i
    return float((H[i, j] * (1 - u) + H[i, j + 1] * u) * (1 - v) + (H[i + 1, j] * (1 - u) + H[i + 1, j + 1] * u) * v)


def walk(flat, step=1.0):
    """Points a meter apart along a road."""
    p = np.array(flat, float).reshape(-1, 2)
    d = np.concatenate([[0], np.cumsum(np.hypot(*np.diff(p, axis=0).T))])
    t = np.arange(0, d[-1], step)
    return np.stack([np.interp(t, d, p[:, 0]), np.interp(t, d, p[:, 1])], 1)


roads = [walk(r["flat"]) for key in ("roads", "lanes") for r in data.get(key) or [] if len(r.get("flat", [])) >= 4]
stands = np.array([(q["x"], q["z"]) for key in ("people", "markers", "portals", "inns") for q in data.get(key) or [] if "x" in q and "z" in q])
houses = [p for p in props if p["m"] == "ranch:House"]
new = []
for barn in [p for p in props if p["m"] == "ranch:Barn"]:
    house = min(houses, key=lambda p: math.hypot(p["x"] - barn["x"], p["z"] - barn["z"]))
    if math.hypot(house["x"] - barn["x"], house["z"] - barn["z"]) > 60:
        continue
    board = min((p for p in props if p["m"] == "FarmSign"), key=lambda p: math.hypot(p["x"] - barn["x"], p["z"] - barn["z"]))
    near = [p for p in props if math.hypot(p["x"] - barn["x"], p["z"] - barn["z"]) < 130 and not p["m"].startswith(("FernPatch", "Flower", "MeadowPatch"))]
    wood = T[np.hypot(T[:, 0] - barn["x"], T[:, 1] - barn["z"]) < 130]
    yard = lambda x, z: min(math.hypot(x - q["x"], z - q["z"]) for q in (barn, house))
    for k, road in enumerate(roads):
        far = np.hypot(road[:, 0] - board["x"], road[:, 1] - board["z"])
        i0 = int(far.argmin())
        if far[i0] > 16:                                          # not the road the name board stands on
            continue
        for side in (-1, 1):
            # the fence's own line, so that its panels meet end to end through a bend
            lo, hi = max(0, i0 - 52), min(len(road), i0 + 52)
            way = np.gradient(road[lo:hi], axis=0)
            way /= np.maximum(np.hypot(way[:, 0], way[:, 1]), 1e-6)[:, None]
            smooth = np.stack([np.convolve(np.pad(way[:, a], 4, "edge"), np.ones(9) / 9, "valid") for a in (0, 1)], 1)
            line = walk((road[lo:hi] + side * SIDE * np.stack([-smooth[:, 1], smooth[:, 0]], 1)).ravel(), LONG)
            runs, run = [], []
            for n in range(len(line) - 1):
                (ax, az), (bx, bz) = line[n], line[n + 1]
                x, z = (ax + bx) / 2, (az + bz) / 2
                ok = yard(x, z) > 19 and abs(math.hypot(x - board["x"], z - board["z"]) - 24) > 2.6
                ok = ok and all(math.hypot(p["x"] - x, p["z"] - z) > (4.5 if p["m"] in ("FarmSign", "HayStack", "BankWillow") else 2.6) for p in near)
                ok = ok and (not len(wood) or np.hypot(wood[:, 0] - x, wood[:, 1] - z).min() > 2.2)
                ok = ok and np.hypot(stands[:, 0] - x, stands[:, 1] - z).min() > 4
                ok = ok and all(np.hypot(r[:, 0] - x, r[:, 1] - z).min() > SIDE - 0.9 for r in roads)
                if ok:
                    run.append((ax, az, bx, bz))
                elif run:
                    runs.append(run)
                    run = []
            runs.append(run)
            for run in runs:
                if len(run) < 4:                                  # a few panels by themselves look lost
                    continue
                for ax, az, bx, bz in run:
                    long = math.hypot(bx - ax, bz - az)
                    x, z = (ax + bx) / 2, (az + bz) / 2
                    new.append({"m": "FenceRail", "x": round(x, 3), "y": round(ground(x, z) - 0.02, 3), "z": round(z, 3), "r": round((math.degrees(math.atan2(bx - ax, bz - az)) - 90) % 360, 2),
                                "s": [round(long / LONG, 4), 1, 1], "col": 1, "c": MARK})
props += new
json.dump(data, open(at("props.json"), "w", encoding="utf-8"))
print("farm lanes: %d pieces" % len(new))
