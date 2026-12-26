"""Pictures of everything the shops sell, for the picture cards on the shop screens (backlog B426), and the
ribbons and cups shown in the bag (B427).

Each thing is a small model put together here from simple shapes and photographed on a clear background at
256 pixels (Cycles). The pictures go to Economy/Resources/Icons/<id>.png, where the game loads them by item id.

Run:  ~/bpyenv/bin/python -I build_shop_icons.py -- <unity/Assets> [--only id,id] [--sheet contact.png]
"""
import math, os, sys
import bpy
from mathutils import Vector

argv = sys.argv[sys.argv.index("--") + 1:] if "--" in sys.argv else []
ASSETS = argv[0]
ONLY = argv[argv.index("--only") + 1].split(",") if "--only" in argv else None
SHEET = argv[argv.index("--sheet") + 1] if "--sheet" in argv else None
OUT = os.path.join(ASSETS, "Economy", "Resources", "Icons")
os.makedirs(OUT, exist_ok=True)
R = math.radians

# ---------------------------------------------------------------- helpers
_mats = {}
def M(rgb, rough=0.6, metal=0.0, emit=0.0):
    key = (tuple(rgb), rough, metal, emit)
    if key in _mats: return _mats[key]
    m = bpy.data.materials.new("m%d" % len(_mats))
    m.use_nodes = True
    b = m.node_tree.nodes["Principled BSDF"]
    b.inputs["Base Color"].default_value = (*rgb, 1)
    b.inputs["Roughness"].default_value = rough
    b.inputs["Metallic"].default_value = metal
    if emit > 0:
        b.inputs["Emission Color"].default_value = (*rgb, 1)
        b.inputs["Emission Strength"].default_value = emit
    _mats[key] = m
    return m

def _fin(o, mat, rot, smooth, scale=None):
    o.rotation_euler = [R(a) for a in rot]
    if scale: o.scale = scale
    o.data.materials.append(mat)
    if smooth:
        for p in o.data.polygons: p.use_smooth = True
    return o

def box(size, loc, mat, rot=(0, 0, 0), bevel=0.0):
    bpy.ops.mesh.primitive_cube_add(size=1, location=loc)
    o = bpy.context.object
    o.scale = size
    _fin(o, mat, rot, False)
    if bevel > 0:
        bpy.ops.object.transform_apply(scale=True)
        md = o.modifiers.new("b", "BEVEL"); md.width = bevel; md.segments = 3
        for p in o.data.polygons: p.use_smooth = True
    return o

def cyl(r, h, loc, mat, rot=(0, 0, 0), r2=None, verts=28):
    if r2 is None: bpy.ops.mesh.primitive_cylinder_add(radius=r, depth=h, location=loc, vertices=verts)
    else: bpy.ops.mesh.primitive_cone_add(radius1=r, radius2=r2, depth=h, location=loc, vertices=verts)
    return _fin(bpy.context.object, mat, rot, True)

def sph(r, loc, mat, scale=(1, 1, 1), rot=(0, 0, 0)):
    bpy.ops.mesh.primitive_uv_sphere_add(radius=r, location=loc, segments=28, ring_count=14)
    return _fin(bpy.context.object, mat, rot, True, scale)

def ico(r, loc, mat, scale=(1, 1, 1), rot=(0, 0, 0), sub=1):
    bpy.ops.mesh.primitive_ico_sphere_add(radius=r, location=loc, subdivisions=sub)
    return _fin(bpy.context.object, mat, rot, False, scale)

def tor(Rr, r, loc, mat, rot=(0, 0, 0), scale=None):
    bpy.ops.mesh.primitive_torus_add(major_radius=Rr, minor_radius=r, location=loc, major_segments=36, minor_segments=10)
    return _fin(bpy.context.object, mat, rot, True, scale)

def rod(a, b, r, mat):
    a, b = Vector(a), Vector(b)
    d = b - a
    bpy.ops.mesh.primitive_cylinder_add(radius=r, depth=d.length, location=(a + b) / 2, vertices=12)
    o = bpy.context.object
    o.rotation_mode = "QUATERNION"
    o.rotation_quaternion = d.to_track_quat("Z", "Y")
    o.data.materials.append(mat)
    for p in o.data.polygons: p.use_smooth = True
    return o

# ---------------------------------------------------------------- colors
BURLAP = (0.55, 0.43, 0.27); WOOD = (0.42, 0.27, 0.14); WOODL = (0.72, 0.55, 0.34); STEEL = (0.62, 0.63, 0.65)
LEATHER = (0.33, 0.17, 0.08); LEATHERD = (0.09, 0.07, 0.06); TAN = (0.62, 0.42, 0.22); WHITE = (0.9, 0.9, 0.88)
GREEN = (0.16, 0.42, 0.12); LEAF = (0.25, 0.55, 0.16); ORANGE = (0.9, 0.38, 0.06); RED = (0.7, 0.07, 0.06)
GOLD = (0.95, 0.68, 0.16); CORK = (0.62, 0.46, 0.3); BLACK = (0.04, 0.04, 0.04); CREAM = (0.88, 0.82, 0.68)
steel = lambda: M(STEEL, 0.3, 1.0)
gold = lambda: M(GOLD, 0.25, 1.0)

# ---------------------------------------------------------------- things
def sack(band, grain=None, small=False):
    k = 0.75 if small else 1.0
    sph(0.3 * k, (0, 0, 0.3 * k), M(BURLAP, 0.95), (1.0, 0.72, 1.15))
    cyl(0.07 * k, 0.08 * k, (0, 0, 0.66 * k), M(BURLAP, 0.95))
    cyl(0.07 * k, 0.1 * k, (0, 0, 0.74 * k), M(BURLAP, 0.95), r2=0.15 * k)
    tor(0.075 * k, 0.012 * k, (0, 0, 0.69 * k), M(CREAM, 0.8))
    box((0.34 * k, 0.03, 0.22 * k), (0, -0.213 * k, 0.32 * k), M(band, 0.6), bevel=0.01)
    box((0.2 * k, 0.035, 0.05 * k), (0, -0.215 * k, 0.34 * k), M(CREAM, 0.6))
    if grain:
        for i in range(9):
            a = i * 2.4
            sph(0.022, (0.33 * k + 0.07 * math.cos(a) * (i % 3), -0.05 + 0.08 * math.sin(a), 0.02), M(grain, 0.5), (1.5, 1, 0.7))

def bottle(liquid, label=WHITE, tall=True):
    h = 0.42 if tall else 0.3
    cyl(0.11, h, (0, 0, h / 2), M(liquid, 0.12))
    cyl(0.11, 0.1, (0, 0, h + 0.05), M(liquid, 0.12), r2=0.045)
    cyl(0.045, 0.1, (0, 0, h + 0.14), M(liquid, 0.12))
    cyl(0.05, 0.05, (0, 0, h + 0.21), M(WHITE, 0.4))
    cyl(0.113, h * 0.4, (0, 0, h * 0.5), M(label, 0.7))

def elixir(liquid, cap=CORK):
    sph(0.2, (0, 0, 0.2), M(liquid, 0.08), (1, 1, 0.92))
    cyl(0.06, 0.2, (0, 0, 0.44), M(liquid, 0.08))
    tor(0.062, 0.016, (0, 0, 0.53), M(liquid, 0.08))
    cyl(0.05, 0.08, (0, 0, 0.58), M(cap, 0.9))
    box((0.012, 0.012, 0.14), (0.13, -0.16, 0.25), M(WHITE, 0.3), (0, 30, 0))     # a glint

def carrot(loc=(0, 0, 0), rot=(0, 90, 0), k=1.0):
    x, y, z = loc
    o = cyl(0.05 * k, 0.4 * k, loc, M(ORANGE, 0.6), rot, r2=0.006)
    v = Vector((0, 0, -0.2 * k)); v.rotate(o.rotation_euler)
    for i in range(4):
        a = i * 1.57
        s = sph(0.03 * k, Vector(loc) + v * (1.2 + 0.0) + Vector((0, 0.03 * math.cos(a) * k, 0.03 * math.sin(a) * k)), M(LEAF, 0.8), (1, 1, 1))
        s.scale = (2.6, 0.6, 0.6); s.rotation_euler = o.rotation_euler; s.rotation_euler.y += R(90)

def carrots(n=4):
    for i in range(n):
        carrot((0, (i - (n - 1) / 2) * 0.09, 0.05 + (0.03 if i % 2 else 0)), (0, 90, (i - (n - 1) / 2) * 7))
    tor(0.07, 0.012, (-0.2, 0, 0.06), M(CREAM, 0.8), (0, 90, 0), (1, n * 0.55, 1))

def apple():
    sph(0.2, (0, 0, 0.19), M((0.75, 0.06, 0.05), 0.25), (1, 1, 0.9))
    cyl(0.012, 0.1, (0.01, 0, 0.4), M(WOOD, 0.8), (0, 12, 0))
    sph(0.05, (0.08, 0, 0.42), M(LEAF, 0.6), (1.6, 0.7, 0.2), (0, -25, 20))

def sugar():
    w = M((0.96, 0.96, 0.94), 0.7)
    for (x, y, z, a) in [(-0.1, 0, 0.06, 5), (0.04, -0.03, 0.06, -12), (0.16, 0.06, 0.06, 20), (-0.03, 0.1, 0.06, 40), (0.0, 0.02, 0.18, 30), (0.1, 0.03, 0.18, -8), (0.05, 0.03, 0.3, 14)]:
        box((0.115, 0.115, 0.115), (x, y, z), w, (0, 0, a), 0.012)

def cookies(dish, cookie, n=7):
    cyl(0.26, 0.09, (0, 0, 0.045), M(dish, 0.35), r2=0.31)
    cyl(0.295, 0.012, (0, 0, 0.088), M(tuple(c * 0.6 for c in dish), 0.5))
    for i in range(n):
        a = i * 2.39996
        rr = 0.17 * math.sqrt((i + 0.5) / n)
        cyl(0.07, 0.035, (rr * math.cos(a), rr * math.sin(a), 0.115 + 0.02 * (i % 3)), M(cookie, 0.9), (12 * math.sin(a * 3), 12 * math.cos(a * 2), 0))

def bar():
    box((0.42, 0.14, 0.07), (0, 0, 0.05), M((0.5, 0.33, 0.16), 0.9), (0, 0, 15), 0.015)
    box((0.26, 0.15, 0.08), (-0.085, -0.023, 0.05), M((0.8, 0.3, 0.1), 0.35), (0, 0, 15), 0.012)
    for i in range(6): sph(0.02, (0.1 + 0.03 * (i % 3), 0.02 + 0.03 * (i // 3), 0.09), M(CREAM, 0.8))

def glass(liquid):
    cyl(0.1, 0.34, (0, 0, 0.17), M(liquid, 0.1), r2=0.13)
    cyl(0.133, 0.012, (0, 0, 0.345), M(WHITE, 0.1))
    rod((0.04, 0, 0.1), (0.14, 0, 0.56), 0.012, M(WHITE, 0.5))
    cyl(0.08, 0.02, (-0.11, -0.03, 0.36), M((0.95, 0.85, 0.2), 0.5), (70, 0, 20))

def mug(liquid):
    cyl(0.14, 0.26, (0, 0, 0.13), M(CREAM, 0.3))
    cyl(0.125, 0.01, (0, 0, 0.262), M(liquid, 0.2))
    tor(0.085, 0.022, (0.16, 0, 0.14), M(CREAM, 0.3), (90, 0, 0))
    for i in range(3): sph(0.04, (-0.25 - 0.05 * i, -0.1 + 0.09 * i, 0.012), M(LEAF, 0.7), (1.6, 0.8, 0.25), (0, 0, 40 * i))

def bucket(fill):
    cyl(0.17, 0.3, (0, 0, 0.15), M((0.2, 0.3, 0.5), 0.5), r2=0.22)
    cyl(0.21, 0.02, (0, 0, 0.292), M(fill, 0.95))
    for i in range(8):
        a = i * 0.8
        sph(0.035, (0.13 * math.cos(a), 0.13 * math.sin(a), 0.3), M(tuple(c * (0.85 + 0.1 * (i % 2)) for c in fill), 0.95), (1, 1, 0.6))
    tor(0.215, 0.01, (0, 0, 0.32), steel(), (62, 0, 0))

def packet(band, kind):
    box((0.3, 0.025, 0.4), (0, 0, 0.21), M(CREAM, 0.7), (-10, 0, 8))
    box((0.3, 0.03, 0.1), (0.005, 0.03, 0.365), M(band, 0.6), (-10, 0, 8))
    if kind == "carrot": carrot((0.0, -0.045, 0.18), (0, 205, 8), 0.55)
    else:
        for i, s in enumerate((0.085, 0.065, 0.045)):
            sph(s, (0, -0.03 - 0.012 * i, 0.17), M((0.3 + 0.12 * i, 0.62 + 0.08 * i, 0.2), 0.7), (1, 0.45, 1))

def planks():
    for i, (y, z, a) in enumerate([(-0.11, 0.03, 0), (0.0, 0.03, 2), (0.11, 0.03, -1), (-0.05, 0.09, 4), (0.06, 0.09, -3), (0.0, 0.15, 7)]):
        box((0.9, 0.1, 0.05), (0, y, z), M(WOODL if i % 2 else (0.66, 0.5, 0.3), 0.85), (0, 0, a), 0.006)

def nails():
    box((0.3, 0.22, 0.16), (0, 0, 0.08), M((0.5, 0.36, 0.2), 0.9), bevel=0.008)
    box((0.2, 0.01, 0.07), (0, -0.112, 0.085), M(CREAM, 0.7))
    for i in range(7):
        x = 0.24 + 0.035 * i
        rod((x, -0.12 + 0.02 * (i % 3), 0.012), (x + 0.03 * ((i % 3) - 1), 0.1, 0.012), 0.008, steel())
        cyl(0.02, 0.006, (x, -0.12 + 0.02 * (i % 3), 0.012), steel(), (90, 0, 0))

def paint_can(color):
    cyl(0.17, 0.3, (0, 0, 0.15), steel())
    cyl(0.172, 0.2, (0, 0, 0.15), M(color, 0.5))
    cyl(0.16, 0.012, (0, 0, 0.305), steel())
    tor(0.175, 0.008, (0, 0, 0.33), steel(), (68, 0, 0))
    sph(0.07, (0.24, -0.1, 0.01), M(color, 0.3), (1.4, 1, 0.12))
    box((0.035, 0.012, 0.3), (0.3, 0.12, 0.15), M(WOODL, 0.8), (0, 18, 0))
    box((0.07, 0.02, 0.1), (0.25, 0.12, 0.33), M(color, 0.5), (0, 18, 0))

def pick(head):
    rod((0.0, 0, 0.0), (0.0, 0, 0.75), 0.022, M(WOODL, 0.8))
    hm = M(head, 0.3, 1.0) if head == STEEL else M(head, 0.1, 0.3, 0.4)
    box((0.1, 0.06, 0.07), (0, 0, 0.72), hm)
    cyl(0.032, 0.34, (0.2, 0, 0.7), hm, (0, 102, 0), r2=0.004, verts=8)
    cyl(0.032, 0.34, (-0.2, 0, 0.7), hm, (0, -102, 0), r2=0.004, verts=8)

def hatchet():
    rod((0.0, 0, 0.0), (0.03, 0, 0.6), 0.022, M(WOODL, 0.8))
    box((0.1, 0.045, 0.12), (0.06, 0, 0.53), M((0.5, 0.1, 0.08), 0.5))
    o = box((0.14, 0.012, 0.2), (0.17, 0, 0.53), steel())
    cyl(0.1, 0.02, (0.2, 0, 0.53), steel(), (90, 0, 0), verts=3)

def rake():
    rod((0, 0, 0.05), (0, 0, 0.95), 0.016, M(WOODL, 0.8))
    box((0.4, 0.03, 0.03), (0, 0, 0.06), steel())
    for i in range(9): rod((-0.19 + i * 0.0475, 0, 0.06), (-0.19 + i * 0.0475, -0.03, -0.04), 0.008, steel())

def watering_can():
    g = M((0.25, 0.5, 0.3), 0.35, 0.6)
    cyl(0.17, 0.3, (0, 0, 0.15), g)
    rod((0.14, 0, 0.1), (0.42, 0, 0.36), 0.03, g)
    cyl(0.03, 0.05, (0.44, 0, 0.38), g, (0, 47, 0), r2=0.07)
    tor(0.13, 0.016, (-0.14, 0, 0.2), g, (90, 0, 0))
    tor(0.13, 0.014, (0, 0, 0.31), g, (90, 0, 90), (1, 1, 1))

def brush():
    sph(0.2, (0, 0, 0.13), M(WOODL, 0.4), (1.2, 0.6, 0.22))
    box((0.4, 0.2, 0.09), (0, 0, 0.05), M((0.75, 0.68, 0.5), 1.0), bevel=0.03)
    tor(0.11, 0.012, (0, 0, 0.17), M(LEATHER, 0.7), (90, 0, 90), (1, 0.45, 1))

def mower():
    b = M(BLACK, 0.6); g = M((0.15, 0.4, 0.15), 0.4, 0.5)
    for y in (-0.22, 0.22):
        cyl(0.14, 0.05, (0, y, 0.14), b, (90, 0, 0)); cyl(0.05, 0.06, (0, y, 0.14), g, (90, 0, 0))
    cyl(0.085, 0.38, (0.02, 0, 0.11), steel(), (90, 0, 0), verts=7)
    box((0.06, 0.42, 0.02), (0.1, 0, 0.2), g)
    for y in (-0.18, 0.18): rod((0, y, 0.16), (-0.5, y * 0.7, 0.78), 0.012, g)
    rod((-0.5, -0.2, 0.78), (-0.5, 0.2, 0.78), 0.018, b)

def scuba():
    cyl(0.1, 0.5, (-0.15, 0.08, 0.25), M((0.9, 0.75, 0.1), 0.35, 0.4))
    sph(0.1, (-0.15, 0.08, 0.5), M((0.9, 0.75, 0.1), 0.35, 0.4), (1, 1, 0.6))
    cyl(0.03, 0.08, (-0.15, 0.08, 0.59), steel())
    box((0.26, 0.08, 0.12), (0.14, -0.1, 0.36), M((0.05, 0.25, 0.5), 0.3), bevel=0.03)
    box((0.21, 0.02, 0.08), (0.14, -0.145, 0.36), M((0.55, 0.8, 0.9), 0.05))
    for x in (0.08, 0.26):
        box((0.11, 0.34, 0.02), (x, -0.08, 0.012), M((0.05, 0.25, 0.5), 0.5), (0, 0, 10 if x > 0.1 else -6), 0.008)

def jumps():
    w = M(WHITE, 0.5)
    for x in (-0.42, 0.42):
        box((0.06, 0.06, 0.6), (x, 0, 0.3), w); box((0.08, 0.3, 0.04), (x, 0, 0.02), w)
    for z in (0.26, 0.44):
        for i in range(5):
            cyl(0.025, 0.16, (-0.32 + i * 0.16, -0.04, z), M(RED if i % 2 == 0 else WHITE, 0.5), (0, 90, 0), verts=12)

def lamp():
    box((0.05, 0.05, 0.8), (0, 0, 0.4), M(WOOD, 0.8))
    rod((0, 0, 0.76), (0.2, 0, 0.8), 0.014, M(BLACK, 0.5))
    cyl(0.03, 0.09, (0.22, 0, 0.75), M((0.1, 0.3, 0.2), 0.4, 0.6), r2=0.13)
    sph(0.05, (0.22, 0, 0.7), M((1.0, 0.85, 0.5), 0.3, 0, 6.0))

def mats():
    for i, (dx, a) in enumerate([(0, 0), (0.05, 6), (-0.03, -4)]):
        box((0.7, 0.5, 0.035), (dx, 0, 0.02 + i * 0.04), M((0.07, 0.07, 0.075), 0.85), (0, 0, a), 0.008)
    for i in range(6): box((0.6, 0.012, 0.004), (-0.03, -0.2 + i * 0.08, 0.119), M((0.03, 0.03, 0.03), 0.9), (0, 0, -4))

def waterer():
    box((0.06, 0.36, 0.4), (-0.17, 0, 0.3), M(WOOD, 0.8))
    cyl(0.17, 0.14, (0.04, 0, 0.26), steel(), r2=0.1)
    cyl(0.16, 0.01, (0.04, 0, 0.325), M((0.3, 0.55, 0.8), 0.05))
    rod((-0.14, 0, 0.5), (-0.14, 0, 0.36), 0.02, steel())
    rod((-0.14, 0, 0.36), (-0.02, 0, 0.36), 0.02, steel())

def autocare():
    g = M((0.3, 0.42, 0.36), 0.4, 0.3)
    box((0.42, 0.3, 0.55), (0, 0, 0.28), g, bevel=0.02)
    cyl(0.2, 0.2, (0, 0, 0.66), steel(), r2=0.09, verts=4)
    box((0.2, 0.01, 0.12), (0, -0.152, 0.4), M((0.05, 0.08, 0.07), 0.2))
    sph(0.02, (-0.06, -0.16, 0.25), M((0.1, 0.9, 0.2), 0.3, 0, 3)); sph(0.02, (0.06, -0.16, 0.25), M((0.9, 0.6, 0.1), 0.3, 0, 3))
    rod((0.21, 0, 0.2), (0.4, 0, 0.2), 0.03, steel()); rod((0.4, 0, 0.2), (0.4, 0, 0.1), 0.03, steel())
    cyl(0.1, 0.1, (0.4, 0, 0.05), M((0.2, 0.3, 0.5), 0.5), r2=0.13)

def rig():
    r = M((0.55, 0.08, 0.06), 0.3, 0.3); k = M(BLACK, 0.7); w = M(WHITE, 0.4); gl = M((0.5, 0.7, 0.85), 0.05)
    box((0.62, 0.3, 0.14), (0.6, 0, 0.2), r, bevel=0.02)
    box((0.24, 0.28, 0.14), (0.62, 0, 0.33), r, bevel=0.03); box((0.2, 0.285, 0.08), (0.62, 0, 0.34), gl)
    for x in (0.4, 0.8):
        for y in (-0.15, 0.15): cyl(0.07, 0.05, (x, y, 0.09), k, (90, 0, 0))
    box((0.72, 0.32, 0.36), (-0.2, 0, 0.34), w, bevel=0.03)
    box((0.3, 0.325, 0.08), (-0.2, 0, 0.42), M((0.2, 0.2, 0.22), 0.3))
    box((0.74, 0.325, 0.04), (-0.2, 0, 0.24), r)
    for x in (-0.3, -0.14):
        for y in (-0.17, 0.17): cyl(0.065, 0.05, (x, y, 0.085), k, (90, 0, 0))
    rod((0.17, 0, 0.17), (0.3, 0, 0.17), 0.015, k)

def prism(pts, y0, y1, mat, bevel=0.02, rot=(0, 0, 0)):
    """A side outline (x forward, z up) given thickness from y0 to y1."""
    import bmesh
    me = bpy.data.meshes.new("p"); bm = bmesh.new()
    lo = [bm.verts.new((x, y0, z)) for x, z in pts]; hi = [bm.verts.new((x, y1, z)) for x, z in pts]
    bm.faces.new(lo); bm.faces.new(list(reversed(hi)))
    n = len(pts)
    for i in range(n): bm.faces.new((lo[i], hi[i], hi[(i + 1) % n], lo[(i + 1) % n]))
    bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
    bm.to_mesh(me); bm.free()
    o = bpy.data.objects.new("p", me); bpy.context.scene.collection.objects.link(o)
    o.data.materials.append(mat)
    o.rotation_euler = [R(a) for a in rot]
    if bevel > 0:
        md = o.modifiers.new("b", "BEVEL"); md.width = bevel; md.segments = 3; md.limit_method = "ANGLE"
        for q in o.data.polygons: q.use_smooth = True
    return o

def saddle(leather, pad, western=False, light=False):
    L = M(leather, 0.42); D = M(tuple(v * 0.7 for v in leather), 0.5); P = M(pad, 0.95)
    k = 0.8 if light else 1.0
    # the pad under the saddle, down both sides
    padpts = [(-0.36, 0.1), (0.32, 0.1), (0.36, -0.12), (0.3, -0.34 * k), (-0.3, -0.34 * k), (-0.38, -0.1)]
    if western: padpts = [(-0.4, 0.1), (0.36, 0.1), (0.38, -0.3), (-0.42, -0.3)]
    prism(padpts, -0.2, -0.17, P, 0.02, (-12, 0, 0)); prism(padpts, 0.17, 0.2, P, 0.02, (12, 0, 0))
    prism([(-0.36, 0.06), (0.32, 0.06), (0.32, 0.11), (-0.36, 0.11)], -0.17, 0.17, P, 0.02)
    # the seat: low in the middle, up to the pommel in front and the cantle behind
    cant = 0.3 if western else 0.26
    prism([(-0.27, 0.09), (-0.31, cant), (-0.24, cant - 0.01), (-0.1, 0.15), (0.08, 0.15), (0.2, 0.24), (0.27, 0.2), (0.28, 0.09)], -0.14, 0.14, L, 0.045)
    # the flaps (fenders on a western saddle), one each side
    flap = [(-0.14, 0.1), (0.2, 0.1), (0.27, -0.08), (0.2, -0.3 * k), (-0.02, -0.33 * k), (-0.16, -0.16)]
    if western: flap = [(-0.1, 0.1), (0.14, 0.1), (0.17, -0.2), (0.12, -0.42), (-0.06, -0.42), (-0.12, -0.2)]
    prism(flap, -0.24, -0.21, L, 0.015, (-12, 0, 0)); prism(flap, 0.21, 0.24, L, 0.015, (12, 0, 0))
    if western:
        prism([(-0.34, 0.1), (0.3, 0.1), (0.32, -0.14), (-0.36, -0.14)], -0.215, -0.2, D, 0.012, (-12, 0, 0))
        cyl(0.028, 0.1, (0.22, 0, 0.29), L); sph(0.05, (0.22, 0, 0.35), L, (1, 1, 0.45))
        box((0.1, 0.06, 0.14), (0.03, -0.33, -0.5), L, bevel=0.015)        # wooden stirrup
    else:
        rod((0.05, -0.27, -0.2 * k), (0.05, -0.3, -0.42), 0.012, D)
        tor(0.06, 0.012, (0.05, -0.3, -0.48), steel(), (90, 0, 0))
        box((0.12, 0.05, 0.012), (0.05, -0.3, -0.54), steel())
    rod((0.02, -0.26, -0.3 * k), (0.02, -0.2, -0.56), 0.016, M(CREAM, 0.9)) if not western else None   # girth

def bridle(leather, bit=True, rope=False):
    """Laid out flat as seen from the front: crown, browband, cheek pieces, noseband, bit and reins."""
    L = M(leather, 0.5 if not rope else 0.95); t = 0.02 if not rope else 0.024
    top, brow, nose, mouth = 0.86, 0.7, 0.36, 0.2
    for x in (-1, 1):
        rod((x * 0.13, 0, brow), (x * 0.1, 0, mouth), t, L)                       # cheek piece
        rod((x * 0.13, 0, brow), (x * 0.07, 0, top), t, L)                        # up to the crown
        rod((x * 0.13, 0, brow), (x * 0.17, 0.02, 0.5), t * 0.7, L)               # throatlatch
        if bit:
            tor(0.045, 0.011, (x * 0.12, -0.01, mouth - 0.03), steel(), (90, 0, 0))
            pts = [(x * 0.14, mouth - 0.05), (x * 0.3, 0.1), (x * 0.32, -0.12), (x * 0.2, -0.3), (0, -0.36)]
            for (ax, az), (bx, bz) in zip(pts, pts[1:]): rod((ax, 0, az), (bx, 0, bz), t * 0.75, L)   # rein
    rod((-0.07, 0, top), (0.07, 0, top), t, L)                                     # crown
    rod((-0.13, -0.02, brow), (0.13, -0.02, brow), t * 1.1, L)                     # browband
    tor(0.115, t, (0, 0, nose), L, (0, 0, 0), (1, 0.5, 1)); rod((-0.115, -0.03, nose), (0.115, -0.03, nose), t * 1.1, L)   # noseband
    rod((-0.17, 0.02, 0.5), (0.17, 0.02, 0.5), t * 0.7, L)
    if bit: rod((-0.12, -0.01, mouth - 0.03), (0.12, -0.01, mouth - 0.03), 0.012, steel())
    else:
        rod((-0.1, 0, mouth), (0, 0, mouth - 0.1), t, L); rod((0.1, 0, mouth), (0, 0, mouth - 0.1), t, L)
        tor(0.03, 0.009, (0, -0.01, mouth - 0.13), steel(), (90, 0, 0))
        pts = [(0, mouth - 0.16), (0.05, -0.05), (0.25, -0.2)]
        for (ax, az), (bx, bz) in zip(pts, pts[1:]): rod((ax, 0, az), (bx, 0, bz), t, L)
        for i in range(3): tor(0.1, t, (0.32, 0.0, -0.26 - i * 0.012), L, (80, 0, 0))

def martingale():
    L = M(LEATHER, 0.5)
    tor(0.2, 0.02, (0, 0, 0.5), L, (75, 0, 0), (0.8, 1, 1))
    rod((0, -0.04, 0.02), (0, -0.05, 0.32), 0.02, L)
    for x in (-1, 1):
        rod((0, -0.05, 0.32), (x * 0.14, -0.1, 0.62), 0.018, L)
        tor(0.03, 0.008, (x * 0.15, -0.1, 0.66), steel(), (90, 0, 0))
    tor(0.05, 0.012, (0, -0.04, 0.0), L, (90, 0, 0))

def pads():
    for i, (c, dx, a) in enumerate([((0.07, 0.1, 0.3), 0, 0), ((0.4, 0.05, 0.1), 0.06, 8)]):
        box((0.6, 0.5, 0.045), (dx, 0, 0.03 + i * 0.05), M(c, 0.95), (0, 0, a), 0.02)
        box((0.6, 0.5, 0.01), (dx, 0, 0.055 + i * 0.05), M(tuple(min(1, v * 1.25) for v in c), 0.95), (0, 0, a))
    box((0.62, 0.02, 0.05), (0.06, -0.25, 0.08), M(WHITE, 0.8), (0, 0, 8))

def ribbon(color):
    c = M(color, 0.4); g = gold()
    for i in range(16):
        a = i * math.tau / 16
        sph(0.07, (0.2 * math.cos(a), 0, 0.62 + 0.2 * math.sin(a)), c, (1, 0.35, 1))
    cyl(0.2, 0.04, (0, -0.01, 0.62), c, (90, 0, 0))
    cyl(0.14, 0.05, (0, -0.02, 0.62), M(tuple(min(1, v * 1.35 + 0.05) for v in color), 0.35), (90, 0, 0))
    cyl(0.06, 0.06, (0, -0.03, 0.62), g, (90, 0, 0))
    for x, a in ((-0.08, -9), (0.08, 9)):
        box((0.12, 0.012, 0.44), (x * 1.2, 0.01, 0.24), c, (0, a, 0))
    cyl(0.06, 0.014, (-0.115, 0.01, 0.03), c, (90, 0, 0), verts=3)

def cup(grand=False):
    g = gold(); k = 1.2 if grand else 1.0
    box((0.3 * k, 0.3 * k, 0.1), (0, 0, 0.05), M((0.12, 0.07, 0.04), 0.35), bevel=0.012)
    cyl(0.1 * k, 0.04, (0, 0, 0.12), g, r2=0.05 * k)
    cyl(0.035 * k, 0.16, (0, 0, 0.22), g)
    cyl(0.06 * k, 0.3 * k, (0, 0, 0.3 + 0.15 * k), g, r2=0.2 * k)
    tor(0.2 * k, 0.014, (0, 0, 0.3 + 0.3 * k), g)
    for x in (-1, 1): tor(0.09 * k, 0.014, (x * 0.2 * k, 0, 0.3 + 0.18 * k), g, (90, 0, 0), (0.8, 1, 1.1))
    box((0.16 * k, 0.01, 0.045), (0, -0.152 * k, 0.05), g)
    if grand:
        for i, c in enumerate([(0.1, 0.4, 0.95), (0.9, 0.1, 0.2), (0.1, 0.8, 0.4)]):
            ico(0.035, ((i - 1) * 0.1, -0.17, 0.3 + 0.2 * k), M(c, 0.05, 0.2, 1.2))

def lettuce():
    for i, s in enumerate((0.24, 0.2, 0.15, 0.1)):
        sph(s, (0.02 * i, -0.02 * i, 0.2 + 0.03 * i), M((0.28 + 0.1 * i, 0.58 + 0.08 * i, 0.16 + 0.05 * i), 0.7), (1, 1, 0.8), (10 * i, 14 * i, 30 * i))
    for a in range(5):
        sph(0.16, (0.2 * math.cos(a * 1.26), 0.2 * math.sin(a * 1.26), 0.14), M((0.22, 0.5, 0.13), 0.75), (1, 0.25, 1), (0, 0, a * 72 + 90))

def grass_bundle():
    import random; rnd = random.Random(3)
    for i in range(70):
        y = rnd.uniform(-0.09, 0.09); z = 0.1 + rnd.uniform(-0.07, 0.07)
        rod((-0.4 + rnd.uniform(-0.05, 0.05), y * 1.6, z + rnd.uniform(-0.04, 0.04)), (0.4 + rnd.uniform(-0.05, 0.05), y * 1.8, z + rnd.uniform(-0.04, 0.04)), 0.008,
            M((0.3 + rnd.uniform(0, 0.15), 0.52 + rnd.uniform(-0.1, 0.1), 0.14), 0.9))
    tor(0.115, 0.014, (0, 0, 0.1), M(CORK, 0.9), (0, 90, 0))

def logs():
    for (y, z, a) in [(-0.11, 0.1, 3), (0.11, 0.1, -4), (0, 0.27, 6)]:
        cyl(0.1, 0.7, (0, y, z), M((0.3, 0.2, 0.12), 0.95), (0, 90, a), verts=14)
        for x in (-0.352, 0.352): cyl(0.085, 0.004, (x * math.cos(R(a)), y + x * math.sin(R(a)), z), M((0.78, 0.62, 0.4), 0.9), (0, 90, a))

def herbs():
    import random; rnd = random.Random(5)
    for i in range(9):
        a = (i - 4) * 9
        top = (math.sin(R(a)) * 0.5, rnd.uniform(-0.05, 0.05), 0.5 * math.cos(R(a)))
        rod((0, 0, 0.03), top, 0.008, M((0.2, 0.4, 0.12), 0.8))
        for j in range(5):
            t = 0.35 + j * 0.15
            sph(0.035, (top[0] * t + 0.03 * (-1) ** j, top[1], 0.03 + (top[2] - 0.03) * t), M((0.24, 0.5 + 0.05 * (j % 2), 0.16), 0.7), (1.3, 0.4, 0.7), (0, a, 0))
    tor(0.04, 0.012, (0, 0, 0.1), M(CORK, 0.9))

def mushrooms():
    for (x, y, k) in [(-0.14, 0, 1.0), (0.1, -0.05, 0.75), (0.05, 0.14, 0.55)]:
        cyl(0.05 * k, 0.22 * k, (x, y, 0.11 * k), M(CREAM, 0.7), r2=0.035 * k)
        sph(0.17 * k, (x, y, 0.22 * k), M((0.5, 0.26, 0.12), 0.5), (1, 1, 0.55))

def shell():
    c = (0.92, 0.72, 0.62)
    for i in range(9):
        k = 0.82 ** i
        sph(0.17 * k, (-0.2 + 0.52 * (1 - k), 0, 0.17 * 1.0 * (0.6 + 0.4 * k)), M(tuple(v * (0.85 + 0.15 * (i % 2)) for v in c), 0.3), (0.8, 1, 1))
    sph(0.1, (-0.24, -0.12, 0.1), M((0.98, 0.85, 0.8), 0.2), (0.7, 0.4, 1))

def crystals():
    v = M((0.55, 0.3, 0.9), 0.05, 0.1, 0.9)
    for (x, y, h, r, ax, ay) in [(0, 0, 0.6, 0.09, 0, 0), (-0.14, 0.02, 0.4, 0.07, 0, -18), (0.13, 0, 0.34, 0.06, 0, 20), (0.03, -0.12, 0.26, 0.05, 22, 0)]:
        cyl(r, h, (x, y, h / 2), v, (ax, ay, 0), verts=6)
        o = bpy.context.object
        for p in o.data.polygons: p.use_smooth = False
        cyl(r, r * 1.3, (x + math.sin(R(ay)) * (h / 2 + r * 0.65), y - math.sin(R(ax)) * (h / 2 + r * 0.65), h / 2 + math.cos(R(ay)) * math.cos(R(ax)) * (h / 2 + r * 0.65)), v, (ax, ay, 0), r2=0.004, verts=6)
        for p in bpy.context.object.data.polygons: p.use_smooth = False
    ico(0.2, (0, 0.02, 0.03), M((0.35, 0.33, 0.33), 0.9), (1.4, 1, 0.35))

def stones():
    ico(0.24, (-0.08, 0, 0.15), M((0.5, 0.48, 0.45), 0.9), (1.2, 0.9, 0.62), (10, 5, 30), 2)
    ico(0.15, (0.23, -0.1, 0.09), M((0.42, 0.4, 0.38), 0.9), (1.1, 1, 0.6), (0, 20, 60), 2)

def flowers():
    cols = [(0.95, 0.75, 0.1), (0.85, 0.3, 0.6), (0.95, 0.95, 0.9), (0.5, 0.35, 0.85), (0.95, 0.45, 0.1)]
    for i in range(7):
        a = (i - 3) * 11
        top = (math.sin(R(a)) * 0.5, 0.04 * (-1) ** i, 0.08 + 0.48 * math.cos(R(a)))
        rod((0, 0, 0.05), top, 0.008, M(GREEN, 0.8))
        c = cols[i % len(cols)]
        for j in range(6):
            b = j * math.tau / 6
            sph(0.04, (top[0] + 0.05 * math.cos(b), top[1] - 0.01, top[2] + 0.05 * math.sin(b)), M(c, 0.6), (1, 0.4, 1))
        sph(0.03, (top[0], top[1] - 0.02, top[2]), M((0.9, 0.7, 0.1), 0.6))
    tor(0.04, 0.012, (0, 0, 0.14), M(CREAM, 0.9))

def kelp():
    for s, (y, ph) in enumerate([(-0.08, 0), (0.06, 1.3), (0.0, 2.4)]):
        for i in range(12):
            z = 0.04 + i * 0.055
            sph(0.05, (0.07 * math.sin(i * 0.8 + ph) + (s - 1) * 0.12, y, z), M((0.12, 0.3 + 0.03 * s, 0.14), 0.25), (1.1, 0.25, 0.8), (0, 25 * math.cos(i * 0.8 + ph), 0))

def barrels():
    for (x, y, c) in [(-0.3, 0.1, (0.1, 0.3, 0.7)), (0.3, 0.1, (0.1, 0.3, 0.7)), (0, -0.2, WHITE)]:
        cyl(0.2, 0.56, (x, y, 0.28), M(c, 0.5))
        for z in (0.12, 0.44): tor(0.202, 0.012, (x, y, z), M((0.75, 0.75, 0.78), 0.4, 0.8))

def plate(r=0.3):
    cyl(r * 0.7, 0.03, (0, 0, 0.015), M(WHITE, 0.25), r2=r)

def pancakes():
    plate()
    for i in range(4): cyl(0.2, 0.04, (0.01 * (-1) ** i, 0, 0.05 + i * 0.042), M((0.8, 0.56, 0.25), 0.8))
    box((0.07, 0.07, 0.03), (0, 0, 0.215), M((0.98, 0.9, 0.5), 0.4), (0, 0, 20), 0.008)
    sph(0.13, (0, 0, 0.2), M((0.5, 0.25, 0.05), 0.15), (1.3, 1.3, 0.08))

def burger():
    plate()
    cyl(0.19, 0.06, (0, 0, 0.06), M((0.8, 0.55, 0.25), 0.7))
    cyl(0.2, 0.05, (0, 0, 0.115), M((0.28, 0.14, 0.07), 0.9))
    box((0.36, 0.36, 0.012), (0, 0, 0.146), M((0.98, 0.72, 0.1), 0.5), (0, 0, 20))
    cyl(0.21, 0.02, (0, 0, 0.165), M(LEAF, 0.7), verts=9)
    cyl(0.18, 0.02, (0, 0, 0.185), M(RED, 0.4))
    sph(0.2, (0, 0, 0.2), M((0.8, 0.55, 0.25), 0.7), (1, 1, 0.6))

def chili():
    cyl(0.16, 0.16, (0, 0, 0.08), M(CREAM, 0.3), r2=0.26)
    cyl(0.245, 0.012, (0, 0, 0.155), M((0.5, 0.12, 0.05), 0.7))
    for i in range(8): sph(0.03, (0.14 * math.cos(i * 2.4) * (0.4 + 0.08 * i), 0.14 * math.sin(i * 2.4) * (0.4 + 0.08 * i), 0.165), M((0.35, 0.1, 0.06), 0.6), (1.3, 0.8, 0.5))
    rod((0.1, -0.05, 0.16), (0.36, -0.2, 0.3), 0.012, steel())

def pie():
    plate()
    prism([(-0.25, 0.03), (0.25, 0.03), (0.25, 0.13), (-0.25, 0.13)], -0.1, 0.1, M((0.75, 0.3, 0.1), 0.6), 0.0)
    for o in bpy.context.scene.objects:
        pass
    prism([(-0.26, 0.13), (0.26, 0.13), (0.26, 0.16), (-0.26, 0.16)], -0.11, 0.11, M((0.85, 0.62, 0.3), 0.8), 0.01)
    cyl(0.03, 0.2, (0.26, 0, 0.12), M((0.85, 0.62, 0.3), 0.8), (90, 0, 0))

def cocoa():
    cyl(0.14, 0.26, (0, 0, 0.13), M((0.7, 0.15, 0.12), 0.3))
    tor(0.085, 0.022, (0.16, 0, 0.14), M((0.7, 0.15, 0.12), 0.3), (90, 0, 0))
    sph(0.12, (0, 0, 0.27), M(WHITE, 0.6), (1, 1, 0.5)); sph(0.07, (0.01, 0, 0.32), M(WHITE, 0.6), (1, 1, 0.7))

def haybale():
    import random; rnd = random.Random(9)
    box((0.7, 0.42, 0.36), (0, 0, 0.18), M((0.5, 0.38, 0.13), 0.95), bevel=0.03)
    for i in range(60):
        x = rnd.uniform(-0.34, 0.34); z = rnd.uniform(0.03, 0.35)
        rod((x, -0.215, z), (x + rnd.uniform(-0.08, 0.08), -0.215, z + rnd.uniform(-0.05, 0.05)), 0.005, M((0.62 + rnd.uniform(-0.1, 0.05), 0.48, 0.18), 0.9))
    for x in (-0.18, 0.18): tor(0.27, 0.008, (x, 0, 0.18), M((0.55, 0.3, 0.12), 0.7), (0, 90, 0), (1, 0.82, 0.7))


# Gwen's Gifts and Ben's Books keepsakes (B1421)
def figurine():
    b = M((0.78, 0.55, 0.22), 0.3, 0.9)
    cyl(0.2, 0.05, (0, 0, 0.025), M(LEATHERD, 0.4))
    sph(0.15, (0, 0, 0.32), b, (1.6, 0.6, 0.7))                         # body
    for x in (-0.16, 0.16):
        for y in (-0.05, 0.05): cyl(0.025, 0.24, (x, y, 0.15), b)       # legs
    rod((0.18, 0, 0.36), (0.27, 0, 0.55), 0.05, b)                       # neck
    sph(0.06, (0.31, 0, 0.56), b, (1.5, 0.7, 0.8))                       # head
    rod((-0.22, 0, 0.36), (-0.3, 0, 0.18), 0.02, b)                      # tail

def framed_print():
    box((0.56, 0.05, 0.46), (0, 0, 0.26), M((0.45, 0.3, 0.12), 0.5), bevel=0.01)
    box((0.46, 0.06, 0.36), (0, -0.002, 0.26), M(CREAM, 0.8))
    box((0.36, 0.065, 0.14), (0, -0.004, 0.2), M((0.35, 0.55, 0.25), 0.8))   # meadow
    sph(0.06, (0.02, -0.04, 0.27), M(LEATHER, 0.6), (1.6, 0.2, 0.7))         # a horse in it
    rod((0.12, -0.04, 0.29), (0.16, -0.04, 0.34), 0.015, M(LEATHER, 0.6))

def wind_chime():
    tor(0.16, 0.025, (0, 0, 0.6), M(STEEL, 0.35, 0.9), (90, 0, 0), (1, 1.2, 1))       # a horseshoe
    for i, x in enumerate((-0.12, -0.04, 0.04, 0.12)):
        rod((x, 0, 0.5), (x, 0, 0.3 - 0.04 * (i % 2)), 0.004, M(CREAM, 0.8))
        cyl(0.015, 0.22, (x, 0, 0.2 - 0.04 * (i % 2)), M((0.8, 0.7, 0.4), 0.25, 0.9))

def snow_globe():
    cyl(0.2, 0.1, (0, 0, 0.05), M((0.35, 0.2, 0.1), 0.4), r2=0.17)
    sph(0.2, (0, 0, 0.27), M((0.7, 0.82, 0.95), 0.05, 0.3))
    box((0.06, 0.06, 0.16), (-0.05, 0, 0.2), M((0.6, 0.55, 0.5), 0.6))      # little city towers
    box((0.05, 0.05, 0.1), (0.05, 0.02, 0.17), M((0.7, 0.4, 0.3), 0.6))
    cyl(0.16, 0.02, (0, 0, 0.11), M(WHITE, 0.6))

def candle():
    cyl(0.12, 0.3, (0, 0, 0.15), M((0.92, 0.85, 0.6), 0.7))
    rod((0, 0, 0.3), (0, 0, 0.33), 0.005, M(BLACK, 0.8))
    sph(0.025, (0, 0, 0.36), M((1.0, 0.7, 0.2), 0.5, 0, 6.0), (1, 1, 1.8))
    tor(0.121, 0.01, (0, 0, 0.08), M(RED, 0.5))

def pendant():
    for i in range(14):                                                  # the chain
        a = R(200 + i * 10)
        tor(0.018, 0.005, (0.34 * math.cos(a) * 0.9, 0, 0.62 + 0.34 * math.sin(a)), M(STEEL, 0.2, 1.0), (90, 0, i * 40))
    pts = [(0.09 * math.cos(R(a_)), 0, 0.2 + 0.11 * math.sin(R(a_))) for a_ in range(-50, 235, 15)]
    for p0, p1 in zip(pts, pts[1:]): rod(p0, p1, 0.024, M(STEEL, 0.2, 1.0))     # an open horseshoe, heels down

def brooch():
    g = M(GOLD, 0.25, 1.0)
    cyl(0.24, 0.03, (0, 0, 0.015), g)
    tor(0.24, 0.015, (0, 0, 0.03), g)
    sph(0.08, (0.02, 0, 0.06), g, (1.6, 0.9, 0.35))                       # a horse's head in relief
    rod((-0.08, -0.02, 0.06), (-0.04, 0.12, 0.06), 0.035, g)
    sph(0.012, (0.06, -0.03, 0.09), M(BLACK, 0.3))

def book(cover, band=GOLD, stack=1):
    for i in range(stack):
        c = cover if i == stack - 1 else (cover[2], cover[0], cover[1])
        box((0.44, 0.32, 0.08), (0.01 * i, 0, 0.04 + i * 0.085), M(c, 0.6), (0, 0, 8 * i), 0.005)
        box((0.41, 0.33, 0.06), (0.025 + 0.01 * i, 0, 0.04 + i * 0.085), M(CREAM, 0.9), (0, 0, 8 * i))
    box((0.3, 0.01, 0.02), (0, -0.166, 0.04 + (stack - 1) * 0.085), M(band, 0.3, 0.8))

# Westgate Mall's shops (B1568)
def rug():
    c = M((0.12, 0.2, 0.42), 0.95)
    box((0.62, 0.42, 0.1), (0, 0, 0.05), c, bevel=0.03); box((0.6, 0.4, 0.09), (0.01, 0, 0.145), c, bevel=0.03)
    box((0.58, 0.4, 0.09), (0, 0, 0.235), M(CREAM, 1.0), bevel=0.03)
    for y in (-0.12, 0.12): box((0.64, 0.05, 0.3), (0, y, 0.14), M(RED, 0.8), bevel=0.01)
    box((0.05, 0.03, 0.06), (0.2, -0.22, 0.14), M(GOLD, 0.25, 1.0))

def bonnet():
    c = M((0.1, 0.25, 0.5), 0.9)
    for x in (-0.15, 0.15):                                              # two ear covers over a crocheted brow
        cyl(0.09, 0.34, (x, 0, 0.52), c, (0, 12 if x > 0 else -12, 0), r2=0.015)
    prism([(-0.28, 0.36), (0.28, 0.36), (0.0, -0.08)], -0.03, 0.03, c)
    rod((-0.29, -0.03, 0.37), (0.29, -0.03, 0.37), 0.02, M(WHITE, 0.6))
    for x in (-0.18, -0.09, 0, 0.09, 0.18): sph(0.018, (x, -0.045, 0.3), M(GOLD, 0.3, 1.0))
    for i in range(7):
        t = i / 6; x = -0.28 + 0.28 * t; z = 0.36 - 0.44 * t
        rod((x, -0.02, z), (x, -0.02, z - 0.08), 0.008, M(WHITE, 0.7)); rod((-x, -0.02, z), (-x, -0.02, z - 0.08), 0.008, M(WHITE, 0.7))

def hoof_boots():
    for x, y in ((-0.2, 0.1), (0.2, 0.0)):
        cyl(0.17, 0.05, (x, y, 0.025), M(BLACK, 0.8)); cyl(0.165, 0.2, (x, y, 0.15), M((0.13, 0.14, 0.16), 0.6), r2=0.13)
        cyl(0.135, 0.07, (x, y, 0.28), M((0.1, 0.45, 0.45), 0.9)); cyl(0.1, 0.01, (x, y, 0.318), M(BLACK, 0.9))
        box((0.2, 0.03, 0.05), (x, y - 0.15, 0.2), M(STEEL, 0.3, 0.9))

def pony_shape(body, mane, z0=0.0, k=1.0, saddle_c=None):
    b, mn = M(body, 0.95), M(mane, 0.95)
    for x in (-0.15, 0.15):
        for y in (-0.07, 0.07): cyl(0.05 * k, 0.26 * k, (x * k, y * k, z0 + 0.13 * k), b); cyl(0.053 * k, 0.05 * k, (x * k, y * k, z0 + 0.025 * k), mn)
    sph(0.15 * k, (0, 0, z0 + 0.34 * k), b, (1.6, 0.95, 0.95))
    rod((0.17 * k, 0, z0 + 0.4 * k), (0.27 * k, 0, z0 + 0.62 * k), 0.075 * k, b)
    sph(0.1 * k, (0.31 * k, 0, z0 + 0.64 * k), b, (1.3, 0.85, 0.9)); sph(0.06 * k, (0.42 * k, 0, z0 + 0.6 * k), M(CREAM, 0.95))
    for y in (-0.05, 0.05): cyl(0.03 * k, 0.09 * k, (0.26 * k, y * k, z0 + 0.76 * k), b, r2=0.004); sph(0.016 * k, (0.35 * k, y * 1.7 * k, z0 + 0.67 * k), M(BLACK, 0.2))
    for i in range(6): sph(0.05 * k, ((0.14 + 0.022 * i) * k, 0, z0 + (0.47 + 0.055 * i) * k), mn)
    rod((-0.22 * k, 0, z0 + 0.4 * k), (-0.32 * k, 0, z0 + 0.14 * k), 0.04 * k, mn)
    if saddle_c: sph(0.12 * k, (0, 0, z0 + 0.43 * k), M(saddle_c, 0.6), (1.0, 1.15, 0.55))

def rocker():
    pony_shape((0.92, 0.9, 0.85), (0.6, 0.35, 0.12), 0.09, 1.0, RED)
    for y in (-0.1, 0.1):
        pts = [(0.075 * i - 0.375, y, 0.03 + 0.55 * (0.075 * i - 0.375) ** 2) for i in range(11)]
        for a, b in zip(pts, pts[1:]): rod(a, b, 0.02, M(RED, 0.5))

def train():
    for i, c in enumerate((RED, (0.12, 0.3, 0.65), GOLD)):
        x = -0.36 * i + 0.36
        box((0.3, 0.2, 0.05), (x, 0, 0.1), M(WOOD, 0.6))
        for dx in (-0.09, 0.09):
            for y in (-0.11, 0.11): cyl(0.06, 0.03, (x + dx, y, 0.06), M(BLACK, 0.5), (90, 0, 0))
        if i: box((0.27, 0.18, 0.14), (x, 0, 0.19), M(c, 0.5), bevel=0.01)
        else:
            cyl(0.085, 0.2, (x + 0.04, 0, 0.21), M(c, 0.4), (0, 90, 0)); box((0.11, 0.18, 0.24), (x - 0.09, 0, 0.24), M((0.12, 0.3, 0.65), 0.5), bevel=0.01)
            box((0.14, 0.22, 0.03), (x - 0.09, 0, 0.375), M(RED, 0.5)); cyl(0.025, 0.12, (x + 0.09, 0, 0.33), M(BLACK, 0.4), r2=0.04)

def kite():
    for pts, c in (([(0, 0.7), (0.26, 0.42), (0, 0.42)], RED), ([(0, 0.7), (-0.26, 0.42), (0, 0.42)], GOLD), ([(0, 0), (0.26, 0.42), (0, 0.42)], GOLD), ([(0, 0), (-0.26, 0.42), (0, 0.42)], RED)):
        prism(pts, -0.008, 0.008, M(c, 0.7), 0.0)
    for i in range(4): box((0.09, 0.012, 0.04), (0.05 * (i % 2) - 0.02, 0, -0.08 - 0.08 * i), M((0.15, 0.35, 0.7) if i % 2 else RED, 0.7), (0, 20, 0))
    rod((0, 0, 0), (0.02, 0, -0.36), 0.005, M(WHITE, 0.7))

def phone_case():
    box((0.32, 0.05, 0.62), (0, 0, 0.31), M((0.1, 0.45, 0.45), 0.4), bevel=0.03)
    box((0.12, 0.02, 0.12), (-0.07, -0.025, 0.52), M(BLACK, 0.2), bevel=0.01)
    for x, z in ((-0.095, 0.545), (-0.045, 0.495)): cyl(0.02, 0.02, (x, -0.035, z), M((0.2, 0.2, 0.3), 0.1, 0.5), (90, 0, 0))
    w = M(WHITE, 0.6)
    sph(0.055, (0, -0.025, 0.24), w, (1.5, 0.25, 0.8)); rod((0.06, -0.027, 0.26), (0.1, -0.027, 0.33), 0.018, w); sph(0.025, (0.115, -0.027, 0.335), w, (1.5, 0.4, 0.8))
    for a, b in (((-0.06, 0.21), (-0.12, 0.14)), ((-0.04, 0.2), (-0.02, 0.12)), ((0.05, 0.2), (0.12, 0.15)), ((0.04, 0.2), (0.05, 0.12)), ((-0.07, 0.26), (-0.13, 0.31))):
        rod((a[0], -0.027, a[1]), (b[0], -0.027, b[1]), 0.011, w)

def headset():
    pts = [(0.24 * math.cos(R(a)), 0, 0.26 + 0.28 * math.sin(R(a))) for a in range(0, 181, 12)]
    for a, b in zip(pts, pts[1:]): rod(a, b, 0.022, M(BLACK, 0.4))
    for x in (-1, 1): cyl(0.12, 0.07, (0.23 * x, 0, 0.2), M(RED, 0.35), (0, 90, 0)); cyl(0.1, 0.05, (0.18 * x, 0, 0.2), M(BLACK, 0.9), (0, 90, 0))

def radio():
    box((0.6, 0.2, 0.36), (0, 0, 0.18), M((0.55, 0.12, 0.08), 0.45), bevel=0.03)
    cyl(0.12, 0.02, (-0.14, -0.105, 0.17), M((0.75, 0.7, 0.6), 0.5, 0.3), (90, 0, 0))
    for i in range(5): box((0.2, 0.01, 0.01), (-0.14, -0.12, 0.09 + 0.04 * i), M(BLACK, 0.5))
    box((0.22, 0.02, 0.09), (0.15, -0.1, 0.25), M(CREAM, 0.4)); box((0.008, 0.01, 0.08), (0.18, -0.115, 0.25), M(RED, 0.4))
    for x in (0.09, 0.21): cyl(0.035, 0.04, (x, -0.11, 0.11), M(GOLD, 0.3, 0.9), (90, 0, 0))
    rod((0.25, 0.05, 0.36), (0.38, 0.05, 0.72), 0.008, M(STEEL, 0.2, 1.0)); rod((-0.2, 0, 0.42), (0.16, 0, 0.42), 0.018, M(LEATHER, 0.6))
    for x in (-0.2, 0.16): rod((x, 0, 0.35), (x, 0, 0.42), 0.012, M(LEATHER, 0.6))

def soccer():
    sph(0.3, (0, 0, 0.3), M(WHITE, 0.45))
    g = (1 + 5 ** 0.5) / 2
    for v in [(0, a, b * g) for a in (-1, 1) for b in (-1, 1)] + [(a, b * g, 0) for a in (-1, 1) for b in (-1, 1)] + [(b * g, 0, a) for a in (-1, 1) for b in (-1, 1)]:
        d = Vector(v).normalized(); q = d.to_track_quat("Z", "Y").to_euler()
        cyl(0.1, 0.02, tuple(Vector((0, 0, 0.3)) + d * 0.288), M(BLACK, 0.45), tuple(math.degrees(a) for a in q), verts=5)

def basketball():
    sph(0.3, (0, 0, 0.3), M((0.8, 0.32, 0.08), 0.75)); k = M(BLACK, 0.7)
    tor(0.3, 0.006, (0, 0, 0.3), k); tor(0.3, 0.006, (0, 0, 0.3), k, (90, 0, 20)); tor(0.24, 0.006, (0.18, -0.03, 0.3), k, (0, 80, 0)); tor(0.24, 0.006, (-0.18, 0.03, 0.3), k, (0, 80, 0))

def rose_candle():
    cyl(0.17, 0.26, (0, 0, 0.13), M((0.9, 0.55, 0.6), 0.35)); cyl(0.172, 0.12, (0, 0, 0.12), M(CREAM, 0.7))
    cyl(0.15, 0.02, (0, 0, 0.262), M((0.95, 0.75, 0.78), 0.6)); rod((0, 0, 0.27), (0, 0, 0.31), 0.006, M(BLACK, 0.8)); sph(0.025, (0, 0, 0.345), M((1, 0.7, 0.2), 0.5, 0, 6), (1, 1, 1.8))
    for i in range(3): tor(0.03 - 0.009 * i, 0.012, (0, -0.172, 0.12), M((0.75, 0.12, 0.2), 0.6), (90, 0, 0))

def candle_lantern():
    b = M(GOLD, 0.28, 1.0)
    box((0.34, 0.34, 0.05), (0, 0, 0.025), b, bevel=0.01); box((0.34, 0.34, 0.04), (0, 0, 0.52), b, bevel=0.01); cyl(0.2, 0.14, (0, 0, 0.61), b, (0, 0, 45), r2=0.05, verts=4)
    for x in (-0.15, 0.15):
        for y in (-0.15, 0.15): rod((x, y, 0.04), (x, y, 0.51), 0.014, b)
    tor(0.06, 0.012, (0, 0, 0.73), b, (90, 0, 0)); cyl(0.07, 0.2, (0, 0, 0.15), M(CREAM, 0.7)); sph(0.035, (0, 0, 0.3), M((1, 0.7, 0.2), 0.5, 0, 7), (1, 1, 1.8))

def teapot():
    c = M((0.12, 0.32, 0.62), 0.2)
    sph(0.24, (0, 0, 0.23), c, (1, 1, 0.88)); cyl(0.13, 0.03, (0, 0, 0.015), c); cyl(0.12, 0.03, (0, 0, 0.44), M(WHITE, 0.25)); sph(0.035, (0, 0, 0.48), c)
    rod((0.2, 0, 0.2), (0.36, 0, 0.36), 0.04, c); rod((0.36, 0, 0.36), (0.4, 0, 0.4), 0.03, c); tor(0.13, 0.024, (-0.26, 0, 0.25), c, (90, 0, 0)); tor(0.237, 0.012, (0, 0, 0.23), M(WHITE, 0.25))

def iced_tea():
    glass((0.72, 0.36, 0.1))

def camera():
    box((0.52, 0.2, 0.32), (0, 0, 0.16), M(BLACK, 0.55), bevel=0.02); box((0.52, 0.205, 0.07), (0, 0, 0.33), M(STEEL, 0.3, 0.9), bevel=0.01); box((0.16, 0.18, 0.1), (0, 0, 0.4), M(STEEL, 0.3, 0.9), bevel=0.02)
    cyl(0.13, 0.12, (0, -0.15, 0.17), M((0.12, 0.12, 0.13), 0.35, 0.5), (90, 0, 0)); tor(0.12, 0.012, (0, -0.21, 0.17), M(STEEL, 0.2, 1), (90, 0, 0)); sph(0.095, (0, -0.19, 0.17), M((0.08, 0.1, 0.25), 0.03, 0.4), (1, 0.4, 1))
    cyl(0.03, 0.03, (0.18, 0, 0.375), M(RED, 0.4)); cyl(0.045, 0.04, (-0.18, 0, 0.375), M(STEEL, 0.2, 1))

def album():
    box((0.52, 0.42, 0.1), (0, 0, 0.05), M((0.45, 0.12, 0.12), 0.6), bevel=0.01); box((0.5, 0.425, 0.06), (0.015, 0, 0.05), M(CREAM, 0.9))
    box((0.3, 0.22, 0.012), (0.02, 0, 0.105), M(WHITE, 0.7)); box((0.26, 0.1, 0.014), (0.02, -0.045, 0.107), M(GREEN, 0.7)); box((0.26, 0.09, 0.014), (0.02, 0.05, 0.107), M((0.45, 0.65, 0.85), 0.7)); box((0.03, 0.43, 0.115), (-0.22, 0, 0.05), M(GOLD, 0.3, 1))

def city_art():
    g = M(GOLD, 0.3, 0.9)
    box((0.7, 0.02, 0.5), (0, 0.02, 0.3), M((0.95, 0.55, 0.3), 0.8)); box((0.7, 0.022, 0.18), (0, 0.018, 0.46), M((0.45, 0.35, 0.6), 0.8)); cyl(0.07, 0.01, (0.12, 0.0, 0.32), M((1, 0.85, 0.4), 0.6), (90, 0, 0))
    for x, h in ((-0.29, 0.2), (-0.2, 0.32), (-0.1, 0.25), (0.0, 0.38), (0.1, 0.22), (0.2, 0.3), (0.29, 0.17)): box((0.08, 0.02, h), (x, -0.005, 0.05 + h / 2), M((0.16, 0.14, 0.26), 0.8))
    for z in (0.03, 0.57): box((0.8, 0.06, 0.06), (0, 0, z), g, bevel=0.01)
    for x in (-0.37, 0.37): box((0.06, 0.058, 0.5), (x, 0, 0.3), g, bevel=0.01)

def paint_set():
    box((0.62, 0.34, 0.06), (0, 0, 0.03), M(WHITE, 0.4), bevel=0.02)
    for i, c in enumerate((RED, ORANGE, (0.95, 0.8, 0.1), LEAF, (0.1, 0.5, 0.55), (0.1, 0.2, 0.7), (0.45, 0.15, 0.55), BLACK)): cyl(0.055, 0.02, (-0.22 + 0.145 * (i % 4), -0.07 + 0.15 * (i // 4), 0.065), M(c, 0.35))
    rod((-0.25, -0.24, 0.03), (0.2, -0.24, 0.03), 0.014, M(WOODL, 0.5)); rod((0.2, -0.24, 0.03), (0.27, -0.24, 0.03), 0.018, M(STEEL, 0.3, 1)); rod((0.27, -0.24, 0.03), (0.34, -0.24, 0.03), 0.014, M(RED, 0.7))

def guitar():
    w = M((0.72, 0.42, 0.16), 0.3)
    cyl(0.24, 0.1, (0, 0, 0.24), w, (90, 0, 0)); cyl(0.18, 0.1, (0, 0, 0.52), w, (90, 0, 0)); box((0.26, 0.098, 0.2), (0, 0, 0.4), w)
    cyl(0.08, 0.01, (0, -0.052, 0.42), M(BLACK, 0.8), (90, 0, 0)); tor(0.085, 0.008, (0, -0.053, 0.42), M(CREAM, 0.5), (90, 0, 0)); box((0.16, 0.02, 0.03), (0, -0.055, 0.18), M(LEATHERD, 0.4))
    box((0.055, 0.04, 0.62), (0, -0.05, 0.82), M((0.2, 0.1, 0.05), 0.4)); box((0.09, 0.03, 0.16), (0, -0.04, 1.2), M((0.35, 0.18, 0.08), 0.4), bevel=0.01)
    for x in (-0.018, -0.006, 0.006, 0.018): rod((x, -0.076, 0.18), (x, -0.076, 1.14), 0.0025, M(STEEL, 0.2, 1))
    for z in (1.16, 1.2, 1.24):
        for x in (-0.055, 0.055): sph(0.014, (x, -0.04, z), M(STEEL, 0.2, 1))

def harmonica():
    s = M(STEEL, 0.22, 1.0)
    box((0.66, 0.18, 0.05), (0, 0, 0.09), M(RED, 0.4)); box((0.62, 0.2, 0.045), (0, 0, 0.135), s, bevel=0.015); box((0.62, 0.2, 0.045), (0, 0, 0.045), s, bevel=0.015)
    for i in range(10): box((0.035, 0.02, 0.03), (-0.27 + 0.06 * i, -0.085, 0.09), M(BLACK, 0.8))

def record():
    box((0.5, 0.02, 0.5), (-0.06, 0.03, 0.25), M((0.75, 0.5, 0.2), 0.7)); cyl(0.09, 0.01, (-0.1, 0.015, 0.33), M((0.95, 0.8, 0.4), 0.7), (90, 0, 0)); box((0.5, 0.012, 0.14), (-0.06, 0.022, 0.08), M((0.35, 0.15, 0.08), 0.7))
    cyl(0.23, 0.012, (0.16, 0.0, 0.25), M(BLACK, 0.25), (90, 0, 0)); cyl(0.075, 0.016, (0.16, -0.002, 0.25), M(RED, 0.5), (90, 0, 0)); cyl(0.012, 0.02, (0.16, -0.004, 0.25), M(WHITE, 0.5), (90, 0, 0))
    for r in (0.12, 0.16, 0.2): tor(r, 0.002, (0.16, -0.007, 0.25), M((0.25, 0.25, 0.26), 0.3), (90, 0, 0))

def shades():
    f = M(BLACK, 0.25)
    for x in (-0.17, 0.17): cyl(0.135, 0.02, (x, 0, 0.2), M((0.16, 0.1, 0.06), 0.05, 0.3), (90, 0, 0)); tor(0.138, 0.016, (x, 0, 0.2), f, (90, 0, 0)); rod((x * 1.8, 0, 0.24), (x * 1.75, 0.38, 0.22), 0.014, f)
    rod((-0.05, 0, 0.24), (0.05, 0, 0.24), 0.016, f)

def field_glasses():
    k = M(BLACK, 0.55)
    for x in (-0.13, 0.13): cyl(0.115, 0.26, (x, 0, 0.13), k, r2=0.085); cyl(0.065, 0.2, (x, 0, 0.36), k); cyl(0.075, 0.05, (x, 0, 0.47), M((0.14, 0.14, 0.15), 0.8)); tor(0.115, 0.012, (x, 0, 0.012), M(GOLD, 0.3, 1))
    box((0.16, 0.07, 0.12), (0, 0, 0.3), k, bevel=0.01); cyl(0.03, 0.1, (0, 0, 0.4), M(STEEL, 0.3, 1))

def birthday_card():
    box((0.42, 0.015, 0.56), (0, 0, 0.28), M((0.95, 0.85, 0.55), 0.8), (0, 0, 14)); box((0.42, 0.015, 0.56), (-0.02, 0.07, 0.28), M(WHITE, 0.8), (0, 0, -14))
    pony = M((0.5, 0.28, 0.12), 0.8)
    sph(0.09, (-0.02, -0.025, 0.24), pony, (1, 0.25, 1.4)); sph(0.055, (0.05, -0.035, 0.16), M(CREAM, 0.8), (1.1, 0.3, 0.9)); cyl(0.07, 0.17, (-0.03, -0.02, 0.44), M(RED, 0.6), (0, -10, 14), r2=0.005); sph(0.022, (-0.045, -0.025, 0.53), M(GOLD, 0.5))
    sph(0.012, (0.01, -0.05, 0.27), M(BLACK, 0.3))
    for i, c in enumerate((RED, LEAF, (0.1, 0.3, 0.7), ORANGE)): sph(0.016, (-0.16 + 0.1 * i, -0.04 + 0.02 * i, 0.07 + 0.02 * (i % 2)), M(c, 0.5))

def cards_deck():
    for i in range(3): box((0.3, 0.42, 0.012), (0.09 * i - 0.1, 0.03 * i, 0.09 + 0.013 * i), M(WHITE, 0.5), (0, 0, -16 * i + 10), 0.004)
    box((0.27, 0.39, 0.004), (0.08, 0.06, 0.123), M(RED, 0.5), (0, 0, -22)); box((0.32, 0.44, 0.08), (0.02, 0.05, 0.04), M((0.12, 0.2, 0.5), 0.5), (0, 0, 6), 0.005)

def lollipop():
    rod((0, 0, 0), (0, 0, 0.42), 0.014, M(WHITE, 0.5)); cyl(0.2, 0.05, (0, 0, 0.58), M(WHITE, 0.2), (90, 0, 0))
    pts = [((0.012 + 0.0092 * i) * math.cos(0.55 * i), -0.027, 0.58 + (0.012 + 0.0092 * i) * math.sin(0.55 * i)) for i in range(20)]
    for a, b in zip(pts, pts[1:]): rod(a, b, 0.016, M(RED, 0.2))

def chocolates():
    box((0.6, 0.42, 0.09), (0, 0, 0.045), M((0.6, 0.08, 0.12), 0.4), bevel=0.01); box((0.55, 0.37, 0.02), (0, 0, 0.085), M(CREAM, 0.8))
    for i in range(8):
        x, y = -0.195 + 0.13 * (i % 4), -0.08 + 0.17 * (i // 4); c = ((0.22, 0.1, 0.04), (0.45, 0.24, 0.1), (0.9, 0.84, 0.7))[(i * 2) % 3]
        if i % 2: sph(0.05, (x, y, 0.125), M(c, 0.3), (1, 1, 0.8))
        else: box((0.09, 0.09, 0.06), (x, y, 0.12), M(c, 0.3), bevel=0.012); rod((x - 0.035, y, 0.152), (x + 0.035, y + 0.02, 0.152), 0.006, M(CREAM, 0.4))

def pizza():
    plate(0.36)
    for i in range(7):                                                   # a slice, wide at the crust
        w = 0.46 * (1 - i / 7.0); box((w, 0.082, 0.04), (0, 0.2 - 0.08 * i, 0.06), M((0.95, 0.7, 0.25), 0.45), bevel=0.004)
    rod((-0.24, 0.25, 0.075), (0.24, 0.25, 0.075), 0.045, M((0.72, 0.45, 0.2), 0.8))
    for x, y in ((-0.1, 0.14), (0.09, 0.1), (-0.02, -0.02), (0.02, -0.17)): cyl(0.05, 0.015, (x, y, 0.086), M((0.7, 0.13, 0.07), 0.5))
    for x, y in ((0.0, 0.1), (-0.06, 0.03), (0.06, -0.06)): sph(0.03, (x, y, 0.09), M(GREEN, 0.6), (1.5, 0.8, 0.3))

def tacos():
    plate(0.36)
    for y in (-0.1, 0.12):
        for s in (-1, 1): cyl(0.2, 0.014, (0, y + s * 0.045, 0.14), M((0.93, 0.7, 0.3), 0.7), (90 + 14 * s, 0, 0))
        for i in range(8): sph(0.035, (-0.15 + 0.043 * i, y, 0.27 + 0.02 * (i % 2) - 0.6 * (-0.15 + 0.043 * i) ** 2), M((LEAF, RED, (0.4, 0.2, 0.1), (0.95, 0.75, 0.3))[i % 4], 0.6))

def noodles():
    cyl(0.14, 0.04, (0, 0, 0.02), M(RED, 0.3)); cyl(0.17, 0.2, (0, 0, 0.13), M(RED, 0.3), r2=0.32); cyl(0.3, 0.01, (0, 0, 0.222), M((0.75, 0.5, 0.22), 0.2))
    n = M((0.95, 0.83, 0.5), 0.5)
    for i in range(9): tor(0.07 + 0.02 * (i % 5), 0.013, (0.05 * math.cos(i * 2.2), 0.05 * math.sin(i * 2.2), 0.23 + 0.005 * i), n, (6 * (i % 3) - 6, 5 * (i % 4) - 7, 0))
    for i in range(7): cyl(0.022, 0.012, (0.15 * math.cos(i), 0.13 * math.sin(i * 1.7), 0.285), M(LEAF, 0.5))
    sph(0.07, (-0.15, -0.09, 0.26), M(WHITE, 0.4), (1, 0.8, 0.5)); sph(0.035, (-0.15, -0.1, 0.285), M(ORANGE, 0.4), (1, 1, 0.5))
    for y in (0.0, 0.05): rod((0.02, y + 0.05, 0.27), (0.5, y + 0.1, 0.42), 0.011, M(WOOD, 0.5))

def salad():
    cyl(0.16, 0.18, (0, 0, 0.09), M(WHITE, 0.25), r2=0.31)
    for i in range(22): ico(0.075, (0.2 * math.cos(i * 2.4) * math.sqrt(i / 22), 0.2 * math.sin(i * 2.4) * math.sqrt(i / 22), 0.2 + 0.05 * (1 - i / 22)), M((LEAF, GREEN, (0.45, 0.7, 0.25))[i % 3], 0.7), (1.3, 1, 0.45), (30 * i, 20 * i, 50 * i))
    for i in range(5): sph(0.045, (0.16 * math.cos(1.25 * i), 0.16 * math.sin(1.25 * i), 0.26), M(RED, 0.25))
    for i in range(4): cyl(0.045, 0.012, (0.09 * math.cos(1.6 * i + 0.5), 0.09 * math.sin(1.6 * i + 0.5), 0.29), M((0.75, 0.88, 0.6), 0.4), (15, 10, 0))

# the Lantern District's shops
def red_lantern():
    r = M((0.8, 0.06, 0.04), 0.5, 0, 0.35); g = M(GOLD, 0.3, 0.9)
    sph(0.27, (0, 0, 0.4), r, (1, 1, 0.82))
    for i in range(10): tor(0.272, 0.006, (0, 0, 0.4), M((0.5, 0.03, 0.02), 0.6), (90, 0, 18 * i), (1, 0.82, 1))
    for z in (0.175, 0.625): cyl(0.12, 0.045, (0, 0, z), g)
    tor(0.05, 0.01, (0, 0, 0.7), g, (90, 0, 0)); rod((0, 0, 0.16), (0, 0, 0.08), 0.012, g); cyl(0.012, 0.16, (0, 0, 0.0), M(RED, 0.8), r2=0.035)

def lotus_lantern():
    for ring, (n, r, tilt, c) in enumerate(((9, 0.26, 62, (0.9, 0.45, 0.6)), (7, 0.18, 40, (0.95, 0.65, 0.75)), (5, 0.1, 20, (0.98, 0.85, 0.88)))):
        for i in range(n):
            a = 2 * math.pi * i / n + ring * 0.3
            sph(0.12, (r * math.cos(a), r * math.sin(a), 0.1 + 0.05 * ring), M(c, 0.6), (0.24, 0.62, 1.15), (0, tilt, math.degrees(a)))
    cyl(0.33, 0.02, (0, 0, 0.0), M(LEAF, 0.6)); cyl(0.05, 0.16, (0, 0, 0.18), M(CREAM, 0.7)); sph(0.035, (0, 0, 0.3), M((1, 0.7, 0.2), 0.5, 0, 7), (1, 1, 1.8))

def tea_bowl():
    c = M((0.75, 0.87, 0.8), 0.2)
    cyl(0.1, 0.03, (0, 0, 0.015), c); cyl(0.11, 0.2, (0, 0, 0.12), c, r2=0.22); cyl(0.2, 0.01, (0, 0, 0.21), M((0.72, 0.6, 0.18), 0.1)); tor(0.215, 0.012, (0, 0, 0.22), c)
    for a in (0.4, 2.0, 3.6, 5.2): sph(0.05, (0.07 + 0.035 * math.cos(a), 0.035 * math.sin(a), 0.22), M(WHITE, 0.6), (1, 0.55, 0.2), (0, 0, math.degrees(a)))
    sph(0.016, (0.07, 0, 0.23), M(GOLD, 0.5))

def tea_tin():
    t = M((0.1, 0.35, 0.28), 0.35, 0.3); g = M(GOLD, 0.3, 0.9)
    cyl(0.17, 0.36, (0, 0, 0.18), t); cyl(0.175, 0.1, (0, 0, 0.4), t); tor(0.174, 0.008, (0, 0, 0.35), g); tor(0.171, 0.008, (0, 0, 0.02), g); cyl(0.05, 0.03, (0, 0, 0.465), g)
    cyl(0.1, 0.02, (0, -0.165, 0.19), M(CREAM, 0.7), (90, 0, 0)); sph(0.055, (0, -0.177, 0.19), M(LEAF, 0.6), (0.5, 0.15, 1), (0, 25, 0))

def dumplings():
    w = M((0.72, 0.52, 0.28), 0.7)
    cyl(0.34, 0.15, (0, 0, 0.075), w); cyl(0.315, 0.01, (0, 0, 0.152), M((0.55, 0.38, 0.2), 0.8)); tor(0.33, 0.02, (0, 0, 0.16), w); tor(0.342, 0.01, (0, 0, 0.05), M(WOOD, 0.7))
    for i in range(6):
        a = 0 if i == 0 else 2 * math.pi * i / 5; r = 0 if i == 0 else 0.2; x, y = r * math.cos(a), r * math.sin(a)
        sph(0.088, (x, y, 0.19), M((0.96, 0.92, 0.84), 0.35), (1, 1, 0.75)); cyl(0.045, 0.05, (x, y, 0.25), M((0.96, 0.92, 0.84), 0.4), r2=0.012)
        for k in range(6): rod((x + 0.07 * math.cos(k * 1.05), y + 0.07 * math.sin(k * 1.05), 0.215), (x, y, 0.265), 0.01, M((0.93, 0.87, 0.77), 0.4))

def ink_print():
    box((0.52, 0.012, 0.74), (0, 0, 0.44), M((0.94, 0.89, 0.76), 0.9))
    for z in (0.06, 0.83): rod((-0.32, 0, z), (0.32, 0, z), 0.026, M(WOOD, 0.4)); sph(0.036, (-0.33, 0, z), M(BLACK, 0.4)); sph(0.036, (0.33, 0, z), M(BLACK, 0.4))
    k = M((0.05, 0.05, 0.06), 0.9)
    def stroke(*p):                                                      # one brush stroke: points (x, z, half width) along a smooth curve
        for (x0, z0, w0), (x1, z1, w1) in zip(p, p[1:]):
            n = 9
            for i in range(n + 1):
                t = i / n; sph(w0 + (w1 - w0) * t, (x0 + (x1 - x0) * t, -0.008, z0 + (z1 - z0) * t), k, (1, 0.08, 1))
    stroke((0.13, 0.47, 0.058), (0.05, 0.445, 0.062), (-0.03, 0.44, 0.066), (-0.09, 0.46, 0.056), (-0.13, 0.52, 0.04), (-0.155, 0.58, 0.03), (-0.17, 0.605, 0.028))    # rump, barrel, chest, neck
    stroke((-0.17, 0.605, 0.028), (-0.205, 0.58, 0.02), (-0.232, 0.553, 0.013)); stroke((-0.155, 0.625, 0.011), (-0.147, 0.655, 0.003))                                # head and ear
    stroke((-0.1, 0.44, 0.03), (-0.15, 0.405, 0.018), (-0.195, 0.4, 0.012), (-0.2, 0.345, 0.009), (-0.215, 0.33, 0.011))                                               # forelegs reaching
    stroke((-0.08, 0.42, 0.028), (-0.115, 0.355, 0.016), (-0.165, 0.325, 0.011), (-0.155, 0.275, 0.008), (-0.17, 0.262, 0.01))
    stroke((0.14, 0.45, 0.044), (0.165, 0.385, 0.024), (0.205, 0.345, 0.014), (0.225, 0.28, 0.009), (0.245, 0.27, 0.01))                                               # hind legs driving
    stroke((0.12, 0.44, 0.04), (0.11, 0.37, 0.022), (0.15, 0.32, 0.013), (0.15, 0.255, 0.009), (0.17, 0.243, 0.01))
    stroke((0.175, 0.5, 0.016), (0.215, 0.525, 0.018), (0.245, 0.505, 0.012), (0.256, 0.47, 0.003)); stroke((-0.14, 0.63, 0.012), (-0.1, 0.59, 0.018), (-0.055, 0.56, 0.012), (-0.03, 0.565, 0.003))   # tail and mane
    stroke((-0.2, 0.19, 0.003), (-0.05, 0.2, 0.008), (0.08, 0.193, 0.005), (0.13, 0.197, 0.002))                                                                      # the ground
    box((0.055, 0.016, 0.055), (0.18, 0, 0.13), M(RED, 0.7)); rod((0, 0, 0.83), (0, 0, 0.9), 0.006, M(RED, 0.7))

def glazed_bowl():
    b = M((0.08, 0.25, 0.5), 0.12)
    cyl(0.13, 0.04, (0, 0, 0.02), M((0.55, 0.35, 0.22), 0.8)); cyl(0.13, 0.19, (0, 0, 0.13), b, r2=0.32); cyl(0.29, 0.01, (0, 0, 0.2), M((0.4, 0.68, 0.78), 0.1)); tor(0.312, 0.018, (0, 0, 0.225), b)
    tor(0.255, 0.009, (0, 0, 0.16), M(WHITE, 0.25))

def ember_cake():
    c = M((0.78, 0.48, 0.18), 0.45)
    plate(0.34)
    for x, y, z in ((-0.12, 0.05, 0.09), (0.13, 0.08, 0.09), (0.0, -0.13, 0.09), (0.01, 0.0, 0.19)):
        cyl(0.125, 0.09, (x, y, z), c, verts=12); tor(0.088, 0.013, (x, y, z + 0.047), M((0.62, 0.34, 0.1), 0.5))
        for k in range(5): sph(0.028, (x + 0.042 * math.cos(k * 1.257), y + 0.042 * math.sin(k * 1.257), z + 0.045), M((0.62, 0.34, 0.1), 0.5), (1, 1, 0.5))

def sweet_buns():
    plate(0.34)
    for x, y, z in ((-0.14, 0.06, 0.1), (0.14, 0.07, 0.1), (0.0, -0.12, 0.1)):
        sph(0.135, (x, y, z), M((0.95, 0.88, 0.76), 0.4), (1, 1, 0.75)); sph(0.028, (x, y, z + 0.095), M(RED, 0.5), (1, 1, 0.4))

def float_candles():
    cyl(0.33, 0.12, (0, 0, 0.06), M((0.55, 0.62, 0.66), 0.35)); cyl(0.3, 0.01, (0, 0, 0.118), M((0.12, 0.3, 0.42), 0.05)); tor(0.32, 0.02, (0, 0, 0.12), M((0.55, 0.62, 0.66), 0.35))
    for x, y, c in ((-0.13, 0.06, (0.95, 0.6, 0.3)), (0.13, 0.08, (0.9, 0.5, 0.6)), (0.0, -0.13, CREAM)):
        cyl(0.075, 0.06, (x, y, 0.145), M(c, 0.5), r2=0.09); rod((x, y, 0.17), (x, y, 0.2), 0.006, M(BLACK, 0.8)); sph(0.024, (x, y, 0.225), M((1, 0.7, 0.2), 0.5, 0, 7), (1, 1, 1.8))

# the city's market, cafes and stands
def popcorn():
    for i in range(6): box((0.06, 0.3, 0.36), (-0.15 + 0.06 * i, 0, 0.18), M(RED if i % 2 == 0 else WHITE, 0.6))
    for i in range(34):
        a, r = i * 2.4, 0.15 * math.sqrt((i % 17) / 17.0)
        ico(0.045, (r * math.cos(a), 0.9 * r * math.sin(a), 0.37 + 0.045 * (i // 17) + 0.03 * (i % 3)), M(((0.98, 0.93, 0.75), (0.95, 0.82, 0.45))[i % 4 == 0], 0.7), (1.1, 1, 0.9), (40 * i, 25 * i, 0))

def cheese():
    c = M((0.95, 0.74, 0.25), 0.45)
    prism([(-0.32, 0.0), (0.3, -0.23), (0.3, 0.23)], 0.0, 0.26, c, 0.008, (90, 0, 0))                        # a wedge: wide at the rind
    box((0.03, 0.46, 0.27), (0.31, 0, 0.13), M((0.7, 0.2, 0.08), 0.4), bevel=0.008)
    for x, z, r in ((-0.05, 0.17, 0.035), (0.1, 0.09, 0.045), (0.2, 0.19, 0.03)): sph(r, (x, -0.02 - 0.19 * (x + 0.36) / 0.62 - 0.01, z), M((0.72, 0.5, 0.12), 0.6), (1, 0.35, 1))

def loaf():
    c = M((0.68, 0.38, 0.14), 0.7)
    sph(0.2, (0, 0, 0.13), c, (1.85, 0.9, 0.72))
    for i in range(4): sph(0.045, (-0.21 + 0.14 * i, -0.02, 0.125 + 0.144 * math.sqrt(1 - ((-0.21 + 0.14 * i) / 0.37) ** 2)), M((0.93, 0.78, 0.5), 0.8), (0.5, 2.2, 0.3), (0, 0, 25))

def trout():
    plate(0.42); s = M((0.78, 0.5, 0.22), 0.3, 0.3)
    sph(0.12, (0, 0, 0.09), s, (2.5, 0.85, 0.5)); prism([(0.24, 0.0), (0.38, 0.09), (0.34, 0.0), (0.38, -0.09)], 0.08, 0.1, s, 0.004, (90, 0, 0))
    sph(0.014, (-0.22, -0.045, 0.125), M(BLACK, 0.2))
    for x in (-0.08, 0.02, 0.12): rod((x, -0.09, 0.115), (x + 0.03, 0.05, 0.15), 0.006, M((0.4, 0.2, 0.08), 0.6))
    cyl(0.07, 0.02, (0.02, -0.22, 0.04), M((0.95, 0.82, 0.2), 0.4), (20, 0, 0)); cyl(0.055, 0.022, (0.02, -0.222, 0.042), M((1, 0.94, 0.55), 0.4), (20, 0, 0))

def honey():
    cyl(0.17, 0.3, (0, 0, 0.15), M((0.9, 0.5, 0.05), 0.08)); cyl(0.15, 0.03, (0, 0, 0.315), M((0.9, 0.5, 0.05), 0.08)); cyl(0.165, 0.07, (0, 0, 0.36), M(GOLD, 0.3, 0.9))
    box((0.2, 0.02, 0.15), (0, -0.168, 0.15), M(CREAM, 0.8), bevel=0.005); sph(0.035, (0, -0.182, 0.15), M((0.95, 0.7, 0.1), 0.5), (1.4, 0.3, 1)); 
    for x in (-0.012, 0.018): box((0.012, 0.008, 0.06), (x, -0.193, 0.15), M(BLACK, 0.6))
    rod((0.24, -0.1, 0.03), (0.4, 0.16, 0.05), 0.013, M(WOODL, 0.5))
    for i in range(4): cyl(0.045, 0.014, (0.24 - 0.014 * i, -0.1 - 0.023 * i, 0.045), M(WOODL, 0.5), (90, 0, 32))

def eggs():
    cyl(0.14, 0.12, (0, 0, 0.06), M((0.2, 0.4, 0.62), 0.25), r2=0.27)
    for x, y, r in ((-0.1, 0.04, 20), (0.1, 0.05, -20), (0.0, -0.09, 80)): sph(0.095, (x, y, 0.15), M((0.95, 0.88, 0.78), 0.35), (0.95, 0.95, 1.25), (35, r, 0))

def sausage():
    plate(0.36); b = M((0.85, 0.6, 0.3), 0.7)
    for y in (-0.075, 0.075): sph(0.1, (0, y, 0.1), b, (2.6, 0.75, 0.75))
    s = M((0.55, 0.18, 0.07), 0.3); rod((-0.27, 0, 0.15), (0.27, 0, 0.15), 0.055, s); sph(0.055, (-0.27, 0, 0.15), s); sph(0.055, (0.27, 0, 0.15), s)
    pts = [(-0.22 + 0.055 * i, 0.025 * (-1) ** i, 0.208) for i in range(9)]
    for a, c in zip(pts, pts[1:]): rod(a, c, 0.012, M((0.95, 0.7, 0.08), 0.4))

PURPLE = (0.13, 0.035, 0.2)

def grape_bunch(at=(0, 0, 0), n=1.0, hang=True):
    """A bunch of dark grapes: berries packed in a cone, a leaf and a woody stem at the wide end."""
    x0, y0, z0 = at
    m = M(PURPLE, 0.35); m2 = M((0.2, 0.05, 0.27), 0.4)
    rows = ((0.0, 0.15, 7), (-0.09, 0.17, 8), (-0.18, 0.14, 7), (-0.27, 0.1, 5), (-0.35, 0.055, 3), (-0.42, 0.0, 1))
    for i, (d, r, k) in enumerate(rows):
        for j in range(k):
            a = j * 2 * math.pi / k + i * 0.7
            p = (r * math.cos(a), r * 0.8 * math.sin(a), d + 0.02 * math.sin(j * 2.3))
            if not hang: p = (p[2] + 0.2, p[0], p[1] + 0.13)                 # lying on its side, the tip to the left
            sph(0.066 * n, (x0 + p[0] * n, y0 + p[1] * n, z0 + p[2] * n), (m, m2)[(i + j) % 2])
        if r > 0.1 and hang: sph(r * n, (x0, y0, z0 + d * n), m, (1, 0.8, 0.6))
    s = M((0.35, 0.22, 0.1), 0.8)
    if hang:
        rod((x0, y0, z0), (x0 + 0.03 * n, y0, z0 + 0.2 * n), 0.016 * n, s); rod((x0 - 0.1 * n, y0, z0 + 0.21 * n), (x0 + 0.14 * n, y0, z0 + 0.19 * n), 0.02 * n, s)
        for lx, ly, sc, r in ((0.15, -0.08, 0.15, (62, 0, 25)), (-0.13, -0.07, 0.12, (60, 0, -30))):
            for k in range(3): sph(sc * 0.62 * n, (x0 + (lx + (k - 1) * sc * 0.55) * n, y0 + ly * n, z0 + (0.13 + (0.05 if k == 1 else 0)) * n), M((0.2, 0.42, 0.1), 0.7), (1, 1, 0.14), r)
    else:
        rod((x0 + 0.22 * n, y0, z0 + 0.14 * n), (x0 + 0.36 * n, y0, z0 + 0.2 * n), 0.014 * n, s)

def grape_board():
    cyl(0.42, 0.04, (0, 0, 0.02), M(WOODL, 0.6)); c = M((0.95, 0.74, 0.25), 0.45)
    cyl(0.2, 0.15, (-0.17, 0.13, 0.115), c); cyl(0.203, 0.13, (-0.17, 0.13, 0.115), M((0.7, 0.2, 0.08), 0.4))        # a small waxed cheese
    cyl(0.19, 0.012, (-0.17, 0.13, 0.192), M((0.97, 0.82, 0.42), 0.5))
    grape_bunch((0.1, -0.14, 0.04), 0.72, hang=False)
    for i in range(3): cyl(0.075, 0.018, (-0.3 + 0.09 * i, -0.2 - 0.02 * i, 0.055 + 0.01 * i), M((0.82, 0.6, 0.32), 0.8), (8, 0, 0))

def jelly_bread():
    plate(0.4); crust = M((0.6, 0.33, 0.12), 0.75); crumb = M((0.95, 0.84, 0.62), 0.9)
    box((0.42, 0.4, 0.07), (-0.05, -0.04, 0.075), crust, bevel=0.03); box((0.38, 0.36, 0.072), (-0.05, -0.04, 0.078), crumb, bevel=0.025)
    sph(0.17, (-0.05, -0.04, 0.112), M((0.24, 0.03, 0.2), 0.08), (1, 0.95, 0.13))
    for x, y, r in ((-0.14, 0.04, 0.06), (0.05, -0.12, 0.07), (0.02, 0.06, 0.055)): sph(r, (x, y, 0.118), M((0.24, 0.03, 0.2), 0.08), (1, 1, 0.3))
    cyl(0.085, 0.15, (0.24, 0.2, 0.1), M((0.22, 0.03, 0.18), 0.08)); cyl(0.088, 0.035, (0.24, 0.2, 0.19), M(GOLD, 0.3, 0.9))

def carved_stone(kind, glow):
    """A smooth river stone with one old carving on its face, still glowing a little: a gift of the Standing Stones."""
    sph(0.36, (0, 0, 0.38), M((0.2, 0.19, 0.175), 0.9), (1.0, 0.34, 1.08))
    g = M(glow, 0.5)
    def y(x, z): return -0.36 * 0.34 * math.sqrt(max(0.05, 1 - (x / 0.36) ** 2 - ((z - 0.38) / 0.39) ** 2)) - 0.004
    def line(pts, r=0.015):
        q = []
        for (x0, z0), (x1, z1) in zip(pts, pts[1:]):
            n = max(1, int(math.hypot(x1 - x0, z1 - z0) / 0.006)); q += [(x0 + (x1 - x0) * i / n, z0 + (z1 - z0) * i / n) for i in range(n)]
        q.append(pts[-1])
        for a in q: sph(r, (a[0], y(*a), a[1]), g)                                  # so close together they read as one line
    def ring(r, a0=0, a1=360, cx=0, cz=0.38, n=30): return [(cx + r * math.cos(math.radians(a0 + (a1 - a0) * i / n)), cz + r * math.sin(math.radians(a0 + (a1 - a0) * i / n))) for i in range(n + 1)]
    if kind == "sun":
        line(ring(0.1)); line([(0.065 * i / 30 * math.cos(i * 0.36), 0.38 + 0.065 * i / 30 * math.sin(i * 0.36)) for i in range(31)], 0.011)
        for a in range(0, 360, 45): line([(r * math.cos(math.radians(a)), 0.38 + r * math.sin(math.radians(a))) for r in (0.14, 0.2)])
    elif kind == "star":
        p = [((0.2, 0.085)[i % 2] * math.sin(i * math.pi / 5), 0.38 + (0.2, 0.085)[i % 2] * math.cos(i * math.pi / 5)) for i in range(11)]; line(p)
    elif kind == "leaf":
        for s in (-1, 1): line([(s * 0.12 * math.sin(math.pi * t / 14), 0.22 + 0.36 * t / 14) for t in range(15)])
        line([(0, 0.15), (0, 0.5)])
        for z in (0.28, 0.35, 0.42):
            for s in (-1, 1): line([(0, z), (s * 0.065, z + 0.05)], 0.011)
    else:
        for l in ([(-0.62, 0.1), (-0.42, 0.2), (-0.2, 0.17), (0.02, 0.13), (0.22, 0.2), (0.36, 0.38), (0.46, 0.48), (0.62, 0.4), (0.68, 0.32), (0.58, 0.3), (0.48, 0.3), (0.4, 0.14), (0.34, -0.02), (0.1, -0.06), (-0.12, 0.0), (-0.3, -0.06)],
                  [(0.34, 0.0), (0.52, -0.06), (0.68, -0.2)], [(0.28, -0.04), (0.44, -0.2), (0.4, -0.34)], [(-0.36, 0.0), (-0.48, -0.18), (-0.7, -0.26)],
                  [(-0.3, -0.06), (-0.3, -0.24), (-0.5, -0.38)], [(-0.6, 0.1), (-0.78, 0.18), (-0.95, 0.1)]):
            line([(0.03 + x * 0.3, 0.37 + z * 0.33) for x, z in l], 0.013)

def vine_wreath():
    for k in range(5):
        pts = []
        for i in range(25):
            a = i * 2 * math.pi / 24; r = 0.33 + 0.035 * math.sin(3 * a + k * 1.26)
            pts.append((r * math.cos(a), 0.035 * math.cos(3 * a + k * 1.26), 0.45 + r * math.sin(a)))
        for a, b in zip(pts, pts[1:]): rod(a, b, 0.017, M(((0.33, 0.2, 0.1), (0.42, 0.27, 0.14))[k % 2], 0.85))
    for i in range(9):
        a = math.radians(205 + i * 16); x, z = 0.34 * math.cos(a), 0.45 + 0.34 * math.sin(a)
        sph(0.05, (x, -0.06, z + 0.02), M((0.35, 0.42, 0.2), 0.8), (1.5, 0.3, 0.7), (0, -math.degrees(a), 0))
        sph(0.034, (x * 1.02, -0.09, z), M(((0.75, 0.6, 0.25), (0.7, 0.3, 0.35), (0.85, 0.8, 0.65))[i % 3], 0.8))
    grape_bunch((0.0, -0.12, 0.13), 0.38)

def little_barrel():
    w = M((0.55, 0.34, 0.16), 0.55); w2 = M((0.46, 0.27, 0.12), 0.6); h = M((0.2, 0.2, 0.21), 0.35, 0.9)
    n = 12
    for i in range(n):                                                       # staves, fattest in the middle
        a = i * 2 * math.pi / n
        for x0, x1, r0, r1 in ((-0.34, -0.12, 0.2, 0.25), (-0.12, 0.12, 0.25, 0.25), (0.12, 0.34, 0.25, 0.2)):
            rod((x0, r0 * math.cos(a), 0.32 + r0 * math.sin(a)), (x1, r1 * math.cos(a), 0.32 + r1 * math.sin(a)), 0.055, (w, w2)[i % 2])
    for s in (-1, 1):
        cyl(0.2, 0.02, (s * 0.33, 0, 0.32), w, (0, 90, 0))
        tor(0.245, 0.016, (s * 0.31, 0, 0.32), h, (0, 90, 0)); tor(0.3, 0.016, (s * 0.12, 0, 0.32), h, (0, 90, 0))
        for y in (-0.2, 0.2): box((0.07, 0.1, 0.1), (s * 0.2, y, 0.05), w2, bevel=0.01)
        box((0.06, 0.52, 0.05), (s * 0.2, 0, 0.025), w2, bevel=0.01)
    cyl(0.03, 0.05, (0, 0, 0.64), w2)

def bouquet():
    cyl(0.03, 0.4, (0, 0, 0.2), M((0.92, 0.86, 0.72), 0.8), r2=0.21); tor(0.085, 0.022, (0, 0, 0.13), M((0.75, 0.2, 0.35), 0.5)); 
    for x in (-0.05, 0.05): sph(0.05, (x, -0.1, 0.13), M((0.75, 0.2, 0.35), 0.5), (1, 0.3, 0.7))
    for i in range(12):
        a, r = i * 2.4, 0.19 * math.sqrt(i / 11.0); x, y, z = r * math.cos(a), r * math.sin(a), 0.5 - 0.35 * r
        sph(0.06, (x * 1.15, y * 1.15, z - 0.05), M(LEAF, 0.7), (1, 1, 0.5))
        if i % 3 == 0:
            for k in range(8): sph(0.032, (x + 0.05 * math.cos(k * 0.785), y + 0.05 * math.sin(k * 0.785), z + 0.02), M(WHITE, 0.6), (1.2, 0.6, 0.35), (0, 0, k * 45))
            sph(0.024, (x, y, z + 0.032), M((0.95, 0.75, 0.1), 0.6), (1, 1, 0.6))
        else:
            c = ((0.8, 0.08, 0.15), (0.92, 0.45, 0.55))[i % 2]
            sph(0.062, (x, y, z), M(c, 0.6), (1, 1, 0.8))
            for k in range(3): tor(0.044 - 0.013 * k, 0.012, (x, y, z + 0.03 + 0.009 * k), M(tuple(v * 0.8 for v in c), 0.6))

def spices():
    t = M(STEEL, 0.25, 1.0); cyl(0.34, 0.1, (0, 0, 0.05), t); cyl(0.32, 0.01, (0, 0, 0.1), M((0.35, 0.36, 0.38), 0.4, 0.8)); tor(0.335, 0.012, (0, 0, 0.1), t)
    for i, c in enumerate(((0.8, 0.12, 0.05), (0.9, 0.6, 0.05), (0.35, 0.2, 0.08), (0.45, 0.5, 0.15), (0.1, 0.08, 0.07), (0.75, 0.35, 0.1), (0.85, 0.75, 0.5))):
        a = i * math.pi / 3; r = 0 if i == 6 else 0.205; x, y = r * math.cos(a), r * math.sin(a)
        cyl(0.092, 0.05, (x, y, 0.115), t); sph(0.082, (x, y, 0.137), M(c, 0.95), (1, 1, 0.45))
    rod((0.02, -0.02, 0.18), (0.3, -0.2, 0.24), 0.01, t); sph(0.035, (0.0, -0.01, 0.18), t, (1, 1, 0.5))

def perfume():
    g = M((0.72, 0.62, 0.88), 0.05, 0.1)
    box((0.3, 0.14, 0.28), (0, 0, 0.14), g, bevel=0.045); cyl(0.045, 0.05, (0, 0, 0.3), M(GOLD, 0.25, 1)); sph(0.075, (0, 0, 0.39), M((0.9, 0.86, 0.96), 0.03, 0.2), (1, 1, 1.1))
    box((0.15, 0.01, 0.1), (0, -0.072, 0.14), M(CREAM, 0.6), bevel=0.003); tor(0.055, 0.01, (0, 0, 0.285), M(GOLD, 0.25, 1))
    tor(0.03, 0.005, (0, -0.08, 0.14), M(GOLD, 0.3, 1), (90, 0, 0))

def gelato():
    cyl(0.12, 0.2, (0, 0, 0.1), M((0.95, 0.75, 0.8), 0.5), r2=0.19); tor(0.19, 0.01, (0, 0, 0.2), M(WHITE, 0.5))
    for x, y, z, c in ((-0.08, 0.03, 0.24, (0.92, 0.45, 0.5)), (0.085, 0.03, 0.24, (0.6, 0.75, 0.4)), (0.0, -0.06, 0.29, (0.97, 0.92, 0.8))): ico(0.105, (x, y, z), M(c, 0.6), sub=3)
    box((0.035, 0.012, 0.24), (0.14, 0.09, 0.36), M(WOODL, 0.7), (0, 22, 0), 0.004)

def ammonite():
    c = M((0.55, 0.42, 0.28), 0.6); d = M((0.38, 0.27, 0.17), 0.7)
    n = 64
    for i in range(n):
        t = i / n; a = t * 2.7 * 2 * math.pi; r = 0.045 * math.exp(1.75 * t) * 1.02
        sph(0.028 + 0.075 * t ** 1.5, (r * 1.2 * math.cos(a), 0, 0.3 + r * 1.2 * math.sin(a)), c if i % 3 else d, (1, 0.75, 1))

def coffee():
    c = M(CREAM, 0.3)
    cyl(0.2, 0.36, (0, 0, 0.18), c); cyl(0.175, 0.01, (0, 0, 0.358), M((0.3, 0.16, 0.07), 0.15)); tor(0.19, 0.014, (0, 0, 0.36), c); tor(0.1, 0.026, (0.22, 0, 0.19), c, (90, 0, 0))
    cyl(0.32, 0.025, (0, 0, -0.01), c); tor(0.31, 0.014, (0, 0, 0.002), c); rod((-0.28, -0.12, 0.02), (-0.02, -0.29, 0.02), 0.009, M(STEEL, 0.2, 1)); sph(0.03, (-0.28, -0.12, 0.022), M(STEEL, 0.2, 1), (1.4, 0.9, 0.35), (0, 0, -33))

THINGS = {
    # Mary
    "treat": lambda: cookies((0.55, 0.2, 0.15), (0.45, 0.28, 0.12)), "carrot": lambda: carrots(4), "sugar": sugar,
    "mertreat": lambda: cookies((0.1, 0.5, 0.55), (0.2, 0.45, 0.25)), "sweetfeed": lambda: sack((0.75, 0.25, 0.3), (0.6, 0.42, 0.2)),
    "electrolytes": lambda: bottle((0.2, 0.6, 0.9), WHITE, False), "powergrain": lambda: sack((0.2, 0.35, 0.7), (0.75, 0.6, 0.3)),
    "mash": lambda: bucket((0.55, 0.38, 0.2)), "springwater": lambda: bottle((0.6, 0.85, 0.95), (0.2, 0.5, 0.8)),
    "calmtea": lambda: mug((0.45, 0.55, 0.2)), "gallop": lambda: elixir((0.9, 0.3, 0.1)), "springstep": lambda: elixir((0.3, 0.8, 0.4)),
    "snack": bar, "apple": apple, "lemonade": lambda: glass((0.98, 0.6, 0.7)),
    "goldenoats": lambda: sack(GOLD, (0.95, 0.75, 0.2)), "tonic": lambda: elixir((0.95, 0.75, 0.15), (0.5, 0.1, 0.1)),
    # Gary
    "tack_saddle_english": lambda: saddle(LEATHER, WHITE), "tack_saddle_western": lambda: saddle(TAN, (0.6, 0.2, 0.15), True),
    "tack_bridle_english": lambda: bridle(LEATHERD), "tack_bridle_western": lambda: bridle(LEATHER),
    "tack_martingale": martingale, "tack_pads": pads, "tack_halter": lambda: bridle((0.75, 0.6, 0.35), False, True),
    "set_jump": lambda: saddle(LEATHER, (0.45, 0.05, 0.12)), "set_barrel": lambda: saddle(TAN, (0.1, 0.65, 0.65), True),
    "set_dressage": lambda: saddle(LEATHERD, WHITE), "set_race": lambda: saddle(LEATHER, (0.85, 0.15, 0.15), False, True),
    "set_champion": lambda: saddle(LEATHERD, GOLD), "brush": brush,
    # Mark
    "boards": planks, "nails": nails, "paint": lambda: paint_can(RED), "mower": mower, "pickaxe": lambda: pick(STEEL),
    "gempick": lambda: pick((0.3, 0.85, 0.95)), "hatchet": hatchet, "scuba": scuba, "practicejumps": jumps, "lights": lamp,
    "mats": mats, "waterers": waterer, "autocare": autocare, "rig": rig,
    # Frank
    "seed_carrot": lambda: packet(ORANGE, "carrot"), "seed_lettuce": lambda: packet(LEAF, "lettuce"), "can": watering_can, "rake": rake,
    "nutrients": lambda: sack((0.2, 0.55, 0.2), None, True), "fastgrow": lambda: elixir((0.5, 0.9, 0.2)), "biggrow": lambda: elixir((0.6, 0.3, 0.85)),
    # things you find and sell
    "lettuce": lettuce, "cut_grass": grass_bundle, "wood": logs, "herb": herbs, "mushroom": mushrooms, "shell": shell,
    "crystal": crystals, "stone": stones, "flower": flowers, "kelp": kelp,
    # ribbons and cups (bag)
    "ribbon_1": lambda: ribbon((0.05, 0.15, 0.7)), "ribbon_2": lambda: ribbon((0.75, 0.05, 0.05)), "ribbon_3": lambda: ribbon((0.9, 0.75, 0.08)),
    "ribbon_4": lambda: ribbon((0.88, 0.88, 0.86)), "ribbon_5": lambda: ribbon((0.9, 0.45, 0.6)), "ribbon_6": lambda: ribbon((0.1, 0.5, 0.15)),
    "practicebarrels": barrels, "dish_pancakes": pancakes, "dish_burger": burger, "dish_chili": chili, "dish_pie": pie, "dish_cocoa": cocoa,
    "haybale": haybale,
    # keepsakes (B1421)
    "keep_pendant": pendant, "keep_brooch": brooch,
    "keep_figurine": figurine, "keep_print": framed_print, "keep_chime": wind_chime, "keep_globe": snow_globe, "keep_candle": candle,
    "book_care": lambda: book((0.15, 0.35, 0.2)), "book_breeds": lambda: book((0.5, 0.1, 0.1), GOLD, 2),
    "book_atlas": lambda: book((0.1, 0.2, 0.45)), "book_city": lambda: book((0.7, 0.55, 0.2), WHITE),
    "cup": cup, "cup_grand": lambda: cup(True),
    # Westgate Mall (B1568)
    "set_trail": lambda: saddle(TAN, (0.15, 0.4, 0.2), True), "set_allround": lambda: saddle(LEATHER, (0.12, 0.2, 0.5)),
    "rug_stable": rug, "flybonnet": bonnet, "trailboots": hoof_boots,
    "toy_pony": lambda: pony_shape((0.75, 0.5, 0.3), CREAM), "toy_rocker": rocker, "toy_train": train, "toy_kite": kite,
    "phone_case": phone_case, "headphones": headset, "trail_radio": radio, "ball_soccer": soccer, "ball_basket": basketball,
    "candle_rose": rose_candle, "candle_lantern": candle_lantern, "teapot": teapot, "tea_iced": iced_tea,
    "camera": camera, "photo_album": album, "art_city": city_art, "paint_set": paint_set, "guitar": guitar, "harmonica": harmonica,
    "record": record, "sunglasses": shades, "binoculars": field_glasses, "card_birthday": birthday_card, "card_playing": cards_deck,
    "sweet_lolly": lollipop, "sweet_choc": chocolates, "dish_pizza": pizza, "dish_tacos": tacos, "dish_noodles": noodles, "dish_salad": salad,
    # the Lantern District
    "lantern_red": red_lantern, "lantern_lotus": lotus_lantern, "tea_jasmine": tea_bowl, "tea_tin": tea_tin, "dish_dumplings": dumplings,
    "book_lantern": lambda: book((0.6, 0.12, 0.1), GOLD), "print_ink": ink_print, "pot_bowl": glazed_bowl,
    "pot_pony": lambda: pony_shape((0.72, 0.4, 0.24), (0.5, 0.25, 0.14)), "bun_sweet": sweet_buns, "cake_honey": ember_cake, "candle_float": float_candles,
    # the Market Hall, Hartwell and the city's cafes and stands
    "dish_popcorn": popcorn, "food_cheese": cheese, "food_bread": loaf, "food_fish": trout, "food_honey": honey, "food_eggs": eggs, "food_sausage": sausage,
    "bouquet": bouquet, "spice_tin": spices, "perfume": perfume, "dish_gelato": gelato, "drink_coffee": coffee,
    "drink_rootbeer": lambda: glass((0.2, 0.08, 0.03)), "keep_fossil": ammonite,
    # Ridge Vineyard and its farm shop (B1685)
    "grapes": lambda: grape_bunch((0, 0, 0.5), 1.0), "drink_grape": lambda: glass((0.16, 0.02, 0.14)), "food_grapeboard": grape_board,
    # the Standing Stones' gifts, one a season (B1692)
    "keep_stone_leaf": lambda: carved_stone("leaf", (0.12, 0.8, 0.08)), "keep_stone_sun": lambda: carved_stone("sun", (1.0, 0.5, 0.02)),
    "keep_stone_horse": lambda: carved_stone("horse", (1.0, 0.22, 0.02)), "keep_stone_star": lambda: carved_stone("star", (0.12, 0.5, 1.0)),
    "food_grapejelly": jelly_bread, "keep_wreath": vine_wreath, "keep_barrel": little_barrel,
}

# ---------------------------------------------------------------- photograph
def clear():
    bpy.ops.object.select_all(action="SELECT")
    bpy.ops.object.delete()

FRONT = {"keep_stone_leaf", "keep_stone_sun", "keep_stone_horse", "keep_stone_star", "grapes", "keep_wreath", "keep_fossil", "print_ink", "lantern_red", "flybonnet", "toy_kite", "phone_case", "headphones", "art_city", "guitar", "record", "sweet_lolly", "card_birthday", "keep_print", "keep_chime", "tack_bridle_english", "tack_bridle_western", "tack_halter", "tack_martingale", "ribbon_1", "ribbon_2", "ribbon_3", "ribbon_4", "ribbon_5", "ribbon_6"}
SIDE = {"set_trail", "set_allround", "tack_saddle_english", "tack_saddle_western", "set_jump", "set_barrel", "set_dressage", "set_race", "set_champion"}

def shoot(name):
    objs = [o for o in bpy.context.scene.objects if o.type == "MESH"]
    bpy.context.view_layer.update()
    pts = [o.matrix_world @ Vector(c) for o in objs for c in o.bound_box]
    lo = Vector((min(p[i] for p in pts) for i in range(3))); hi = Vector((max(p[i] for p in pts) for i in range(3)))
    mid = (lo + hi) / 2
    d = Vector((0.12, -1.0, 0.1) if name in FRONT else (0.4, -1.0, 0.3) if name in SIDE else (0.55, -1.0, 0.5)).normalized()
    cam_data = bpy.data.cameras.new("c"); cam_data.type = "ORTHO"
    cam = bpy.data.objects.new("c", cam_data); bpy.context.scene.collection.objects.link(cam)
    cam.location = mid + d * 6
    cam.rotation_euler = (-d).to_track_quat("-Z", "Y").to_euler()
    right = Vector((1, 0, 0)); right.rotate(cam.rotation_euler); up = Vector((0, 1, 0)); up.rotate(cam.rotation_euler)
    ext = max(max(abs((p - mid).dot(right)) for p in pts), max(abs((p - mid).dot(up)) for p in pts))
    cam_data.ortho_scale = ext * 2 * 1.12
    bpy.context.scene.camera = cam
    for (loc, e, col) in [((3, -4, 6), 2.6, (1, 0.96, 0.9)), ((-5, -2, 2), 0.7, (0.8, 0.88, 1))]:
        ld = bpy.data.lights.new("l", "SUN"); ld.energy = e; ld.color = col; ld.angle = R(12)
        lo_ = bpy.data.objects.new("l", ld); bpy.context.scene.collection.objects.link(lo_)
        lo_.rotation_euler = (-(Vector(loc)).normalized()).to_track_quat("-Z", "Y").to_euler()
    bpy.context.scene.render.filepath = os.path.join(OUT, name + ".png")
    bpy.ops.render.render(write_still=True)

sc = bpy.context.scene
sc.render.engine = "CYCLES"
sc.cycles.samples = 48
sc.cycles.use_denoising = False
sc.render.resolution_x = sc.render.resolution_y = 256
sc.render.film_transparent = True
sc.render.image_settings.file_format = "PNG"
sc.render.image_settings.color_mode = "RGBA"
sc.view_settings.view_transform = "Filmic"
sc.view_settings.look = "Medium High Contrast"
w = bpy.data.worlds.new("w"); w.use_nodes = True
w.node_tree.nodes["Background"].inputs[0].default_value = (0.75, 0.8, 0.9, 1)
w.node_tree.nodes["Background"].inputs[1].default_value = 0.55
sc.world = w

done = []
for name, make in THINGS.items():
    if ONLY and name not in ONLY: continue
    clear()
    for blk in (bpy.data.lights, bpy.data.cameras):
        for x in list(blk): blk.remove(x)
    make()
    shoot(name)
    done.append(name)
print("icons:", len(done))

if SHEET:
    from PIL import Image
    names = sorted(os.listdir(OUT)); names = [n for n in names if n.endswith(".png")]
    cols = 10; rows = (len(names) + cols - 1) // cols
    sheet = Image.new("RGB", (cols * 132, rows * 132), (38, 40, 38))
    for i, n in enumerate(names):
        im = Image.open(os.path.join(OUT, n)).convert("RGBA").resize((128, 128))
        sheet.paste(im, ((i % cols) * 132 + 2, (i // cols) * 132 + 2), im)
    sheet.save(SHEET)
