"""Grass that follows the lie of the land (B1984): dry and lush grass were painted by chance alone, so a hill was one plain green from foot to
top and its shape was lost in any light. Now the tops, the spurs and the slopes toward the sun carry dry straw-colored grass, and the
hollows and the shaded slopes, where rain gathers, the long dark green of the meadows. Only lawn and meadow are exchanged; fields, woods, roads, towns, the city and the ranch stay as they are.
Done once (flag "hillgrass" in props.json): python3 -I hill_grass.py <Assets/World/Data>"""
import json, os, sys, zlib
import numpy as np
from scipy import ndimage

at = lambda name: os.path.join(sys.argv[1], name)
data = json.load(open(at("props.json"), encoding="utf-8"))
if data.get("hillgrass"):
    print("hill grass: already there")
    sys.exit()
world = json.load(open(at("world.json"), encoding="utf-8"))
N, D = 3840, 9000.0 / 3840
S = np.frombuffer(zlib.decompress(open(at("splat.bin"), "rb").read()), np.uint8).reshape(N, N, 10).copy()
h = ((np.cumsum(np.frombuffer(zlib.decompress(open(at("height.bin"), "rb").read()), "<u2").reshape(N + 1, N + 1).astype(np.int64), axis=1) & 0xFFFF) / 65535.0 * 700.0 - 60.0)[:N, :N].astype(np.float32)
rng = np.random.default_rng(1987)


def lump(size):
    a = ndimage.gaussian_filter(rng.random((N, N)).astype(np.float32), size)
    return (a - a.mean()) / a.std()


ax = (np.arange(N) + 0.5) * D - 4500.0
X, Z = ax[None, :], ax[:, None]
keep = (np.abs(X) < 330) & (np.abs(Z) < 330) | (X > 2500) & (Z > 2720) | (X > 3150) & (X < 3700) & (Z > 40) & (Z < 590)      # ranch, city, vineyard
for q in world["placeList"]:
    if "town" in str(q) or "village" in str(q):
        keep |= np.hypot(X - q["x"], Z - q["z"]) < 130
orchard = next(q for q in data["mapPlaces"] if q["name"] == "Eastfield Orchard")
keep |= np.hypot(X - orchard["x"], Z - orchard["z"]) < 260
wild = np.clip(1 - 1.6 * ndimage.gaussian_filter(keep.astype(np.float32), 13), 0, 1)
smooth = ndimage.gaussian_filter(h, 2.5)
spur, hill = smooth - ndimage.gaussian_filter(h, 9), smooth - ndimage.gaussian_filter(h, 28)       # meters above the land 20 m and 65 m around
gz, gx = np.gradient(ndimage.gaussian_filter(h, 5), D)
sunny = gz * 0.8 + gx * 0.35                                                     # the land rises to the north and east: it faces the sun
k = np.clip(spur / 0.9, -1, 1) * 0.5 + np.clip(hill / 3.2, -1, 1) * 0.55 + np.clip(sunny / 0.25, -1, 1) * 0.35
relief = np.clip(np.hypot(gx, gz) / 0.05, 0, 1)                                     # level ground keeps its own patches
k = np.clip(k + 0.22 * lump(4) * np.abs(k) + 0.10 * lump(1.6), -1, 1) * np.maximum(relief, 0.25) * wild
w = S.astype(np.float32)
both = w[..., 0] + w[..., 1]
open_ = np.clip(1 - (w[..., 2] + w[..., 3]) / 90.0, 0, 1) * (both > 60)
share = w[..., 1] / np.maximum(both, 1)
# dry straw on the tops (the field layer, where bunch grass grows), the longer, darker meadow in the hollows, lawn between them
straw = np.clip((k - 0.12) / 0.88, 0, 1) ** 0.8 * (0.58 + 0.10 * lump(1.3)).clip(0.25, 0.76) * open_ * both
lush = np.clip(share + np.where(k < 0, -0.75 * k, -0.6 * k * share) * open_, 0, 1)
step = 6                                                                        # in even steps: the file packs better
f = np.rint(straw / step) * step
m = np.minimum(np.rint(lush * (both - f) / step) * step, both - f)
on = (np.abs(m - w[..., 1]) > 5) | (f > 5)
w[..., 3][on] += f[on]
w[..., 1][on] = m[on]
w[..., 0][on] = (both - f - m)[on]
S = np.clip(w, 0, 255).astype(np.uint8)
data["hillgrass"] = 1
open(at("splat.bin"), "wb").write(zlib.compress(S.tobytes(), 9))
json.dump(data, open(at("props.json"), "w", encoding="utf-8"))
print("hill grass: %.1f sq km follow the land, %.1f drier, %.1f greener" % (on.mean() * 81, (on & (k > 0)).mean() * 81, (on & (k < 0)).mean() * 81))
