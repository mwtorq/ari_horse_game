"""Grassy banks along the brooks (B1984, realism to 85%: a brook read as "an even, straight channel with hard sandy
edges"). make_world.py paints beach sand in one even band along every stream; on a brook a few meters wide that
band shows as two pale strips beside the water. This pass leaves the sand under the water and lets meadow grow
down to the waterline, with a few bare patches left, so the banks are green and uneven. The wide river keeps
its sand bars.

Patches splat.bin only; sets the same weights each run, so a rerun changes nothing:
    python3 -I Tools/world/brook_banks.py Assets/World/Data
"""
import json, os, sys, zlib
import numpy as np

OUT = sys.argv[1]
LAYERS, MEADOW, PATH, BEACH = 10, 1, 2, 6
REACH = 3.0                       # meters past the strip's edge that the pass looks at
N, FLOOR, HSCALE = 3841, -60.0, 700.0
data = json.load(open(os.path.join(OUT, "props.json"), encoding="utf-8"))
HALF = float(data.get("half", 4500))
sp = os.path.join(OUT, "splat.bin")
raw = zlib.decompress(open(sp, "rb").read())
S = int(round((len(raw) / LAYERS) ** 0.5))
splat = np.frombuffer(raw, np.uint8).reshape(S, S, LAYERS).copy()
D = 2 * HALF / S
hq = np.cumsum(np.frombuffer(zlib.decompress(open(os.path.join(OUT, "height.bin"), "rb").read()), "<u2").reshape(N, N).astype(np.int64), axis=1) & 0xFFFF
DH = 2 * HALF / (N - 1)


def ground(x, z):
    """Ground height at world points (arrays), nearest height sample."""
    i = np.clip(np.rint((z + HALF) / DH).astype(np.int64), 0, N - 1)
    j = np.clip(np.rint((x + HALF) / DH).astype(np.int64), 0, N - 1)
    return hq[i, j] / 65535.0 * HSCALE + FLOOR


def patchy(i, j):
    """0..1, the same for a cell every run: soft blobs a few cells across."""
    x, z = j * 0.37, i * 0.37
    return 0.5 + 0.25 * np.sin(x * 1.3 + np.sin(z * 0.9) * 1.7) + 0.25 * np.sin(z * 1.1 + np.sin(x * 0.7) * 1.3 + 2.0)


dist = np.full((S, S), 99.0, np.float32)          # meters from each cell to the nearest brook's middle line
surf = np.zeros((S, S), np.float32)               # and that brook's water level there
for rv in data.get("rivers", []):
    f = np.array(rv["flat"], np.float64).reshape(-1, 4)
    if len(f) <= 60 or f[0][1] - f[-1][1] <= 0.5 or float(np.median(f[:, 3])) > 9.0:
        continue                                   # still water, or the wide river with its sand bars
    for a, b in zip(f, f[1:]):
        for t in np.linspace(0.0, 1.0, max(2, int(np.hypot(b[0] - a[0], b[2] - a[2]) / (D * 0.5)) + 1)):
            p = a + (b - a) * t
            r = p[3] + REACH
            i0, i1 = int((p[2] - r + HALF) / D), int((p[2] + r + HALF) / D) + 1
            j0, j1 = int((p[0] - r + HALF) / D), int((p[0] + r + HALF) / D) + 1
            if i0 < 0 or j0 < 0 or i1 >= S or j1 >= S:
                continue
            zz, xx = np.mgrid[i0:i1, j0:j1]
            d = np.hypot((xx + 0.5) * D - HALF - p[0], (zz + 0.5) * D - HALF - p[2]).astype(np.float32)
            near = d < dist[i0:i1, j0:j1]
            dist[i0:i1, j0:j1][near] = d[near]
            surf[i0:i1, j0:j1][near] = p[1]
ii, jj = np.nonzero(dist < 30.0)
dry = ground((jj + 0.5) * D - HALF, (ii + 0.5) * D - HALF) - surf[ii, jj]          # meters above the water
# a road or a ford's approach is all path with no beach in it: left as it is
road = (splat[ii, jj, PATH] >= 200) & (splat[ii, jj, BEACH] < 20)
keep = (dry > 0.04) & ~road
ii, jj, dry = ii[keep], jj[keep], dry[keep]
n = patchy(ii, jj)
# a bare patch here and there, and a thin wet rim right at the water
cap = np.where(n > 0.8, 110, 14 + 50 * np.clip(1.0 - dry / 0.25, 0, 1)).astype(np.int32)
moved = 0
for layer in (PATH, BEACH):
    w = splat[ii, jj, layer].astype(np.int32)
    move = np.maximum(w - cap, 0)
    splat[ii, jj, layer] = (w - move).astype(np.uint8)
    splat[ii, jj, MEADOW] = np.minimum(splat[ii, jj, MEADOW].astype(np.int32) + move, 255).astype(np.uint8)
    moved += int((move > 0).sum())
if moved:
    open(sp, "wb").write(zlib.compress(np.ascontiguousarray(splat).tobytes(), 9))
print("brook banks: %d weights turned from bare ground to meadow, on %d dry cells beside the brooks" % (moved, len(ii)))
