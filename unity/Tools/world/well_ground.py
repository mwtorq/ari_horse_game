"""The old well's ground (B1984, build 3743): a desert well stood on a thick round lawn. Now trodden dirt lies at the
well, and only thin patches of dry grass hold on around it, thinning raggedly into the sand. Patches splat.bin; runs
at the end of make_world.py:
python3 -I well_ground.py <Assets/World/Data>
It only caps the green and raises dirt to the worn strength, so a second run changes nothing.
"""
import json, os, sys, zlib
import numpy as np
from PIL import Image

OUT = sys.argv[1]
GRASS, MEADOW, PATH, FIELD, SAND, LAYERS = 0, 1, 2, 3, 5, 10
data = json.load(open(os.path.join(OUT, "props.json"), encoding="utf-8"))
HALF = float(data.get("half", 4500))
raw = zlib.decompress(open(os.path.join(OUT, "splat.bin"), "rb").read())
S = int(round((len(raw) / LAYERS) ** 0.5))
splat = np.frombuffer(raw, np.uint8).reshape(S, S, LAYERS).copy()
D = 2 * HALF / S
rng = np.random.default_rng(3746)
def field(step):
    g = rng.random((S // step + 2, S // step + 2)).astype(np.float32)
    return np.asarray(Image.fromarray(g).resize((S, S), Image.BICUBIC)).clip(0, 1)
wide, fine = field(5), field(2)
changed = 0
for p in data["props"]:
    if p["m"] != "StoneWell":
        continue
    if -2556 < p["x"] < -1954 and -322 < p["z"] < 829:          # the sea shore's own ground (seabed_life.py sets it on every run)
        continue
    ci, cj = int((p["z"] + HALF) / D), int((p["x"] + HALF) / D)
    i0, i1, j0, j1 = ci - 22, ci + 23, cj - 22, cj + 23
    I, J = np.mgrid[i0:i1, j0:j1]
    X, Z = -HALF + (J + 0.5) * D, -HALF + (I + 0.5) * D
    d = np.hypot(X - p["x"], Z - p["z"])
    w, f = wide[i0:i1, j0:j1], fine[i0:i1, j0:j1]
    cur = splat[i0:i1, j0:j1].astype(np.float64) / 255
    # the green may be no thicker than a cap: thin dry patches at the well, the land's own cover from 16 m out
    cap = np.clip(0.45 * np.clip(f * 2.6 - 0.8, 0, 1) + np.clip((d - 7.0 - 5.0 * w) / 6.0, 0, 1), 0, 1)
    green = cur[..., GRASS] + cur[..., MEADOW] + cur[..., FIELD]
    k = np.where(green > cap, cap / np.maximum(green, 1e-6), 1.0)
    cut = green * (1 - k)
    for q in (GRASS, MEADOW, FIELD):
        cur[..., q] *= k
    cur[..., SAND] += cut
    want = 0.6 * np.clip((1.0 - d / (4.5 + 3.0 * f)) * 2.5, 0, 1)                              # trodden dirt at the well
    add = np.clip(want - cur[..., PATH], 0, 1)
    rest = 1 - cur[..., PATH]
    kk = np.where(rest > 1e-6, (rest - add) / np.maximum(rest, 1e-6), 0)
    new = cur * kk[..., None]
    new[..., PATH] = cur[..., PATH] + add
    splat[i0:i1, j0:j1] = np.round(new / np.maximum(new.sum(-1, keepdims=True), 1e-6) * 255).astype(np.uint8)
    changed += int(((add > 0.02) | (cut > 0.02)).sum())
if changed:
    open(os.path.join(OUT, "splat.bin"), "wb").write(zlib.compress(np.ascontiguousarray(splat).tobytes(), 9))
print("well ground: %d cells painted" % changed)
