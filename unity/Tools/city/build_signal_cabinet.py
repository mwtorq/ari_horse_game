"""The traffic signals' control cabinets at the city's corners (B2529): an aluminum cabinet on a concrete base with louvers, a door and a
lock, plain and stickered (Cabinet_0) or painted all around with hills at sunset and horses running (Cabinet_1).

    python -I unity/Tools/city/build_signal_cabinet.py [folder]            (Python with Blender's bpy module; a few seconds)

Writes unity/Assets/CityLife/Art/Signal_Cabinet.fbx and Signal_Cabinet_col.jpg. Each stands on y = 0 at its middle, its door toward +z.
The horses are the game's own paint horse (PaintHorse.fbx), seen from the side as a flat shape.
"""
import math
import os
import random
import sys
import bpy
import bmesh
import numpy as np
from mathutils import Vector
from PIL import Image, ImageDraw, ImageFilter, ImageFont

HERE = os.path.dirname(os.path.abspath(__file__))
UNITY = HERE + '/../..'
OUT = sys.argv[1] if len(sys.argv) > 1 else UNITY + '/Assets/CityLife/Art'
WIDE, DEEP, FOOT, TOP = 0.76, 0.46, 0.14, 1.52                   # meters: the cabinet's width and depth, its foot on the base, its top
S = 1024
PX = 340                                                         # pixels a meter
FW, DW, TH = round(WIDE * PX), round(DEEP * PX), round((TOP - FOOT) * PX)
rnd = random.Random(2529); rng = np.random.default_rng(2529)
bpy.ops.wm.read_factory_settings(use_empty=True)


def horse():
    """The game's horse from the side as a mask, 220 pixels wide."""
    path = next(os.path.join(d, 'PaintHorse.fbx') for d, _, f in os.walk(UNITY + '/Assets') if 'PaintHorse.fbx' in f)
    bpy.ops.import_scene.fbx(filepath=path)
    dep = bpy.context.evaluated_depsgraph_get(); tri = []
    for o in bpy.data.objects:
        if o.type != 'MESH': continue
        e = o.evaluated_get(dep); m = e.to_mesh(); m.calc_loop_triangles(); w = o.matrix_world
        v = np.array([w @ q.co for q in m.vertices]); tri += [v[list(t.vertices)] for t in m.loop_triangles]
    t = np.array(tri); a = 1 if np.ptp(t[..., 1]) > np.ptp(t[..., 0]) else 0
    u, h = t[..., a], t[..., 2]; k = 880 / np.ptp(u); im = Image.new('L', (884, int(np.ptp(h) * k) + 4)); d = ImageDraw.Draw(im)
    for p, q in zip((u - u.min()) * k + 2, (h.max() - h) * k + 2): d.polygon(list(zip(p, q)), fill=255)
    for o in list(bpy.data.objects): bpy.data.objects.remove(o)
    return im.resize((220, round(im.height / 4)), Image.LANCZOS)


def noise(w, h, cell):
    a = rng.random((max(2, h // cell + 2), max(2, w // cell + 2))) * 255
    return np.asarray(Image.fromarray(a.astype('uint8')).resize((w, h), Image.BICUBIC), float) / 255


ROUND = 2 * (FW + DW)                                            # all the way around: door, right side, back, left side
mask = horse(); print('RESULT horse', mask.size)


def skin(art):
    im = Image.new('RGB', (ROUND, TH), (142, 146, 144)); d = ImageDraw.Draw(im)
    if art:
        sky = np.linspace(0, 1, TH)[:, None, None]; stops = [(0.0, (48, 74, 112)), (0.35, (176, 104, 104)), (0.62, (232, 158, 84)), (1, (240, 196, 120))]
        col = np.stack([np.interp(sky[..., 0], [s[0] for s in stops], [s[1][c] for s in stops]) for c in range(3)], -1)
        im = Image.fromarray(np.broadcast_to(col, (TH, ROUND, 3)).astype('uint8').copy()); d = ImageDraw.Draw(im)
        d.ellipse((170, 190, 250, 270), fill=(250, 222, 150))
        for base, high, c, n in ((300, 46, (132, 74, 88), 3), (345, 34, (96, 62, 74), 5), (392, 20, (58, 74, 52), 4)):
            d.polygon([(0, TH)] + [(x, base - high * math.sin(6.2832 * n * x / ROUND) - high * 0.4 * math.sin(6.2832 * (n + 2) * x / ROUND + 1)) for x in range(0, ROUND + 1, 4)] + [(ROUND, TH)], fill=c)
        for x, y, k, flip, c in ((20, 300, 1.0, 0, (44, 28, 24)), (210, 322, 0.72, 0, (96, 52, 32)), (420, 296, 1.05, 0, (44, 28, 24)), (640, 318, 0.78, 0, (112, 66, 40))):
            m = mask.resize((round(mask.width * k), round(mask.height * k)), Image.LANCZOS)
            im.paste(Image.new('RGB', m.size, c), (x % ROUND, y - m.height // 2 + 30), m)
    a = np.asarray(im, float) * (0.95 + 0.08 * noise(ROUND, TH, 40) + 0.04 * (noise(ROUND, TH, 3) - 0.5))[..., None]
    im = Image.fromarray(np.clip(a, 0, 255).astype('uint8')); d = ImageDraw.Draw(im, 'RGBA')
    for x0, w in ((0, FW), (FW + DW, FW)):                       # a door front and back: its edge, hinges and louvers
        d.rectangle((x0 + 9, 9, x0 + w - 10, TH - 12), outline=(0, 0, 0, 120), width=2); d.rectangle((x0 + 11, 11, x0 + w - 12, TH - 14), outline=(255, 255, 255, 46), width=1)
        for y in (60, TH // 2, TH - 70): d.rectangle((x0 + 4, y, x0 + 9, y + 34), fill=(0, 0, 0, 70))
        for k in range(9): y = TH - 120 + k * 9; d.rectangle((x0 + 60, y, x0 + w - 60, y + 3), fill=(0, 0, 0, 150)); d.rectangle((x0 + 60, y + 4, x0 + w - 60, y + 5), fill=(255, 255, 255, 70))
    for x0 in (FW, 2 * FW + DW):
        for k in range(5): y = 40 + k * 9; d.rectangle((x0 + 40, y, x0 + DW - 40, y + 3), fill=(0, 0, 0, 140)); d.rectangle((x0 + 40, y + 4, x0 + DW - 40, y + 5), fill=(255, 255, 255, 60))
    font = ImageFont.truetype(UNITY + '/Assets/Fonts/Resources/GameFont/Signika-Bold.ttf', 20)
    d.rectangle((FW // 2 - 62, 44, FW // 2 + 62, 92), fill=(236, 234, 226, 255), outline=(40, 40, 40, 255))
    d.text((FW // 2, 58), 'CITY TRAFFIC', font=font.font_variant(size=17), fill=(30, 60, 110, 255), anchor='mm'); d.text((FW // 2, 78), 'SIGNAL 214' if art else 'SIGNAL 107', font=font.font_variant(size=17), fill=(40, 40, 40, 255), anchor='mm')
    if not art:                                                  # stickers and taped notices
        for x, y, w, h, c in ((34, 250, 46, 30, (196, 60, 44, 235)), (150, 200, 34, 44, (232, 196, 60, 235)), (FW + 40, 210, 60, 78, (226, 222, 208, 225)), (FW + DW + 90, 150, 70, 90, (222, 218, 202, 225)), (2 * FW + DW + 60, 260, 40, 40, (70, 130, 160, 235))):
            t = Image.new('RGBA', (w, h), c); q = ImageDraw.Draw(t)
            for k in range(h // 9): q.line((5, 7 + k * 8, w - 6 - rnd.randrange(0, 14), 7 + k * 8), fill=(40, 40, 40, 150), width=2)
            t = t.rotate(rnd.uniform(-9, 9), expand=True, resample=Image.BICUBIC); im.paste(t, (x, y), t)
    a = np.asarray(im, float) / 255
    up = np.linspace(0, 1, TH)[:, None]; dust = np.clip((up - 0.72) / 0.28, 0, 1) ** 1.5 * (0.4 + 0.6 * noise(ROUND, TH, 18)) * 0.6
    rust = np.clip(noise(ROUND, TH, 12) * noise(ROUND, TH, 50) - 0.60, 0, 1) * 1.4 * (0.3 if art else 1)
    run = np.clip(noise(ROUND, 2, 7)[:1] - 0.55, 0, 1) * np.clip(1 - up * 1.6, 0, 1) * 0.42
    for c in (0, FW, FW + DW, 2 * FW + DW, ROUND): a[:, max(0, c - 2):c + 2] *= 0.86
    for amount, color in ((dust, (0.40, 0.36, 0.31)), (rust, (0.34, 0.19, 0.10)), (run, (0.20, 0.20, 0.19))): a = a * (1 - amount[..., None]) + np.array(color) * amount[..., None]
    return Image.fromarray((np.clip(a, 0, 1) * 255).astype('uint8'))


sheet = Image.new('RGB', (S, S), (128, 128, 128))
sheet.paste(skin(0), (0, 0)); sheet.paste(skin(1), (0, 512))
for y, c, cell in ((0, (150, 153, 151), 30), (176, (146, 141, 131), 10), (352, (60, 60, 58), 20)):      # roof, concrete, steel
    a = np.array(c) * (0.92 + 0.10 * noise(170, 170, cell) + 0.06 * noise(170, 170, 3))[..., None]
    sheet.paste(Image.fromarray(np.clip(a, 0, 255).astype('uint8')), (S - 172, y))
SWATCH = {'roof': (S - 168, 4), 'concrete': (S - 168, 180), 'steel': (S - 168, 356)}
sheet.save(OUT + '/Signal_Cabinet_col.jpg', quality=92)


class Part:
    def __init__(s): s.v, s.f, s.uv = [], [], []

    def face(s, pts, uv):                                        # counter-clockwise from outside in Blender
        a = len(s.v); s.v += pts; s.f.append(list(range(a, a + len(pts)))); s.uv += [(x / S, 1 - y / S) for x, y in uv]

    def block(s, lo, hi, cell, bevel=0.01):
        b = bmesh.new(); bmesh.ops.create_cube(b, size=1)
        for v in b.verts: v.co = Vector([(lo[i] + hi[i]) / 2 + v.co[i] * (hi[i] - lo[i]) for i in range(3)])
        if bevel: bmesh.ops.bevel(b, geom=list(b.edges), offset=bevel, segments=1, affect='EDGES')
        x0, y0 = SWATCH[cell]
        for f in b.faces:
            f.normal_update(); ax = max(range(3), key=lambda i: abs(f.normal[i])); o = [i for i in range(3) if i != ax]
            s.face([v.co.copy() for v in f.verts], [(x0 + (v.co[o[0]] - lo[o[0]]) * 160, y0 + (v.co[o[1]] - lo[o[1]]) * 160) for v in f.verts])
        b.free()


def cabinet(n):
    p = Part(); w, d, c = WIDE / 2, DEEP / 2, 0.018; top = 512 * n
    p.block((-w - 0.07, -d - 0.07, 0.0), (w + 0.07, d + 0.07, FOOT), 'concrete', 0.018)
    # the walls, corners broken, seen from in front of the door (Blender's -y side; its right is +x there)
    ring = [((-w + c, -d), (w - c, -d), 0, FW), ((w, -d + c), (w, d - c), FW, FW + DW), ((w - c, d), (-w + c, d), FW + DW, 2 * FW + DW), ((-w, d - c), (-w, -d + c), 2 * FW + DW, ROUND)]
    e = c * PX
    for k, (a, b, u0, u1) in enumerate(ring):
        p.face([Vector((*a, FOOT)), Vector((*b, FOOT)), Vector((*b, TOP)), Vector((*a, TOP))], [(u0 + e, top + TH - 1), (u1 - e, top + TH - 1), (u1 - e, top), (u0 + e, top)])
        g = ring[(k + 1) % 4][0]
        p.face([Vector((*b, FOOT)), Vector((*g, FOOT)), Vector((*g, TOP)), Vector((*b, TOP))], [(u1 - e, top + TH - 1), (u1 - 1, top + TH - 1), (u1 - 1, top), (u1 - e, top)])
    p.block((-w - 0.025, -d - 0.03, TOP - 0.004), (w + 0.025, d + 0.025, TOP + 0.05), 'roof', 0.016)
    p.block((w - 0.115, -d - 0.022, 0.84), (w - 0.085, -d + 0.002, 0.90), 'steel', 0.004); p.block((w - 0.112, -d - 0.036, 0.80), (w - 0.088, -d - 0.020, 0.895), 'steel', 0.004)
    me = bpy.data.meshes.new(f'Cabinet_{n}'); me.from_pydata(p.v, [], p.f)
    me.uv_layers.new(name='UVMap').data.foreach_set('uv', [c for q in p.uv for c in q])
    ob = bpy.data.objects.new(me.name, me); bpy.context.collection.objects.link(ob); ob.select_set(True)
    print('RESULT', ob.name, sum(len(q.vertices) - 2 for q in me.polygons), 'triangles')


for n in range(2): cabinet(n)
if not os.environ.get('NO_EXPORT'):
    bpy.ops.export_scene.fbx(filepath=OUT + '/Signal_Cabinet.fbx', use_selection=True, axis_forward='-Z', axis_up='Y', bake_space_transform=True,
                             object_types={'MESH'}, mesh_smooth_type='OFF', use_triangles=True, add_leaf_bones=False, bake_anim=False)
