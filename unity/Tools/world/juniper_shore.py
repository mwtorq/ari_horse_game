"""The shore of Juniper Pond (B1984): desert sand ran bare into the water. Where there is water in dry country the ground greens along
it: a damp rim, sedge and grass that thin out within ten meters, bunch grass past that, and a few willows on the far bank.
Done once (marker -28 in "c"): python3 -I juniper_shore.py <Assets/World/Data>"""
import json, math, os, sys, zlib
import numpy as np

at = lambda name: os.path.join(sys.argv[1], name)
data = json.load(open(at("props.json"), encoding="utf-8"))
props = data["props"]
if any(p.get("c") == -28 for p in props):
    print("juniper shore: already there")
    sys.exit()
H = (np.cumsum(np.frombuffer(zlib.decompress(open(at("height.bin"), "rb").read()), "<u2").reshape(3841, 3841).astype(np.int64), axis=1) & 0xFFFF) / 65535.0 * 700.0 - 60.0
splat = np.frombuffer(zlib.decompress(open(at("splat.bin"), "rb").read()), np.uint8).reshape(3840, 3840, 10).copy()
D, GRASS, MEADOW, PATH, FIELD, SAND, RED = 9000.0 / 3840, 0, 1, 2, 3, 5, 9
POND, EYE, LOOK = (-485.0, -2648.0), (-505.0, -2676.0), (-484.0, -2648.0)
strip = next(np.array(r["flat"]).reshape(-1, 4) for r in data["rivers"] if len(r["flat"]) < 280 and np.hypot(np.array(r["flat"][0::4]).mean() - POND[0], np.array(r["flat"][2::4]).mean() - POND[1]) < 12)
level = float(strip[:, 1].mean())


def ground(x, z):
    fx, fz = (x + 4500) / D, (z + 4500) / D
    i, j = int(fz), int(fx)
    u, v = fx - j, fz - i
    return float((H[i, j] * (1 - u) + H[i, j + 1] * u) * (1 - v) + (H[i + 1, j] * (1 - u) + H[i + 1, j + 1] * u) * v)


i, j = int((POND[1] + 4500) / D), int((POND[0] + 4500) / D)
k = 28
I, J = np.mgrid[i - k:i + k + 1, j - k:j + k + 1]
up = (H[I, J] + H[I + 1, J] + H[I, J + 1] + H[I + 1, J + 1]) / 4 - level                  # how high the ground stands over the water
x, z = -4500 + (J + 0.5) * D, -4500 + (I + 0.5) * D
wet = (up < 0.02) & (np.hypot(x - POND[0], z - POND[1]) < 48)
wx, wz = x[wet], z[wet]
far = np.sqrt(((x[..., None] - wx) ** 2 + (z[..., None] - wz) ** 2).min(-1))          # meters to the water
rng = np.random.default_rng(1984)
noise = rng.uniform(0, 1, x.shape)
green = np.clip((9.5 + 7.0 * (noise - 0.5) - far) / 7.5, 0, 0.8) * (up > -0.6)
part = splat[i - k:i + k + 1, j - k:j + k + 1]
total = part.astype(int).sum(-1)
cur = part.astype(float)
bare = cur[..., SAND] + cur[..., RED]
cur[..., SAND] *= 1 - green
cur[..., RED] *= 1 - green
damp = np.clip((4.0 - far) / 3.0, 0, 1) * 0.55
take = bare * green
cur[..., PATH] += take * damp
cur[..., MEADOW] += take * (1 - damp) * 0.35
cur[..., FIELD] += take * (1 - damp) * 0.65
cur = np.round(cur)
cur[..., FIELD] = 0
cur[..., FIELD] = np.clip(total - cur.sum(-1), 0, 255)
on = (take > 6)
part[on] = cur.astype(np.uint8)[on]
new = []
for _ in range(2600):
    a, b = rng.uniform(-50, 50), rng.uniform(-50, 50)
    px, pz = POND[0] + a, POND[1] + b
    f = float(np.sqrt((wx - px) ** 2 + (wz - pz) ** 2).min()) - D / 2
    h = ground(px, pz) - level
    if f < 0.2 or h < 0.03 or f > 16 or rng.uniform() > math.exp(-f / 3.2) or math.hypot(px - EYE[0], pz - EYE[1]) < 6:
        continue
    if any(math.hypot(px - p["x"], pz - p["z"]) < 0.9 for p in new) or len(new) > 150:
        continue
    low = min(ground(px + u, pz + v) for u in (-0.2, 0.2) for v in (-0.2, 0.2))
    m, size = ("DuneGrass", rng.uniform(0.9, 1.5)) if f < 5 and rng.uniform() < 0.7 else ("CanyonGrass", rng.uniform(0.6, 1.0))
    new.append({"m": m, "x": round(px, 2), "y": round(low - 0.03, 3), "z": round(pz, 2), "r": round(float(rng.uniform(0, 360)), 1), "s": [round(float(size), 2)] * 3, "col": 0, "c": -28})
way = math.atan2(LOOK[1] - EYE[1], LOOK[0] - EYE[0])
for turn, size in ((-0.42, 1.0), (-0.30, 0.8), (0.34, 1.1), (0.9, 0.9), (2.2, 1.0)):                # willows, just past the water on that bearing
    for step in np.arange(8, 60, 0.5):
        px, pz = POND[0] + step * math.cos(way + turn), POND[1] + step * math.sin(way + turn)
        if ground(px, pz) - level > 0.35:
            low = min(ground(px + u, pz + v) for u in (-0.5, 0.5) for v in (-0.5, 0.5))
            new.append({"m": "BankWillow", "x": round(px, 2), "y": round(low - 0.05, 3), "z": round(pz, 2), "r": round(float(rng.uniform(0, 360)), 1), "s": [size] * 3, "col": 0, "c": -28})
            break
props += new
json.dump(data, open(at("props.json"), "w", encoding="utf-8"))
open(at("splat.bin"), "wb").write(zlib.compress(splat.tobytes(), 9))
print("juniper shore: %d plants, %d cells of ground" % (len(new), on.sum()))
