"""The verge between the city's outer street and the bluffs (B1984, build 3738): past the last lane the ground was one
bare, chalk-pale dirt band 20 to 60 m wide, all round the city. In every cell that holds only the outer half of an edge
street (CityRoadSide, CityRoadCorner) the bare dirt becomes rough grass with worn, patchy ground, so the city ends in a
mown verge and not a construction site. Roads that drive in across it keep their dirt.
Patches splat.bin; runs at the end of make_world.py:
python3 -I city_verge.py <Assets/World/Data>
Only cells that are still nearly all dirt are repainted, and none is left that way, so a second run changes nothing.
"""
import json, os, sys, zlib
import numpy as np
from PIL import Image

OUT = sys.argv[1]
GRASS, MEADOW, PATH, FIELD, LAYERS, CELL = 0, 1, 2, 3, 10, 74.0
data = json.load(open(os.path.join(OUT, "props.json"), encoding="utf-8"))
HALF = float(data.get("half", 4500))
raw = zlib.decompress(open(os.path.join(OUT, "splat.bin"), "rb").read())
S = int(round((len(raw) / LAYERS) ** 0.5))
splat = np.frombuffer(raw, np.uint8).reshape(S, S, LAYERS).copy()
D = 2 * HALF / S
g = np.random.default_rng(3740).random((S // 5 + 2, S // 5 + 2)).astype(np.float32)          # noise about 12 m across
noise = np.asarray(Image.fromarray(g).resize((S, S), Image.BICUBIC)).clip(0, 1)
segs = []
for rd in data.get("roads", []):
    f = rd.get("flat", []) if isinstance(rd, dict) else rd
    segs += list(zip(f[0::2], f[1::2], f[2::2], f[3::2]))
changed = cells = 0
for p in data["props"]:
    if p["m"] not in ("CityRoadSide", "CityRoadCorner"):
        continue
    cells += 1
    i0, i1 = max(0, int((p["z"] - CELL / 2 + HALF) / D)), min(S, int((p["z"] + CELL / 2 + HALF) / D) + 1)
    j0, j1 = max(0, int((p["x"] - CELL / 2 + HALF) / D)), min(S, int((p["x"] + CELL / 2 + HALF) / D) + 1)
    I, J = np.mgrid[i0:i1, j0:j1]
    X, Z = -HALF + (J + 0.5) * D, -HALF + (I + 0.5) * D
    cur = splat[i0:i1, j0:j1].astype(np.float64) / 255
    bare = cur[..., PATH] >= 0.75
    for ax, az, bx, bz in segs:                                                               # country roads keep their dirt
        if min(ax, bx) > p["x"] + CELL or max(ax, bx) < p["x"] - CELL or min(az, bz) > p["z"] + CELL or max(az, bz) < p["z"] - CELL:
            continue
        t = np.clip(((X - ax) * (bx - ax) + (Z - az) * (bz - az)) / max((bx - ax) ** 2 + (bz - az) ** 2, 1e-6), 0, 1)
        bare &= np.hypot(X - ax - t * (bx - ax), Z - az - t * (bz - az)) > 5.0
    n = noise[i0:i1, j0:j1]
    worn = 0.10 + 0.5 * np.clip(n * 2.6 - 1.55, 0, 1)                                         # trodden patches, never enough to count as bare again
    new = np.zeros(cur.shape)
    new[..., PATH] = worn
    new[..., GRASS] = (1 - worn) * 0.50
    new[..., MEADOW] = (1 - worn) * (0.20 + 0.25 * n)
    new[..., FIELD] = (1 - worn) * (0.30 - 0.25 * n)
    cur = np.where(bare[..., None], new, cur)
    splat[i0:i1, j0:j1] = np.round(cur / np.maximum(cur.sum(-1, keepdims=True), 1e-6) * 255).astype(np.uint8)
    changed += int(bare.sum())
if changed:
    open(os.path.join(OUT, "splat.bin"), "wb").write(zlib.compress(np.ascontiguousarray(splat).tobytes(), 9))
print("city verge: %d cells painted in %d edge cells" % (changed, cells))
