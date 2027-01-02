"""The name plate on the front of each stall in the ranch barn (B1759): a brass plate with rounded corners, held to a
dark walnut board by four round-headed screws. The name itself is live text (Ranch/Scripts/RanchStallPlate.cs).

Run: python3 build_stall_plate.py -- <unity_art_dir>
The back lies on y = 0 and the face looks along -Y (Unity +Z). The origin is the plate's middle.
"""
import bpy, bmesh, math, os, sys
from mathutils import Vector

ART = sys.argv[sys.argv.index("--") + 1:][-1]
BOARD, BRASS = (0.70, 0.23), (0.62, 0.155)          # width and height, meters
TILE = 1.5

bpy.ops.wm.read_factory_settings(use_empty=True)
bm = bmesh.new()
MATS = ["name_board", "name_brass"]


def plate(size, radius, back, front, bevel, mat):
    """A flat slab with rounded corners and a chamfered front edge, from y = -back to y = -front."""
    w, h = size[0] / 2, size[1] / 2

    def ring(inset, y):
        r = max(radius - inset, 0.001)
        out = []
        for cx, cz, a0 in ((w - radius, h - radius, 0), (-w + radius, h - radius, 90), (-w + radius, -h + radius, 180), (w - radius, -h + radius, 270)):
            for k in range(5):
                a = math.radians(a0 + 22.5 * k)
                out.append(bm.verts.new((cx + r * math.cos(a), y, cz + r * math.sin(a))))
        return out

    rings = [ring(0, -back), ring(0, -front + bevel), ring(bevel, -front)]
    faces = []
    for a, b in zip(rings, rings[1:]):
        for i in range(len(a)):
            j = (i + 1) % len(a)
            faces.append(bm.faces.new((a[i], a[j], b[j], b[i])))
    faces.append(bm.faces.new(rings[-1]))
    for f in faces:
        f.material_index = mat


def screw(x, z, y):
    """A small domed head standing on the brass."""
    rings = [[bm.verts.new((x + r * math.cos(math.tau * k / 10), y - d, z + r * math.sin(math.tau * k / 10))) for k in range(10)]
             for r, d in ((0.0075, 0.0), (0.0065, 0.0018), (0.0035, 0.0028))]
    for a, b in zip(rings, rings[1:]):
        for i in range(10):
            j = (i + 1) % 10
            bm.faces.new((a[i], a[j], b[j], b[i])).material_index = 1
    bm.faces.new(rings[-1]).material_index = 1


plate(BOARD, 0.012, 0.0, 0.022, 0.005, 0)
plate(BRASS, 0.016, 0.021, 0.026, 0.0015, 1)
for sx in (-1, 1):
    for sz in (-1, 1):
        screw(sx * (BRASS[0] / 2 - 0.016), sz * (BRASS[1] / 2 - 0.016), 0.026)
bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
for f in bm.faces:                                   # the open back lies on the wall, so make sure the front looks out
    if len(f.verts) > 10 and f.normal.y > 0:
        f.normal_flip()
uv = bm.loops.layers.uv.new("UVMap")
for f in bm.faces:
    for l in f.loops:
        l[uv].uv = (l.vert.co.z / TILE + 0.31, l.vert.co.x / TILE)      # the grain runs along the board
me = bpy.data.meshes.new("StallPlate")
bm.to_mesh(me)
bm.free()
for m in MATS:
    me.materials.append(bpy.data.materials.new(m))
ob = bpy.data.objects.new("StallPlate", me)
bpy.context.scene.collection.objects.link(ob)
ob.select_set(True)
bpy.context.view_layer.objects.active = ob
if __name__ == "__main__":
    sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
    import ranch_gear
    ranch_gear.dress(ob, "StallPlate")             # one plank, one brushed sheet of brass (B1984)
    bpy.ops.export_scene.fbx(filepath=os.path.join(ART, "Models", "StallPlate.fbx"), use_selection=True,
                             apply_scale_options='FBX_SCALE_ALL', bake_space_transform=True, object_types={'MESH'},
                             mesh_smooth_type='FACE', path_mode='STRIP', embed_textures=False, add_leaf_bones=False)
    me.calc_loop_triangles()
    print("RESULT StallPlate tris", len(me.loop_triangles), [tuple(round(v, 2) for v in p.normal) for p in me.polygons if len(p.vertices) > 10])
