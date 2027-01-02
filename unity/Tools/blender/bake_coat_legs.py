"""Where each texel of the PaintHorse coat layout sits on the horse's lower legs, for coat_socks.py (B1984).
Writes Tools/blender/data/paint_coat_legs.npz, 2048 by 2048: leg (0 none, 1 to 4), high (millimeters over the
ground in the rest pose), and turn (the way round the leg, 0 to 255). From unity/:
python3 Tools/blender/bake_coat_legs.py Assets/Ranch/Art/Models/PaintHorse.fbx"""
import os, sys
import bpy
import numpy as np
from scipy import ndimage as nd

N, TOP = 2048, 0.80
bpy.ops.wm.read_factory_settings(use_empty=True); bpy.ops.import_scene.fbx(filepath=sys.argv[-1])
coat = next(o for o in bpy.context.scene.objects if o.type == "MESH" and any(s.material and "coat" in s.material.name.lower() for s in o.material_slots))
me = coat.data; me.calc_loop_triangles(); W = coat.matrix_world
V = np.array([tuple(W @ v.co) for v in me.vertices]); V[:, 2] -= V[:, 2].min()
uv = np.zeros(len(me.loops) * 2); me.uv_layers[0].data.foreach_get("uv", uv); uv = uv.reshape(-1, 2)
BOX = ((0, 0, 360, 208), (348, 10, 712, 222), (862, 400, 1024, 713), (862, 711, 1024, 1024))      # one piece of the picture per leg
leg = np.zeros((N, N), np.uint8); high = np.zeros((N, N), np.float32); turn = np.zeros((N, N, 2), np.float32)
tri = []
for t in me.loop_triangles:
    T = uv[list(t.loops)] * N; T[:, 1] = N - T[:, 1]; c = T.mean(0) / N * 1024
    g = next((k + 1 for k, (x0, y0, x1, y1) in enumerate(BOX) if x0 < c[0] < x1 and y0 < c[1] < y1 and V[list(t.vertices)][:, 2].max() < TOP * 1.3), 0)
    if g: tri.append((g, list(t.vertices), T))
def biggest(g):                                                          # the leg itself, not the small pieces laid beside it
    mine = [x for x in tri if x[0] == g]; up = {}
    def f(k):
        while up.setdefault(k, k) != k: up[k] = up[up[k]]; k = up[k]
        return k
    keys = [[tuple(np.round(c, 1)) for c in x[2]] for x in mine]
    for k in keys: up[f(k[1])] = f(k[0]); up[f(k[2])] = f(k[0])
    at = [f(k[0]) for k in keys]; best = max(set(at), key=at.count); return [x for x, k in zip(mine, at) if k == best]
tri = [x for g in range(1, 5) for x in biggest(g)]
low = np.array([V[i] for g, v, _ in tri for i in v]); lw = np.array([g for g, v, _ in tri for i in v]); steps = np.linspace(0, TOP, 33); axis = {}
for g in range(1, 5):
    q = low[lw == g]; c = []
    for z in steps:
        b = q[np.argsort(np.abs(q[:, 2] - z))[:max(12, int((np.abs(q[:, 2] - z) < .05).sum()))]]; c.append((b.min(0) + b.max(0))[:2] / 2)
    axis[g] = nd.gaussian_filter1d(np.array(c), 1, axis=0, mode="nearest")
for g, v_, T in tri:
    p = V[v_]
    x0, y0 = np.floor(T.min(0)).astype(int) - 1; x1, y1 = np.ceil(T.max(0)).astype(int) + 1
    if x1 - x0 > N / 3: continue
    xx, yy = np.meshgrid(np.arange(max(x0, 0), min(x1, N)), np.arange(max(y0, 0), min(y1, N)))
    a, b, c = T; d = (b[1] - c[1]) * (a[0] - c[0]) + (c[0] - b[0]) * (a[1] - c[1])
    if abs(d) < 1e-9 or xx.size == 0: continue
    u = ((b[1] - c[1]) * (xx + .5 - c[0]) + (c[0] - b[0]) * (yy + .5 - c[1])) / d; v = ((c[1] - a[1]) * (xx + .5 - c[0]) + (a[0] - c[0]) * (yy + .5 - c[1])) / d; w = 1 - u - v
    ok = (u > -1e-6) & (v > -1e-6) & (w > -1e-6); P = u[..., None] * p[0] + v[..., None] * p[1] + w[..., None] * p[2]
    X, Y, P = xx[ok], yy[ok], P[ok]
    cx = np.interp(P[:, 2], steps, axis[g][:, 0]); cy = np.interp(P[:, 2], steps, axis[g][:, 1])
    leg[Y, X] = g; high[Y, X] = P[:, 2]; turn[Y, X] = np.stack([P[:, 0] - cx, P[:, 1] - cy], -1)
# A little past the edge of each piece too, so no old color shows at the joins.
far, i = nd.distance_transform_edt(leg == 0, return_indices=True); near = far < 9
leg = np.where(near, leg[i[0], i[1]], 0); high = high[i[0], i[1]]; turn = turn[i[0], i[1]]
ang = (np.arctan2(turn[..., 1], turn[..., 0]) / (2 * np.pi) % 1 * 65535).astype(np.uint16)
np.savez_compressed(os.path.join(os.path.dirname(os.path.abspath(__file__)), "data", "paint_coat_legs.npz"), leg=leg, high=np.where(leg > 0, high * 1000 + .5, 0).astype(np.uint16), turn=np.where(leg > 0, ang >> 8, 0).astype(np.uint8))
print([(g, float(low[lw == g][:, 2].min()), float(low[lw == g][:, 2].max())) for g in range(1, 5)], [(g, int((leg == g).sum())) for g in range(1, 5)])
