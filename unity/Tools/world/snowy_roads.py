"""Packed snow on the snow country's roads and streets (B1984: a bare tan road with soft edges ran through deep snow, as if it
were heated). Snow lies thin over the dirt, thicker toward the verges, and worn through in patches. Changes splat.bin and sets
"snowyroads" in props.json, which a second run finds: python3 -I snowy_roads.py <Assets/World/Data>
"""
import json, os, sys, zlib
import numpy as np
from scipy.ndimage import uniform_filter, gaussian_filter

path, spath = os.path.join(sys.argv[1], "props.json"), os.path.join(sys.argv[1], "splat.bin")
data = json.load(open(path, encoding="utf-8"))
if data.get("snowyroads"):
    print("snowy roads: already there")
    sys.exit()
S = np.frombuffer(zlib.decompress(open(spath, "rb").read()), np.uint8).reshape(3840, 3840, 10).copy()
PATH, SNOW = 2, 8
deep = uniform_filter((S[..., SNOW] > 130).astype(np.float32), 17)              # how much of the 40 m around is snow
I, J = np.nonzero((S[..., PATH] > 24) & (deep > 0.42))
rng = np.random.default_rng(2450)
noise = gaussian_filter(rng.standard_normal((3840, 3840)).astype(np.float32), 1.3)
noise /= noise.std()
broad = gaussian_filter(rng.standard_normal((3840, 3840)).astype(np.float32), 5)
broad /= broad.std()
part = S[I, J].astype(np.int32)
worn = part[:, PATH] / 255.0                                                     # the middle of the road is the most worn
share = np.clip(0.50 - 0.16 * worn + 0.13 * noise[I, J] + 0.10 * broad[I, J], 0.14, 0.78) * np.clip((deep[I, J] - 0.42) / 0.2, 0, 1)
move = (part[:, PATH] * share).astype(np.int32)
part[:, PATH] -= move
part[:, SNOW] += move
S[I, J] = np.clip(part, 0, 255).astype(np.uint8)
open(spath, "wb").write(zlib.compress(S.tobytes(), 9))
data["snowyroads"] = 1
json.dump(data, open(path, "w", encoding="utf-8"))
print("snowy roads: %d cells of road under thin snow" % len(I))
