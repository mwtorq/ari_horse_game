"""Small ranch props that looked made of toy parts (B1984): the wash rack's posts are single beams and not stacked logs, old
tires are round with tread and sidewalls, loose boards are single boards, soiled straw is thin stalks on a damp patch, the hand pump stands on a worn
concrete slab, the water trough has a rolled rim, and the tack room door's trim boards no longer lie in one plane.

    python3 -I Tools/blender/yard_props.py Assets/Ranch/Art        changes the props in the models as they are

build_props.py, build_barnrooms.py and build_rundown.py call these themselves. A second run changes nothing. Places,
sizes and names stay as they were.
"""
import math, os, random, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

# an old tire, half its section: (radius, half width) from the rim bead out over the shoulder to the middle of the tread
TIRE = ((.235, .050), (.225, .066), (.245, .078), (.290, .092), (.340, .093), (.378, .082), (.398, .070), (.404, .046), (.404, .040), (.394, .037), (.394, .026), (.404, .023), (.405, 0))
LINER = ((.372, 0), (.366, .05), (.335, .076), (.28, .076), (.243, .058))
SEGS = 48


def work(ob, todo):
    """Runs todo(bm, uv, names, slot) on the model's mesh, then drops materials nothing uses."""
    import bpy, bmesh
    me = ob.data
    names = [m.name.split(".")[0] for m in me.materials]

    def slot(name):
        if name not in names:
            me.materials.append(bpy.data.materials.get(name) or bpy.data.materials.new(name))
            names.append(name)
        return names.index(name)
    bm = bmesh.new()
    bm.from_mesh(me)
    bm.normal_update()
    done = todo(bm, bm.loops.layers.uv.verify(), names, slot)
    if done:
        bm.to_mesh(me)
    bm.free()
    bpy.ops.object.select_all(action='DESELECT')
    ob.select_set(True)
    bpy.context.view_layer.objects.active = ob
    bpy.ops.object.material_slot_remove_unused()
    return done


def parts(bm, names, kind):
    from stall_boards import islands
    return [p for p in islands(bm) if names[p[0].material_index] == kind]


def beams(ob):
    """Every weathered post and board cut from one piece of wood."""
    from stall_boards import wood_uv

    def todo(bm, uv, names, slot):
        found, rnd = parts(bm, names, "porch_wood"), random.Random(1984)
        if found:
            to = slot("stall_boards")
        for part in found:
            for f in part:
                f.material_index = to
                wood_uv(f, uv, rnd)
        return len(found)
    return work(ob, todo)


def planks(ob):
    """Every loose gray board is one board of the picture, its grain along it."""
    def todo(bm, uv, names, slot):
        found, rnd = parts(bm, names, "boards_grey"), random.Random(11)
        for part in found:
            row, slide = rnd.randrange(5), rnd.random()
            for f in part:
                L = [l.vert.co for l in f.loops]
                d = max((L[(i + 1) % len(L)] - L[i] for i in range(len(L))), key=lambda e: e.length).normalized()
                across = f.normal.cross(d)
                t, w = [p.dot(d) for p in L], [p.dot(across) for p in L]
                wide = max(max(w) - min(w), .12)
                for l, a, b in zip(f.loops, t, w):
                    l[uv].uv = (row + .06 + .88 * (b - min(w)) / wide) / 5, a / 2 + slide
        return len(found)
    return work(ob, todo)


def tires(ob):
    def todo(bm, uv, names, slot):
        import bmesh
        import numpy as np
        from mathutils import Matrix, Vector
        found = [p for p in parts(bm, names, "rubber_old") if len(p) == 160]          # the plain rings
        for part in found:
            vs = list({v for f in part for v in f.verts})
            P = np.array([v.co for v in vs])
            mid = P.mean(0)
            _, _, ax = np.linalg.svd(P - mid, full_matrices=False)
            n, a = Vector(ax[2]).normalized(), Vector(ax[0]).normalized()
            b = n.cross(a)
            mat, mid = part[0].material_index, Vector(mid)
            bmesh.ops.delete(bm, geom=part, context='FACES')
            ring = [(r, w) for r, w in TIRE] + [(r, -w) for r, w in reversed(TIRE[:-1])] + [(r, -w) for r, w in reversed(LINER[1:])] + [(r, w) for r, w in LINER]
            rows = []
            for i in range(SEGS):
                t = 2 * math.pi * i / SEGS
                u = a * math.cos(t) + b * math.sin(t)
                row = []
                for r, w in ring:
                    if r > .39 and .03 < abs(w) < .075 and i % 2:                    # the cuts between the shoulder blocks
                        r -= .009
                    row.append(bm.verts.new(mid + u * r + n * w))
                rows.append(row)
            for i in range(SEGS):
                p, q = rows[i], rows[(i + 1) % SEGS]
                for j in range(len(ring)):
                    k = (j + 1) % len(ring)
                    f = bm.faces.new((p[j], p[k], q[k], q[j]))
                    f.material_index = mat
                    f.smooth = not (ring[j][0] > .39 and ring[k][0] > .39)
                    f.normal_update()
            new = [f for r in rows for v in r for f in v.link_faces]
            bmesh.ops.recalc_face_normals(bm, faces=list(set(new)))
        return len(found)
    return work(ob, todo)


def soiled(ob):
    """Thin dark stalks; and in a stall, a damp patch of trodden straw under each heap."""
    from hay_bales import stalk
    from straw_bed import PALE

    def todo(bm, uv, names, slot):
        from mathutils import Vector
        slats = [p for k in ("br_soiled", "hay") for p in parts(bm, names, k) if len(p) == 6]
        thick = [p for p in slats if min(e.calc_length() for f in p for e in f.edges) > .0045 or max(f.calc_area() for f in p) > .0045 * .36]
        for p in thick:
            stalk(p, uv, p[0].material_index, .0042)
        if ob.name.startswith("StallMuck") and thick:
            rnd, heaps = random.Random(7), []
            for p in parts(bm, names, "br_dung"):
                c = sum((f.calc_center_median() for f in p), Vector()) / len(p)
                for h in heaps:
                    if (h[0] / h[1] - c).length < .4:
                        h[0] += c
                        h[1] += 1
                        break
                else:
                    heaps.append([c.copy(), 1])
            wet, damp, dry = slot("br_soiled"), slot("straw_damp"), slot("straw_bed")
            for p in slats:                                          # lie on the straw: 0 is the top of the bed (MuckOnStraw.cs)
                low = min(v.co.z for f in p for v in f.verts)
                for v in {v for f in p for v in f.verts}:
                    v.co.z = .003 + (v.co.z - low) * .3
                u = PALE[rnd.randrange(len(PALE))]
                for f in p:
                    f.material_index = damp
                    for l in f.loops:
                        l[uv].uv = u
            for s, n in heaps:
                c, lobe = s / n, [rnd.uniform(0, 6.3) for _ in range(3)]
                # two ragged rags of trodden straw, the darker one on top; each ends in straw points, and dips under at the tips
                for mat, size, top in ((damp, .27, .002), (wet, .17, .005)):
                    N = 26
                    grid = []
                    for share, z in ((.34, top), (.68, top)):
                        grid.append([])
                        for i in range(N):
                            t = 2 * math.pi * (i + .5) / N
                            r = size * share * (1 + .2 * math.sin(2 * t + lobe[0]) + .14 * math.sin(3 * t + lobe[1]))
                            grid[-1].append(bm.verts.new((c.x + r * math.cos(t), c.y + r * math.sin(t), z + rnd.uniform(-.001, .001))))
                    mid = bm.verts.new((c.x, c.y, top + .001))
                    faces = [bm.faces.new((mid, grid[0][i], grid[0][(i + 1) % N])) for i in range(N)]
                    faces += [bm.faces.new((grid[0][i], grid[1][i], grid[1][(i + 1) % N], grid[0][(i + 1) % N])) for i in range(N)]
                    for i in range(N):                               # the points
                        a, b = grid[1][i].co, grid[1][(i + 1) % N].co
                        for k in range(3):
                            p, q = a.lerp(b, k / 3), a.lerp(b, (k + 1) / 3)
                            o = ((p + q) / 2 - c)
                            o.z = 0
                            turn = rnd.uniform(-.7, .7)
                            o = Vector((o.x * math.cos(turn) - o.y * math.sin(turn), o.x * math.sin(turn) + o.y * math.cos(turn), 0)).normalized()
                            e = (p + q) / 2 + o * rnd.uniform(.02, .34) * size
                            e.z = -.003
                            faces.append(bm.faces.new([bm.verts.new(x) for x in (p, e, q)]))
                    for f in faces:
                        f.normal_update()
                        if f.normal.z < 0:
                            f.normal_flip()
                        f.material_index, f.smooth = mat, False
                        for l in f.loops:
                            l[uv].uv = (l.vert.co.x, l.vert.co.y)     # the bed's own scale: 1 m to the picture
                for k in range(34):                                  # dry and damp straws lying across the edges
                    t, r = rnd.uniform(0, 6.283), .27 * rnd.uniform(.35, 1.1)
                    p, d, half = Vector((c.x + r * math.cos(t), c.y + r * math.sin(t), .006)), rnd.uniform(0, 6.283), rnd.uniform(.03, .075)
                    d = Vector((math.cos(d), math.sin(d), 0))
                    a = Vector((-d.y, d.x, 0)) * .0018
                    f = bm.faces.new([bm.verts.new(x) for x in (p - d * half - a, p + d * half - a, p + d * half + a, p - d * half + a)])
                    f.normal_update()
                    if f.normal.z < 0:
                        f.normal_flip()
                    f.material_index = (dry, dry, damp)[k % 3]
                    u = PALE[rnd.randrange(len(PALE))]
                    for l in f.loops:
                        l[uv].uv = u
        return len(thick)
    return work(ob, todo)


def slab(ob):
    """The pump's slab: worn edges, and the picture at its real size."""
    def todo(bm, uv, names, slot):
        import bmesh
        found = [p for p in parts(bm, names, "pump_pad") if len(p) == 6]
        for part in found:
            edges = [e for e in {e for f in part for e in f.edges} if max(v.co.z for v in e.verts) > .05]
            made = bmesh.ops.bevel(bm, geom=edges, offset=.014, segments=2, affect='EDGES', profile=.5)
            bm.normal_update()
            for f in {f for p in parts(bm, names, "pump_pad") for f in p}:
                n = [abs(c) for c in f.normal]
                k = n.index(max(n))
                for l in f.loops:                                            # inside one panel of the picture, clear of its joints
                    c = l.vert.co
                    a, b = (c.y, c.z) if k == 0 else (c.x, c.z) if k == 1 else (c.x, c.y)
                    l[uv].uv = a / 1.75 + .25, b / 1.75 + .25
        return len(found)
    return work(ob, todo)


def rim(ob):
    """A rolled rim round the trough's top edge, in place of a flat strip."""
    def todo(bm, uv, names, slot):
        import bmesh
        from mathutils import Vector
        flat = [f for f in bm.faces if names[f.material_index] == "trough_rim" and f.normal.z > .9 and len(f.verts) == 4]
        if len(flat) != 22:
            return 0
        mat, high = flat[0].material_index, flat[0].verts[0].co.z
        mids = sorted((tuple(f.calc_center_median()) for f in flat), key=lambda c: math.atan2(c[1], c[0]))
        out = {}
        for f in flat:
            for v in f.verts:
                out.setdefault((round(v.co.x, 3), round(v.co.y, 3)), v.co.copy())
        bmesh.ops.delete(bm, geom=flat, context='FACES')
        # the corners between faces, outer and inner, averaged by angle
        pts = sorted(out.values(), key=lambda c: math.atan2(c.y, c.x))
        pairs, used = [], set()
        for i, p in enumerate(pts):
            if i in used:
                continue
            j = min((k for k in range(len(pts)) if k != i and k not in used), key=lambda k: (pts[k] - p).length)
            used |= {i, j}
            pairs.append((p + pts[j]) / 2)
        pairs.sort(key=lambda c: math.atan2(c.y, c.x))
        n, rows, sides, r = len(pairs), [], 8, .019
        for i, c in enumerate(pairs):
            t = (pairs[(i + 1) % n] - pairs[i - 1]).normalized()
            side = Vector((t.y, -t.x, 0))
            rows.append([bm.verts.new(c + side * r * math.cos(a) + Vector((0, 0, r * .9 * math.sin(a) - .004))) for a in [2 * math.pi * k / sides for k in range(sides)]])
        for i in range(n):
            p, q = rows[i], rows[(i + 1) % n]
            for k in range(sides):
                f = bm.faces.new((p[k], q[k], q[(k + 1) % sides], p[(k + 1) % sides]))
                f.material_index, f.smooth = mat, True
        bmesh.ops.recalc_face_normals(bm, faces=list({f for row in rows for v in row for f in v.link_faces}))
        return n
    return work(ob, todo)


def door(ob):
    from barn_shell import trim
    from stall_boards import islands
    from sale_barn_shell import paint

    def todo(bm, uv, names, slot):
        if "porch_wood" not in names:
            return 0
        white, rnd = names.index("trim_white"), random.Random(5)
        n = trim(bm, {white}, islands)
        boards = parts(bm, names, "trim_white")
        slant = [p for p in boards if max(e.calc_length() for f in p for e in f.edges) > 1.5]
        for p in slant:                                                      # the brace lies behind the two rails
            vs = {v for f in p for v in f.verts}
            mid = sum(v.co.y for v in vs) / len(vs)
            for v in vs:
                v.co.y -= math.copysign(.004, mid)
        for p in boards:
            for f in p:
                paint(f, uv, rnd)
        return 1 + n
    done = work(ob, todo)
    return (done or 0) and done + (beams(ob) or 0)


MODELS = (("WashRack", (beams,)), ("JunkPileA", (tires, planks)), ("JunkPileB", (tires, planks)), ("JunkPileC", (tires, planks)), ("StallMuck", (soiled,)),
          ("WheelbarrowMuck", (soiled,)), ("BarnRooms", (soiled, beams)), ("WaterPump", (slab,)), ("WaterTrough", (rim,)), ("LeanToDoor", (door,)))


def dress(name, obs):
    """What a builder calls on its finished objects before it exports `name`."""
    return sum(job(ob) or 0 for job in dict(MODELS)[name] for ob in obs)


if __name__ == "__main__":
    import bpy
    for name, jobs in MODELS:
        path = os.path.join(os.path.abspath(sys.argv[1]), "Models", name + ".fbx")
        bpy.ops.wm.read_factory_settings(use_empty=True)
        bpy.ops.import_scene.fbx(filepath=path)
        obs, done = [o for o in bpy.context.scene.objects if o.type == 'MESH'], 0
        for ob in obs:
            bpy.ops.object.select_all(action='DESELECT')
            ob.select_set(True)
            bpy.context.view_layer.objects.active = ob
            bpy.ops.object.transform_apply(location=False, rotation=True, scale=True)
            if not ob.name.startswith("HayBale"):
                done += sum(job(ob) or 0 for job in jobs)
        print("RESULT", name, "changed", done, "faces", sum(len(o.data.polygons) for o in obs))
        if not done:
            continue
        for o in obs:
            o.select_set(True)
        bpy.ops.export_scene.fbx(filepath=path, use_selection=True, apply_scale_options='FBX_SCALE_ALL', bake_space_transform=True,
                                 object_types={'MESH'}, mesh_smooth_type='FACE', path_mode='STRIP', embed_textures=False, add_leaf_bones=False)
