"""The strollers some of the city's walkers push (B2387): a bassinet stroller with a ribbed hood, a knitted blanket, a basket and four
wheels, in two fabrics.

    python3 -I unity/Tools/city/build_stroller.py [texture size] [samples]        (Blender's bpy module; about a minute)

Writes unity/Assets/CityLife/Art/Stroller.fbx (Stroller_navy, Stroller_sand, and the wheels Stroller_Rear and Stroller_Front apart, so
that they can turn) and Stroller_col.jpg. Origin on the ground under the middle of the handle, +z the way it is pushed. The axles
stand at the heights and places in REAR and FRONT; CityCarryBuild.Stroller holds the same numbers. CARRY_OUT=dir writes a trial copy
elsewhere. The shapes, the materials and the bake are those of build_carry_items.py beside this file.
"""
import os
import sys
if len(sys.argv) == 1: sys.argv += ['2048', '64']
HERE = os.path.dirname(os.path.abspath(__file__))
SRC = open(HERE + '/build_carry_items.py', encoding='utf-8').read()
TOOLS = SRC[:SRC.index('M = {')] + SRC[SRC.index('# ------------------------------------------------------------------ shapes'):SRC.index('# ------------------------------------------------------------------ the paper bags')]
BAKE = SRC[SRC.index('# ------------------------------------------------------------------ one object each'):].replace('Carry_Items', 'Stroller')
M = {}
exec(compile(TOOLS, 'build_carry_items.py', 'exec'))

REAR, FRONT = (0.140, 0.285), (0.090, 0.775)                                        # height (the wheel's radius too) and place along z


def cloth(name, color):
    k = Look(name, color)
    k.times(k.ramp(k.noise(700, detail=1), 0.35, 0.65, 0.80, 1.14))                 # the weave
    k.times(k.ramp(k.noise(9, detail=5), 0.35, 0.68, 0.88, 1.10))
    return k.done()


M['navy'] = cloth('navy', (0.030, 0.045, 0.095)); M['sand'] = cloth('sand', (0.37, 0.30, 0.215))
M['lining'] = cloth('lining', (0.42, 0.41, 0.38)); M['net'] = cloth('net', (0.040, 0.040, 0.042))
M['alu'] = plain('alu', (0.28, 0.285, 0.29), 0.04, 200); M['foam'] = plain('foam', (0.028, 0.027, 0.026), 0.25, 500)
M['tire'] = plain('tire', (0.032, 0.031, 0.030), 0.15, 200, 0.2); M['hub'] = plain('hub', (0.24, 0.24, 0.235), 0.05, 100, 0.1)
for name, color in (('knit_sand', (0.62, 0.58, 0.50)), ('knit_navy', (0.55, 0.40, 0.33))):
    k = Look(name, color)
    k.times(k.ramp(k.op('SINE', k.op('MULTIPLY', k.z, 420.0)), -0.8, 0.8, 0.74, 1.08))   # knitted rows
    k.times(k.ramp(k.op('SINE', k.op('MULTIPLY', k.x, 520.0)), -0.8, 0.8, 0.86, 1.06))
    k.times(k.ramp(k.noise(12, detail=4), 0.35, 0.68, 0.90, 1.06))
    M[name] = k.done()

MID, FAR, NEAR, HALF, RIM = 0.605, 0.275, 0.385, 0.185, 0.775                       # the bassinet: pivot of the hood, both ways from it, half width, rim height


def plan(a, grow=0.0, s=1.0):
    """A point of the bassinet's outline: round at the hood, squarer toward the handle."""
    c, d = math.sin(a), math.cos(a)
    if d >= 0: return (HALF * s + grow) * c, MID + (FAR * s + grow) * d
    e = 2 / 2.7
    return (HALF * s + grow) * math.copysign(abs(c) ** e, c), MID - (NEAR * s + grow) * abs(d) ** e


def skin(to, m, rows, closed=True, angle=60, flip=False):
    bm = bmesh.new(); R = [[bm.verts.new(U(*p)) for p in r] for r in rows]; n = len(rows[0])
    for A, B in zip(R, R[1:]):
        for i in range(n if closed else n - 1):
            vs = list(dict.fromkeys((A[i], A[(i + 1) % n], B[(i + 1) % n], B[i])))
            if flip: vs.reverse()
            bm.faces.new(vs)
    return add(bm, m, to, angle, clean=False)


def ring(y, s=1.0, grow=0.0, n=48, dz=0.0):
    return [(x, y, z + dz) for x, z in (plan(2 * math.pi * i / n, grow, s) for i in range(n))]


def body(color):
    p = []; rnd = random.Random(7)
    # the tub, its rim piping, and the inside down to the mattress
    skin(p, color, [ring(0.53, 0.02), ring(0.53, 0.70), ring(0.54, 0.80), ring(0.57, 0.88), ring(0.64, 0.94), ring(0.72, 0.98), ring(RIM, 1.0)], flip=True)
    skin(p, 'lining', [ring(RIM, 1.0), ring(RIM - 0.002, 0.95), ring(RIM - 0.06, 0.92), ring(RIM - 0.062, 0.02)], flip=True)
    tube(p, 'foam', ring(RIM, 1.0, n=40), 0.007, 6, True)
    tube(p, 'foam', ring(0.60, 0.92, n=40), 0.0035, 5, True)
    # the hood: cloth between four bows that turn about the rim, hollow between them, with its lining
    def bow(f, r, n=18): return [((HALF + 0.004) * r * math.cos(u), RIM + FAR * 1.03 * r * math.sin(u) * math.sin(f), MID + FAR * 1.03 * r * math.sin(u) * math.cos(f)) for u in (math.pi * i / n for i in range(n + 1))]
    last, steps = math.radians(104), 24
    def rows(r0): return [bow(last * i / steps, r0 * (1 - 0.045 * abs(math.sin(math.pi * 4 * i / steps)) ** 0.8)) for i in range(steps + 1)]
    skin(p, color, rows(1.0), closed=False); skin(p, 'lining', rows(0.975), closed=False, flip=True)
    for i in (6, 12, 18, 24): tube(p, 'foam' if i == 24 else color, bow(last * i / steps, 1.004), 0.006, 6)
    # the blanket: domed over the near half, hanging over the rim, folded back at the hood
    near = [2 * math.pi * i / 56 for i in range(56)]
    def spread(s, y, wave=0.0):
        out = []
        for a in near:
            x, z = plan(a, 0.0, 1.0); z = min(z, MID + 0.045); cz = MID - 0.16
            w = 1 + wave * math.sin(a * 11 + 1.3)
            out.append((x * s * w, y + 0.035 * (1 - s * s if s < 1 else 0), cz + (z - cz) * s * (w if z < MID else 1)))
        return out
    knit = 'knit_' + color
    skin(p, knit, [spread(0.002, RIM + 0.020), spread(0.45, RIM + 0.018), spread(0.80, RIM + 0.014), spread(0.97, RIM + 0.012), spread(1.045, RIM + 0.004), spread(1.065, RIM - 0.03, 0.006), spread(1.07, RIM - 0.075, 0.018), spread(1.075, RIM - 0.115, 0.030)])
    tube(p, 'lining', [(x, RIM + 0.026 + 0.020 * (1 - (x / 0.17) ** 2), MID + 0.040) for x in (-0.165 + 0.033 * i for i in range(11))], 0.016, 8, squash=0.7)
    # the baby asleep under it, turned away: a pillow and a knitted hat
    for m, at, size in (('lining', (0, RIM - 0.02, MID + 0.15), (0.125, 0.030, 0.085)), (knit, (0.012, RIM + 0.045, MID + 0.125), (0.062, 0.060, 0.070))):
        bm = bmesh.new(); bmesh.ops.create_uvsphere(bm, u_segments=20, v_segments=12, radius=1)
        for v in bm.verts: v.co = U(at[0] + v.co.x * size[0], at[1] + v.co.z * size[1], at[2] + v.co.y * size[2])
        add(bm, m, p, 60, clean=False)
    # the frame: a long tube each side from the handle to the front wheel, a rear leg, cross tubes
    for s in (-1, 1):
        tube(p, 'alu', [(s * 0.235, 1.005, 0.018), (s * 0.240, 0.975, 0.045), (s * 0.236, 0.60, 0.385), (s * 0.215, 0.215, FRONT[1] - 0.045), (s * 0.205, 0.190, FRONT[1] - 0.015)], 0.0125, 10)
        tube(p, 'alu', [(s * 0.237, 0.63, 0.355), (s * 0.240, 0.34, 0.305), (s * 0.240, REAR[0], REAR[1])], 0.0115, 10)
        box(p, 'foam', (s * 0.212, 0.615, 0.375), (0.060, 0.050, 0.060), 0.010, 2)          # holds the bassinet
        for q in (-0.026, 0.026): box(p, 'hub', (s * 0.205 + q, 0.135, FRONT[1] + 0.002), (0.008, 0.115, 0.028), 0.003, 1)
        tube(p, 'hub', [(s * 0.205, 0.185, FRONT[1] - 0.008), (s * 0.205, 0.215, FRONT[1] - 0.014)], 0.019, 12)
        box(p, 'hub', (s * 0.205, 0.189, FRONT[1] - 0.002), (0.062, 0.010, 0.034), 0.003, 1)
    tube(p, 'foam', [(-0.235, 1.005, 0.018), (-0.222, 1.020, 0.004), (-0.20, 1.025, 0), (0.20, 1.025, 0), (0.222, 1.020, 0.004), (0.235, 1.005, 0.018)], 0.0165, 12)
    tube(p, 'alu', [(-0.27, REAR[0], REAR[1]), (0.27, REAR[0], REAR[1])], 0.009, 8)
    tube(p, 'alu', [(-0.222, 0.335, 0.645), (0.222, 0.335, 0.645)], 0.009, 8)
    tube(p, 'foam', [(-0.235, 0.215, 0.292), (0.235, 0.215, 0.292)], 0.011, 8)                # the brake bar
    # the basket: net cloth hung between the tubes, with a folded blanket in it
    def tray(y, w, z0, z1): return [(-w, y, z0), (0, y, z0), (w, y, z0), (w, y, (z0 + z1) / 2), (w, y, z1), (0, y, z1), (-w, y, z1), (-w, y, (z0 + z1) / 2)]
    skin(p, 'net', [tray(0.345, 0.215, 0.305, 0.655), tray(0.27, 0.205, 0.315, 0.645), tray(0.235, 0.185, 0.335, 0.63), tray(0.232, 0.01, 0.47, 0.48)], flip=True, angle=50)
    skin(p, 'net', [tray(0.345, 0.212, 0.308, 0.652), tray(0.27, 0.202, 0.318, 0.642), tray(0.240, 0.182, 0.338, 0.627), tray(0.238, 0.01, 0.47, 0.48)], angle=50)
    tube(p, 'foam', tray(0.345, 0.215, 0.305, 0.655), 0.005, 6, True)
    for i in range(3): box(p, ('lining', knit, 'lining')[i], (-0.03, 0.262 + i * 0.030, 0.47), (0.25, 0.028, 0.20), 0.012, 3)
    return p


def wheels(at, xs, wide, spokes):
    p = []; r, z = at; n = 30
    for x in xs:
        circle = lambda q, d=0.0: [(x + d, r + q * math.cos(a), z + q * math.sin(a)) for a in (2 * math.pi * i / n for i in range(n))]
        # the tire: a flat tread with round shoulders
        h = wide / 2; prof = [(r - 0.026, -h * 0.75), (r - 0.010, -h), (r - 0.002, -h * 0.65), (r, 0), (r - 0.002, h * 0.65), (r - 0.010, h), (r - 0.026, h * 0.75)]
        skin(p, 'tire', [circle(q, d) for q, d in prof], angle=50, flip=True)
        skin(p, 'hub', [circle(r - 0.026, h * 0.75), circle(r - 0.032, h * 0.45), circle(r - 0.032, -h * 0.45), circle(r - 0.026, -h * 0.75)], angle=40, flip=True)
        for i in range(spokes):
            a = 2 * math.pi * i / spokes
            for b in (-0.16, 0.16): tube(p, 'hub', [(x, r + 0.012 * math.cos(a), z + 0.012 * math.sin(a)), (x, r + (r - 0.028) * math.cos(a + b), z + (r - 0.028) * math.sin(a + b))], 0.005, 6)
        tube(p, 'hub', [(x - h * 0.9, r, z), (x + h * 0.9, r, z)], 0.019, 14)
        tube(p, 'alu', [(x - h * 1.1, r, z), (x + h * 1.1, r, z)], 0.008, 8)
    return p


groups = {'Stroller_navy': body('navy'), 'Stroller_sand': body('sand'), 'Stroller_Rear': wheels(REAR, (-0.27, 0.27), 0.042, 5), 'Stroller_Front': wheels(FRONT, (-0.205, 0.205), 0.030, 5)}
exec(compile(BAKE, 'build_carry_items.py', 'exec'))
