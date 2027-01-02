"""Keeps two faces of a model out of one plane (B1984): where a board, a trim or a pane lay exactly flush with another
piece, the two fought for the same pixels and flickered as black or striped patches (chapel windows, pew ends, porch posts).
lift(objects) moves the smaller face of each such pair out by 3 mm, with the sides that hang on it, so nothing opens up.
build_town_art.export() calls it on every model; faces buried in a solid and undersides stay as they are.

  python no_flicker.py -- NAME...      lists what is left in built models (needs bpy)"""
from collections import defaultdict
import bpy                                                                         # first: mathutils comes with it
import numpy as np
from mathutils import Vector
from mathutils.bvhtree import BVHTree

OUT = 0.003
SPOTS = np.array([[1 / 3, 1 / 3, 1 / 3], [0.7, 0.15, 0.15], [0.15, 0.7, 0.15], [0.15, 0.15, 0.7]])


def _lod(name):
    return any(t in name for t in ("_Far", "_Close", "_Mid", "_Block"))


def pairs(obs):
    """(faces, found): faces = [(object, polygon)], found = {(polygon a, polygon b): (area, spot)} for visible faces in one plane."""
    V, F, own, polys, area, mat = [], [], [], [], [], []
    for o in obs:
        me = o.data
        me.calc_loop_triangles()
        b, pb, mw = len(V), len(polys), o.matrix_world
        V += [mw @ v.co for v in me.vertices]
        names = [(m.name.split(".")[0] if m else "") for m in me.materials] or [""]
        for p in me.polygons:
            polys.append((o, p.index))
            area.append(p.area)
            mat.append(names[min(p.material_index, len(names) - 1)])
        for t in me.loop_triangles:
            F.append([b + i for i in t.vertices])
            own.append(pb + t.polygon_index)
    found = {}
    if not F:
        return polys, area, mat, found
    C = np.array(V)
    P = C[np.array(F)]
    N = np.cross(P[:, 1] - P[:, 0], P[:, 2] - P[:, 0])
    A = np.linalg.norm(N, axis=1)
    use = np.nonzero((A > 2e-4) & (N[:, 2] > -0.9 * A))[0]
    own = np.array(own)[use]
    N, P, A = N[use] / A[use][:, None], P[use], A[use] / 2
    d = (N * P.mean(1)).sum(1)
    tree = None
    for shift in (0.0, 0.33, 0.67):                                                     # three times, so a pair on the edge of a bin is found too
        groups = defaultdict(list)
        for i, k in enumerate(map(tuple, np.floor(np.c_[N * 200 + 0.5, d * 650 + shift]).astype(int))):
            groups[k].append(i)
        for l in groups.values():
            if len(l) < 2 or len(l) > 900:
                continue
            l = np.array(l)
            n = N[l[0]]
            Q = P[l][:, :, np.argsort(abs(n))[:2]]
            S = np.einsum("sv,tvd->tsd", SPOTS, Q)
            a, e, f = Q[:, 0], Q[:, 1] - Q[:, 0], Q[:, 2] - Q[:, 0]
            D = e[:, 0] * f[:, 1] - f[:, 0] * e[:, 1]
            for i in range(len(l)):
                r = S[i][:, None] - a[None]
                u = (r[..., 0] * f[None, :, 1] - r[..., 1] * f[None, :, 0]) / D
                v = (e[None, :, 0] * r[..., 1] - e[None, :, 1] * r[..., 0]) / D
                hit = (u > 0.01) & (v > 0.01) & (u + v < 0.99) & (own[l] != own[l[i]])[None]
                for s, j in zip(*np.nonzero(hit)):
                    key = (own[l[i]], own[l[j]])
                    key = key if key[0] < key[1] else key[::-1]
                    if key in found:
                        continue
                    if tree is None:
                        tree = BVHTree.FromPolygons(V, F)
                    at, nv = Vector(SPOTS[s] @ P[l[i]]), Vector(n)
                    h = tree.ray_cast(at + nv * 0.0015, nv, 60)
                    if h[0] is not None and (h[1].dot(nv) > 0 or h[3] < 0.004):     # inside a solid, or covered
                        continue
                    found[key] = (float(min(A[l[i]], A[l[j]])), tuple(round(q, 2) for q in at))
    return polys, area, mat, found


def lift(obs):
    obs = [o for o in obs if o.type == "MESH" and not _lod(o.name) and not o.name.startswith("CaveGem")]      # a gem is a bunch of crystals: theirs to cross
    n = 0
    for step in (OUT, 0.0035, 0.0041, 0.0047):                                      # a lifted face can land on one that was 3 mm out already
        k = _lift(obs, step)
        n += k
        if not k:
            break
    return n


def _lift(obs, out):
    polys, area, _, found = pairs(obs)
    if not found:
        return 0
    near = defaultdict(set)
    for a, b in found:
        near[a].add(b)
        near[b].add(a)
    level = {}
    for k in sorted(near, key=lambda k: (-area[k], k)):                            # the biggest face stays, each smaller one goes over those it meets
        level[k] = max([level[q] + 1 for q in near[k] if q in level], default=0)
    moved = {}
    for k, v in level.items():
        if not v:
            continue
        o, i = polys[k]
        p = o.data.polygons[i]
        step = min(v, 4) * out
        for w in p.vertices:
            n = p.normal
            was = moved.setdefault((o.name, w), [])
            same = next((m for m in was if m[0].dot(n) > 0.99), None)
            if same is None:
                was.append([n.copy(), step])
            else:
                same[1] = max(same[1], step)
    by = {o.name: o for o in obs}
    for (name, w), ways in moved.items():
        for n, step in ways:
            by[name].data.vertices[w].co += n * step
    for o in obs:
        o.data.update()
    return sum(1 for v in level.values() if v)


if __name__ == "__main__":
    import glob
    import os
    import sys
    here = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "Assets", "World", "Art", "Models", "Town")
    for name in sys.argv[sys.argv.index("--") + 1:] or sorted(os.path.basename(f)[:-4] for f in glob.glob(here + "/*.fbx")):
        bpy.ops.wm.read_factory_settings(use_empty=True)
        bpy.ops.import_scene.fbx(filepath=os.path.join(here, name + ".fbx"))
        _, _, mat, found = pairs([o for o in bpy.data.objects if o.type == "MESH" and not _lod(o.name)])
        kinds = defaultdict(lambda: [0.0, None])
        for (a, b), (size, at) in found.items():
            e = kinds[tuple(sorted((mat[a], mat[b])))]
            e[0] += size
            e[1] = e[1] or at
        for k, (size, at) in sorted(kinds.items(), key=lambda t: -t[1][0]):
            print("FLUSH", name, *k, round(size * 1e4), "cm2 at", *at)
