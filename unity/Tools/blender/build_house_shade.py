"""Soft daylight for the ranch house's rooms (B2324): how much light from the windows each bit of wall, ceiling and floor gets, and
the shade furniture leaves on what it stands on. The game's rooms have one even fill light, so walls and ceilings were flat color.

Writes Art/Models/HouseShade.fbx (the rooms' surfaces once more, a hair in front of the real ones) and
Art/House/Textures/house_shade.png (black, alpha = shade), drawn over the rooms as one see-through mesh. Run it after build_house.py:
    python3.11 Tools/blender/build_house_shade.py        (about 2 minutes)
"""
import bpy, json, math, os, sys
import numpy as np
from mathutils import Matrix, Vector
from mathutils.bvhtree import BVHTree

A = os.path.join(os.path.dirname(os.path.abspath(__file__)), "../../Assets/Ranch/Art/")
D = json.load(open(A + "../Data/house.json"))
SIZE, SAMPLES = 1024, int(os.environ.get("SP", "256"))
WALLS = ("ip_wall", "ip_paper", "ip_ceiling", "ip_floor", "ip_tile", "ip_bath_floor", "ip_planks", "ip_beadboard", "ip_trim", "ip_stair")
ALBEDO = {"ip_floor": .22, "ip_tile": .25, "ip_bath": .5, "ip_planks": .3, "ip_ceiling": .8, "ip_wall": .6, "ip_paper": .65, "ip_trim": .75}

bpy.ops.wm.read_factory_settings(use_empty=True)
S = bpy.context.scene


def bring(name, at=None):
    before = set(bpy.data.objects)
    bpy.ops.import_scene.fbx(filepath=A + "Models/" + name + ".fbx")
    new = [o for o in bpy.data.objects if o not in before]
    got = [o for o in new if o.type == "MESH"]
    for o in got:
        m = o.matrix_world.copy()
        o.parent = None
        o.data.transform(m)
        o.matrix_world = at or Matrix.Identity(4)
    return got


house = bring("House")
turn = lambda p: Matrix.Translation(p["pos"]) @ Matrix.Rotation(math.radians(p["yaw"]), 4, "Z")
for d in D["doors"]:
    bring("HouseDoor", turn(d))
for p in D["props"]:
    t = p.get("tilt") or [0, 0]
    bring(p["model"], turn(p) @ Matrix.Rotation(math.radians(t[1]), 4, "Y") @ Matrix.Rotation(math.radians(t[0]), 4, "X"))

# ---------------------------------------------------------------- the surfaces to shade
verts, faces, trees = [], [], []
dg = bpy.context.evaluated_depsgraph_get()
for o in house:
    trees.append(BVHTree.FromObject(o, dg))
rooms = [(Vector(r["min"]) - Vector((.1, .1, .1)), Vector(r["max"]) + Vector((.1, .1, .1))) for r in D["rooms"]]
area = 0
for o in house:
    me = o.data
    for p in me.polygons:
        name = me.materials[p.material_index].name.split(".")[0]
        if not name.startswith(WALLS) or p.area < 0.02:
            continue
        n, c = p.normal, p.center
        if not any(all(a[i] <= c[i] <= b[i] for i in range(3)) for a, b in rooms):
            continue
        if n.z < -0.5 and name != "ip_ceiling":
            continue
        # the floor's shade lies over the rugs, which are 12 mm thick
        lift = 0.016 if n.z > 0.5 and name not in ("ip_trim", "ip_stair") else 0.003 if name == "ip_trim" else 0.004
        at = len(verts)
        verts += [me.vertices[v].co + n * lift for v in p.vertices]
        faces.append(list(range(at, at + len(p.vertices))))
        area += p.area
me = bpy.data.meshes.new("HouseShade")
me.from_pydata(verts, [], faces)
shade = bpy.data.objects.new("HouseShade", me)
S.collection.objects.link(shade)
me.uv_layers.new(name="UVMap")
bpy.context.view_layer.objects.active = shade
for o in bpy.data.objects:
    o.select_set(o is shade)
bpy.ops.object.mode_set(mode="EDIT")
bpy.ops.mesh.select_all(action="SELECT")
bpy.ops.mesh.remove_doubles(threshold=0.0005)
bpy.ops.uv.smart_project(angle_limit=math.radians(40), island_margin=0.004, margin_method="FRACTION", scale_to_bounds=False)
bpy.ops.object.mode_set(mode="OBJECT")
print("surfaces", len(me.polygons), "area", round(area, 1))

# ---------------------------------------------------------------- materials: plain tones, clear glass
for m in bpy.data.materials:
    n = m.name.split(".")[0]
    m.use_nodes = True
    t = m.node_tree
    t.nodes.clear()
    out = t.nodes.new("ShaderNodeOutputMaterial")
    if "glass" in n and "lamp" not in n:
        b = t.nodes.new("ShaderNodeBsdfTransparent")
    elif n == "ip_curtain":
        b = t.nodes.new("ShaderNodeMixShader")
        x, y = t.nodes.new("ShaderNodeBsdfTranslucent"), t.nodes.new("ShaderNodeBsdfDiffuse")
        t.links.new(x.outputs[0], b.inputs[1])
        t.links.new(y.outputs[0], b.inputs[2])
    else:
        b = t.nodes.new("ShaderNodeBsdfDiffuse")
        v = next((a for k, a in ALBEDO.items() if n.startswith(k)), .35)
        b.inputs[0].default_value = (v, v, v, 1)
    t.links.new(b.outputs[0], out.inputs[0])
mat = bpy.data.materials.new("house_shade")
mat.use_nodes = True
img = bpy.data.images.new("bake", SIZE, SIZE, float_buffer=True)
img.colorspace_settings.name = "Non-Color"
node = mat.node_tree.nodes.new("ShaderNodeTexImage")
node.image = img
mat.node_tree.nodes.active = node
me.materials.append(mat)
for a in ("visible_camera", "visible_diffuse", "visible_glossy", "visible_shadow", "visible_transmission"):
    setattr(shade, a, False)

S.render.engine = "CYCLES"
S.cycles.device = "CPU"
S.cycles.samples = SAMPLES
S.cycles.max_bounces = S.cycles.diffuse_bounces = 7
S.render.bake.margin = 6
S.render.bake.use_pass_color = False
W = S.world = bpy.data.worlds.new("w")
W.use_nodes = True
t = W.node_tree
bg = t.nodes["Background"]
co, sep, ramp = t.nodes.new("ShaderNodeTexCoord"), t.nodes.new("ShaderNodeSeparateXYZ"), t.nodes.new("ShaderNodeMapRange")
t.links.new(co.outputs["Generated"], sep.inputs[0])
t.links.new(sep.outputs[2], ramp.inputs[0])
ramp.inputs[1].default_value, ramp.inputs[2].default_value = -.02, .05
ramp.inputs[3].default_value, ramp.inputs[4].default_value = .45, 1           # sunlit ground gives back about half of what the sky does
t.links.new(ramp.outputs[0], bg.inputs[1])
bg.inputs[0].default_value = (1, 1, 1, 1)


def bake(**k):
    bpy.ops.object.bake(use_clear=True, **k)
    a = np.empty(SIZE * SIZE * 4, np.float32)
    img.pixels.foreach_get(a)
    return a.reshape(SIZE, SIZE, 4)[:, :, 0].copy()


day = bake(type="DIFFUSE", pass_filter={"DIRECT", "INDIRECT"})
W.light_settings.distance = 0.9
near = bake(type="AO")
if os.environ.get("KEEP"):
    np.savez(os.environ["KEEP"], day=day, near=near)
# the eye evens out most of the difference between a bright window wall and a dim corner: keep a third of it
log = np.log(np.maximum(day, 1e-4))
acc, wgt = np.zeros_like(log), np.zeros_like(log)
for dy in range(-6, 7):                                                       # the bake's grain smoothed out, edges kept
    for dx in range(-6, 7):
        o = np.roll(log, (dy, dx), (0, 1))
        w = math.exp(-(dx * dx + dy * dy) / 18) * np.exp(-((o - log) / 0.7) ** 2)
        acc += o * w
        wgt += w
light = np.clip((np.exp(acc / wgt) / 0.05) ** 0.22, 0.60, 1) * (0.84 + 0.16 * np.clip(near, 0, 1) ** 0.7)
px = np.zeros((SIZE, SIZE, 4), np.float32)
px[:, :, 3] = 1 - light
png = bpy.data.images.new("house_shade", SIZE, SIZE, alpha=True)
png.alpha_mode = "STRAIGHT"
png.pixels.foreach_set(px.ravel())
png.filepath_raw, png.file_format = A + "House/Textures/house_shade.png", "PNG"
png.save()

# ---------------------------------------------------------------- out
bpy.ops.object.select_all(action="DESELECT")
shade.select_set(True)
bpy.ops.export_scene.fbx(filepath=A + "Models/HouseShade.fbx", use_selection=True, object_types={"MESH"}, apply_scale_options="FBX_SCALE_ALL",
                         bake_space_transform=True, mesh_smooth_type="FACE", path_mode="STRIP", add_leaf_bones=False, bake_anim=False)
