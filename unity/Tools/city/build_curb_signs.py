"""Parking signs along the city's curbs (B2521): a galvanized steel post with one or two enameled plates, four kinds.

    python3 -I unity/Tools/city/build_curb_signs.py        (Blender's bpy module; a few seconds)

Writes unity/Assets/CityLife/Art/Curb_Signs.fbx (Curb_Sign_0 two-hour parking, _1 street cleaning over two-hour parking, _2 no parking
any time, _3 loading zone over no parking) and Curb_Signs_col.jpg. Each stands on its origin, +y up, its plates facing +z. All words
are in the game font. CityLifeBuild.CurbSigns puts them up. CARRY_OUT=dir writes a trial copy elsewhere.
"""
import math
import os
import random
import bpy
import bmesh
import numpy as np
from PIL import Image, ImageDraw, ImageFilter, ImageFont

HERE = os.path.dirname(os.path.abspath(__file__))
ASSETS = os.path.normpath(HERE + '/../../Assets')
OUT = os.environ.get('CARRY_OUT', ASSETS + '/CityLife/Art')
W, H = 1024, 512
CW, CH = 170, 255                                     # one plate: 30.5 x 45.7 cm
RED, GREEN, INK, PAPER = (176, 26, 30), (20, 104, 62), (28, 28, 30), (233, 232, 224)
S = 4


def font(size, bold=True):
    return ImageFont.truetype(f'{ASSETS}/Fonts/Resources/GameFont/Signika-{"Bold" if bold else "Regular"}.ttf', size * S)


def fit(d, text, x, y, size, width, color, bold=True):
    while size > 6 and d.textlength(text, font=font(size, bold)) > width * S: size -= 1
    d.text((x * S, y * S), text, font=font(size, bold), fill=color, anchor='mm')


def arrow(d, y, color, left, right):
    x0, x1, h = 26, CW - 26, 5
    d.rectangle(((x0 + (16 if left else 0)) * S, (y - h / 2) * S, (x1 - (16 if right else 0)) * S, (y + h / 2) * S), fill=color)
    if left: d.polygon([(x0 * S, y * S), ((x0 + 20) * S, (y - 11) * S), ((x0 + 20) * S, (y + 11) * S)], fill=color)
    if right: d.polygon([(x1 * S, y * S), ((x1 - 20) * S, (y - 11) * S), ((x1 - 20) * S, (y + 11) * S)], fill=color)


def plate(color, draw):
    im = Image.new('RGB', (CW * S, CH * S), PAPER)
    d = ImageDraw.Draw(im)
    d.rounded_rectangle((6 * S, 6 * S, (CW - 6) * S, (CH - 6) * S), 17 * S, outline=color, width=3 * S)
    draw(d)
    for y in (17, CH - 17):                                                  # the bolts that hold it
        d.ellipse(((CW / 2 - 6) * S, (y - 6) * S, (CW / 2 + 6) * S, (y + 6) * S), fill=(120, 121, 120))
        d.ellipse(((CW / 2 - 4) * S, (y - 5) * S, (CW / 2 + 3) * S, (y + 2) * S), fill=(172, 173, 172))
    return im.resize((CW, CH), Image.LANCZOS)


def two_hour(d):
    d.text((46 * S, 84 * S), '2', font=font(92), fill=GREEN, anchor='mm')
    fit(d, 'HOUR', 110, 66, 34, 84, GREEN); fit(d, 'PARKING', 110, 102, 30, 84, GREEN)
    fit(d, '8 AM TO 6 PM', CW / 2, 152, 24, 138, GREEN); fit(d, 'MON THRU SAT', CW / 2, 180, 24, 138, GREEN)
    arrow(d, 214, GREEN, True, True)


def no_parking(d):
    fit(d, 'NO', CW / 2, 60, 54, 130, RED); fit(d, 'PARKING', CW / 2, 106, 40, 138, RED)
    fit(d, 'ANY', CW / 2, 146, 32, 130, RED); fit(d, 'TIME', CW / 2, 178, 32, 130, RED)
    arrow(d, 214, RED, True, True)


def cleaning(d):
    fit(d, 'NO PARKING', CW / 2, 50, 32, 140, RED)
    # a broom in a ring
    d.ellipse((48 * S, 72 * S, 122 * S, 146 * S), outline=RED, width=6 * S)
    d.line((101 * S, 84 * S, 82 * S, 112 * S), fill=INK, width=4 * S)
    d.polygon([(76 * S, 106 * S), (90 * S, 115 * S), (84 * S, 134 * S), (60 * S, 120 * S)], fill=INK)
    d.line((60 * S, 84 * S, 110 * S, 134 * S), fill=RED, width=6 * S)
    fit(d, '8 TO 9:30 AM', CW / 2, 168, 25, 138, RED); fit(d, 'TUES & FRI', CW / 2, 196, 25, 138, RED)
    fit(d, 'STREET CLEANING', CW / 2, 219, 17, 130, RED)


def loading(d):
    d.rounded_rectangle((16 * S, 30 * S, (CW - 16) * S, 92 * S), 6 * S, fill=RED)
    fit(d, 'LOADING', CW / 2, 49, 32, 126, PAPER); fit(d, 'ZONE', CW / 2, 76, 28, 126, PAPER)
    fit(d, 'TRUCKS ONLY', CW / 2, 122, 26, 138, RED); fit(d, '30 MINUTES', CW / 2, 150, 26, 138, RED); fit(d, '7 AM TO 4 PM', CW / 2, 178, 24, 138, RED)
    arrow(d, 212, RED, False, True)


rnd = random.Random(2521); gen = np.random.default_rng(2521)


def noise(w, h, size):
    a = gen.random((max(2, h // size + 2), max(2, w // size + 2)))
    return np.asarray(Image.fromarray((a * 255).astype(np.uint8)).resize((w, h), Image.BICUBIC), np.float32) / 255


def aged(im, much):
    """Sun-faded ink, gray street film, heavier low down, and thin streaks under the bolts."""
    a = np.asarray(im, np.float32) / 255
    h, w = a.shape[:2]; y = np.linspace(0, 1, h)[:, None]
    gray = a.mean(2, keepdims=True)
    a = a * (1 - 0.14 * much) + (gray * 0.5 + 0.38) * 0.14 * much
    film = (0.10 + 0.14 * y ** 2) * much * (0.5 + noise(w, h, 40)) + 0.06 * (noise(w, h, 6) - 0.5)
    a = a * (1 - np.clip(film, 0, 0.5)[..., None]) + np.array([0.34, 0.31, 0.27]) * np.clip(film, 0, 0.5)[..., None] * 0.9
    x = np.arange(w)[None, :]
    for cx in (w / 2 - 3, w / 2 + 4):
        streak = np.exp(-((x - cx) / 2.2) ** 2) * np.clip((y - 0.07) * 20, 0, 1) * np.exp(-(y - 0.07).clip(0) * 9) * 0.35 * much
        a = a * (1 - streak[..., None]) + np.array([0.36, 0.22, 0.13]) * streak[..., None]
    return Image.fromarray((np.clip(a, 0, 1) * 255).astype(np.uint8))


def steel(w, h, dark=1.0):
    """Hot-dipped zinc: pale gray with the large crystals' faint patches."""
    a = 0.50 + 0.05 * (noise(w, h, 9) - 0.5) + 0.06 * (noise(w, h, 22) - 0.5) + 0.04 * (gen.random((h, w)) - 0.5)
    c = a[..., None] * np.array([0.98, 1.0, 1.01]) * dark
    return Image.fromarray((np.clip(c, 0, 1) * 255).astype(np.uint8))


atlas = Image.new('RGB', (W, H), (120, 122, 122))
for k, (color, draw, much) in enumerate(((GREEN, two_hour, 0.8), (RED, no_parking, 1.0), (RED, cleaning, 0.7), (RED, loading, 0.9))):
    atlas.paste(aged(plate(color, draw), much), (k * CW, 0))
back = steel(CW, CH, 1.12); d = ImageDraw.Draw(back)
for y in (17, CH - 17): d.ellipse((CW / 2 - 6, y - 6, CW / 2 + 6, y + 6), fill=(92, 92, 90))
d.rounded_rectangle((30, 150, 74, 178), 3, fill=(206, 196, 168)); d.line((36, 160, 66, 160), fill=(70, 60, 60), width=2); d.line((36, 168, 58, 168), fill=(70, 60, 60), width=2)   # an old sticker
atlas.paste(back, (4 * CW, 0))
# The post: three columns (flange, web with its holes, flange), 48 cm of it to the picture's 256 rows, then the plain sleeve.
post = steel(96, 256)
d = ImageDraw.Draw(post)
for i in range(19):
    y = 7 + i * 13.5; d.ellipse((44, y - 3.2, 52, y + 4.8), fill=(30, 30, 30))
atlas.paste(post, (0, 256)); atlas.paste(steel(96, 256, 0.72), (100, 256))
os.makedirs(OUT, exist_ok=True)
atlas.save(OUT + '/Curb_Signs_col.jpg', quality=93)

U = lambda x, y, z: (-x, -z, y)                       # Unity's axes to Blender's, for this export


class Model:
    def __init__(s): s.v, s.f, s.uv = [], [], []

    def face(s, pts, uvs):
        i = len(s.v); s.v += pts; s.f.append(tuple(range(i, i + len(pts)))); s.uv += uvs

    def strip(s, p, q, y0, y1, u0, u1, px0=256, px1=512):
        """An upright sheet from plan point p to q, seen from both sides."""
        uv = [(u0 / W, 1 - px1 / H), (u1 / W, 1 - px1 / H), (u1 / W, 1 - px0 / H), (u0 / W, 1 - px0 / H)]
        pts = [(p[0], y0, p[1]), (q[0], y0, q[1]), (q[0], y1, q[1]), (p[0], y1, p[1])]
        s.face(pts, uv)
        n = (-(q[1] - p[1]), q[0] - p[0]); k = 0.0004 / max(1e-6, math.hypot(*n))      # the other side of the sheet
        s.face([(x + n[0] * k, y, z + n[1] * k) for x, y, z in pts][::-1], uv[::-1])

    def plate(s, cell, y, z, w=0.305, h=0.457, r=0.038):
        ring = []
        for cx, cy, a0 in ((w / 2 - r, h / 2 - r, 0), (-w / 2 + r, h / 2 - r, 90), (-w / 2 + r, -h / 2 + r, 180), (w / 2 - r, -h / 2 + r, 270)):
            for i in range(5): a = math.radians(a0 + 22.5 * i); ring.append((cx + r * math.cos(a), cy + r * math.sin(a)))
        # the front faces +z: seen from there, +x is on the left
        uv = lambda c, x, v, flip: ((c * CW + 1 + (0.5 + (x if flip else -x) / w) * (CW - 2)) / W, 1 - (1 + (0.5 - v / h) * (CH - 2)) / H)
        s.face([(x, y + v, z + 0.0015) for x, v in ring][::-1], [uv(cell, x, v, False) for x, v in ring][::-1])
        s.face([(x, y + v, z - 0.0015) for x, v in ring], [uv(4, x, v, True) for x, v in ring])
        for i in range(len(ring)):                                            # the cut edge
            (a, b), (c, e) = ring[i], ring[(i + 1) % len(ring)]
            s.face([(c, y + e, z + 0.0015), (c, y + e, z - 0.0015), (a, y + b, z - 0.0015), (a, y + b, z + 0.0015)], [(110 / W, 1 - 300 / H)] * 4)


def sign(plates, lean, twist):
    m = Model()
    plan = [(0.034, -0.010), (0.022, -0.010), (0.012, 0.012), (-0.012, 0.012), (-0.022, -0.010), (-0.034, -0.010)]
    us = [0, 14, 34, 62, 82, 96]
    TOP = 2.76; n = 6
    for k in range(n):
        for i in range(5): m.strip(plan[i], plan[i + 1], 0.0 + TOP * k / n, TOP * (k + 1) / n, us[i], us[i + 1], *((256, 512) if k % 2 else (512, 256)))       # every other length the other way up, so the zinc runs on
    # the sleeve it is driven into, standing 9 cm out of the paving
    c = 0.030; sq = [(c, -c), (c, c), (-c, c), (-c, -c), (c, -c)]
    for i in range(4): m.strip(sq[i], sq[i + 1], -0.02, 0.09, 102, 190, 260, 340)
    for cell, y in plates: m.plate(cell, y, 0.0165)
    # no post stands quite straight
    a, b = math.radians(lean), math.radians(twist)
    out = []
    for x, y, z in m.v:
        if y > 0.09: x, z = x * math.cos(b) + z * math.sin(b), -x * math.sin(b) + z * math.cos(b); x += math.tan(a) * (y - 0.09); z -= math.tan(a * 0.6) * (y - 0.09)
        out.append((x, y, z))
    m.v = out
    return m


bpy.ops.wm.read_factory_settings(use_empty=True)
mat = bpy.data.materials.new('Curb_Signs')
for k, (plates, lean, twist) in enumerate((([(0, 2.50)], 0.9, 3), ([(2, 2.52), (0, 2.045)], -0.7, -4), ([(1, 2.50)], -1.3, 5), ([(3, 2.52), (1, 2.045)], 0.5, -2))):
    m = sign(plates, lean, twist)
    me = bpy.data.meshes.new(f'Curb_Sign_{k}'); me.from_pydata([U(*p) for p in m.v], [], m.f); me.materials.append(mat)
    lay = me.uv_layers.new(name='UVMap')
    for i, q in enumerate(m.uv): lay.data[i].uv = q
    ob = bpy.data.objects.new(f'Curb_Sign_{k}', me); bpy.context.collection.objects.link(ob)
    bm = bmesh.new(); bm.from_mesh(me); bmesh.ops.triangulate(bm, faces=bm.faces); bm.to_mesh(me); print('RESULT', ob.name, len(bm.faces), 'triangles'); bm.free()
for ob in bpy.data.objects: ob.select_set(True)
bpy.ops.export_scene.fbx(filepath=OUT + '/Curb_Signs.fbx', use_selection=True, axis_forward='-Z', axis_up='Y', bake_space_transform=True,
                         object_types={'MESH'}, mesh_smooth_type='FACE', add_leaf_bones=False, bake_anim=False)
