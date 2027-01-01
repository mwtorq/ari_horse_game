"""Sidewalk furniture for the city streets (B1986): a fire hydrant, a trash can, a mailbox, a newspaper box, a parking meter,
a park bench and a concrete planter with a shrub (B2039), a bike rack, a bistro table and chair (B2041, B2076) and a cafe's chalk menu board (B2085).

    python3 -I unity/Tools/city/build_street_props.py [texture size] [samples]        (Blender's bpy module; under a minute)

Writes unity/Assets/CityLife/Art/Street_Props.fbx (objects Prop_Hydrant, Prop_Bin, Prop_Mailbox, Prop_News, Prop_Meter, Prop_Bench, Prop_Planter, Prop_Rack, Prop_Table, Prop_Chair, Prop_Board, each
standing on y = 0 at its own middle, its front toward -z) and Street_Props_col.jpg (color with soft shade baked in).
"""
import math
import os
import sys
import bpy
import bmesh
import numpy as np
from mathutils import Matrix, Vector
from PIL import Image

OUT = os.path.normpath(os.path.dirname(os.path.abspath(__file__)) + '/../../Assets/CityLife/Art')
SIZE = int(sys.argv[1]) if len(sys.argv) > 1 else 1024
SAMPLES = int(sys.argv[2]) if len(sys.argv) > 2 else 64
bpy.ops.wm.read_factory_settings(use_empty=True)
sc = bpy.context.scene
U = lambda x, y, z: Vector((-x, -z, y))                                 # Unity's axes to Blender's
made = []
SPOT = {'Hydrant': 0.0, 'Bin': 3.0, 'Mailbox': 6.0, 'News': 9.0, 'Meter': 12.0, 'Bench': 16.0, 'Planter': 20.0, 'Rack': 24.0, 'Table': 28.0, 'Chair': 31.0, 'Board': 34.0}   # where each is made, along x
at = 0.0


def mat(name, color, rough=0.5):
    m = bpy.data.materials.new(name); m.use_nodes = True
    b = m.node_tree.nodes['Principled BSDF']
    b.inputs['Base Color'].default_value = (*color, 1); b.inputs['Roughness'].default_value = rough
    return m


M = {k: mat(k, c, r) for k, (c, r) in {
    'red': ((0.5, 0.045, 0.03), 0.45), 'cap': ((0.62, 0.6, 0.55), 0.4), 'green': ((0.035, 0.11, 0.065), 0.5), 'dark': ((0.02, 0.02, 0.022), 0.6),
    'blue': ((0.03, 0.08, 0.26), 0.4), 'white': ((0.8, 0.8, 0.78), 0.5), 'steel': ((0.36, 0.37, 0.38), 0.4), 'yellow': ((0.72, 0.5, 0.04), 0.45),
    'paper': ((0.7, 0.68, 0.62), 0.8), 'glass': ((0.05, 0.06, 0.07), 0.1),
    'wood': ((0.2, 0.11, 0.055), 0.7), 'iron': ((0.025, 0.028, 0.026), 0.55), 'concrete': ((0.19, 0.18, 0.165), 0.95),
    'marble': ((0.62, 0.61, 0.57), 0.35), 'bistro': ((0.03, 0.12, 0.075), 0.45), 'wood2': ((0.36, 0.2, 0.09), 0.6),
    'pot': ((0.42, 0.16, 0.08), 0.8), 'china': ((0.82, 0.81, 0.78), 0.25), 'coffee': ((0.09, 0.045, 0.02), 0.3),
    'slate': ((0.035, 0.04, 0.04), 0.85), 'chalk': ((0.8, 0.8, 0.76), 0.9), 'chalk2': ((0.85, 0.62, 0.25), 0.9), 'boardwood': ((0.3, 0.17, 0.08), 0.65),
    'soil': ((0.05, 0.035, 0.025), 1.0), 'leaf': ((0.03, 0.075, 0.025), 0.7), 'leaf2': ((0.05, 0.1, 0.03), 0.7)}.items()}


def add(bm, m):
    bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
    me = bpy.data.meshes.new('p'); bm.to_mesh(me); bm.free(); me.materials.append(M[m])
    o = bpy.data.objects.new('p', me); sc.collection.objects.link(o); made.append(o)
    for p in me.polygons: p.use_smooth = True
    me.set_sharp_from_angle(angle=math.radians(40))
    return o


def box(m, c, s, bevel=0.0, seg=2):
    bm = bmesh.new(); bmesh.ops.create_cube(bm, size=1)
    bmesh.ops.transform(bm, matrix=Matrix.Diagonal((s[0], s[2], s[1], 1)), verts=bm.verts)
    if bevel: bmesh.ops.bevel(bm, geom=bm.edges[:], offset=min(bevel, min(s) * 0.49), segments=seg, affect='EDGES', profile=0.5)
    bmesh.ops.translate(bm, vec=U(c[0] + at, c[1], c[2]), verts=bm.verts)
    return add(bm, m)


def turned(m, prof, c=(0, 0, 0), axis='y', sides=20):
    """A shape turned from (along, radius) points around the y axis (or lying along x or z) through c."""
    bm = bmesh.new(); rings = []
    for h, r in prof:
        ring = []
        for k in range(sides if r > 1e-6 else 1):
            q = 2 * math.pi * k / sides
            a, b = r * math.cos(q), r * math.sin(q)
            p = (a, h, b) if axis == 'y' else (h, a, b) if axis == 'x' else (a, b, h)
            ring.append(bm.verts.new(U(c[0] + at + p[0], c[1] + p[1], c[2] + p[2])))
        rings.append(ring)
    for A, B in zip(rings, rings[1:]):
        for k in range(sides):
            vs = []
            for v in (A[k % len(A)], A[(k + 1) % len(A)], B[(k + 1) % len(B)], B[k % len(B)]):
                if v not in vs: vs.append(v)
            if len(vs) >= 3: bm.faces.new(vs)
    return add(bm, m)


# Fire hydrant: a flanged barrel with a domed bonnet, two hose caps and a pumper cap toward the street.
at = SPOT['Hydrant']
turned('red', [(0, 0), (0, 0.15), (0.03, 0.15), (0.035, 0.105), (0.12, 0.1), (0.42, 0.095), (0.43, 0.125), (0.46, 0.125), (0.47, 0.1), (0.56, 0.095), (0.62, 0.07), (0.65, 0.03), (0.66, 0)])
turned('cap', [(0.65, 0.03), (0.7, 0.03), (0.7, 0)], sides=5)
for sd in (-1, 1):
    turned('red', [(0, 0.05), (sd * 0.14, 0.05), (sd * 0.145, 0.06), (sd * 0.175, 0.06), (sd * 0.18, 0)], (0, 0.36, 0), 'x', 12)
    turned('cap', [(sd * 0.175, 0.025), (sd * 0.2, 0.025), (sd * 0.2, 0)], (0, 0.36, 0), 'x', 5)
turned('red', [(0, 0.065), (0.15, 0.065), (0.155, 0.078), (0.19, 0.078), (0.195, 0)], (0, 0.3, 0), 'z', 14)
turned('cap', [(0.19, 0.03), (0.215, 0.03), (0.215, 0)], (0, 0.3, 0), 'z', 5)
for k in range(6):
    q = math.pi * k / 3
    box('cap', (0.135 * math.cos(q), 0.04, 0.135 * math.sin(q)), (0.022, 0.025, 0.022), 0.004)

# Trash can: vertical steel slats between hoops, a flared rim, a dark liner inside.
at = SPOT['Bin']
turned('dark', [(0, 0), (0, 0.24), (0.84, 0.25), (0.84, 0.23), (0.05, 0.22), (0.05, 0)], sides=20)
for k in range(28):
    q = 2 * math.pi * k / 28
    o = box('green', (0.265 * math.cos(q), 0.47, 0.265 * math.sin(q)), (0.035, 0.84, 0.012), 0.004)
    o.rotation_euler = (0, 0, 0)
    for v in o.data.vertices:
        p = v.co - U(at + 0.265 * math.cos(q), 0.47, 0.265 * math.sin(q))
        v.co = U(at + 0.265 * math.cos(q), 0.47, 0.265 * math.sin(q)) + Matrix.Rotation(q + math.pi / 2, 3, 'Z') @ p
for y, r in ((0.08, 0.275), (0.5, 0.275), (0.87, 0.285)):
    turned('green', [(y - 0.02, r - 0.012), (y - 0.02, r + 0.008), (y + 0.02, r + 0.008), (y + 0.02, r - 0.012)], sides=28)
turned('green', [(0.89, 0.29), (0.93, 0.33), (0.94, 0.33), (0.94, 0.31), (0.9, 0.275)], sides=28)
for k in range(3):
    q = 2 * math.pi * k / 3
    box('dark', (0.2 * math.cos(q), 0.03, 0.2 * math.sin(q)), (0.06, 0.06, 0.06), 0.01)

# Mailbox: a round-topped steel box on four legs, with a pull-down door and a label.
at = SPOT['Mailbox']
box('blue', (0, 0.72, 0), (0.52, 0.86, 0.5), 0.02)
o = turned('blue', [(-0.26, 0), (-0.26, 0.25), (0.26, 0.25), (0.26, 0)], (0, 1.1, 0), 'x', 24)
box('blue', (0, 1.19, -0.2), (0.44, 0.2, 0.14), 0.02)
box('steel', (0, 1.25, -0.275), (0.2, 0.025, 0.03), 0.008)
box('white', (0, 0.86, -0.252), (0.34, 0.2, 0.006))
box('blue', (0, 0.86, -0.256), (0.26, 0.03, 0.004))
for sx in (-1, 1):
    for sz in (-1, 1):
        box('blue', (sx * 0.22, 0.15, sz * 0.21), (0.05, 0.3, 0.05), 0.008)
        box('dark', (sx * 0.22, 0.01, sz * 0.21), (0.08, 0.02, 0.08), 0.004)

# Newspaper box: a painted cabinet on a post base, a window with the paper behind it, a coin head.
at = SPOT['News']
box('yellow', (0, 0.78, 0), (0.44, 0.74, 0.4), 0.025)
box('dark', (0, 0.9, -0.201), (0.36, 0.4, 0.008))
box('glass', (0, 0.9, -0.206), (0.33, 0.37, 0.004))
box('paper', (0, 0.87, -0.2035), (0.26, 0.28, 0.003))
box('dark', (0, 0.93, -0.2045), (0.22, 0.03, 0.002))
box('steel', (0, 1.02, -0.225), (0.16, 0.02, 0.03), 0.006)
box('yellow', (0, 1.21, 0.04), (0.3, 0.14, 0.2), 0.02)
box('steel', (0.08, 1.21, -0.065), (0.07, 0.08, 0.012), 0.004)
box('dark', (0, 0.3, 0), (0.1, 0.24, 0.1), 0.01)
box('dark', (0, 0.1, 0), (0.42, 0.04, 0.38), 0.012)
box('dark', (0, 0.4, 0), (0.3, 0.04, 0.28), 0.01)

# Parking meter: a steel post with a domed head and a small window.
at = SPOT['Meter']
turned('steel', [(0, 0), (0, 0.06), (0.02, 0.06), (0.025, 0.03), (1.08, 0.03), (1.09, 0.045), (1.12, 0.045)], sides=12)
box('dark', (0, 1.2, 0), (0.15, 0.2, 0.1), 0.02)
turned('dark', [(-0.05, 0), (-0.05, 0.075), (0.05, 0.075), (0.05, 0)], (0, 1.3, 0), 'z', 20)
turned('glass', [(-0.053, 0), (-0.053, 0.055), (0.053, 0.055), (0.053, 0)], (0, 1.31, 0), 'z', 16)
box('steel', (0.03, 1.17, -0.052), (0.035, 0.05, 0.008), 0.003)

# Park bench: cast-iron ends, a seat of five wood slats, a back of four slats leaning back; front toward -z.
at = SPOT['Bench']
def lean(o, k=0.16, y0=0.46):
    for v in o.data.vertices:
        if v.co.z > y0: v.co.y -= (v.co.z - y0) * k                       # Blender -y is Unity +z: lean toward the back
for k in range(5):
    box('wood', (0, 0.445, -0.2 + k * 0.095), (1.7, 0.03, 0.08), 0.008)
for k in range(4):
    lean(box('wood', (0, 0.56 + k * 0.1, 0.24), (1.7, 0.08, 0.025), 0.008))
for sx in (-0.78, 0.0, 0.78):
    box('iron', (sx, 0.415, 0.02), (0.05, 0.03, 0.52), 0.006)              # the rail under the slats
for sx in (-0.8, 0.8):
    box('iron', (sx, 0.21, -0.2), (0.05, 0.42, 0.05), 0.008)               # front leg
    box('iron', (sx, 0.21, 0.24), (0.05, 0.42, 0.05), 0.008)               # back leg
    lean(box('iron', (sx, 0.66, 0.265), (0.05, 0.5, 0.045), 0.008))       # back post
    box('iron', (sx, 0.64, -0.02), (0.055, 0.035, 0.5), 0.01)              # armrest
    box('iron', (sx, 0.53, -0.22), (0.04, 0.2, 0.04), 0.006)               # its support
    box('iron', (sx, 0.01, 0.02), (0.1, 0.02, 0.58), 0.005)                # foot

# Planter: a cast-concrete tub with a chamfered lip, dark soil and a rounded clipped shrub.
at = SPOT['Planter']
box('concrete', (0, 0.25, 0), (0.95, 0.5, 0.95), 0.04)
box('concrete', (0, 0.49, 0), (1.02, 0.06, 1.02), 0.02)
box('soil', (0, 0.5, 0), (0.86, 0.03, 0.86))
import random
rnd = random.Random(2038)
bm = bmesh.new(); bmesh.ops.create_icosphere(bm, subdivisions=2, radius=0.36)
bmesh.ops.scale(bm, vec=(1, 1, 0.8), verts=bm.verts); bmesh.ops.translate(bm, vec=U(at, 0.74, 0), verts=bm.verts)
add(bm, 'leaf')                                                          # the dark inside, so no gaps show through
CORE = (0.36, 0.36 * 0.8)                                               # the core's radius across and up
for k in range(120):                                                     # then small leafy tufts all over it
    q = rnd.uniform(0, 2 * math.pi); e = math.asin(rnd.uniform(-0.25, 1.0))
    dx, dy, dz = math.cos(e) * math.cos(q), math.sin(e), math.cos(e) * math.sin(q)
    r = 0.37 + rnd.uniform(-0.02, 0.04)
    # every third tuft keeps the finer ball (they break the outline); the rest are plain 20-face lumps
    bm = bmesh.new(); bmesh.ops.create_icosphere(bm, subdivisions=2 if k % 3 == 0 else 1, radius=rnd.uniform(0.07, 0.11))
    for v in bm.verts:
        v.co *= 1 + 0.5 * (rnd.random() - 0.5)
    bmesh.ops.translate(bm, vec=U(at + dx * r, max(0.56, 0.74 + dy * r * 0.8), dz * r), verts=bm.verts)
    # The half of each tuft that lies inside the core is never seen: leave it out (B2081: the planter was 10,594
    # faces, most of them buried).
    mid = U(at, 0.74, 0)
    def buried(f):
        c = f.calc_center_median() - mid
        return (c.x / CORE[0]) ** 2 + (c.y / CORE[0]) ** 2 + (c.z / CORE[1]) ** 2 < 0.94
    bmesh.ops.delete(bm, geom=[f for f in bm.faces if buried(f)], context='FACES')
    add(bm, 'leaf2' if rnd.random() < 0.45 else 'leaf')

# Bike rack: three bent steel hoops (an upside-down U) set in the paving, along x.
at = SPOT['Rack']
for hx in (-0.8, 0.0, 0.8):
    pts = [(-0.3, 0.0), (-0.3, 0.62)] + [(-0.3 * math.cos(math.pi * k / 8), 0.62 + 0.2 * math.sin(math.pi * k / 8)) for k in range(1, 8)] + [(0.3, 0.62), (0.3, 0.0)]
    for (x0, y0), (x1, y1) in zip(pts, pts[1:]):
        ln = math.hypot(x1 - x0, y1 - y0)
        o = turned('steel', [(0, 0.024), (ln, 0.024)], (0, 0, 0), 'y', 10)
        q = math.atan2(x1 - x0, y1 - y0)
        for v in o.data.vertices:
            p0 = v.co - U(at, 0, 0)
            p0 = Matrix.Rotation(q, 3, 'Y') @ p0 if False else p0
            ux, uy = -p0.x, p0.z                                           # Unity x and y of this corner
            rx, ry = ux * math.cos(q) + uy * math.sin(q), -ux * math.sin(q) + uy * math.cos(q)
            v.co = U(at + hx + x0 + rx, y0 + ry, 0) + Vector((0, p0.y, 0))
    box('dark', (hx - 0.3, 0.005, 0), (0.1, 0.01, 0.1), 0.003)
    box('dark', (hx + 0.3, 0.005, 0), (0.1, 0.01, 0.1), 0.003)

# Bistro table (B2041, reworked B2076): a pale stone top in a painted iron band, on a pedestal with a round cast foot;
# a steel napkin holder and a small potted plant stand on it.
at = SPOT['Table']
turned('marble', [(0.722, 0), (0.722, 0.315), (0.746, 0.33), (0.75, 0.322), (0.75, 0)], sides=28)
turned('bistro', [(0.712, 0.31), (0.712, 0.338), (0.738, 0.338), (0.738, 0.33)], sides=28)                    # the band round the top
turned('bistro', [(0.0, 0.0), (0.0, 0.2), (0.012, 0.2), (0.03, 0.17), (0.045, 0.06), (0.07, 0.034), (0.66, 0.026),
                  (0.69, 0.05), (0.712, 0.11), (0.722, 0.11)], sides=16)                                      # foot, pedestal, collar
box('steel', (0.1, 0.795, -0.06), (0.11, 0.09, 0.035), 0.004)                                                 # napkin holder
box('paper', (0.1, 0.805, -0.06), (0.1, 0.1, 0.018))
turned('pot', [(0.75, 0), (0.75, 0.03), (0.82, 0.042), (0.82, 0.034), (0.815, 0)], (-0.09, 0, 0.05), sides=16)
# a little herb in it: fleshy pointed leaves in three whorls, each a closed shape (B2130; it was three faceted balls)
for ring, (n, tilt, L, y0) in enumerate(((9, 0.32, 0.066, 0.818), (8, 0.72, 0.062, 0.826), (6, 1.14, 0.056, 0.834))):
    for lm in ('leaf', 'leaf2'):
        bm = bmesh.new()
        for k in range(n):
            if (k + ring) % 2 == (lm == 'leaf'): continue
            q = 2 * math.pi * (k + 0.37 * ring) / n + 0.25 * math.sin(k * 5.1 + ring); ti = tilt + 0.14 * math.sin(k * 2.7 + ring * 1.9); LL = L * (1 + 0.16 * math.sin(k * 3.3 + ring))
            ax = Vector((math.cos(ti) * math.cos(q), math.sin(ti), math.cos(ti) * math.sin(q))); sd = Vector((-math.sin(q), 0, math.cos(q))); nm = ax.cross(sd)
            if nm.y < 0: nm = -nm
            b = Vector((-0.09 + 0.006 * math.cos(q), y0, 0.05 + 0.006 * math.sin(q))); rows = []
            for u, w, up in ((0.0, 0.004, 0.0), (0.35, 0.0125, 0.002), (0.68, 0.0115, 0.0), (0.9, 0.005, -0.004)):        # bends out a little toward its tip
                m0 = b + ax * (LL * u) + nm * up
                rows.append([bm.verts.new(U(at + pt.x, pt.y, pt.z)) for pt in (m0 - sd * w, m0 - nm * w * 0.34, m0 + sd * w, m0 + nm * w * 0.16)])
            e = b + ax * LL - nm * 0.006; tip = bm.verts.new(U(at + e.x, e.y, e.z))
            for A, B in zip(rows, rows[1:]):
                for c in range(4): bm.faces.new((A[c], A[(c + 1) % 4], B[(c + 1) % 4], B[c]))
            for c in range(4): bm.faces.new((rows[-1][c], rows[-1][(c + 1) % 4], tip))
            bm.faces.new(rows[0])
        add(bm, lm)
turned('soil', [(0.812, 0), (0.813, 0.034)], (-0.09, 0, 0.05), sides=16)

# two cups on their saucers, one before each chair (B2085)
for (cx, cz) in ((0.2, 0.06), (-0.2, -0.05)):
    turned('china', [(0.75, 0), (0.75, 0.062), (0.757, 0.07), (0.76, 0.066), (0.758, 0)], (cx, 0, cz), sides=20)       # saucer
    turned('china', [(0.757, 0.024), (0.758, 0.03), (0.81, 0.04), (0.81, 0.034), (0.766, 0.026)], (cx, 0, cz), sides=20)
    turned('coffee', [(0.8, 0), (0.8, 0.035)], (cx, 0, cz), sides=20)
    box('china', (cx + (0.05 if cx > 0 else -0.05), 0.785, cz), (0.022, 0.03, 0.008), 0.003)                            # the handle

# Menu board (B2085): an A-frame of two wooden-framed slates, chalk lines and a drawn cup on each face.
at = SPOT['Board']
for sz in (-1, 1):
    parts = []
    parts.append(box('boardwood', (0, 0.5, 0), (0.56, 1.0, 0.03), 0.006))
    parts.append(box('slate', (0, 0.52, -0.016 * 1), (0.47, 0.84, 0.004)))
    parts.append(box('chalk2', (0, 0.86, -0.019), (0.3, 0.05, 0.002)))                                                 # the heading
    for k, (w, dx) in enumerate(((0.34, -0.02), (0.26, -0.06), (0.3, -0.04), (0.2, -0.09), (0.28, -0.05))):
        parts.append(box('chalk', (dx, 0.75 - k * 0.075, -0.019), (w, 0.016, 0.002)))
        parts.append(box('chalk', (0.19, 0.75 - k * 0.075, -0.019), (0.05, 0.016, 0.002)))                              # the prices
    # a chalk cup: sides, base, handle, and two wisps of steam
    for (dx, dy, w, h) in ((-0.06, 0.26, 0.012, 0.1), (0.06, 0.26, 0.012, 0.1), (0, 0.215, 0.13, 0.012), (0.085, 0.27, 0.04, 0.012),
                           (0.1, 0.25, 0.012, 0.05), (0.085, 0.23, 0.04, 0.012), (-0.02, 0.35, 0.01, 0.045), (0.025, 0.36, 0.01, 0.045)):
        parts.append(box('chalk', (dx, dy, -0.019), (w, h, 0.002)))
    for o in parts:                                                       # lean this leaf back and stand it off the middle
        for v in o.data.vertices:
            p0 = v.co - U(at, 0, 0)
            x, y, z = -p0.x, p0.z, -p0.y                                  # back to Unity's axes
            z = z + y * 0.19 - 0.19                                       # top at the middle, foot 19 cm out in front
            if sz > 0: x, z = -x, -z                                      # the other leaf, turned round
            v.co = U(at + x, y, z)
box('boardwood', (0, 0.99, 0), (0.5, 0.025, 0.06), 0.004)                  # the hinge rail on top

# Bistro chair (reworked B2076): a round wooden seat on four splayed painted legs, and a real back: two uprights to
# 84 cm with a curved wooden top rail and a thin iron rail under it.
at = SPOT['Chair']
turned('wood2', [(0.43, 0), (0.43, 0.2), (0.438, 0.212), (0.46, 0.212), (0.46, 0)], sides=24)
turned('bistro', [(0.405, 0.185), (0.405, 0.205), (0.43, 0.205), (0.43, 0.185)], sides=24)                    # the seat's iron ring
for sx in (-1, 1):
    for sz in (-1, 1):
        o = box('bistro', (sx * 0.15, 0.215, sz * 0.15), (0.025, 0.43, 0.025), 0.005)
        for v in o.data.vertices:
            k = (0.43 - v.co.z) / 0.43; v.co.x -= sx * 0.03 * k * -1; v.co.y -= sz * 0.03 * k * -1
BACK_R = 0.2
for k in range(9):                                                               # the curved top rail, wood
    q = math.pi * (0.2 + 0.6 * k / 8)
    o = box('wood2', (BACK_R * math.cos(q), 0.8, BACK_R * math.sin(q)), (0.056, 0.085, 0.022))
    for v in o.data.vertices:
        p0 = v.co - U(at + BACK_R * math.cos(q), 0.8, BACK_R * math.sin(q))
        v.co = U(at + BACK_R * math.cos(q), 0.8, BACK_R * math.sin(q)) + Matrix.Rotation(q - math.pi / 2, 3, 'Z') @ p0
for k in range(9):                                                               # the thin rail under it, iron
    q = math.pi * (0.2 + 0.6 * k / 8)
    o = box('bistro', (BACK_R * math.cos(q), 0.63, BACK_R * math.sin(q)), (0.054, 0.02, 0.014))
    for v in o.data.vertices:
        p0 = v.co - U(at + BACK_R * math.cos(q), 0.63, BACK_R * math.sin(q))
        v.co = U(at + BACK_R * math.cos(q), 0.63, BACK_R * math.sin(q)) + Matrix.Rotation(q - math.pi / 2, 3, 'Z') @ p0
for q in (math.pi * 0.2, math.pi * 0.8):
    box('bistro', (BACK_R * math.cos(q), 0.635, BACK_R * math.sin(q)), (0.022, 0.41, 0.022), 0.004)          # the uprights

# ------------------------------------------------------------------ one mesh, the bake, then one object each
bpy.context.view_layer.update()
bpy.ops.object.select_all(action='DESELECT')
for o in made: o.select_set(True)
bpy.context.view_layer.objects.active = made[0]
bpy.ops.object.join()
kit = made[0]
bpy.ops.object.mode_set(mode='EDIT'); bpy.ops.mesh.select_all(action='SELECT')
bpy.ops.uv.smart_project(angle_limit=math.radians(60), island_margin=3.0 / SIZE, area_weight=0.0, correct_aspect=True)
bpy.ops.object.mode_set(mode='OBJECT')
g = bpy.data.meshes.new('g'); gb = bmesh.new()
gb.faces.new([gb.verts.new(p) for p in ((-40, -40, 0), (40, -40, 0), (40, 40, 0), (-40, 40, 0))]); gb.to_mesh(g); gb.free()
g.materials.append(mat('walk', (0.3, 0.3, 0.3), 0.9))
ground = bpy.data.objects.new('g', g); sc.collection.objects.link(ground)
w = bpy.data.worlds.new('sky'); sc.world = w; w.use_nodes = True
w.node_tree.nodes['Background'].inputs[0].default_value = (0.9, 0.95, 1.0, 1)
sc.render.engine = 'CYCLES'; sc.cycles.use_denoising = False; sc.cycles.max_bounces = 4
bpy.ops.object.select_all(action='DESELECT'); kit.select_set(True); bpy.context.view_layer.objects.active = kit
nodes = [m.node_tree.nodes.new('ShaderNodeTexImage') for m in kit.data.materials]


def bake(size, samples, what):
    im = bpy.data.images.new('bake', size, size, float_buffer=True)
    for m, n in zip(kit.data.materials, nodes): n.image = im; m.node_tree.nodes.active = n
    sc.cycles.samples = samples; sc.render.bake.margin = 0
    bpy.ops.object.bake(type='DIFFUSE', pass_filter=what)
    a = np.empty(size * size * 4, np.float32); im.pixels.foreach_get(a)
    return a.reshape(size, size, 4)[::-1].copy()


def spread(a, on, times):
    a = a * on[..., None]; on = on.astype(np.float32)
    for _ in range(times):
        A, O = np.zeros_like(a), np.zeros_like(on)
        for dy in (-1, 0, 1):
            for dx in (-1, 0, 1):
                A += np.roll(a * on[..., None], (dy, dx), (0, 1)); O += np.roll(on, (dy, dx), (0, 1))
        a = np.where((on > 0)[..., None], a, A / np.maximum(O, 1e-6)[..., None]); on = ((on > 0) | (O > 0)).astype(np.float32)
    return a


lum = bake(SIZE, SAMPLES, {'DIRECT', 'INDIRECT'})
on = lum[..., 3] > 0.5
light = spread(lum[..., :3], on, 6).mean(-1)
light = np.clip(light / max(np.percentile(light[on], 85), 1e-6), 0, 1.1)
col = bake(SIZE, 4, {'COLOR'})
a = spread(col[..., :3], col[..., 3] > 0.5, 6) * (0.42 + 0.58 * light)[..., None]
a = np.where(a < 0.0031308, a * 12.92, 1.055 * np.clip(a, 1e-6, None) ** (1 / 2.4) - 0.055)
Image.fromarray((np.clip(a, 0, 1) * 255 + 0.5).astype(np.uint8)).save(OUT + '/Street_Props_col.jpg', quality=92, subsampling=0)

one = bpy.data.materials.new('Street_Props')
objs = []
for name, x in SPOT.items():
    bm = bmesh.new(); bm.from_mesh(kit.data)
    mid = U(x, 0, 0)
    bmesh.ops.delete(bm, geom=[f for f in bm.faces if abs(f.calc_center_median().x - mid.x) > 1.4], context='FACES')
    bmesh.ops.translate(bm, vec=-mid, verts=bm.verts)
    me = bpy.data.meshes.new('Prop_' + name); bm.to_mesh(me); bm.free(); me.materials.append(one)
    for p in me.polygons: p.material_index = 0; p.use_smooth = True
    me.set_sharp_from_angle(angle=math.radians(40))
    o = bpy.data.objects.new('Prop_' + name, me); sc.collection.objects.link(o); objs.append(o)
    print('RESULT', o.name, len(me.polygons), 'faces', [round(v, 2) for v in o.dimensions])
bpy.data.objects.remove(kit); bpy.data.objects.remove(ground)
bpy.ops.object.select_all(action='DESELECT')
for o in objs: o.select_set(True)
os.makedirs('/tmp/sp', exist_ok=True)
bpy.ops.wm.save_as_mainfile(filepath='/tmp/sp/props.blend')
bpy.ops.export_scene.fbx(filepath=OUT + '/Street_Props.fbx', use_selection=True, axis_forward='-Z', axis_up='Y', bake_space_transform=True,
                         object_types={'MESH'}, mesh_smooth_type='FACE', add_leaf_bones=False, bake_anim=False)
