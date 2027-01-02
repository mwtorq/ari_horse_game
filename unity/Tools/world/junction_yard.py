"""The freight yard behind Juniper Junction's station (B1984): it was one flat sheet of cracked sand. A track worn by wagons comes in from
the street and runs along the platform, dry grass and weeds hold the ground beside it, and a loaded wagon, barrels, cordwood, a hitching
rail, a trough, bunch grass and two shade trees stand there. Done once (marker -27 in "c"):
python3 -I junction_yard.py <Assets/World/Data>"""
import json, math, os, sys, zlib
import numpy as np

at = lambda name: os.path.join(sys.argv[1], name)
data = json.load(open(at("props.json"), encoding="utf-8"))
props = data["props"]
if any(p.get("c") == -27 for p in props):
    print("junction yard: already there")
    sys.exit()
H = (np.cumsum(np.frombuffer(zlib.decompress(open(at("height.bin"), "rb").read()), "<u2").reshape(3841, 3841).astype(np.int64), axis=1) & 0xFFFF) / 65535.0 * 700.0 - 60.0
T = np.frombuffer(zlib.decompress(open(at("trees.bin"), "rb").read()), "<f4").reshape(-1, 5)
splat = np.frombuffer(zlib.decompress(open(at("splat.bin"), "rb").read()), np.uint8).reshape(3840, 3840, 10).copy()
D, MEADOW, PATH, FIELD, SAND, RED = 9000.0 / 3840, 1, 2, 3, 5, 9
WAY = [(352, -2370), (339, -2377), (334, -2386), (327, -2392.5), (316, -2391), (306, -2388.5), (297, -2384)]


def ground(x, z):
    fx, fz = (x + 4500) / D, (z + 4500) / D
    i, j = int(fz), int(fx)
    u, v = fx - j, fz - i
    return float((H[i, j] * (1 - u) + H[i, j + 1] * u) * (1 - v) + (H[i + 1, j] * (1 - u) + H[i + 1, j + 1] * u) * v)


# model, x, z, turn, half its room, collider, scale
for m, x, z, r, room, col, k in (("HayWagon", 315.5, -2389.6, 13, 1.6, 2, 1.0), ("OakBarrel", 308.6, -2386.9, 0, 0.3, 1, 1.0), ("OakBarrel", 309.5, -2387.2, 70, 0.3, 1, 1.0),
                                 ("OakBarrel", 309.0, -2387.9, 150, 0.3, 1, 0.94), ("XcCordwood", 326.5, -2390.4, 11, 1.2, 1, 1.0), ("HitchRail", 322.0, -2397.2, 8, 0.8, 1, 1.0),
                                 ("WaterTrough", 325.6, -2398.0, 12, 0.7, 1, 1.0), ("CanyonGrass", 311.8, -2386.8, 40, 0.3, 0, 0.9), ("CanyonGrass", 321.3, -2388.7, 200, 0.3, 0, 1.0),
                                 ("CanyonGrass", 323.4, -2389.1, 300, 0.3, 0, 0.75), ("YardShrubB", 335.9, -2396.6, 30, 0.4, 0, 1.0), ("CanyonGrass", 307.0, -2385.5, 120, 0.3, 0, 0.8), ("CanyonGrass", 304.2, -2393.6, 20, 0.3, 0, 0.7), ("Yucca", 330.6, -2397.6, 20, 0.3, 0, 0.9)):
    low = min(ground(x + a, z + b) for a in (-room, 0, room) for b in (-room, 0, room))
    props.append({"m": m, "x": x, "y": round(low - 0.01, 3), "z": z, "r": r, "s": [k] * 3, "col": col, "c": -27})
T = np.concatenate([T, np.array([(334.2, -2395.0, 1, 0.92, 75.0), (291.5, -2391.5, 0, 0.84, 210.0)], "<f4")])
rng = np.random.default_rng(2027)
i, j = int((-2388 + 4500) / D), int((318 + 4500) / D)
I, J = np.mgrid[i - 20:i + 21, j - 24:j + 25]
x, z = -4500 + (J + 0.5) * D, -4500 + (I + 0.5) * D
d = np.full(x.shape, 1e9)
for (ax, az), (bx, bz) in zip(WAY, WAY[1:]):
    t = np.clip(((x - ax) * (bx - ax) + (z - az) * (bz - az)) / ((bx - ax) ** 2 + (bz - az) ** 2), 0, 1)
    d = np.minimum(d, np.hypot(x - ax - t * (bx - ax), z - az - t * (bz - az)))
worn = np.clip((5.0 + rng.uniform(-0.8, 0.8, x.shape) - d) / 2.6, 0, 1)
coarse = rng.uniform(0, 1, (8, 9))                                               # broad patches, a few cells across
u, v = np.linspace(0, 7, x.shape[0]), np.linspace(0, 8, x.shape[1])
patch = np.stack([np.interp(v, range(9), row) for row in coarse])
patch = np.stack([np.interp(u, range(8), patch[:, c]) for c in range(patch.shape[1])], 1)
edge = np.clip((44 - np.hypot(x - 318, z + 2392)) / 14, 0, 1) * (z < -2377 + 0.19 * (318 - x))      # the track's side stays as it is
green = np.clip(patch * 1.5 - 0.2, 0.08, 0.85) * (1 - worn) * edge
worn = worn * edge * rng.uniform(0.65, 0.85, x.shape)
part = splat[i - 20:i + 21, j - 24:j + 25]
total = part.astype(int).sum(-1)
cur = part.astype(float)
bare = cur[..., SAND] + cur[..., RED]
cur[..., SAND] *= 1 - green
cur[..., RED] *= 1 - green
cur[..., MEADOW] += bare * green * 0.55
cur[..., FIELD] += bare * green * 0.45
cur *= (1 - worn)[..., None]
cur = np.round(cur)
cur[..., PATH] = 0
cur[..., PATH] = np.clip(total - cur.sum(-1), 0, 255)
on = (green + worn) > 0.04
part[on] = cur.astype(np.uint8)[on]
json.dump(data, open(at("props.json"), "w", encoding="utf-8"))
open(at("trees.bin"), "wb").write(zlib.compress(T.astype("<f4").tobytes(), 9))
open(at("splat.bin"), "wb").write(zlib.compress(splat.tobytes(), 9))
print("junction yard: 14 things, 2 trees, %d cells of ground" % on.sum())
