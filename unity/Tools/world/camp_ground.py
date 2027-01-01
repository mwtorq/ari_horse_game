"""Worn ground at the canyon camp (B1984, build 3743): the tents and the fire stood on clean slickrock with tufts of
green lawn between them. A camp wears its ground: trodden dirt now spreads raggedly from the fire past the tents and
the hitching rail, and the leftover grass paint within 35 m becomes red rock. Patches splat.bin; runs at the end of
make_world.py:
python3 -I camp_ground.py <Assets/World/Data>
It only raises dirt to the worn strength and clears green, so a second run changes nothing.
"""
import json, os, sys, zlib
import numpy as np
from PIL import Image

OUT = sys.argv[1]
GRASS, MEADOW, PATH, FIELD, SAND, RED, LAYERS = 0, 1, 2, 3, 5, 9, 10
data = json.load(open(os.path.join(OUT, "props.json"), encoding="utf-8"))
HALF = float(data.get("half", 4500))
raw = zlib.decompress(open(os.path.join(OUT, "splat.bin"), "rb").read())
S = int(round((len(raw) / LAYERS) ** 0.5))
splat = np.frombuffer(raw, np.uint8).reshape(S, S, LAYERS).copy()
D = 2 * HALF / S
g = np.random.default_rng(3745).random((S // 3 + 2, S // 3 + 2)).astype(np.float32)
noise = np.asarray(Image.fromarray(g).resize((S, S), Image.BICUBIC)).clip(0, 1)
tents = [(p["x"], p["z"]) for p in data["props"] if p["m"] == "CampTent"]
changed = 0
for p in data["props"]:
    if p["m"] != "Campfire" or sum(1 for t in tents if abs(t[0] - p["x"]) < 20 and abs(t[1] - p["z"]) < 20) < 2:
        continue
    x, z = p["x"], p["z"]
    ci, cj = int((z + HALF) / D), int((x + HALF) / D)
    # Only a camp in red rock country: a camp on grass keeps its grass. The trodden dirt of a camp yard does not
    # count as red country (the Line Camp's yard let it through, and its meadow would have turned to red rock).
    around = splat[ci - 15:ci + 16, cj - 15:cj + 16].astype(np.float64) / 255
    if float((around[..., RED] + around[..., SAND]).mean()) < 0.45:
        continue
    i0, i1, j0, j1 = ci - 18, ci + 19, cj - 18, cj + 19
    I, J = np.mgrid[i0:i1, j0:j1]
    X, Z = -HALF + (J + 0.5) * D, -HALF + (I + 0.5) * D
    d = np.hypot(X - x, (Z - (z + 3.0)) * 1.15)                                                # centered between fire and tents
    cur = splat[i0:i1, j0:j1].astype(np.float64) / 255
    green = cur[..., GRASS] + cur[..., MEADOW] + cur[..., FIELD]
    clear = (d < 35) & (green > 0.004)
    cur[..., RED] += np.where(clear, green, 0)
    for k in (GRASS, MEADOW, FIELD):
        cur[..., k] = np.where(clear, 0, cur[..., k])
    want = 0.62 * np.clip((1.0 - d / (13.0 * (0.65 + 0.7 * noise[i0:i1, j0:j1]))) * 3.0, 0, 1)
    add = np.clip(want - cur[..., PATH], 0, 1)
    rest = 1 - cur[..., PATH]
    kk = np.where(rest > 1e-6, (rest - add) / np.maximum(rest, 1e-6), 0)
    new = cur * kk[..., None]
    new[..., PATH] = cur[..., PATH] + add
    splat[i0:i1, j0:j1] = np.round(new / np.maximum(new.sum(-1, keepdims=True), 1e-6) * 255).astype(np.uint8)
    changed += int(((add > 0.02) | clear).sum())
if changed:
    open(os.path.join(OUT, "splat.bin"), "wb").write(zlib.compress(np.ascontiguousarray(splat).tobytes(), 9))
print("camp ground: %d cells worn or cleared" % changed)
