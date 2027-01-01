"""Red rock ground under the red rock places (B1984, build 3738): the rock spires, the Stone Arch and the waterfall's
outcrop stood as orange stone on pale khaki sand, like models set down on a floor. Bare red slickrock now spreads out
from the foot of each in a ragged apron, and more thinly across the whole Hoodoo Garden, so the stone grows out of
ground of its own kind. Patches splat.bin; runs at the end of make_world.py:
python3 -I red_aprons.py <Assets/World/Data>
It only ever adds red rock up to the apron's strength (never on a road), so a second run changes nothing.
"""
import json, math, os, sys, zlib
import numpy as np
from PIL import Image

OUT = sys.argv[1]
PATH, RED, LAYERS = 2, 9, 10
data = json.load(open(os.path.join(OUT, "props.json"), encoding="utf-8"))
HALF = float(data.get("half", 4500))
raw = zlib.decompress(open(os.path.join(OUT, "splat.bin"), "rb").read())
S = int(round((len(raw) / LAYERS) ** 0.5))
splat = np.frombuffer(raw, np.uint8).reshape(S, S, LAYERS).copy()
D = 2 * HALF / S
g = np.random.default_rng(3739).random((S // 4 + 2, S // 4 + 2)).astype(np.float32)          # noise about 9 m across
noise = np.asarray(Image.fromarray(g).resize((S, S), Image.BICUBIC)).clip(0, 1)
# (model, apron radius in m, strength at the foot)
APRONS = {"Hoodoo": (13.0, 0.85), "RockArch": (34.0, 0.85), "Waterfall": (52.0, 0.8)}
spots = [(p["x"], p["z"], *APRONS[p["m"]]) for p in data["props"] if p["m"] in APRONS]
hoodoos = [(p["x"], p["z"]) for p in data["props"] if p["m"] == "Hoodoo"]
if hoodoos:                                                                                   # the garden as a whole, thinly
    spots.append((sum(x for x, _ in hoodoos) / len(hoodoos), sum(z for _, z in hoodoos) / len(hoodoos), 95.0, 0.5))
changed = 0
for x, z, rad, strength in spots:
    i0, i1 = max(0, int((z - rad * 1.6 + HALF) / D)), min(S, int((z + rad * 1.6 + HALF) / D) + 1)
    j0, j1 = max(0, int((x - rad * 1.6 + HALF) / D)), min(S, int((x + rad * 1.6 + HALF) / D) + 1)
    I, J = np.mgrid[i0:i1, j0:j1]
    X, Z = -HALF + (J + 0.5) * D, -HALF + (I + 0.5) * D
    reach = rad * (0.7 + 0.7 * noise[i0:i1, j0:j1])                                           # a ragged, wandering edge
    want = strength * np.clip((1.0 - np.hypot(X - x, Z - z) / reach) * 2.5, 0, 1)
    cur = splat[i0:i1, j0:j1].astype(np.float64) / 255
    want = np.where(cur[..., PATH] > 0.3, 0, want)                                            # roads keep their dirt
    add = np.clip(want - cur[..., RED], 0, 1)
    rest = 1 - cur[..., RED]
    k = np.where(rest > 1e-6, (rest - add) / np.maximum(rest, 1e-6), 0)
    new = cur * k[..., None]
    new[..., RED] = cur[..., RED] + add
    splat[i0:i1, j0:j1] = np.round(new / np.maximum(new.sum(-1, keepdims=True), 1e-6) * 255).astype(np.uint8)
    changed += int((add > 0.02).sum())
if changed:
    open(os.path.join(OUT, "splat.bin"), "wb").write(zlib.compress(np.ascontiguousarray(splat).tobytes(), 9))
print("red aprons: %d cells painted around %d places" % (changed, len(spots)))
