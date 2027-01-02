"""The Oasis (B1984): a bright lawn ran from the pool straight to the sand, like a golf green. Lush grass now keeps to the water's edge,
then dry grass and bare trodden earth under the palms, and the sand comes in through it in tongues. Done once (flag "oasisdry"):
python3 -I oasis_dry.py <Assets/World/Data>"""
import json, os, sys, zlib
import numpy as np
from scipy import ndimage

at = lambda name: os.path.join(sys.argv[1], name)
data = json.load(open(at("props.json"), encoding="utf-8"))
if data.get("oasisdry"):
    print("oasis dry: already dry")
    sys.exit()
N, D = 3840, 9000.0 / 3840
S = np.frombuffer(zlib.decompress(open(at("splat.bin"), "rb").read()), np.uint8).reshape(N, N, 10).copy()
X, Z, R = -3350.0, -3450.0, 110.0
i0, j0, k = int((Z - R + 4500) / D), int((X - R + 4500) / D), int(2 * R / D)
F = S[i0:i0 + k, j0:j0 + k].astype(np.float32)
zz, xx = np.mgrid[:k, :k]
xx, zz = -4500 + (j0 + xx + 0.5) * D, -4500 + (i0 + zz + 0.5) * D
off = np.full((k, k), 999.0)                                                     # how far from the water
for rv in data["rivers"]:
    f = rv["flat"] if isinstance(rv, dict) else rv
    for q in range(0, len(f) - 3, 4):
        if abs(f[q] - X) < 90 and abs(f[q + 2] - Z) < 90:
            off = np.minimum(off, np.hypot(xx - f[q], zz - f[q + 2]) - f[q + 3])
rng = np.random.default_rng(79)
wave = lambda m: ndimage.zoom(rng.normal(0, 1, (int(k * D / m) + 4,) * 2), m / D, order=3)[:k, :k]
n = 0.6 * wave(18) + 0.45 * wave(7) + 0.2 * rng.normal(0, 1, (k, k))
green = np.clip(1.1 - (off - 1 + 3.2 * n) / 6.5, 0.05, 1)
green_now = F[..., 0] + F[..., 1] + F[..., 4]
m = green_now > 60
lush, rest = green_now * green, green_now * (1 - green)
sand = np.clip((off - 12 + 8 * n) / 16, 0, 0.9)
F[..., 0] = np.where(m, lush * 0.7, F[..., 0])
F[..., 4] = np.where(m, 0, F[..., 4])
F[..., 1] = np.where(m, lush * 0.3 + rest * (1 - sand) * 0.5, F[..., 1])
F[..., 2] = np.where(m, F[..., 2] + rest * (1 - sand) * 0.5, F[..., 2])
F[..., 5] = np.where(m, F[..., 5] + rest * sand, F[..., 5])
q = np.floor(F / F.sum(2, keepdims=True) * 255).astype(int)
t = q.argmax(2)[..., None]
np.put_along_axis(q, t, np.take_along_axis(q, t, 2) + (255 - q.sum(2))[..., None], 2)
S[i0:i0 + k, j0:j0 + k][m] = q[m].astype(np.uint8)
data["oasisdry"] = 1
open(at("splat.bin"), "wb").write(zlib.compress(S.tobytes(), 9))
json.dump(data, open(at("props.json"), "w", encoding="utf-8"))
print("oasis dry: %d cells, water found: %s" % (m.sum(), off.min() < 0))
