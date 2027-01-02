"""What stands at the curb on trash day (B2488): three tied black bags and a bundle of flattened cardboard boxes. The city's
sidewalks had nothing on them that a street with this many people leaves behind.

    /tmp/bv/bin/python -I unity/Tools/city/build_curb_trash.py [picture size] [samples]        (Blender's bpy; about a minute)

Writes unity/Assets/CityLife/Art/Curb_Trash.fbx (Curb_Trash and a light far copy, Curb_Trash_Far, 1.5 m along x and 0.8 m deep,
on y = 0, its front toward +z), Curb_Trash_col.jpg (color with soft shade baked in) and Curb_Trash_nor.jpg (the plastic's folds).
Materials: Trash_Plastic and Trash_Cardboard, both in the same pictures.
"""
import math, os, random, sys
import bpy, bmesh
import numpy as np
from mathutils import Matrix, Vector, noise
from PIL import Image, ImageDraw, ImageFont

OUT = os.environ.get('CURB_OUT') or os.path.normpath(os.path.dirname(os.path.abspath(__file__)) + '/../../Assets/CityLife/Art')
SIZE = int(sys.argv[1]) if len(sys.argv) > 1 else 1024
SAMPLES = int(sys.argv[2]) if len(sys.argv) > 2 else 64
bpy.ops.wm.read_factory_settings(use_empty=True)
sc = bpy.context.scene
U = lambda x, y, z: Vector((-x, -z, y))                                 # Unity's axes to Blender's


def mat(name, color, rough):
    m = bpy.data.materials.new(name); m.use_nodes = True
    b = m.node_tree.nodes['Principled BSDF']; b.inputs['Base Color'].default_value = (*color, 1); b.inputs['Roughness'].default_value = rough
    return m


PLASTIC, BOARD, EDGE, TWINE = mat('Trash_Plastic', (0.020, 0.021, 0.023), 0.3), mat('board', (0.38, 0.235, 0.12), 0.95), mat('edge', (0.24, 0.145, 0.075), 0.95), mat('twine', (0.62, 0.58, 0.48), 0.9)
t = BOARD.node_tree; n = t.nodes.new('ShaderNodeTexNoise'); n.inputs['Scale'].default_value = 7; n.inputs['Detail'].default_value = 8
r = t.nodes.new('ShaderNodeValToRGB'); r.color_ramp.elements[0].position, r.color_ramp.elements[1].position = 0.35, 0.7
r.color_ramp.elements[0].color, r.color_ramp.elements[1].color = (0.27, 0.16, 0.08, 1), (0.42, 0.27, 0.145, 1)
g = t.nodes.new('ShaderNodeTexCoord'); t.links.new(g.outputs['Object'], n.inputs['Vector']); t.links.new(n.outputs['Fac'], r.inputs['Fac']); t.links.new(r.outputs['Color'], t.nodes['Principled BSDF'].inputs['Base Color'])

# (middle x, z; half width, height, half depth; turn; seed; how far the neck leans)
BAGS = [(-0.42, -0.06, 0.30, 0.56, 0.27, 20, 1, (0.05, 0.02)), (0.13, -0.11, 0.28, 0.50, 0.25, 130, 2, (-0.05, 0.05)), (0.47, 0.02, 0.25, 0.40, 0.24, 250, 3, (0.07, -0.03))]


def bag(spec, sub, fine):
    """One tied bag: full and slumped at the bottom, its plastic drawn up in pleats to a knot with two loose ears."""
    cx, cz, hw, high, hd, turn, seed, lean = spec
    off = Vector((seed * 13.7, seed * 5.1, seed * 9.3)); rt = math.radians(turn)
    bm = bmesh.new(); bmesh.ops.create_icosphere(bm, subdivisions=sub, radius=1)
    for v in bm.verts:
        d = v.co.normalized(); up = d.z; q = math.atan2(d.y, d.x)
        lump = 0.13 * noise.noise(d * 1.5 + off) + 0.07 * noise.noise(d * 3.3 + off)
        # the outline from the side: wide and low, rounding in to the neck
        k = 1 + lump
        side = math.sqrt(max(0.0, 1 - up * up)); gather = max(0.0, (up - 0.55) / 0.45)
        rad = side ** 0.72 * (1.0 - 0.20 * max(0.0, up)) * k
        tall = 0.5 + 0.5 * up
        y = high * (tall ** 1.15 if up > -0.55 else tall * 0.35)
        if up < -0.55: y = max(0.0, high * 0.5 * (up + 0.95) * 0.45)
        pleat = 0.055 * gather * math.cos(13 * q + 3 * noise.noise(Vector((q, 0, 0)) + off)) + 0.030 * gather * math.cos(23 * q + seed)
        w = Vector((d.x * 2.2, d.y * 2.2, up * 1.5)) + off; w += 0.45 * Vector((noise.noise(w * 1.3), noise.noise(w * 1.3 + Vector((9, 0, 0))), noise.noise(w * 1.3 + Vector((0, 9, 0)))))
        crease = 0.0
        for f, a in ((1.5, 0.050), (3.1, 0.026), (6.3, 0.011)):
            s = 1 - abs(noise.noise(w * f)) * 2.2; crease += a * max(0.0, s) ** 3
        rad *= 1 + (pleat + crease - 0.03) * (1 if fine else 0.75)
        y += (crease - 0.02) * 0.35 * high * (1 if y > 0.05 else 0)
        x, z = hw * rad * math.cos(q) / max(1e-4, 1), hd * rad * math.sin(q)
        x, z = x * math.cos(rt) - z * math.sin(rt), x * math.sin(rt) + z * math.cos(rt)
        lift = (y / high) ** 3
        v.co = U(cx + x + lean[0] * lift, max(0.0, y), cz + z + lean[1] * lift)
    # the knot and its two ears
    top = Vector((cx + lean[0] * 0.95, high * 0.985, cz + lean[1] * 0.95)); rr = random.Random(seed)
    for e in range(2):
        a = rt + e * 2.6 + rr.uniform(-.3, .3); out = Vector((math.cos(a), 0, math.sin(a))); acr = Vector((-math.sin(a), 0, math.cos(a)))
        rows = []
        N, S = (7, 8) if fine else (3, 4)
        for i in range(N + 1):
            s = i / N; c = top + out * (0.115 * s) + Vector((0, 0.055 * math.sin(s * 2.3) - 0.05 * s * s, 0)); wd = 0.014 + 0.05 * s ** 0.8
            rows.append([bm.verts.new(U(*(c + acr * (wd * math.cos(2 * math.pi * j / S)) + Vector((0, (0.014 - 0.007 * s) * math.sin(2 * math.pi * j / S) + 0.006 * math.cos(6 * math.pi * j / S) * s, 0))))) for j in range(S)])
        for A, B in zip(rows, rows[1:]):
            for j in range(S): bm.faces.new((A[j], A[(j + 1) % S], B[(j + 1) % S], B[j]))
        bm.faces.new(rows[-1]); bm.faces.new(rows[0])
    k0 = bmesh.ops.create_icosphere(bm, subdivisions=2 if fine else 1, radius=0.030)
    bmesh.ops.translate(bm, vec=U(*(top + Vector((0, 0.012, 0)))), verts=k0['verts'])
    bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
    me = bpy.data.meshes.new('bag'); bm.to_mesh(me); bm.free(); me.materials.append(PLASTIC)
    for p in me.polygons: p.use_smooth = True
    o = bpy.data.objects.new('bag', me); sc.collection.objects.link(o)
    return o


def label(w, h, word, seed):
    """A printed box side, as a small picture of its own."""
    im = Image.new('RGB', (w, h), (176, 138, 98)); d = ImageDraw.Draw(im)
    f = lambda s: ImageFont.truetype(OUT_FONT, s)
    d.text((w * .5, h * .42), word, font=f(int(h * .2)), fill=(92, 52, 30), anchor='mm'); d.rectangle((w * .06, h * .78, w * .30, h * .92), outline=(92, 52, 30), width=3)
    d.text((w * .8, h * .85), 'THIS SIDE UP', font=f(int(h * .07)), fill=(92, 52, 30), anchor='mm')
    a = np.asarray(im).astype(float); rng = np.random.default_rng(seed)
    a *= (1 + 0.05 * rng.standard_normal(a.shape[:2]))[..., None]
    a[:, int(w * .5) - 2:int(w * .5) + 2] *= 0.85                         # the fold of the box
    p = '/tmp/curb_trash_label_%d.png' % seed; Image.fromarray(np.clip(a, 0, 255).astype(np.uint8)).save(p); return p


OUT_FONT = os.path.normpath(os.path.dirname(os.path.abspath(__file__)) + '/../../Assets/Fonts/Resources/GameFont/Signika-Bold.ttf')


def boards(light):
    """Five flattened boxes standing against the bags, tied around with twine."""
    made = []; rr = random.Random(5)
    lean = Matrix.Rotation(math.radians(17), 4, 'X')                     # the top tips back onto the bags (Blender: y is away from the front)
    face = mat('print', (1, 1, 1), 0.95); tx = face.node_tree.nodes.new('ShaderNodeTexImage'); tx.image = bpy.data.images.load(label(720, 480, 'FRESH APPLES', 1))
    face.node_tree.links.new(tx.outputs['Color'], face.node_tree.nodes['Principled BSDF'].inputs['Base Color'])
    for i in range(3 if light else 5):
        w, h, th = rr.uniform(0.60, 0.72), rr.uniform(0.40, 0.47), 0.011 * (5 / 3 if light else 1)
        bm = bmesh.new(); bmesh.ops.create_cube(bm, size=1); uv = bm.loops.layers.uv.new('print')
        if not light: bmesh.ops.subdivide_edges(bm, edges=[e for e in bm.edges if abs((e.verts[0].co - e.verts[1].co).x) > 0.5], cuts=6)
        for v in bm.verts:
            x, y, z = v.co; bow = 0.006 * math.sin(x * 5 + i) * (z + 0.5)
            v.co = Vector((x * w, y * th - i * (th + 0.0015) + bow, (z + 0.5) * h))
        bm.transform(Matrix.Rotation(math.radians(rr.uniform(-2.0, 2.0)), 4, 'Y'))
        low = min(v.co.z for v in bm.verts); bmesh.ops.translate(bm, vec=(0, 0, -low), verts=bm.verts)
        bm.normal_update()
        for f in bm.faces:
            big = abs(f.normal.y) > 0.9; f.material_index = (1 if i == (2 if light else 4) else 0) if big else 2
            for l in f.loops: l[uv].uv = (0.5 - l.vert.co.x / w if f.normal.y > 0 else 0.5 + l.vert.co.x / w, l.vert.co.z / h)
        me = bpy.data.meshes.new('board'); bm.to_mesh(me); bm.free()
        for m in (BOARD, face, EDGE): me.materials.append(m)
        o = bpy.data.objects.new('board', me); sc.collection.objects.link(o); made.append(o)
    deep = (3 if light else 5) * (0.011 * (5 / 3 if light else 1) + 0.0015)
    for axis, pos in (('v', 0.02), ('h', 0.22)):
        a0, a1 = -deep + 0.004, 0.008; rad = 0.0028
        loop = [Vector((pos, a0, 0.004)), Vector((pos, a0, 0.445)), Vector((pos, a1, 0.445)), Vector((pos, a1, 0.004))] if axis == 'v' else [Vector((-0.335, a0, pos)), Vector((0.335, a0, pos)), Vector((0.335, a1, pos)), Vector((-0.335, a1, pos))]
        cu = bpy.data.curves.new('twine', 'CURVE'); cu.dimensions = '3D'; cu.bevel_depth = rad; cu.bevel_resolution = 0
        sp = cu.splines.new('POLY'); sp.points.add(3); sp.use_cyclic_u = True
        for p, q in zip(sp.points, loop): p.co = (*q, 1)
        o = bpy.data.objects.new('twine', cu); sc.collection.objects.link(o)
        me = bpy.data.meshes.new_from_object(o.evaluated_get(bpy.context.evaluated_depsgraph_get())); bpy.data.objects.remove(o)
        me.materials.clear(); me.materials.append(TWINE); o = bpy.data.objects.new('twine', me); sc.collection.objects.link(o); made.append(o)
    place = Matrix.Translation(U(-0.12, 0.0, 0.345)) @ Matrix.Rotation(math.radians(5), 4, 'Z') @ lean
    for o in made:
        o.data.transform(place)
        low = min(v.co.z for v in o.data.vertices)
    low = min(v.co.z for o in made for v in o.data.vertices)
    for o in made: o.data.transform(Matrix.Translation((0, 0, -low)))
    return made


def join(objs, name):
    bpy.ops.object.select_all(action='DESELECT')
    for o in objs: o.select_set(True)
    bpy.context.view_layer.objects.active = objs[0]; bpy.ops.object.join(); o = bpy.context.view_layer.objects.active; o.name = o.data.name = name
    return o


def main():
    near = join([bag(b, 4, False) for b in BAGS], 'Bags'); high = join([bag(b, 7, True) for b in BAGS], 'High')
    dec = near.modifiers.new('d', 'DECIMATE'); dec.ratio = 0.42; bpy.context.view_layer.objects.active = near; near.select_set(True); bpy.ops.object.modifier_apply(modifier='d')
    card = join(boards(False), 'Card'); near = join([near, card], 'Curb_Trash')
    me = near.data
    for l in [l for l in me.uv_layers]: 
        if l.name != 'print': me.uv_layers.remove(l)
    uv = me.uv_layers.new(name='UVMap'); me.uv_layers.active = uv; uv.active_render = False
    me.uv_layers['print'].active_render = True
    bpy.ops.object.select_all(action='DESELECT'); near.select_set(True); bpy.context.view_layer.objects.active = near
    bpy.ops.object.mode_set(mode='EDIT'); bpy.ops.mesh.select_all(action='SELECT'); bpy.ops.uv.smart_project(angle_limit=math.radians(62), island_margin=0.006); bpy.ops.object.mode_set(mode='OBJECT')
    bpy.ops.mesh.primitive_plane_add(size=8, location=(0, 0, -0.001)); floor = bpy.context.active_object
    fm = mat('floor', (0.35, 0.35, 0.35), 1); floor.data.materials.append(fm)
    sc.render.engine = 'CYCLES'; sc.cycles.samples = SAMPLES; sc.world = bpy.data.worlds.new('w'); sc.world.use_nodes = True
    sc.world.node_tree.nodes['Background'].inputs[0].default_value = (1, 1, 1, 1)

    def bake(kind, name, color, **kw):
        im = bpy.data.images.new(name, SIZE, SIZE, float_buffer=True); im.colorspace_settings.name = 'Non-Color'
        for m in near.data.materials:
            nd = m.node_tree.nodes.new('ShaderNodeTexImage'); nd.image = im; m.node_tree.nodes.active = nd; nd.select = True
        bpy.ops.object.select_all(action='DESELECT'); near.select_set(True); bpy.context.view_layer.objects.active = near
        if kw.get('use_selected_to_active'): high.select_set(True)
        bpy.ops.object.bake(type=kind, margin=6, **kw)
        return np.array(im.pixels[:], np.float32).reshape(SIZE, SIZE, 4)[::-1, :, :3]
    high.hide_render = True
    col = bake('DIFFUSE', 'col', True, pass_filter={'COLOR'}); ao = bake('AO', 'ao', False)[..., :1]
    flat = bake('NORMAL', 'flat', False)
    high.hide_render = False
    nor = bake('NORMAL', 'nor', False, use_selected_to_active=True, cage_extrusion=0.03, max_ray_distance=0.07)
    # the folds are the bags' alone; the boards keep their own flat sides
    mask = bpy.data.images.new('mask', SIZE, SIZE); m2 = np.zeros((SIZE, SIZE), bool); uvs = near.data.uv_layers['UVMap'].data
    pic = Image.new('L', (SIZE, SIZE), 0); d = ImageDraw.Draw(pic)
    for p in near.data.polygons:
        if near.data.materials[p.material_index] == PLASTIC: d.polygon([(uvs[i].uv.x * SIZE, (1 - uvs[i].uv.y) * SIZE) for i in p.loop_indices], fill=255, outline=255)
    from scipy.ndimage import binary_dilation
    onbag = binary_dilation(np.asarray(pic) > 0, iterations=5)
    bad = nor[..., 2] < 0.3; nor[bad] = (0.5, 0.5, 1.0)
    nor = np.where(onbag[..., None], nor, flat)
    srgb = lambda c: np.where(c <= 0.0031308, c * 12.92, 1.055 * np.clip(c, 0, None) ** (1 / 2.4) - 0.055)
    shade = np.clip(ao, 0, 1) ** 1.2
    dust = np.random.default_rng(1).standard_normal((SIZE, SIZE, 1)) * 0.04
    col = col * (0.25 + 0.75 * shade) * (1 + dust)
    Image.fromarray((np.clip(srgb(col), 0, 1) * 255 + .5).astype(np.uint8)).save(OUT + '/Curb_Trash_col.jpg', quality=92)
    Image.fromarray((np.clip(nor, 0, 1) * 255 + .5).astype(np.uint8)).save(OUT + '/Curb_Trash_nor.jpg', quality=93)
    # ---- a light copy for far off, in the same pictures
    near.data.uv_layers.remove(near.data.uv_layers['print'])
    bpy.data.objects.remove(high); bpy.data.objects.remove(floor)
    shown = mat('Trash_Cardboard', (1, 1, 1), 0.95)
    idx = [0 if near.data.materials[p.material_index] == PLASTIC else 1 for p in near.data.polygons]
    near.data.materials.clear(); near.data.materials.append(PLASTIC); near.data.materials.append(shown)
    for p, i in zip(near.data.polygons, idx): p.material_index = i
    far = near.copy(); far.data = near.data.copy(); sc.collection.objects.link(far); far.name = far.data.name = 'Curb_Trash_Far'
    # only the bags are thinned: a thin board loses its front before its back
    bpy.ops.object.select_all(action='DESELECT'); far.select_set(True); bpy.context.view_layer.objects.active = far
    bpy.ops.object.mode_set(mode='EDIT'); bpy.ops.mesh.separate(type='MATERIAL'); bpy.ops.object.mode_set(mode='OBJECT')
    parts = [o for o in bpy.context.selected_objects if o.type == 'MESH']
    for o in parts:
        if o.data.materials[o.data.polygons[0].material_index if len(o.data.materials) > 1 else 0] != PLASTIC: continue
        bpy.context.view_layer.objects.active = o; dm = o.modifiers.new('d', 'DECIMATE'); dm.ratio = 0.22; bpy.ops.object.modifier_apply(modifier='d')
    far = join(parts, 'Curb_Trash_Far')
    for o in (near, far):
        o.data.calc_loop_triangles(); vs = np.array([v.co for v in o.data.vertices]); print('RESULT', o.name, len(o.data.loop_triangles), 'triangles, x', -vs[:, 0].max(), -vs[:, 0].min(), 'z', -vs[:, 1].max(), -vs[:, 1].min(), 'y', vs[:, 2].min(), vs[:, 2].max())
    bpy.ops.object.select_all(action='DESELECT'); near.select_set(True); far.select_set(True)
    bpy.ops.export_scene.fbx(filepath=OUT + '/Curb_Trash.fbx', use_selection=True, object_types={'MESH'}, axis_forward='-Z', axis_up='Y', bake_space_transform=True, mesh_smooth_type='FACE', add_leaf_bones=False, bake_anim=False)


if __name__ == '__main__': main()
