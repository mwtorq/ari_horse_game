"""The wooden water trough of farms, towns and the desert, built from separate boards (B1984). It was solid boxes with one
sheet of planks wrapped over sides and posts alike, so the seams of the sides ran on across the corner posts.

    python3 -I Tools/blender/town_trough.py Assets/World/Art/Models/Town        makes WaterTrough.fbx again

build_town_art.py's water_trough() calls dress() itself. Same place and size as before: 2.0 x 0.7 m, rim at 64 cm, water at 53 cm.
"""
import math, os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from stall_gate import plank

LONG, LOW, TOP, WATER = 2.0, .175, .602, .53
LEAN = math.tan(math.radians(4))


def side(z):
    """How far out the middle of a side board is, at a height."""
    return .26 + (z - .185) * LEAN


def trough(g):
    board, new, frame, iron = "t_stallboard", "t_stallboard_new", "t_stallframe", "t_iron"
    h = (TOP - LOW) / 3
    for s in (-1, 1):
        for k in range(3):
            z = LOW + h * (k + .5)
            y = s * (side(z) + .0012 * ((k * 2 + (s > 0)) % 3 - 1))       # no two boards quite flush
            plank(g, (-.96, y, z), (.96, y, z), (0, s * LEAN, 1), (h - .004, .042), .004, None, new if (s, k) == (1, 1) else board)
            plank(g, (s * .93, -side(z) + .01, z), (s * .93, side(z) - .01, z), (0, 0, 1), (h - .004, .042), .004, None, board)
        for x in (-1, 1):                         # corner posts, outside the boards
            plank(g, (x * .957, s * .291, 0), (x * .957, s * .291, .603), (1, 0, 0), (.085, .085), .006, None, frame)
            g.bolt((x * .957, s * .3335, .24), (0, s, 0), .0085, iron)
            g.bolt((x * .957, s * .3335, .5), (0, s, 0), .0085, iron)
        plank(g, (-1.02, s * .292, .62), (1.02, s * .292, .62), (0, 1, 0), (.098, .036), .007, None, frame)     # the rim: long boards, short ones between
        plank(g, (s * .962, -.2425, .619), (s * .962, .2425, .619), (1, 0, 0), (.098, .034), .006, None, frame)
    for k in range(4):
        plank(g, (-.95, -.1875 + .125 * k, .158), (.95, -.1875 + .125 * k, .158), (0, 1, 0), (.123, .03), .003, None, board)
    for x in (-.5, .5):                           # a flat iron strap under the floor and up both sides, and a bearer beside it
        out = lambda z: side(z) + .0245
        path = [(x, -out(.57), .57), (x, -out(.36), .36), (x, -out(.18), .18), (x, -out(.15) + .002, .146), (x, -out(.15) + .016, .1395), (x, 0, .1395)]
        path += [(p[0], -p[1], p[2]) for p in path[-2::-1]]
        g.sweep(path, (.045, .005), iron, 3, 8)
        for s in (-1, 1):
            for z in (.55, .36, .21):
                g.bolt((x, s * (out(z) + .0025), z), (0, s, 0), .0075, iron)
    # the water (dark and still, as on the canal), and the green line it leaves on the boards
    f = [(-.915, -.262), (.915, -.262), (.915, .262), (-.915, .262)]
    g.face([g.bm.verts.new((x, y, WATER)) for x, y in f], "t_canalwater", False, [(x * .12 + .3, y * .12 + .4) for x, y in f])

    def green(at, length, n):
        """A ragged strip: at(u, z) gives the place on the board."""
        low, high = [], []
        for k in range(n + 1):
            u = -length / 2 + length * k / n
            low.append((u, WATER - .004))
            high.append((u + (g.rnd.random() - .5) * length / n * .7 * (0 < k < n), WATER + .003 + .014 * g.rnd.random() ** 1.8))
        for k in range(n):
            q = [low[k], low[k + 1], high[k + 1], high[k]]
            g.face([g.bm.verts.new(at(*p)) for p in q], "t_moss", False, [(p[0] * 1.5, p[1] * 1.5) for p in q])
    for s in (-1, 1):
        green(lambda u, z, s=s: (-s * u, s * (side(z) - .0232), z), 1.818, 36)
        green(lambda u, z, s=s: (s * .9075, s * u, z), .5, 10)
    # the drain plug in one end
    g.lathe([(.024, 0), (.022, .03), (.018, .042), (.006, .046), (0, .046)], (.95, .07, .225), (1, 0, 0), frame, 12)


def dress(ob):
    from town_stall_gates import make
    return make(ob, trough)


if __name__ == "__main__":
    import bpy
    bpy.ops.wm.read_factory_settings(use_empty=True)
    ob = bpy.data.objects.new("WaterTrough", bpy.data.meshes.new("WaterTrough"))
    bpy.context.scene.collection.objects.link(ob)
    faces = dress(ob)
    V = [v.co for v in ob.data.vertices]
    print("RESULT", faces, "faces", sum(len(p.vertices) - 2 for p in ob.data.polygons), "tris", [(round(min(v[i] for v in V), 3), round(max(v[i] for v in V), 3)) for i in range(3)], [m.name for m in ob.data.materials])
    ob.select_set(True)
    bpy.context.view_layer.objects.active = ob
    bpy.ops.export_scene.fbx(filepath=os.path.join(os.path.abspath(sys.argv[1]), "WaterTrough.fbx"), use_selection=True, apply_scale_options='FBX_SCALE_ALL',
                             bake_space_transform=True, object_types={'MESH'}, mesh_smooth_type='FACE', path_mode='STRIP', embed_textures=False, add_leaf_bones=False)
