"""The miner's pickaxe the rider holds and swings in the Gem Mine (B1455, user: "Need pickaxe to mine").

Run (pip bpy works):  python3 -I build_pickaxe.py -- <out_fbx>
  e.g. python3 -I Tools/world/build_pickaxe.py -- Assets/Economy/Resources/Pickaxe.fbx

A 90 cm ash handle, oval in section (3.6 x 2.6 cm), swelling a little at the butt and thickening toward the head, and a
forged steel head about 46 cm tip to tip: a curved, pointed pick on one side and a flat chisel on the other, both
sweeping slightly down, round a thick eye collar with a wedge on top. About 900 triangles. Materials: pick_wood (the
handle, worn darker where the hands go) and pick_steel; PickSwing.cs gives them the world's own wood and iron.
Axes: Blender z is the handle (Unity local up), Blender -y the pick's point (Unity local forward); the origin is the
butt end.
"""
import math
import sys

import bpy  # noqa: E402  (bpy first: it provides bmesh)
import bmesh
from mathutils import Vector

OUT = sys.argv[sys.argv.index("--") + 1]
bpy.ops.wm.read_factory_settings(use_empty=True)


def mat(name, col):
    m = bpy.data.materials.new(name)
    m.diffuse_color = col
    return m


WOOD, STEEL = mat("pick_wood", (0.55, 0.4, 0.24, 1)), mat("pick_steel", (0.25, 0.25, 0.26, 1))


def loft(bm, rings, closed_ends=True):
    """Skin a list of rings (each a list of Vectors, same count) into a tube."""
    V = [[bm.verts.new(p) for p in r] for r in rings]
    n = len(rings[0])
    for a, b in zip(V, V[1:]):
        for i in range(n):
            bm.faces.new((a[i], a[(i + 1) % n], b[(i + 1) % n], b[i]))
    if closed_ends:
        bm.faces.new(list(reversed(V[0])))
        bm.faces.new(V[-1])


def ellipse(c, ax, ay, rx, ry, n=10):
    return [c + ax * (rx * math.cos(2 * math.pi * i / n)) + ay * (ry * math.sin(2 * math.pi * i / n)) for i in range(n)]


def obj(name, bm, m):
    me = bpy.data.meshes.new(name)
    bm.normal_update()
    bm.to_mesh(me)
    bm.free()
    me.materials.append(m)
    for p in me.polygons:
        p.use_smooth = True
    o = bpy.data.objects.new(name, me)
    bpy.context.scene.collection.objects.link(o)
    return o


# handle: oval rings up the z axis
bm = bmesh.new()
X, Y = Vector((1, 0, 0)), Vector((0, 1, 0))
rings = []
for z, w in ((0.0, 0.9), (0.012, 1.0), (0.04, 1.06), (0.08, 0.98), (0.2, 0.9), (0.45, 0.92), (0.65, 0.98),
             (0.8, 1.08), (0.84, 1.14), (0.872, 1.1)):
    rings.append(ellipse(Vector((0, 0, z)), X, Y, 0.013 * w, 0.018 * w, 12))
loft(bm, rings)
handle = obj("PickHandle", bm, WOOD)

# head: an arc of cross-sections in the y-z plane through the eye at z 0.86
bm = bmesh.new()
EYE = 0.86
R = 0.9                                                  # the head's curve: a circle of 0.9 m radius below it


def arc_pt(s):
    """Point on the head's centre line, s m from the eye along it (negative: the pick side, -y)."""
    a = s / R
    return Vector((0, R * math.sin(a), EYE - 0.02 + R * (math.cos(a) - 1) * 0.55))


def tangent(s):
    d = arc_pt(s + 1e-3) - arc_pt(s - 1e-3)
    return d.normalized()


secs = []
for s in (-0.235, -0.22, -0.19, -0.15, -0.1, -0.06, -0.035, 0.0, 0.035, 0.06, 0.1, 0.15, 0.19, 0.215, 0.225):
    c = arc_pt(s)
    t = tangent(s)
    up = t.cross(X).normalized()
    if s < 0:                                            # the pick: round-square, narrowing to a point
        k = max(0.04, 1 - (abs(s) - 0.035) / 0.21) if abs(s) > 0.035 else 1.0
        wx, wz = 0.016 * k + 0.002, 0.02 * k + 0.002
    else:                                                # the chisel: flattens and widens toward its edge
        k = max(0.0, (s - 0.035) / 0.19) if s > 0.035 else 0.0
        wx, wz = 0.016 + 0.012 * k, 0.02 * (1 - 0.8 * k) + 0.003
    if abs(s) <= 0.035:                                  # the eye collar
        wx, wz = 0.03, 0.034
    secs.append([c + X * (wx * math.cos(2 * math.pi * i / 8 + math.pi / 8) * 1.08) +
                 up * (wz * math.sin(2 * math.pi * i / 8 + math.pi / 8) * 1.08) for i in range(8)])
loft(bm, secs)
head = obj("PickHead", bm, STEEL)

# a steel wedge showing at the top of the eye
bm = bmesh.new()
bmesh.ops.create_cube(bm, size=1.0)
for v in bm.verts:
    v.co = Vector((v.co.x * 0.008, v.co.y * 0.03, v.co.z * 0.012)) + Vector((0, 0, EYE + 0.008))
wedge = obj("PickWedge", bm, STEEL)

bpy.ops.object.select_all(action='DESELECT')
for o in (handle, head, wedge):
    o.select_set(True)
bpy.context.view_layer.objects.active = handle
bpy.ops.export_scene.fbx(filepath=OUT, use_selection=True, apply_scale_options='FBX_SCALE_ALL', bake_space_transform=True,
                         object_types={'MESH'}, mesh_smooth_type='FACE', path_mode='STRIP', embed_textures=False,
                         add_leaf_bones=False)
print("RESULT pickaxe tris", sum(sum(len(p.vertices) - 2 for p in o.data.polygons) for o in (handle, head, wedge)))
