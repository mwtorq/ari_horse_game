"""The town's two stall doors, built like real ones (B1984): the gate of the stall beside each place to stay (LodgingStallGate)
and the doors of the box stalls in the City Horse Market, the Equestrian Center and the City Arena (StallDoor). Both were plain boxes.

    python3 -I Tools/blender/town_stall_gates.py Assets/World/Art/Models/Town        makes both models

build_town_art.py's lodging_stall_gate() calls lodging() itself. WorldTown.StallGates.cs takes StallDoor's shape for every
city stall, stretched to that stall's own width, and draws its plain boxes farther away.
LodgingStallGate: origin on the hinge line, leaf along -X for 1.21 m. StallDoor: leaf along -Y (Unity +Z), for a 1.33 m place.
"""
import math, os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from stall_gate import latch, plank, strap


def bars(g, y0, y1, n, z0, z1, r, mat):
    for k in range(n):
        y = y0 + (y1 - y0) * (k + .5) / n
        g.lathe([(r, z0), (r, z1)], (0, -y, 0), (0, 0, 1), mat, 8, True)


def lodging_leaf(g):
    """A timber frame around gray boards with a brace, iron bars over a middle rail, strap hinges and a sliding bolt."""
    wood, iron = "t_stallframe", "t_iron"
    a, b, t = .04, 1.21, .06
    w = .09
    for y in (a + w / 2, b - w / 2):
        plank(g, (0, -y, .07), (0, -y, 2.19), (0, 1, 0), (w, t), .004, None, wood)
    for z, h in ((.12, .1), (1.33, .1), (2.145, .09)):
        plank(g, (0, -a - w, z), (0, -b + w, z), (0, 0, 1), (h, t - .002), .004, None, wood)
    y0, y1, z0, z1 = a + w, b - w, .17, 1.28
    n = 6
    step = (y1 - y0) / n
    for k in range(n):
        y = y0 + step * (k + .5)
        plank(g, (0, -y, z0), (0, -y, z1), (0, 1, 0), (step - .003, .022), .003, None, "t_stallboard_new" if k == 3 else "t_stallboard")
    half, lift = .042, .05
    for _ in range(8):
        lift = half * math.hypot(y1 - y0, z1 - z0 - 2 * lift) / (y1 - y0)
    for s in (-1, 1):
        plank(g, (s * .019, -y0, z0 + lift), (s * .019, -y1, z1 - lift), (0, 0, 1), (2 * half, .016), .002, (0, 1, 0), wood)
        for y, z in ((y0 + .045, z0 + lift + .05), (y0 + .045, z0 + lift + .015), (y1 - .045, z1 - lift - .05), (y1 - .045, z1 - lift - .015)):
            g.bolt((s * .0268, -y, z), (s, 0, 0), .005, iron)
    bars(g, y0, y1, 9, 1.38, 2.1, .0095, iron)
    for z in (.12, 2.145):
        strap(g, z, t / 2, .024, .36, iron, .015)
    latch(g, b, 1.18, t / 2, iron)


def door_leaf(g):
    """A welded steel frame around tongue and groove boards, round bars above, strap hinges, a sliding bolt and a card holder."""
    steel, iron = "t_iron", "g_black"
    a, b, t = .04, 1.265, .05
    for y in (a + t / 2, b - t / 2):
        g.box((0, -y, 1.13), (t, t, 2.18), steel, .005)
    y0, y1 = a + t, b - t
    for z in (.065, 1.195, 2.195):
        g.box((0, -(y0 + y1) / 2, z), (t - .002, y1 - y0, t), steel, .005)
    n = 8
    step = (y1 - y0) / n
    for k in range(n):
        y = y0 + step * (k + .5)
        plank(g, (0, -y, .09), (0, -y, 1.17), (0, 1, 0), (step, .03 + .001 * (k % 2)), .004, None, "t_wood")
    bars(g, y0, y1, 9, 1.22, 2.17, .0095, steel)
    for z in (.3, 1.0, 1.9):                     # lugs welded to the frame, closed around pins at the post
        g.lathe([(0, -.045), (.015, -.045), (.017, -.043), (.017, .043), (.015, .045), (0, .045)], (0, -.02, z), (0, 0, 1), iron, 12)
        g.box((0, -.036, z), (.012, .016, .07), iron, .002)
    latch(g, b + .006, 1.195, t / 2, iron)
    for s in (-1, 1):                            # the card with the horse's name, in a steel holder on the boards
        y, z = (y0 + y1) / 2, .99
        g.box((s * .0165, -y, z), (.003, .22, .13), iron, .001)
        g.box((s * .019, -y, z), (.0015, .196, .106), "t_white", .0004)
        for h, size in ((-.06, (.006, .22, .01)), (.06, (.006, .22, .01))):
            g.box((s * .019, -y, z + h), size, iron, .0015)
        for q in (-.105, .105):
            g.box((s * .019, -y + q, z), (.006, .01, .13), iron, .0015)


def make(ob, leaf, turn=0.0):
    """Gives the object this leaf in place of whatever it held."""
    import bmesh
    from mathutils import Matrix
    from ranch_gear import Gear
    from yard_props import work

    def todo(bm, uv, names, slot):
        bmesh.ops.delete(bm, geom=list(bm.verts), context='VERTS')
        leaf(Gear(bm, uv, slot))
        bmesh.ops.dissolve_degenerate(bm, edges=[e for e in bm.edges if e.calc_length() < 3e-4], dist=3e-4)
        if turn:
            bmesh.ops.transform(bm, matrix=Matrix.Rotation(turn, 4, 'Z'), verts=list(bm.verts))
        return len(bm.faces)
    return work(ob, todo)


def lodging(ob):
    return make(ob, lodging_leaf, -math.pi / 2)


def door(ob):
    return make(ob, door_leaf)


if __name__ == "__main__":
    import bpy
    for name, fill in (("LodgingStallGate", lodging), ("StallDoor", door)):
        bpy.ops.wm.read_factory_settings(use_empty=True)
        ob = bpy.data.objects.new(name, bpy.data.meshes.new(name))
        bpy.context.scene.collection.objects.link(ob)
        faces = fill(ob)
        V = [v.co for v in ob.data.vertices]
        print("RESULT", name, faces, "faces", sum(len(p.vertices) - 2 for p in ob.data.polygons), "tris", [(round(min(v[i] for v in V), 3), round(max(v[i] for v in V), 3)) for i in range(3)], [m.name for m in ob.data.materials])
        ob.select_set(True)
        bpy.context.view_layer.objects.active = ob
        bpy.ops.export_scene.fbx(filepath=os.path.join(os.path.abspath(sys.argv[1]), name + ".fbx"), use_selection=True, apply_scale_options='FBX_SCALE_ALL',
                                 bake_space_transform=True, object_types={'MESH'}, mesh_smooth_type='FACE', path_mode='STRIP', embed_textures=False, add_leaf_bones=False)
