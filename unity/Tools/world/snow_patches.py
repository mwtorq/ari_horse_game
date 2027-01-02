"""Old snow lying in drifts past the snow line (B1984: below the Winter Village one plain green tongue, 200 m long, lay in deep snow
with an edge like a cut). Within 130 m of the snow, patches lie on the grass: many and big near it, few and small farther out.
Roads, paths and fields stay as they are. Flag "snowpatches" in props.json: python3 -I snow_patches.py <Assets/World/Data>"""
import json, os, sys, zlib
import numpy as np
from scipy import ndimage as ni

at = lambda n: os.path.join(sys.argv[1], n)
data = json.load(open(at("props.json"), encoding="utf-8"))
if data.get("snowpatches"):
    print("snow patches: already there")
    sys.exit()
S = np.frombuffer(zlib.decompress(open(at("splat.bin"), "rb").read()), np.uint8).reshape(3840, 3840, 10).copy()
GRASS, MEADOW, PATH, FIELD, FOREST, SAND, BEACH, ROCK, SNOW, RED = range(10)
snow = S[..., SNOW] > 150
big = ni.binary_opening(snow, iterations=6)                                       # the real snow fields, not single drifts
out = ni.distance_transform_edt(~big) * 2.34375
rng = np.random.default_rng(3774)


def noise(cell):
    n = int(3840 / cell) + 3
    a = ni.zoom(rng.normal(size=(n, n)).astype(np.float32), cell, order=3)[:3840, :3840]
    return a / a.std()


hill = noise(26) * 0.55 + noise(9) * 0.75 + noise(4) * 0.38
hill /= hill.std()
need = 0.05 + 2.1 * (out / 130.0) ** 0.8
road = np.zeros((3840, 3840), bool)                                                # the belt's tawny turf has some path in it, so roads come from their lines
for key in ("roads", "lanes"):
    for r in data.get(key) or []:
        f = np.array(r["flat"], float).reshape(-1, 2)
        for a, b in zip(f[:-1], f[1:]):
            t = np.linspace(0, 1, max(2, int(np.hypot(*(b - a)) / 2)))[:, None]
            q = ((a + (b - a) * t + 4500) / 2.34375).astype(int).clip(0, 3839)
            road[q[:, 1], q[:, 0]] = True
road = ni.distance_transform_edt(~road) * 2.34375 < 8
free = ~road & (S[..., PATH] < 130) & (S[..., [FIELD, SAND, BEACH, ROCK, RED]].max(-1) < 60) & (out > 0) & (out < 130)
part = np.clip((hill - need) / 0.28, 0, 1)
part = np.where(free, part, 0) * np.clip(1 - ni.uniform_filter((~free & (out > 0) & (out < 130)).astype(np.float32), 5) * 2, 0, 1)
part = part[..., None]
T = S.astype(np.float32)
white = np.zeros(10, np.float32)
white[SNOW] = 255
T = T * (1 - part) + white * part
new = np.clip(np.round(T), 0, 255).astype(np.uint8)
over = new.sum(-1, dtype=np.int32) > 255
new[over, GRASS] -= np.minimum(new[over, GRASS], (new[over].sum(-1, dtype=np.int32) - 255).astype(np.uint8))
new = np.where(part > 0, new, S)
changed = int((new != S).any(-1).sum())
open(at("splat.bin"), "wb").write(zlib.compress(new.tobytes(), 9))
data["snowpatches"] = 1
json.dump(data, open(at("props.json"), "w", encoding="utf-8"))
print("snow patches: %d cells" % changed)
