"""Local Cycles preview of the M1 ranch, assembled from the same FBX + layout data Unity uses.

Not part of the build. Lets composition be checked without spending CI minutes.
Run: blender -b --python preview.py -- <unity_art_dir> <data_dir> <out.png> [samples]
"""
import bpy, json, math, os, sys
import numpy as np
from mathutils import Vector

argv = sys.argv[sys.argv.index("--") + 1:]
ART, DATA, OUT = argv[0], argv[1], argv[2]
SAMPLES = int(argv[3]) if len(argv) > 3 else 48
L = json.load(open(os.path.join(DATA, "layout.json")))
_mj = json.load(open(os.path.join(ART, "materials.json")))
MATS = {m["name"]: m for m in _mj["materials"]}
MATS["_terrain"] = {t["key"]: t for t in _mj["terrain"]}
T = L["terrain"]
S, N = T["size"], T["heightRes"]
H = np.fromfile(os.path.join(DATA, "terrain_height.bytes"), "<u2").reshape(N, N)[::-1, ::-1] / 65535.0 * T["height"]

bpy.ops.wm.read_factory_settings(use_empty=True)
scene = bpy.context.scene


def height(x, y):
    fx = (x + S / 2) / S * (N - 1)
    fy = (y + S / 2) / S * (N - 1)
    i, j = int(np.clip(fy, 0, N - 2)), int(np.clip(fx, 0, N - 2))
    u, v = fx - j, fy - i
    return float(H[i, j] * (1 - u) * (1 - v) + H[i, j + 1] * u * (1 - v) + H[i + 1, j] * (1 - u) * v + H[i + 1, j + 1] * u * v)


def image(rel, non_color=False):
    img = bpy.data.images.load(os.path.join(ART, rel), check_existing=True)
    if non_color:
        img.colorspace_settings.name = 'Non-Color'
    return img


def make_material(name):
    spec = MATS.get(name)
    m = bpy.data.materials.new(name + "_pv")
    m.use_nodes = True
    nt = m.node_tree
    p = nt.nodes["Principled BSDF"]
    if not spec:
        p.inputs["Base Color"].default_value = (1, 0, 1, 1)
        return m
    col = spec.get("color", [1, 1, 1])
    p.inputs["Roughness"].default_value = 1 - spec.get("smoothness", 0.25)
    p.inputs["Metallic"].default_value = spec.get("metallic", 0.0) * (0.6 if spec.get("metallicGloss") else 1)
    if spec.get("base"):
        tex = nt.nodes.new("ShaderNodeTexImage")
        tex.image = image(spec["base"])
        mix = nt.nodes.new("ShaderNodeMix")
        mix.data_type = 'RGBA'
        mix.blend_type = 'MULTIPLY'
        mix.inputs["Factor"].default_value = 1.0
        nt.links.new(tex.outputs["Color"], mix.inputs[6])
        mix.inputs[7].default_value = (*col, 1)
        nt.links.new(mix.outputs[2], p.inputs["Base Color"])
        if spec.get("alphaClip"):
            cut = nt.nodes.new("ShaderNodeMath")
            cut.operation = 'GREATER_THAN'
            cut.inputs[1].default_value = spec["alphaClip"]
            nt.links.new(tex.outputs["Alpha"], cut.inputs[0])
            nt.links.new(cut.outputs[0], p.inputs["Alpha"])
    else:
        p.inputs["Base Color"].default_value = (*col, 1)
    if spec.get("cull") == "off" and not spec.get("normal"):
        # URP Lit does not flip normals on back faces. Cycles does, which would turn half the foliage cards dark,
        # so undo the flip to keep the preview faithful to Unity.
        geo = nt.nodes.new("ShaderNodeNewGeometry")
        sign = nt.nodes.new("ShaderNodeMath")
        sign.operation = 'MULTIPLY_ADD'
        sign.inputs[1].default_value = -2.0
        sign.inputs[2].default_value = 1.0
        nt.links.new(geo.outputs["Backfacing"], sign.inputs[0])
        flip = nt.nodes.new("ShaderNodeVectorMath")
        flip.operation = 'SCALE'
        nt.links.new(geo.outputs["Normal"], flip.inputs[0])
        nt.links.new(sign.outputs[0], flip.inputs["Scale"])
        nt.links.new(flip.outputs["Vector"], p.inputs["Normal"])
    if spec.get("normal"):
        nt_ = nt.nodes.new("ShaderNodeTexImage")
        nt_.image = image(spec["normal"], True)
        nm = nt.nodes.new("ShaderNodeNormalMap")
        nt.links.new(nt_.outputs["Color"], nm.inputs["Color"])
        nt.links.new(nm.outputs["Normal"], p.inputs["Normal"])
    return m


mat_cache = {}


def import_model(name):
    before = set(bpy.data.objects)
    bpy.ops.import_scene.fbx(filepath=os.path.join(ART, "Models", name + ".fbx"))
    new = [o for o in bpy.data.objects if o not in before]
    for o in new:
        if o.type == 'MESH':
            for slot in o.material_slots:
                base = slot.material.name.split(".")[0]
                if base not in mat_cache:
                    mat_cache[base] = make_material(base)
                slot.material = mat_cache[base]
    col = bpy.data.collections.new(name)
    for o in new:
        for c in o.users_collection:
            c.objects.unlink(o)
        col.objects.link(o)
    return col, new


lib = {}


def instance(name, x, y, rot_deg, scale=1.0, z=None):
    if name not in lib:
        col, _ = import_model(name)
        lib[name] = col
    e = bpy.data.objects.new(name + "_i", None)
    e.instance_type = 'COLLECTION'
    e.instance_collection = lib[name]
    e.location = (x, y, height(x, y) if z is None else z)
    e.rotation_euler = (0, 0, math.radians(rot_deg))
    e.scale = (scale,) * 3
    scene.collection.objects.link(e)
    return e


# terrain mesh (cropped to the visible yard + hills to keep the preview light)
step = 2
sub = H[::step, ::step]
n = sub.shape[0]
xs = np.linspace(-S / 2, S / 2, n)
verts = [(xs[j], xs[i], float(sub[i, j])) for i in range(n) for j in range(n)]
faces = [(i * n + j, i * n + j + 1, (i + 1) * n + j + 1, (i + 1) * n + j) for i in range(n - 1) for j in range(n - 1)]
me = bpy.data.meshes.new("terrain")
me.from_pydata(verts, [], faces)
uv = me.uv_layers.new()
for poly in me.polygons:
    poly.use_smooth = True
    for li in poly.loop_indices:
        v = me.vertices[me.loops[li].vertex_index].co
        uv.data[li].uv = ((v.x + S / 2) / S, (v.y + S / 2) / S)
ter = bpy.data.objects.new("Terrain", me)
scene.collection.objects.link(ter)
splat = np.fromfile(os.path.join(DATA, "terrain_splat.bytes"), np.uint8).reshape(T["splatRes"], T["splatRes"], 3)[::-1, ::-1]
simg = bpy.data.images.new("splat", T["splatRes"], T["splatRes"], alpha=False, float_buffer=True, is_data=True)
simg.pixels.foreach_set(np.concatenate([splat / 255.0, np.ones(splat.shape[:2] + (1,))], -1).astype(np.float32).ravel())
simg.update()
tm = bpy.data.materials.new("terrain_pv")
tm.use_nodes = True
nt = tm.node_tree
p = nt.nodes["Principled BSDF"]
p.inputs["Roughness"].default_value = 0.95
sp = nt.nodes.new("ShaderNodeTexImage")
sp.image = simg
sep = nt.nodes.new("ShaderNodeSeparateColor")
nt.links.new(sp.outputs["Color"], sep.inputs["Color"])
tc = nt.nodes.new("ShaderNodeTexCoord")
layers = []
for key in ("grass", "path", "dry"):
    spec = MATS["_terrain"][key]
    mp = nt.nodes.new("ShaderNodeMapping")
    mp.inputs["Scale"].default_value = (S / spec["tile"],) * 3
    nt.links.new(tc.outputs["UV"], mp.inputs["Vector"])
    tx = nt.nodes.new("ShaderNodeTexImage")
    tx.image = image(spec["base"])
    nt.links.new(mp.outputs["Vector"], tx.inputs["Vector"])
    layers.append(tx)
m1 = nt.nodes.new("ShaderNodeMix"); m1.data_type = 'RGBA'
nt.links.new(sep.outputs["Green"], m1.inputs["Factor"])
nt.links.new(layers[0].outputs["Color"], m1.inputs[6]); nt.links.new(layers[1].outputs["Color"], m1.inputs[7])
m2 = nt.nodes.new("ShaderNodeMix"); m2.data_type = 'RGBA'
nt.links.new(sep.outputs["Blue"], m2.inputs["Factor"])
nt.links.new(m1.outputs[2], m2.inputs[6]); nt.links.new(layers[2].outputs["Color"], m2.inputs[7])
nt.links.new(m2.outputs[2], p.inputs["Base Color"])
me.materials.append(tm)

# buildings, fences, trees, shrubs, horse
instance("House", *L["house"]["pos"], L["house"]["rot"])
instance("Barn", *L["barn"]["pos"], L["barn"]["rot"])
SEG = {"board": ("FenceBoard", 2.4), "picket": ("FencePicket", 2.0)}
for f in L["fences"]:
    pts = f["points"]
    if f["kind"] == "gate":
        (x0, y0), (x1, y1) = pts
        instance("FenceGate", x0, y0, math.degrees(math.atan2(y1 - y0, x1 - x0)))
        continue
    model, seg = SEG[f["kind"]]
    for (x0, y0), (x1, y1) in zip(pts[:-1], pts[1:]):
        d = math.hypot(x1 - x0, y1 - y0)
        k = max(1, round(d / seg))
        ang = math.degrees(math.atan2(y1 - y0, x1 - x0))
        for i in range(k):
            t = i / k
            e = instance(model, x0 + (x1 - x0) * t, y0 + (y1 - y0) * t, ang)
            e.scale.x = d / k / seg
    instance("FencePost", *pts[-1], 0)
for t in L["trees"]:
    instance(t["model"], *t["pos"], t["rot"], t["scale"])
for s in L["shrubs"]:
    instance(s["model"], *s["pos"], s["rot"], s["scale"])
HORSE = L.get("horse")  # optional: the scene has no horse until a freely licensed model is added
if HORSE and os.path.exists(os.path.join(ART, "Models", HORSE["model"] + ".fbx")):
    hx, hy = HORSE["pos"]
    hcol, hobjs = import_model(HORSE["model"])
    holder = bpy.data.objects.new("horse_holder", None)
    holder.location = (hx, hy, height(hx, hy))
    holder.rotation_euler = (0, 0, math.radians(HORSE["rot"]))
    scene.collection.objects.link(holder)
    for o in hobjs:
        if o.parent is None:
            o.parent = holder
    scene.collection.children.link(hcol)
    arms = [o for o in hobjs if o.type == 'ARMATURE']
    walk = [a for a in bpy.data.actions if "Walk" in a.name]
    if arms and walk:
        if arms[0].animation_data is None:
            arms[0].animation_data_create()
        arms[0].animation_data.action = walk[0]
scene.frame_set(10)

# ground cover: instance the detail meshes on point clouds built from the density raster, only near the camera
D = T["detailRes"]
NL = len(L["details"])
g = np.fromfile(os.path.join(DATA, "grass_density.bytes"), np.uint8).reshape(D, D, NL)[::-1, ::-1]
dres = g.shape[0]
cam = L["camera"]
cx, cy = cam["pos"][0], cam["pos"][1]
fwd = Vector((cam["target"][0] - cx, cam["target"][1] - cy, 0)).normalized()
rng = np.random.default_rng(5)
cell = S / dres
layer_pts = [[] for _ in range(NL)]
ii, jj = np.nonzero(g.sum(-1))
for i, j in zip(ii, jj):
    x = -S / 2 + (j + 0.5) * cell
    y = -S / 2 + (i + 0.5) * cell
    dx, dy = x - cx, y - cy
    dist = math.hypot(dx, dy)
    if dist > T["grassDistance"] or (dx * fwd.x + dy * fwd.y) < dist * 0.78:
        continue
    for k in range(NL):
        for _ in range(int(g[i, j, k])):
            px_, py_ = x + rng.uniform(-cell / 2, cell / 2), y + rng.uniform(-cell / 2, cell / 2)
            layer_pts[k].append((px_, py_, height(px_, py_)))
print("RESULT preview ground cover points", [len(p_) for p_ in layer_pts])


def scatter(points, model):
    col, objs = import_model(model)
    src = [o for o in objs if o.type == 'MESH'][0]
    pm = bpy.data.meshes.new(model + "_pts")
    pm.from_pydata(points, [], [])
    po = bpy.data.objects.new(model + "_pts", pm)
    scene.collection.objects.link(po)
    mod = po.modifiers.new("gn", 'NODES')
    tree = bpy.data.node_groups.new(model + "_gn", 'GeometryNodeTree')
    tree.interface.new_socket("Geometry", in_out='INPUT', socket_type='NodeSocketGeometry')
    tree.interface.new_socket("Geometry", in_out='OUTPUT', socket_type='NodeSocketGeometry')
    gi = tree.nodes.new("NodeGroupInput"); go = tree.nodes.new("NodeGroupOutput")
    inst = tree.nodes.new("GeometryNodeInstanceOnPoints")
    info = tree.nodes.new("GeometryNodeObjectInfo"); info.inputs["Object"].default_value = src; info.transform_space = 'RELATIVE'
    rv = tree.nodes.new("FunctionNodeRandomValue"); rv.data_type = 'FLOAT_VECTOR'
    vv = [i for i in rv.inputs if i.type == 'VECTOR']
    vv[0].default_value = (0, 0, 0); vv[1].default_value = (0, 0, 6.283)
    sc = tree.nodes.new("FunctionNodeRandomValue"); sc.data_type = 'FLOAT'
    fl = [i for i in sc.inputs if i.type == 'VALUE' and i.name in ('Min', 'Max')]  # index-free: socket order differs by Blender version
    fl[0].default_value = 0.8; fl[1].default_value = 1.3
    tree.links.new(gi.outputs[0], inst.inputs["Points"])
    tree.links.new(info.outputs["Geometry"], inst.inputs["Instance"])
    tree.links.new([o for o in rv.outputs if o.type == 'VECTOR'][0], inst.inputs["Rotation"])
    tree.links.new([o for o in sc.outputs if o.type == 'VALUE'][0], inst.inputs["Scale"])
    tree.links.new(inst.outputs[0], go.inputs[0])
    mod.node_group = tree
    src.hide_render = True
    po.visible_shadow = False    # Unity terrain details cast no shadows
    scene.collection.children.link(col)


for spec_, pts_ in zip(L["details"], layer_pts):
    if pts_:
        scatter(pts_, spec_["model"])

# sky, sun, camera
world = bpy.data.worlds.new("w")
scene.world = world
world.use_nodes = True
wn = world.node_tree
env = wn.nodes.new("ShaderNodeTexEnvironment")
env.image = bpy.data.images.load(os.path.join(ART, "Sky", "sky_farm_2k.hdr"))
mp = wn.nodes.new("ShaderNodeMapping")
mp.inputs["Rotation"].default_value = (0, 0, math.radians(L.get("skyRotation", 0)))
tc = wn.nodes.new("ShaderNodeTexCoord")
wn.links.new(tc.outputs["Generated"], mp.inputs["Vector"])
wn.links.new(mp.outputs["Vector"], env.inputs["Vector"])
wn.links.new(env.outputs["Color"], wn.nodes["Background"].inputs["Color"])
# The sky lights the scene at 0.9 but is shown to the camera at Unity's skybox exposure (1.35 at this view exposure).
lp = wn.nodes.new("ShaderNodeLightPath")
st = wn.nodes.new("ShaderNodeMapRange")
st.inputs["To Min"].default_value = 0.9
st.inputs["To Max"].default_value = 2.05
wn.links.new(lp.outputs["Is Camera Ray"], st.inputs["Value"])
wn.links.new(st.outputs["Result"], wn.nodes["Background"].inputs["Strength"])
sun = bpy.data.objects.new("sun", bpy.data.lights.new("sun", 'SUN'))
d = Vector(L["sun"]["dir"]).normalized()
sun.rotation_euler = (-d).to_track_quat('Z', 'Y').to_euler()
sun.data.energy = L["sun"]["intensity"] * 4.0   # Unity intensity 1.0 (no 1/pi in its Lambert) at this preview exposure
sun.data.color = L["sun"]["color"]
sun.data.angle = math.radians(1.5)
scene.collection.objects.link(sun)
cd = bpy.data.cameras.new("cam")
cd.sensor_fit = 'VERTICAL'
cd.angle_y = math.radians(cam["fovY"])
co = bpy.data.objects.new("cam", cd)
co.location = cam["pos"]
co.rotation_euler = (Vector(cam["target"]) - Vector(cam["pos"])).to_track_quat('-Z', 'Y').to_euler()
scene.collection.objects.link(co)
scene.camera = co
cd.clip_end = 1500
scene.render.engine = 'CYCLES'
scene.cycles.samples = SAMPLES
scene.cycles.use_denoising = True
scene.render.resolution_x, scene.render.resolution_y = 1280, 720
scene.cycles.transparent_max_bounces = 512   # many stacked alpha cards; too low a limit renders them black
# Standard view: closest to Unity's Neutral tonemap, so colors tuned here carry over
scene.view_settings.view_transform = 'Standard'
scene.view_settings.exposure = L.get('previewExposure', -0.6)
scene.render.filepath = OUT
bpy.ops.render.render(write_still=True)
print("RESULT preview", OUT)
