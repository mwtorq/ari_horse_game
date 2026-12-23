"""Blender preview of the breeds in Assets/Breeds/Resources/Breeds/breeds.json, built on the Unity horse FBX
files the same way Breeds/HorseBreed.cs and Breeds/Editor/BreedSetup.cs shape them in the game. Not part of the build.

    python3 Tools/blender/breed_preview.py Assets/Ranch/Art Assets/Breeds/Resources/Breeds/breeds.json /tmp/out Saddlebred base:AkhalTekeHorse

Writes /tmp/out_0.png, /tmp/out_1.png ... one per name ('base:Model' = the model unchanged). Env: VIEW=front for a
three-quarter front view, TACK=1 to keep the saddle and bridle, COAT=n for a breed's n-th coat, SAMPLES=n."""
import bpy, json, math, os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from breed_rigs import RIGS
from mathutils import Matrix, Vector
ART, SPEC, OUT = os.path.abspath(sys.argv[1]), sys.argv[2], sys.argv[3]
NAMES = sys.argv[4:]
_spec = json.load(open(SPEC))
BREEDS = {b['name']: b for b in _spec['breeds'] if not b.get('starterOnly')} if isinstance(_spec.get('breeds'), list) else _spec
ASSETS = os.path.dirname(os.path.dirname(os.path.abspath(ART)))
MATS = {m["name"]: m for m in json.load(open(os.path.join(ART, "materials.json")))["materials"]}
bpy.ops.wm.read_factory_settings(use_empty=True)
sc = bpy.context.scene

def img(rel, nc=False):
    i = bpy.data.images.load(os.path.join(ART, rel) if not os.path.isabs(rel) else rel, check_existing=True)
    if nc: i.colorspace_settings.name = 'Non-Color'
    return i

def material(name, base_override=None, tint=(1,1,1)):
    spec = MATS.get(name, {})
    m = bpy.data.materials.new(name + "_pv"); m.use_nodes = True
    nt = m.node_tree; p = nt.nodes["Principled BSDF"]
    p.inputs["Roughness"].default_value = 1 - spec.get("smoothness", 0.3)
    base = base_override or spec.get("base")
    if base:
        t = nt.nodes.new("ShaderNodeTexImage"); t.image = img(base)
        mix = nt.nodes.new("ShaderNodeMix"); mix.data_type = 'RGBA'; mix.blend_type = 'MULTIPLY'
        mix.inputs["Factor"].default_value = 1; mix.inputs[7].default_value = (*tint, 1)
        nt.links.new(t.outputs["Color"], mix.inputs[6]); nt.links.new(mix.outputs[2], p.inputs["Base Color"])
        if spec.get("alphaClip"):
            c = nt.nodes.new("ShaderNodeMath"); c.operation = 'GREATER_THAN'; c.inputs[1].default_value = spec["alphaClip"]
            nt.links.new(t.outputs["Alpha"], c.inputs[0]); nt.links.new(c.outputs[0], p.inputs["Alpha"])
    if spec.get("normal"):
        t = nt.nodes.new("ShaderNodeTexImage"); t.image = img(spec["normal"], True)
        nm = nt.nodes.new("ShaderNodeNormalMap"); nm.inputs["Strength"].default_value = spec.get("normalScale", 1)
        nt.links.new(t.outputs["Color"], nm.inputs["Color"]); nt.links.new(nm.outputs["Normal"], p.inputs["Normal"])
    return m

def horse_space_edit(arm, bone, M_edit):
    pb = arm.pose.bones[bone]
    W = arm.matrix_world @ pb.matrix
    head = W.translation.copy()
    pb.matrix = arm.matrix_world.inverted() @ Matrix.Translation(head) @ M_edit @ Matrix.Translation(-head) @ W
    bpy.context.view_layer.update()

def find(arm, key):
    return [b.name for b in arm.pose.bones if key in b.name]

import numpy as np
def shape_mesh(o, arm, b, R):
    BODY, NECKB, LEGB = R['body'], R['neck'], R['legs']
    """Breed body shape: wider/deeper barrel, thicker neck and legs. Pushes each vertex away from the bones
    it is skinned to (perpendicular to the bone), weighted by its skin weights. Same maths as HorseBreed.cs."""
    wide, neck, legs = b.get("wide", 1.0), b.get("neck", 1.0), b.get("legs", 1.0)
    deep = b.get("deep", wide)
    if wide == neck == legs == deep == 1.0: return
    mw = o.matrix_world; inv = mw.inverted(); aw = arm.matrix_world
    seg = {bn.name: (np.array(aw @ bn.head_local), np.array(aw @ bn.tail_local)) for bn in arm.data.bones}
    gname = {g.index: g.name for g in o.vertex_groups}
    spine_z = np.mean([h[2] for n_, (h, t) in seg.items() if any(k in n_ for k in BODY[:1])])
    for v in o.data.vertices:
        p = np.array(mw @ v.co); d = np.zeros(3)
        for g in v.groups:
            nm = gname.get(g.group)
            if nm not in seg or g.weight < 1e-3: continue
            if any(k in nm for k in BODY): k = wide; kind = "body"
            elif any(k in nm for k in NECKB): k = neck; kind = "radial"
            elif any(k in nm for k in LEGB): k = legs; kind = "radial"
            else: continue
            if k == 1.0: continue
            h, t = seg[nm]; ax = t - h; L = np.dot(ax, ax)
            u = np.clip(np.dot(p - h, ax) / max(L, 1e-9), 0, 1); q = h + u * ax
            off = p - q
            if kind == "body":
                # spine line: wider sideways, deeper only below the spine, length unchanged
                off = off - np.dot(off, ax) / max(L, 1e-9) * ax
                lat = np.array([off[0], 0, 0]); vert = np.array([0, 0, min(0.0, p[2] - spine_z)])
                d += g.weight * ((k - 1) * lat + (deep - 1) * vert)
            else:
                off = off - np.dot(off, ax) / max(L, 1e-9) * ax
                d += g.weight * (k - 1) * off
        v.co = inv @ (mw @ v.co + __import__("mathutils").Vector(d))

def place(spec_name, x):
    model = "AkhalTekeHorse"; b = {}
    if spec_name.startswith("base:"): model = spec_name[5:]
    else: b = BREEDS[spec_name]; model = b.get("model", model)
    before = set(bpy.data.objects)
    bpy.ops.import_scene.fbx(filepath=os.path.join(ART, "Models", model + ".fbx"))
    new = [o for o in bpy.data.objects if o not in before]
    arm = [o for o in new if o.type == 'ARMATURE'][0]
    c = b.get("coats", [{}])[int(os.environ.get("COAT", "0")) % max(1, len(b.get("coats", [{}])))] if b else {}
    coat = os.path.join(ASSETS, c["texture"]) if c.get("texture") else None
    tint = tuple(c.get("tint", (1,1,1))); hair = tuple(c.get("hair", (1,1,1)))
    b = dict(b); b.setdefault("noTack", os.environ.get("TACK") != "1")
    for o in new:
        if o.type == 'MESH':
            if b.get("noTack") and (o.name in ("AkhalSaddle", "AkhalBridle") or (o.data.materials and o.data.materials[0].name.split(".")[0] in ("horse_tack", "horse_shoe"))):
                o.hide_render = True
            for s in o.material_slots:
                n = s.material.name.split(".")[0]
                if n.endswith("_coat") or n == "horse_coat": s.material = material(n, coat, tint)
                elif "hair" in n: s.material = material(n, None, hair)
                else: s.material = material(n)
    for o in new:
        if o.type == 'MESH' and o.vertex_groups: shape_mesh(o, arm, b, RIGS[model])
    # bake the Idle pose at frame 1, then drop the action so edits stick
    act = [a for a in bpy.data.actions if a.name.endswith("|Idle")]
    arm.animation_data_create(); arm.animation_data.action = act[0]
    if hasattr(arm.animation_data, "action_slot") and act[0].slots: arm.animation_data.action_slot = act[0].slots[0]
    sc.frame_set(b.get("frame", 1)); bpy.context.view_layer.update()
    basis = {pb.name: pb.matrix_basis.copy() for pb in arm.pose.bones}
    arm.animation_data.action = None
    for pb in arm.pose.bones: pb.matrix_basis = basis[pb.name]
    bpy.context.view_layer.update()
    lift = 0.0
    roles = RIGS[model]["roles"]
    for e in b.get("edits", []):
        for bone in find(arm, roles.get(e["bone"], e["bone"])):
            if "pitch" in e: horse_space_edit(arm, bone, Matrix.Rotation(math.radians(e["pitch"]), 4, 'X'))
            if "scale" in e: horse_space_edit(arm, bone, Matrix.Scale(e["scale"], 4))
    # longer or shorter legs: scale from the elbow and stifle down, and raise the body to keep hooves on the ground
    ls = b.get("legLength", 1.0)
    if ls != 1.0:
        hs = []
        for key in (roles["fore"], roles["hind"]):
            for bone in find(arm, key):
                hs.append((arm.matrix_world @ arm.pose.bones[bone].matrix).translation.z)
                horse_space_edit(arm, bone, Matrix.Scale(ls, 4))
        lift = (ls - 1) * sum(hs) / len(hs)
    root = [o for o in new if o.parent is None]
    s = b.get("size", 1.0)
    for o in root:
        o.location.x += x; o.location.z += lift * s; o.scale = [v * s for v in o.scale]
    return arm


def setup():
    w = bpy.data.worlds.new("w"); sc.world = w; w.use_nodes = True
    sky = w.node_tree.nodes.new("ShaderNodeTexSky")
    try: sky.sky_type = 'NISHITA'
    except Exception: pass
    bg = w.node_tree.nodes["Background"]; bg.inputs[1].default_value = 0.35
    w.node_tree.links.new(sky.outputs[0], bg.inputs[0])
    sun = bpy.data.objects.new("sun", bpy.data.lights.new("sun", 'SUN')); sun.data.energy = 3.2
    sun.rotation_euler = (math.radians(50), 0, math.radians(-55)); sc.collection.objects.link(sun)
    bpy.ops.mesh.primitive_plane_add(size=40)
    g = bpy.context.object; m = material("ground", os.path.join(ART, "Textures/terrain_grass_diff.jpg"), (0.75,0.75,0.7))
    g.data.materials.append(m)
    uv = g.data.uv_layers.active.data
    for l in uv: l.uv = l.uv * 14
    cam = bpy.data.objects.new("cam", bpy.data.cameras.new("cam")); sc.collection.objects.link(cam); sc.camera = cam
    cam.data.lens = 50
    if os.environ.get("VIEW") == "front":
        cam.location = (3.6, -4.6, 1.6); cam.rotation_euler = (math.radians(84), 0, math.radians(38))
    else:
        cam.location = (6.2, -1.9, 1.35); cam.rotation_euler = (math.radians(86), 0, math.radians(72))
    sc.render.engine = 'CYCLES'; sc.cycles.samples = int(os.environ.get("SAMPLES", "32")); sc.cycles.device = 'CPU'
    sc.render.resolution_x, sc.render.resolution_y = 900, 760
    sc.view_settings.view_transform = 'AgX' if 'AgX' in [x.identifier for x in sc.view_settings.bl_rna.properties['view_transform'].enum_items] else 'Filmic'

for i, n in enumerate(NAMES):
    bpy.ops.wm.read_factory_settings(use_empty=True)
    sc = bpy.context.scene
    setup()
    place(n, 0.0)
    sc.render.filepath = OUT + f"_{i}.png"
    bpy.ops.render.render(write_still=True)
