"""The Cross Country Course's fences, flags, numbers, start box, course board and water (user, Dec 26, 2026: "Cross
Country Course is just a field?"; backlog B1690).

Run from unity/ (Blender's bpy module):
  python -I Tools/world/build_cross_country.py -- /tmp/none Assets/World/Data Assets/World/Art
Writes Xc*.fbx to Assets/World/Art/Models/Town. WorldTown.CrossCountry.cs stands them on the course that
Ranch.CrossCountryLayout lays out. Uses the mesh tools of build_town_art.py, as build_jump_course.py does.

Blender front = -y (Unity +Z), the side the rider comes from. Fences are 3.8 m wide and at most 1 m high, like a novice
track, and solid: nothing falls. All meet the ground at z = 0 and go 0.25 m into it, for sloping ground.
"""
import math, os, random
import bpy
from mathutils import Matrix, Vector

HERE = os.path.dirname(os.path.abspath(__file__))
_src = open(os.path.join(HERE, "build_jump_course.py")).read()
_src = _src[:_src.index("\nfor n in range(1, 7):")]
J = {"__file__": os.path.join(HERE, "build_jump_course.py"), "__name__": "build_jump_course"}
exec(compile(_src, "build_jump_course.py", "exec"), J)
Mesh, export, clear, lettering = J["Mesh"], J["export"], J["clear"], J["lettering"]
W = 3.8
SUNK = -0.25


def log(m, a, b, r, mat="t_bark", seed=1, sides=14, ends="t_wood"):
    """A tree trunk from a to b: a little crooked and uneven, with pale sawn ends."""
    rnd = random.Random(seed)
    a, b = Vector(a), Vector(b)
    way = b - a
    turn = way.normalized().to_track_quat('Z', 'Y').to_matrix().to_4x4()
    n = 7
    rings = [((rnd.uniform(-0.05, 0.05) * r, rnd.uniform(-0.05, 0.05) * r, way.length * i / (n - 1)),
              r * (1.04 - 0.08 * i / (n - 1)) * rnd.uniform(0.97, 1.03)) for i in range(n)]
    before = set(m.bm.faces)
    vs = m.lathe(mat, rings, sides=sides, jitter=0.035, tip=False)
    for v in vs:
        v.co = a + turn.to_3x3() @ v.co
    m._tag([f for f in m.bm.faces if f not in before and len(f.verts) > 4], ends)


def twigs(m, x0, x1, y0, y1, z, h, count, seed, lean=0.12):
    """Cut birch and fir standing in a box: many thin leaning sprigs, uneven on top."""
    rnd = random.Random(seed)
    for k in range(count):
        x, y = rnd.uniform(x0, x1), rnd.uniform(y0, y1)
        top = Vector((x + rnd.uniform(-lean, lean), y + rnd.uniform(-lean, lean), z + h * rnd.uniform(0.72, 1.0)))
        w = rnd.uniform(0.03, 0.06)
        a = rnd.uniform(0, math.pi)
        d = Vector((math.cos(a) * w, math.sin(a) * w, 0))
        base, mid = Vector((x, y, z)), Vector((x, y, z)).lerp(top, 0.55)
        mat = ("g_leaf", "t_moss", "t_green")[k % 3]
        m.poly(mat, [base - d * 0.4, mid - d, top, mid + d, base + d * 0.4])
        m.poly(mat, [base + d * 0.4, mid + d, top, mid - d, base - d * 0.4])


def posts(m, xs, y, h, r=0.09, mat="t_bark", seed=3):
    for i, x in enumerate(xs):
        log(m, (x, y, SUNK), (x, y, h), r, mat, seed + i, sides=9)


def roll_log():
    m = Mesh("XcRollLog")
    log(m, (-W / 2, 0, 0.44), (W / 2, 0, 0.42), 0.42, seed=11, sides=18)
    for x in (-1.35, 1.35):                                     # wedges that stop it rolling
        for s in (-1, 1):
            m.prism("t_timber", [(s * 0.62, SUNK), (s * 0.28, SUNK), (s * 0.3, 0.2)], 'x', x - 0.1, x + 0.1)
    twigs(m, -W / 2 + 0.1, W / 2 - 0.1, -0.62, -0.42, -0.02, 0.36, 170, 5)
    return m


def palisade():
    m = Mesh("XcPalisade")
    x, k = -W / 2 + 0.1, 0
    while x < W / 2 - 0.05:                                    # upright rails leaning away from the rider
        log(m, (x, -0.42, SUNK), (x, 0.16, 0.86 + 0.02 * math.sin(k * 2.1)), 0.095, "t_bark" if k % 4 else "t_wood_old", 20 + k, sides=9)
        x += 0.196
        k += 1
    log(m, (-W / 2 - 0.05, 0.24, 0.78), (W / 2 + 0.05, 0.24, 0.8), 0.12, seed=61)
    posts(m, (-1.5, 0, 1.5), 0.42, 0.74)
    return m


def table():
    m = Mesh("XcTable")
    for k in range(6):                                          # planked top, rising a little to the back
        m.box("t_wood", (0, -0.5 + 0.2 * k, 0.86 + 0.012 * k), (W, 0.185, 0.06), rot=(0.06, 0, 0))
    m.box("t_timber", (0, -0.62, 0.82), (W, 0.1, 0.16))
    m.box("t_timber", (0, 0.6, 0.88), (W, 0.1, 0.16))
    for k in range(5):                                          # sloping boarded front
        z = 0.08 + 0.16 * k
        m.box("t_stallboard", (0, -0.86 + 0.05 * k, z), (W - 0.1, 0.04, 0.15), rot=(-0.3, 0, 0))
    for x in (-W / 2 + 0.1, -0.6, 0.6, W / 2 - 0.1):
        m.box("t_timber", (x, 0.55, 0.3), (0.14, 0.14, 1.1))
        m.box("t_timber", (x, -0.6, 0.3), (0.14, 0.14, 1.0))
        m.beam("t_timber", (x, -0.94, SUNK), (x, -0.6, 0.78), 0.1)
    return m


def cordwood():
    m = Mesh("XcCordwood")
    rnd = random.Random(4)
    r = 0.115
    for row in range(4):                                        # split logs stacked end-on to the rider
        n = int((W - 0.3) / (2 * r)) - (row % 2)
        for k in range(n):
            x = -W / 2 + 0.15 + r + 2 * r * k + (r if row % 2 else 0)
            q = r * rnd.uniform(0.84, 1.0)
            log(m, (x, -0.42 + rnd.uniform(-0.03, 0.03), 0.1 + row * r * 1.74), (x, 0.42, 0.1 + row * r * 1.74), q, "t_bark", 100 + row * 40 + k, sides=8)
    for x in (-W / 2, W / 2):
        for y in (-0.3, 0.3):
            log(m, (x, y, SUNK), (x, y, 0.86), 0.075, "t_bark", 7, sides=9)
    for y, z in ((-0.26, 0.88), (0.26, 0.88)):
        pass
    m.box("t_timber", (0, 0, 0.055), (W, 0.7, 0.1))
    for s in (-1, 1):                                           # a low plank roof keeps the rain off
        m.box("t_wood_old", (0, s * 0.27, 0.9), (W + 0.3, 0.56, 0.045), rot=(-s * 0.2, 0, 0))
    m.box("t_timber", (0, 0, 0.965), (W + 0.3, 0.12, 0.05))
    return m


def ditch_frame(m, half=1.0):
    """Timber walls down both sides of a ditch dug along the fence, with worn footing out to where the turf is whole."""
    for s in (-1, 1):
        for z in (-0.08, -0.29, -0.5, -0.71):
            m.box("t_timber", (0, s * half, z), (W + 1.0, 0.16, 0.2))
        for x in (-2.2, -0.75, 0.75, 2.2):
            m.box("t_wood_old", (x, s * (half - 0.12), -0.4), (0.12, 0.1, 0.8))
        y0, y1 = s * (half + 0.08), s * (half + 1.75)           # the footing: level at the wall, just under the turf at the far edge
        q = [(-2.4, y0, 0.0), (2.4, y0, 0.0), (2.4, y1, -0.03), (-2.4, y1, -0.03)]
        m.poly("t_yard", q if s > 0 else q[::-1])
    m.poly("g_soil", [(-2.4, -half, -0.62), (2.4, -half, -0.62), (2.4, half, -0.62), (-2.4, half, -0.62)])


def trakehner():
    m = Mesh("XcTrakehner")                                     # one hanging log over a ditch
    ditch_frame(m)
    log(m, (-W / 2 - 0.35, 0, 0.62), (W / 2 + 0.35, 0, 0.66), 0.21, seed=31, sides=16)
    for x in (-W / 2 - 0.2, W / 2 + 0.2):
        for s in (-1, 1):
            log(m, (x, s * 0.95, -0.5), (x, -s * 0.2, 0.62), 0.1, "t_bark", 33, sides=9)
    return m


def ditch_rails():
    m = Mesh("XcDitchRails")                                    # three rustic rails over a ditch
    ditch_frame(m)
    for i, z in enumerate((0.28, 0.54, 0.8)):
        log(m, (-W / 2 - 0.1, 0, z), (W / 2 + 0.1, 0, z + 0.015), 0.085, "t_bark", 41 + i, sides=11)
    for x in (-W / 2, 0, W / 2):
        log(m, (x, 0.16, -0.7), (x, 0.16, 0.92), 0.09, "t_bark", 45, sides=9)
    return m


def coop():
    m = Mesh("XcCoop")                                          # a chicken coop: two boarded slopes meeting at the top
    for s in (-1, 1):
        for k in range(6):
            t = (k + 0.5) / 6
            y, z = s * 0.66 * (1 - t) + s * 0.03, 0.9 * t
            m.box("t_porch_red" if k % 2 == 0 else "t_white", (0, y, z), (W, 0.035, 0.18), rot=(s * 0.632, 0, 0))
        for x in (-W / 2 + 0.03, W / 2 - 0.03):
            m.beam("t_white", (x, s * 0.72, SUNK), (x, s * 0.03, 0.88), 0.07)
    for x in (-W / 2 + 0.06, W / 2 - 0.06):
        m.prism("t_porch_red", [(-0.63, 0), (0.63, 0), (0, 0.86)], 'x', x - 0.015, x + 0.015)
    m.box("t_white", (0, 0, 0.92), (W + 0.06, 0.14, 0.07))
    return m


def log_stack():
    m = Mesh("XcLogStack")                                      # three trunks in a pyramid
    for i, (y, z) in enumerate(((-0.29, 0.27), (0.29, 0.27), (0.0, 0.73))):
        log(m, (-W / 2 - 0.1 * (i % 2), y, z), (W / 2 + 0.12 * (i == 2), y, z), 0.28 if i < 2 else 0.25, "t_bark", 51 + i, sides=15)
    for x in (-1.5, 1.5):
        for s in (-1, 1):
            log(m, (x, s * 0.64, SUNK), (x, s * 0.6, 0.5), 0.07, "t_wood_old", 57, sides=8)
    return m


def brush_box():
    m = Mesh("XcBrushBox")
    for s in (-1, 1):
        for k in range(3):
            m.box("t_wood", (0, s * 0.36, 0.1 + 0.2 * k), (W, 0.05, 0.185))
        for x in (-W / 2 + 0.05, 0, W / 2 - 0.05):
            m.box("t_timber", (x, s * 0.42, 0.18), (0.12, 0.08, 0.92))
    for x in (-W / 2 + 0.02, W / 2 - 0.02):
        m.box("t_wood", (x, 0, 0.3), (0.05, 0.72, 0.6))
    m.box("g_soil", (0, 0, 0.5), (W - 0.1, 0.66, 0.1))
    twigs(m, -W / 2 + 0.08, W / 2 - 0.08, -0.3, 0.3, 0.52, 0.5, 620, 9)
    return m


def water_log():
    m = Mesh("XcWaterLog")                                      # a low log on a timber bank at the water's edge
    log(m, (-W / 2 - 0.1, 0, 0.3), (W / 2 + 0.1, 0, 0.3), 0.27, seed=71, sides=16)
    for k in range(3):
        m.box("t_timber", (0, 0.3, -0.05 - 0.2 * k), (W + 1.4, 0.16, 0.19))
    for x in (-2.4, -1.2, 0, 1.2, 2.4):
        m.box("t_wood_old", (x, 0.42, -0.3), (0.12, 0.1, 0.62))
    return m


def feeder():
    m = Mesh("XcFeeder")                                        # a hay rack filled to the top
    for x in (-W / 2 + 0.1, -0.65, 0.65, W / 2 - 0.1):
        m.beam("t_timber", (x, -0.42, SUNK), (x, -0.5, 0.8), 0.1)
        m.beam("t_timber", (x, 0.42, SUNK), (x, 0.5, 0.8), 0.1)
        m.box("t_timber", (x, 0, 0.32), (0.09, 0.9, 0.09))
    for s in (-1, 1):
        m.box("t_timber", (0, s * 0.5, 0.8), (W, 0.09, 0.1))
        m.box("t_timber", (0, s * 0.44, 0.34), (W, 0.08, 0.1))
        k = -W / 2 + 0.2
        while k < W / 2 - 0.1:
            m.beam("t_wood", (k, s * 0.45, 0.32), (k, s * 0.5, 0.8), 0.045)
            k += 0.2
    rnd = random.Random(8)
    for k in range(11):                                         # the hay, humped and uneven
        x = -W / 2 + 0.28 + k * (W - 0.56) / 10
        m.box("t_hay", (x, rnd.uniform(-0.03, 0.03), 0.6 + rnd.uniform(-0.02, 0.03)), (0.42, 0.84, 0.56), rot=(rnd.uniform(-0.07, 0.07), rnd.uniform(-0.07, 0.07), rnd.uniform(-0.2, 0.2)))
    return m


def cabin():
    m = Mesh("XcCabin")                                         # a little log house to jump the roof of
    for s in (-1, 1):
        for k in range(3):
            log(m, (-W / 2, s * 0.42, 0.1 + 0.17 * k), (W / 2, s * 0.42, 0.1 + 0.17 * k), 0.095, "t_bark", 80 + k + 5 * s, sides=10)
        for k in range(4):                                      # shingles in overlapping rows
            t = (k + 0.5) / 4
            m.box("t_roof_brown", (0, s * (0.62 - 0.56 * t), 0.56 + 0.38 * t), (W + 0.24, 0.2, 0.035), rot=(-s * 0.55, 0, 0))
    for x in (-W / 2 + 0.06, W / 2 - 0.06):
        m.prism("t_wood", [(-0.42, 0), (0.42, 0), (0.42, 0.56), (0, 0.86), (-0.42, 0.56)], 'x', x - 0.03, x + 0.03)
    m.box("t_timber", (0, 0, 0.965), (W + 0.26, 0.1, 0.06))
    for x in (-1.0, 1.0):                                       # painted shutters and a door on the front
        m.box("t_green", (x, -0.53, 0.28), (0.5, 0.03, 0.34))
        m.box("t_white", (x, -0.55, 0.28), (0.3, 0.02, 0.22))
    m.box("t_porch_red", (0, -0.53, 0.25), (0.44, 0.03, 0.5))
    return m


def oxer():
    m = Mesh("XcOxer")                                          # rustic rails, low in front and high behind
    for y, zs in ((-0.45, (0.3, 0.6)), (0.4, (0.38, 0.66, 0.92))):
        for i, z in enumerate(zs):
            log(m, (-W / 2 - 0.08, y, z), (W / 2 + 0.08, y, z + 0.01), 0.08, "t_bark", 90 + i, sides=11)
        for x in (-W / 2 + 0.05, W / 2 - 0.05):
            log(m, (x, y + 0.15, SUNK), (x, y + 0.15, zs[-1] + 0.12), 0.09, "t_bark", 95, sides=9)
    twigs(m, -W / 2 + 0.2, W / 2 - 0.2, -0.3, 0.25, -0.02, 0.6, 420, 12)
    return m


def flower_table():
    m = Mesh("XcFlowers")                                       # the last fence: a white-railed flower box
    for k in range(3):
        m.box("t_white", (0, -0.45, 0.12 + 0.2 * k), (W, 0.05, 0.17))
        m.box("t_white", (0, 0.45, 0.12 + 0.2 * k), (W, 0.05, 0.17))
    for x in (-W / 2 + 0.06, W / 2 - 0.06):
        for y in (-0.45, 0.45):
            m.box("t_white", (x, y, 0.22), (0.14, 0.14, 0.94))
        m.box("t_white", (x, 0, 0.32), (0.05, 0.86, 0.56))
    m.box("g_soil", (0, 0, 0.55), (W - 0.12, 0.84, 0.08))
    twigs(m, -W / 2 + 0.12, W / 2 - 0.12, -0.4, 0.4, 0.56, 0.3, 420, 14)
    rnd = random.Random(15)
    for k in range(95):
        c = Vector((rnd.uniform(-W / 2 + 0.15, W / 2 - 0.15), rnd.uniform(-0.4, 0.4), rnd.uniform(0.76, 0.9)))
        mat = ("t_red", "t_paint_yellow", "t_white")[k % 3]
        m.cyl(mat, c, 0.045, 0.02, sides=6, r1=0.02)
    return m


def flag_pair():
    """Red on the rider's right, white on the left, as on every cross-country course."""
    m = Mesh("XcFlags")
    for s, mat in ((1, "t_red"), (-1, "t_white")):
        x = s * (W / 2 + 0.3)
        m.cyl("t_white", (x, 0, SUNK), 0.022, 2.1, sides=8)
        m.cyl("t_white", (x, 0, 1.845), 0.03, 0.035, sides=8, r1=0.018)
        # B1984: cloth that waves and sags from a hemmed sleeve (each flag was one flat board)
        at = lambda u, v: (x + s * 0.44 * u, 0.045 * math.sin(u * 6.5 + v * 1.3 + s) * u ** 0.6, 1.82 - 0.37 * (v * (1 - u) + 0.5 * u) - 0.10 * u * u - 0.02 * math.sin(u * 6.5))
        for i in range(8):
            for j in range(4):
                q = [at(i / 8, j / 4), at((i + 1) / 8, j / 4), at((i + 1) / 8, (j + 1) / 4), at(i / 8, (j + 1) / 4)]
                for t in ([q[0], q[1], q[3]],) if i == 7 else ([q[0], q[1], q[3]], [q[1], q[2], q[3]]):      # split the same way on both sides, or they cut through each other
                    m.poly(mat, t)
                    m.poly(mat, [(a, b + 0.006, c) for a, b, c in reversed(t)])
        m.cyl(mat, (x, 0, 1.44), 0.029, 0.385, sides=8)
    return m


def number(n):
    """The fence's number on a stake, black on white, readable both ways."""
    m = Mesh("XcNumber%d" % n)
    m.box("t_wood", (0, 0, 0.35), (0.07, 0.05, 1.2))
    m.box("t_iron", (0, 0, 0.98), (0.56, 0.055, 0.56))
    m.box("t_white", (0, 0, 0.98), (0.5, 0.07, 0.5))
    lettering(m, str(n), 0, -0.036, 0.98, 0.34, "t_iron")
    lettering(m, str(n), 0, 0.036, 0.98, 0.34, "t_iron", back=True)
    return m


def start_box():
    """Three sides of white rail, 5 m square, open at the front (-y = the way out), with START over it."""
    m = Mesh("XcStartBox")
    h = 2.5
    for x in (-h, h):
        for y in (-h, 0, h):
            m.box("t_white", (x, y, 0.5), (0.13, 0.13, 1.5))
        for z in (0.45, 0.82, 1.18):
            m.box("t_white", (x, 0, z), (0.05, 2 * h, 0.12))
    m.box("t_white", (0, h, 0.5), (0.13, 0.13, 1.5))
    for x in (-1.75, 1.75):                                    # the way in, at the back
        m.box("t_white", (x, h, 0.5), (0.13, 0.13, 1.5))
    for z in (0.45, 0.82, 1.18):
        for s in (-1, 1):
            m.box("t_white", (s * 2.12, h, z), (0.75, 0.05, 0.12))
    m.bm.verts.ensure_lookup_table()
    for f in [f for f in m.bm.faces if abs(f.calc_center_median().x) < 0.1 and abs(f.calc_center_median().y - h) < 0.1]:
        m.bm.faces.remove(f)                                    # no post in the middle of the way in
    for x, cloth in ((-h, "t_red"), (h, "t_white")):            # red on the right of a rider going out
        m.cyl("t_white", (x, -h, 0.2), 0.045, 3.2, sides=10)
        s = -1 if x < 0 else 1
        m.poly(cloth, [(x, -h, 3.3), (x + s * 0.6, -h + 0.04, 3.05), (x, -h, 2.8)])
        m.poly(cloth, [(x, -h, 2.8), (x + s * 0.6, -h + 0.04, 3.05), (x, -h, 3.3)])
    m.box("t_iron", (0, -h, 3.02), (2.9, 0.05, 0.62))
    m.box("t_white", (0, -h, 3.02), (2.82, 0.07, 0.54))
    m.box("t_white", (0, -h, 2.7), (2 * h, 0.07, 0.07))
    # letters on both sides, wound as the font gives them: recalculated (finish), the ones at the back faced the board
    lettering(m, "START", 0, -h - 0.055, 3.02, 0.36, "t_iron")
    lettering(m, "START", 0, -h + 0.055, 3.02, 0.36, "t_iron", back=True)
    return m


def finish_arch():
    m = Mesh("XcFinish")
    for x, cloth in ((3.2, "t_red"), (-3.2, "t_white")):
        m.box("t_white", (x, 0, 1.6), (0.14, 0.14, 3.7))
        s = 1 if x > 0 else -1
        m.poly(cloth, [(x, 0, 3.45), (x + s * 0.65, 0.04, 3.18), (x, 0, 2.9)])
        m.poly(cloth, [(x, 0, 2.9), (x + s * 0.65, 0.04, 3.18), (x, 0, 3.45)])
    m.box("t_iron", (0, 0, 3.12), (6.3, 0.05, 0.66))
    m.box("t_white", (0, 0, 3.12), (6.24, 0.07, 0.58))
    lettering(m, "FINISH", 0, -0.055, 3.12, 0.4, "t_iron")
    lettering(m, "FINISH", 0, 0.055, 3.12, 0.4, "t_iron", back=True)
    return m


def course_board(track, fences):
    """The notice at the start with the course drawn on it."""
    m = Mesh("XcBoard")
    for x in (-1.35, 1.35):
        m.box("t_timber", (x, 0.02, 1.0), (0.13, 0.13, 2.5))
    m.box("t_wood", (0, 0, 1.35), (2.7, 0.06, 1.7))
    m.box("t_white", (0, -0.035, 1.25), (2.5, 0.02, 1.35))
    m.box("t_timber", (0, 0, 2.28), (3.0, 0.4, 0.06))
    lettering(m, "CROSS COUNTRY COURSE", 0, -0.036, 2.05, 0.13, "t_white")
    xs, zs = [p[0] for p in track], [p[1] for p in track]
    k = min(2.2 / (max(xs) - min(xs)), 1.15 / (max(zs) - min(zs)))
    at = lambda p: ((p[0] - (max(xs) + min(xs)) / 2) * k, 1.25 + (p[1] - (max(zs) + min(zs)) / 2) * k)
    for a, b in zip(track, track[1:]):
        (x0, z0), (x1, z1) = at(a), at(b)
        m.beam("t_green", (x0, -0.047, z0), (x1, -0.047, z1), 0.022, 0.006)
    for i, p in enumerate(fences):
        x, z = at(p)
        m.box("t_red", (x, -0.052, z), (0.09, 0.01, 0.09))
        lettering(m, str(i + 1), x + 0.07, -0.05, z + 0.07, 0.07, "t_iron")
    return m


def rope():
    """Six meters of rope between stakes, to keep people off the track."""
    m = Mesh("XcRope")
    for x in (-3, 0, 3):
        m.cyl("t_white", (x, 0, SUNK), 0.03, 1.35, sides=8)
        m.cyl("t_red", (x, 0, 0.94), 0.034, 0.1, sides=8)
    for x0 in (-3, 0):
        pts = [Vector((x0 + 3 * i / 8, 0, 0.98 - 0.13 * math.sin(math.pi * i / 8))) for i in range(9)]
        for a, b in zip(pts, pts[1:]):
            m.beam("t_rope", a, b, 0.022)
    return m


def water():
    """The water's surface: a flat oval that runs into the banks all round."""
    m = Mesh("XcWater")
    n = 40
    m.poly("t_canalwater", [(9.5 * math.cos(2 * math.pi * i / n), 11.5 * math.sin(2 * math.pi * i / n), 0) for i in range(n)])
    return m


def layout():
    """Track and fences out of Ranch.CrossCountryLayout, for the course board."""
    import re
    text = open(os.path.join(HERE, "..", "..", "Assets", "Ranch", "Scripts", "CrossCountryLayout.cs")).read()
    rows = re.findall(r'new Fence\("(\w+)", ([-\d.]+)f, ([-\d.]+)f, ([-\d.]+)f', text)
    return [(float(x), float(z), float(h)) for _, x, z, h in rows]


if __name__ == "__main__":
    spots = layout()
    track = []
    for x, z, h in spots:
        a = math.radians(h)
        for d in (-14, 0, 14):
            track.append((x + d * math.sin(a), z + d * math.cos(a)))
    made = [roll_log, palisade, table, cordwood, trakehner, coop, log_stack, brush_box, water_log, feeder, cabin, ditch_rails, oxer, flower_table,
            flag_pair, start_box, finish_arch, rope, water, lambda: course_board(track, spots)] + [(lambda n=n: number(n)) for n in range(1, 13)]
    for make in made:
        clear()
        m = make()
        export([m.finish(recalc=m.name != "XcStartBox")], m.name)
