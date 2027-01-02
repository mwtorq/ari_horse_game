"""The snow's edges (B1984) were soft round blobs, like white spray paint. Every edge between snow and bare ground is frayed the way
patch_edges.py frays the sand: taken from a few meters off, this way and that, with old drifts left in the lee and wind-blown
gaps. Roads, yards, water, steep rock stay. Done once (flag "snowedges"): python3 -I snow_edges.py <Assets/World/Data>"""
import json, os, sys, zlib
import numpy as np
from scipy import ndimage

at = lambda name: os.path.join(sys.argv[1], name)
data = json.load(open(at("props.json"), encoding="utf-8"))
if data.get("snowedges") == 2:
    print("snow edges: already frayed")
    sys.exit()
frayed = data.get("snowedges") == 1                        # frayed before the line was smoothed: only smooth it
N, D = 3840, 9000.0 / 3840
S = np.frombuffer(zlib.decompress(open(at("splat.bin"), "rb").read()), np.uint8).reshape(N, N, 10).copy()
GRASS, MEADOW, PATH, FIELD, FOREST, SAND, BEACH, ROCK, SNOW, RED = range(10)
snow = S[..., SNOW].astype(np.float32) / 255
edge = ndimage.maximum_filter(snow, 11) - ndimage.minimum_filter(snow, 11) > 0.4
fixed = (S[..., PATH] > 120) | (S[..., FIELD] > 170) | (S[..., BEACH] > 60)
for key, step in (("roads", 2), ("lanes", 2), ("rivers", 4)):
    for rd in data.get(key) or []:
        f = rd["flat"]
        pts = [(f[k], f[k + step // 2], (f[k + 3] + 9) if step == 4 else 8) for k in range(0, len(f) - step + 1, step)]
        for (a, b, r), (c, d, _) in zip(pts, pts[1:]):
            n = int(np.hypot(c - a, d - b) / 3) + 1
            for q in range(n + 1):
                i, j, e = int((b + (d - b) * q / n + 4500) / D), int((a + (c - a) * q / n + 4500) / D), int(r / D)
                if 0 <= i < N and 0 <= j < N:
                    fixed[max(0, i - e):i + e + 1, max(0, j - e):j + e + 1] = True
for p in data["props"]:
    i, j = int((p["z"] + 4500) / D), int((p["x"] + 4500) / D)
    if 0 <= i < N and 0 <= j < N:
        fixed[max(0, i - 4):i + 5, max(0, j - 4):j + 5] = True
w = np.clip(1 - ndimage.gaussian_filter(fixed.astype(np.float32), 2.0) * 2.5, 0, 1)
w *= np.clip(ndimage.gaussian_filter(edge.astype(np.float32), 3) * 2, 0, 1) * ~fixed
rng = np.random.default_rng(80)


def waves(m, along=1.0):
    ky, kx = m / D, m * along / D
    c = rng.normal(0, 1, (int(N / ky) + 5, int(N / kx) + 5)).astype(np.float32)
    return ndimage.zoom(c, (ky, kx), order=3)[:N, :N]


if not frayed:
    I, J = np.nonzero(w > 0.02)
    W = w[I, J]
    U = ((11 * waves(34, 1.6) + 8 * waves(13, 1.6) + 5 * waves(5.5)) / D)[I, J] * W           # the wind blows along x: streaks, not rings
    V = ((16 * waves(34) + 10 * waves(13) + 5 * waves(5.5)) / D)[I, J] * W
    new = np.stack([ndimage.map_coordinates(S[..., c].astype(np.float32), [I + U, J + V], order=1, mode="nearest") for c in range(10)], 1)
    s_ = new[:, SNOW] / 255                                                                     # and a crisper line: snow lies or it doesn't
    hard = np.clip((s_ - 0.5) * 2.0 + 0.5, 0, 1)
    rest = new.copy()
    rest[:, SNOW] = 0
    mass = rest.sum(1, keepdims=True)
    rest = np.where(mass > 6, rest / np.maximum(mass, 1) * 255, np.eye(10, dtype=np.float32)[MEADOW] * 255)
    new = rest * (1 - hard[:, None])
    new[:, SNOW] = 255 * hard
    bad = (new[:, PATH] > 150) | (new[:, FIELD] > 170)
    new[bad] = S[I[bad], J[bad]]
    q = np.floor(new / new.sum(1, keepdims=True) * 255).astype(np.int32)
    t = q.argmax(1)
    q[np.arange(len(q)), t] += 255 - q.sum(1)
    S[I, J] = q.clip(0, 255).astype(np.uint8)
# One cell is 2.3 m, and a line that turns on and off from one to the next showed as stair steps from a few meters away:
# each cell of it now holds the share of snow that the line around it gives.
line = S[..., SNOW].astype(np.float32)
soft = ndimage.gaussian_filter(line, 0.55)
turn = (ndimage.maximum_filter(line, 3) - ndimage.minimum_filter(line, 3) > 60) & ~fixed
I, J = np.nonzero(turn)
cell = S[I, J].astype(np.float32)
cell[:, SNOW] = 0
mass = cell.sum(1, keepdims=True)
around = np.stack([ndimage.gaussian_filter(np.where(line < 128, S[..., c], 0).astype(np.float32), 1.5)[I, J] for c in range(10)], 1)
around[:, [PATH, FIELD, SNOW]] = 0
around[:, MEADOW] += 0.01
cell = np.where(mass > 40, cell / np.maximum(mass, 1), around / around.sum(1, keepdims=True))      # the ground under it, or beside it
part = soft[I, J][:, None]
cell *= 255 - part
cell[:, SNOW] = part[:, 0]
q = np.floor(cell / cell.sum(1, keepdims=True) * 255).astype(np.int32)
q[np.arange(len(q)), q.argmax(1)] += 255 - q.sum(1)
S[I, J] = q.clip(0, 255).astype(np.uint8)
data["snowedges"] = 2
open(at("splat.bin"), "wb").write(zlib.compress(S.tobytes(), 9))
json.dump(data, open(at("props.json"), "w", encoding="utf-8"))
print("snow edges: %d cells" % len(I))
