"""The pretzel carts on the city's brick squares (B2384): a steel vending cart with a red front, a glass case with pretzels on rods,
a pair of spoked wheels, a push bar, napkins and bottles. The cafe's umbrella (Cafe_Umbrella.fbx) stands over it and its seller and
customers are the cafe's guests (CityCafe.Stand).

    python3 -I unity/Tools/city/build_pretzel_cart.py [texture size] [samples]        (Blender's bpy module; about a minute)

Writes unity/Assets/CityLife/Art/Pretzel_Cart.fbx (Cart, and Cart_Glass for the case's panes; origin on the ground under the middle,
the customer's side toward +z) and Pretzel_Cart_col.jpg. CARRY_OUT=dir writes a trial copy elsewhere. The shapes, the materials and the
bake are those of build_carry_items.py beside this file.
"""
import os
import sys
if len(sys.argv) == 1: sys.argv += ['2048', '64']
HERE = os.path.dirname(os.path.abspath(__file__))
SRC = open(HERE + '/build_carry_items.py', encoding='utf-8').read()
TOOLS = SRC[:SRC.index('M = {')] + SRC[SRC.index('# ------------------------------------------------------------------ shapes'):SRC.index('# ------------------------------------------------------------------ the paper bags')]
BAKE = SRC[SRC.index('# ------------------------------------------------------------------ one object each'):].replace('Carry_Items', 'Pretzel_Cart')
M = {}
exec(compile(TOOLS, 'build_carry_items.py', 'exec'))
FONT = HERE + '/../../Assets/Fonts/Resources/GameFont/Signika-Bold.ttf'

k = Look('steel', (0.50, 0.50, 0.49))
k.times(k.ramp(k.noise(90, (0.05, 1, 1), 3), 0.3, 0.7, 0.86, 1.06))                 # brushed along its length
k.times(k.ramp(k.noise(6), 0.35, 0.65, 0.90, 1.05))
M['steel'] = k.done()
k = Look('red', (0.36, 0.030, 0.022))
k.times(k.ramp(k.noise(9, detail=6), 0.36, 0.66, 0.84, 1.08))
k.mix(k.op('MULTIPLY', k.op('LESS_THAN', k.y, 0.345), 0.35), (0.20, 0.17, 0.14))    # street dirt along the bottom
M['red'] = k.done()
M['cream'] = plain('cream', (0.70, 0.60, 0.42), 0.03, 60, 0.05)
M['rubber'] = plain('rubber', (0.030, 0.029, 0.028), 0.15, 200)
M['spoke'] = plain('spoke', (0.36, 0.030, 0.022), 0.05, 100, 0.12)
M['dark'] = plain('dark', (0.045, 0.045, 0.045), 0.1, 200)
M['dough'] = plain('dough', (0.36, 0.155, 0.045), 0.18, 130, 0.35)
M['salt'] = plain('salt', (0.80, 0.78, 0.74))
M['paper'] = plain('paper', (0.72, 0.70, 0.65), 0.04, 200)
M['mustard'] = plain('mustard', (0.62, 0.36, 0.03), 0.02)
M['ketchup'] = plain('ketchup', (0.42, 0.025, 0.018), 0.02)
M['lemon'] = plain('lemon', (0.66, 0.50, 0.12), 0.05, 60)

LONG, DEEP, LOW, TOP = 1.30, 0.66, 0.34, 0.92


def words(to, text, size, at, m):
    """Painted letters, a millimeter proud of the panel they are on, facing the customer."""
    c = bpy.data.curves.new('words', 'FONT'); c.body = text; c.size = size; c.align_x = 'CENTER'; c.align_y = 'CENTER'; c.resolution_u = 3
    c.font = bpy.data.fonts.load(FONT)
    o = bpy.data.objects.new('words', c); sc.collection.objects.link(o)
    me = bpy.data.meshes.new_from_object(o.evaluated_get(bpy.context.evaluated_depsgraph_get())); bpy.data.objects.remove(o)
    for v in me.vertices: v.co = U(at[0] - v.co.x, at[1] + v.co.y, at[2])      # +x is on the reader's left
    bm = bmesh.new(); bm.from_mesh(me)
    for f in bm.faces:
        f.normal_update()
        if f.normal.y > 0: f.normal_flip()
    add(bm, m, to, 40, clean=False)


def pretzel(to, x, y, z, turn, r=0.062):
    """A soft pretzel hanging on a rod: the rope of dough as a looped curve, thicker at the bottom, and grains of salt."""
    pts = []
    for i in range(25):
        t = -1.25 + 2.5 * i / 24                                                     # both ends cross in the middle and lie on the lower curve
        a = t * math.pi
        px, py = math.sin(a) * (1.0 - 0.25 * abs(t)), -math.cos(a) * (0.62 - 0.55 * max(0, abs(t) - 0.62)) + 0.18
        if abs(t) > 1.0: px *= 1.15; py -= (abs(t) - 1.0) * 1.9
        pts.append((px * r, py * r, 0.010 * math.cos(a * 1.5)))
    q = math.radians(turn)
    tube(to, 'dough', [(x + p[0] * math.cos(q) + p[2] * math.sin(q), y + p[1], z - p[0] * math.sin(q) + p[2] * math.cos(q)) for p in pts], 0.0125, 7)


def cart():
    p = []; h = (LOW + TOP) / 2
    box(p, 'red', (0, h - 0.02, 0), (LONG, TOP - LOW - 0.04, DEEP), 0.020, 2)
    box(p, 'steel', (0, TOP, 0), (LONG + 0.08, 0.035, DEEP + 0.10), 0.010, 2)       # the counter
    box(p, 'steel', (0, LOW, 0), (LONG + 0.03, 0.03, DEEP + 0.03), 0.006, 1)
    for x in (-LONG / 2, LONG / 2):                                                  # corner trim
        for z in (-DEEP / 2, DEEP / 2): box(p, 'steel', (x, h, z), (0.03, TOP - LOW, 0.03), 0.006, 1)
    for z in (DEEP / 2 + 0.006, -DEEP / 2 - 0.006): box(p, 'cream', (0, h - 0.005, z), (LONG - 0.24, 0.34, 0.010), 0.004, 1)
    words(p, 'Soft Pretzels', 0.175, (0, h + 0.050, DEEP / 2 + 0.0125), 'red')
    words(p, 'Salted  |  Cinnamon  |  Lemonade', 0.058, (0, h - 0.095, DEEP / 2 + 0.0125), 'red')
    for x in (-0.28, 0.28):                                                          # the seller's doors
        box(p, 'steel', (x, h - 0.005, -DEEP / 2 - 0.016), (0.46, 0.36, 0.012), 0.004, 1)
        tube(p, 'dark', [(x + 0.06, h + 0.10, -DEEP / 2 - 0.022), (x + 0.06, h + 0.10, -DEEP / 2 - 0.045), (x - 0.06, h + 0.10, -DEEP / 2 - 0.045), (x - 0.06, h + 0.10, -DEEP / 2 - 0.022)], 0.007, 6)
    box(p, 'steel', (0, 0.72, -DEEP / 2 - 0.075), (0.07, 0.05, 0.16), 0.006, 1)       # holds the umbrella's pole, 47 cm back from the middle
    R = 0.255                                                                        # two big wheels at one end, two legs at the other
    for z in (-DEEP / 2 - 0.055, DEEP / 2 + 0.055):
        c = (-0.36, R, z)
        tube(p, 'rubber', [(c[0] + (R - 0.016) * math.cos(a), c[1] + (R - 0.016) * math.sin(a), z) for a in (2 * math.pi * i / 36 for i in range(36))], 0.016, 8, True)
        tube(p, 'spoke', [(c[0] + (R - 0.036) * math.cos(a), c[1] + (R - 0.036) * math.sin(a), z) for a in (2 * math.pi * i / 36 for i in range(36))], 0.010, 6, True)
        for i in range(12):
            a = 2 * math.pi * i / 12
            tube(p, 'spoke', [(c[0] + 0.03 * math.cos(a), c[1] + 0.03 * math.sin(a), z), (c[0] + (R - 0.04) * math.cos(a), c[1] + (R - 0.04) * math.sin(a), z)], 0.0065, 6)
        tube(p, 'steel', [(c[0], c[1], z - 0.03), (c[0], c[1], z + 0.03)], 0.034, 14)
    tube(p, 'dark', [(-0.36, R, -DEEP / 2 - 0.05), (-0.36, R, DEEP / 2 + 0.05)], 0.016, 8)
    for z in (-DEEP / 2 + 0.05, DEEP / 2 - 0.05):
        tube(p, 'steel', [(0.50, LOW, z), (0.50, 0.02, z)], 0.018, 8); lathe_at(p, 'rubber', (0.50, 0, z), [(0, 0), (0.032, 0), (0.032, 0.022), (0, 0.022)], 14)
        box(p, 'dark', (-0.36, 0.30, z), (0.05, 0.10, 0.03), 0.004, 1)
    tube(p, 'steel', [(LONG / 2, 0.80, -0.24), (LONG / 2 + 0.16, 0.86, -0.24), (LONG / 2 + 0.20, 0.88, -0.20), (LONG / 2 + 0.20, 0.88, 0.20), (LONG / 2 + 0.16, 0.86, 0.24), (LONG / 2, 0.80, 0.24)], 0.014, 8)      # push bar
    # the case: a steel frame for the panes, two rods of pretzels and a tray of them
    x0, x1, z0, z1, y0, y1 = -0.56, 0.20, -0.22, 0.24, TOP + 0.018, TOP + 0.50
    for x in (x0, x1):
        for z in (z0, z1): box(p, 'steel', (x, (y0 + y1) / 2, z), (0.022, y1 - y0, 0.022), 0.004, 1)
    box(p, 'steel', ((x0 + x1) / 2, y1, (z0 + z1) / 2), (x1 - x0 + 0.05, 0.026, z1 - z0 + 0.05), 0.008, 2)
    box(p, 'steel', ((x0 + x1) / 2, y0 + 0.008, (z0 + z1) / 2), (x1 - x0, 0.016, z1 - z0), 0.003, 1)
    words(p, 'Hot & Salty', 0.075, ((x0 + x1) / 2, y1 + 0.058, z1 - 0.0055), 'cream')
    box(p, 'red', ((x0 + x1) / 2, y1 + 0.062, z1 - 0.016), (0.52, 0.10, 0.018), 0.006, 1)
    rnd = random.Random(2384)
    for x in (x0, x1): box(p, 'steel', (x, y1 - 0.075, (z0 + z1) / 2), (0.014, 0.014, z1 - z0), 0.003, 1)      # the bars that carry the rods
    for z in (-0.06, 0.12):
        tube(p, 'steel', [(x0, y1 - 0.075, z), (x1, y1 - 0.075, z)], 0.006, 6)
        for i in range(6): pretzel(p, x0 + 0.09 + i * 0.116, y1 - 0.125, z, 42 + rnd.uniform(-14, 14))
    for i in range(5):
        for j in range(2): pretzel_flat(p, x0 + 0.11 + i * 0.135, y0 + 0.030, -0.09 + j * 0.19, rnd.uniform(-25, 25))
    # on the counter: napkins, mustard and ketchup, a jar of lemonade
    box(p, 'steel', (0.35, TOP + 0.075, 0.17), (0.13, 0.11, 0.10), 0.010, 2); box(p, 'paper', (0.35, TOP + 0.085, 0.223), (0.095, 0.060, 0.006), 0.002, 1)
    for x, m in ((0.47, 'mustard'), (0.55, 'ketchup')):
        lathe_at(p, m, (x, TOP + 0.018, 0.20), [(0, 0), (0.028, 0), (0.029, 0.11), (0.022, 0.125), (0.010, 0.132), (0.004, 0.175), (0, 0.176)], 16)
    lathe_at(p, 'lemon', (0.46, TOP + 0.018, -0.10), [(0, 0), (0.085, 0), (0.092, 0.02), (0.092, 0.20), (0.080, 0.215), (0, 0.215)], 24)
    lathe_at(p, 'steel', (0.46, TOP + 0.018, -0.10), [(0, 0.212), (0.088, 0.212), (0.090, 0.235), (0.030, 0.250), (0, 0.250)], 24)
    return p


def lathe_at(to, m, at, prof, sides):
    new = []; lathe(new, m, prof, sides)
    for o in new:
        for v in o.data.vertices: v.co += U(*at)
    to += new


def pretzel_flat(to, x, y, z, turn):
    new = []; pretzel(new, 0, 0, 0, 0); q = math.radians(turn)
    for o in new:
        for v in o.data.vertices:
            a, b, c = -v.co.x, v.co.z, -v.co.y                                       # laid on its back
            v.co = U(x + a * math.cos(q) + b * math.sin(q), y + c, z - a * math.sin(q) + b * math.cos(q))
    for o in new: o.data.flip_normals()                                                  # the turn mirrors them (B2559)
    to += new


def panes():
    p = []; x0, x1, z0, z1, y0, y1 = -0.56, 0.20, -0.22, 0.24, TOP + 0.030, TOP + 0.49
    bm = bmesh.new()
    for a, b in (((x0, z1), (x1, z1)), ((x1, z1), (x1, z0)), ((x0, z0), (x0, z1))):  # open toward the seller
        bm.faces.new([bm.verts.new(U(*q)) for q in ((a[0], y0, a[1]), (b[0], y0, b[1]), (b[0], y1, b[1]), (a[0], y1, a[1]))])
    out = U((x0 + x1) / 2, 0, (z0 + z1) / 2)
    for f in bm.faces:
        f.normal_update()
        if f.normal.dot(f.calc_center_median() - out) < 0: f.normal_flip()
    add(bm, 'paper', p, 40, clean=False); return p


groups = {'Cart': cart()}
exec(compile(BAKE.replace("bpy.ops.object.select_all(action='DESELECT')\nfor o in items: o.select_set(True)\nbpy.ops.export_scene", """glass = panes()[0]; glass.name = 'Cart_Glass'; items.append(glass)
bpy.ops.object.select_all(action='DESELECT')
for o in items: o.select_set(True)
bpy.ops.export_scene"""), 'build_carry_items.py', 'exec'))
