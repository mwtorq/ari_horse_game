"""Strand ribbons grown on a townsfolk's own hair shell (B1475): hair made for this game, no outside hair assets.

  python3 -I hair_ribbons.py -- <unity/Assets/People> [--preview <dir>] [Name ...]

The named townsfolk's MakeHuman hair is a solid shell, which reads as a helmet. Earlier strand cards (B1450,
HairCards.cs) were small cards with loose tips, and the user found them spiky ("Hair does not look natural now").
This grows long, flat ribbons instead: each one starts somewhere on the shell and follows the hair's flow along the
surface (down for loose hair, toward the tie for a ponytail) until it nears the shell's own edge, lying 1 to 3 mm
out in loose layers. Nothing reaches past the shell's outline and nothing hangs free, so the outline stays the one
the user accepted, while the surface breaks into overlapping locks of fine strands.

Writes Art/Models/TownHair_<Name>.fbx (the person's rig plus a <Name>_HairStrands mesh skinned like the shell) and
Art/Textures/Town_HairRibbon_col.png (procedural strand texture, made here, so no license applies). PeopleBuilder
adds the ribbons beside the shell at prefab build time (TownHair.Swap) with the M_<Name>_HairStrands material from
people_unity.json, tinted with the person's hair colour.
"""
import bpy, bmesh, sys, os, math, json, random
import numpy as np
from mathutils import Vector
from mathutils.bvhtree import BVHTree
from mathutils.kdtree import KDTree
from PIL import Image

argv = sys.argv[sys.argv.index('--') + 1:] if '--' in sys.argv else sys.argv[1:]
PEOPLE = argv[0]; rest = argv[1:]
PREVIEW = None
if '--preview' in rest:
    i = rest.index('--preview'); PREVIEW = rest[i + 1]; rest = rest[:i] + rest[i + 2:]
ONLY = set(rest)
MODELS = os.path.join(PEOPLE, 'Art', 'Models'); TEX = os.path.join(PEOPLE, 'Art', 'Textures')
STRAND_TEX = 'Town_HairRibbon_col.png'

# name: style ('loose' flows down, 'tail' flows to the tie on the scalp, then down the tail), ribbon count
STYLES = {
    'Abby': ('loose', 420),
    'Arianna': ('tail', 420),
}


def strand_texture(path, S=512, cols=4, seed=1475):
    """Four columns of fine grey strands on clear alpha, roots fading in and ends tapering at different heights."""
    rng = np.random.default_rng(seed)
    rgb = np.zeros((S, S), np.float32); al = np.zeros((S, S), np.float32)
    ys = np.arange(S, dtype=np.float32)
    w = S // cols
    for col in range(cols):
        x0 = col * w
        for _ in range(42):                     # gaps between the strands let the shell show through
            cx = x0 + w * (0.06 + 0.88 * rng.random())
            start, end = S * 0.18 * rng.random(), S * (0.62 + 0.38 * rng.random())
            width = 0.7 + 1.1 * rng.random(); tone = 0.82 + 0.18 * rng.random()   # about as bright as the shell texture
            amp, freq, ph = 0.3 + 1.0 * rng.random(), 0.8 + 1.6 * rng.random(), rng.random() * 6.28
            t = ys / S
            x = cx + amp * np.sin(freq * 6.28 * t + ph) + (rng.random() - 0.5) * 0.05 * w * t * 4
            fade = np.clip((ys - start) / (S * 0.08), 0, 1) * np.clip((end - ys) / (S * 0.12), 0, 1)
            xi = np.arange(x0, x0 + w, dtype=np.float32)
            a = np.clip(width * (0.35 + 0.65 * fade)[:, None] + 0.5 - np.abs(xi[None, :] - x[:, None]), 0, 1)
            a *= (fade > 0)[:, None]
            sl = np.s_[:, x0:x0 + w]
            keep = a > al[sl]
            rgb[sl] = np.where(keep, tone * (0.85 + 0.15 * fade[:, None]), rgb[sl]); al[sl] = np.maximum(al[sl], a)
    Image.fromarray((np.dstack([rgb, rgb, rgb, al]) * 255 + 0.5).astype(np.uint8), 'RGBA').save(path)


def grow(name, style, count):
    bpy.ops.wm.read_factory_settings(use_empty=True)
    bpy.ops.import_scene.fbx(filepath=os.path.join(MODELS, f'Townsfolk_{name}.fbx'))
    arm = [o for o in bpy.data.objects if o.type == 'ARMATURE'][0]
    shell = bpy.data.objects[f'{name}_Hair']
    hb = arm.data.bones['head']
    c = arm.matrix_world @ (hb.head_local + (hb.tail_local - hb.head_local) * 0.5)
    bm = bmesh.new(); bm.from_mesh(shell.data); bm.transform(shell.matrix_world)
    bmesh.ops.remove_doubles(bm, verts=bm.verts, dist=1e-4)
    bm.normal_update()
    tree = BVHTree.FromBMesh(bm)
    edge = [v.co.copy() for v in bm.verts if v.is_boundary]
    kd = KDTree(max(1, len(edge)))
    for i, p in enumerate(edge): kd.insert(p, i)
    kd.balance()
    # The shell faces outward from the head: make each normal point away from the skull's middle.
    faces = [f for f in bm.faces if f.calc_area() > 0]
    areas = np.array([f.calc_area() for f in faces]); areas /= areas.sum()
    down = Vector((0, 0, -1))
    tie = None
    if style == 'tail':
        far = [v.co for v in bm.verts if (v.co - c).length > 0.14]
        if far:
            top = sorted(far, key=lambda p: -p.z)[:max(3, len(far) // 12)]
            tie = sum(top, Vector()) / len(top)
    rng = random.Random(1475 + len(name))

    def outward(p, n):
        return n if n.dot(p - c) >= 0 else -n

    def flow(p, n):
        if tie is not None and (p - c).length < 0.135:
            g = tie - p
        else:
            g = down.copy()
        g = g - n * g.dot(n)
        crown = (p - c); crown = crown - n * crown.dot(n)
        if g.length < 0.35 * max(1e-6, (tie - p).length if tie is not None and (p - c).length < 0.135 else 1.0):
            g = g + crown.normalized() * 0.6     # near the crown, away from it
        return g.normalized() if g.length > 1e-6 else None

    verts, faces_out, uvs = [], [], []
    made = 0
    for _ in range(count * 10):
        if made >= count: break
        f = faces[np.searchsorted(np.cumsum(areas), rng.random())] if len(faces) else None
        if f is None: break
        a, b, cc = [v.co for v in f.verts[:3]]
        r1, r2 = rng.random(), rng.random()
        if r1 + r2 > 1: r1, r2 = 1 - r1, 1 - r2
        p = a + (b - a) * r1 + (cc - a) * r2
        L = rng.uniform(0.07, 0.2); step = 0.01
        width = rng.uniform(0.012, 0.022); lift = rng.uniform(0.001, 0.003)
        pts = []
        for k in range(int(L / step) + 1):
            loc, n, _, d = tree.find_nearest(p)
            if loc is None or d > 0.01: break
            n = outward(loc, n.normalized())
            if kd.find(loc)[2] < 0.014 and k > 0: break      # stop short of the shell's own edge
            if n.z > 0.55: pts = []; break                       # the top of the head is the outline's edge in most views: left to the shell
            g = flow(loc, n)
            if g is None: break
            pts.append((loc.copy(), n.copy(), g))
            p = loc + g * step
        if len(pts) < 4: continue
        col = rng.randrange(4)
        u0, u1 = col / 4 + 0.01, (col + 1) / 4 - 0.01
        base = len(verts)
        for k, (loc, n, g) in enumerate(pts):
            t = k / (len(pts) - 1)
            side = n.cross(g).normalized() * width * (1 - 0.35 * t) * 0.5
            q = loc + n * lift
            verts += [q - side, q + side]
            uvs += [(u0, 1 - t), (u1, 1 - t)]
        for k in range(len(pts) - 1):
            i = base + 2 * k
            faces_out.append((i, i + 2, i + 3, i + 1))        # wound so the face normal points out from the head
        made += 1
    bm.free()
    me = bpy.data.meshes.new(f'{name}_HairStrands')
    me.from_pydata([tuple(v) for v in verts], [], faces_out)
    uvl = me.uv_layers.new(name='UVMap')
    for poly in me.polygons:
        for li in poly.loop_indices:
            uvl.data[li].uv = uvs[me.loops[li].vertex_index]
    ob = bpy.data.objects.new(f'{name}_HairStrands', me)
    bpy.context.scene.collection.objects.link(ob)
    # Skin weights from the shell under each ribbon point.
    for g in shell.vertex_groups: ob.vertex_groups.new(name=g.name)
    bpy.context.view_layer.objects.active = ob
    dt = ob.modifiers.new('w', 'DATA_TRANSFER'); dt.object = shell; dt.use_vert_data = True
    dt.data_types_verts = {'VGROUP_WEIGHTS'}; dt.vert_mapping = 'POLYINTERP_NEAREST'
    dt.layers_vgroup_select_src = 'ALL'; dt.layers_vgroup_select_dst = 'NAME'
    bpy.ops.object.modifier_apply(modifier='w')
    ob.parent = arm
    ob.matrix_parent_inverse = arm.matrix_world.inverted()
    am = ob.modifiers.new('Armature', 'ARMATURE'); am.object = arm
    mat = bpy.data.materials.new(f'M_{name}_HairStrands'); me.materials.append(mat)
    print(f'RESULT {name}: {made} ribbons, {len(verts)} vertices, {len(faces_out) * 2} triangles')
    return arm, shell, ob


def preview_mat(o, tex, color):
    m = o.data.materials[0] if o.data.materials else bpy.data.materials.new('m')
    if not o.data.materials: o.data.materials.append(m)
    m.use_nodes = True; nt = m.node_tree; nt.nodes.clear()
    bs = nt.nodes.new('ShaderNodeBsdfPrincipled'); out = nt.nodes.new('ShaderNodeOutputMaterial')
    nt.links.new(bs.outputs[0], out.inputs[0]); bs.inputs['Roughness'].default_value = 0.65
    if tex:
        tn = nt.nodes.new('ShaderNodeTexImage'); tn.image = bpy.data.images.load(tex)
        mix = nt.nodes.new('ShaderNodeMixRGB'); mix.blend_type = 'MULTIPLY'; mix.inputs[0].default_value = 1
        mix.inputs[2].default_value = list(color[:3]) + [1]
        nt.links.new(tn.outputs['Color'], mix.inputs[1]); nt.links.new(mix.outputs[0], bs.inputs['Base Color'])
        nt.links.new(tn.outputs['Alpha'], bs.inputs['Alpha'])
    else:
        bs.inputs['Base Color'].default_value = list(color[:3]) + [1]


def render(arm, path, yaw):
    sc = bpy.context.scene
    hp = arm.matrix_world @ arm.data.bones['head'].head_local + Vector((0, 0, 0.06))
    cam = bpy.data.objects.new('cam', bpy.data.cameras.new('cam')); sc.collection.objects.link(cam); sc.camera = cam
    cam.data.lens = 70
    off = Vector((0.92 * math.sin(yaw), -0.92 * math.cos(yaw), 0.08))
    cam.location = hp + off
    cam.rotation_euler = (hp - cam.location).to_track_quat('-Z', 'Y').to_euler()
    if not any(o.type == 'LIGHT' for o in sc.objects):
        for rot, e in (((0.9, 0.2, 0.7), 3.5), ((1.2, 0, -2.4), 1.2)):
            l = bpy.data.objects.new('sun', bpy.data.lights.new('sun', 'SUN')); sc.collection.objects.link(l)
            l.rotation_euler = rot; l.data.energy = e
        w = bpy.data.worlds.new('w'); sc.world = w; w.use_nodes = True
        w.node_tree.nodes['Background'].inputs[0].default_value = (0.45, 0.5, 0.56, 1)
    sc.render.engine = 'CYCLES'; sc.cycles.samples = 24; sc.cycles.device = 'CPU'
    sc.render.resolution_x = 320; sc.render.resolution_y = 360; sc.render.filepath = path
    bpy.ops.render.render(write_still=True)
    bpy.data.objects.remove(cam, do_unlink=True)


strand_path = os.path.join(TEX, STRAND_TEX)
if not os.path.exists(strand_path) or not PREVIEW: strand_texture(strand_path)
spec = {m['model'] + '|' + m['name']: m for m in json.load(open(os.path.join(PEOPLE, 'Data', 'people_unity.json')))['materials']}
for name, (style, count) in STYLES.items():
    if ONLY and name not in ONLY: continue
    arm, shell, ob = grow(name, style, count)
    hs = spec[f'Townsfolk_{name}|M_{name}_Hair']
    if PREVIEW:
        os.makedirs(PREVIEW, exist_ok=True)
        skin = spec.get(f'Townsfolk_{name}|M_{name}_Skin') or next(v for k, v in spec.items() if k.startswith(f'Townsfolk_{name}|') and k.endswith('_Skin'))
        for o in bpy.data.objects:
            if o.type != 'MESH': continue
            if o.name.endswith('_Body'): preview_mat(o, os.path.join(TEX, skin['baseMap']), (1, 1, 1))
            elif o is shell: preview_mat(o, os.path.join(TEX, hs['baseMap']), hs['color'])
            elif o is ob: preview_mat(o, strand_path, hs['color'])
            else: preview_mat(o, None, (0.5, 0.5, 0.5))
            if 'Eye' in o.name or 'Cornea' in o.name or 'lash' in o.name.lower(): o.hide_render = True
        for yaw, tag in ((0.45, 'a'), (2.6, 'b')):
            ob.hide_render = False; render(arm, os.path.join(PREVIEW, f'{name}-{tag}-after.png'), yaw)
            ob.hide_render = True; render(arm, os.path.join(PREVIEW, f'{name}-{tag}-before.png'), yaw)
        continue
    for o in list(bpy.data.objects):
        if o.type == 'MESH' and o is not ob: bpy.data.objects.remove(o, do_unlink=True)
    sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
    import people_common as pc
    pc.export_fbx(os.path.join(MODELS, f'TownHair_{name}.fbx'), [arm, ob])
