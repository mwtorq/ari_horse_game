"""The ranch pickup that pulls the two-horse trailer (B313): the pickup from Comrade1280's
"Generic passenger car pack" (CC-BY 4.0, a fictional brandless design, the same pack as the opening's SUV),
repainted a sun-faded ranch red. Made from Tools/opening/build_car.py.

Run (pip bpy 5.3):
  python3 -I build_truck.py -- <pack_dir> <unity_assets_dir> [preview.png] [samples]

<pack_dir> is the unzipped glTF pack (scene.gltf, scene.bin, textures/). Writes Trailer/Resources/Trailer/Truck.fbx
with its textures beside it (the FBX importer makes the materials) and truck.json. The car faces Unity +Z with its wheels on
y = 0; the four wheels are separate objects (Wheel_FL, Wheel_FR, Wheel_RL, Wheel_RR) pivoted on their axles
so Unity can spin them. With a preview path it renders a Cycles preview (a Blender preview, not a Unity
screenshot).

Blender space: Z up, metres. The car's nose points to -Y (Unity +Z; Unity space is (-x, z, -y)).
"""
import bpy, sys, os, math, json
from mathutils import Vector, Matrix

argv = sys.argv[sys.argv.index('--') + 1:]
PACK, ART = argv[0], argv[1]
PREVIEW = argv[2] if len(argv) > 2 else None
SAMPLES = int(argv[3]) if len(argv) > 3 else 64
MODELS = TEX = os.path.join(ART, 'Trailer', 'Resources', 'Trailer')
ART = MODELS
os.makedirs(MODELS, exist_ok=True)
os.makedirs(TEX, exist_ok=True)

PAINT = (92, 31, 27)         # sun-faded dark ranch red, sRGB

bpy.ops.wm.read_factory_settings(use_empty=True)
bpy.ops.import_scene.gltf(filepath=os.path.join(PACK, 'scene.gltf'))


def bounds(o):
    pts = [o.matrix_world @ Vector(c) for c in o.bound_box]
    return Vector([min(p[i] for p in pts) for i in range(3)]), Vector([max(p[i] for p in pts) for i in range(3)])


def chain(o):
    while o:
        yield o.name
        o = o.parent


# ------------------------------------------------------------------ pick the pickup out of the pack
body_parts = [o for o in bpy.data.objects if o.type == 'MESH' and any(n.startswith('Pickup Body') for n in chain(o))]
lo = Vector((min(bounds(o)[0][i] for o in body_parts) for i in range(3)))
hi = Vector((max(bounds(o)[1][i] for o in body_parts) for i in range(3)))
keep = []
for o in bpy.data.objects:
    if o.type != 'MESH':
        continue
    a, b = bounds(o)
    c = (a + b) / 2
    if lo.x - 0.1 < c.x < hi.x + 0.1 and lo.y - 0.1 < c.y < hi.y + 0.1:
        keep.append(o)
for o in keep:
    mw = o.matrix_world.copy()
    o.parent = None
    o.matrix_world = mw
for o in list(bpy.data.objects):
    if o not in keep:
        bpy.data.objects.remove(o)
for o in keep:
    bpy.context.view_layer.objects.active = o
    for x in bpy.data.objects: x.select_set(x == o)
    bpy.ops.object.transform_apply(location=True, rotation=True, scale=True)

wheels = [o for o in keep if o.data.materials and o.data.materials[0].name.startswith('Wheel')]
assert len(wheels) == 4, [o.name for o in wheels]
centres = [(bounds(w)[0] + bounds(w)[1]) / 2 for w in wheels]
mid = sum(centres, Vector()) / 4
# The long axis: the two wheels nearest each other share an axle.
pairs = sorted(((centres[i] - centres[j]).length, i, j) for i in range(4) for j in range(i + 1, 4))
_, i0, j0 = pairs[0]
axle_a = (centres[i0] + centres[j0]) / 2
rest = [k for k in range(4) if k not in (i0, j0)]
axle_b = (centres[rest[0]] + centres[rest[1]]) / 2
along = (axle_b - axle_a); along.z = 0; along.normalize()

# Which axle is the front: on a pickup the cab (and all its glass) sits ahead of the bed.
glass = [o for o in keep if o.data.materials and o.data.materials[0].name.startswith('Glass')][0]
gc = sum((glass.matrix_world @ v.co for v in glass.data.vertices), Vector()) / len(glass.data.vertices)
front_dir = along if (gc - mid).dot(along) > 0 else -along
print('RESULT wheelbase', round((axle_b - axle_a).length, 3), 'front', [round(x, 3) for x in front_dir])
if os.environ.get('TRUCK_FLIP') == '1':
    front_dir = -front_dir

# Rotate so the nose points to -Y, centre between the axles at the origin, wheels on z = 0.
ang = math.atan2(front_dir.y, front_dir.x) - math.atan2(-1.0, 0.0)
M = Matrix.Rotation(-ang, 4, 'Z') @ Matrix.Translation(Vector((-mid.x, -mid.y, 0)))
for o in keep:
    o.data.transform(M)
    o.data.update()
zmin = min(bounds(w)[0].z for w in wheels)
for o in keep:
    o.data.transform(Matrix.Translation((0, 0, -zmin)))

# ------------------------------------------------------------------ textures and materials
from PIL import Image
import numpy as np

src = os.path.join(PACK, 'textures')
MATS = {}


def save(im, name, size):
    im = im.resize((size, size), Image.LANCZOS)
    path = os.path.join(TEX, name)
    im.save(path, quality=90) if name.endswith('.jpg') else im.save(path, optimize=True)
    return name


def ms_map(mr_file, name, size):
    """URP metallic/smoothness: R metallic (glTF B), A smoothness (1 - glTF G)."""
    a = np.array(Image.open(os.path.join(src, mr_file)).convert('RGB')).astype(np.uint8)
    out = np.zeros(a.shape[:2] + (4,), np.uint8)
    out[..., 0] = a[..., 2]
    out[..., 3] = 255 - a[..., 1]
    return save(Image.fromarray(out, 'RGBA'), name, size)


def spec(name, base='', ms='', color=(1, 1, 1, 1), smooth=0.5, metal=0.0, transparent=False, double=False):
    MATS[name] = {'name': name, 'color': list(color), 'baseMap': base, 'normalMap': '', 'msMap': ms, 'aoMap': '',
                  'smoothness': smooth, 'metallic': metal, 'emission': [0, 0, 0], 'transparent': transparent,
                  'doubleSided': double, 'alphaClip': 0.0}


# Paint: the pack's body map is grey (near-black paint, chrome, black trim). Retint only the paint, which the
# metal/roughness map marks as glossy non-metal (G 27, B 0).
body_mat = [o for o in keep if o.data.materials and o.data.materials[0].name.startswith('Body')][0].data.materials[0]
def img0(mat, socket):
    b = mat.node_tree.nodes.get('Principled BSDF')
    for l in mat.node_tree.links:
        if l.to_node == b and l.to_socket.name == socket:
            n = l.from_node
            while n and n.type != 'TEX_IMAGE':
                n = n.inputs[0].links[0].from_node if n.inputs and n.inputs[0].links else None
            return os.path.basename(n.image.filepath) if n else None
bb = img0(body_mat, 'Base Color') or 'Body_7_baseColor.png'
print('RESULT body texture', bb)
gray = np.array(Image.open(os.path.join(src, bb)).convert('L')).astype(np.float32)
mr = np.array(Image.open(os.path.join(src, bb.replace('baseColor', 'metallicRoughness').replace('.jpeg', '.png'))).convert('RGB')).astype(np.int16)
paint = (np.abs(mr[..., 1] - 27) < 6) & (mr[..., 2] < 8)
k = np.clip((gray + 2.0) / 16.0, 0.0, 1.9) ** 0.85
rgb = np.repeat(gray[..., None], 3, axis=2)
for c in range(3):
    rgb[..., c] = np.where(paint, np.clip(PAINT[c] * k, 0, 255), rgb[..., c])
body_col = save(Image.fromarray(rgb.astype(np.uint8), 'RGB'), 'Truck_Body_col.png', 1024)
# A road car's clear coat, not a mirror: soften the paint's gloss a little (roughness 27 -> 60).
mr2 = mr.copy()
mr2[..., 1] = np.where(paint, 120, mr[..., 1])     # dusty, sun-faded paint
Image.fromarray(mr2.astype(np.uint8), 'RGB').save('/tmp/truck_mr.png')
a = mr2.astype(np.uint8)
out = np.zeros(a.shape[:2] + (4,), np.uint8); out[..., 0] = a[..., 2]; out[..., 3] = 255 - a[..., 1]
body_ms = save(Image.fromarray(out, 'RGBA'), 'Truck_Body_ms.png', 1024)
spec('Truck_Body', body_col, body_ms, smooth=1.0)

wheel_mat = wheels[0].data.materials[0]
def img_of(mat, socket):
    b = mat.node_tree.nodes.get('Principled BSDF')
    for l in mat.node_tree.links:
        if l.to_node == b and l.to_socket.name == socket:
            n = l.from_node
            while n and n.type != 'TEX_IMAGE':
                n = n.inputs[0].links[0].from_node if n.inputs and n.inputs[0].links else None
            return os.path.basename(n.image.filepath) if n else None
    return None
wb = img_of(wheel_mat, 'Base Color') or 'Wheel_3_baseColor.png'
wheel_col = save(Image.open(os.path.join(src, wb)).convert('RGB'), 'Truck_Wheel_col.jpg', 512)
wheel_ms = ms_map(wb.replace('baseColor', 'metallicRoughness').replace('.jpeg', '.png'), 'Truck_Wheel_ms.png', 512)
spec('Truck_Wheel', wheel_col, wheel_ms, smooth=1.0)
optics = save(Image.open(os.path.join(src, 'Optics_baseColor.jpeg')).convert('RGB'), 'Truck_Optics_col.jpg', 512)
spec('Truck_Optics', optics, '', smooth=0.85)
spec('Truck_Glass', '', '', color=(0.04, 0.05, 0.05, 0.62), smooth=0.95, transparent=True, double=True)

# Blender materials named like the specs (the preview and the FBX material names).
def bmat(name, base=None, ms=None, color=(1, 1, 1, 1), rough=0.4, metal=0.0, alpha=1.0):
    m = bpy.data.materials.new(name); m.use_nodes = True
    nt = m.node_tree; b = nt.nodes['Principled BSDF']
    b.inputs['Base Color'].default_value = color
    b.inputs['Roughness'].default_value = rough
    b.inputs['Metallic'].default_value = metal
    if base:
        t = nt.nodes.new('ShaderNodeTexImage'); t.image = bpy.data.images.load(os.path.join(TEX, base))
        nt.links.new(t.outputs['Color'], b.inputs['Base Color'])
    if ms:
        t = nt.nodes.new('ShaderNodeTexImage'); t.image = bpy.data.images.load(os.path.join(TEX, ms))
        t.image.colorspace_settings.name = 'Non-Color'
        sep = nt.nodes.new('ShaderNodeSeparateColor'); nt.links.new(t.outputs['Color'], sep.inputs['Color'])
        inv = nt.nodes.new('ShaderNodeMath'); inv.operation = 'SUBTRACT'; inv.inputs[0].default_value = 1.0
        nt.links.new(t.outputs['Alpha'], inv.inputs[1])
        nt.links.new(inv.outputs['Value'], b.inputs['Roughness'])
        nt.links.new(sep.outputs['Red'], b.inputs['Metallic'])
    if alpha < 1:
        b.inputs['Alpha'].default_value = alpha
    return m

NEW = {
    'Body': bmat('Truck_Body', body_col, body_ms),
    'Wheel': bmat('Truck_Wheel', wheel_col, wheel_ms),
    'Optics': bmat('Truck_Optics', optics, rough=0.15),
    'Glass': bmat('Truck_Glass', color=(0.03, 0.035, 0.04, 1), rough=0.05),   # opaque tinted: no cab interior
}
for o in keep:
    for i, m in enumerate(o.data.materials):
        for key, nm in NEW.items():
            if m.name.startswith(key):
                o.data.materials[i] = nm

# ------------------------------------------------------------------ objects: body, glass, four wheels
def join(objs, name):
    for x in bpy.data.objects: x.select_set(False)
    for o in objs: o.select_set(True)
    bpy.context.view_layer.objects.active = objs[0]
    if len(objs) > 1:
        bpy.ops.object.join()
    o = bpy.context.view_layer.objects.active
    o.name = o.data.name = name
    return o

glass_objs = [o for o in keep if o.data.materials[0].name == 'Truck_Glass']
body_objs = [o for o in keep if o not in wheels and o not in glass_objs]
body = join(body_objs, 'TruckBody')
glass = join(glass_objs, 'TruckGlass')
radius = 0.0
for w in wheels:
    a, b = bounds(w)
    c = (a + b) / 2
    radius = max(radius, (b.z - a.z) / 2)
    w.data.transform(Matrix.Translation(-c)); w.location = c
    front = c.y < 0          # nose at -Y
    left = c.x > 0           # Blender +X is Unity -X; Unity's left is -X, so Blender +X is the car's left
    w.name = w.data.name = 'Wheel_' + ('F' if front else 'R') + ('L' if left else 'R')
for o in [body, glass] + wheels:
    o.data.validate(); o.data.update()

a = Vector((min(bounds(o)[0][i] for o in [body] + wheels) for i in range(3)))
b = Vector((max(bounds(o)[1][i] for o in [body] + wheels) for i in range(3)))
print('RESULT size', [round(x, 3) for x in (b - a)], 'wheel radius', round(radius, 3))

# ------------------------------------------------------------------ export
for x in bpy.data.objects: x.select_set(False)
objs = [body, glass] + wheels
for o in objs: o.select_set(True)
bpy.context.view_layer.objects.active = body
bpy.ops.export_scene.fbx(filepath=os.path.join(MODELS, 'Truck.fbx'), use_selection=True, apply_scale_options='FBX_SCALE_ALL',
                         bake_space_transform=True, object_types={'MESH'}, mesh_smooth_type='FACE',
                         use_mesh_modifiers=True, path_mode='STRIP', embed_textures=False, add_leaf_bones=False)
tris = 0
for o in objs:
    m = o.data; m.calc_loop_triangles(); tris += len(m.loop_triangles)
print('RESULT export Truck.fbx', len(objs), 'objects', tris, 'tris')
json.dump({'materials': list(MATS.values()), 'wheelRadius': round(radius, 4),
           'length': round(b.y - a.y, 3), 'width': round(b.x - a.x, 3), 'height': round(b.z - a.z, 3),
           'credit': 'Based on "Generic passenger car pack" by Comrade1280 (sketchfab.com/comrade1280), CC-BY-4.0'},
          open(os.path.join(ART, 'truck.json'), 'w'), indent=1)

# ------------------------------------------------------------------ preview
if PREVIEW:
    sc = bpy.context.scene
    sc.render.engine = 'CYCLES'; sc.cycles.samples = SAMPLES; sc.cycles.device = 'CPU'
    sc.render.resolution_x, sc.render.resolution_y = 1280, 720
    bpy.ops.mesh.primitive_plane_add(size=40)
    g = bpy.context.active_object; gm = bpy.data.materials.new('ground'); gm.use_nodes = True
    gm.node_tree.nodes['Principled BSDF'].inputs['Base Color'].default_value = (0.32, 0.27, 0.2, 1)
    gm.node_tree.nodes['Principled BSDF'].inputs['Roughness'].default_value = 0.95
    g.data.materials.append(gm)
    w = bpy.data.worlds.new('w'); sc.world = w; w.use_nodes = True
    w.node_tree.nodes['Background'].inputs['Color'].default_value = (0.55, 0.62, 0.72, 1)
    w.node_tree.nodes['Background'].inputs['Strength'].default_value = 0.8
    sun = bpy.data.objects.new('sun', bpy.data.lights.new('sun', 'SUN')); sc.collection.objects.link(sun)
    sun.data.energy = 3.5; sun.rotation_euler = (math.radians(50), 0, math.radians(30))
    cam = bpy.data.objects.new('cam', bpy.data.cameras.new('cam')); sc.collection.objects.link(cam); sc.camera = cam
    cam.data.lens = 40
    cam.location = (4.6, -6.4, 2.0)   # front-left three-quarter (nose at -Y)
    d = Vector((0, 0, 0.75)) - cam.location
    cam.rotation_euler = d.to_track_quat('-Z', 'Y').to_euler()
    sc.render.filepath = PREVIEW
    bpy.ops.render.render(write_still=True)
