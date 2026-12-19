"""Blender preview of a built person (NOT a Unity screenshot).

  python3 -I preview.py <fbx> <people_dir> <out.png> <action|none> key=value ...
  keys: shirt pants shoes hair hairColor skin view(front|side|three) bg(studio|ranch)
"""
import bpy, sys, os, json, math
from mathutils import Vector
a = sys.argv[sys.argv.index('--') + 1:] if '--' in sys.argv else sys.argv[1:]
FBX, PEOPLE, OUT, ACTION = a[:4]
kv = dict(x.split('=', 1) for x in a[4:])
man = json.load(open(os.path.join(PEOPLE, 'Data', 'people_manifest.json')))
model = os.path.splitext(os.path.basename(FBX))[0]
bpy.ops.wm.read_factory_settings(use_empty=True)
bpy.ops.import_scene.fbx(filepath=FBX)
TEX = os.path.join(PEOPLE, 'Art', 'Textures')
mats = man['materials'][model]
rider = man['riders'].get(model)
hc = man['hairColors'][kv.get('hairColor', 'brown')]


def build_mat(name, spec, base=None):
    m = bpy.data.materials.new(name + '_pv'); m.use_nodes = True
    nt = m.node_tree; b = nt.nodes['Principled BSDF']
    b.inputs['Roughness'].default_value = 1 - spec.get('smoothness', 0.3)
    t = nt.nodes.new('ShaderNodeTexImage'); t.image = bpy.data.images.load(os.path.join(TEX, base or spec['base']), check_existing=True)
    if (base or spec['base']).startswith('Print_'): t.extension = 'CLIP'
    col = t.outputs['Color']
    tintc = hc if spec.get('hairTint') else (spec['color'][:3] if spec.get('color') else None)
    if tintc:
        mix = nt.nodes.new('ShaderNodeMix'); mix.data_type = 'RGBA'; mix.blend_type = 'MULTIPLY'
        mix.inputs['Factor'].default_value = 1.0; nt.links.new(col, mix.inputs[6]); mix.inputs[7].default_value = (*tintc, 1)
        col = mix.outputs[2]
    nt.links.new(col, b.inputs['Base Color'])
    if spec.get('alphaClip'):
        nt.links.new(t.outputs['Alpha'], b.inputs['Alpha'])
    if spec.get('normal'):
        n = nt.nodes.new('ShaderNodeTexImage'); n.image = bpy.data.images.load(os.path.join(TEX, spec['normal']), check_existing=True)
        n.image.colorspace_settings.name = 'Non-Color'
        nm = nt.nodes.new('ShaderNodeNormalMap'); nt.links.new(n.outputs['Color'], nm.inputs['Color']); nt.links.new(nm.outputs['Normal'], b.inputs['Normal'])
    if name == 'M_Skin':
        b.inputs['Subsurface Weight'].default_value = 0.08
    return m


show = None
if rider:
    sel = {k: kv.get(k, rider['defaults'][k]) for k in ('shirt', 'pants', 'shoes', 'hair')}
    worn = {}
    for k, v in sel.items():
        od = rider['options'][k][v]
        for mesh in od['meshes']: worn[mesh] = od['material'] if mesh in od.get('materialOn', od['meshes']) else None
    for mesh, by in rider.get('conditionalHide', {}).items():
        if mesh in worn and any(b in worn for b in by): worn.pop(mesh)
    show = set(worn) | {'Eyes', 'Eyebrows', 'Eyelashes', 'Cornea'}
    for piece, hiders in rider['bodyPieces'].items():
        if not any(h in worn for h in hiders): show.add(piece)
skin = kv.get('skin', 'white')
for o in list(bpy.data.objects):
    if o.type != 'MESH': continue
    if show is not None and o.name not in show:
        bpy.data.objects.remove(o, do_unlink=True); continue
    newm = []
    for slot in o.data.materials:
        nm = slot.name.split('.')[0]
        if rider and worn.get(o.name): nm = worn[o.name]
        spec = mats.get(nm)
        if spec is None: newm.append(slot); continue
        if spec.get('base') is None:
            m = bpy.data.materials.new(nm + '_pv'); m.use_nodes = True; bb = m.node_tree.nodes['Principled BSDF']
            bb.inputs['Alpha'].default_value = 0.0; bb.inputs['Roughness'].default_value = 0.05; newm.append(m); continue
        base = spec['variants'][skin] if 'variants' in spec else None
        newm.append(build_mat(nm, spec, base))
    for i, m in enumerate(newm): o.data.materials[i] = m
arm = [o for o in bpy.data.objects if o.type == 'ARMATURE'][0]
if ACTION != 'none':
    act = [x for x in bpy.data.actions if x.name.endswith(ACTION)]
    if act:
        arm.animation_data_create(); arm.animation_data.action = act[0]
        bpy.context.scene.frame_set(int(kv.get('frame', 1)))
bpy.context.view_layer.update()
dg = bpy.context.evaluated_depsgraph_get()
pts = []
for o in bpy.data.objects:
    if o.type == 'MESH':
        e = o.evaluated_get(dg); me = e.to_mesh(); pts += [o.matrix_world @ v.co for v in list(me.vertices)[::5]]; e.to_mesh_clear()
mn = Vector([min(p[i] for p in pts) for i in range(3)]); mx = Vector([max(p[i] for p in pts) for i in range(3)])
ctr = (mn + mx) / 2; hgt = mx.z - mn.z
# FBX import turns Blender -Y forward into... keep: the model faces the direction its eyes point
fw = Vector((0, -1, 0))
eyes = bpy.data.objects.get('Eyes')
sc = bpy.context.scene
view = kv.get('view', 'three')
d = {'front': fw, 'side': Vector((1, 0, 0)), 'three': (fw + Vector((0.8, 0, 0))).normalized(), 'back': -fw}[view]
cam = bpy.data.objects.new('cam', bpy.data.cameras.new('cam')); sc.collection.objects.link(cam); sc.camera = cam
cam.data.lens = float(kv.get('lens', 85))
zoom = float(kv.get('zoom', 1.0))
cam.location = ctr + d * max(hgt, 1.0) * 3.6 / zoom + Vector((0, 0, hgt * 0.06))
if kv.get('focus') == 'waist':
    ctr = Vector((ctr.x, ctr.y, mn.z + hgt * 0.56)); cam.location = ctr + d * 1.2
if kv.get('focus') == 'knee':
    ctr = Vector((ctr.x, ctr.y, mn.z + hgt * 0.28)); cam.location = ctr + d * 1.1
if kv.get('focus') == 'head':
    ctr = Vector((ctr.x, ctr.y, mx.z - 0.14)); cam.location = ctr + d * 1.1 + Vector((0, 0, 0.02))
cam.rotation_euler = (ctr - cam.location).to_track_quat('-Z', 'Y').to_euler()
bpy.ops.mesh.primitive_plane_add(size=30, location=(ctr.x, ctr.y, mn.z))
g = bpy.context.object; gm = bpy.data.materials.new('g'); gm.use_nodes = True
gm.node_tree.nodes['Principled BSDF'].inputs['Base Color'].default_value = (0.42, 0.38, 0.3, 1); g.data.materials.append(gm)
sun = bpy.data.objects.new('sun', bpy.data.lights.new('sun', 'SUN')); sun.data.energy = 3.2; sun.data.angle = 0.15
sc.collection.objects.link(sun)
sun.rotation_euler = ((d + Vector((0.9, 0.3, 0)) + Vector((0, 0, 1.5))).normalized()).to_track_quat('Z', 'Y').to_euler()
w = bpy.data.worlds.new('w'); sc.world = w; w.use_nodes = True
w.node_tree.nodes['Background'].inputs[0].default_value = (0.62, 0.73, 0.88, 1); w.node_tree.nodes['Background'].inputs[1].default_value = 0.85
sc.render.engine = 'CYCLES'; sc.cycles.samples = int(kv.get('samples', 48)); sc.cycles.use_denoising = True
sc.render.resolution_x = int(kv.get('w', 600)); sc.render.resolution_y = int(kv.get('h', 900))
sc.view_settings.view_transform = 'AgX'
sc.render.filepath = OUT
bpy.ops.render.render(write_still=True)
print('DONE', OUT, round(hgt, 3))
