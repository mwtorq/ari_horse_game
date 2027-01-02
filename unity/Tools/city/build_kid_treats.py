"""What some of the children on the city's sidewalks carry (B2513): a balloon on a string, red, yellow or blue, and an ice cream cone.

    python3 -I unity/Tools/city/build_kid_treats.py [texture size] [samples]        (Blender's bpy module; about 20 seconds)

Writes unity/Assets/CityLife/Art/Kid_Treats.fbx (Treat_red, _yellow, _blue and _cone) and Kid_Treats_col.jpg. A balloon's origin is its
knot, +y up; the cone's is where the hand holds it. The string is a thin tube that CityCarryBuild makes and CityBalloon stretches.
CARRY_OUT=dir writes a trial copy elsewhere. The shapes, the materials and the bake are those of build_carry_items.py beside this file.
"""
import os
import sys
if len(sys.argv) == 1: sys.argv += ['512', '64']
HERE = os.path.dirname(os.path.abspath(__file__))
SRC = open(HERE + '/build_carry_items.py', encoding='utf-8').read()
TOOLS = SRC[:SRC.index('M = {')] + SRC[SRC.index('# ------------------------------------------------------------------ shapes'):SRC.index('# ------------------------------------------------------------------ the paper bags')]
BAKE = SRC[SRC.index('# ------------------------------------------------------------------ one object each'):].replace('Carry_Items', 'Kid_Treats').replace('Carry_cup', 'Treat_cone')
M = {}
exec(compile(TOOLS, 'build_carry_items.py', 'exec'))


def rubber(name, color, thin):
    """Blown-up latex: deep color at the neck and the crown, where it is thick, and lighter round the middle, where the light comes through."""
    k = Look(name, color)
    k.mix(k.op('MULTIPLY', k.ramp(k.y, 0.03, 0.12, 0.0, 1.0), k.ramp(k.y, 0.22, 0.345, 1.0, 0.15)), thin)
    k.times(k.ramp(k.noise(9), 0.35, 0.65, 0.95, 1.04))
    return k.done()


def waffle():
    k = Look('waffle', (0.52, 0.285, 0.105))
    k.times(k.ramp(k.noise(70, detail=5), 0.35, 0.65, 0.82, 1.12))
    turn = k.op('MULTIPLY', k.op('ARCTAN2', k.x, k.z), 0.022)
    for s in (1, -1):                                                              # two sets of ridges that cross
        v = k.op('PINGPONG', k.op('ADD', k.op('ADD', k.op('MULTIPLY', turn, s), k.op('MULTIPLY', k.y, 0.55)), 1.0), 0.0058)
        k.line(v, 0.0, 0.0017, 0.60)
    return k.done()


def cream(name, color, fleck, much):
    k = Look(name, color)
    k.times(k.ramp(k.noise(60, detail=6), 0.35, 0.65, 0.90, 1.05))
    k.mix(k.ramp(k.noise(330, detail=1), 0.70 - much, 0.73 - much, 0.0, 0.8), fleck)
    return k.done()


M['red'] = rubber('red', (0.34, 0.010, 0.014), (0.56, 0.022, 0.024)); M['yellow'] = rubber('yellow', (0.58, 0.29, 0.010), (0.80, 0.50, 0.035)); M['blue'] = rubber('blue', (0.012, 0.060, 0.30), (0.030, 0.145, 0.52))
M['waffle'] = waffle(); M['vanilla'] = cream('vanilla', (0.80, 0.66, 0.42), (0.10, 0.06, 0.03), 0.0); M['berry'] = cream('berry', (0.66, 0.22, 0.24), (0.34, 0.03, 0.05), 0.04)


def balloon(color):
    p = []
    R = 0.137
    prof = [(0.0065, 0.004), (0.007, 0.010), (0.016, 0.022)]                       # the neck, then a pear that is roundest above its middle
    for i in range(1, 15):
        q = math.pi * (0.13 + 0.87 * i / 14)
        r = R * math.sin(q) * (1 - 0.13 * max(0.0, math.cos(q)) ** 1.5)
        prof.append((max(r, 0.0) if i < 14 else 0.0, 0.192 - 0.152 * math.cos(q) * (1.10 if q < math.pi / 2 else 1.0)))
    lathe(p, color, prof, 24)
    lathe(p, color, [(0.0, 0.001), (0.0065, 0.003), (0.0055, 0.006), (0.0062, 0.0)], 10)
    lathe(p, color, [(0.003, 0.0), (0.0125, -0.014), (0.0118, -0.0145), (0.002, -0.002)], 12)     # the lip below the knot
    return p


def cone():
    p = []
    lathe(p, 'waffle', [(0, -0.062), (0.004, -0.060), (0.0262, 0.052), (0.0275, 0.0535), (0.0255, 0.054), (0.022, 0.046)], 24)
    import random
    rnd = random.Random(12)
    def scoop(m, y, r, skirt):
        bm = bmesh.new(); bmesh.ops.create_uvsphere(bm, u_segments=22, v_segments=12, radius=r)
        for v in bm.verts:
            a = math.atan2(v.co.y, v.co.x); s = v.co.z / r
            bump = 1 + 0.03 * math.sin(3 * a + y * 90) * (1 - s * s) + 0.02 * math.sin(7 * a + 1.3 + 4 * s)
            if s < -0.15: bump += skirt * (0.7 + 0.3 * math.sin(6 * a + y * 50)) * (1 if s > -0.75 else 0.4)      # the ragged foot the scoop leaves
            v.co = Vector((v.co.x * bump, v.co.y * bump, v.co.z * (0.92 if s > 0 else 0.8)))
        bmesh.ops.translate(bm, vec=U(0, y, 0), verts=bm.verts)
        add(bm, m, p, 70)
    scoop('vanilla', 0.068, 0.0285, 0.13)
    scoop('berry', 0.103, 0.0255, 0.14)
    return p


groups = {'Treat_red': balloon('red'), 'Treat_yellow': balloon('yellow'), 'Treat_blue': balloon('blue'), 'Treat_cone': cone()}
exec(compile(BAKE, 'build_carry_items.py', 'exec'))
