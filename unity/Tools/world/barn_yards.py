"""The yard beside each farm barn (B1984): the long side that faces the way in stood on untouched lawn. The ground is worn to earth
along it and out of the big door, a hay wagon and bales stand there, a trough and barrels are by the wall. A thing is left out where a
road, a fence, a tree or somebody is in its way. Done once (marker -22 in "c"), after farm_lanes.py:
python3 -I barn_yards.py <Assets/World/Data>"""
import json, math, os, sys, zlib
import numpy as np

at = lambda name: os.path.join(sys.argv[1], name)
data = json.load(open(at("props.json"), encoding="utf-8"))
props = data["props"]
if any(p.get("c") == -22 for p in props):
    print("barn yards: already there")
    sys.exit()
H = (np.cumsum(np.frombuffer(zlib.decompress(open(at("height.bin"), "rb").read()), "<u2").reshape(3841, 3841).astype(np.int64), axis=1) & 0xFFFF) / 65535.0 * 700.0 - 60.0
T = np.frombuffer(zlib.decompress(open(at("trees.bin"), "rb").read()), "<f4").reshape(-1, 5)
splat = np.frombuffer(zlib.decompress(open(at("splat.bin"), "rb").read()), np.uint8).reshape(3840, 3840, 10).copy()
D, MARK, GRASS, MEADOW, PATH = 9000.0 / 3840, -22, 0, 1, 2
# model, x out from the wall, z along it, turn, half its room, collider, scale; the wall is at x = 5.6, the big door at z = 8.5
THINGS = [("HayWagon", 11.5, -1.5, 82, 2.9, 2, 1.0), ("HayStack", 6.75, -3.6, 90, 1.6, 1, 1.0), ("WaterTrough", 6.6, 4.6, 90, 1.1, 1, 1.0), ("Barrel", 6.2, 7.4, 20, 0.4, 1, 1.0),
          ("Barrel", 6.9, 7.1, 200, 0.4, 1, 0.95), ("SaltLick", 13.5, 7.5, 40, 0.5, 1, 1.0)]


def ground(x, z):
    fx, fz = (x + 4500) / D, (z + 4500) / D
    i, j = int(fz), int(fx)
    u, v = fx - j, fz - i
    return float((H[i, j] * (1 - u) + H[i, j + 1] * u) * (1 - v) + (H[i + 1, j] * (1 - u) + H[i + 1, j + 1] * u) * v)


def walk(flat):
    p = np.array(flat, float).reshape(-1, 2)
    d = np.concatenate([[0], np.cumsum(np.hypot(*np.diff(p, axis=0).T))])
    t = np.arange(0, d[-1], 1.0)
    return np.stack([np.interp(t, d, p[:, 0]), np.interp(t, d, p[:, 1])], 1)


roads = np.concatenate([walk(r["flat"]) for key in ("roads", "lanes") for r in data.get(key) or [] if len(r.get("flat", [])) >= 4])
stands = np.array([(q["x"], q["z"]) for key in ("people", "markers", "portals", "inns") for q in data.get(key) or [] if "x" in q and "z" in q])
rng = np.random.default_rng(1989)
new, left = [], []
for barn in [p for p in props if p["m"] == "ranch:Barn"]:
    a = math.radians(barn["r"])
    c, s = math.cos(a), math.sin(a)
    near = [p for p in props if p is not barn and math.hypot(p["x"] - barn["x"], p["z"] - barn["z"]) < 40]
    wood = T[np.hypot(T[:, 0] - barn["x"], T[:, 1] - barn["z"]) < 40]
    for m, lx, lz, turn, room, col, k in THINGS:
        x, z = barn["x"] + lx * c + lz * s, barn["z"] - lx * s + lz * c
        blocked = [p["m"] for p in near if math.hypot(p["x"] - x, p["z"] - z) < room + (7.5 if p["m"] == "ranch:House" else 1.6)]
        blocked += ["tree"] * int(len(wood) and np.hypot(wood[:, 0] - x, wood[:, 1] - z).min() < room + 0.8)
        blocked += ["road"] * int(np.hypot(roads[:, 0] - x, roads[:, 1] - z).min() < room + 2.4)
        blocked += ["person"] * int(np.hypot(stands[:, 0] - x, stands[:, 1] - z).min() < room + 1.2)
        r = (barn["r"] + turn) % 360
        q = math.radians(r)
        hs = [ground(x + d * math.cos(q), z - d * math.sin(q)) for d in (-room * 0.6, 0, room * 0.6)]
        if max(hs) - min(hs) > 0.35:
            blocked.append("slope")
        if blocked:
            left.append((m, round(barn["x"]), blocked[0]))
            continue
        new.append({"m": m, "x": round(x, 2), "y": round(min(hs) - 0.01, 2), "z": round(z, 2), "r": round(r, 1), "s": [k] * 3, "col": col, "c": MARK})
    i, j = int((barn["z"] + 4500) / D), int((barn["x"] + 4500) / D)
    I, J = np.mgrid[i - 11:i + 12, j - 11:j + 12]
    dx, dz = -4500 + (J + 0.5) * D - barn["x"], -4500 + (I + 0.5) * D - barn["z"]
    lx, lz = dx * c - dz * s, dx * s + dz * c
    jag = rng.uniform(-1.3, 1.3, lx.shape)
    side = np.clip((14.5 + jag - lx) / 3.5, 0, 1) * np.clip((lx - 3.5) / 1.5, 0, 1) * np.clip((9.0 + jag - lz) / 4, 0, 1) * np.clip((lz + 10.5 + jag) / 3.5, 0, 1)
    door = np.clip((11.5 + jag - np.hypot(lx - 2.5, (lz - 11.5) * 1.1)) / 4.5, 0, 1) * (lz > 7)
    want = np.maximum(side, door) * rng.uniform(0.55, 0.8, lx.shape)
    part = splat[i - 11:i + 12, j - 11:j + 12]
    cur = part.astype(float)
    lawn = cur[..., GRASS] + cur[..., MEADOW]
    add = np.minimum(lawn, np.maximum(want * 255 - cur[..., PATH], 0))
    on = add > 10
    f = np.where(lawn > 0, 1 - add / np.maximum(lawn, 1), 1)
    cur[..., GRASS] *= f
    cur[..., MEADOW] *= f
    before = part.astype(int).sum(-1)
    cur = np.round(cur)
    cur[..., PATH] = 0
    cur[..., PATH] = np.clip(before - cur.sum(-1), 0, 255)
    part[on] = cur.astype(np.uint8)[on]
props += new
json.dump(data, open(at("props.json"), "w", encoding="utf-8"))
open(at("splat.bin"), "wb").write(zlib.compress(splat.tobytes(), 9))
print("barn yards: %d things, left out: %s" % (len(new), left))
