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


def _barn(rnd):
    row, slide = rnd.choice(ROWS) * .2, rnd.random() * 2
    return lambda along, over: ((along + slide) / 2, (row + over) / 2)


def _town(rnd):
    """town_wood_diff.jpg, 2 m wide: a board's middle and the joint it starts at, in 800ths of the picture."""
    y, joint = rnd.choice(((55, 0), (155, 296), (248, 568), (508, 688), (679, 512), (418, 438)))
    return lambda along, over: (joint / 800 + .01 + (along * .85) / 2, 1 - y / 800 + over / 2)


def _gray(tile):
    def make(rnd):
        k, slide = (rnd.randrange(5) + .5) / 5, rnd.random()
        return lambda along, over: (k + over / tile, along / tile + slide)
    return make


PICTURES = {"stall_boards": _barn, "t_wood": _town, "t_stallboard": _gray(1.0), "t_stallboard_new": _gray(1.0), "t_stallframe": _gray(2.0)}


def plank(g, a, b, across, size, edge=.003, cut=None, mat="stall_boards"):
    """One sawn board from a to b. across: its wide direction; size: (width, thickness); cut: axis its ends are square to.
    Every face comes from the same board of the picture, so the edges match the front."""
    from mathutils import Vector
    from ranch_gear import rect
    a, b = Vector(a), Vector(b)
    t = (b - a).normalized()
    w = Vector(across)
    w = (w - t * w.dot(t)).normalized()
    d = t.cross(w)
    pic = PICTURES[mat](g.rnd)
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
    spot = lambda q: pic((q - a).dot(t), (q - a).dot(w) * .85 + (q - a).dot(d) * .2)
    n = len(sec)
    for j in range(n):
        k = (j + 1) % n
        pts = [A[j], A[k], B[k], B[j]]
        g.face([g.bm.verts.new(p) for p in pts], mat, False, [spot(p) for p in pts])
    for pts in (A[::-1], B):                     # end grain: a short, squeezed piece of the same board
        g.face([g.bm.verts.new(p) for p in pts], mat, False, [pic(.1 + (p - a).dot(d) * .3, (p - a).dot(w) * .85) for p in pts])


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
    for z in (LOW + WIDE / 2, HIGH - WIDE / 2):
        strap(g, z, THICK / 2, .021, .348, iron)
    latch(g, G1, .95, THICK / 2, iron)


def strap(g, z, face, eye, tip, iron, r=.019):
    """A double strap hinge: a strap on each face of the leaf (face: half its thickness), both closed around a pin at the
    post. eye and tip: how far along the leaf they lie."""
    k = r / .019
    g.lathe([(0, -.03), (r - .002, -.03), (r, -.028), (r, .028), (r - .002, .03), (0, .03)], (0, -eye, z), (0, 0, 1), iron, 14)
    g.lathe([(0, .03), (.008 * k, .03), (.008 * k, .046), (.005 * k, .05), (0, .05)], (0, -eye, z), (0, 0, 1), iron, 10)
    x, end = face + .0025, tip - .018
    for s in (-1, 1):
        path = [(s * (r - .0025), -eye, z), (s * ((r + x) / 2 - .002), -eye - .024, z), (s * x, -eye - .054, z), (s * x, -(eye + end) / 2 - .025, z), (s * x, -end, z)]
        size = [(.005, .05), (.005, .05), (.005, .048), (.005, .042), (.005, .036)]
        for q in range(1, 6):                    # a rounded tip
            a = math.radians(18 * q)
            path.append((s * x, -end - .018 * math.sin(a), z))
            size.append((.005, max(.036 * math.cos(a), .004)))
        g.sweep(path, size, iron, 10, 8)
        for q in (.24, .52, .8):
            g.bolt((s * (x + .0025), -eye - (tip - eye) * q, z), (s, 0, 0), .0085, iron)


def latch(g, end, z, face, iron):
    """A sliding bolt at the free end of the leaf, on each face."""
    for s in (-1, 1):
        x = s * (face + .0012)
        out = s * (face + .0115)
        g.box((x, -(end - .06), z), (.003, .09, .052), iron, .001)
        g.rod((out, -(end - .0655), z), (0, 1, 0), .0065, .125, iron, 10, .0015)
        for y in (end - .032, end - .088):       # the two loops the rod slides in
            arc = [(x, -y, z - .015)] + [(x + s * (.008 + .0115 * math.sin(a)), -y, z - .015 * math.cos(a)) for a in (math.radians(36 * k + 18) for k in range(5))] + [(x, -y, z + .015)]
            g.sweep(arc, (.011, .0035), iron, 8, 4)
        g.sweep([(out, -(end - .06), z), (out + s * .0155, -(end - .06), z - .004), (out + s * .0235, -(end - .06), z - .016), (out + s * .0245, -(end - .06), z - .034)], (.009, .009), iron, 2, 8)
        for y in (end - .02, end - .1):
            for h in (-.02, .02):
                g.bolt((s * (face + .0027), -y, z + h), (s, 0, 0), .0035, iron)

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
