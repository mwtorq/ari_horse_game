"""What makes a room read as built and not drawn: soft shade in its corners and under its furniture, and woodwork with its
grain along each piece. Used by the city landmarks' halls (build_landmarks.py, B2150, B2199) and the shops and homes
(build_town_art.py, B2340). Draw the shade before Mesh.finish(), then call corner_uvs() and joinery() on the object."""
import math
import bmesh, bpy
from mathutils import Vector

CORNER = []                 # the shade sheets of the model being built: middle, and each corner's place in the picture


def edge_shade(m, a, b, into, lift, size):
    """Shade along the edge a-b of a surface, fading over size in the direction into, standing lift off the surface."""
    a, b, into, lift = Vector(a), Vector(b), Vector(into), Vector(lift)
    if (b - a).length < 0.1:
        return
    q = [a + lift, b + lift, b + lift + into * size, a + lift + into * size]
    m.poly("t_corner", q)
    CORNER.append((sum(q, Vector()) / 4, list(zip(q, ((0.1, 0.02), (0.3, 0.02), (0.3, 0.98), (0.1, 0.98))))))


def _runs(a0, a1, holes):
    """The stretches of a0..a1 outside the holes (lo, hi)."""
    for lo, hi in sorted(holes):
        if lo > a0:
            yield a0, min(lo, a1)
        a0 = max(a0, hi)
    if a1 > a0:
        yield a0, a1


def room_corners(m, x0, x1, y0, y1, z0, z1, doors=(), back=(), skin=0.056, floor=True, edges="nsew", drop=0.014):
    """Corner shade for one room: the four upright corners, the walls below the ceiling, the ceiling and the floor."""
    s = max(0.8, min(2.6, 0.34 * (z1 - z0)))
    for w, at, lo, hi, n, gaps in (('s', y0, x0, x1, 1, doors), ('n', y1, x0, x1, -1, back), ('w', x0, y0, y1, 1, ()), ('e', x1, y0, y1, -1, ())):
        if w not in edges:
            continue
        P = (lambda u, z, at=at: (u, at, z)) if w in 'sn' else (lambda u, z, at=at: (at, u, z))
        off = (0, n * skin, 0) if w in 'sn' else (n * skin, 0, 0)
        inn = (0, n, 0) if w in 'sn' else (n, 0, 0)
        tall = [(g - gw / 2 - 0.15, g + gw / 2 + 0.15) for g, gw, gh in gaps if z0 + gh + 0.2 > z1 - s]
        for a, b in _runs(lo, hi, tall):
            edge_shade(m, P(a, z1), P(b, z1), (0, 0, -1), off, s)
        edge_shade(m, P(lo, z1), P(hi, z1), inn, (0, 0, -drop), s * 1.15)
        if floor:
            edge_shade(m, P(lo, z0), P(hi, z0), inn, (0, 0, 0.05), min(1.6, s))
        for e, d in ((lo, 1), (hi, -1)):
            near = min([abs((g - d * gw / 2) - e) - 0.15 for g, gw, gh in gaps] + [99.0])
            if near > 0.25:
                edge_shade(m, P(e, z0), P(e, z1), ((d, 0, 0) if w in 'sn' else (0, d, 0)), off, min(s, near))


def _loose_parts(points, faces):
    """Groups faces (lists of vertex indexes) into parts that touch, counting corners at the same spot as one."""
    spot, up = {}, []
    ids = [spot.setdefault((round(x, 3), round(y, 3), round(z, 3)), len(spot)) for x, y, z in points]
    up = list(range(len(spot)))

    def top(i):
        while up[i] != i:
            up[i] = up[up[i]]
            i = up[i]
        return i
    for f in faces:
        a = top(ids[f[0]])
        for v in f[1:]:
            up[top(ids[v])] = a
    out = {}
    for k, f in enumerate(faces):
        out.setdefault(top(ids[f[0]]), []).append(k)
    return list(out.values())


def _tight_rect(pts):
    """The smallest turned rectangle round points on the floor plan: center, unit direction, half length along and across."""
    best = None
    for k in range(18):
        a = math.radians(5 * k)
        c, s = math.cos(a), math.sin(a)
        u, v = [x * c + y * s for x, y in pts], [y * c - x * s for x, y in pts]
        hu, hv = (max(u) - min(u)) / 2, (max(v) - min(v)) / 2
        if best is None or hu * hv < best[0] - 1e-4:
            mu, mv = (max(u) + min(u)) / 2, (max(v) + min(v)) / 2
            best = (hu * hv, (mu * c - mv * s, mu * s + mv * c), (c, s), hu, hv)
    return best[1:]


def floor_shade(m, name, halls, cars=()):
    """B2199 (build 3765: tables, chairs and desks cast nothing on a hall's floor, so they read as pasted on): a soft dark
    patch on the floor under everything that stands in a hall or hangs low over its floor (a seat, a table top). One sheet
    for a small thing, nine for a long one, so the soft edge stays the same width; the picture is t_corner's right half."""
    bm = m.bm
    bm.verts.index_update()
    pts = [tuple(v.co) for v in bm.verts]
    faces, mats = [[v.index for v in f.verts] for f in bm.faces], [f.material_index for f in bm.faces]
    skip = ("t_corner", "t_glowwash", "t_lampglow", "lamp_", "t_pane", "t_litglass")
    parts = []
    for part in _loose_parts(pts, faces):
        mt = m.mats[mats[part[0]]]
        if not mt.startswith(skip):
            parts.append((mt, [pts[v] for v in {v for k in part for v in faces[k]}], part))
    made, gone = 0, []
    cars = [(x, y, z, 0.95, 2.35) for x, y, z, *_ in cars]                                # Unity parks these, so they aren't in the mesh
    rooms = list(halls) + [(x - 2, x + 2, y - 3, y + 3, z, z - 1) for x, y, z, _, _ in cars]
    for x0, x1, y0, y1, z0, z1 in rooms:
        found = [(u * v, x, y, 1.0, 0.0, u, v, 0.0, 0.5) for x, y, z, u, v in cars if z1 < z0 and (x, y, z) == (x0 + 2, y0 + 3, z0)]
        for mt, ps, part in parts if z1 > z0 else ():
            lo, hi = [min(p[k] for p in ps) for k in range(3)], [max(p[k] for p in ps) for k in range(3)]
            if lo[0] < x0 - 0.05 or hi[0] > x1 + 0.05 or lo[1] < y0 - 0.05 or hi[1] > y1 + 0.05 or not z0 - 0.3 < lo[2] < z0 + 1.0:
                continue
            w, d, under, high = hi[0] - lo[0], hi[1] - lo[1], lo[2] - z0, hi[2] - z0
            if mt == "t_shade":
                if high < 0.2:
                    gone += part                                         # the old stacked sheets, with hard edges: this replaces them
                continue
            if high < 0.2 or min(w, d) < 0.12 or w * d > 0.3 * (x1 - x0) * (y1 - y0) or (under > 0.14 and min(w, d) < 0.28):
                continue                                                 # a rug, a leg or a rail, a stage, a thin thing in the air
            (cx, cy), (c, s), hu, hv = _tight_rect([(p[0], p[1]) for p in ps])
            if min(hu, hv) < 0.06 or (max(hu, hv) > 3.0 and min(hu, hv) < 0.14):
                continue                                                 # paneling: the wall's own corner shade is there
            found.append((hu * hv, cx, cy, c, s, hu, hv, under, high))
        # B2576: a rug laid on a raised floor can top out just where the shade lies, and the two flicker: lie over it then
        tops = [max(p[2] for p in ps) - z0 for mt, ps, part in parts if z1 > z0 and mt.startswith(("t_persian", "t_weave"))
                and x0 < ps[0][0] < x1 and y0 < ps[0][1] < y1]
        lie = max([0.07] + [t + 0.005 for t in tops if 0.066 < t < 0.1])
        kept = []
        for a, cx, cy, c, s, hu, hv, under, high in sorted(found, reverse=True):
            inside = False
            for X, Y, C, S, U, V in kept:
                du, dv = (cx - X) * C + (cy - Y) * S, (cy - Y) * C - (cx - X) * S
                k, q = abs(c * C + s * S), abs(s * C - c * S)
                if abs(du) + hu * k + hv * q < U + 0.15 and abs(dv) + hu * q + hv * k < V + 0.15:
                    inside = True
                    break
            if inside:
                continue
            kept.append((cx, cy, c, s, hu, hv))
            out = 0.12 + 0.12 * min(high, 1.6) + (0.10 if under > 0.14 else 0.0)        # how far the shade reaches past the thing
            core = 0.30 if under > 0.14 else 0.0                                          # a table top lets light in under it
            back = min(hu, hv, 0.34)
            us = [(-hu - out, 1.0), (-hu + back, core), (hu - back, core), (hu + out, 1.0)]
            vs = [(-hv - out, 1.0), (-hv + back, core), (hv - back, core), (hv + out, 1.0)]
            z = z0 + lie
            for i in range(3):
                for j in range(3):
                    if us[i + 1][0] - us[i][0] < 0.01 or vs[j + 1][0] - vs[j][0] < 0.01:
                        continue
                    q, uv = [], []
                    for (pu, tu), (pv, tv) in ((us[i], vs[j]), (us[i + 1], vs[j]), (us[i + 1], vs[j + 1]), (us[i], vs[j + 1])):
                        q.append(Vector((cx + pu * c - pv * s, cy + pu * s + pv * c, z)))
                        uv.append((0.75 + 0.25 * tu * (-1 if pu < 0 else 1), 0.5 + 0.5 * tv * (-1 if pv < 0 else 1)))
                    m.poly("t_corner", q)
                    CORNER.append((sum(q, Vector()) / 4, list(zip(q, uv))))
            made += 1
    if gone:
        bm.faces.ensure_lookup_table()
        bmesh.ops.delete(bm, geom=[bm.faces[k] for k in sorted(set(gone))], context='FACES')
    print("FLOOR SHADE", name, made, "old sheets out", len(gone), flush=True)


# B2199: the town wood picture is floor boards with butt joints, which is wrong on a desk, a pew or a wall panel: joinery in
# the halls takes one unbroken grain that runs along each piece. Stables keep their boards.
JOINERY = {"t_wood": "t_veneer", "t_wood_floor": "t_veneer", "t_wood_old": "t_veneer_dark", "t_wood_old_floor": "t_veneer_dark", "t_beam_dark": "t_veneer_dark"}


def _broad_top(polys, pts, part):
    """True when a part has a face to stand on over 2 m both ways: a floor or a stage. B2439: a low wainscot round three walls is as wide
    as a floor but has none, and it kept floor boards on the wall."""
    for k in part:
        if polys[k].normal.z > 0.9:
            vs = [pts[v] for v in polys[k].vertices]
            if min(max(v[a] for v in vs) - min(v[a] for v in vs) for a in (0, 1)) > 2.0:
                return True
    return False


def joinery(ob, name, rooms, boards=None):
    """boards(lo, hi): True for a part of the room that keeps its floor-board picture."""
    me = ob.data
    idx = {i: JOINERY[mm.name] for i, mm in enumerate(me.materials) if mm and mm.name in JOINERY}
    if not idx or not rooms:
        return
    polys = [p for p in me.polygons if p.material_index in idx]
    pts = [tuple(v.co) for v in me.vertices]
    uvl, slot, done = me.uv_layers.active.data, {}, 0
    for n, part in enumerate(_loose_parts(pts, [list(p.vertices) for p in polys])):
        vs = {v for k in part for v in polys[k].vertices}
        lo, hi = [min(pts[v][k] for v in vs) for k in range(3)], [max(pts[v][k] for v in vs) for k in range(3)]
        if not any(x0 - 0.06 < lo[0] and hi[0] < x1 + 0.06 and y0 - 0.06 < lo[1] and hi[1] < y1 + 0.06 and z0 - 0.06 < lo[2] and hi[2] < z1 + 0.3
                   and not (hi[2] < z0 + 1.3 and min(hi[0] - lo[0], hi[1] - lo[1]) > 2.4 and _broad_top(polys, pts, part)) for x0, x1, y0, y1, z0, z1 in rooms):
            continue                                                     # outside, or a floor or a stage: those are boards
        if boards and boards(lo, hi):
            continue
        long = max(((Vector(pts[b]) - Vector(pts[a])) for k in part for a, b in polys[k].edge_keys), key=lambda e: e.length)
        long.normalize()
        off = (n * 0.37 % 1.0, n * 0.61 % 1.0)
        for k in part:
            p = polys[k]
            if p.normal.z > 0.9 and min(max(pts[v][a] for v in p.vertices) - min(pts[v][a] for v in p.vertices) for a in (0, 1)) > 2.0:
                continue                                                 # B2411: a floor or stage whose corners touch the paneling keeps its boards
            g = long - p.normal * long.dot(p.normal)
            if g.length < 0.3:                                           # the piece's end: along the end's own long side
                g = max(((Vector(pts[b]) - Vector(pts[a])) for a, b in p.edge_keys), key=lambda e: e.length)
                g = g - p.normal * g.dot(p.normal)
            up = Vector((0, 0, 1)) - p.normal * p.normal.z
            if up.length > 0.9 and abs(g.normalized().z) < 0.5:
                cs = [Vector(pts[v]) for v in p.vertices]
                zs, side = [c.z for c in cs], up.normalized().cross(p.normal)
                wide = [c.dot(side) for c in cs]
                if 0.5 < max(zs) - min(zs) and max(wide) - min(wide) < 2.2 * (max(zs) - min(zs)):
                    g = up                                               # a panel stands with its grain upright
            if g.length < 1e-6:
                continue
            g.normalize()
            a = g.cross(p.normal)
            nm = idx[p.material_index]
            if nm not in slot:
                me.materials.append(bpy.data.materials.get(nm) or bpy.data.materials.new(nm))
                slot[nm] = len(me.materials) - 1
            for li in p.loop_indices:
                c = Vector(pts[me.loops[li].vertex_index])
                uvl[li].uv = (c.dot(a) / 1.1 + off[0], c.dot(g) / 1.1 + off[1])
            p.material_index = slot[nm]
            done += 1
    print("JOINERY", name, done, "of", len(polys), flush=True)


def corner_uvs(ob):
    me = ob.data
    idx = {i for i, mm in enumerate(me.materials) if mm and mm.name in ("t_corner", "t_palmleaf")}
    if not idx:
        return
    uvl, at = me.uv_layers.active.data, {}
    for c, q in CORNER:
        at.setdefault(tuple(round(v, 1) for v in c), []).append((c, q))
    for p in me.polygons:
        if p.material_index not in idx:
            continue
        k = [round(v, 1) for v in p.center]
        near = [e for i in (-0.1, 0, 0.1) for j in (-0.1, 0, 0.1) for h in (-0.1, 0, 0.1)
                for e in at.get((round(k[0] + i, 1), round(k[1] + j, 1), round(k[2] + h, 1)), ())]
        vs = [me.vertices[me.loops[li].vertex_index].co for li in p.loop_indices]
        q = min(near, key=lambda e: sum(min((v - w).length for w, _ in e[1]) for v in vs))[1]       # two sheets can share a center
        for li, v in zip(p.loop_indices, vs):
            uvl[li].uv = min(q, key=lambda e: (e[0] - v).length)[1]


SHEETS_ = ("t_corner", "t_glowwash", "t_lampglow", "t_floor_wear", "t_shade", "t_pane", "t_tankglass")        # see-through sheets, laid off the surface already


def white_ceilings(ob):
    """B2497: a ceiling or a beam's underside in wall plaster or trim paint takes the white ceiling paint. The wall plaster and the trim paint are tan from below, and by lamplight
    those ceilings read brown (Tavern), yellow (Crown Hotel) or orange (Majestic Cinema)."""
    me = ob.data
    tan = {i for i, mm in enumerate(me.materials) if mm and mm.name.split(".")[0] in ("t_plaster", "t_plaster_rose", "t_trim")}
    done = [p for p in me.polygons if p.material_index in tan and p.normal.z < -0.9 and p.center.z > 2.3 and p.area > 0.5]
    if not done:
        return
    k = next((i for i, mm in enumerate(me.materials) if mm and mm.name.split(".")[0] == "t_ceiling"), None)
    if k is None:
        me.materials.append(bpy.data.materials.get("t_ceiling") or bpy.data.materials.new("t_ceiling"))
        k = len(me.materials) - 1
    for p in done:
        p.material_index = k
    print("WHITE CEILING", ob.name, len(done), "faces", round(sum(p.area for p in done)), "m2")


def lift_coplanar(ob, by=0.003):
    """Two pieces whose faces lie in one plane and look the same way fight for it, and the surface flickers as you move (B2463). The
    smaller face steps forward 3 mm, and a third on top of both steps forward again. Undersides are left: nobody sees them."""
    me = ob.data
    pts = [v.co.copy() for v in me.vertices]
    skip = {i for i, mm in enumerate(me.materials) if mm and mm.name.split(".")[0] in SHEETS_}
    planes = {}
    for p in me.polygons:
        if p.material_index in skip or p.area < 0.01:
            continue
        n = p.normal
        ax = max(range(3), key=lambda i: abs(n[i]))
        if abs(n[ax]) < 0.9999 or (ax == 2 and n.z < 0):
            continue
        a, b = [i for i in range(3) if i != ax]
        vs = [pts[v] for v in p.vertices]
        r = (min(v[a] for v in vs), max(v[a] for v in vs), min(v[b] for v in vs), max(v[b] for v in vs))
        full = abs((r[1] - r[0]) * (r[3] - r[2]) - p.area) < 0.02 * p.area + 0.001
        if not full and len(vs) > 4:
            continue                                        # a disc or an odd shape: its box would say it overlaps when it does not
        planes.setdefault((ax, n[ax] > 0), []).append((vs[0][ax], p.index, r, p.area, p.material_index, full))
    step = {}
    for (ax, up), L in planes.items():
        L.sort()
        i = 0
        while i < len(L):
            j = i + 1
            while j < len(L) and L[j][0] - L[j - 1][0] < 0.0008:
                j += 1
            group = sorted(L[i:j], key=lambda t: -t[3])
            i = j
            if len(group) < 2 or len({t[4] for t in group}) < 2:
                continue
            cells, done = {}, {}
            size = 2.0
            for d, k, r, area, mat, full in group:
                box = [(u, w) for u in range(int(r[0] // size), int(r[1] // size) + 1) for w in range(int(r[2] // size), int(r[3] // size) + 1)]
                near = {t for c in box for t in cells.get(c, ())}
                up_ = 0
                for t in near:
                    r2, mat2, full2, s2 = done[t]
                    w, h = min(r[1], r2[1]) - max(r[0], r2[0]), min(r[3], r2[3]) - max(r[2], r2[2])
                    if mat2 != mat and w > 0.01 and h > 0.01 and w * h > (0.002 if full and full2 else 0.03):
                        up_ = max(up_, s2 + 1)
                done[k] = (r, mat, full, min(up_, 4))
                for c in box:
                    cells.setdefault(c, []).append(k)
                if up_:
                    step[k] = (ax, 1 if up else -1, min(up_, 4))
    moved = {}
    for k, (ax, s, n) in step.items():
        for v in me.polygons[k].vertices:
            moved[v, ax, s] = max(moved.get((v, ax, s), 0), n)
    for (v, ax, s), n in moved.items():
        me.vertices[v].co[ax] += s * n * by
    print("LIFTED %s %d faces" % (ob.name, len(step)))
