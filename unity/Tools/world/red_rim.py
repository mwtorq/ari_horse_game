"""The red country's rim (B1984): its ground ended along one smooth line against the dry prairie, drawn as with a brush from the air and
as round pink and green blobs from the ground, while the desert's and the snow's edges are long since broken. The red soil now thins
out over about 200 m: patches and grit of it in the grass outside, tongues of dry grass inside, none of it on steep rock, roads,
yards or under a juniper (which the game tells by the red under it). Done once (flag "redrim"): python3 -I red_rim.py <Assets/World/Data>"""
import json, os, sys, zlib
import numpy as np
from scipy import ndimage

at = lambda name: os.path.join(sys.argv[1], name)
data = json.load(open(at("props.json"), encoding="utf-8"))
if data.get("redrim"):
    print("red rim: already broken")
    sys.exit()
N, D = 3840, 9000.0 / 3840
S = np.frombuffer(zlib.decompress(open(at("splat.bin"), "rb").read()), np.uint8).reshape(N, N, 10).copy()
h = (np.cumsum(np.frombuffer(zlib.decompress(open(at("height.bin"), "rb").read()), "<u2").reshape(3841, 3841).astype(np.int64), axis=1) & 0xFFFF) / 65535.0 * 700.0 - 60.0
gz, gx = np.gradient(h[:N, :N].astype(np.float32), D)
steep = np.hypot(gx, gz)
T = np.frombuffer(zlib.decompress(open(at("trees.bin"), "rb").read()), "<f4").reshape(-1, 5)
F = S.astype(np.float32)
GRASS, MEADOW, PATH, FIELD, FOREST, SAND, BEACH, ROCK, SNOW, RED = range(10)
body = ndimage.gaussian_filter(F[..., RED], 2.5) > 105
body = ndimage.binary_closing(body, iterations=10)                              # the pale washes inside belong to it
body = ndimage.binary_opening(body, iterations=5)
lab, n = ndimage.label(body)
size = np.bincount(lab.ravel())
body = np.isin(lab, [k for k in range(1, n + 1) if size[k] > 6000])
d = (ndimage.distance_transform_edt(body) - ndimage.distance_transform_edt(~body)) * D           # m, + inside
band = np.abs(d) < 190
rng = np.random.default_rng(77)


def waves(m):
    step = m / D
    k = int(N / step) + 4
    return ndimage.zoom(rng.normal(0, 1, (k, k)).astype(np.float32), N / (k - 3) , order=3)[:N, :N]


n_ = 0.62 * waves(95) + 0.50 * waves(38) + 0.36 * waves(15) + 0.26 * waves(6.5) + 0.16 * rng.normal(0, 1, (N, N)).astype(np.float32)
red = np.clip((d / 62.0 + n_) * 1.25 + 0.5, 0, 1)
red = np.where(d > 0, np.maximum(red, np.clip((d - 95) / 70, 0, 1)), red * np.clip((190 + d) / 70, 0, 1))
fixed = (F[..., PATH] > 150) | (F[..., ROCK] > 90) | (F[..., SNOW] > 20) | (F[..., FIELD] > 170) | (F[..., BEACH] > 60)
fixed |= steep > 0.42
for p in data["props"]:                                                         # yards, camps, signs, cliffs keep their ground
    i, j = int((p["z"] + 4500) / D), int((p["x"] + 4500) / D)
    if 0 <= i < N and 0 <= j < N and p["m"] not in ("CanyonGrass", "Yucca", "DuneGrass", "RedSlab", "RedBoulders", "FieldTuft"):
        r = 3 if p["m"] == "CanyonWall" else 5
        fixed[max(0, i - r):i + r + 1, max(0, j - r):j + r + 1] = True
ti, tj = ((T[:, 1] + 4500) / D).astype(int).clip(0, N - 1), ((T[:, 0] + 4500) / D).astype(int).clip(0, N - 1)
jun = (T[:, 2] >= 5) & (T[:, 2] <= 6) & (T[:, 3] < 0.4) & (F[ti, tj, SAND] + F[ti, tj, RED] > 140)
for di in (-1, 0, 1):
    for dj in (-1, 0, 1):
        fixed[(ti[jun] + di).clip(0, N - 1), (tj[jun] + dj).clip(0, N - 1)] = True
keep = ndimage.gaussian_filter(fixed.astype(np.float32), 1.6)                # fades in beside what stays
w = np.clip(1 - keep * 2.2, 0, 1) * band * (~fixed)
# What lies under the red where it thins: the ground of the land outside, blurred in from there.
out = (~body) & (F[..., RED] < 30) & ~fixed
near = np.stack([ndimage.gaussian_filter(F[..., c] * out, 30) for c in range(10)], -1)
mass = near.sum(2, keepdims=True)
dry = np.zeros(10, np.float32)
dry[[MEADOW, PATH, GRASS]] = (105, 120, 30)
near = np.where(mass > 4, near / np.maximum(mass, 1e-3) * 255, dry)
near = near * 0.6 + dry * 0.4                                                   # thin dry grass by the red, not lawn
own = body & ~fixed & (F[..., RED] > 60)                                        # and the soil inside, as it is there: red earth and sand mixed
red_soil = np.stack([ndimage.gaussian_filter(F[..., c] * own, 24) if c in (SAND, RED) else np.zeros((N, N), np.float32) for c in range(10)], -1)
mass = red_soil.sum(2, keepdims=True)
mix = np.zeros(10, np.float32)
mix[[SAND, RED]] = (70, 185)
red_soil = np.where(mass > 4, red_soil / np.maximum(mass, 1e-3) * 255, mix)
r_ = red[..., None]
want = np.where((d > 0)[..., None], F * r_ + near * (1 - r_), F * (1 - r_) + red_soil * r_)
new = F + (want - F) * w[..., None]
new = new / new.sum(2, keepdims=True) * 255
q = np.floor(new).astype(np.int32)
short = 255 - q.sum(2)
top = new.argmax(2)
np.put_along_axis(q, top[..., None], np.take_along_axis(q, top[..., None], 2) + short[..., None], 2)
ch = w > 0
S[ch] = q[ch].clip(0, 255).astype(np.uint8)
data["redrim"] = 1
open(at("splat.bin"), "wb").write(zlib.compress(S.tobytes(), 9))
json.dump(data, open(at("props.json"), "w", encoding="utf-8"))
print("red rim: %d cells, body %.2f sq km" % (ch.sum(), body.sum() * D * D / 1e6))
