"""Flower baskets on the city's street lamps (B2527): one on each end of the lamp's crossbar, on three chains.

    python3 -I unity/Tools/city/build_lamp_baskets.py        (Blender's bpy module; a few seconds)

Writes unity/Assets/CityLife/Art/Lamp_Baskets.fbx (Basket_0_Hull and Basket_0_Leaves red and white, Basket_1_... purple and white; the origin
is the lamp's foot, the crossbar runs along x) and Lamp_Baskets_col.jpg (coconut fiber on the left, painted iron on the right). The plants
are cards of Garden_Leaf.png, the gardens' own sheet, so they turn with the seasons as the gardens do. CityLifeBuild.LampBaskets hangs them.
"""
import math
import os
import random
import bpy
import numpy as np
from mathutils import Vector
from PIL import Image, ImageFilter

HERE = os.path.dirname(os.path.abspath(__file__))
OUT = os.environ.get('CARRY_OUT', os.path.normpath(HERE + '/../../Assets/CityLife/Art'))
BAR, HANG, DROP, R, DEEP = 2.666, 0.315, 0.30, 0.185, 0.165          # the crossbar's height and how far out a basket hangs (StreetLamp.fbx)
CELL = {'sprig0': (0, 1), 'sprig1': (1, 1), 'red': (2, 1), 'white': (3, 1), 'sprig2': (0, 0), 'sprig3': (1, 0), 'purple': (2, 0)}
U = lambda p: (-p[0], -p[2], p[1])                                   # Unity's axes to Blender's
rnd = random.Random(2527); gen = np.random.default_rng(2527)

fib = gen.random((128, 128)); fib = np.asarray(Image.fromarray((fib * 255).astype(np.uint8)).filter(ImageFilter.GaussianBlur(0.8)).resize((128, 128)), np.float32) / 255
lines = np.zeros((128, 128), np.float32)
for _ in range(420):                                                  # matted fibers, every which way
    x, y, a = rnd.uniform(0, 128), rnd.uniform(0, 128), rnd.uniform(0, 3.14); k = rnd.choice((-0.22, 0.25))
    for s in range(rnd.randrange(8, 26)): lines[int(y + math.sin(a) * s) % 128, int(x + math.cos(a + s * 0.03) * s) % 128] = k
coir = (0.34 + 0.25 * (fib - 0.5) + lines * 0.6)[..., None] * np.array([1.22, 0.90, 0.56])
iron = (0.115 + 0.05 * (fib - 0.5))[..., None] * np.array([1.0, 1.04, 1.0])
Image.fromarray((np.clip(np.concatenate([coir, iron], 1), 0, 1) * 255).astype(np.uint8)).save(OUT + '/Lamp_Baskets_col.jpg', quality=92)


class Part:
    def __init__(s): s.v, s.f, s.uv, s.n = [], [], [], []

    def face(s, pts, uv, normals):
        want = sum((Vector(q) for q in normals), Vector()); pts = [Vector(p) for p in pts]
        if (pts[1] - pts[0]).cross(pts[-1] - pts[0]).dot(want) < 0: pts, uv, normals = pts[::-1], uv[::-1], normals[::-1]
        i = len(s.v); s.v += pts; s.f.append(tuple(range(i, i + len(pts)))); s.uv += uv; s.n += [Vector(q).normalized() for q in normals]

    def tube(s, a, b, r, n=5):
        a, b = Vector(a), Vector(b); d = (b - a).normalized(); x = d.cross(Vector((0.3, 0.2, 0.9))).normalized(); y = d.cross(x)
        q = [x * math.cos(t) + y * math.sin(t) for t in (6.2832 * i / n for i in range(n + 1))]
        for i in range(n): s.face([a + q[i] * r, b + q[i] * r, b + q[i + 1] * r, a + q[i + 1] * r], [(0.55, 0.1), (0.55, 0.9), (0.6, 0.9), (0.6, 0.1)], [q[i], q[i], q[i + 1], q[i + 1]])


def basket(hull, leaves, x, colors):
    top = Vector((x, BAR - DROP, 0))                                 # the middle of the rim
    N, M = 18, 5
    P = lambda i, j: top + Vector((math.cos(6.2832 * i / N) * R * max(0.0, math.cos(1.5708 * j / M)) ** 0.8, -DEEP * math.sin(1.5708 * j / M), math.sin(6.2832 * i / N) * R * max(0.0, math.cos(1.5708 * j / M)) ** 0.8))
    for i in range(N):
        for j in range(M):
            q = [P(i, j), P(i + 1, j), P(i + 1, j + 1), P(i, j + 1)]
            nn = [(p - top) + Vector((0, 0.02, 0)) for p in q]
            uv = [(0.01 + 0.48 * a / N, 0.98 - 0.9 * b / M) for a, b in ((i, j), (i + 1, j), (i + 1, j + 1), (i, j + 1))]
            if j == M - 1: q, nn, uv = q[:3], nn[:3], uv[:3]
            hull.face(q, uv, nn)
    # the soil, seen from above between the plants
    hull.face([top + Vector((math.cos(6.2832 * i / N) * R * 0.97, -0.02, math.sin(6.2832 * i / N) * R * 0.97)) for i in range(N)], [(0.2, 0.4)] * N, [(0, 1, 0)] * N)
    for h, r in ((0.0, R + 0.004), (-0.075, (R + 0.004) * 0.91)):     # the wire frame's hoops
        for i in range(N):
            a, b = (6.2832 * k / N for k in (i, i + 1)); hull.tube(top + Vector((math.cos(a) * r, h, math.sin(a) * r)), top + Vector((math.cos(b) * r, h, math.sin(b) * r)), 0.0045 if h == 0 else 0.0028, 4)
    hook = Vector((x, BAR - 0.055, 0))
    for k in range(3):
        a = 6.2832 * k / 3 + 0.5; hull.tube(top + Vector((math.cos(a) * R, 0, math.sin(a) * R)), hook, 0.0032, 4)
    hull.tube(hook - Vector((0, 0.01, 0)), hook + Vector((0, 0.035, 0)), 0.006, 6)
    for i in range(10):                                              # an iron strap round the bar
        a, b = (6.2832 * k / 10 for k in (i, i + 1)); c = Vector((x, BAR, 0)); hull.tube(c + Vector((0, math.sin(a) * 0.024, math.cos(a) * 0.024)), c + Vector((0, math.sin(b) * 0.024, math.cos(b) * 0.024)), 0.005, 4)

    def card(foot, up, w, h, cell, turn, soft):
        up = up.normalized(); a = Vector((math.cos(turn), 0, math.sin(turn))); a = (a - up * a.dot(up)).normalized(); cu, cv = CELL[cell]; cu, cv = cu * 0.25 + 0.003, cv * 0.5 + 0.006
        uv = [(cu, cv), (cu + .244, cv), (cu + .244, cv + .488), (cu, cv + .488)]
        if rnd.random() < 0.5: uv = [uv[1], uv[0], uv[3], uv[2]]
        leaves.face([foot - a * w / 2, foot + a * w / 2, foot + a * w / 2 + up * h, foot - a * w / 2 + up * h], uv, [soft] * 4)
    for k in range(6):                                               # upright in the middle, leaning out round it, and hanging over the rim
        a = rnd.uniform(0, 6.28); card(top + Vector((math.cos(a) * 0.04, -0.05, math.sin(a) * 0.04)), Vector((math.cos(a) * 0.2, 1, math.sin(a) * 0.2)), 0.34, 0.31, colors[k % 3 // 2], k * 0.52, Vector((math.cos(a) * 0.3, 1, math.sin(a) * 0.3)))
    for k in range(12):
        a = 6.2832 * (k + rnd.uniform(-0.2, 0.2)) / 12; o = Vector((math.cos(a), 0, math.sin(a)))
        card(top + o * 0.07 + Vector((0, -0.04, 0)), o * 1.15 + Vector((0, rnd.uniform(0.6, 1.3), 0)), 0.29, rnd.uniform(0.27, 0.33), colors[k % 3 // 2], a + 1.5708, o * 0.7 + Vector((0, 0.8, 0)))
    for k in range(10):
        a = 6.2832 * (k + rnd.uniform(-0.25, 0.25)) / 10; o = Vector((math.cos(a), 0, math.sin(a)))
        card(top + o * (R - 0.02) + Vector((0, 0.01, 0)), o * rnd.uniform(0.25, 0.5) + Vector((0, -1, 0)), 0.20, rnd.uniform(0.17, 0.27), rnd.choice(('sprig0', 'sprig1', 'sprig2', 'sprig3')), a + 1.5708, o + Vector((0, 0.35, 0)))


bpy.ops.wm.read_factory_settings(use_empty=True)
for k, colors in enumerate((('red', 'white'), ('purple', 'white'))):
    hull, leaves = Part(), Part()
    for x in (-HANG, HANG): basket(hull, leaves, x, colors)
    for name, part in (('Hull', hull), ('Leaves', leaves)):
        me = bpy.data.meshes.new(f'Basket_{k}_{name}'); me.from_pydata([U(p) for p in part.v], [], [f[::-1] for f in part.f]); me.materials.append(bpy.data.materials.get(name) or bpy.data.materials.new(name))
        lay = me.uv_layers.new(name='UVMap')
        for loop in me.loops: lay.data[loop.index].uv = part.uv[loop.vertex_index]
        me.polygons.foreach_set('use_smooth', [True] * len(me.polygons)); me.normals_split_custom_set_from_vertices([U(n) for n in part.n])
        ob = bpy.data.objects.new(me.name, me); bpy.context.collection.objects.link(ob); ob.select_set(True)
        print('RESULT', ob.name, sum(len(p.vertices) - 2 for p in me.polygons), 'triangles')
bpy.ops.export_scene.fbx(filepath=OUT + '/Lamp_Baskets.fbx', use_selection=True, axis_forward='-Z', axis_up='Y', bake_space_transform=True,
                         object_types={'MESH'}, mesh_smooth_type='OFF', use_triangles=True, add_leaf_bones=False, bake_anim=False)
