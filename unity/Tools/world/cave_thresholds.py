"""The ground in front of and inside the mouths of the country's caves (B1984, build 3765: lawn grass grew across the
doorway and on under the rock, so a cave looked like a shed on a meadow). A worn floor of dirt and gravel runs from the
path through the mouth to where the cave's own floor begins, ragged at its edges, and the turf within a few steps of the
rock thins out. In the desert hills the mouth is the model in pale stone. Changes splat.bin and props.json; safe to run twice.
Runs near the end of make_world.py, before lane_edges.py:
python3 -I cave_thresholds.py <Assets/World/Data>
"""
import json, math, os, sys, zlib
import numpy as np

OUT = sys.argv[1]
at = lambda name: os.path.join(OUT, name)
text = open(at("props.json"), encoding="utf-8").read()
data = json.loads(text)
S = np.frombuffer(zlib.decompress(open(at("splat.bin"), "rb").read()), np.uint8).reshape(3840, 3840, 10).copy()
D = 2.34375
PATH, ROCK = 2, 7
GREEN = (0, 1, 3, 4)
done = swapped = 0
for n, p in enumerate(q for q in data["props"] if q["m"].startswith("CaveMouth")):
    if p["y"] < 0:                                                    # the one on the sea bed
        continue
    if abs(p["x"] + 2882.8) < 5 and abs(p["z"] + 2950.8) < 5 and p["m"] == "CaveMouthOpen":
        p["m"], swapped = "CaveMouthOpenPale", swapped + 1             # Canyon Cave
    r = math.radians(p["r"])
    fx, fz = math.sin(r), math.cos(r)                                 # the way the mouth looks
    j0, i0 = int((p["x"] + 4500) / D) - 9, int((p["z"] + 4500) / D) - 9
    jj, ii = np.meshgrid(np.arange(j0, j0 + 19), np.arange(i0, i0 + 19))
    dx, dz = (jj + 0.5) * D - 4500 - p["x"], (ii + 0.5) * D - 4500 - p["z"]
    out, side = dx * fx + dz * fz, np.abs(dx * fz - dz * fx)
    rag = np.random.default_rng(3765 + n).random(out.shape)
    way = np.clip((4.6 - side) / 2.2, 0, 1) * np.clip((9.0 - out) / 3.0, 0, 1) * np.clip((out + 15) / 2.0, 0, 1)
    foot = np.clip((14.0 - side) / 4.0, 0, 1) * np.clip((4.5 - out) / 3.0, 0, 1) * np.clip((out + 4) / 2.0, 0, 1) * (0.35 + 0.5 * rag)
    w = S[i0:i0 + 19, j0:j0 + 19].astype(np.int64)
    dirt = w[..., PATH] + w[..., ROCK] + w[..., 5] + w[..., 9]
    want = np.rint(255 * np.maximum(way * (0.86 + 0.14 * rag), foot)).astype(np.int64)
    soft_ = w[..., GREEN].sum(-1) + w[..., 8]
    add = np.minimum(np.maximum(want - dirt, 0), soft_)
    add[add < 5] = 0
    left = soft_ - add
    for k in GREEN + (8,):
        w[..., k] = np.where(add > 0, np.rint(w[..., k] * left / np.maximum(soft_, 1)), w[..., k])
    rest = 255 - w.sum(-1)
    gravel = np.where(add > 0, np.rint(rest * np.where(way > foot, 0.30, 0.62)), 0).astype(np.int64)
    w[..., ROCK] += gravel
    w[..., PATH] += np.where(add > 0, rest - gravel, 0)
    S[i0:i0 + 19, j0:j0 + 19] = w.clip(0, 255).astype(np.uint8)
    done += int((add > 0).sum())
if done:
    open(at("splat.bin"), "wb").write(zlib.compress(S.tobytes(), 9))
if swapped:
    open(at("props.json"), "w", encoding="utf-8").write(json.dumps(data))
print("cave thresholds: %d cells to dirt and gravel, %d mouths of pale stone" % (done, swapped))
