"""The New York apartment for the opening story (B205): room, window with the city outside, a modern couch,
Poly Haven CC0 furniture, and the pastel-pink phone.

Run (pip bpy 5.3):
  python3 -I build_apartment.py -- <polyhaven_dir> <city_view.jpg> <unity_opening_art_dir> [preview.png] [samples]

<polyhaven_dir> holds models/<asset>/<asset>_1k.gltf (+ textures/) and tex/<name>_{diff,nor_gl,rough}_2k.jpg,
fetched with fetch_polyhaven.py. Writes Models/Apartment.fbx, Models/PinkPhone.fbx, Textures/*, and
apartment.json (materials plus marker points in Unity space) under the art dir. With a preview path it also
renders a Cycles preview from the over-the-shoulder camera (a Blender preview, not a Unity screenshot).

Blender space: Z up, metres. The couch faces +Y toward the window wall. Unity space is (-x, z, -y).
"""
import bpy, bmesh, sys, os, math, json, glob, shutil
from mathutils import Vector, Matrix, Euler

argv = sys.argv[sys.argv.index('--') + 1:]
PH, CITY, ART = argv[0], argv[1], argv[2]
PREVIEW = argv[3] if len(argv) > 3 else None
SAMPLES = int(argv[4]) if len(argv) > 4 else 64
MODELS, TEX = os.path.join(ART, 'Models'), os.path.join(ART, 'Textures')
os.makedirs(MODELS, exist_ok=True)
os.makedirs(TEX, exist_ok=True)

bpy.ops.wm.read_factory_settings(use_empty=True)
sc = bpy.context.scene
apt = bpy.data.collections.new('Apartment'); sc.collection.children.link(apt)
phone_col = bpy.data.collections.new('Phone'); sc.collection.children.link(phone_col)

# Room size
RX0, RX1 = -2.7, 2.7       # side walls
RY0, RY1 = -3.4, 2.3       # back wall (behind the camera), window wall
RH = 2.95                  # ceiling
WALL = 0.14
WIN_X0, WIN_X1 = -0.75, 1.95   # window opening on the far wall
WIN_Z0, WIN_Z1 = 0.78, 2.55

MATS = {}      # name -> spec for Unity


def U(v):
    return [round(-v[0], 4), round(v[2], 4), round(-v[1], 4)]


def copy_tex(src, name):
    if not src or not os.path.exists(src):
        return ''
    ext = os.path.splitext(src)[1]
    dst = os.path.join(TEX, name + ext)
    # Unity imports these at 1024 (2048 for the floor and the city), so keep the repo copies that size.
    from PIL import Image
    im = Image.open(src)
    cap = 2048 if ('Parquet' in name and name.endswith('_col')) or 'CityView' in name else 1024
    if max(im.size) > cap:
        im = im.convert('RGB').resize((cap, int(cap * im.size[1] / im.size[0])), Image.LANCZOS)
        im.save(dst, quality=90)
    else:
        shutil.copyfile(src, dst)
    return os.path.basename(dst)


def ms_from(rough_src, channel, metal_src, metal_channel, name, size=None):
    """URP metallic/smoothness map: R metallic, A smoothness (1 - roughness)."""
    from PIL import Image
    r = Image.open(rough_src).convert('RGB')
    if size:
        r = r.resize((size, size))
    rough = r.split()[channel]
    if metal_src:
        m = Image.open(metal_src).convert('RGB')
        if m.size != r.size:
            m = m.resize(r.size)
        metal = m.split()[metal_channel]
    else:
        metal = Image.new('L', r.size, 0)
    smooth = rough.point(lambda v: 255 - v)
    z = Image.new('L', r.size, 0)
    out = Image.merge('RGBA', (metal, z, z, smooth))
    path = os.path.join(TEX, name + '_ms.png')
    out.save(path)
    return os.path.basename(path)


def ao_from(src, channel, name):
    from PIL import Image
    im = Image.open(src).convert('RGB').split()[channel]
    path = os.path.join(TEX, name + '_ao.png')
    Image.merge('RGB', (im, im, im)).save(path)
    return os.path.basename(path)


def new_mat(name, color=(0.8, 0.8, 0.8, 1), rough=0.6, metal=0.0, base=None, nor=None, ms=None, ao=None,
            emission=None, emission_strength=1.0, transparent=False, double=False, alpha_clip=0.0,
            unity_smooth=None):
    """A Blender material for the preview and a matching spec for the Unity material."""
    m = bpy.data.materials.new(name)
    m.use_nodes = True
    nt = m.node_tree
    b = nt.nodes['Principled BSDF']
    b.inputs['Base Color'].default_value = color
    b.inputs['Roughness'].default_value = rough
    b.inputs['Metallic'].default_value = metal
    def img(f, non_color=False):
        n = nt.nodes.new('ShaderNodeTexImage')
        n.image = bpy.data.images.load(os.path.join(TEX, f), check_existing=True)
        if non_color:
            n.image.colorspace_settings.name = 'Non-Color'
        return n
    if base:
        t = img(base)
        mix = nt.nodes.new('ShaderNodeMix'); mix.data_type = 'RGBA'; mix.blend_type = 'MULTIPLY'
        mix.inputs['Factor'].default_value = 1.0
        nt.links.new(t.outputs['Color'], mix.inputs['A'])
        mix.inputs['B'].default_value = color
        nt.links.new(mix.outputs['Result'], b.inputs['Base Color'])
        if alpha_clip > 0:
            nt.links.new(t.outputs['Alpha'], b.inputs['Alpha'])
    if nor:
        t = img(nor, True)
        nm = nt.nodes.new('ShaderNodeNormalMap')
        nt.links.new(t.outputs['Color'], nm.inputs['Color'])
        nt.links.new(nm.outputs['Normal'], b.inputs['Normal'])
    if ms:
        t = img(ms, True)
        sep = nt.nodes.new('ShaderNodeSeparateColor')
        nt.links.new(t.outputs['Color'], sep.inputs['Color'])
        inv = nt.nodes.new('ShaderNodeMath'); inv.operation = 'SUBTRACT'; inv.inputs[0].default_value = 1.0
        nt.links.new(t.outputs['Alpha'], inv.inputs[1])
        nt.links.new(inv.outputs['Value'], b.inputs['Roughness'])
        nt.links.new(sep.outputs['Red'], b.inputs['Metallic'])
    if emission:
        b.inputs['Emission Color'].default_value = (*emission, 1)
        b.inputs['Emission Strength'].default_value = emission_strength
    if transparent:
        b.inputs['Alpha'].default_value = color[3]
        b.inputs['Transmission Weight'].default_value = 0.0
    MATS[name] = {
        'name': name, 'color': [round(c, 4) for c in color], 'baseMap': base or '', 'normalMap': nor or '',
        'msMap': ms or '', 'aoMap': ao or '',
        'smoothness': round(unity_smooth if unity_smooth is not None else 1.0 - rough, 3), 'metallic': metal,
        'emission': [round(c * emission_strength, 4) for c in emission] if emission else [0, 0, 0],
        'transparent': transparent, 'doubleSided': double, 'alphaClip': alpha_clip,
    }
    return m


def link(ob, col=None):
    (col or apt).objects.link(ob)
    return ob


def box(name, size, loc, mat, bevel=0.0, segs=2, rot=(0, 0, 0), col=None):
    me = bpy.data.meshes.new(name)
    bm = bmesh.new()
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co = Vector((v.co.x * size[0], v.co.y * size[1], v.co.z * size[2]))
    bm.to_mesh(me); bm.free()
    ob = link(bpy.data.objects.new(name, me), col)
    ob.location = loc
    ob.rotation_euler = rot
    me.materials.append(mat)
    if bevel > 0:
        md = ob.modifiers.new('bevel', 'BEVEL'); md.width = bevel; md.segments = segs; md.limit_method = 'NONE'
    return ob


def smooth(ob, angle=40):
    for p in ob.data.polygons:
        p.use_smooth = True
    try:
        ob.data.set_sharp_from_angle(angle=math.radians(angle))
    except Exception:
        pass


def apply_mods(ob):
    bpy.context.view_layer.objects.active = ob
    for o in bpy.context.selected_objects:
        o.select_set(False)
    ob.select_set(True)
    for md in list(ob.modifiers):
        bpy.ops.object.modifier_apply(modifier=md.name)


def cube_uv(ob, scale):
    """World-scaled box UVs: 1 UV unit = `scale` metres."""
    apply_mods(ob)
    me = ob.data
    if not me.uv_layers:
        me.uv_layers.new(name='UVMap')
    uv = me.uv_layers.active.data
    mw = ob.matrix_world
    for p in me.polygons:
        n = (mw.to_3x3() @ p.normal)
        ax = max(range(3), key=lambda i: abs(n[i]))
        for li in p.loop_indices:
            co = mw @ me.vertices[me.loops[li].vertex_index].co
            if ax == 0:
                u, v = co.y, co.z
            elif ax == 1:
                u, v = co.x, co.z
            else:
                u, v = co.x, co.y
            uv[li].uv = (u / scale, v / scale)


# ------------------------------------------------------------------ materials
def tex_set(name, src, size_ms=1024):
    d = os.path.join(PH, 'tex')
    base = copy_tex(os.path.join(d, f'{src}_diff_2k.jpg'), f'Apt_{name}_col')
    nor = copy_tex(os.path.join(d, f'{src}_nor_gl_2k.jpg'), f'Apt_{name}_nor')
    ms = ms_from(os.path.join(d, f'{src}_rough_2k.jpg'), 0, None, 0, f'Apt_{name}', 1024)
    return base, nor, ms

b, n, s = tex_set('Parquet', 'herringbone_parquet', 2048)
M_FLOOR = new_mat('Apt_Floor', (0.92, 0.86, 0.80, 1), 0.58, base=b, nor=n, ms=s)
b, n, s = tex_set('Brick', 'red_brick_03')
M_BRICK = new_mat('Apt_Brick', (0.86, 0.80, 0.78, 1), 0.85, base=b, nor=n, ms=s)
b, n, s = tex_set('Plaster', 'beige_wall_001')
M_WALL = new_mat('Apt_Wall', (0.93, 0.89, 0.84, 1), 0.9, base=b, nor=n, ms=s)
M_CEIL = new_mat('Apt_Ceiling', (0.97, 0.96, 0.94, 1), 0.92, base=b, nor=n, ms=s)
b, n, s = tex_set('Linen', 'rough_linen')
# The linen photo is blue; keep only its weave (grey, mean about 205) so each fabric takes its own tint.
from PIL import Image, ImageOps, ImageStat
_g = ImageOps.grayscale(Image.open(os.path.join(TEX, b)))
_m = ImageStat.Stat(_g).mean[0]
_g = _g.point(lambda v: max(0, min(255, int(v * 205.0 / _m))))
_g.convert('RGB').save(os.path.join(TEX, b), quality=90)
M_SOFA = new_mat('Apt_SofaFabric', (0.74, 0.66, 0.57, 1), 0.95, base=b, nor=n, ms=s)
M_PILLOW = new_mat('Apt_PillowFabric', (0.62, 0.36, 0.24, 1), 0.95, base=b, nor=n, ms=s)
M_PILLOW2 = new_mat('Apt_PillowFabric2', (0.88, 0.85, 0.78, 1), 0.95, base=b, nor=n, ms=s)
M_CURTAIN = new_mat('Apt_Curtain', (0.90, 0.86, 0.78, 1), 0.95, base=b, nor=n, ms=s, double=True)
M_RUG = new_mat('Apt_Rug', (0.55, 0.47, 0.42, 1), 1.0, base=b, nor=n, ms=s)
M_RUG2 = new_mat('Apt_RugField', (0.80, 0.74, 0.64, 1), 1.0, base=b, nor=n, ms=s)
M_THROW = new_mat('Apt_Throw', (0.72, 0.30, 0.20, 1), 1.0, base=b, nor=n, ms=s, double=True)
M_THROW2 = new_mat('Apt_ThrowStripe', (0.90, 0.86, 0.76, 1), 1.0, base=b, nor=n, ms=s, double=True)
M_BOOK1 = new_mat('Apt_BookGreen', (0.16, 0.27, 0.22, 1), 0.7)
M_BOOK2 = new_mat('Apt_BookRust', (0.55, 0.24, 0.16, 1), 0.7)
M_BOOK3 = new_mat('Apt_BookCream', (0.86, 0.82, 0.72, 1), 0.75)
M_PAGES = new_mat('Apt_BookPages', (0.93, 0.91, 0.85, 1), 0.9)
M_MUG = new_mat('Apt_Mug', (0.90, 0.88, 0.84, 1), 0.3)
M_TRIM = new_mat('Apt_TrimPaint', (0.90, 0.89, 0.86, 1), 0.45)
M_FRAME = new_mat('Apt_WindowFrame', (0.07, 0.075, 0.08, 1), 0.5)
M_GLASS = new_mat('Apt_Glass', (0.75, 0.82, 0.88, 0.07), 0.03, transparent=True)
M_WOOD = new_mat('Apt_LegWood', (0.23, 0.14, 0.08, 1), 0.5)
M_RAD = new_mat('Apt_Radiator', (0.86, 0.85, 0.82, 1), 0.4)
M_LAMPBASE = new_mat('Apt_LampBase', (0.70, 0.64, 0.56, 1), 0.25)
M_SHADE = new_mat('Apt_LampShade', (1.0, 0.86, 0.66, 1), 0.9, emission=(1.0, 0.72, 0.42), emission_strength=1.2, double=True)
MATS['Apt_LampShade']['unlit'] = True    # a glowing linen shade: flat warm light in Unity
city = copy_tex(CITY, 'Apt_CityView_col')
# Dusk outside: the plate is darker than the photo so the lamp-lit room reads brighter than the sky.
M_CITY = new_mat('Apt_CityView', (0.58, 0.58, 0.66, 1), 1.0, base=city, emission=(1, 1, 1), emission_strength=0.55)
# The city plate is unlit in Unity (it is the view itself); in the preview it glows with its own image.
MATS['Apt_CityView']['unlit'] = True
nt = M_CITY.node_tree
bs = nt.nodes['Principled BSDF']
imgn = [x for x in nt.nodes if x.type == 'TEX_IMAGE'][0]
nt.links.new(imgn.outputs['Color'], bs.inputs['Emission Color'])
bs.inputs['Base Color'].default_value = (0, 0, 0, 1)

# ------------------------------------------------------------------ room shell
floor = box('Floor', (RX1 - RX0, RY1 - RY0, 0.04), ((RX0 + RX1) / 2, (RY0 + RY1) / 2, -0.02), M_FLOOR)
cube_uv(floor, 2.2)
ceil = box('Ceiling', (RX1 - RX0, RY1 - RY0, 0.04), ((RX0 + RX1) / 2, (RY0 + RY1) / 2, RH + 0.02), M_CEIL)
cube_uv(ceil, 2.0)
for nm, x in (('WallLeft', RX0 - WALL / 2), ('WallRight', RX1 + WALL / 2)):
    w = box(nm, (WALL, RY1 - RY0 + 2 * WALL, RH), (x, (RY0 + RY1) / 2, RH / 2), M_WALL)
    cube_uv(w, 2.0)
w = box('WallBack', (RX1 - RX0, WALL, RH), ((RX0 + RX1) / 2, RY0 - WALL / 2, RH / 2), M_WALL)
cube_uv(w, 2.0)
# Far wall in exposed brick, built around the window opening.
yW = RY1 + WALL / 2
parts = [
    ('BrickL', (WIN_X0 - RX0, WALL, RH), ((RX0 + WIN_X0) / 2, yW, RH / 2)),
    ('BrickR', (RX1 - WIN_X1, WALL, RH), ((WIN_X1 + RX1) / 2, yW, RH / 2)),
    ('BrickLow', (WIN_X1 - WIN_X0, WALL, WIN_Z0), ((WIN_X0 + WIN_X1) / 2, yW, WIN_Z0 / 2)),
    ('BrickTop', (WIN_X1 - WIN_X0, WALL, RH - WIN_Z1), ((WIN_X0 + WIN_X1) / 2, yW, (WIN_Z1 + RH) / 2)),
]
for nm, sz, lc in parts:
    cube_uv(box(nm, sz, lc, M_BRICK), 1.6)
# Baseboards and crown
for nm, sz, lc in (
        ('BaseL', (0.018, RY1 - RY0, 0.12), (RX0 + 0.009, (RY0 + RY1) / 2, 0.06)),
        ('BaseR', (0.018, RY1 - RY0, 0.12), (RX1 - 0.009, (RY0 + RY1) / 2, 0.06)),
        ('BaseB', (RX1 - RX0, 0.018, 0.12), ((RX0 + RX1) / 2, RY0 + 0.009, 0.06)),
        ('CrownL', (0.05, RY1 - RY0, 0.07), (RX0 + 0.025, (RY0 + RY1) / 2, RH - 0.035)),
        ('CrownR', (0.05, RY1 - RY0, 0.07), (RX1 - 0.025, (RY0 + RY1) / 2, RH - 0.035)),
        ('CrownB', (RX1 - RX0, 0.05, 0.07), ((RX0 + RX1) / 2, RY0 + 0.025, RH - 0.035))):
    box(nm, sz, lc, M_TRIM, 0.004, 1)

# ------------------------------------------------------------------ window
fw = 0.055
yF = RY1 + 0.02
ww, wh = WIN_X1 - WIN_X0, WIN_Z1 - WIN_Z0
cx, cz = (WIN_X0 + WIN_X1) / 2, (WIN_Z0 + WIN_Z1) / 2
for nm, sz, lc in (
        ('FrameL', (fw, 0.10, wh), (WIN_X0 + fw / 2, yF, cz)),
        ('FrameR', (fw, 0.10, wh), (WIN_X1 - fw / 2, yF, cz)),
        ('FrameT', (ww, 0.10, fw), (cx, yF, WIN_Z1 - fw / 2)),
        ('FrameB', (ww, 0.10, fw), (cx, yF, WIN_Z0 + fw / 2)),
        ('MullionV', (0.045, 0.07, wh), (cx, yF, cz)),
        ('Transom', (ww, 0.07, 0.045), (cx, yF, WIN_Z1 - 0.48)),
        ('SashRailL', (ww / 2, 0.05, 0.035), (cx - ww / 4, yF + 0.015, cz - 0.08)),
        ('SashRailR', (ww / 2, 0.05, 0.035), (cx + ww / 4, yF + 0.015, cz - 0.08))):
    box(nm, sz, lc, M_FRAME, 0.006, 1)
box('Glass', (ww - 0.1, 0.006, wh - 0.1), (cx, yF + 0.01, cz), M_GLASS)
sill = box('Sill', (ww + 0.16, 0.26, 0.045), (cx, RY1 - 0.06, WIN_Z0 - 0.02), M_TRIM, 0.008, 2)
# Cast-iron radiator under the window: a row of rounded columns.
for i in range(16):
    x = cx - 0.62 + i * 0.083
    c = box(f'RadCol{i}', (0.06, 0.16, 0.6), (x, RY1 - 0.16, 0.38), M_RAD, 0.025, 3)
box('RadTop', (1.36, 0.17, 0.03), (cx, RY1 - 0.16, 0.69), M_RAD, 0.01, 2)
box('RadFootL', (0.05, 0.14, 0.08), (cx - 0.64, RY1 - 0.16, 0.04), M_RAD, 0.01, 1)
box('RadFootR', (0.05, 0.14, 0.08), (cx + 0.64, RY1 - 0.16, 0.04), M_RAD, 0.01, 1)

# City view: a big plate well outside the window, sized to fill the view through it.
me = bpy.data.meshes.new('CityView')
pw, ph = 64.0, 32.0
me.from_pydata([(-pw / 2, 0, -ph / 2), (pw / 2, 0, -ph / 2), (pw / 2, 0, ph / 2), (-pw / 2, 0, ph / 2)], [], [(0, 1, 2, 3)])
me.uv_layers.new(name='UVMap')
for i, uvv in enumerate([(0, 0), (1, 0), (1, 1), (0, 1)]):
    me.uv_layers.active.data[i].uv = uvv
cv = link(bpy.data.objects.new('CityView', me))
cv.location = (cx + 1.5, RY1 + 26.0, 4.6)
me.materials.append(M_CITY)
me.flip_normals()

# Curtains: gathered linen panels pulled to each side of the window.
def curtain(name, x0, width, folds):
    me = bpy.data.meshes.new(name)
    bm = bmesh.new()
    nx, nz = folds * 6, 10
    verts = []
    for iz in range(nz + 1):
        row = []
        for ix in range(nx + 1):
            u = ix / nx
            z = 0.06 + (RH - 0.12) * iz / nz
            depth = 0.045 * math.sin(u * folds * 2 * math.pi) * (0.75 + 0.25 * (iz / nz))
            row.append(bm.verts.new((x0 + u * width, RY1 - 0.13 + depth, z)))
        verts.append(row)
    for iz in range(nz):
        for ix in range(nx):
            bm.faces.new((verts[iz][ix], verts[iz][ix + 1], verts[iz + 1][ix + 1], verts[iz + 1][ix]))
    bm.to_mesh(me); bm.free()
    ob = link(bpy.data.objects.new(name, me))
    me.materials.append(M_CURTAIN)
    sol = ob.modifiers.new('solid', 'SOLIDIFY'); sol.thickness = 0.006
    smooth(ob, 80)
    cube_uv(ob, 0.7)
    return ob
curtain('CurtainL', WIN_X0 - 0.42, 0.52, 5)
curtain('CurtainR', WIN_X1 - 0.08, 0.52, 5)
rod = bpy.data.meshes.new('Rod')
bpy.ops.mesh.primitive_cylinder_add(radius=0.012, depth=ww + 1.1, location=(cx, RY1 - 0.13, RH - 0.1), rotation=(0, math.pi / 2, 0))
r = bpy.context.active_object; r.name = 'CurtainRod'; r.data.materials.append(M_FRAME)
for c in r.users_collection: c.objects.unlink(r)
apt.objects.link(r)

# ------------------------------------------------------------------ couch (modern three-seater)
SX, SY = -0.35, -0.55          # couch centre; it faces +Y
SW, SD = 2.16, 0.96
def sofa_part(name, size, loc, mat, bev, subs=1, rot=(0, 0, 0), puff=0.0):
    ob = box(name, size, loc, mat, bev, 3, rot)
    if puff:
        # A stuffed cushion: cut the box into a grid and swell its middle, so no face is dead flat (B1151).
        apply_mods(ob)
        bm = bmesh.new(); bm.from_mesh(ob.data)
        bmesh.ops.subdivide_edges(bm, edges=bm.edges[:], cuts=3, use_grid_fill=True)
        hx, hy, hz = size[0] / 2, size[1] / 2, size[2] / 2
        for v in bm.verts:
            fx, fy, fz = 1 - (v.co.x / hx) ** 2, 1 - (v.co.y / hy) ** 2, 1 - (v.co.z / hz) ** 2
            v.co.z += math.copysign(puff * max(fx, 0) * max(fy, 0), v.co.z) if abs(v.co.z) > hz * 0.5 else 0
            v.co.y += math.copysign(puff * 0.6 * max(fx, 0) * max(fz, 0), v.co.y) if abs(v.co.y) > hy * 0.5 else 0
            v.co.x += math.copysign(puff * 0.6 * max(fy, 0) * max(fz, 0), v.co.x) if abs(v.co.x) > hx * 0.5 else 0
        bm.to_mesh(ob.data); bm.free()
    if subs:
        md = ob.modifiers.new('subd', 'SUBSURF'); md.levels = subs; md.render_levels = subs
    smooth(ob, 70)
    cube_uv(ob, 0.55)
    return ob
sofa_part('SofaBase', (SW - 0.3, SD - 0.05, 0.24), (SX, SY, 0.24), M_SOFA, 0.03)
sofa_part('SofaBack', (SW, 0.22, 0.56), (SX, SY - SD / 2 + 0.11, 0.48 + 0.07), M_SOFA, 0.06, puff=0.022)
for nm, x in (('SofaArmL', SX - SW / 2 + 0.1), ('SofaArmR', SX + SW / 2 - 0.1)):
    sofa_part(nm, (0.2, SD, 0.48), (x, SY, 0.36), M_SOFA, 0.07, puff=0.016)
seat_w = (SW - 0.4) / 2
for i, nm in enumerate(('SeatCushL', 'SeatCushR')):
    x = SX - seat_w / 2 - 0.005 + i * (seat_w + 0.01)
    sofa_part(nm, (seat_w, SD - 0.24, 0.15), (x, SY + 0.1, 0.435), M_SOFA, 0.05, puff=0.012)
    sofa_part(nm.replace('Seat', 'Back'), (seat_w - 0.01, 0.2, 0.44), (x, SY - SD / 2 + 0.3, 0.71), M_SOFA, 0.07,
              rot=(math.radians(-11), 0, 0), puff=0.03)
p1 = sofa_part('PillowA', (0.44, 0.14, 0.42), (SX + SW / 2 - 0.42, SY - 0.12, 0.66), M_PILLOW, 0.07, 2,
               rot=(math.radians(-14), math.radians(-8), math.radians(18)))
p2 = sofa_part('PillowB', (0.40, 0.13, 0.38), (SX + SW / 2 - 0.66, SY - 0.15, 0.64), M_PILLOW2, 0.07, 2,
               rot=(math.radians(-16), math.radians(6), math.radians(-6)))
for i, (x, y) in enumerate(((SX - SW / 2 + 0.1, SY - SD / 2 + 0.08), (SX + SW / 2 - 0.1, SY - SD / 2 + 0.08),
                            (SX - SW / 2 + 0.1, SY + SD / 2 - 0.08), (SX + SW / 2 - 0.1, SY + SD / 2 - 0.08))):
    bpy.ops.mesh.primitive_cone_add(radius1=0.022, radius2=0.03, depth=0.12, location=(x, y, 0.06))
    l = bpy.context.active_object; l.name = f'SofaLeg{i}'; l.data.materials.append(M_WOOD)
    for c in l.users_collection: c.objects.unlink(l)
    apt.objects.link(l)
rug = box('Rug', (2.6, 1.9, 0.012), (SX + 0.2, SY + 1.25, 0.006), M_RUG, 0.004, 1)
cube_uv(rug, 0.9)
# A woven rug with a dark border: the lighter field stands 4 mm proud so the two never fight for the same pixels.
rug2 = box('RugField', (2.6 - 0.36, 1.9 - 0.36, 0.016), (SX + 0.2, SY + 1.25, 0.008), M_RUG2, 0.004, 1)
cube_uv(rug2, 0.45)

# A wool throw folded over the back of the couch at the far end from where she sits: it hangs down the back
# (the side the wide shot sees) and a little way down the front, and follows the back's rounded top.
def throw(name, x0, width):
    yb, yf = SY - SD / 2, SY - SD / 2 + 0.22          # back and front faces of the couch back
    top, r, off = 0.83 + 0.012, 0.06, 0.02
    path = [(yb - off, 0.34), (yb - off, top - r)]
    for k in range(1, 6):
        a = math.pi - k * math.pi / 12                 # around the back's rounded rear edge
        path.append((yb + r + math.cos(a) * (r + off), top - r + math.sin(a) * (r + off)))
    path += [(yf - r, top + off)]
    for k in range(1, 6):
        a = math.pi / 2 - k * math.pi / 12
        path.append((yf - r + math.cos(a) * (r + off), top - r + math.sin(a) * (r + off)))
    path += [(yf + off, top - r), (yf + off + 0.004, 0.70)]
    # even steps along the path, so the stripes and the weave keep their size
    pts, n_w = [], 14
    for (a, b) in zip(path, path[1:]):
        d = math.hypot(b[0] - a[0], b[1] - a[1]); steps = max(1, int(d / 0.04))
        for k in range(steps):
            pts.append((a[0] + (b[0] - a[0]) * k / steps, a[1] + (b[1] - a[1]) * k / steps))
    pts.append(path[-1])
    me = bpy.data.meshes.new(name); bm = bmesh.new(); uvl = bm.loops.layers.uv.new('UVMap')
    rows, run = [], 0.0
    for i, (y, z) in enumerate(pts):
        if i: run += math.hypot(y - pts[i - 1][0], z - pts[i - 1][1])
        row = []
        for j in range(n_w + 1):
            u = j / n_w
            ripple = (0.013 * (1 + math.sin(u * 11.0 + 0.6)) + 0.005 * (1 + math.sin(u * 23.0 + i * 0.4))) * (min(1.0, (top - r - z) / 0.12) if z < top - r else 0.0)
            row.append((bm.verts.new((x0 + u * width + 0.006 * math.sin(i * 0.5), y - ripple if y < SY - SD / 2 + 0.05 else y + ripple, z)), u * width, run))
        rows.append(row)
    for i in range(len(rows) - 1):
        stripe = (i % 12) in (2, 4)
        for j in range(n_w):
            q = (rows[i][j], rows[i][j + 1], rows[i + 1][j + 1], rows[i + 1][j])
            f = bm.faces.new([v[0] for v in q]); f.material_index = 1 if stripe else 0; f.smooth = True
            for lp, v in zip(f.loops, q): lp[uvl].uv = (v[1] / 0.3, v[2] / 0.3)
    bm.normal_update(); bm.to_mesh(me); bm.free()
    me.materials.append(M_THROW); me.materials.append(M_THROW2)
    ob = link(bpy.data.objects.new(name, me))
    md = ob.modifiers.new('thick', 'SOLIDIFY'); md.thickness = 0.006; md.offset = 1
    return ob
throw('Throw', SX + SW / 2 - 0.2 - 0.62, 0.56)

# Table lamp on the side table at the couch's left arm.
LAMP = Vector((SX - SW / 2 - 0.38, SY + 0.05, 0.0))


# ------------------------------------------------------------------ Poly Haven props
def ph_import(asset, loc, rot_z=0.0, scale=1.0, tint=None):
    g = glob.glob(os.path.join(PH, 'models', asset, '*.gltf'))
    if not g:
        print('MISSING', asset); return []
    before = set(bpy.data.objects)
    bpy.ops.import_scene.gltf(filepath=g[0])
    new = [o for o in bpy.data.objects if o not in before]
    roots = [o for o in new if o.parent is None]
    for o in new:
        for c in list(o.users_collection): c.objects.unlink(o)
        apt.objects.link(o)
    for o in roots:
        o.location = loc
        o.rotation_euler = (0, 0, math.radians(rot_z))
        o.scale = (scale, scale, scale)
    for o in new:
        if o.type != 'MESH': continue
        for slot in o.material_slots:
            if slot.material and not slot.material.name.startswith('Apt_'):
                slot.material = convert_ph_material(asset, slot.material, tint)
    return new

PH_DONE = {}
def convert_ph_material(asset, m, tint):
    key = m.name.rsplit('.', 1)[0] if m.name[-4:-3] == '.' and m.name[-3:].isdigit() else m.name
    if (key, tint) in PH_DONE: return PH_DONE[(key, tint)]   # a second copy of an asset shares its material
    nt = m.node_tree
    imgs = {}
    for n in nt.nodes:
        if n.type == 'TEX_IMAGE' and n.image:
            f = bpy.path.abspath(n.image.filepath)
            if not os.path.exists(f):
                f = os.path.join(PH, 'models', asset, 'textures', os.path.basename(n.image.filepath))
            nm = os.path.basename(f).lower()
            kind = 'nor' if 'nor' in nm else 'arm' if '_arm' in nm else 'rough' if 'rough' in nm else \
                   'alpha' if 'alpha' in nm or 'opacity' in nm else 'diff'
            imgs[kind] = f
    safe = 'PH_' + key.replace('.', '_')
    base = copy_tex(imgs.get('diff'), safe + '_col')
    nor = copy_tex(imgs.get('nor'), safe + '_nor')
    ms = ao = ''
    if 'arm' in imgs:
        ms = ms_from(imgs['arm'], 1, imgs['arm'], 2, safe)
        ao = ao_from(imgs['arm'], 0, safe)
    elif 'rough' in imgs:
        ms = ms_from(imgs['rough'], 0, None, 0, safe)
    glass = 'glass' in key.lower()
    leaves = 'leaves' in key.lower() or 'plant' in key.lower() and 'pot' not in key.lower()
    col = tint or (1, 1, 1, 1)
    if glass:
        nm = new_mat(safe, (0.9, 0.92, 0.95, 0.12), 0.05, transparent=True)
    else:
        nm = new_mat(safe, col, 0.6, base=base, nor=nor, ms=ms, ao=ao,
                     alpha_clip=0.4 if leaves else 0.0, double=leaves)
    PH_DONE[(key, tint)] = nm
    return nm

side = ph_import('side_table_01', (LAMP.x, LAMP.y, 0), 90)
table = ph_import('modern_coffee_table_01', (SX + 0.1, SY + 1.15, 0), 90)
# On the coffee table: a small stack of books and a mug, standing on the table top (measured, so nothing floats).
bpy.context.view_layer.update()
TZ = max((o.matrix_world @ Vector(c)).z for o in table if o.type == 'MESH' for c in o.bound_box)
bz = TZ
for i, (w, d, h, m, a) in enumerate(((0.27, 0.20, 0.032, M_BOOK1, 8), (0.24, 0.18, 0.026, M_BOOK2, -6), (0.21, 0.15, 0.02, M_BOOK3, 14))):
    box(f'Book{i}', (w, d, h), (SX + 0.32, SY + 1.22, bz + h / 2), m, 0.002, 1, rot=(0, 0, math.radians(a)))
    box(f'BookPages{i}', (w - 0.012, d - 0.004, h - 0.008), (SX + 0.32 + 0.004 * math.cos(math.radians(a)), SY + 1.22 + 0.004 * math.sin(math.radians(a)), bz + h / 2), M_PAGES, 0, 1, rot=(0, 0, math.radians(a)))
    bz += h
bpy.ops.mesh.primitive_cylinder_add(vertices=24, radius=0.04, depth=0.09, location=(SX - 0.12, SY + 1.05, TZ + 0.045))
mug = bpy.context.active_object; mug.name = 'Mug'; mug.data.materials.append(M_MUG)
for c in list(mug.users_collection): c.objects.unlink(mug)
apt.objects.link(mug); smooth(mug, 50)
ph_import('potted_plant_02', (WIN_X1 + 0.38, RY1 - 0.42, 0), 30, 1.25)
ph_import('potted_plant_04', (cx + 0.75, RY1 - 0.08, WIN_Z0), 0)
ph_import('hanging_picture_frame_01', (RX0 + 0.02, SY + 0.1, 1.55), 90)   # its picture faces -Y: turned into the room
ph_import('standing_picture_frame_01', (LAMP.x + 0.12, LAMP.y - 0.12, 0.55), 70)
# A lived-in room: display shelves on the side wall, a reading chair by the window, and a small horse
# figure by the lamp (she grew up riding at Nina's).
ph_import('wooden_display_shelves_01', (RX0 + 0.2, SY + 1.45, 0), 0)
ph_import('modern_arm_chair_01', (RX1 - 0.75, SY + 1.5, 0), -57)
SHX, SHY = RX0 + 0.2, SY + 1.45   # shelf boards at 0.40, 0.79, 1.16 m; top at 1.55 m
ph_import('horse_statue_01', (SHX, SHY - 0.25, 1.165), 75, 1.1)
ph_import('standing_picture_frame_01', (SHX, SHY + 0.2, 0.795), 10, 1.3)
ph_import('potted_plant_04', (SHX, SHY + 0.3, 1.555), 0, 0.8)
ph_import('cardboard_box_01', (SHX - 0.02, SHY - 0.15, 0.405), 90, 0.55)
# Three moving boxes by the right wall: "one car, three boxes".
ph_import('cardboard_box_01', (RX1 - 0.4, SY - 0.6, 0), 8)
ph_import('cardboard_box_01', (RX1 - 0.38, SY - 0.05, 0), -5)
ph_import('cardboard_box_01', (RX1 - 0.4, SY - 0.35, 0.34), 84)

# Table lamp (made here): ceramic base, linen drum shade that glows warm from inside.
bpy.ops.mesh.primitive_uv_sphere_add(radius=0.1, location=(LAMP.x, LAMP.y, 0.55 + 0.1))
lb = bpy.context.active_object; lb.name = 'LampBase'; lb.scale = (1, 1, 1.25); lb.data.materials.append(M_LAMPBASE)
smooth(lb, 80)
bpy.ops.mesh.primitive_cylinder_add(radius=0.012, depth=0.22, location=(LAMP.x, LAMP.y, 0.55 + 0.32))
ls = bpy.context.active_object; ls.name = 'LampStem'; ls.data.materials.append(M_FRAME)
bpy.ops.mesh.primitive_cone_add(radius1=0.2, radius2=0.15, depth=0.24, end_fill_type='NOTHING',
                                location=(LAMP.x, LAMP.y, 0.55 + 0.47))
sh = bpy.context.active_object; sh.name = 'LampShade'; sh.data.materials.append(M_SHADE)
smooth(sh, 80)
for o in (lb, ls, sh):
    for c in list(o.users_collection): c.objects.unlink(o)
    apt.objects.link(o)

# ------------------------------------------------------------------ the pastel-pink phone (separate model)
M_CASE = new_mat('Phone_Case', (0.96, 0.63, 0.73, 1), 0.62)
M_SCREEN = new_mat('Phone_Screen', (0.01, 0.01, 0.012, 1), 0.08, emission=(0.0, 0.0, 0.0), emission_strength=0.0)
M_LENS = new_mat('Phone_Lens', (0.02, 0.02, 0.025, 1), 0.1)
PW, PH_, PT = 0.076, 0.156, 0.012    # case width, height, thickness
case = box('PhoneCase', (PW, PT, PH_), (0, 0, 0), M_CASE, 0.0, col=phone_col)
md = case.modifiers.new('bevel', 'BEVEL'); md.width = 0.0095; md.segments = 6; md.limit_method = 'ANGLE'
md2 = case.modifiers.new('bevel2', 'BEVEL'); md2.width = 0.0025; md2.segments = 3
smooth(case, 50)
apply_mods(case)
# Screen face toward -Y (toward the viewer when the phone is held up facing the camera).
me = bpy.data.meshes.new('PhoneScreen')
sw, shh = PW - 0.008, PH_ - 0.009
me.from_pydata([(-sw / 2, 0, -shh / 2), (sw / 2, 0, -shh / 2), (sw / 2, 0, shh / 2), (-sw / 2, 0, shh / 2)], [], [(0, 1, 2, 3)])
me.uv_layers.new(name='UVMap')
for i, uvv in enumerate([(0, 0), (1, 0), (1, 1), (0, 1)]):
    me.uv_layers.active.data[i].uv = uvv
scr = link(bpy.data.objects.new('PhoneScreen', me), phone_col)
scr.location = (0, -PT / 2 - 0.0006, 0)
me.materials.append(M_SCREEN)
me.flip_normals()
lens = box('PhoneLens', (0.026, 0.004, 0.026), (-PW / 2 + 0.02, PT / 2 + 0.001, PH_ / 2 - 0.02), M_LENS, 0.006, 3, col=phone_col)

# ------------------------------------------------------------------ markers (Unity space)
seat_l = Vector((SX - seat_w / 2 - 0.08, SY + 0.04, 0.47))
markers = {
    'seat': U(seat_l),                                  # where the rider's seat anchor goes
    'facing': U(Vector((0, 1, 0)) + Vector((0, 0, 0))),  # rider faces +Y (toward the window)
    'lamp': U(Vector((LAMP.x, LAMP.y, 0.55 + 0.46))),
    'window': U(Vector((cx, RY1, cz))),
    'windowLightDir': U(Vector((0.25, -1.0, -0.55)).normalized()),
    'camOts': U(Vector((seat_l.x - 0.55, seat_l.y - 0.95, 1.32))),
    'camOtsLook': U(Vector((seat_l.x + 0.32, seat_l.y + 0.75, 0.92))),
    'camWide': U(Vector((RX1 - 0.5, RY0 + 0.45, 1.75))),
    'camWideLook': U(Vector((seat_l.x + 0.2, seat_l.y + 0.6, 0.9))),
    'camWindow': U(Vector((cx + 0.25, RY1 - 1.0, 1.5))),
    'camWindowLook': U(Vector((cx + 0.6, RY1 + 6.0, 2.1))),
    'roomMin': U(Vector((RX1, RY1 + 0.2, 0))),
    'roomMax': U(Vector((RX0, RY0, RH))),
}

# ------------------------------------------------------------------ export
def export(col, path):
    for o in bpy.data.objects: o.select_set(False)
    objs = [o for o in col.objects if o.type == 'MESH']
    for o in objs: o.select_set(True)
    bpy.context.view_layer.objects.active = objs[0]
    bpy.ops.export_scene.fbx(filepath=path, use_selection=True, apply_scale_options='FBX_SCALE_ALL',
                             bake_space_transform=True, object_types={'MESH'}, mesh_smooth_type='FACE',
                             use_mesh_modifiers=True, path_mode='STRIP', embed_textures=False, add_leaf_bones=False)
    tris = 0
    for o in objs:
        dg = o.evaluated_get(bpy.context.evaluated_depsgraph_get()).to_mesh()
        dg.calc_loop_triangles(); tris += len(dg.loop_triangles)
    print('RESULT export', os.path.basename(path), len(objs), 'objects', tris, 'tris')

# Bake object transforms of the imported gltf hierarchy into the meshes so the FBX is flat and clean.
for o in list(apt.objects):
    if o.type == 'EMPTY':
        for ch in o.children:
            mw = ch.matrix_world.copy(); ch.parent = None; ch.matrix_world = mw
for o in list(apt.objects):
    if o.type == 'EMPTY':
        bpy.data.objects.remove(o)
export(apt, os.path.join(MODELS, 'Apartment.fbx'))
export(phone_col, os.path.join(MODELS, 'PinkPhone.fbx'))
json.dump({'materials': list(MATS.values()), 'markers': markers,
           'phone': {'width': PW, 'height': PH_, 'thickness': PT}},
          open(os.path.join(ART, 'apartment.json'), 'w'), indent=1)
print('RESULT materials', len(MATS))

# ------------------------------------------------------------------ preview
if PREVIEW:
    # Phone in the rider's hands, screen toward the camera; a stand-in until the Unity rider is posed.
    for o in phone_col.objects:
        o.parent = None
    hold = Vector((seat_l.x + 0.18, seat_l.y + 0.38, 0.98))
    cam_pos = Vector((seat_l.x - 0.55, seat_l.y - 0.95, 1.32))
    look = cam_pos - hold
    rot = look.to_track_quat('-Y', 'Z')
    for o in phone_col.objects:
        o.matrix_world = Matrix.Translation(hold) @ rot.to_matrix().to_4x4() @ Matrix.Translation(o.location)
    M_SCREEN.node_tree.nodes['Principled BSDF'].inputs['Emission Color'].default_value = (0.45, 0.6, 0.8, 1)
    M_SCREEN.node_tree.nodes['Principled BSDF'].inputs['Emission Strength'].default_value = 1.5
    w = bpy.data.worlds.new('w'); sc.world = w; w.use_nodes = True
    w.node_tree.nodes['Background'].inputs['Color'].default_value = (0.25, 0.28, 0.4, 1)
    w.node_tree.nodes['Background'].inputs['Strength'].default_value = 0.4
    lamp = bpy.data.objects.new('lamp', bpy.data.lights.new('lamp', 'POINT'))
    lamp.data.energy = 60; lamp.data.color = (1.0, 0.72, 0.45); lamp.data.shadow_soft_size = 0.12
    lamp.location = (LAMP.x, LAMP.y, 0.55 + 0.45); sc.collection.objects.link(lamp)
    win = bpy.data.objects.new('win', bpy.data.lights.new('win', 'AREA'))
    win.data.energy = 140; win.data.color = (0.62, 0.68, 0.95); win.data.size = ww; win.data.size_y = wh
    win.data.shape = 'RECTANGLE'
    win.visible_camera = False
    win.location = (cx, RY1 - 0.05, cz); win.rotation_euler = (math.radians(90), 0, 0)
    sc.collection.objects.link(win)
    scr_l = bpy.data.objects.new('scr', bpy.data.lights.new('scr', 'POINT'))
    scr_l.data.energy = 1.5; scr_l.data.color = (0.6, 0.75, 1.0); scr_l.location = hold + (cam_pos - hold).normalized() * 0.15
    sc.collection.objects.link(scr_l)
    cam = bpy.data.objects.new('cam', bpy.data.cameras.new('cam')); sc.collection.objects.link(cam); sc.camera = cam
    cam.data.lens_unit = 'FOV'; cam.data.angle = math.radians(62)
    cam.location = cam_pos
    tgt = Vector((seat_l.x + 0.32, seat_l.y + 0.75, 0.92))
    cam.rotation_euler = (tgt - cam_pos).to_track_quat('-Z', 'Y').to_euler()
    sc.render.engine = 'CYCLES'; sc.cycles.samples = SAMPLES; sc.cycles.use_denoising = True
    sc.view_settings.view_transform = 'AgX'
    sc.render.resolution_x = 1600; sc.render.resolution_y = 900
    sc.render.filepath = PREVIEW
    bpy.ops.render.render(write_still=True)
    if len(argv) > 5:
        cam.location = Vector((RX1 - 0.5, RY0 + 0.45, 1.75))
        tgt = Vector((seat_l.x + 0.2, seat_l.y + 0.6, 0.9))
        cam.rotation_euler = (tgt - cam.location).to_track_quat('-Z', 'Y').to_euler()
        sc.render.filepath = argv[5]
        bpy.ops.render.render(write_still=True)
