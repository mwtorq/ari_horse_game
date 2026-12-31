"""Bare ground under walk-in cabins (B1984): terrain grass grew up through the Mountain Hut's plank floor where the
slope under it comes close to the boards. This paints packed earth under each cabin and a worn apron fading out
3 m round it, so no grass grows there. Patches splat.bin; runs at the end of make_world.py and paints the same
thing each time:
python3 -I floor_ground.py <Assets/World/Data>
"""
import json, math, os, sys, zlib
import numpy as np

OUT = sys.argv[1]
PATH, LAYERS = 2, 10
CABINS = {"MountainHut": (9.4, 8.4)}          # model: footprint with its porch, along its own x and z, in meters
FADE = 3.0
data = json.load(open(os.path.join(OUT, "props.json"), encoding="utf-8"))
HALF = float(data.get("half", 4500))
raw = zlib.decompress(open(os.path.join(OUT, "splat.bin"), "rb").read())
S = int(round((len(raw) / LAYERS) ** 0.5))
splat = np.frombuffer(raw, np.uint8).reshape(S, S, LAYERS).copy()
D = 2 * HALF / S
changed = 0
for p in data["props"]:
    if p["m"] not in CABINS:
        continue
    w, d = CABINS[p["m"]]
    reach = math.hypot(w, d) / 2 + FADE + D
    i0, i1 = int((p["z"] - reach + HALF) / D), int((p["z"] + reach + HALF) / D) + 1
    j0, j1 = int((p["x"] - reach + HALF) / D), int((p["x"] + reach + HALF) / D) + 1
    I, J = np.mgrid[i0:i1, j0:j1]
    X, Z = -HALF + (J + 0.5) * D - p["x"], -HALF + (I + 0.5) * D - p["z"]
    a = math.radians(p["r"])
    lx, lz = X * math.cos(a) - Z * math.sin(a), X * math.sin(a) + Z * math.cos(a)      # into the cabin's own frame
    out = np.hypot(np.maximum(np.abs(lx) - w / 2, 0), np.maximum(np.abs(lz) - d / 2, 0))
    want = np.where(out <= 0, 1.0, 0.75 * np.clip(1 - out / FADE, 0, 1))
    cur = splat[i0:i1, j0:j1].astype(np.float64) / 255
    add = np.clip(want - cur[..., PATH], 0, 1)                                          # only ever more earth: a second run changes nothing
    rest = 1 - cur[..., PATH]
    k = np.where(rest > 1e-6, (rest - add) / np.maximum(rest, 1e-6), 0)
    new = cur * k[..., None]
    new[..., PATH] = cur[..., PATH] + add
    splat[i0:i1, j0:j1] = np.round(new / np.maximum(new.sum(-1, keepdims=True), 1e-6) * 255).astype(np.uint8)
    changed += int((add > 0.02).sum())
if changed:
    open(os.path.join(OUT, "splat.bin"), "wb").write(zlib.compress(np.ascontiguousarray(splat).tobytes(), 9))
print("floor ground: %d cells painted" % changed)
