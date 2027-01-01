"""Trampled ground at the County Fair (B1984): the stalls stood in one even, mown lawn, as if nobody had ever walked
there. This wears an uneven aisle into the grass along the front of every row of fair stalls (four or more in a line),
thickest where the crowd walks and joined to the lane that brings them in.
Patches splat.bin; runs at the end of make_world.py and paints the same thing each time:
python3 -I fair_ground.py <Assets/World/Data>
"""
import json, os, sys, zlib
import numpy as np

OUT = sys.argv[1]
LAYERS, GRASS, MEADOW, PATH = 10, 0, 1, 2
props = json.load(open(os.path.join(OUT, "props.json"), encoding="utf-8"))
HALF = float(props.get("half", 4500))
raw = zlib.decompress(open(os.path.join(OUT, "splat.bin"), "rb").read())
S = int(round((len(raw) / LAYERS) ** 0.5))
splat = np.frombuffer(raw, np.uint8).reshape(S, S, LAYERS).copy()
D = 2 * HALF / S
tents = np.array([(p["x"], p["z"]) for p in props["props"] if p["m"] == "FairTent"])
ends = [(f[i], f[i + 1]) for rd in props.get("roads", []) for f in [rd.get("flat", [])] for i in (0, len(f) - 2) if len(f) >= 4]
changed, done = 0, set()
for k in range(len(tents)):
    if k in done:
        continue
    row = [j for j in range(len(tents)) if np.hypot(*(tents[j] - tents[k])) < 120]
    done.update(row)
    if len(row) < 4:
        continue
    pts = tents[row]
    c = pts.mean(0)
    u = np.linalg.svd(pts - c)[2][0]                             # along the row
    n = np.array([-u[1], u[0]])
    t = (pts - c) @ u
    lane = min(ends, key=lambda e: np.hypot(e[0] - c[0], e[1] - c[1]))
    if (np.array(lane) - c) @ n < 0:                             # the front faces the lane that brings people in
        n = -n
    lo, hi = t.min() - 10.0, t.max() + 10.0
    x0, x1 = c[0] + min(lo * u[0], hi * u[0]) - 40, c[0] + max(lo * u[0], hi * u[0]) + 40
    z0, z1 = c[1] + min(lo * u[1], hi * u[1]) - 40, c[1] + max(lo * u[1], hi * u[1]) + 40
    i0, i1, j0, j1 = int((z0 + HALF) / D), int((z1 + HALF) / D) + 1, int((x0 + HALF) / D), int((x1 + HALF) / D) + 1
    I, J = np.mgrid[i0:i1, j0:j1]
    X, Z = -HALF + (J + 0.5) * D, -HALF + (I + 0.5) * D
    a = (X - c[0]) * u[0] + (Z - c[1]) * u[1]
    b = (X - c[0]) * n[0] + (Z - c[1]) * n[1]
    rng = np.random.default_rng(1984 + k)
    g = rng.random((X.shape[0] // 3 + 3, X.shape[1] // 3 + 3))
    noise = np.kron(g, np.ones((3, 3)))[:X.shape[0], :X.shape[1]]
    for _ in range(6):
        noise = (noise + np.roll(noise, 1, 0) + np.roll(noise, -1, 0) + np.roll(noise, 1, 1) + np.roll(noise, -1, 1)) / 5
    noise = (noise - noise.min()) / (noise.max() - noise.min() + 1e-9)
    along = np.clip(1 - np.maximum(lo - a, a - hi) / 6.0, 0, 1)
    across = np.clip(1 - np.abs(b - 7.0) / (7.0 + 3.0 * noise), 0, 1)
    want = 0.62 * along * across * (0.55 + 0.6 * noise)
    la, lb = (lane[0] - c[0]) * u[0] + (lane[1] - c[1]) * u[1], (lane[0] - c[0]) * n[0] + (lane[1] - c[1]) * n[1]
    s_ = np.clip(((a - la) * (0 - la) + (b - lb) * (6.5 - lb)) / max((0 - la) ** 2 + (6.5 - lb) ** 2, 1e-6), 0, 1)
    dist = np.hypot(a - la - s_ * (0 - la), b - lb - s_ * (6.5 - lb))
    want = np.maximum(want, 0.5 * np.clip(1 - dist / (3.0 + 2.0 * noise), 0, 1))    # worn in from the end of the lane
    want = np.minimum(want, 0.62)                                # never bare: grass still grows in worn ground
    cur = splat[i0:i1, j0:j1].astype(np.float64) / 255
    add = np.minimum(np.clip(want - cur[..., PATH], 0, 1), cur[..., GRASS] + cur[..., MEADOW])
    green = cur[..., GRASS] + cur[..., MEADOW]
    kk = np.where(green > 1e-6, (green - add) / np.maximum(green, 1e-6), 1)
    cur[..., GRASS] *= kk
    cur[..., MEADOW] *= kk
    cur[..., PATH] += add
    changed += int((add > 0.02).sum())
    splat[i0:i1, j0:j1] = np.round(cur / np.maximum(cur.sum(-1, keepdims=True), 1e-6) * 255).astype(np.uint8)
if changed:
    open(os.path.join(OUT, "splat.bin"), "wb").write(zlib.compress(np.ascontiguousarray(splat).tobytes(), 9))
print("fair ground: %d cells painted" % changed)
