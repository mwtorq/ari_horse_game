"""The stall gate, built like a real one (B1984): a mortised frame, seven upright boards set into it, a brace on each side,
double strap hinges on pins at the post, and a sliding bolt. It was six plain boxes whose corners shared one surface.

    python3 -I Tools/blender/stall_gate.py Assets/Ranch/Art            makes Models/StallGate.fbx again in place

build_env.py calls dress() itself. The leaf keeps its place and size: hinge at the origin, 8 cm to 1.35 m along -Y,
26 cm to 1.44 m up (RanchSceneBuilder.AddGateLeaf). Both sides look alike, because the gates of the two rows face opposite ways.
"""
import math, os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

G0, G1, LOW, HIGH = .08, 1.35, .26, 1.44
WIDE, THICK = .12, .05
ROWS = (1.5, 2.5, 4.5, 6.5, 7.5, 9.5)            # boards of the stall_boards picture (20 cm each) without a joint


def plank(g, a, b, across, size, edge=.003, cut=None):
    """One sawn board from a to b. across: its wide direction; size: (width, thickness); cut: axis its ends are square to.
    Every face comes from the same board of the picture, so the edges match the front."""
    from mathutils import Vector
    from ranch_gear import rect
    a, b = Vector(a), Vector(b)
    t = (b - a).normalized()
    w = Vector(across)
    w = (w - t * w.dot(t)).normalized()
    d = t.cross(w)
    row, slide = g.rnd.choice(ROWS) * .2, g.rnd.random() * 2
    sec = rect(size[0] / 2, size[1] / 2, edge)

    def ring(p):
        out = []
        for x, y in sec:
            q = p + w * x + d * y
            if cut:
                c = Vector(cut)
                q += t * ((p - q).dot(c) / t.dot(c))
            out.append(q)
        return out
    A, B = ring(a), ring(b)
    spot = lambda q: ((q - a).dot(t) + slide, row + (q - a).dot(w) * .85 + (q - a).dot(d) * .2)
    n = len(sec)
    for j in range(n):
        k = (j + 1) % n
        pts = [A[j], A[k], B[k], B[j]]
        g.face([g.bm.verts.new(p) for p in pts], "stall_boards", False, [(u / 2, v / 2) for u, v in map(spot, pts)])
    for pts in (A[::-1], B):                     # end grain: a short, squeezed piece of the same board
        g.face([g.bm.verts.new(p) for p in pts], "stall_boards", False, [((slide + (p - a).dot(d) * .3) / 2, (row + (p - a).dot(w) * .85) / 2) for p in pts])


def gate(g):
    iron = "metal_dark"
    inside = (G0 + WIDE, G1 - WIDE, LOW + WIDE, HIGH - WIDE)
    for y in (G0 + WIDE / 2, G1 - WIDE / 2):
        plank(g, (0, -y, LOW), (0, -y, HIGH), (0, 1, 0), (WIDE, THICK), .004)
    for z in (LOW + WIDE / 2, HIGH - WIDE / 2):
        plank(g, (0, -inside[0], z), (0, -inside[1], z), (0, 0, 1), (WIDE, THICK - .002), .004)
    n, step = 7, (inside[1] - inside[0]) / 7
    for i in range(n):
        y = inside[0] + step * (i + .5)
        plank(g, (0, -y, inside[2]), (0, -y, inside[3]), (0, 1, 0), (step, .020 + .0015 * (i % 2)), .0035)
    # braces, from the bottom at the hinge up to the latch, lying on the boards inside the frame
    half = .05
    dy, dz = inside[1] - inside[0], inside[3] - inside[2]
    lift = half * math.hypot(dy, dz) / dy        # the brace's own height where it is cut
    for _ in range(8):
        lift = half * math.hypot(dy, dz - 2 * lift) / dy
    for s in (-1, 1):
        plank(g, (s * .0165, -inside[0], inside[2] + lift), (s * .0165, -inside[1], inside[3] - lift), (0, 0, 1), (2 * half, .012), .002, (0, 1, 0))
        for y, z in ((inside[0] + .05, inside[2] + lift + .05), (inside[0] + .05, inside[2] + lift + .01), (inside[1] - .05, inside[3] - lift - .05), (inside[1] - .05, inside[3] - lift - .01)):
            g.bolt((s * .0222, -y, z), (s, 0, 0), .005, iron)
    # double strap hinges: a strap on each side of the rail, both closed around a pin at the post
    for z in (LOW + WIDE / 2, HIGH - WIDE / 2):
        g.lathe([(0, -.03), (.017, -.03), (.019, -.028), (.019, .028), (.017, .03), (0, .03)], (0, -.021, z), (0, 0, 1), iron, 14)
        g.lathe([(0, .03), (.008, .03), (.008, .046), (.005, .05), (0, .05)], (0, -.021, z), (0, 0, 1), iron, 10)
        for s in (-1, 1):
            path = [(s * .0165, -.021, z), (s * .0215, -.045, z), (s * .0275, -.075, z), (s * .0275, -.2, z), (s * .0275, -.33, z)]
            size = [(.005, .05), (.005, .05), (.005, .048), (.005, .042), (.005, .036)]
            for k in range(1, 6):                # a rounded tip
                a = math.radians(18 * k)
                path.append((s * .0275, -.33 - .018 * math.sin(a), z))
                size.append((.005, max(.036 * math.cos(a), .004)))
            g.sweep(path, size, iron, 10, 8)
            for y in (.1, .19, .28):
                g.bolt((s * .03, -y, z), (s, 0, 0), .0085, iron)
    # a sliding bolt on the latch post, on each side
    for s in (-1, 1):
        x, z = s * .0262, .95
        g.box((x, -(G1 - .06), z), (.003, .09, .052), iron, .001)
        g.rod((s * .0365, -(G1 - .0655), z), (0, 1, 0), .0065, .125, iron, 10, .0015)
        for y in (G1 - .032, G1 - .088):         # the two loops the rod slides in
            arc = [(x, -y, z - .015)] + [(x + s * (.008 + .0115 * math.sin(a)), -y, z - .015 * math.cos(a)) for a in (math.radians(36 * k + 18) for k in range(5))] + [(x, -y, z + .015)]
            g.sweep(arc, (.011, .0035), iron, 8, 4)
        g.sweep([(s * .0365, -(G1 - .06), z), (s * .052, -(G1 - .06), z - .004), (s * .06, -(G1 - .06), z - .016), (s * .061, -(G1 - .06), z - .034)], (.009, .009), iron, 2, 8)
        for y in (G1 - .02, G1 - .1):
            for h in (-.02, .02):
                g.bolt((s * .0277, -y, z + h), (s, 0, 0), .0035, iron)


def dress(ob):
    from ranch_gear import Gear
    from yard_props import work

    def todo(bm, uv, names, slot):
        import bmesh
        bmesh.ops.delete(bm, geom=list(bm.verts), context='VERTS')
        gate(Gear(bm, uv, slot))
        bmesh.ops.dissolve_degenerate(bm, edges=[e for e in bm.edges if e.calc_length() < 3e-4], dist=3e-4)
        return len(bm.faces)
    return work(ob, todo)


if __name__ == "__main__":
    import bpy
    path = os.path.join(os.path.abspath(sys.argv[1]), "Models", "StallGate.fbx")
    bpy.ops.wm.read_factory_settings(use_empty=True)
    bpy.ops.import_scene.fbx(filepath=path)
    ob = next(o for o in bpy.context.scene.objects if o.type == 'MESH')
    bpy.ops.object.select_all(action='DESELECT')
    ob.select_set(True)
    bpy.context.view_layer.objects.active = ob
    bpy.ops.object.transform_apply(location=False, rotation=True, scale=True)
    print("RESULT StallGate faces", len(ob.data.polygons), "to", dress(ob))
    V = [ob.matrix_world @ v.co for v in ob.data.vertices]
    print("size", [(round(min(v[i] for v in V), 3), round(max(v[i] for v in V), 3)) for i in range(3)], "materials", [m.name for m in ob.data.materials])
    bpy.ops.export_scene.fbx(filepath=path, use_selection=True, apply_scale_options='FBX_SCALE_ALL', bake_space_transform=True,
                             object_types={'MESH'}, mesh_smooth_type='FACE', path_mode='STRIP', embed_textures=False, add_leaf_bones=False)
