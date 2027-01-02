"""A coat hanging on a hook, made the way cloth really falls (B2505): its front and back are cut flat and sewn at the shoulders, sides and
sleeves, then Blender's cloth solver lets it drop from the hook's tip against the wall.  Used by build_house_things.py.
The hook's tip is the origin, +y is toward the wall, whose face is at y = wall."""
import bpy, math, random
from mathutils import Matrix, Vector
from mathutils.geometry import delaunay_2d_cdt


def _line(a, b, step):
    n = max(1, round(math.dist(a, b) / step))
    return [(a[0] + (b[0] - a[0]) * k / n, a[1] + (b[1] - a[1]) * k / n) for k in range(n)]


def _inside(p, poly):
    hit = False
    for (x0, y0), (x1, y1) in zip(poly, poly[1:] + poly[:1]):
        if (y0 > p[1]) != (y1 > p[1]) and p[0] < (x1 - x0) * (p[1] - y0) / (y1 - y0) + x0:
            hit = not hit
    return hit


def _panel(corners, step, rnd):
    """Corner points [(x, z)] to points and triangles; the edge points come first, in order."""
    edge = []
    for a, b in zip(corners, corners[1:] + corners[:1]):
        edge += _line(a, b, step)
    pts = list(edge)
    x0, x1 = min(p[0] for p in edge), max(p[0] for p in edge)
    z0, z1 = min(p[1] for p in edge), max(p[1] for p in edge)
    row, z = 0, z0
    while z < z1:
        x = x0 + (step / 2 if row % 2 else 0)
        while x < x1:
            p = (x + rnd.uniform(-.12, .12) * step, z + rnd.uniform(-.12, .12) * step)
            if _inside(p, edge) and min(math.dist(p, q) for q in edge) > step * 0.55:
                pts.append(p)
            x += step
        row, z = row + 1, z + step * 0.866
    v, _, f, *_ = delaunay_2d_cdt([Vector(p) for p in pts], [], [list(range(len(edge)))], 1, 1e-6)
    return [tuple(p) for p in v], [tuple(q) for q in f]


def hung_coat(name, cloth, lining, button, long=1.05, chest=0.275, sleeve=0.58, wall=0.077, seed=1, buttons=4, step=0.026, tris=3000, frames=170):
    rnd = random.Random(seed)
    neck, sh, pit = (0.082, 0.0), (chest * 0.90, -0.055), (chest, -0.35)
    d = (math.cos(math.radians(62)), -math.sin(math.radians(62)))
    cuff = (sh[0] + d[0] * sleeve, sh[1] + d[1] * sleeve)
    cuff2 = (cuff[0] + d[1] * 0.145, cuff[1] - d[0] * 0.145)
    hem = (chest * 1.20, -long)
    right = [neck, sh, cuff, cuff2, pit, hem]
    left = [(-x, z) for x, z in right]
    back = [(0.0, -0.006)] + right + [(0.0, -long - 0.01)] + left[::-1]
    fr = [neck, sh, cuff, cuff2, pit, hem, (-0.012, -long), (-0.012, -0.20)]                     # the front's two halves meet at the middle, a V at the neck
    sewn = ((neck, sh), (sh, cuff), (cuff2, pit), (pit, hem))
    verts, uvs, faces = [], [], []
    seams = {}

    def depth(p):                                                                 # how far the coat bulges, none at a seam
        q = Vector(p if p[0] >= 0 else (-p[0], p[1]))
        near = 9.0
        for a, b in sewn:
            a, b = Vector(a), Vector(b)
            t = max(0, min(1, (q - a).dot(b - a) / (b - a).length_squared))
            near = min(near, (q - a - (b - a) * t).length)
        return min(0.055, 0.5 * near), near < 1e-5

    for poly, side, flip in ((back, 1, False), (fr, -1, False), ([(-x, z) for x, z in fr][::-1], -1, True)):
        pts, fs = _panel(poly, step, random.Random(seed + 3 + side))
        at = []
        for p in pts:
            y, on = depth(p)
            k = (round(p[0], 4), round(p[1], 4))
            if on and k in seams:
                at.append(seams[k])
                continue
            at.append(len(verts))
            if on:
                seams[k] = len(verts)
            verts.append((p[0], side * y * (0.7 if side > 0 else 1.0) + (-0.006 if flip else 0), p[1]))
            uvs.append((p[0] + (0.9 if side < 0 else 0), p[1]))
        for f in fs:
            f = [at[i] for i in f]
            a, b, c = (Vector(verts[i]) for i in f[:3])
            if ((b - a).cross(c - a).y > 0) != (side > 0):
                f = f[::-1]
            faces.append(f)
    nb = len(verts)
    # the collar: up from the neck, over and down outside it, in one strip
    rim = [(-0.045 - 0.0, -0.118), (-0.064, -0.06), (-0.082, 0.0), (-0.055, -0.003), (-0.028, -0.005), (0.0, -0.006), (0.028, -0.005), (0.055, -0.003), (0.082, 0.0), (0.064, -0.06), (0.045, -0.118)]
    rim3 = []
    for k, (x, z) in enumerate(rim):
        front = k < 2 or k > 8
        y, on = depth((x, z))
        rim3.append(Vector((x, (-1.0 if front else 0.7) * y, z)))
    dens = []
    for a, b in zip(rim3, rim3[1:]):
        dens += [a.lerp(b, t / 2) for t in range(2)]
    dens.append(rim3[-1])
    mid = Vector((0, 0, 0))
    strips = []
    for j, (up, outw) in enumerate(((0.0, 0.0), (0.030, 0.002), (0.040, 0.012), (0.018, 0.024), (-0.014, 0.034), (-0.040, 0.042))):
        r = []
        for k, p in enumerate(dens):
            o = Vector((p.x, p.y, 0))
            o = o.normalized() if o.length > 0.01 else Vector((0, 1, 0))
            e = min(1.0, 0.35 + min(k, len(dens) - 1 - k) / 4)
            r.append(len(verts))
            verts.append(tuple(p + Vector((0, 0, up * (e if up > 0 else 1))) + o * outw))
            uvs.append((1.9 + 0.022 * k, 0.03 * j))
        strips.append(r)
    for a, b in zip(strips, strips[1:]):
        for k in range(len(a) - 1):
            faces += [(a[k], a[k + 1], b[k + 1]), (a[k], b[k + 1], b[k])]
    me = bpy.data.meshes.new(name)
    me.from_pydata(verts, [], faces)
    ob = bpy.data.objects.new(name, me)
    bpy.context.scene.collection.objects.link(ob)
    # each collar foot is sewn to the nearest point of the coat's neck
    import bmesh
    bm = bmesh.new()
    bm.from_mesh(me)
    uv = bm.loops.layers.uv.new("UVMap")
    for f in bm.faces:
        for l in f.loops:
            l[uv].uv = uvs[l.vert.index]
    bm.verts.ensure_lookup_table()
    edge = [v for v in bm.verts if v.index < nb and v.is_boundary and v.co.z > -0.20]
    weld = {bm.verts[i]: min(edge, key=lambda e: (e.co - bm.verts[i].co).length) for i in strips[0]}
    bmesh.ops.weld_verts(bm, targetmap=weld)
    bm.to_mesh(me)
    bm.free()
    g = ob.vertex_groups.new(name="pin")
    top = sorted(me.vertices, key=lambda v: (v.co - Vector((0, 0.004, -0.006))).length)[:1]
    hold = [v.index for v in me.vertices if (v.co - top[0].co).length < 0.017]
    g.add(hold, 1.0, 'REPLACE')
    w = bpy.data.objects.new("wall", bpy.data.meshes.new("wall"))
    w.data.from_pydata([(-2, wall, -3), (2, wall, -3), (2, wall, 1), (-2, wall, 1), (-2, wall + .3, -3), (2, wall + .3, -3), (2, wall + .3, 1), (-2, wall + .3, 1)], [],
                       [(0, 1, 2, 3), (7, 6, 5, 4), (0, 4, 5, 1), (1, 5, 6, 2), (2, 6, 7, 3), (3, 7, 4, 0)])
    bpy.context.scene.collection.objects.link(w)
    w.modifiers.new("c", 'COLLISION')
    w.collision.thickness_outer = 0.004
    c = ob.modifiers.new("cloth", 'CLOTH')
    s = c.settings
    s.vertex_group_mass, s.quality, s.mass = "pin", 10, 0.35
    s.tension_stiffness = s.compression_stiffness = 40
    s.shear_stiffness, s.bending_stiffness, s.air_damping = 12, 1.6, 2.0
    s.bending_damping = 1.0
    k = c.collision_settings
    k.use_self_collision, k.self_distance_min, k.distance_min, k.collision_quality = True, 0.007, 0.006, 4
    c.point_cache.frame_start, c.point_cache.frame_end = 1, frames
    sc = bpy.context.scene
    sc.frame_start, sc.frame_end = 1, frames
    for f in range(1, frames + 1):
        sc.frame_set(f)
    ev = ob.evaluated_get(bpy.context.evaluated_depsgraph_get())
    me2 = bpy.data.meshes.new_from_object(ev)
    at = [Vector(v.co) for v in me2.vertices]                                     # buttons down one front edge, where the cloth came to rest
    nm = [Vector(v.normal) for v in me2.vertices]
    spots = []
    for k in range(buttons):
        z = -0.24 - k * (0.56 * long) / max(1, buttons - 1)
        i = min((i for i in range(nb) if uvs[i][0] > 0.9 and abs(uvs[i][0] - 0.9) < 0.3), key=lambda i: abs(uvs[i][0] - 0.9 - 0.045) + abs(uvs[i][1] - z))
        spots.append((at[i], nm[i]))
    bpy.data.objects.remove(w)
    bpy.data.objects.remove(ob)
    o2 = bpy.data.objects.new(name, me2)
    sc.collection.objects.link(o2)
    me2.materials.clear()
    for mm in (cloth, lining):
        me2.materials.append(bpy.data.materials.get(mm) or bpy.data.materials.new(mm))
    bpy.context.view_layer.objects.active = o2
    for kind, kw in (("SMOOTH", dict(factor=0.5, iterations=2)), ("DECIMATE", dict(ratio=min(1.0, tris / 2.15 / len(me2.polygons)))), ("SOLIDIFY", dict(thickness=0.005, offset=-1, material_offset=1, material_offset_rim=0))):
        md = o2.modifiers.new(kind, kind)
        for a, b in kw.items():
            setattr(md, a, b)
        bpy.ops.object.modifier_apply({"object": o2}, modifier=md.name) if bpy.app.version < (4, 0) else None
    if bpy.app.version >= (4, 0):
        m3 = bpy.data.meshes.new_from_object(o2.evaluated_get(bpy.context.evaluated_depsgraph_get()))
        o2.modifiers.clear()
        o2.data = m3
    for p in o2.data.polygons:
        p.use_smooth = True
    bm = bmesh.new()
    bm.from_mesh(o2.data)
    o2.data.materials.append(bpy.data.materials.get(button) or bpy.data.materials.new(button))
    for p, n in spots:
        q = n.to_track_quat('Z', 'Y').to_matrix().to_4x4()
        for f in {f for v in bmesh.ops.create_cone(bm, cap_ends=True, segments=10, radius1=0.0125, radius2=0.010, depth=0.006, matrix=Matrix.Translation(p + n * 0.003) @ q)["verts"] for f in v.link_faces}:
            f.material_index = 2
    bm.to_mesh(o2.data)
    bm.free()
    return o2


if __name__ == "__main__":                                                        # python3 Tools/blender/hanging_coat.py: the two coats the towns' models hang up (build_town_art.py's _hung_coat)
    import json, os
    bpy.ops.wm.read_factory_settings(use_empty=True)
    shapes = []
    for s, l in ((3, 1.10), (8, 0.92)):
        o = hung_coat("coat", "cloth", "lining", "button", long=l, chest=0.26, wall=0.08, seed=s, tris=1700)
        uv = o.data.uv_layers.active.data
        shapes.append({"long": l, "wide": 0.52, "at": [[round(c, 4) for c in v.co] for v in o.data.vertices],
                       "faces": [[p.material_index] + list(p.vertices) for p in o.data.polygons],
                       "uv": [[round(c, 3) for i in p.loop_indices for c in uv[i].uv] for p in o.data.polygons]})
        print("RESULT", len(o.data.polygons))
    json.dump(shapes, open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "../world/hung_coats.json"), "w"), separators=(",", ":"))
