"""New York city view for the opening's apartment window (B690): a dusk skyline built from our own simple
buildings (no real building's likeness): brownstone walk-ups with fire escapes and rooftop water towers across
the street, brick lofts behind them, and far off a skyline of setback towers, a needle-crowned tower and glass
towers. Rendered in Blender (Cycles) under a CC0 Poly Haven dusk sky.

  python3 -I build_nyc_view.py -- <sky.hdr> <textures dir> <out.jpg> [samples=48] [width=2048]

<textures dir> holds Poly Haven CC0 diffuse maps red_brick_03.jpg, brick_wall_10.jpg, concrete_wall_006.jpg,
beige_wall_001.jpg (1k). Sky: belfast_sunset_puresky (2k hdr). Copy the result to Art/Textures/Apt_CityView_col.jpg
as it is: the windows are lit in the shader (about one in eight, warm and a few cool), so no light_windows.py.
"""
import sys, math, random
import bpy

a = sys.argv[sys.argv.index('--') + 1:]
SKY, TEX, OUT = a[0], a[1], a[2]
SAMPLES = int(a[3]) if len(a) > 3 else 48
WIDTH = int(a[4]) if len(a) > 4 else 2048
rnd = random.Random(11)

bpy.ops.wm.read_factory_settings(use_empty=True)
sc = bpy.context.scene
EYE = 40.0                                   # twelfth floor
HAZE = (0.42, 0.37, 0.45)                    # dusk air toward the horizon

# ------------------------------------------------------------------ materials

def node(nt, kind, **kw):
    n = nt.nodes.new(kind)
    for k, v in kw.items():
        setattr(n, k, v)
    return n

def facade(name, tex, tint, floor_h, cell_w, lit, glass=False, tex_scale=0.5):
    """Wall texture (box-projected, metres) with a grid of windows: dark glass, about `lit` of them lit."""
    m = bpy.data.materials.new(name); m.use_nodes = True
    nt = m.node_tree; nt.nodes.clear(); L = nt.links.new
    outn = node(nt, 'ShaderNodeOutputMaterial')
    geo = node(nt, 'ShaderNodeNewGeometry')
    xyz = node(nt, 'ShaderNodeSeparateXYZ'); L(geo.outputs['Position'], xyz.inputs[0])
    # Along-the-wall coordinate for axis-aligned boxes: x + y (one of them is constant on each face).
    u = node(nt, 'ShaderNodeMath', operation='ADD'); L(xyz.outputs[0], u.inputs[0]); L(xyz.outputs[1], u.inputs[1])
    def cell(src, size):
        d = node(nt, 'ShaderNodeMath', operation='DIVIDE'); L(src, d.inputs[0]); d.inputs[1].default_value = size
        f = node(nt, 'ShaderNodeMath', operation='FRACT'); L(d.outputs[0], f.inputs[0])
        fl = node(nt, 'ShaderNodeMath', operation='FLOOR'); L(d.outputs[0], fl.inputs[0])
        return f.outputs[0], fl.outputs[0]
    fu, iu = cell(u.outputs[0], cell_w)
    fv, iv = cell(xyz.outputs[2], floor_h)
    def band(src, lo, hi):
        g = node(nt, 'ShaderNodeMath', operation='GREATER_THAN'); L(src, g.inputs[0]); g.inputs[1].default_value = lo
        l = node(nt, 'ShaderNodeMath', operation='LESS_THAN'); L(src, l.inputs[0]); l.inputs[1].default_value = hi
        mm = node(nt, 'ShaderNodeMath', operation='MULTIPLY'); L(g.outputs[0], mm.inputs[0]); L(l.outputs[0], mm.inputs[1])
        return mm.outputs[0]
    wu = band(fu, 0.12, 0.88) if glass else band(fu, 0.21, 0.79)
    wv = band(fv, 0.10, 0.92) if glass else band(fv, 0.28, 0.83)
    win = node(nt, 'ShaderNodeMath', operation='MULTIPLY'); L(wu, win.inputs[0]); L(wv, win.inputs[1])
    # Not the ground floor's shop fronts, and no windows on the roof (normal z).
    nz = node(nt, 'ShaderNodeSeparateXYZ'); L(geo.outputs['Normal'], nz.inputs[0])
    side = node(nt, 'ShaderNodeMath', operation='LESS_THAN'); L(nz.outputs[2], side.inputs[0]); side.inputs[1].default_value = 0.5
    win2 = node(nt, 'ShaderNodeMath', operation='MULTIPLY'); L(win.outputs[0], win2.inputs[0]); L(side.outputs[0], win2.inputs[1])
    # Which windows are lit: white noise per cell (and per building).
    oi = node(nt, 'ShaderNodeObjectInfo')
    cv = node(nt, 'ShaderNodeCombineXYZ'); L(iu, cv.inputs[0]); L(iv, cv.inputs[1]); L(oi.outputs['Random'], cv.inputs[2])
    wn = node(nt, 'ShaderNodeTexWhiteNoise', noise_dimensions='3D'); L(cv.outputs[0], wn.inputs['Vector'])
    on = node(nt, 'ShaderNodeMath', operation='LESS_THAN'); L(wn.outputs['Value'], on.inputs[0]); on.inputs[1].default_value = lit
    lit_m = node(nt, 'ShaderNodeMath', operation='MULTIPLY'); L(on.outputs[0], lit_m.inputs[0]); L(win2.outputs[0], lit_m.inputs[1])
    warmth = node(nt, 'ShaderNodeValToRGB'); L(wn.outputs['Color'], warmth.inputs[0])
    el = warmth.color_ramp.elements
    el[0].color = (1.0, 0.62, 0.30, 1); el[1].color = (1.0, 0.80, 0.55, 1)
    el.new(0.85).color = (1.0, 0.80, 0.55, 1); el.new(0.86).color = (0.80, 0.88, 1.0, 1)   # a few cool office lights
    # Wall.
    # World position in metres (object coordinates would stretch one tile over a whole scaled cube).
    mp = node(nt, 'ShaderNodeMapping'); L(geo.outputs['Position'], mp.inputs[0]); mp.inputs['Scale'].default_value = (tex_scale,) * 3
    img = node(nt, 'ShaderNodeTexImage', projection='BOX', projection_blend=0.2)
    img.image = bpy.data.images.load(f'{TEX}/{tex}.jpg', check_existing=True); L(mp.outputs[0], img.inputs[0])
    # Seen from 60 m and more, single bricks are far below a pixel: keep only the wall's colour and patches
    # (full-size mortar lines alias into stripes).
    if img.image.size[0] > 128:
        img.image.scale(128, 128)
    tintn = node(nt, 'ShaderNodeMixRGB', blend_type='MULTIPLY'); tintn.inputs[0].default_value = 1.0
    L(img.outputs[0], tintn.inputs[1]); tintn.inputs[2].default_value = (*tint, 1)
    # Stone sills under and lintels over each window row (not on glass towers).
    def under(bv):
        m2 = node(nt, 'ShaderNodeMath', operation='MULTIPLY'); L(bv, m2.inputs[0]); L(band(fu, 0.18, 0.82), m2.inputs[1])
        return m2.outputs[0]
    sill = under(band(fv, 0.235, 0.28)) if not glass else None
    lint = under(band(fv, 0.82, 0.86)) if not glass else None
    wallc = weathered(nt, tintn.outputs[0], geo, xyz, oi)
    if sill is not None:
        sm = node(nt, 'ShaderNodeMixRGB', blend_type='MIX'); L(sill, sm.inputs[0]); L(wallc, sm.inputs[1])
        sm.inputs[2].default_value = (0.30, 0.28, 0.25, 1)
        lm = node(nt, 'ShaderNodeMixRGB', blend_type='MIX'); L(lint, lm.inputs[0]); L(sm.outputs[0], lm.inputs[1])
        lm.inputs[2].default_value = (0.30, 0.27, 0.24, 1)
        wallc = lm.outputs[0]
    wall = node(nt, 'ShaderNodeBsdfPrincipled'); L(wallc, wall.inputs['Base Color'])
    wall.inputs['Roughness'].default_value = 0.85 if not glass else 0.25
    if glass:
        wall.inputs['Metallic'].default_value = 0.6
    pane = node(nt, 'ShaderNodeBsdfPrincipled')
    # Unlit panes: dark glass, some with blinds or curtains half drawn.
    pc = node(nt, 'ShaderNodeValToRGB'); L(wn.outputs['Color'], pc.inputs[0])
    pc.color_ramp.elements[0].color = (0.02, 0.025, 0.035, 1); pc.color_ramp.elements[1].color = (0.055, 0.047, 0.04, 1)
    L(pc.outputs[0], pane.inputs['Base Color'])
    pane.inputs['Roughness'].default_value = 0.3
    pane.inputs['Specular IOR Level'].default_value = 0.25     # dusty old glass: less of the bright sky
    em = node(nt, 'ShaderNodeEmission'); L(warmth.outputs[0], em.inputs['Color'])
    # Lamps differ room to room: 0.35 to 1.15.
    st = node(nt, 'ShaderNodeMapRange'); L(wn.outputs['Color'], st.inputs['Value'])
    st.inputs['To Min'].default_value = 0.35; st.inputs['To Max'].default_value = 1.15
    L(st.outputs['Result'], em.inputs['Strength'])
    s1 = node(nt, 'ShaderNodeMixShader'); L(win2.outputs[0], s1.inputs[0]); L(wall.outputs[0], s1.inputs[1]); L(pane.outputs[0], s1.inputs[2])
    lit_out = lit_m.outputs[0]
    if not glass:
        # Painted window frames and a meeting rail (double-hung sash) round each pane; the frame colour is
        # one per building: off-white, dark green or oxblood.
        ip = node(nt, 'ShaderNodeMath', operation='MULTIPLY'); L(band(fu, 0.26, 0.74), ip.inputs[0]); L(band(fv, 0.32, 0.79), ip.inputs[1])
        rail = node(nt, 'ShaderNodeMath', operation='SUBTRACT'); L(ip.outputs[0], rail.inputs[0]); L(band(fv, 0.545, 0.575), rail.inputs[1])
        inner = node(nt, 'ShaderNodeMath', operation='MAXIMUM'); L(rail.outputs[0], inner.inputs[0]); inner.inputs[1].default_value = 0.0
        frame = node(nt, 'ShaderNodeMath', operation='SUBTRACT'); L(win2.outputs[0], frame.inputs[0]); L(inner.outputs[0], frame.inputs[1])
        fc = node(nt, 'ShaderNodeValToRGB'); L(oi.outputs['Random'], fc.inputs[0]); fe = fc.color_ramp.elements
        fc.color_ramp.interpolation = 'CONSTANT'
        fe[0].color = (0.33, 0.31, 0.28, 1); fe[1].position = 0.55; fe[1].color = (0.05, 0.08, 0.06, 1)
        fe.new(0.8).color = (0.20, 0.06, 0.05, 1)
        fb = node(nt, 'ShaderNodeBsdfPrincipled'); L(fc.outputs[0], fb.inputs['Base Color']); fb.inputs['Roughness'].default_value = 0.6
        sf = node(nt, 'ShaderNodeMixShader'); L(frame.outputs[0], sf.inputs[0]); L(s1.outputs[0], sf.inputs[1]); L(fb.outputs[0], sf.inputs[2])
        s1 = sf
        lm2 = node(nt, 'ShaderNodeMath', operation='MULTIPLY'); L(lit_m.outputs[0], lm2.inputs[0]); L(inner.outputs[0], lm2.inputs[1])
        lit_out = lm2.outputs[0]
    s2 = node(nt, 'ShaderNodeMixShader'); L(lit_out, s2.inputs[0]); L(s1.outputs[0], s2.inputs[1]); L(em.outputs[0], s2.inputs[2])
    hazed(nt, s2.outputs[0], outn)
    return m

def weathered(nt, col, geo, xyz, oi):
    """Makes a wall less flat: each building a little lighter or darker, broad grime patches, rain streaks
    running down, darker toward the street (less sky reaches it) and in corners (ambient occlusion)."""
    L = nt.links.new
    def mul(a, b):
        m = node(nt, 'ShaderNodeMixRGB', blend_type='MULTIPLY'); m.inputs[0].default_value = 1.0
        L(a, m.inputs[1]); L(b, m.inputs[2]) if not isinstance(b, tuple) else None
        if isinstance(b, tuple): m.inputs[2].default_value = b
        return m.outputs[0]
    def ramp(src, lo, hi, a=0.0, b=1.0):
        r = node(nt, 'ShaderNodeMapRange'); L(src, r.inputs['Value'])
        r.inputs['From Min'].default_value = a; r.inputs['From Max'].default_value = b
        r.inputs['To Min'].default_value = lo; r.inputs['To Max'].default_value = hi
        return r.outputs['Result']
    def tone(v):
        c = node(nt, 'ShaderNodeCombineColor'); L(v, c.inputs[0]); L(v, c.inputs[1]); L(v, c.inputs[2])
        return c.outputs[0]
    # Per building: 0.78 to 1.15.
    col = mul(col, tone(ramp(oi.outputs['Random'], 0.7, 1.2)))
    # Grime patches, a few metres across.
    n1 = node(nt, 'ShaderNodeTexNoise'); L(geo.outputs['Position'], n1.inputs['Vector'])
    n1.inputs['Scale'].default_value = 0.08; n1.inputs['Detail'].default_value = 4.0
    col = mul(col, tone(ramp(n1.outputs['Fac'], 0.55, 1.18, 0.32, 0.68)))
    # Rain streaks: noise stretched up the wall.
    mp = node(nt, 'ShaderNodeMapping'); L(geo.outputs['Position'], mp.inputs['Vector'])
    mp.inputs['Scale'].default_value = (0.35, 0.35, 0.02)
    n2 = node(nt, 'ShaderNodeTexNoise'); L(mp.outputs[0], n2.inputs['Vector'])
    n2.inputs['Scale'].default_value = 1.0; n2.inputs['Detail'].default_value = 2.0
    col = mul(col, tone(ramp(n2.outputs['Fac'], 0.62, 1.08, 0.36, 0.64)))
    # Darker toward the street: 0.55 at the ground, full from about 30 m up.
    col = mul(col, tone(ramp(xyz.outputs[2], 0.55, 1.0, 0.0, 30.0)))
    # Corners and under cornices.
    ao = node(nt, 'ShaderNodeAmbientOcclusion'); ao.inputs['Distance'].default_value = 4.0; ao.samples = 8
    L(col, ao.inputs['Color'])
    return mul(ao.outputs['Color'], tone(ramp(ao.outputs['AO'], 0.55, 1.0)))

def hazed(nt, shader_out, outn):
    """Fades a surface toward the dusk haze with distance (cheap aerial perspective)."""
    L = nt.links.new
    cd = node(nt, 'ShaderNodeCameraData')
    d = node(nt, 'ShaderNodeMath', operation='DIVIDE'); L(cd.outputs['View Distance'], d.inputs[0]); d.inputs[1].default_value = -1000.0
    e = node(nt, 'ShaderNodeMath', operation='EXPONENT'); L(d.outputs[0], e.inputs[0])
    f = node(nt, 'ShaderNodeMath', operation='SUBTRACT'); f.inputs[0].default_value = 0.92; L(e.outputs[0], f.inputs[1])
    c = node(nt, 'ShaderNodeClamp'); L(f.outputs[0], c.inputs[0])
    hz = node(nt, 'ShaderNodeEmission'); hz.inputs['Color'].default_value = (*HAZE, 1); hz.inputs['Strength'].default_value = 1.0
    mix = node(nt, 'ShaderNodeMixShader'); L(c.outputs[0], mix.inputs[0]); L(shader_out, mix.inputs[1]); L(hz.outputs[0], mix.inputs[2])
    L(mix.outputs[0], outn.inputs['Surface'])

def plain(name, col, rough=0.8, metal=0.0):
    m = bpy.data.materials.new(name); m.use_nodes = True
    nt = m.node_tree; nt.nodes.clear()
    outn = node(nt, 'ShaderNodeOutputMaterial')
    b = node(nt, 'ShaderNodeBsdfPrincipled')
    b.inputs['Base Color'].default_value = (*col, 1); b.inputs['Roughness'].default_value = rough
    b.inputs['Metallic'].default_value = metal
    ao = node(nt, 'ShaderNodeAmbientOcclusion'); ao.inputs['Distance'].default_value = 3.0; ao.samples = 8
    ao.inputs['Color'].default_value = (*col, 1)
    mm = node(nt, 'ShaderNodeMixRGB', blend_type='MULTIPLY'); mm.inputs[0].default_value = 1.0
    nt.links.new(ao.outputs['Color'], mm.inputs[1]); nt.links.new(ao.outputs['AO'], mm.inputs[2])
    nt.links.new(mm.outputs[0], b.inputs['Base Color'])
    hazed(nt, b.outputs[0], outn)
    return m

M_BROWN = facade('brownstone', 'brick_wall_10', (0.50, 0.36, 0.30), 3.3, 2.4, 0.15)
M_RED = facade('redbrick', 'brick_wall_10', (0.75, 0.55, 0.48), 3.2, 2.2, 0.13)
M_LOFT = facade('loft', 'brick_wall_10', (0.55, 0.47, 0.42), 3.6, 2.8, 0.12)
M_STONE = facade('limestone', 'beige_wall_001', (0.72, 0.66, 0.58), 3.6, 2.6, 0.12, tex_scale=0.08)
M_CONC = facade('concrete', 'concrete_wall_006', (0.62, 0.60, 0.58), 3.5, 2.4, 0.10, tex_scale=0.1)
M_GLASS = facade('glass', 'concrete_wall_006', (0.20, 0.25, 0.32), 3.8, 1.6, 0.09, glass=True, tex_scale=0.1)
M_ROOF = plain('roof', (0.07, 0.065, 0.06), 0.9)
ROOFS = [M_ROOF, plain('gravel', (0.15, 0.14, 0.13), 0.95), plain('silver', (0.30, 0.30, 0.31), 0.5, 0.3),
         plain('tarpatch', (0.045, 0.045, 0.05), 0.8)]
FACADES = [M_BROWN, M_RED, M_LOFT, M_STONE, M_CONC]
M_TRIM = plain('trim', (0.17, 0.15, 0.13), 0.8)
M_IRON = plain('iron', (0.025, 0.025, 0.025), 0.5, 0.7)
M_WOOD = [plain(f'stave{i}', (0.13 + 0.03 * i, 0.10 + 0.02 * i, 0.08 + 0.015 * i), 0.9) for i in range(3)]
M_STREET = plain('street', (0.05, 0.05, 0.055), 0.6)

# ------------------------------------------------------------------ geometry helpers

CUBES = {}
def cube(loc, scale, m, rot=(0, 0, 0)):
    """A unit cube object sharing one mesh per material (bpy.data, not bpy.ops: thousands of parts)."""
    me = CUBES.get(m.name)
    if me is None:
        me = bpy.data.meshes.new('cube_' + m.name)
        v = [(x, y, z) for x in (-0.5, 0.5) for y in (-0.5, 0.5) for z in (-0.5, 0.5)]
        f = [(0, 1, 3, 2), (4, 6, 7, 5), (0, 4, 5, 1), (2, 3, 7, 6), (0, 2, 6, 4), (1, 5, 7, 3)]
        me.from_pydata(v, [], f); me.materials.append(m); CUBES[m.name] = me
    o = bpy.data.objects.new('part', me)
    o.location, o.scale, o.rotation_euler = loc, scale, rot
    sc.collection.objects.link(o)
    return o

def box(x0, y0, z0, x1, y1, z1, m):
    return cube(((x0 + x1) / 2, (y0 + y1) / 2, (z0 + z1) / 2), (x1 - x0, y1 - y0, z1 - z0), m)

def roof_cap(x0, y0, x1, y1, z, m=None):
    box(x0 + 0.05, y0 + 0.05, z, x1 - 0.05, y1 - 0.05, z + 0.05, m or M_ROOF)

M_CHIMNEY = plain('chimney', (0.24, 0.12, 0.09), 0.9)   # plain brick, no windows

def block(x0, y0, x1, y1, h, m, cornice=True):
    """One part of a building: walls, a roof of its own (tar, gravel, silver coat), a parapet of its own height,
    and roof clutter: a stair bulkhead, air-handling boxes, chimneys, an antenna, sometimes a penthouse."""
    w, d = x1 - x0, y1 - y0
    box(x0, y0, 0, x1, y1, h, m)
    roof_cap(x0, y0, x1, y1, h, rnd.choice(ROOFS))
    bx, by = x0 + w * rnd.uniform(0.2, 0.7), y0 + d * rnd.uniform(0.3, 0.7)
    box(bx, by, h, bx + min(4.0, w * 0.3), by + min(3.5, d * 0.3), h + 3.0, m)
    roof_cap(bx, by, bx + min(4.0, w * 0.3), by + min(3.5, d * 0.3), h + 3.0)
    for _ in range(rnd.randint(0, 3)):
        ax, ay = x0 + w * rnd.uniform(0.1, 0.85), y0 + d * rnd.uniform(0.1, 0.85)
        box(ax, ay, h, ax + rnd.uniform(1.0, 2.5), ay + rnd.uniform(1.0, 2.0), h + rnd.uniform(0.8, 1.6), M_TRIM)
    for _ in range(rnd.randint(0, 3)):
        cx = x0 + w * rnd.choice([0.06, 0.94]) + rnd.uniform(-0.3, 0.3); cy = y0 + d * rnd.uniform(0.2, 0.9)
        box(cx - 0.4, cy - 0.3, h, cx + 0.4, cy + 0.3, h + rnd.uniform(1.2, 2.4), M_CHIMNEY)
    if rnd.random() < 0.3:
        ax, ay = x0 + w * rnd.uniform(0.2, 0.8), y0 + d * rnd.uniform(0.2, 0.8)
        box(ax - 0.04, ay - 0.04, h, ax + 0.04, ay + 0.04, h + rnd.uniform(3, 7), M_IRON)
    if rnd.random() < 0.22 and w > 12 and d > 12:
        px0, py0 = x0 + w * 0.25, y0 + d * 0.35
        box(px0, py0, h, x1 - w * 0.2, y1 - d * 0.15, h + 3.4, m)
        roof_cap(px0, py0, x1 - w * 0.2, y1 - d * 0.15, h + 3.4)
    if cornice:
        k = rnd.uniform(0.2, 0.6)
        box(x0 - k, y0 - k, h - rnd.uniform(0.4, 0.9), x1 + k, y1 + k, h, M_TRIM)
        ph = rnd.uniform(0.5, 1.4)
        box(x0, y0, h, x1, y0 + 0.25, h + ph, M_TRIM)          # parapet: front, sides
        if rnd.random() < 0.6:
            box(x0, y0, h, x0 + 0.25, y1, h + ph * 0.8, M_TRIM)
            box(x1 - 0.25, y0, h, x1, y1, h + ph * 0.8, M_TRIM)

def building(x0, y0, x1, y1, h, m, cornice=True):
    """A city building in one of a few shapes, so blocks aren't all plain boxes: stepped (two parts of
    different heights side by side), set back above the street wall, L-shaped round a light court, or plain."""
    w, d = x1 - x0, y1 - y0
    r = rnd.random()
    if r < 0.3 and w > 10:
        t = x0 + w * rnd.uniform(0.35, 0.65)
        block(x0, y0, t, y1, h, m, cornice)
        block(t, y0 + rnd.uniform(0, 2), x1, y1, max(7.0, h * rnd.uniform(0.6, 1.35)), m if rnd.random() < 0.5 else rnd.choice(FACADES), cornice)
    elif r < 0.5 and d > 12 and h > 25:
        base = h * rnd.uniform(0.6, 0.8)
        block(x0, y0, x1, y1, base, m, cornice)
        block(x0 + 1.5, y0 + rnd.uniform(3, 6), x1 - 1.5, y1, h, m, cornice)
    elif r < 0.65 and w > 14 and d > 14:
        cw = w * rnd.uniform(0.3, 0.45)
        block(x0, y0, x1, y0 + d * 0.45, h, m, cornice)                    # street wing
        block(x0, y0 + d * 0.45 - 0.1, x0 + cw, y1, h, m, cornice)         # side wing, a light court behind
        block(x1 - cw * 0.8, y0 + d * 0.45 - 0.1, x1, y1, h * rnd.uniform(0.7, 1.0), m, cornice)
    else:
        block(x0, y0, x1, y1, h, m, cornice)

def water_tower(x, y, z, scale=1.0):
    R, TH, LEG = 1.9 * scale, 3.4 * scale, 2.6 * scale
    for i in range(24):
        a = 2 * math.pi * i / 24
        cube((x + R * math.cos(a), y + R * math.sin(a), z + LEG + TH / 2), (0.08, 2 * math.pi * R / 24 * 1.04, TH), rnd.choice(M_WOOD), (0, 0, a))
    for k in range(4):
        bpy.ops.mesh.primitive_torus_add(major_radius=R + 0.06, minor_radius=0.03 * scale, location=(x, y, z + LEG + 0.3 + k * (TH - 0.6) / 3))
        bpy.context.object.data.materials.append(M_IRON)
    bpy.ops.mesh.primitive_cone_add(vertices=24, radius1=R + 0.15, depth=1.2 * scale, location=(x, y, z + LEG + TH + 0.6 * scale))
    bpy.context.object.data.materials.append(M_ROOF)
    for a in [math.pi / 4 + k * math.pi / 2 for k in range(4)]:
        box(x + 0.75 * R * math.cos(a) - 0.08, y + 0.75 * R * math.sin(a) - 0.08, z, x + 0.75 * R * math.cos(a) + 0.08, y + 0.75 * R * math.sin(a) + 0.08, z + LEG, M_IRON)
    bpy.ops.mesh.primitive_cylinder_add(vertices=24, radius=R + 0.3, depth=0.12, location=(x, y, z + LEG)); bpy.context.object.data.materials.append(M_IRON)

def fire_escape(x0, x1, y, floors, floor_h, first=2):
    """Black iron landings with railings on each floor and a ladder between, on a front wall facing -y."""
    for f in range(first, floors):
        z = f * floor_h + 0.1
        box(x0, y - 1.1, z, x1, y, z + 0.06, M_IRON)                   # landing
        box(x0, y - 1.12, z + 0.9, x1, y - 1.06, z + 0.95, M_IRON)     # top rail
        for k in range(int((x1 - x0) / 0.5) + 1):
            xx = x0 + k * (x1 - x0) / int((x1 - x0) / 0.5)
            box(xx - 0.015, y - 1.12, z, xx + 0.015, y - 1.08, z + 0.9, M_IRON)
        if f + 1 < floors:                                              # stair to the next landing
            a = (x1 - x0) * 0.25
            L = math.hypot(x1 - x0 - 2 * a, floor_h)
            cube(((x0 + x1) / 2, y - 0.6, z + floor_h / 2), (L, 0.5, 0.05), M_IRON, (0, -math.atan2(floor_h, x1 - x0 - 2 * a) * (1 if f % 2 else -1), 0))

def setback_tower(x, y, w, d, tiers, m, crown=None):
    z = 0.0
    for (h, k) in tiers:
        ww, dd = w * k, d * k
        box(x - ww / 2, y - dd / 2, z, x + ww / 2, y + dd / 2, z + h, m)
        box(x - ww / 2 - 0.5, y - dd / 2 - 0.5, z + h - 0.8, x + ww / 2 + 0.5, y + dd / 2 + 0.5, z + h, M_TRIM)
        z += h
    if crown == 'needle':
        for i, k in enumerate([0.30, 0.22, 0.15, 0.09]):
            box(x - w * k / 2, y - w * k / 2, z, x + w * k / 2, y + w * k / 2, z + 7, M_STONE); z += 7
        bpy.ops.mesh.primitive_cone_add(vertices=12, radius1=0.9, depth=48, location=(x, y, z + 24)); bpy.context.object.data.materials.append(M_TRIM)
    elif crown == 'pyramid':
        bpy.ops.mesh.primitive_cone_add(vertices=4, radius1=w * 0.32, depth=16, location=(x, y, z + 8), rotation=(0, 0, math.pi / 4))
        bpy.context.object.data.materials.append(M_ROOF)
        bpy.ops.mesh.primitive_cylinder_add(vertices=8, radius=0.3, depth=14, location=(x, y, z + 22)); bpy.context.object.data.materials.append(M_IRON)
    return z

# ------------------------------------------------------------------ the city

# Street and sidewalks below.
box(-4000, 6, -0.2, 4000, 4000, 0, M_STREET)
# Across the street: a row of brownstones and walk-ups, front walls at y = 24.
x = -38.0
while x < 38.0:
    w = rnd.uniform(6.0, 8.5)
    floors = rnd.choice([4, 5, 5, 6])
    h = floors * 3.3 + 0.6
    m = rnd.choice([M_BROWN, M_BROWN, M_RED, M_STONE])
    building(x, 24, x + w - 0.05, 40, h, m)
    if rnd.random() < 0.55:
        fire_escape(x + 1.0, x + w - 1.0, 24, floors, 3.3)
    if rnd.random() < 0.32:
        water_tower(x + w * rnd.uniform(0.35, 0.65), 33, h, rnd.uniform(0.85, 1.05))
    x += w
# Behind them: brick lofts and walk-ups, 7 to 14 floors.
for _ in range(26):
    cx, cy = rnd.uniform(-90, 90), rnd.uniform(52, 150)
    w, d = rnd.uniform(12, 26), rnd.uniform(14, 24)
    floors = rnd.randint(6, 10)
    h = floors * 3.5
    building(cx - w / 2, cy, cx + w / 2, cy + d, h, rnd.choice([M_LOFT, M_RED, M_STONE, M_CONC]))
    if rnd.random() < 0.5:
        water_tower(cx + rnd.uniform(-w, w) * 0.3, cy + d * 0.5, h, 1.0)
# Middle distance: 15 to 35 floors.
for _ in range(40):
    cy = rnd.uniform(220, 520)
    cx = rnd.uniform(-0.8, 0.8) * cy
    w, d = rnd.uniform(18, 34), rnd.uniform(18, 34)
    h = rnd.randint(10, 22) * 3.6
    m = rnd.choice([M_STONE, M_CONC, M_LOFT, M_GLASS])
    if rnd.random() < 0.35 and m is not M_GLASS:
        setback_tower(cx, cy, w, d, [(h * 0.55, 1.0), (h * 0.3, 0.75), (h * 0.15, 0.5)], m)
    else:
        building(cx - w / 2, cy, cx + w / 2, cy + d, h, m, cornice=m is not M_GLASS)
        if rnd.random() < 0.35:
            water_tower(cx, cy + d / 2, h, 1.1)
# Fill: low blocks everywhere between, so no street shows as a gap.
for _ in range(160):
    cy = rnd.uniform(130, 700)
    cx = rnd.uniform(-0.85, 0.85) * cy
    w, d = rnd.uniform(16, 40), rnd.uniform(16, 40)
    building(cx - w / 2, cy, cx + w / 2, cy + d, rnd.randint(5, 12) * 3.5, rnd.choice([M_LOFT, M_RED, M_STONE, M_CONC]), cornice=rnd.random() < 0.6)
# The far skyline: setback towers, a needle-crowned tower and glass towers.
setback_tower(-150, 900, 46, 46, [(110, 1.0), (60, 0.78), (55, 0.6), (40, 0.42)], M_STONE, 'needle')
setback_tower(120, 1100, 54, 50, [(95, 1.0), (55, 0.8), (40, 0.6), (30, 0.45)], M_STONE, 'pyramid')
setback_tower(330, 760, 40, 40, [(80, 1.0), (45, 0.75), (35, 0.55)], M_CONC, 'pyramid')
for _ in range(34):
    cy = rnd.uniform(560, 1500)
    cx = rnd.uniform(-0.75, 0.75) * cy
    w = rnd.uniform(26, 48)
    h = rnd.uniform(90, 260)
    if rnd.random() < 0.45:
        box(cx - w / 2, cy, 0, cx + w / 2, cy + w, h, M_GLASS)
    else:
        setback_tower(cx, cy, w, w, [(h * 0.6, 1.0), (h * 0.25, 0.75), (h * 0.15, 0.5)], rnd.choice([M_STONE, M_CONC]),
                      rnd.choice([None, None, 'pyramid']))
# Low city filling the gaps to the horizon.
for _ in range(120):
    cy = rnd.uniform(400, 2200)
    cx = rnd.uniform(-0.9, 0.9) * cy
    w = rnd.uniform(30, 70)
    box(cx - w / 2, cy, 0, cx + w / 2, cy + w, rnd.uniform(30, 90), rnd.choice([M_CONC, M_LOFT, M_STONE, M_GLASS]))

# ------------------------------------------------------------------ sky, camera, render

wd = bpy.data.worlds.new('w'); sc.world = wd; wd.use_nodes = True
nt = wd.node_tree
env = nt.nodes.new('ShaderNodeTexEnvironment'); env.image = bpy.data.images.load(SKY)
mp = nt.nodes.new('ShaderNodeMapping'); tc = nt.nodes.new('ShaderNodeTexCoord')
nt.links.new(tc.outputs['Generated'], mp.inputs['Vector']); nt.links.new(mp.outputs['Vector'], env.inputs['Vector'])
mp.inputs['Rotation'].default_value = (0, 0, math.radians(float(a[5]) if len(a) > 5 else 200))   # the pink glow low over the skyline
nt.links.new(env.outputs['Color'], nt.nodes['Background'].inputs['Color'])
nt.nodes['Background'].inputs['Strength'].default_value = 0.6

# The low sun from the right, warm, raking the fronts (golden hour going to dusk).
sun = bpy.data.objects.new('sun', bpy.data.lights.new('sun', 'SUN')); sc.collection.objects.link(sun)
sun.data.energy = 2.4; sun.data.color = (1.0, 0.58, 0.36); sun.data.angle = math.radians(2)
sun.rotation_euler = (math.radians(84), 0, math.radians(40))   # from the right, low, onto the fronts
cam = bpy.data.objects.new('cam', bpy.data.cameras.new('cam')); sc.collection.objects.link(cam); sc.camera = cam
cam.data.lens_unit = 'FOV'; cam.data.angle = math.radians(74); cam.data.clip_end = 5000
cam.location = (0, 0, EYE)
cam.rotation_euler = (math.radians(88), 0, 0)
sc.render.engine = 'CYCLES'; sc.cycles.samples = SAMPLES; sc.cycles.device = 'CPU'
sc.cycles.use_denoising = True
sc.cycles.max_bounces = 3
sc.view_settings.view_transform = 'AgX'
sc.view_settings.look = 'AgX - Medium High Contrast'
sc.render.resolution_x = WIDTH; sc.render.resolution_y = WIDTH // 2
sc.render.image_settings.file_format = 'JPEG'; sc.render.image_settings.quality = 92
sc.render.filepath = OUT
bpy.ops.render.render(write_still=True)
print('rendered', OUT)
