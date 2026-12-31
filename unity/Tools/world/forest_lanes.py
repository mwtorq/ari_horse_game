"""Full-strength dirt on the roads and lanes that run through thick forest (B1978).

Under the trees the road's dirt was blended two-thirds into the dark forest floor, so the
lane through the Dark Forest could not be made out.  Where a road has thick forest around
it, its full width becomes dirt with pale sand mixed in.  Runs at the end of make_world.py and changes
nothing the second time: python3 -I forest_lanes.py <Assets/World/Data>
"""
import json, os, sys, zlib
import numpy as np
from scipy import ndimage
from scipy.spatial import cKDTree

OUT = sys.argv[1]
PATH, SAND, LAYERS = 2, 5, 10
MIX = (165, 90)                              # dirt with pale sand in it, so it shows under dark trees
data = json.load(open(os.path.join(OUT, "props.json"), encoding="utf-8"))
HALF = float(data.get("half", 4500))
raw = zlib.decompress(open(os.path.join(OUT, "splat.bin"), "rb").read())
S = int(round((len(raw) / LAYERS) ** 0.5))
splat = np.frombuffer(raw, np.uint8).reshape(S, S, LAYERS).copy()
trees = np.frombuffer(zlib.decompress(open(os.path.join(OUT, "trees.bin"), "rb").read()), "<f4").reshape(-1, 5)
near = cKDTree(trees[:, :2])
D = 2 * HALF / S

core = np.zeros((S, S), bool)                 # road middles that have thick forest around them
for r in data["roads"]:
    f = r["flat"]
    pts = [(f[i], f[i + 1]) for i in range(0, len(f), 2)]
    for a, b in zip(pts, pts[1:]):
        n = max(1, int(np.hypot(b[0] - a[0], b[1] - a[1]) / (D * 0.5)))
        t = np.linspace(0, 1, n + 1)
        p = np.stack([a[0] + (b[0] - a[0]) * t, a[1] + (b[1] - a[1]) * t], 1)
        thick = np.array([len(q) for q in near.query_ball_point(p, 40.0)]) > 40
        thick = ndimage.binary_closing(np.pad(thick, 40), iterations=40)[40:-40]          # no gaps along the road
        i = ((p[:, 1] + HALF) / D).astype(int).clip(0, S - 1)
        j = ((p[:, 0] + HALF) / D).astype(int).clip(0, S - 1)
        core[i[thick], j[thick]] = True
band = ndimage.binary_dilation(core, iterations=2)                 # 5 cells: the road's full width
todo = band & ~((splat[..., PATH] == MIX[0]) & (splat[..., SAND] == MIX[1]))
if not todo.any():
    raise SystemExit("forest lanes: already painted")
splat[todo] = 0
splat[todo, PATH] = MIX[0]
splat[todo, SAND] = MIX[1]
open(os.path.join(OUT, "splat.bin"), "wb").write(zlib.compress(np.ascontiguousarray(splat).tobytes(), 9))
print("forest lanes: %.0f m2 of road under thick forest painted pale dirt" % (todo.sum() * D * D))
