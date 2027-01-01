"""The oasis's ground (B1984, build 3738): the green around the pond was one even lawn with a ruled edge on the sand.
Now a dark, damp bank lies at the water, lush grass behind it, and the green thins out into the sand in ragged
tongues, as it does where water seeps into a desert. Patches splat.bin; runs at the end of make_world.py:
python3 -I oasis_ground.py <Assets/World/Data>
It sets the ground inside the oasis's reach from the pond's shape alone, so a second run changes nothing.
"""
import json, os, sys, zlib
import numpy as np
from PIL import Image

OUT = sys.argv[1]
GRASS, MEADOW, PATH, FOREST, SAND, LAYERS = 0, 1, 2, 4, 5, 10
OASIS, RX, RZ = (-3350.0, -3450.0), 26.0, 18.0                                               # make_world.py P["oasis"] and oasis_e
data = json.load(open(os.path.join(OUT, "props.json"), encoding="utf-8"))
HALF = float(data.get("half", 4500))
raw = zlib.decompress(open(os.path.join(OUT, "splat.bin"), "rb").read())
S = int(round((len(raw) / LAYERS) ** 0.5))
splat = np.frombuffer(raw, np.uint8).reshape(S, S, LAYERS).copy()
D = 2 * HALF / S
rng = np.random.default_rng(3742)
def field(step):
    g = rng.random((S // step + 2, S // step + 2)).astype(np.float32)
    return np.asarray(Image.fromarray(g).resize((S, S), Image.BICUBIC)).clip(0, 1)
wide, fine = field(6), field(2)                                                               # about 14 m and 5 m across
R = 95.0
i0, i1 = int((OASIS[1] - R + HALF) / D), int((OASIS[1] + R + HALF) / D) + 1
j0, j1 = int((OASIS[0] - R + HALF) / D), int((OASIS[0] + R + HALF) / D) + 1
I, J = np.mgrid[i0:i1, j0:j1]
X, Z = -HALF + (J + 0.5) * D, -HALF + (I + 0.5) * D
e = ((X - OASIS[0]) / RX) ** 2 + ((Z - OASIS[1]) / RZ) ** 2                                   # < 1 in the pond
out = np.sqrt(e) - 1.0                                                                        # 0 at the shore, 1 one pond-width out
w, f = wide[i0:i1, j0:j1], fine[i0:i1, j0:j1]
reach = 0.75 + 1.1 * w + 0.35 * f                                                             # how far the green gets, by place
green = np.clip((reach - out) / 0.45, 0, 1) * (out > 0)
damp = np.clip(1.0 - out / (0.16 + 0.12 * f), 0, 1) * (out > 0)                               # the wet bank
lush = np.clip((0.75 - out) / 0.5, 0, 1)                                                      # rich grass near the water, pale farther out
cur = splat[i0:i1, j0:j1].astype(np.float64) / 255
new = np.zeros_like(cur)
new[..., FOREST] = damp * 0.75
new[..., GRASS] = green * (1 - damp * 0.75) * (0.25 + 0.55 * lush)
new[..., MEADOW] = green * (1 - damp * 0.75) * (0.75 - 0.55 * lush)
new[..., SAND] = np.clip(1.0 - new.sum(-1), 0, 1)
zone = (out > 0) & (out < 2.6) & (cur[..., PATH] < 0.3)                                       # the pond's bed and the track keep theirs
tgt = np.round(new / np.maximum(new.sum(-1, keepdims=True), 1e-6) * 255).astype(np.uint8)
old = splat[i0:i1, j0:j1]
changed = int((np.abs(tgt.astype(int) - old.astype(int)).max(-1)[zone] > 2).sum())
if changed:
    old[zone] = tgt[zone]
    open(os.path.join(OUT, "splat.bin"), "wb").write(zlib.compress(np.ascontiguousarray(splat).tobytes(), 9))
print("oasis ground: %d cells painted" % changed)
