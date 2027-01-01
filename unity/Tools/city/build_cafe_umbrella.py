"""A canvas market umbrella for the sidewalk cafe tables (B2130).

    python3 -I unity/Tools/city/build_cafe_umbrella.py        (Blender's bpy module; a few seconds)

Writes unity/Assets/CityLife/Art/Cafe_Umbrella.fbx (Umbrella, Umbrella_Far, standing on y = 0 round their own pole) and
Cafe_Umbrella_col.jpg: pale canvas, seams and hems, which the game tints, and the wooden pole and iron ribs.
Materials by name: Umbrella_Canvas (tinted) and Umbrella_Frame.
"""
import math
import os
import random
import bpy
import bmesh
import numpy as np
from mathutils import Vector
from PIL import Image, ImageDraw, ImageFilter

OUT = os.environ.get('UMB_OUT') or os.path.normpath(os.path.dirname(os.path.abspath(__file__)) + '/../../Assets/CityLife/Art')
bpy.ops.wm.read_factory_settings(use_empty=True)
sc = bpy.context.scene
RIBS, R, TOP, EDGE, HEM = 8, 1.04, 2.60, 2.16, 0.15
rnd = random.Random(2130)

# ------------------------------------------------------------------ the picture
S = 1024
nr = np.random.default_rng(2130)


def noise(w, h, size):
    a = nr.random((max(2, h // size + 2), max(2, w // size + 2)))
    return np.asarray(Image.fromarray((a * 255).astype(np.uint8)).resize((w, h), Image.BICUBIC)).astype(np.float32) / 255 - 0.5


def canvas(w, h, under, hem):
    y, x = np.mgrid[0:h, 0:w].astype(np.float32); u, v = x / w, y / h                            # v: 0 at the top of the umbrella, 1 at its edge
    a = np.full((h, w), 0.86 if not under else 0.72, np.float32)
    a += 0.016 * np.sin(x * 2.1) + 0.016 * np.sin(y * 2.1) + 0.05 * noise(w, h, 90) + 0.04 * noise(w, h, 24) + 0.03 * nr.standard_normal((h, w)) * 0.6
    if not hem:
        rib = np.minimum(u, 1 - u)
        a *= 1 - 0.10 * np.exp(-(rib / 0.05) ** 2) * (1 if not under else 1.6)                   # the cloth darkens where it is drawn over a rib
        a *= 1 + 0.05 * np.exp(-((rib - 0.10) / 0.05) ** 2)
        a *= 1 - 0.07 * np.clip((v - 0.72) / 0.28, 0, 1) * (1 + 1.6 * noise(w, h, 60))           # dust and rain marks toward the edge
        streak = np.repeat(noise(w, 4, 14)[:1], h, 0) * np.clip(v * 1.3, 0, 1)
        a *= 1 + 0.10 * streak
        if under:                                                                                # daylight through the cloth (B2232): brightest in the middle of each
            a *= 0.90 + 0.24 * np.clip(rib / 0.32, 0, 1) ** 0.8 * np.clip(v * 2.2, 0, 1)         # panel, dull along the ribs and where the cap lies over the top
            a *= 1 - 0.10 * np.exp(-((v - 0.30) / 0.02) ** 2)
        pull = np.sin((u - 0.5) * (9 + 26 * v) + 5 * noise(w, h, 130)) * np.exp(-(rib / 0.16) ** 2) * np.clip(1.2 - v, 0, 1)   # creases that run from the ribs into the cloth
        a *= 1 + 0.045 * pull
    else: a *= 0.97 + 0.05 * np.sin(u * math.pi * 6)                                             # the valance hangs in soft folds
    im = Image.fromarray((np.clip(a, 0, 1) * 255).astype(np.uint8)); d = ImageDraw.Draw(im)
    lines = [(0.03, 0, 0.03, 1), (0.97, 0, 0.97, 1), (0, 0.965, 1, 0.965)] if not hem else [(0, 0.84, 1, 0.84), (0, 0.06, 1, 0.06)]
    for x0, y0, x1, y1 in lines:                                                                 # a turned seam with its stitches
        horiz = y0 == y1; n = (w if horiz else h)
        d.line([(x0 * w, y0 * h), (x1 * w, y1 * h)], fill=150 if not under else 120, width=2)
        for k in range(0, n, 9):
            p = (k, y0 * h + 7) if horiz else (x0 * w + 7, k); q = (k + 5, y0 * h + 7) if horiz else (x0 * w + 7, k + 5)
            d.line([p, q], fill=176 if not under else 140, width=1)
    g = np.asarray(im).astype(np.float32) / 255
    return np.dstack([g, g * 0.985, g * (0.945 if not under else 0.93)])


pic = np.zeros((S, S, 3), np.float32)
pic[:512, :512] = canvas(512, 512, False, False); pic[:512, 512:] = canvas(512, 512, True, False)
pic[512:672] = canvas(1024, 160, False, True)
grain = np.repeat(noise(8, 160, 5)[:, :1], S, 1) * 0.5 + noise(S, 160, 7) * 0.12 + 0.3 * np.repeat(noise(4, 160, 2)[:, :1], S, 1)
pic[672:832] = np.array([0.46, 0.31, 0.19]) * (1 + 0.5 * grain)[..., None]                       # oiled ash, its grain along u
pic[832:] = np.array([0.20, 0.20, 0.205]) * (1 + 0.35 * noise(S, 192, 9))[..., None]             # painted iron
Image.fromarray((np.clip(pic, 0, 1) * 255 + 0.5).astype(np.uint8)).save(OUT + '/Cafe_Umbrella_col.jpg', quality=92, subsampling=0)
UVT = lambda box, u, v: (box[0] + (box[2] - box[0]) * u, 1 - (box[1] + (box[3] - box[1]) * v))
OVER, UNDER, VAL = (0.004, 0.004, 0.496, 0.496), (0.504, 0.004, 0.996, 0.496), (0.0, 0.506, 1.0, 0.65)
WOOD, IRON = (0.0, 0.662, 1.0, 0.806), (0.0, 0.82, 1.0, 0.99)

# ------------------------------------------------------------------ the shape
mats = [bpy.data.materials.new('Umbrella_Canvas'), bpy.data.materials.new('Umbrella_Frame')]


def cloth(a, q, full, r1=R, lift=0.0):
    """A point of the canopy: a from 0 (pole) to 1 (edge), q around in ribs."""
    k = q - math.floor(q); mid = math.sin(math.pi * k)                                           # 0 over a rib, 1 between two
    chord = math.cos(math.pi / RIBS) / math.cos(2 * math.pi / RIBS * (k - 0.5))                  # a straight edge from rib to rib
    r = r1 * a * (chord - 0.022 * mid * a)
    z = TOP - (TOP - EDGE) * (a ** 1.10) * (r1 / R) - 0.052 * mid ** 1.3 * math.sin(math.pi * min(1, a * 0.86)) - 0.006 * mid * a * a + lift
    t = 2 * math.pi * q / RIBS
    return Vector((r * math.cos(t), r * math.sin(t), z))


def build(name, full):
    bm = bmesh.new(); uv = bm.loops.layers.uv.new('UVMap')

    lit = bm.faces.layers.int.new('from_above')

    def face(pts, uvs, m=0, smooth=True, above=False):
        f = bm.faces.new([bm.verts.new(p) for p in pts]); f.material_index = m; f.smooth = smooth; f[lit] = above
        for l, t in zip(f.loops, uvs): l[uv].uv = t

    across, down = (6, 6) if full else (1, 1)
    hang = [rnd.uniform(-0.008, 0.008) + (0.016 * math.cos(math.pi * k) if full else 0) for k in range(RIBS * across)]      # the valance hangs in soft folds
    for rib in range(RIBS):
        for i in range(across):
            q0, q1 = rib + i / across, rib + (i + 1) / across; u0, u1 = i / across, (i + 1) / across
            for j in range(down):
                a0, a1 = j / down, (j + 1) / down
                P = [cloth(a0, q0, full), cloth(a1, q0, full), cloth(a1, q1, full), cloth(a0, q1, full)]
                T = [(u0, a0), (u0, a1), (u1, a1), (u1, a0)]
                if j == 0: P, T = P[:3], [((u0 + u1) / 2, 0), T[1], T[2]]
                for k in ((0, 1, 2), (0, 2, 3))[:len(P) - 2]:                                     # cut the same way on both sides, so they never cross
                    face([P[x] for x in k], [UVT(OVER, *T[x]) for x in k])
                    face([P[x] - Vector((0, 0, 0.005)) for x in reversed(k)], [UVT(UNDER, *T[x]) for x in reversed(k)], above=True)
            # the valance: hangs from the edge, a little out and in
            A, B = cloth(1, q0, full), cloth(1, q1, full); n = rib * across + i
            def low(p, k): o = Vector((p.x, p.y, 0)).normalized(); return Vector((p.x, p.y, p.z - HEM)) + o * (0.012 + hang[k % len(hang)])
            C, D = low(B, n + 1), low(A, n); U0, U1 = ((rib % 2) + u0) / 2, ((rib % 2) + u1) / 2
            V = [UVT(VAL, U0, 0), UVT(VAL, U0, 1), UVT(VAL, U1, 1), UVT(VAL, U1, 0)]
            face([A, D, C, B], V)
            inn = lambda p: p - Vector((p.x, p.y, 0)).normalized() * 0.004
            face([inn(B), inn(C), inn(D), inn(A)], V[::-1])

    def bar(p0, p1, r, sides, box, m=1, r1=None):
        p0, p1 = Vector(p0), Vector(p1); z = (p1 - p0).normalized(); x = z.cross(Vector((0.3, 0.8, 0.5))).normalized(); y = z.cross(x); r1 = r if r1 is None else r1
        ring = lambda p, rr: [p + (x * math.cos(2 * math.pi * k / sides) + y * math.sin(2 * math.pi * k / sides)) * rr for k in range(sides)]
        a, b = ring(p0, r), ring(p1, r1); L = min(1, (p1 - p0).length / 2.2)
        for k in range(sides):
            k1 = (k + 1) % sides; v0, v1 = 0.05 + 0.9 * k / sides, 0.05 + 0.9 * (k + 1) / sides
            face([a[k], a[k1], b[k1], b[k]], [UVT(box, 0, v0), UVT(box, 0, v1), UVT(box, L, v1), UVT(box, L, v0)], m)
        face(b, [UVT(box, 0.5 + 0.02 * math.cos(k), 0.5 + 0.1 * math.sin(k)) for k in range(sides)], m, False)

    if full:
        # the vent cap over the top, on its own short valance-free edge
        for rib in range(RIBS):
            P = [Vector((0, 0, TOP + 0.050)), cloth(0.30, rib, True) + Vector((0, 0, 0.040)), cloth(0.30, rib + 0.5, True) + Vector((0, 0, 0.040)), cloth(0.30, rib + 1, True) + Vector((0, 0, 0.040))]
            face([P[0], P[1], P[2]], [UVT(OVER, 0.25, 0), UVT(OVER, 0, 0.98), UVT(OVER, 0.5, 0.98)]); face([P[0], P[2], P[3]], [UVT(OVER, 0.75, 0), UVT(OVER, 0.5, 0.98), UVT(OVER, 1, 0.98)])
            e = Vector((0, 0, 0.034))
            for a, b, u0 in ((P[1], P[2], 0), (P[2], P[3], 0.5)): face([a, a - e, b - e, b], [UVT(VAL, u0 / 2, 0.8), UVT(VAL, u0 / 2, 1), UVT(VAL, u0 / 2 + 0.25, 1), UVT(VAL, u0 / 2 + 0.25, 0.8)])
        for rib in range(RIBS):
            pts = [cloth(a, rib, True) - Vector((0, 0, 0.014)) for a in (0.03, 0.5, 0.985)]
            bar(pts[0], pts[1], 0.0075, 4, WOOD); bar(pts[1], pts[2], 0.0075, 4, WOOD)
            d = Vector((math.cos(2 * math.pi * rib / RIBS), math.sin(2 * math.pi * rib / RIBS), 0))
            bar(d * 0.03 + Vector((0, 0, 1.98)), pts[1], 0.0055, 4, IRON)                        # the stretcher up to it
        bar((0, 0, 1.955), (0, 0, 2.005), 0.040, 10, IRON); bar((0, 0, TOP - 0.06), (0, 0, TOP - 0.01), 0.036, 10, IRON)     # the two hubs
        bar((0, 0, 0.0), (0, 0, TOP + 0.05), 0.019, 10, WOOD)
        bar((0, 0, TOP + 0.05), (0, 0, TOP + 0.075), 0.026, 10, WOOD); bar((0, 0, TOP + 0.075), (0, 0, TOP + 0.125), 0.020, 8, WOOD, 1, 0.005)   # the finial
        bar((0, 0, 0.754), (0, 0, 0.772), 0.034, 12, IRON)                                       # the collar in the table top
    else: bar((0, 0, 0.0), (0, 0, TOP), 0.019, 4, WOOD)
    bmesh.ops.remove_doubles(bm, verts=bm.verts, dist=1e-5)
    me = bpy.data.meshes.new(name); bm.to_mesh(me); bm.free()
    for m in mats: me.materials.append(m)
    me.set_sharp_from_angle(angle=math.radians(38))
    # B2232: the cloth is thin, so its underside is lit from above, as sun and sky light come through it: its normals are the top's.
    # Lit from below it was nearly black against the street.
    above = me.attributes['from_above'].data; N = [Vector(x.vector) for x in me.corner_normals]
    for p in me.polygons:
        if above[p.index].value:
            for l in p.loop_indices: N[l] = -N[l]
    me.normals_split_custom_set(N); me.attributes.remove(me.attributes['from_above'])
    o = bpy.data.objects.new(name, me); sc.collection.objects.link(o)
    print('RESULT', name, sum(len(p.vertices) - 2 for p in me.polygons), 'triangles', [round(v, 2) for v in o.dimensions])
    return o


objs = [build('Umbrella', True), build('Umbrella_Far', False)]
bpy.ops.object.select_all(action='DESELECT')
for o in objs: o.select_set(True)
bpy.ops.export_scene.fbx(filepath=OUT + '/Cafe_Umbrella.fbx', use_selection=True, axis_forward='-Z', axis_up='Y', bake_space_transform=True,
                         object_types={'MESH'}, mesh_smooth_type='FACE', add_leaf_bones=False, bake_anim=False)
