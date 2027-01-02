"""Fits the two belly straps of the Paint model's own Western saddle to the coat (B1984, build 3765: the front one sank
into the coat behind the elbow). Each strap point takes the skin weights of the coat right under it, and a rest place from
which it lies on the coat in the Idle clip. Writes Assets/Ranch/Data/western_straps.json, which Breeds/Editor/BreedSetup.cs
lays over the imported mesh, so the FBX stays as it came.

    python3 Tools/blender/fit_western_straps.py Assets/Ranch/Art/Models/PaintHorse.fbx Assets/Ranch/Data/western_straps.json [check]

The stirrup flaps are in the file too: the woven blanket under the saddle cut through the back edge of the right one. They
keep their own weights, and lie over the blanket.

With "check" it also prints how deep the straps go into the coat over every clip, before and after."""
import bpy, sys, json, numpy as np
from mathutils import Vector
from mathutils.bvhtree import BVHTree

CLEAR = 0.008       # m the strap's lowest points lie over the coat
# One point of each loose part of the straps: the front strap with its buckles, and the rear strap.
FLAPS, OVER = [595, 656, 1041, 1124], 0.021     # the stirrup flaps, and how far their lowest points lie over the coat
PARTS = [6, 11, 956, 1468, 1487, 1559, 1569, 1781, 2752, 2272, 1499, 2130]

bpy.ops.wm.read_factory_settings(use_empty=True)
bpy.ops.import_scene.fbx(filepath=sys.argv[1]); sc = bpy.context.scene
arm = next(o for o in sc.objects if o.type == 'ARMATURE'); aw = arm.matrix_world
coat = max((o for o in sc.objects if o.type == 'MESH' and 'horse_coat' in o.data.materials[0].name), key=lambda o: len(o.data.vertices))
tack = max((o for o in sc.objects if o.type == 'MESH' and 'horse_tack' in o.data.materials[0].name), key=lambda o: len(o.data.vertices))
world = lambda o: np.array([[*(o.matrix_world @ v.co), 1] for v in o.data.vertices])
CH, TH = world(coat), world(tack)
coat.data.calc_loop_triangles(); TRI = [tuple(t.vertices) for t in coat.data.loop_triangles]
BN = sorted({g.name for o in (coat, tack) for g in o.vertex_groups}); BI = {b: i for i, b in enumerate(BN)}


def weights(o):
    W = np.zeros((len(o.data.vertices), len(BN)))
    for v in o.data.vertices:
        for g in v.groups: W[v.index, BI[o.vertex_groups[g.group].name]] = g.weight
    return W / np.maximum(W.sum(1, keepdims=True), 1e-9)


CW, TW = weights(coat), weights(tack)
link = {}
for e in tack.data.edges:
    a, b = e.vertices; link.setdefault(a, set()).add(b); link.setdefault(b, set()).add(a)
def whole(todo):
    V = set(todo); todo = list(todo)
    while todo:
        for b in link.get(todo.pop(), ()):
            if b not in V: V.add(b); todo.append(b)
    return V


STRAPS, FLAP = whole(PARTS), whole(FLAPS); V = sorted(STRAPS | FLAP); isflap = np.array([v in FLAP for v in V])


def pose(action, frame):
    arm.animation_data_create(); arm.animation_data.action = action
    if action.slots: arm.animation_data.action_slot = action.slots[0]
    sc.frame_set(int(frame)); bpy.context.view_layer.update()
    m = {pb.name: np.array(aw @ pb.matrix @ pb.bone.matrix_local.inverted() @ aw.inverted()) for pb in arm.pose.bones}
    return np.stack([m.get(b, np.eye(4)) for b in BN])


def skin(H, W, M): return np.einsum('nij,nj->ni', np.tensordot(W, M, 1), H)[:, :3]


def over(C, P):
    """How far over the coat each point is (under it: negative), the coat's outward way there, the spot and its triangle."""
    t = BVHTree.FromPolygons([tuple(p) for p in C], TRI); r = [t.find_nearest(Vector(p)) for p in P]
    return np.array([(Vector(p) - q).dot(n) for p, (q, n, _, _) in zip(P, r)]), np.array([n for _, n, _, _ in r]), np.array([q for q, *_ in r]), [f for _, _, f, _ in r]


M = pose(next(a for a in bpy.data.actions if a.name.endswith('|Idle')), 1)
C, P = skin(CH, CW, M), skin(TH[V], TW[V], M)
up, way, spot, face = over(C, P)
near = np.linalg.norm(P[:, None] - P[None], axis=2); soft = np.exp(-(near / .03) ** 2) * (isflap[:, None] == isflap[None])
# Out to where the strap's lowest points clear the coat; neighbors go along, so it keeps its thickness.
push = np.maximum(0, CLEAR - np.array([up[(near[k] < .03) & ~isflap].min() if not isflap[k] else CLEAR for k in range(len(V))]))
P = P + ((soft @ push) / soft.sum(1))[:, None] * way
wide = np.exp(-(near / .05) ** 2) * (isflap[:, None] & isflap[None]); side = np.sign(P[:, :1]) * [[1, 0, 0]]
for _ in range(6):                                                    # the flaps go straight out, a broad stretch at a time
    u = over(C, P)[0]; push = np.where(isflap, np.maximum(0, OVER - u), 0)
    most = np.array([push[(near[k] < .025) & isflap].max() if isflap[k] else 0 for k in range(len(V))])
    P = P + np.where(isflap, (wide @ most) / np.maximum(wide.sum(1), 1e-9), 0)[:, None] * side * .6
print("RESULT flaps over the coat", *(f"{over(C, Q)[0][isflap].min() * 1000:.0f} mm" for Q in (skin(TH[V], TW[V], M), P)))
have = np.array([b in {g.name for g in tack.vertex_groups} for b in BN])       # only bones the saddle's own mesh is bound to
W = np.zeros((len(V), len(BN)))
for k, f in enumerate(face):
    tri = list(TRI[f]); d = 1 / (np.linalg.norm(C[tri] - spot[k], axis=1) + .005)
    w = (CW[tri] * d[:, None]).sum(0) * have
    W[k] = w / w.sum() if w.sum() > 1e-6 else TW[V[k]]
W = np.where(isflap[:, None], TW[V], soft @ W)
for r in W: r[np.argsort(-r)[4:]] = 0
W /= W.sum(1, keepdims=True)
REST = np.einsum('nij,nj->ni', np.linalg.inv(np.tensordot(W, M, 1)), np.c_[P, np.ones(len(V))])

inv = np.array(tack.matrix_world.inverted()); mine = np.array([v.co for v in tack.data.vertices]); to = (REST @ inv.T)[:, :3]
bones = [b for i, b in enumerate(BN) if W[:, i].max() > 0]; at = {b: i for i, b in enumerate(bones)}
top = [np.argsort(-r)[:4] for r in W]
r6 = lambda a: [float(f"{x:.6g}") for x in np.asarray(a).ravel()]
json.dump({"note": "Built by Tools/blender/fit_western_straps.py (B1984). The saddle mesh's own axes and units.", "min": r6(mine.min(0)), "max": r6(mine.max(0)),
           "sample": r6(mine[::40]), "bones": bones, "from": r6(mine[V]), "to": r6(to),
           "b": [at.get(BN[i], 0) for t in top for i in t], "w": [round(float(W[k, i]), 4) for k, t in enumerate(top) for i in t]}, open(sys.argv[2], "w"), separators=(",", ":"))
print("RESULT", len(V), "strap and flap points, bones", bones)
if len(sys.argv) > 3:
    for a in bpy.data.actions:
        f0, f1 = a.frame_range; worst = np.full((2, 2), 9.0)
        for k in range(5):
            M = pose(a, f0 + (f1 - f0) * k / 5); C = skin(CH, CW, M)
            for j, Y in enumerate((skin(TH[V], TW[V], M), skin(REST, W, M))):
                u = over(C, Y)[0]; worst[j] = np.minimum(worst[j], (u[~isflap].min(), u[isflap].min()))
        print("RESULT", a.name.split('|')[-1], "straps %.0f mm before, %.0f after; flaps %.0f before, %.0f after" % tuple(worst.T.ravel() * 1000))
