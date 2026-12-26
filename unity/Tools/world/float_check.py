"""The build's float check (Assets/World/Editor/FloatCheck.cs, B1551) without Unity: lists every piece of stone, brick,
concrete or plaster over 0.4 m in a town or landmark model that neither reaches the ground nor touches a piece that does.

Run from unity/:  /tmp/bpyenv/bin/python -I Tools/world/float_check.py -- Assets/World/Art/Models/Town/LmMall.fbx [more]
Prints one line per model, with the center and size of each floating piece (Blender coordinates), and exits 1 if any float.
"""
import sys
from collections import defaultdict

import bpy
import numpy as np

HEAVY = ("t_stone", "t_menhir", "t_brick", "t_cobble", "c_concrete", "t_plaster", "m_stone", "t_beachrock", "rock_face",
         "t_redrock", "t_adobe", "t_earth", "t_adobe_rose", "t_marble")
GAP, GROUND, MIN_SIZE, MIN_THICK = 0.08, 0.35, 0.4, 0.05


def floating(path):
    bpy.ops.wm.read_factory_settings(use_empty=True)
    bpy.ops.import_scene.fbx(filepath=path)
    ids, link, tris, corner, heavy = {}, [], [], [], []

    def root(i):
        while link[i] != i:
            link[i] = link[link[i]]
            i = link[i]
        return i

    for ob in bpy.data.objects:
        if ob.type != "MESH":
            continue
        me = ob.data
        me.calc_loop_triangles()
        pos = [ob.matrix_world @ v.co for v in me.vertices]
        at = []
        for p in pos:                                          # corners at the same spot (to 1 mm) are one corner
            key = tuple(round(c * 1000) for c in p)
            if key not in ids:
                ids[key] = len(link)
                link.append(ids[key])
            at.append(ids[key])
        solid = [bool(mm) and mm.name.startswith(HEAVY) for mm in me.materials] or [False]
        for t in me.loop_triangles:
            a, b, c = t.vertices
            link[root(at[b])] = root(at[a])
            link[root(at[c])] = root(at[a])
            q = np.array([pos[a], pos[b], pos[c]])
            tris.append((q.min(0), q.max(0)))
            corner.append(at[a])
            heavy.append(solid[t.material_index])
    tlo, thi = np.array([t[0] for t in tris]), np.array([t[1] for t in tris])
    groups = defaultdict(list)
    for i, c in enumerate(corner):
        groups[root(c)].append(i)
    pieces = list(groups.values())
    lo, hi = np.array([tlo[p].min(0) for p in pieces]), np.array([thi[p].max(0) for p in pieces])
    held = lo[:, 2] < GROUND

    def near(plo, phi, a):
        return ((plo <= hi[a] + GAP) & (phi >= lo[a] - GAP)).all(1)

    def touch(a, b):
        alo, ahi, blo, bhi = tlo[pieces[a]], thi[pieces[a]], tlo[pieces[b]], thi[pieces[b]]
        k, j = near(alo, ahi, b), near(blo, bhi, a)
        blo, bhi = blo[j], bhi[j]
        return any(((x <= bhi + GAP) & (y >= blo - GAP)).all(1).any() for x, y in zip(alo[k], ahi[k]))

    bad = []
    for p in range(len(pieces)):
        size = hi[p] - lo[p]
        if held[p] or not any(heavy[i] for i in pieces[p]) or size.max() <= MIN_SIZE or size.min() <= MIN_THICK:
            continue
        seen, todo, ok = {p}, [p], False
        while todo and not ok:
            a = todo.pop()
            for b in np.where(near(lo, hi, a))[0]:
                if b in seen or not touch(a, b):
                    continue
                seen.add(b)
                todo.append(b)
                if held[b]:
                    ok = True
                    break
        if ok:
            held[list(seen)] = True
        else:
            bad.append((((lo[p] + hi[p]) / 2).round(2).tolist(), size.round(2).tolist()))
    return bad


if __name__ == "__main__":
    total = 0
    for path in sys.argv[sys.argv.index("--") + 1:]:
        bad = floating(path)
        total += len(bad)
        print("float check", path.split("/")[-1], len(bad), "floating", bad[:12])
    sys.exit(1 if total else 0)
