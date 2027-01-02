"""The city's delivery trucks (B2528): the heavy-duty pickup's cab (Assets/Trailer/Resources/Trailer/TruckHD.fbx, from the CC-BY car pack)
cut off behind its front doors, with a 14-foot box, a roll-up door and a longer frame behind it, in three firms' colors, and a hand truck with cartons.

    python -I unity/Tools/city/build_box_truck.py [folder]                (Python with Blender's bpy module; a few seconds)

Writes unity/Assets/CityLife/Art/Box_Truck.fbx (Truck_Cab, with the pickup's own five materials in their order, Truck_Glass, Truck_Box_0 to 2,
and Truck_Load, its middle on the ground at the origin) and Box_Truck_col.jpg. In this script the nose is at -y and z is up, as in the pickup's own file. CityLifeBuild puts the parts on the pickup
and moves its rear wheels to REAR.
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
FONTS = UNITY + '/Tools/world/art/fonts/'
CUT = 0.068                                     # just behind the front doors
Y0, Y1, HALF, Z0, Z1 = 0.24, 4.54, 1.20, 0.98, 3.12       # the box
REAR = 2.45                                     # the rear axle
W, H = 1024, 2048

# ---------------------------------------------------------------- the picture
rnd = random.Random(2528); rng = np.random.default_rng(2528)
sheet = Image.new('RGB', (W, H), (128, 128, 128))


def noise(w, h, cell):
    a = rng.random((max(2, h // cell + 2), max(2, w // cell + 2))) * 255
    return np.asarray(Image.fromarray(a.astype('uint8')).resize((w, h), Image.BICUBIC), float) / 255


def words(d, xy, text, font, size, fill, wide=None):
    f = ImageFont.truetype(font if '/' in font else FONTS + font, size)
    while wide and d.textlength(text, font=f) > wide: size -= 2; f = ImageFont.truetype(f.path, size)
    d.text(xy, text, font=f, fill=fill, anchor='mm')


def weather(im, seams=11, low=0.30):
    """Rivets along the seams, rain streaks under them, road dust from the bottom up."""
    w, h = im.size
    a = np.asarray(im, float) / 255
    a *= (0.93 + 0.10 * noise(w, h, 90))[..., None]
    shade = np.ones((h, w))
    for k in range(seams + 1):
        x = int(6 + k * (w - 13) / seams)
        shade[:, max(0, x - 1):x + 1] *= 0.80; shade[:, x + 1:x + 2] *= 1.06
        for y in range(10, h - 6, 17): shade[y:y + 3, x - 5:x - 2] *= 0.80; shade[y:y + 1, x - 5:x - 2] *= 1.30
        for _ in range(3):                                          # a streak
            y = rnd.randrange(0, h // 2); n = rnd.randrange(h // 6, h // 2); xs = min(w - 3, max(0, x + rnd.randrange(-6, 6)))
            shade[y:y + n, xs:xs + 2] *= np.linspace(0.90, 1.0, min(n, h - y))[:, None]
    a *= shade[..., None]
    up = np.linspace(0, 1, h)[:, None]
    dust = np.clip((up - (1 - low)) / low, 0, 1) ** 1.6 * (0.45 + 0.55 * noise(w, h, 24)) * 0.62
    dust = np.maximum(dust, np.clip(noise(w, h, 7) - 0.80, 0, 1) * 0.7 * up)
    a = a * (1 - dust[..., None]) + np.array([0.43, 0.39, 0.34]) * dust[..., None]
    return Image.fromarray((np.clip(a, 0, 1) * 255).astype('uint8'))


def side(n):
    im = Image.new('RGB', (W, 512), (226, 225, 219)); d = ImageDraw.Draw(im)
    if n == 0:                                                       # the department store on Main Street
        im.paste((22, 62, 48), (0, 0, W, 512))
        for y, t in ((58, 5), (70, 2), (440, 2), (449, 5)): d.rectangle((40, y, W - 40, y + t), fill=(203, 170, 96))
        words(d, (W // 2, 215), 'HARTWELL', 'Limelight-Regular.ttf', 190, (236, 226, 198), 860)
        words(d, (W // 2, 365), 'Fine goods, brought to your door', 'YesevaOne-Regular.ttf', 46, (214, 186, 120), 800)
    elif n == 1:                                                     # the vineyard
        d.polygon([(0, 512), (0, 400), (260, 345), (540, 388), (800, 330), (W, 372), (W, 512)], fill=(88, 22, 42))
        d.polygon([(0, 512), (0, 445), (300, 405), (620, 440), (W, 402), (W, 512)], fill=(58, 82, 44))
        for r, row in enumerate((5, 4, 4, 3, 2, 1)):
            for q in range(row):
                x, y = 160 + (q - (row - 1) / 2) * 36, 130 + r * 32
                d.ellipse((x - 20, y - 20, x + 20, y + 20), fill=(74, 20, 52)); d.ellipse((x - 12, y - 14, x - 3, y - 6), fill=(140, 84, 122))
        d.line((160, 110, 172, 66), fill=(88, 62, 36), width=8)
        d.polygon([(172, 84), (200, 46), (222, 62), (254, 52), (246, 84), (262, 106), (226, 108), (204, 122)], fill=(72, 104, 50))
        words(d, (620, 160), 'Ridge Vineyard', 'Playball-Regular.ttf', 150, (88, 22, 42), 690)
        words(d, (620, 268), 'ESTATE WINES', 'MarcellusSC-Regular.ttf', 54, (70, 62, 54), 600)
    else:                                                            # a greengrocer
        d.polygon([(0, 0), (430, 0), (300, 512), (0, 512)], fill=(40, 108, 52)); d.polygon([(430, 0), (462, 0), (332, 512), (300, 512)], fill=(226, 152, 36))
        d.ellipse((96, 150, 290, 344), fill=(190, 36, 30)); d.ellipse((92, 148, 200, 340), fill=(190, 36, 30)); d.ellipse((130, 180, 165, 225), fill=(226, 120, 104))
        d.line((194, 160, 206, 112), fill=(78, 54, 30), width=9); d.ellipse((206, 100, 272, 132), fill=(120, 176, 70))
        words(d, (720, 190), 'Green Gate', 'OleoScript-Bold.ttf', 140, (40, 108, 52), 520)
        words(d, (700, 320), 'FRUIT AND PRODUCE', FONTS + '../../../../Assets/Fonts/Resources/GameFont/Signika-Bold.ttf', 50, (196, 120, 20), 540)
    return weather(im)


for n in range(3): sheet.paste(side(n), (0, 512 * n))
door = Image.new('RGB', (512, 512), (205, 205, 201)); dd = ImageDraw.Draw(door)
for k in range(9):                                                  # the slats of the roll-up door
    y = k * 57
    dd.rectangle((0, y, 512, y + 3), fill=(92, 92, 90)); dd.rectangle((0, y + 4, 512, y + 8), fill=(232, 232, 228)); dd.rectangle((0, y + 50, 512, y + 56), fill=(176, 176, 172))
sheet.paste(weather(door, 2, 0.45), (0, 1536))
SWATCH = {'white': (214, 213, 208), 'metal': (150, 153, 155), 'dark': (24, 24, 25), 'rubber': (30, 29, 28), 'red': (150, 14, 12), 'amber': (214, 104, 14), 'step': (96, 98, 99), 'roof': (196, 195, 188)}
CELL = {}
for k, (name, c) in enumerate(SWATCH.items()):
    x, y = 512 + (k % 4) * 128, 1536 + (k // 4) * 128
    a = np.ones((128, 128, 3)) * np.array(c) * ((0.96 + 0.06 * noise(128, 128, 40)) if name == 'white' else (0.88 + 0.22 * noise(128, 128, 9)))[..., None]
    if name in ('metal', 'dark', 'step', 'roof'):
        t = np.clip(noise(128, 128, 14) - 0.55, 0, 1)[..., None] * 1.1; a = a * (1 - t) + np.array([104, 94, 82]) * (0.35 if name == 'dark' else 1) * t
    if name == 'step': a[::12] *= 1.3; a[1::12] *= 0.6
    sheet.paste(Image.fromarray(np.clip(a, 0, 255).astype('uint8')), (x, y)); CELL[name] = (x + 6, y + 6, 116)
# striped reflective tape
tape = Image.new('RGB', (512, 24)); td = ImageDraw.Draw(tape)
for k in range(8): td.rectangle((k * 64, 0, k * 64 + 64, 24), fill=(176, 24, 20) if k % 2 else (226, 226, 222))
sheet.paste(tape, (512, 1808))
# a carton: its side with a label, and its top with the tape
for q, x in enumerate((516, 728)):
    c = Image.new('RGB', (200, 200), (158, 118, 76)); cd = ImageDraw.Draw(c)
    if q == 0: cd.rectangle((18, 120, 92, 176), fill=(224, 222, 214)); [cd.rectangle((24 + k * 5, 128, 24 + k * 5 + (1 if k % 3 else 3), 150), fill=(26, 26, 26)) for k in range(12)]; cd.rectangle((24, 156, 80, 160), fill=(70, 70, 70)); cd.polygon([(150, 120), (168, 142), (157, 142), (157, 172), (143, 172), (143, 142), (132, 142)], fill=(92, 62, 38))
    cd.rectangle((0, 88, 200, 112) if q else (88, 0, 112, 46), fill=(186, 150, 104)); cd.line((0, 100, 200, 100) if q else (0, 1, 200, 1), fill=(96, 68, 42), width=2)
    a = np.asarray(c, float) * (0.90 + 0.16 * noise(200, 200, 30) + 0.05 * (noise(200, 200, 3) - 0.5))[..., None]
    sheet.paste(Image.fromarray(np.clip(a, 0, 255).astype('uint8')), (x, 1840))
sheet.save(OUT + '/Box_Truck_col.jpg', quality=92)

# ---------------------------------------------------------------- the shapes
bpy.ops.wm.read_factory_settings(use_empty=True)
bpy.ops.import_scene.fbx(filepath=UNITY + '/Assets/Trailer/Resources/Trailer/TruckHD.fbx')
body = bpy.data.objects['TruckBody']
body.data = body.data.copy(); body.data.transform(body.matrix_world); body.parent = None; body.matrix_world.identity()
NAMES = [m.name for m in body.data.materials]
LENS, BLACK, PAINT = NAMES.index('Truck_Optics'), NAMES.index('TruckHD_Black'), NAMES.index('Truck_Body')
bm = bmesh.new(); bm.from_mesh(body.data)
# loose pieces: the grille guard and everything behind the cab go, the tail lamps stay and move to the new tail
seen = set()
for v0 in list(bm.verts):
    if v0 in seen: continue
    part, todo = [], [v0]; seen.add(v0)
    while todo:
        v = todo.pop(); part.append(v)
        for e in v.link_edges:
            o = e.other_vert(v)
            if o not in seen: seen.add(o); todo.append(o)
    faces = {f for v in part for f in v.link_faces}
    ys = [v.co.y for v in part]; zs = [v.co.z for v in part]; xs = [abs(v.co.x) for v in part]
    black = faces and all(f.material_index == BLACK for f in faces)
    if black and (max(ys) < -2.45 or min(ys) > CUT): bmesh.ops.delete(bm, geom=part, context='VERTS')
lamps = [f for f in bm.faces if f.material_index == LENS and f.calc_center_median().y > 1.5]
tail = bmesh.ops.duplicate(bm, geom=lamps)
keep = {f for f in tail['geom'] if isinstance(f, bmesh.types.BMFace)}
tv = list({v for f in keep for v in f.verts})
lo = [min(v.co[i] if i else abs(v.co.x) for v in tv) for i in range(3)]; hi = [max(v.co[i] if i else abs(v.co.x) for v in tv) for i in range(3)]
print('RESULT tail lamps', len(keep), [round(x, 2) for x in lo], [round(x, 2) for x in hi])
for v in tv:                                                         # under the box's back corners, a little lower than they were tall
    s = 1 if v.co.x > 0 else -1
    v.co = Vector((s * (1.16 - (hi[0] - abs(v.co.x))), v.co.y - hi[1] + Y1 + 0.03, 0.68 + (v.co.z - lo[2]) * 0.27 / (hi[2] - lo[2])))
cab = [g for g in list(bm.verts) + list(bm.edges) + list(bm.faces) if g not in keep and not (isinstance(g, bmesh.types.BMVert) and g in tv) and not (isinstance(g, bmesh.types.BMEdge) and g.verts[0] in tv)]
bmesh.ops.bisect_plane(bm, geom=cab, plane_co=(0, CUT, 0), plane_no=(0, 1, 0), clear_outer=False)
gone = [f for f in bm.faces if f not in keep and f.calc_center_median().y > CUT]
bmesh.ops.delete(bm, geom=gone, context='FACES')
uv = bm.loops.layers.uv.active
# the cab's back wall, a plain dark panel close to its outline
ring = [v for v in bm.verts if abs(v.co.y - CUT) < 1e-4]
wide = {}
for v in ring:
    k = round(v.co.z / 0.08); wide[k] = max(wide.get(k, 0), abs(v.co.x))
rows = sorted(k for k in wide if k * 0.08 > 0.3)
prof = [(wide[k] - 0.005, k * 0.08) for k in rows]
prof[-1] = (prof[-1][0], max(v.co.z for v in ring) - 0.004)
for (wa, za), (wb, zb) in zip(prof, prof[1:]):
    f = bm.faces.new([bm.verts.new((x, CUT, z)) for x, z in ((wa, za), (wb, zb), (-wb, zb), (-wa, za))]); f.material_index = BLACK
    f.normal_update()
    if f.normal.y < 0: f.normal_flip()
bm.faces.sort(key=lambda f: f.material_index)                        # so the parts keep their order in any importer
tell = bm.loops.layers.uv.new('Kind')                              # which material a part wants, for importers that order the parts their own way
for f in bm.faces:
    for l in f.loops: l[tell].uv = ((f.material_index + 0.5) / 8, 0.5)
bm.to_mesh(body.data); bm.free(); body.name = body.data.name = 'Truck_Cab'
used = sorted({p.material_index for p in body.data.polygons}); print('RESULT cab materials', NAMES, 'used', used, 'widest at the cut', round(max(w for w, z in prof), 2), 'top', round(prof[-1][1], 2))
assert used == list(range(len(NAMES)))


glass = bpy.data.objects['TruckGlass']
glass.data = glass.data.copy(); glass.data.transform(glass.matrix_world); glass.parent = None; glass.matrix_world.identity()
bm = bmesh.new(); bm.from_mesh(glass.data)
bmesh.ops.delete(bm, geom=[f for f in bm.faces if f.calc_center_median().y > CUT], context='FACES')
bm.to_mesh(glass.data); bm.free(); glass.name = glass.data.name = 'Truck_Glass'


class Part:
    def __init__(s): s.v, s.f, s.uv = [], [], []

    def face(s, pts, uv): a = len(s.v); s.v += pts; s.f.append(list(range(a, a + len(pts)))); s.uv += [(u / W, 1 - v / H) for u, v in uv]

    def block(s, lo, hi, cell, bevel=0.008, per=100):
        """A box with its edges broken, in one of the sheet's plain colors."""
        b = bmesh.new(); bmesh.ops.create_cube(b, size=1)
        for v in b.verts: v.co = Vector([(lo[i] + hi[i]) / 2 + v.co[i] * (hi[i] - lo[i]) for i in range(3)])
        if bevel: bmesh.ops.bevel(b, geom=list(b.edges), offset=min(bevel, 0.4 * min(hi[i] - lo[i] for i in range(3))), segments=1, affect='EDGES')
        x0, y0, n = CELL[cell]
        for f in b.faces:
            f.normal_update(); ax = max(range(3), key=lambda i: abs(f.normal[i])); o = [i for i in range(3) if i != ax]
            big = max(max(abs(hi[i] - lo[i]) for i in o), n / per)
            s.face([v.co.copy() for v in f.verts], [(x0 + (v.co[o[0]] - lo[o[0]]) / big * n, y0 + (v.co[o[1]] - lo[o[1]]) / big * n) for v in f.verts])
        b.free()

    def drum(s, c, r, length, cell, n=14):                           # lies along y
        x0, y0, m = CELL[cell]; ring = [(c[0] + r * math.cos(6.2832 * k / n), c[2] + r * math.sin(6.2832 * k / n)) for k in range(n)]
        for k in range(n):
            a, b = ring[k], ring[(k + 1) % n]; u0, u1 = x0 + m * k / n, x0 + m * (k + 1) / n
            s.face([Vector((a[0], c[1], a[1])), Vector((a[0], c[1] + length, a[1])), Vector((b[0], c[1] + length, b[1])), Vector((b[0], c[1], b[1]))], [(u0, y0), (u0, y0 + m), (u1, y0 + m), (u1, y0)])
        for y, way in ((c[1], 1), (c[1] + length, -1)):
            s.face([Vector((x, y, z)) for x, z in ring][::way], [(x0 + m / 2 + (x - c[0]) * 40, y0 + m / 2 + (z - c[2]) * 40) for x, z in ring][::way])


def truck(n):
    p = Part(); E = 0.07                                             # E: the aluminum rails' width
    # the walls: a firm's picture on each side, read from nose to tail on the left and tail to nose on the right
    top = 512 * n
    for s in (1, -1):
        x = s * (HALF - 0.012)
        q = [(Y0, Z0), (Y1, Z0), (Y1, Z1), (Y0, Z1)]
        t = [(0, top + 511), (W, top + 511), (W, top), (0, top)] if s > 0 else [(W, top + 511), (0, top + 511), (0, top), (W, top)]
        pts = [Vector((x, y, z)) for y, z in q]
        p.face(pts if s > 0 else pts[::-1], t if s > 0 else t[::-1])
        out = s * HALF; a, b = sorted((out, s * (HALF - 0.05)))
        p.block((a, Y0, Z1 - E), (b, Y1, Z1), 'metal'); p.block((a, Y0, Z0), (b, Y1, Z0 + 0.10), 'metal')
        for y in (Y0, Y1 - E): p.block((a, y, Z0 + 0.10), (b, y + E, Z1 - E), 'metal')
        # red and white tape along the bottom rail
        q = [Vector((out + s * 0.0015, y, z)) for y, z in ((Y0 + 0.1, Z0 + 0.025), (Y1 - 0.1, Z0 + 0.025), (Y1 - 0.1, Z0 + 0.075), (Y0 + 0.1, Z0 + 0.075))]
        t = [(514, 1830), (1022, 1830), (1022, 1810), (514, 1810)]
        p.face(q if s > 0 else q[::-1], t if s > 0 else t[::-1])
        for y in (Y0 + 0.10, (Y0 + Y1) / 2): p.block((min(out, out + s * 0.02), y, Z1 - 0.055), (max(out, out + s * 0.02), y + 0.07, Z1 - 0.02), 'amber', 0.004)
        # mud flap, its hanger, and a tool box or the fuel tank ahead of the wheels
        m0, m1 = sorted((s * 0.52, s * 1.12))
        p.block((m0, REAR + 0.56, 0.22), (m1, REAR + 0.575, 0.94), 'rubber', 0.002)
        if s > 0:
            p.drum((0.80, 0.55, 0.66), 0.235, 0.95, 'metal')
            for y in (0.70, 1.28): p.block((0.50, y, 0.415), (1.05, y + 0.04, 0.91), 'dark', 0.01)
        else: p.block((-1.08, 0.50, 0.46), (-0.56, 1.45, 0.92), 'metal', 0.02); p.block((-1.10, 0.90, 0.66), (-1.08, 1.05, 0.72), 'dark', 0.004)
        f0, f1 = sorted((s * 0.36, s * 0.44)); p.block((f0, 0.0, 0.66), (f1, Y1 - 0.02, 0.86), 'dark', 0.006)          # frame rails
    for y in (0.35, 1.2, 1.75, 3.15, 3.9): p.block((-HALF + 0.04, y, 0.86), (HALF - 0.04, y + 0.07, Z0), 'dark', 0.004)      # cross members
    p.block((-0.5, REAR - 0.07, 0.38), (0.5, REAR + 0.07, 0.52), 'dark', 0.03); p.block((-0.17, REAR - 0.19, 0.28), (0.17, REAR + 0.17, 0.60), 'dark', 0.07)
    for s in (1, -1):                                                                          # the leaf springs between the axle and the frame
        a, b = sorted((s * 0.365, s * 0.435)); p.block((a, REAR - 0.60, 0.53), (b, REAR + 0.60, 0.57), 'dark', 0.004); p.block((a, REAR - 0.06, 0.50), (b, REAR + 0.06, 0.60), 'dark', 0.004)
        for y in (-0.60, 0.54): p.block((a, REAR + y, 0.53), (b, REAR + y + 0.06, 0.68), 'dark', 0.004)
    x0, y0, m = CELL['roof']
    p.face([Vector(v) for v in ((-HALF + .01, Y0, Z1 - 0.004), (HALF - .01, Y0, Z1 - 0.004), (HALF - .01, Y1, Z1 - 0.004), (-HALF + .01, Y1, Z1 - 0.004))], [(x0, y0), (x0 + m, y0), (x0 + m, y0 + m), (x0, y0 + m)])
    p.block((-HALF + 0.05, Y0 + 0.02, Z0), (HALF - 0.05, Y1 - 0.10, Z0 + 0.02), 'dark', 0)                                    # the floor, from below
    x0, y0, m = CELL['white']
    p.face([Vector(v) for v in ((HALF - .02, Y0 + .012, Z0), (-HALF + .02, Y0 + .012, Z0), (-HALF + .02, Y0 + .012, Z1), (HALF - .02, Y0 + .012, Z1))][::-1], [(x0, y0 + m), (x0 + m, y0 + m), (x0 + m, y0), (x0, y0)][::-1])
    for z0, z1 in ((Z0, Z0 + 0.10), (Z1 - E, Z1)): p.block((-HALF + 0.05, Y0, z0), (HALF - 0.05, Y0 + 0.05, z1), 'metal')
    for x in (-1.05, -0.16, 0.0, 0.16, 1.05): p.block((x - 0.035, Y0 - 0.02, Z1 - 0.055), (x + 0.035, Y0, Z1 - 0.02), 'amber', 0.004)
    # the back: header, sill, the roll-up door between its posts, latch and strap
    p.block((-HALF + 0.05, Y1 - E, Z1 - 0.16), (HALF - 0.05, Y1, Z1), 'metal'); p.block((-HALF, Y1 - E, Z0 - 0.41), (HALF, Y1, Z0 + 0.03), 'metal')
    for s in (1, -1): a, b = sorted((s * (HALF - 0.05), s * (HALF - 0.12))); p.block((a, Y1 - E, Z0 + 0.03), (b, Y1, Z1 - 0.16), 'metal')
    w = HALF - 0.12
    p.face([Vector(v) for v in ((w, Y1 - 0.05, Z0 + .03), (-w, Y1 - 0.05, Z0 + .03), (-w, Y1 - 0.05, Z1 - .16), (w, Y1 - 0.05, Z1 - .16))], [(0, 2047), (511, 2047), (511, 1537), (0, 1537)])
    p.block((-0.13, Y1 - 0.05, Z0 + 0.07), (0.13, Y1 - 0.012, Z0 + 0.20), 'step', 0.01); p.block((-0.03, Y1 - 0.02, Z0 + 0.05), (0.03, Y1 + 0.012, Z0 + 0.24), 'dark', 0.006)
    for x in (-0.55, 0.55): p.block((x - 0.09, Y1 - 0.05, Z0 + 0.62), (x + 0.09, Y1 - 0.02, Z0 + 0.645), 'dark', 0.006)
    for x in (-1.05, -0.14, 0.0, 0.14, 1.05): p.block((x - 0.035, Y1, Z1 - 0.10), (x + 0.035, Y1 + 0.018, Z1 - 0.065), 'red', 0.004)
    p.block((-HALF + 0.02, Y1 - 0.02, 0.42), (HALF - 0.02, Y1 + 0.24, 0.50), 'step', 0.012)                                    # the step bumper
    for s in (1, -1): a, b = sorted((s * 0.52, s * 0.60)); p.block((a, Y1 - 0.05, 0.46), (b, Y1 + 0.02, Z0 - 0.3), 'dark', 0.006)
    return solid(p, f'Truck_Box_{n}')


def solid(p, name):
    me = bpy.data.meshes.new(name); me.from_pydata(p.v, [], p.f)
    layer = me.uv_layers.new(name='UVMap'); layer.data.foreach_set('uv', [c for q in p.uv for c in q])
    ob = bpy.data.objects.new(me.name, me); bpy.context.collection.objects.link(ob)
    print('RESULT', ob.name, sum(len(q.vertices) - 2 for q in me.polygons), 'triangles')
    return ob


def load():
    """A two-wheeled hand truck with three cartons on its plate, and three more on the ground beside it. Its handles are toward +y."""
    p = Part()

    def carton(x, y, z, w, d, h, turn):
        c, s = math.cos(turn), math.sin(turn)
        def at(a, b, k): return Vector((x + a * c - b * s, y + a * s + b * c, z + k))
        a, b = w / 2, d / 2; side, lid = (516, 1840), (728, 1840)
        for q in (((-a, -b), (a, -b)), ((a, -b), (a, b)), ((a, b), (-a, b)), ((-a, b), (-a, -b))):
            p.face([at(*q[0], 0), at(*q[1], 0), at(*q[1], h), at(*q[0], h)], [(side[0] + 2, side[1] + 198), (side[0] + 198, side[1] + 198), (side[0] + 198, side[1] + 2), (side[0] + 2, side[1] + 2)])
        p.face([at(-a, -b, h), at(a, -b, h), at(a, b, h), at(-a, b, h)], [(lid[0] + 2, lid[1] + 198), (lid[0] + 198, lid[1] + 198), (lid[0] + 198, lid[1] + 2), (lid[0] + 2, lid[1] + 2)])
    X = 0.34
    p.block((X - 0.24, -0.14, 0.02), (X + 0.24, 0.16, 0.035), 'metal', 0.003)
    for s in (1, -1):
        p.block((X + s * 0.19 - 0.013, 0.16, 0.03), (X + s * 0.19 + 0.013, 0.186, 1.24), 'red', 0.006)
        p.block((X + s * 0.17 - 0.016, 0.186, 1.19), (X + s * 0.17 + 0.016, 0.32, 1.222), 'rubber', 0.008)
        n = 14; w0, w1 = sorted((X + s * 0.215, X + s * 0.265)); x0, y0, m = CELL['rubber']
        ring = [(0.25 + 0.125 * math.cos(6.2832 * k / n), 0.125 + 0.125 * math.sin(6.2832 * k / n)) for k in range(n)]
        for k in range(n):
            a, b = ring[k], ring[(k + 1) % n]
            p.face([Vector((w0, *a)), Vector((w0, *b)), Vector((w1, *b)), Vector((w1, *a))], [(x0 + m * k / n, y0 + q) for q in (0, 0, 20, 20)])
        p.face([Vector((w1, *q)) for q in ring], [(x0 + 50 + (q[0] - .25) * 300, y0 + 50 + (q[1] - .125) * 300) for q in ring]); p.face([Vector((w0, *q)) for q in ring][::-1], [(x0 + 50 + (q[0] - .25) * 300, y0 + 50 + (q[1] - .125) * 300) for q in ring][::-1])
    for z in (0.34, 0.66, 0.98): p.block((X - 0.18, 0.162, z), (X + 0.18, 0.184, z + 0.03), 'red', 0.004)
    p.block((X - 0.22, 0.235, 0.11), (X + 0.22, 0.265, 0.14), 'metal', 0.004)
    carton(X, -0.02, 0.036, 0.46, 0.34, 0.33, 0.0); carton(X + 0.01, -0.025, 0.366, 0.44, 0.33, 0.30, 0.03); carton(X - 0.02, -0.01, 0.666, 0.36, 0.30, 0.24, -0.05)
    carton(-0.42, 0.02, 0.0, 0.50, 0.40, 0.36, 0.12); carton(-0.40, 0.0, 0.36, 0.44, 0.36, 0.28, -0.07); carton(-0.38, 0.52, 0.0, 0.40, 0.34, 0.30, 0.5)
    return solid(p, 'Truck_Load')


boxes = [truck(n) for n in range(3)]; goods = load()
if __name__ == '__main__' and not os.environ.get('NO_EXPORT'):
    for o in bpy.data.objects: o.select_set(o in boxes or o in (body, glass, goods))
    bpy.ops.export_scene.fbx(filepath=OUT + '/Box_Truck.fbx', use_selection=True, axis_forward='-Z', axis_up='Y', bake_space_transform=True,
                             object_types={'MESH'}, mesh_smooth_type='OFF', use_triangles=True, add_leaf_bones=False, bake_anim=False)
