"""The kick scooters and bicycle helmets of two children on the city's sidewalks (B2530): CityScooter poses the child on it.

    python -I unity/Tools/city/build_kick_scooter.py [folder]              (Python with Blender's bpy module; a few seconds)

Writes unity/Assets/CityLife/Art/Kick_Scooter.fbx and Kick_Scooter_col.png: Scooter_0 (teal) and Scooter_1 (raspberry), on y = 0, its middle at
the origin, +z the way it rolls; and Helmet_Male and Helmet_Female, each where that child's head is as the body stands in its model
(Male_Child_01 and _02 share one skeleton, and so do the two girls).
"""
import math
import os
import sys
import bpy
import numpy as np
from mathutils import Vector
from PIL import Image, ImageDraw, ImageFilter

HERE = os.path.dirname(os.path.abspath(__file__))
UNITY = HERE + '/../..'
OUT = sys.argv[1] if len(sys.argv) > 1 else UNITY + '/Assets/CityLife/Art'
sys.path.insert(0, HERE)
# as CityScooter.cs has them
DECK, FRONT, REAR, WHEEL, GRIP_X, GRIP_Y, GRIP_Z = 0.095, 0.335, -0.30, 0.062, 0.165, 0.86, 0.235
S = 512
U = lambda x, y, z: Vector((-x, -z, y))                          # Unity's point in Blender

# ---------------------------------------------------------------- the picture: plain colors above, the helmets' shells below
rng = np.random.default_rng(2530)
im = Image.new('RGB', (S, S), (128, 128, 128)); d = ImageDraw.Draw(im)
COLORS = {'teal': (30, 138, 140), 'rasp': (186, 42, 92), 'metal': (168, 171, 174), 'black': (26, 26, 27), 'wheel': (226, 226, 220), 'foam': (38, 38, 40), 'strap': (30, 30, 32), 'tape': (46, 46, 47)}
CELL = {}
for k, (n, c) in enumerate(COLORS.items()): x, y = (k % 8) * 64, (k // 8) * 64; d.rectangle((x, y, x + 63, y + 63), fill=c); CELL[n] = (x + 6, y + 6, 52)
for n in range(2):                                               # around the head left to right (the front in the middle), the rim at the bottom
    y0 = 128 + n * 192; base, trim = ((38, 92, 168), (238, 238, 232)) if n == 0 else ((150, 58, 150), (250, 214, 226))
    d.rectangle((0, y0, S, y0 + 191), fill=base)
    d.rectangle((0, y0 + 158, S, y0 + 170), fill=trim)
    for k in range(-4, 5):
        x = S / 2 + k * 52; lean = k * 7
        for a, b in ((28, 76), (90, 142)): d.polygon([(x - 8 + lean * 0.5, y0 + b), (x + 8 + lean * 0.5, y0 + b), (x + 5 - lean * 0.3, y0 + a), (x - 5 - lean * 0.3, y0 + a)], fill=(20, 20, 22))
    if n == 1:
        for x in range(20, S, 40): d.ellipse((x - 4, y0 + 80, x + 4, y0 + 88), fill=trim)
a = np.asarray(im.filter(ImageFilter.GaussianBlur(0.6)), float) * (0.93 + 0.12 * rng.random((S, S, 1)) * 0.5 + 0.04 * np.asarray(Image.fromarray((rng.random((40, 40)) * 255).astype('uint8')).resize((S, S), Image.BICUBIC), float)[..., None] / 255)
Image.fromarray(np.clip(a, 0, 255).astype('uint8')).save(OUT + '/Kick_Scooter_col.png')


class Part:
    def __init__(s): s.v, s.f, s.uv, s.n = [], [], [], []

    def face(s, pts, uv, normals): a = len(s.v); s.v += pts; s.f.append(list(range(a, a + len(pts)))); s.uv += [(x / S, 1 - y / S) for x, y in uv]; s.n += normals

    def tube(s, path, r, cell, n=10, caps=True):
        """A round bar along points, r one number or one for each point."""
        x0, y0, m = CELL[cell]; path = [Vector(p) for p in path]; r = r if isinstance(r, (list, tuple)) else [r] * len(path); rings = []
        up = Vector((0.13, 0.31, 0.94))
        for i, p in enumerate(path):
            w = (path[min(i + 1, len(path) - 1)] - path[max(i - 1, 0)]).normalized(); a = w.cross(up).normalized(); b = w.cross(a)
            rings.append([(p + (a * math.cos(6.28318 * k / n) + b * math.sin(6.28318 * k / n)) * r[i], a * math.cos(6.28318 * k / n) + b * math.sin(6.28318 * k / n)) for k in range(n)])
        for i in range(len(path) - 1):
            for k in range(n):
                q = [rings[i][k], rings[i][(k + 1) % n], rings[i + 1][(k + 1) % n], rings[i + 1][k]]
                s.face([p for p, _ in q], [(x0 + m * t, y0 + m * u) for t, u in ((k / n, i / len(path)), ((k + 1) / n, i / len(path)), ((k + 1) / n, (i + 1) / len(path)), (k / n, (i + 1) / len(path)))], [e for _, e in q])
        if caps:
            for i, way in ((0, -1), (len(path) - 1, 1)):
                w = (path[1] - path[0]).normalized() * -1 if way < 0 else (path[-1] - path[-2]).normalized()
                s.face([p for p, _ in rings[i]][::way], [(x0 + m / 2, y0 + m / 2)] * n, [w] * n)

    def slab(s, outline, lo, hi, side, top):
        """An outline in the ground plane (Unity x, z, counter-clockwise from above in Blender) with a height."""
        x0, y0, m = CELL[top]; c = [U(x, hi, z) for x, z in outline]; s.face(c, [(x0 + m * (0.5 + x), y0 + m * (0.5 + z)) for x, z in outline], [Vector((0, 0, 1))] * len(c))
        c = [U(x, lo, z) for x, z in outline][::-1]; s.face(c, [(CELL[side][0] + 8, CELL[side][1] + 8)] * len(c), [Vector((0, 0, -1))] * len(c))
        x0, y0, m = CELL[side]
        for (x, z), (u, w) in zip(outline, outline[1:] + outline[:1]):
            a, b = U(x, lo, z), U(u, lo, w); g = (b - a).cross(Vector((0, 0, 1))).normalized()
            s.face([a, b, U(u, hi, w), U(x, hi, z)], [(x0, y0 + 9), (x0 + 9, y0 + 9), (x0 + 9, y0), (x0, y0)], [g] * 4)

    def make(s, name):
        me = bpy.data.meshes.new(name); me.from_pydata(s.v, [], s.f); me.uv_layers.new(name='UVMap').data.foreach_set('uv', [c for q in s.uv for c in q])
        me.polygons.foreach_set('use_smooth', [True] * len(me.polygons)); me.normals_split_custom_set_from_vertices(s.n)
        ob = bpy.data.objects.new(name, me); bpy.context.collection.objects.link(ob)
        print('RESULT', name, sum(len(q.vertices) - 2 for q in me.polygons), 'triangles'); return ob


def scooter(k):
    p = Part(); paint = ('teal', 'rasp')[k]
    h, z0, z1 = 0.056, -0.25, 0.20
    o = [(h, z0), (h, z1 - 0.02), (h * 0.55, z1 + 0.03), (-h * 0.55, z1 + 0.03), (-h, z1 - 0.02), (-h, z0), (-h * 0.6, z0 - 0.03), (h * 0.6, z0 - 0.03)]
    if (Vector((U(*(o[1][0], 0, o[1][1])) - U(o[0][0], 0, o[0][1]))).cross(U(o[2][0], 0, o[2][1]) - U(o[1][0], 0, o[1][1]))).z < 0: o = o[::-1]
    p.slab(o, DECK - 0.022, DECK, paint, 'tape')
    for z in (FRONT, REAR):                                      # wheels with a dark tire's edge and a pale core
        for (r, w, cell) in ((WHEEL, 0.024, 'wheel'), (WHEEL * 0.62, 0.030, paint), (0.014, 0.046, 'metal')):
            p.tube([U(-w / 2, WHEEL, z), U(w / 2, WHEEL, z)], r, cell, 20 if r == WHEEL else 12)
    for x in (-0.019, 0.019): p.tube([U(x, WHEEL, REAR), U(x, DECK - 0.012, z0 - 0.01)], 0.006, 'metal', 6)
    p.tube([U(0, WHEEL * 2 + 0.012, REAR - 0.055), U(0, WHEEL * 2 + 0.030, REAR), U(0, DECK + 0.006, z0 + 0.01)], [0.010, 0.016, 0.014], 'metal', 8)      # the foot brake over the rear wheel
    neck, top = U(0, 0.165, FRONT - 0.025), U(0, GRIP_Y, GRIP_Z + 0.008)
    p.tube([U(0, DECK - 0.011, z1 + 0.01), U(0, DECK + 0.010, z1 + 0.055), neck], 0.0145, paint, 10)
    for x in (-0.020, 0.020): p.tube([U(x, WHEEL, FRONT), U(x, 0.145, FRONT - 0.018)], 0.007, 'metal', 6)
    p.tube([U(-0.024, 0.145, FRONT - 0.018), U(0.024, 0.145, FRONT - 0.018)], 0.012, 'metal', 8)
    way = (top - neck).normalized()
    p.tube([neck - way * 0.045, neck + way * 0.075], 0.021, paint, 12); p.tube([neck + way * 0.07, neck + way * 0.34], 0.0165, 'metal', 10); p.tube([neck + way * 0.33, top], 0.0135, 'metal', 10)
    p.tube([neck + way * 0.315, neck + way * 0.345], 0.0215, 'black', 10)
    p.tube([U(-GRIP_X - 0.055, GRIP_Y, GRIP_Z), U(GRIP_X + 0.055, GRIP_Y, GRIP_Z)], 0.0105, 'metal', 10)
    for s in (-1, 1):
        a, b = sorted((s * (GRIP_X - 0.05), s * (GRIP_X + 0.058))); p.tube([U(a, GRIP_Y, GRIP_Z), U(b, GRIP_Y, GRIP_Z)], 0.0155, paint, 12); p.tube([U(s * (GRIP_X + 0.056), GRIP_Y, GRIP_Z), U(s * (GRIP_X + 0.064), GRIP_Y, GRIP_Z)], 0.019, 'black', 12)
    return p.make(f'Scooter_{k}')


def helmet(k, who):
    """A shell a little outside everything the head has, hair included, from the brow up, and its straps under the chin."""
    import bus_riders
    had = set(bpy.data.objects); body = bus_riders.Body(UNITY + '/Assets', who)
    dep = bpy.context.evaluated_depsgraph_get(); pts = []; at = body.pos('Head')
    for o in body.parts:
        if o.type != 'MESH': continue
        e = o.evaluated_get(dep); m = e.to_mesh(); pts += [o.matrix_world @ v.co for v in m.vertices]
    pts = np.array([p for p in pts if p.z > at.z - 0.06]); skull = pts[pts[:, 2] > at.z + 0.10]
    c = np.array([0.0, (skull[:, 1].min() + skull[:, 1].max()) / 2, at.z + 0.105]); way = pts - c; far = np.linalg.norm(way, axis=1); unit = way / far[:, None]
    for o in list(bpy.data.objects):
        if o not in had: bpy.data.objects.remove(o)
    print('RESULT head', who, 'top', round(pts[:, 2].max(), 3), 'front', round(skull[:, 1].min(), 3), 'back', round(skull[:, 1].max(), 3), 'wide', round(np.ptp(skull[:, 0]), 3))

    def out(az, el):                                             # az 0 is the front (-y), positive to Blender's +x
        q = np.array([math.sin(az) * math.cos(el), -math.cos(az) * math.cos(el), math.sin(el)]); return q

    def reach(q, wide=0.975):
        near = unit @ q; m = near > wide
        return float((far[m] * near[m]).max()) if m.any() else float('nan')
    N, M = 32, 9
    edge = lambda az: 0.16 + 0.10 * math.cos(az) - 0.20 * (0.5 - 0.5 * math.cos(az)) ** 1.5 - 0.06 * math.sin(az) ** 2       # higher over the brow, lower behind
    R = np.array([[reach(out(6.28318 * i / N - math.pi, edge(6.28318 * i / N - math.pi) + (math.pi / 2 - edge(6.28318 * i / N - math.pi)) * j / M)) for i in range(N)] for j in range(M + 1)])
    R[np.isnan(R)] = np.nanmedian(R)
    for _ in range(3): L = np.maximum(R, (np.roll(R, 1, 1) + np.roll(R, -1, 1) + np.vstack([R[:1], R[:-1]]) + np.vstack([R[1:], R[-1:]])) / 4); R = L
    for _ in range(2): R = np.maximum(R, 0.5 * R + 0.5 * (np.roll(R, 1, 1) + np.roll(R, -1, 1) + np.vstack([R[:1], R[:-1]]) + np.vstack([R[1:], R[-1:]])) / 4)
    R[M] = R[M].max(); p = Part(); y0 = 128 + k * 192

    def shell(extra):
        g = []
        for j in range(M + 1):
            row = []
            for i in range(N + 1):
                az = 6.28318 * i / N - math.pi; el = edge(az) + (math.pi / 2 - edge(az)) * j / M
                row.append(Vector(c + out(az, el) * (R[j][i % N] + extra)))
            g.append(row)
        return g
    g, inner = shell(0.021), shell(0.004)
    for row, low in ((g[0], inner[0]),):                         # the rim is rounded in
        for v in row: v.z += 0.0
    nor = [[None] * (N + 1) for _ in range(M + 1)]
    for j in range(M + 1):
        for i in range(N + 1):
            a, b = g[j][(i + 1) % N if i == N else i + 1], g[j][(i - 1) % N]; u, w = g[min(j + 1, M)][i], g[max(j - 1, 0)][i]
            n = (Vector(a) - Vector(b)).cross(Vector(u) - Vector(w)); q = Vector(out(6.28318 * i / N - math.pi, 1.2 if j == M else 0.3)); n = n.normalized() if n.length > 1e-9 and j < M else Vector((0, 0, 1))
            nor[j][i] = n if n.dot(q) > 0 else -n
    uv = lambda i, j: (S * (0.004 + 0.992 * i / N), y0 + 189 - 186 * j / M)
    for j in range(M):
        for i in range(N):
            q = [(i, j), (i + 1, j), (i + 1, j + 1), (i, j + 1)] if j < M - 1 else [(i, j), (i + 1, j), (i, j + 1)]
            p.face([g[b][a] for a, b in q], [uv(a, b) for a, b in q], [nor[b][a] for a, b in q])
    x0, yy, m = CELL['foam']
    for i in range(N):
        q = [g[0][i + 1], g[0][i], inner[0][i], inner[0][i + 1]]; p.face(q, [(x0 + 5, yy + 5)] * 4, [Vector((0, 0, -1))] * 4)
        q = [inner[0][i + 1], inner[0][i], inner[1][i], inner[1][i + 1]]; n = (q[1] - q[0]).cross(q[2] - q[0]).normalized(); p.face(q, [(x0 + 5, yy + 5)] * 4, [n] * 4)
    x0, yy, m = CELL['strap']
    for s in (-1, 1):                                            # a strap from the side of the rim down to under the chin
        line = []; q = out(s * 1.45, edge(1.45) + 0.02); first = q * reach(q); q = out(0, -1.02); last = q * reach(q, 0.985)
        for t in np.linspace(0, 1, 9):
            q = first * (1 - t) + last * t; q /= np.linalg.norm(q); r = reach(q, 0.988); line.append(Vector(c + q * ((r if r == r else 0.11) + 0.003)))
        for a, b in zip(line, line[1:]):
            w = (b - a).normalized(); o = ((a + b) / 2 - Vector(c)).normalized(); e = w.cross(o).normalized() * 0.0065
            q = [a - e, a + e, b + e, b - e]; n = (q[1] - q[0]).cross(q[2] - q[0])
            if n.dot(o) < 0: q = q[::-1]
            p.face(q, [(x0 + 5, yy + 5)] * 4, [o] * 4)
            p.face(q[::-1], [(x0 + 5, yy + 5)] * 4, [-o] * 4)
    return p.make('Helmet_' + who.split('_')[0])


bpy.ops.wm.read_factory_settings(use_empty=True)
made = [scooter(0), scooter(1), helmet(0, 'Male_Child_01'), helmet(1, 'Female_Child_01')]
if not os.environ.get('NO_EXPORT'):
    for o in bpy.data.objects: o.select_set(o in made)
    bpy.ops.export_scene.fbx(filepath=OUT + '/Kick_Scooter.fbx', use_selection=True, axis_forward='-Z', axis_up='Y', bake_space_transform=True,
                             object_types={'MESH'}, mesh_smooth_type='OFF', use_triangles=True, add_leaf_bones=False, bake_anim=False)
