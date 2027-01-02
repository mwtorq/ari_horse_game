"""Tawny grass around every snowfield (B1984). snow_line.py did this for the big one; the smaller ones and the snow on the mountains
still lay straight on bright summer lawn (the south edge of the map). Within some 80 m of lying snow the lawn goes over to the same
winter-flat grass, in patches, green again where it ends. Roads, yards, rock and sand keep their paint. Done once ("coldrim" in
props.json), after snow_patches.py and before lane_edges.py: python3 -I cold_rim.py <Assets/World/Data>"""
import json, os, sys, zlib
import numpy as np
from scipy import ndimage as ni

at = lambda name: os.path.join(sys.argv[1], name)
data = json.load(open(at("props.json"), encoding="utf-8"))
if data.get("coldrim"):
    print("cold rim: already there")
    sys.exit()
N, D = 3840, 9000.0 / 3840
GRASS, MEADOW, PATH, FIELD, FOREST, SNOW = 0, 1, 2, 3, 4, 8
splat = np.frombuffer(zlib.decompress(open(at("splat.bin"), "rb").read()), np.uint8).reshape(N, N, 10).copy()
rng = np.random.default_rng(1990)


def noise(size):
    k = int(N * D / size) + 3
    f = ni.zoom(rng.uniform(0, 1, (k, k)).astype(np.float32), (N + 2) / (k - 1), order=3)[:N, :N]
    return np.clip(f, 0, 1)


far = ni.distance_transform_edt(splat[..., SNOW] < 100).astype(np.float32) * D
w = np.clip(1.2 - far / 75 + (noise(38) - 0.5) * 1.1 + (noise(13) - 0.5) * 0.4, 0, 1) * np.clip((120 - far) / 40, 0, 1)
w *= np.clip((splat[..., GRASS].astype(np.float32) - 60) / 60, 0, 1)            # only lawn that is still green
w = ni.gaussian_filter(w, 0.8)
on = (w > 0.05) & (splat[..., GRASS] > 20)
c = splat[on].astype(np.float32)
total = splat[on].astype(int).sum(-1)
turf = c[:, GRASS] + c[:, MEADOW]
k = w[on] * 0.92
c[:, GRASS] *= 1 - k
c[:, MEADOW] *= 1 - k
for layer, share in ((MEADOW, 0.30), (PATH, 0.34), (FOREST, 0.15), (FIELD, 0.21)):
    c[:, layer] += turf * k * share
c = np.round(c)
c[:, MEADOW] = np.clip(c[:, MEADOW] + total - c.sum(-1), 0, 255)
assert abs(c.sum(-1) - total).max() < 1 and c.max() < 256
splat[on] = c.astype(np.uint8)
data["coldrim"] = 1
json.dump(data, open(at("props.json"), "w", encoding="utf-8"))
open(at("splat.bin"), "wb").write(zlib.compress(splat.tobytes(), 9))
print("cold rim: %d cells" % on.sum())
