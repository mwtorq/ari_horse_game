"""Builds the push reel mower (backlog B245, older asks B64 and D1) and exports Backlog/Resources/Backlog/ReelMower.fbx.

Run: python3 -I build_mower.py -- <unity_assets_dir>       (bpy wheel, or blender -b --python)
A classic manual reel mower, modeled from scratch: two cast wheels with rubber tires, a five-blade helical reel
between them, the bed knife and rear roller, side plates, and a tubular T-handle with wooden grips. Origin on the
ground under the middle of the reel axle; it faces -Y (Blender front, Unity +Z) with the handle rising toward +Y,
so the player pushes it ahead of them. Materials carry their own colors (the FBX importer makes URP materials from
them) because the mower is loaded from Resources only while mowing, not placed by the scene builder.
"""
import bpy, bmesh, math, os, sys
from mathutils import Vector, Matrix

argv = sys.argv[sys.argv.index("--") + 1:]
OUT = os.path.join(argv[0], "Backlog", "Resources", "Backlog")
os.makedirs(OUT, exist_ok=True)
bpy.ops.wm.read_factory_settings(use_empty=True)

COLORS = {"mower_paint": ((0.13, 0.27, 0.16), 0.45, 0.2), "mower_steel": ((0.55, 0.56, 0.57), 0.55, 0.9),
          "mower_rubber": ((0.04, 0.04, 0.04), 0.15, 0.0), "mower_hub": ((0.62, 0.12, 0.08), 0.4, 0.2),
          "mower_grip": ((0.45, 0.29, 0.16), 0.25, 0.0)}


def mat(name):
    m = bpy.data.materials.get(name)
    if m is None:
        m = bpy.data.materials.new(name)
        m.use_nodes = True
        b = m.node_tree.nodes["Principled BSDF"]
        c, rough_inv, metal = COLORS[name]
        b.inputs["Base Color"].default_value = (*c, 1)
        b.inputs["Roughness"].default_value = 1 - rough_inv
        b.inputs["Metallic"].default_value = metal
        m.diffuse_color = (*c, 1)
    return m


parts = []


def add(ob, material, smooth=True):
    ob.data.materials.clear()
    ob.data.materials.append(mat(material))
    for p in ob.data.polygons:
        p.use_smooth = smooth
    parts.append(ob)
    return ob


def cyl(material, a, b, r, verts=16, smooth=True):
    a, b = Vector(a), Vector(b)
    d = b - a
    bpy.ops.mesh.primitive_cylinder_add(vertices=verts, radius=r, depth=d.length, location=(a + b) / 2)
    ob = bpy.context.active_object
    ob.rotation_euler = d.to_track_quat('Z', 'Y').to_euler()
    return add(ob, material, smooth)


def box(material, c, size, rot=(0, 0, 0)):
    bpy.ops.mesh.primitive_cube_add(size=1, location=c, rotation=rot)
    ob = bpy.context.active_object
    ob.scale = size
    return add(ob, material, False)


R_WHEEL, HALF = 0.115, 0.23          # wheel radius, half the cutting width
REEL_R = 0.085


def mower(g):
    """B1984: flat twisted blades on five-armed spiders, spoked cast wheels and shaped side plates, in place of rods and discs."""
    steel, paint, red, rubber, wood = "mower_steel", "mower_paint", "mower_hub", "mower_rubber", "mower_grip"
    ax = R_WHEEL
    for s in (-1, 1):
        at, out = (s * (HALF + .035), 0, ax), (s, 0, 0)
        half = [(.094, .012), (.099, .0165), (.106, .0165), (.1115, .013), (.1125, .0105), (.1105, .0095), (.1105, .0065), (.1145, .0055), (.115, .002)]
        g.lathe([(r, -x) for r, x in half] + [(r, x) for r, x in half[::-1]], at, out, rubber, 44)
        rim = [(.0955, -.013), (.0955, .013), (.090, .0135), (.0875, .010), (.0875, -.010), (.090, -.0135), (.0955, -.013)]
        g.lathe(rim, at, out, red, 36)
        g.lathe([(0, -.016), (.021, -.016), (.021, .016), (.017, .019), (0, .019)], at, out, red, 20, True)
        for k in range(6):                                                  # curved cast spokes
            a = math.tau * k / 6
            pts = []
            for t in (0, .25, .5, .75, 1):
                r, b = .017 + .0725 * t, a + .38 * math.sin(t * math.pi / 2)
                pts.append((at[0], r * math.cos(b), ax + r * math.sin(b)))
            g.sweep(pts, [(.010, .015), (.010, .013), (.009, .012), (.010, .013), (.011, .015)], red, 5, 8, ends=False)
        g.lathe([(.011, .018), (.011, .026), (.008, .029), (0, .029)], at, out, steel, 6, True)
        # the cast side plate: round at the axle, running back to the roller
        edge = [(.062 * math.cos(t), ax + .062 * math.sin(t)) for t in [math.radians(a) for a in range(20, 261, 20)]]
        edge += [(.03, .03), (.10, .018), (.19, .012), (.222, .02), (.226, .04), (.21, .052), (.14, .066), (.085, .09)]
        x0, x1 = HALF + .002, HALF + .009
        loop = lambda x, k: [(s * x, y + (.06 - y) * k, z + (.075 - z) * k) for y, z in (edge if s > 0 else edge[::-1])]
        rows = [loop(x0, .03), loop(x0, 0), loop(x1 - .002, 0), loop(x1, .03)]
        g.rings(rows, paint, True)
        g.cap(rows[0], paint, True)
        g.cap(rows[-1], paint)
        g.lathe([(.046, 0), (.046, .006), (.040, .010), (.018, .011)], (s * (x1 - .001), 0, ax), out, paint, 28, True)      # the gear housing
        for y, z in ((.10, .045), (.19, .03)):
            g.bolt((s * x1, y, z), out, .006, steel)
    # the reel: shaft, spiders and five flat, twisted blades
    g.rod((0, 0, ax), (1, 0, 0), .010, 2 * HALF, steel, 14)
    turn = lambda x, k: k * math.tau / 5 + (x + HALF) / (2 * HALF) * math.radians(75)
    for x in (-HALF + .025, -.07, .07, HALF - .025):
        g.rod((x, 0, ax), (1, 0, 0), .019, .016, paint, 14, .002)
        for k in range(5):
            a = turn(x, k)
            d = (math.sin(a), math.cos(a))
            g.sweep([(x, d[0] * r, ax + d[1] * r) for r in (.014, .04, .071)], [(.005, .020), (.005, .014), (.005, .017)], paint, 6, 8)
    n = 20
    for k in range(5):
        rows = []
        for i in range(n + 1):
            x = -HALF + .006 + i / n * (2 * HALF - .012)
            a = turn(x, k)
            o, t = (math.sin(a), math.cos(a)), (math.cos(a), -math.sin(a))
            rows.append([(x, o[0] * r + t[0] * w, ax + o[1] * r + t[1] * w) for r, w in ((.066, -.0016), (REEL_R - .004, -.0016 + .004), (REEL_R, .004), (REEL_R, .007), (REEL_R - .005, .0052), (.066, .0016))])
        g.rings(rows, steel, False)
        g.cap(rows[0], steel, True)
        g.cap(rows[-1], steel)
    # the bed knife on its bar, a tie rod, and the wooden roller that sets the cutting height
    g.sweep([(-HALF, .022, .0245), (HALF, .022, .0245)], (.045, .004), steel, 8, 8)
    g.sweep([(-HALF - .002, .052, .034), (HALF + .002, .052, .034)], (.022, .026), paint, 6, 12)
    for k in range(5):
        g.bolt((-.18 + .09 * k, .034, .0262), (0, 0, 1), .005, steel)
    g.rod((0, .075, .078), (1, 0, 0), .006, 2 * HALF + .01, steel, 10)
    g.lathe([(0, -HALF + .01), (.024, -HALF + .01), (.027, -HALF + .016), (.027, HALF - .016), (.024, HALF - .01), (0, HALF - .01)], (0, .2, .028), (1, 0, 0), wood, 22, True)
    g.rod((0, .2, .028), (1, 0, 0), .006, 2 * HALF + .026, steel, 10)
    # handle: two tubes from the side plates, meeting the brace, then up to a cross bar with turned wooden grips
    top = (1.02, 1.0)
    for s in (-1, 1):
        g.sweep([(s * (HALF + .012), .012, ax + .008), (s * (HALF + .008), .07, ax + .066)], [(.022, .006)] * 2, steel, 6, 8)           # flat end, bolted to the plate
        g.bolt((s * (HALF + .015), .014, ax + .010), (s, 0, 0), .008, steel)
        g.pipe([(s * (HALF + .006), .062, ax + .058), (s * .15, .40, .435), (s * .105, top[0], top[1])], .0105, steel, .10, 14)
        g.lathe([(.0125, 0), (.0165, .004), (.0165, .02), (.0185, .05), (.0175, .10), (.0185, .14), (.020, .165), (.017, .18), (0, .184)], (s * .115, top[0], top[1]), (s, 0, 0), wood, 18)
    g.rod((0, top[0], top[1]), (1, 0, 0), .0115, .25, steel, 16)
    g.rod((0, .40, .435), (1, 0, 0), .008, .30, steel, 12)
    for s in (-1, 1):
        g.bolt((s * .158, .40, .435), (s, 0, 0), .008, steel)


def build():
    import ranch_gear
    bm, names, me = bmesh.new(), [], bpy.data.meshes.new("ReelMower")

    def slot(name):
        if name not in names:
            names.append(name)
            me.materials.append(mat(name))
        return names.index(name)
    mower(ranch_gear.Gear(bm, bm.loops.layers.uv.verify(), slot))
    bm.to_mesh(me)
    bm.free()
    ob = bpy.data.objects.new("ReelMower", me)
    bpy.context.scene.collection.objects.link(ob)
    parts.append(ob)


sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
build()

bpy.ops.object.select_all(action='DESELECT')
for o in parts:
    o.select_set(True)
bpy.context.view_layer.objects.active = parts[0]
mower = bpy.context.view_layer.objects.active
mower.name = "ReelMower"
bpy.ops.object.transform_apply(location=True, rotation=True, scale=True)
if "--preview" not in argv:
    bpy.ops.export_scene.fbx(filepath=os.path.join(OUT, "ReelMower.fbx"), use_selection=True,
                             apply_scale_options='FBX_SCALE_ALL', bake_space_transform=True, object_types={'MESH'},
                             mesh_smooth_type='FACE', path_mode='STRIP', embed_textures=False, add_leaf_bones=False)
    sys.path.insert(0, os.path.normpath(os.path.join(os.path.dirname(os.path.abspath(__file__)), "."))); import turn_faces; turn_faces.after(os.path.join(OUT, "ReelMower.fbx"), sheets=True)   # no face left pointing inward (B2565)
tris = sum(len(p.vertices) - 2 for p in mower.data.polygons)
print("RESULT ReelMower tris", tris)
