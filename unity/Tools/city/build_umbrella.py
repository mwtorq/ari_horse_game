"""The umbrellas the city's walkers put up in the rain (B2503): eight steel ribs under taut cloth with a scalloped edge, a steel
shaft and a hooked wooden handle, in four colors.

    python3 -I unity/Tools/city/build_umbrella.py [texture size] [samples]        (Blender's bpy module; under a minute)

Writes unity/Assets/CityLife/Art/Umbrella.fbx (Umbrella_black, _navy, _wine and _green) and Umbrella_col.jpg. Origin where the hand
holds the handle, +y up the shaft; 1.04 m across. CARRY_OUT=dir writes a trial copy elsewhere. The shapes, the materials and the
bake are those of build_carry_items.py beside this file.
"""
import os
import sys
if len(sys.argv) == 1: sys.argv += ['1024', '64']
HERE = os.path.dirname(os.path.abspath(__file__))
SRC = open(HERE + '/build_carry_items.py', encoding='utf-8').read()
TOOLS = SRC[:SRC.index('M = {')] + SRC[SRC.index('# ------------------------------------------------------------------ shapes'):SRC.index('# ------------------------------------------------------------------ the paper bags')]
BAKE = SRC[SRC.index('# ------------------------------------------------------------------ one object each'):].replace('Carry_Items', 'Umbrella')
M = {}
exec(compile(TOOLS, 'build_carry_items.py', 'exec'))

RIM, TOP, DROP, RIBS = 0.52, 0.735, 0.205, 8


def cloth(name, color):
    k = Look(name, color)
    k.times(k.ramp(k.noise(900, detail=1), 0.35, 0.65, 0.90, 1.06))                 # the weave
    k.times(k.ramp(k.noise(6, detail=5), 0.35, 0.68, 0.90, 1.08))
    turn = k.op('PINGPONG', k.op('ADD', k.op('ARCTAN2', k.x, k.z), 2 * math.pi), math.pi / RIBS)
    k.line(turn, 0.0, 0.016, 0.62)                                                  # the seams over the ribs
    r = k.op('SQRT', k.op('ADD', k.op('MULTIPLY', k.x, k.x), k.op('MULTIPLY', k.z, k.z)))
    k.line(r, 0.035, 0.004, 0.6)                                                    # the cap at the top
    return k.done()


for name, color in (('black', (0.016, 0.016, 0.018)), ('navy', (0.022, 0.034, 0.085)), ('wine', (0.150, 0.016, 0.024)), ('green', (0.030, 0.078, 0.048))): M[name] = cloth(name, color)
M['steel'] = plain('steel', (0.30, 0.305, 0.31), 0.05, 200); M['wood'] = plain('wood', (0.16, 0.072, 0.030), 0.18, 60, 0.15); M['tip'] = plain('tip', (0.05, 0.05, 0.052))


def at(s, a, out=0.0):
    """A point of the cloth: s from the top to the rim, a around it. Flat between the ribs, and its edge cut in a shallow arc."""
    step = 2 * math.pi / RIBS; off = (a + step / 2) % step - step / 2; u = 1 - abs(off) / (step / 2)       # 0 on a rib, 1 halfway
    u = 1 - u
    flat = math.cos(step / 2) / math.cos(step / 2 - abs(off)); s2 = s * (1 - 0.040 * (1 - (1 - u) ** 2) * s ** 3)
    r = RIM * s2 * flat * (1 - 0.018 * math.sin(math.pi * u / 2) * s)
    return r * math.sin(a), TOP - DROP * s2 ** 1.9 - 0.006 * u * s + out, r * math.cos(a)


def skin(to, m, rows, flip):
    bm = bmesh.new(); R = [[bm.verts.new(U(*p)) for p in r] for r in rows]; n = len(rows[0])
    for A, B in zip(R, R[1:]):
        for i in range(n):
            vs = list(dict.fromkeys((A[i], A[(i + 1) % n], B[(i + 1) % n], B[i])))
            if flip: vs.reverse()
            bm.faces.new(vs)
    return add(bm, m, to, 80, clean=False)


def umbrella(color):
    p = []; n = RIBS * 4; S = (0.03, 0.25, 0.5, 0.75, 0.92, 1.0)
    for flip, out in ((False, 0.0), (True, -0.003)): skin(p, color, [[at(s, 2 * math.pi * i / n, out) for i in range(n)] for s in S], flip)
    for i in range(RIBS):
        a = 2 * math.pi * i / RIBS
        tube(p, 'steel', [at(s, a, -0.006) for s in (0.03, 0.4, 0.75, 1.0)], 0.0022, 4)
        x, y, z = at(0.5, a, -0.008); tube(p, 'steel', [(0.012 * math.sin(a), 0.575, 0.012 * math.cos(a)), (x, y, z)], 0.0022, 4)
        x, y, z = at(1.0, a, -0.006); tube(p, 'tip', [(x * 0.985, y + 0.002, z * 0.985), (x * 1.018, y - 0.008, z * 1.018)], 0.0042, 5)
    tube(p, 'steel', [(0, 0.05, 0), (0, TOP + 0.005, 0)], 0.0055, 8)
    tube(p, 'tip', [(0, 0.555, 0), (0, 0.595, 0)], 0.0125, 8); tube(p, 'tip', [(0, TOP - 0.022, 0), (0, TOP + 0.006, 0)], 0.016, 10)
    tube(p, 'steel', [(0, TOP, 0), (0, TOP + 0.062, 0)], 0.0045, 6)
    tube(p, 'wood', [(0, 0.062, 0), (0, 0.050, 0), (0, -0.045, 0)] + [(0, -0.072 - 0.030 * math.sin(q), 0.030 - 0.030 * math.cos(q)) for q in (math.pi * k / 7 for k in range(8))] + [(0, -0.055, 0.060)], 0.0105, 9)
    return p


groups = {'Umbrella_' + c: umbrella(c) for c in ('black', 'navy', 'wine', 'green')}
exec(compile(BAKE, 'build_carry_items.py', 'exec'))
