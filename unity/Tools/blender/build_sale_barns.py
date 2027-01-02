"""Builds the two town horse barns (backlog B424, B425) and exports them to Assets/Economy/Art:

  Models/SaleBarnRosa.fbx   Rosa's Horse Sales: a long white shed-row barn with a green iron roof and a raised
                            monitor along the ridge; five open-fronted stalls behind a covered walk, so the
                            horses for sale are seen from the plaza.
  Models/StudBarnJuan.fbx   Juan's Breeding Barn: a shorter dark-timber barn on a stone base with a clay-tile
                            roof, a hayloft gable over the office in the middle and a cupola; a stud stall on
                            each side of the office.
  barns.json                per barn: stall slots (where a horse stands) and collider boxes (n: the object's name, for a seat), in Unity local
                            coordinates (x right, y up, z toward the plaza), and the material specs
                            (the contract with Economy/Editor/EconomyBuild.cs).

Neither is a copy of the ranch barn (a red gambrel barn with a center aisle): both are single-row barns open
to the front. Run: python3 -I build_sale_barns.py -- <unity_assets_dir> [--preview out.png]   (bpy 4.2 wheel)
All textures are reused from the repo (Ranch/Art/Textures, World/Art/Textures/Town) plus two painted sign
boards made here. Blender frame: x right, y back, z up; the front (plaza side) faces -Y, which is Unity +Z.
"""
import bpy, bmesh, json, math, os, random, sys
from mathutils import Vector
from PIL import Image, ImageDraw, ImageFilter, ImageFont

argv = sys.argv[sys.argv.index("--") + 1:]
ASSETS = argv[0]
PREVIEW = argv[argv.index("--preview") + 1] if "--preview" in argv else ""
ART = os.path.join(ASSETS, "Economy", "Art")
MODELS = os.path.join(ART, "Models")
TEX = os.path.join(ART, "Textures")
os.makedirs(MODELS, exist_ok=True)
os.makedirs(TEX, exist_ok=True)
rnd = random.Random(424)
FONT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "Assets", "Fonts", "Resources", "GameFont", "Signika-Bold.ttf")   # the game font (B700)

bpy.ops.wm.read_factory_settings(use_empty=True)

SPECS = {}


def spec(name, base="", normal="", color=(1, 1, 1), smooth=0.08, metal=0.0, cull="back"):
    SPECS[name] = {"name": name, "base": base, "normal": normal, "color": list(color), "smoothness": smooth,
                   "metallic": metal, "cull": cull, "alphaClip": 0.0, "emission": 0.0}


def mat(name):
    return bpy.data.materials.get(name) or bpy.data.materials.new(name)


def link(me, name, material):
    me.materials.append(mat(material))
    ob = bpy.data.objects.new(name, me)
    bpy.context.scene.collection.objects.link(ob)
    return ob


def box_uv(bm, scale):
    uv = bm.loops.layers.uv.verify()
    for f in bm.faces:
        n = f.normal
        ax = max(range(3), key=lambda i: abs(n[i]))
        for l in f.loops:
            co = l.vert.co
            l[uv].uv = (co.y * scale, co.z * scale) if ax == 0 else (co.x * scale, co.z * scale) if ax == 1 else (co.x * scale, co.y * scale)


def block(size, at, material, rot=(0, 0, 0), uv=0.5, grain=None, bevel=0.006):
    """A box with box UVs in meters. grain 'z' turns the texture so its grain runs up (vertical boards)."""
    bm = bmesh.new()
    bmesh.ops.create_cube(bm, size=1.0)
    bmesh.ops.scale(bm, vec=Vector(size), verts=bm.verts)
    box_uv(bm, uv)
    layer = bm.loops.layers.uv.active
    off = (rnd.random() * 3.0, rnd.random() * 3.0)
    for f in bm.faces:
        for l in f.loops:
            u, v = l[layer].uv
            if grain == 'z':
                u, v = v, u
            l[layer].uv = (u + off[0], v + off[1])
    if bevel > 0:
        bmesh.ops.bevel(bm, geom=list(bm.edges), offset=min(bevel, min(size) * 0.2), segments=1, affect='EDGES')
    me = bpy.data.meshes.new("b")
    bm.to_mesh(me)
    bm.free()
    ob = link(me, "b", material)
    ob.location = Vector(at)
    ob.rotation_euler = rot
    return ob


def prism(points_yz, x0, x1, material, uv=0.5, grain=None):
    """A wall whose outline is a polygon in the y-z plane (a gable end), between x0 and x1."""
    bm = bmesh.new()
    a = [bm.verts.new((x0, y, z)) for y, z in points_yz]
    b = [bm.verts.new((x1, y, z)) for y, z in points_yz]
    bm.faces.new(a)
    bm.faces.new(list(reversed(b)))
    n = len(a)
    for i in range(n):
        bm.faces.new((a[i], b[i], b[(i + 1) % n], a[(i + 1) % n]))
    bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
    box_uv(bm, uv)
    if grain == 'z':
        layer = bm.loops.layers.uv.active
        for f in bm.faces:
            for l in f.loops:
                u, v = l[layer].uv
                l[layer].uv = (v, u)
    me = bpy.data.meshes.new("p")
    bm.to_mesh(me)
    bm.free()
    return link(me, "p", material)


def slab(x0, x1, p0, p1, material, thick=0.07, uv=0.45):
    """A roof sheet between two (y, z) edges, from x0 to x1."""
    (y0, z0), (y1, z1) = p0, p1
    L = math.hypot(y1 - y0, z1 - z0)
    ang = math.atan2(z1 - z0, y1 - y0)
    return block((x1 - x0, L, thick), ((x0 + x1) / 2, (y0 + y1) / 2, (z0 + z1) / 2), material, rot=(ang, 0, 0), uv=uv, grain='z', bevel=0)


def join(objs, name):
    bpy.ops.object.select_all(action='DESELECT')
    for o in objs:
        o.select_set(True)
    bpy.context.view_layer.objects.active = objs[0]
    bpy.ops.object.join()
    ob = bpy.context.view_layer.objects.active
    bpy.ops.object.transform_apply(location=True, rotation=True, scale=True)
    ob.name = name
    ob.data.name = name
    return ob


def sign_png(path, text, sub, look):
    """The barn's name board, in its own lettering and paint like every shop board (B1190, Tools/world/sign_styles.py)."""
    sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "world"))
    import sign_styles
    sign_styles.draw(text, look, 1024, 256, small=sub).save(path, quality=90)


def sign(x, y, z, wide, material):
    """A painted board facing the plaza (-y), text upright and unmirrored."""
    high = wide / 4.0
    bm = bmesh.new()
    v = [bm.verts.new((x - wide / 2, y, z - high / 2)), bm.verts.new((x + wide / 2, y, z - high / 2)),
         bm.verts.new((x + wide / 2, y, z + high / 2)), bm.verts.new((x - wide / 2, y, z + high / 2))]
    f = bm.faces.new(v)
    layer = bm.loops.layers.uv.verify()
    for l, t in zip(f.loops, ((0, 0), (1, 0), (1, 1), (0, 1))):
        l[layer].uv = t
    me = bpy.data.meshes.new("sign")
    bm.to_mesh(me)
    bm.free()
    board = link(me, "sign", material)
    return [board, block((wide + 0.16, 0.06, high + 0.16), (x, y + 0.04, z), "barn_trim", uv=0.5)]


# ------------------------------------------------------------------ the barn

def barn(name, bays, D, walk, eave_f, eave_b, ridge_z, wall, trim, roof, base, base_h, sign_mat, extras):
    """bays: list of (kind, width), kind 'stall' or 'office'. Front edge of the covered walk at y = -D/2."""
    W = sum(w for _, w in bays)
    yf = -D / 2 + walk                       # the stall fronts
    yb = D / 2
    ridge_y = (yf + yb) / 2 - 0.2
    front_edge = (-D / 2 - 0.55, eave_f)     # roof edges (y, z)
    back_edge = (yb + 0.45, eave_b)

    def roof_z(y):                            # underside of the roof at y
        if y <= ridge_y:
            t = (y - front_edge[0]) / (ridge_y - front_edge[0])
            return eave_f + (ridge_z - eave_f) * t - 0.05
        t = (y - ridge_y) / (back_edge[0] - ridge_y)
        return ridge_z + (eave_b - ridge_z) * t - 0.05

    parts, cols, slots = [], [], []
    T = 0.14
    # Floor: a concrete walk in front, bedding in the stalls.
    parts.append(block((W + 0.3, walk + 0.3, 0.1), (0, -D / 2 + walk / 2 - 0.15, 0.03), "barn_walk", uv=0.4, bevel=0))
    cols.append((0, -D / 2 + walk / 2 - 0.15, 0.03, W + 0.3, walk + 0.3, 0.1))     # its top holds you up
    # Back wall and the two end walls (gable ends), on a base course.
    parts.append(block((W, T + 0.06, base_h), (0, yb - T / 2, base_h / 2), base, uv=0.5))
    parts.append(block((W, T, roof_z(yb - T) - base_h + 0.1), (0, yb - T / 2, base_h + (roof_z(yb - T) - base_h) / 2), wall, uv=0.5, grain='z'))
    for sx in (-1, 1):
        x = sx * (W / 2 - T / 2)
        parts.append(block((T + 0.06, yb - yf, base_h), (x, (yf + yb) / 2, base_h / 2), base, uv=0.5))
        pts = [(yf, base_h), (yb, base_h), (yb, roof_z(yb)), (ridge_y, roof_z(ridge_y)), (yf, roof_z(yf))]
        parts.append(prism(pts, x - T / 2, x + T / 2, wall, uv=0.5, grain='z'))
        cols.append((x, (yf + yb) / 2, 1.5, T, yb - yf, 3.0))
        # Battens on the outside of the end wall.
        yy = yf + 0.25
        while yy < yb:
            parts.append(block((0.03, 0.07, roof_z(yy) - base_h), (x + sx * (T / 2 + 0.012), yy, base_h + (roof_z(yy) - base_h) / 2), trim, uv=0.5, grain='z'))
            yy += 0.6
    cols.append((0, yb - T / 2, 1.5, W, T, 3.0))
    # Battens along the back wall, outside.
    xx = -W / 2 + 0.3
    while xx < W / 2:
        parts.append(block((0.07, 0.03, eave_b - base_h - 0.1), (xx, yb + 0.012, base_h + (eave_b - base_h) / 2), trim, uv=0.5, grain='z'))
        xx += 0.6

    # Bays: posts on the bay lines, stall fronts with a Dutch door, partitions.
    x = -W / 2
    lines = [x]
    for kind, w in bays:
        lines.append(lines[-1] + w)
    for i, lx in enumerate(lines):
        px = min(max(lx, -W / 2 + 0.09), W / 2 - 0.09)
        # The stall-front post; an end one stands 1 cm out from the end wall, or the two flicker through each other (B1840).
        out = 0.01 if i == len(lines) - 1 else -0.01 if i == 0 else 0.0
        parts.append(block((0.18, 0.18, roof_z(yf)), (px + out, yf, roof_z(yf) / 2), trim, uv=0.5, grain='z'))
        parts.append(block((0.16, 0.16, roof_z(-D / 2 + 0.1)), (px, -D / 2 + 0.1, roof_z(-D / 2 + 0.1) / 2), trim, uv=0.5, grain='z'))  # walk post
        cols.append((px, -D / 2 + 0.1, 1.5, 0.16, 0.16, 3.0))
        if 0 < i < len(lines) - 1:
            office_side = bays[i - 1][0] == 'office' or bays[i][0] == 'office'
            h = roof_z((yf + yb) / 2) if office_side else 1.55
            parts.append(block((0.09, yb - yf - T, h), (lx, (yf + yb) / 2 - T / 2, h / 2), wall, uv=0.5, grain='z'))
            if not office_side:
                parts.append(block((0.11, yb - yf - T, 0.07), (lx, (yf + yb) / 2 - T / 2, 1.58), trim, uv=0.5))
            cols.append((lx, (yf + yb) / 2, 1.2, 0.12, yb - yf, 2.4))
    parts.append(block((W, 0.14, 0.2), (0, yf, roof_z(yf) - 0.12), trim, uv=0.5))                        # header over the stall fronts
    parts.append(block((W + 0.2, 0.14, 0.18), (0, -D / 2 + 0.1, roof_z(-D / 2 + 0.1) - 0.1), trim, uv=0.5))  # beam over the walk posts
    for (kind, w), x0 in zip(bays, lines):
        cx = x0 + w / 2
        if kind == 'stall':
            # Lower front: boards 1.3 m high, a Dutch half door in the middle with white Z bracing.
            FH = 1.3
            dw = 1.25
            for sx in (-1, 1):
                seg = (w - dw) / 2 - 0.09
                parts.append(block((seg, 0.07, FH), (cx + sx * (dw / 2 + seg / 2), yf, FH / 2), wall, uv=0.5, grain='z'))
            parts.append(block((dw - 0.03, 0.06, FH - 0.04), (cx, yf - 0.02, FH / 2 + 0.02), wall, uv=0.5, grain='z'))
            for z in (0.12, FH - 0.1):
                parts.append(block((dw - 0.03, 0.03, 0.11), (cx, yf - 0.06, z), trim, uv=0.5))
            for sx in (-1, 1):
                parts.append(block((0.11, 0.03, FH - 0.04), (cx + sx * (dw / 2 - 0.07), yf - 0.06, FH / 2 + 0.02), trim, uv=0.5, grain='z'))
            diag = math.hypot(dw - 0.2, FH - 0.3)
            parts.append(block((diag, 0.028, 0.1), (cx, yf - 0.062, FH / 2 + 0.02), trim, rot=(0, -math.atan2(FH - 0.3, dw - 0.2), 0), uv=0.5))
            parts.append(block((w - 0.2, 0.1, 0.07), (cx, yf, FH + 0.035), trim, uv=0.5))                # cap rail
            cols.append((cx, yf, FH / 2, w, 0.14, FH))
            # Bedding and a hay net of loose hay in the back corner.
            parts.append(block((w - 0.1, yb - yf - T, 0.08), (cx, (yf + yb) / 2 - T / 2, 0.06), "barn_bedding", uv=0.35, bevel=0))
            parts.append(block((0.7, 0.45, 0.4), (cx + w / 2 - 0.5, yb - T - 0.3, 0.3), "barn_hay", rot=(0, 0, rnd.uniform(-0.2, 0.2)), uv=0.8, bevel=0.03))
            # A water bucket hung by the door.
            slots.append((cx, yf + 1.75))
        else:
            # Office: a closed front with a door and a window.
            h = roof_z(yf) - 0.2
            parts.append(block((w, T, base_h), (cx, yf, base_h / 2), base, uv=0.5))
            door_w, door_h = 1.05, 2.1
            left = (w - door_w) / 2 - 0.5
            parts.append(block((left, T, h - base_h), (x0 + left / 2, yf, base_h + (h - base_h) / 2), wall, uv=0.5, grain='z'))
            right = w - left - door_w
            # Right of the door: wall with a window opening (sill wall, sides, head).
            rx0 = x0 + left + door_w
            parts.append(block((right, T, 1.0 - base_h), (rx0 + right / 2, yf, base_h + (1.0 - base_h) / 2), wall, uv=0.5, grain='z'))
            parts.append(block((right, T, h - 2.0), (rx0 + right / 2, yf, 2.0 + (h - 2.0) / 2), wall, uv=0.5, grain='z'))
            win_w = right - 0.8
            for sx in (-1, 1):
                parts.append(block((0.4, T, 1.0), (rx0 + right / 2 + sx * (win_w / 2 + 0.2), yf, 1.5), wall, uv=0.5, grain='z'))
            parts.append(block((win_w, 0.02, 1.0), (rx0 + right / 2, yf + 0.03, 1.5), "barn_glass", uv=0.5, bevel=0))
            for z in (1.0, 2.0):
                parts.append(block((win_w + 0.16, 0.05, 0.08), (rx0 + right / 2, yf - T / 2 - 0.01, z), trim, uv=0.5))
            for sx in (-1, 0, 1):
                parts.append(block((0.06, 0.05, 1.0), (rx0 + right / 2 + sx * win_w / 2, yf - T / 2 - 0.01, 1.5), trim, uv=0.5, grain='z'))
            parts.append(block((door_w, T, h - door_h), (x0 + left + door_w / 2, yf, door_h + (h - door_h) / 2), wall, uv=0.5, grain='z'))
            # The door itself: planks with white cross bracing, closed.
            dx = x0 + left + door_w / 2
            parts.append(block((door_w - 0.04, 0.05, door_h - 0.03), (dx, yf - 0.03, door_h / 2), wall, uv=0.5, grain='z'))
            for z in (0.14, door_h / 2, door_h - 0.14):
                parts.append(block((door_w - 0.04, 0.03, 0.12), (dx, yf - 0.065, z), trim, uv=0.5))
            for sx in (-1, 1):
                parts.append(block((0.1, 0.03, door_h - 0.03), (dx + sx * (door_w / 2 - 0.07), yf - 0.065, door_h / 2), trim, uv=0.5, grain='z'))
            cols.append((cx, yf, 1.5, w, T, 3.0))
            parts.append(block((w - 0.1, yb - yf - T, 0.06), (cx, (yf + yb) / 2 - T / 2, 0.05), "barn_walk", uv=0.4, bevel=0))

    # Roof: front slope (over the walk too) and back slope, a ridge cap, fascia boards.
    parts.append(slab(-W / 2 - 0.5, W / 2 + 0.5, front_edge, (ridge_y, ridge_z), roof))
    parts.append(slab(-W / 2 - 0.5, W / 2 + 0.5, (ridge_y, ridge_z), back_edge, roof))
    parts.append(block((W + 1.04, 0.3, 0.09), (0, ridge_y, ridge_z + 0.04), roof, uv=0.45, bevel=0))
    parts.append(block((W + 1.0, 0.05, 0.2), (0, front_edge[0] + 0.01, eave_f - 0.08), trim, uv=0.5))
    parts.append(block((W + 1.0, 0.05, 0.2), (0, back_edge[0] - 0.01, eave_b - 0.08), trim, uv=0.5))
    # Rafter tails under the walk roof, one over each post line and between.
    n = max(2, int(W / 1.1))
    for i in range(n + 1):
        rx = -W / 2 + W * i / n
        y0, y1 = -D / 2 - 0.4, yf
        z0, z1 = roof_z(y0), roof_z(y1)
        parts.append(block((0.07, math.hypot(y1 - y0, z1 - z0), 0.14), (rx, (y0 + y1) / 2, (z0 + z1) / 2 - 0.06), trim,
                           rot=(math.atan2(z1 - z0, y1 - y0), 0, 0), uv=0.5, grain=None))

    more, solid = extras(W, D, yf, yb, ridge_y, ridge_z, roof_z)      # what stands on the walk is solid (B1831)
    parts += more
    cols += solid
    # Sign over the middle of the walk, hung from the walk beam.
    parts += sign(0, -D / 2 - 0.02, roof_z(-D / 2 + 0.1) + 0.05 + (min(W * 0.36, 4.6) / 8.0), min(W * 0.36, 4.6), sign_mat)

    # Group by material into one mesh (several material slots).
    ob = join(parts, name)
    for p in ob.data.polygons:
        p.use_smooth = False
    # Unity local: x = -bx, y = bz, z = -by.
    info = {"model": name, "width": round(W, 2), "depth": round(D, 2),
            "slots": [{"x": round(-sx, 3), "z": round(-sy, 3)} for sx, sy in slots],
            "boxes": [{"c": [round(-c[0], 3), round(c[2], 3), round(-c[1], 3)], "s": [round(c[3], 3), round(c[5], 3), round(c[4], 3)], "n": c[6] if len(c) > 6 else ""} for c in cols]}
    return ob, info


def rosa_extras(W, D, yf, yb, ridge_y, ridge_z, roof_z):
    """A raised monitor along the ridge with a band of small windows, and a sale table on the walk."""
    out = []
    mw, md, mh = W - 4.0, 1.9, 0.75
    z0 = ridge_z - 0.25
    for sy in (-1, 1):
        y = ridge_y + sy * md / 2
        out.append(block((mw, 0.1, mh), (0, y, z0 + mh / 2), "barn_white", uv=0.5, grain='z'))
        n = int(mw / 1.3)
        for i in range(n):
            wx = -mw / 2 + mw * (i + 0.5) / n
            out.append(block((0.8, 0.03, 0.42), (wx, y + sy * 0.05, z0 + mh / 2 + 0.05), "barn_glass", uv=0.5, bevel=0))
            for sz in (-1, 1):
                out.append(block((0.9, 0.04, 0.05), (wx, y + sy * 0.06, z0 + mh / 2 + 0.05 + sz * 0.23), "barn_trim", uv=0.5))
    for sx in (-1, 1):
        pts = [(ridge_y - md / 2, z0), (ridge_y + md / 2, z0), (ridge_y + md / 2, z0 + mh), (ridge_y, z0 + mh + 0.5), (ridge_y - md / 2, z0 + mh)]
        out.append(prism(pts, sx * mw / 2 - 0.05, sx * mw / 2 + 0.05, "barn_white", uv=0.5, grain='z'))
    out.append(slab(-mw / 2 - 0.3, mw / 2 + 0.3, (ridge_y - md / 2 - 0.3, z0 + mh - 0.15), (ridge_y, z0 + mh + 0.52), "barn_roof_green"))
    out.append(slab(-mw / 2 - 0.3, mw / 2 + 0.3, (ridge_y, z0 + mh + 0.52), (ridge_y + md / 2 + 0.3, z0 + mh - 0.15), "barn_roof_green"))
    # Sale table with a ledger box, at the right end of the walk.
    tx, ty = W / 2 - 1.3, -D / 2 + 0.9
    out.append(block((1.3, 0.65, 0.05), (tx, ty, 0.82), "barn_timber", uv=0.6))
    for sx in (-1, 1):
        for sy in (-1, 1):
            out.append(block((0.07, 0.07, 0.8), (tx + sx * 0.58, ty + sy * 0.26, 0.42), "barn_timber", uv=0.6, grain='z'))
    out.append(block((0.34, 0.25, 0.12), (tx - 0.2, ty, 0.91), "barn_trim", uv=0.6))
    solid = [(tx, ty, 0.525, 1.3, 0.65, 0.89)]          # with the ledger box on it
    # Hay bales stacked at the left end of the walk.
    for i, (bx, bz) in enumerate(((0, 0.23), (0.95, 0.23), (0.45, 0.69))):
        out.append(block((0.9, 0.45, 0.44), (-W / 2 + 0.9 + bx, -D / 2 + 0.75, bz), "barn_hay", rot=(0, 0, rnd.uniform(-0.05, 0.05)), uv=0.8, bevel=0.03))
        solid.append((-W / 2 + 0.9 + bx, -D / 2 + 0.75, bz, 0.92, 0.48, 0.44))
    return out, solid


def juan_extras(W, D, yf, yb, ridge_y, ridge_z, roof_z):
    """A hayloft gable over the office facing the plaza, a cupola on the ridge, and hay under the eave."""
    out = []
    gw = 4.4
    gz0 = roof_z(yf) + 0.1
    top = ridge_z + 0.35
    y_face = yf - 0.05
    # The gable's front wall: a pentagon in x-z, built from a rotated prism (points are (x, z) here).
    bm = bmesh.new()
    pts = [(-gw / 2, gz0), (gw / 2, gz0), (gw / 2, gz0 + 0.9), (0, top), (-gw / 2, gz0 + 0.9)]
    a = [bm.verts.new((x, y_face, z)) for x, z in pts]
    b = [bm.verts.new((x, y_face + 0.12, z)) for x, z in pts]
    bm.faces.new(list(reversed(a)))
    bm.faces.new(b)
    for i in range(len(a)):
        bm.faces.new((a[i], a[(i + 1) % 5], b[(i + 1) % 5], b[i]))
    bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
    box_uv(bm, 0.5)
    layer = bm.loops.layers.uv.active
    for f in bm.faces:
        for l in f.loops:
            u, v = l[layer].uv
            l[layer].uv = (v, u)
    me = bpy.data.meshes.new("gable")
    bm.to_mesh(me)
    bm.free()
    out.append(link(me, "gable", "barn_timber"))
    # Hayloft door with white bracing, and a hoist beam above it.
    out.append(block((1.2, 0.05, 1.15), (0, y_face - 0.03, gz0 + 0.72), "barn_timber_dark", uv=0.5, grain='z'))
    for z in (gz0 + 0.2, gz0 + 1.25):
        out.append(block((1.3, 0.03, 0.1), (0, y_face - 0.06, z), "barn_trim", uv=0.5))
    for sx in (-1, 1):
        out.append(block((0.1, 0.03, 1.15), (sx * 0.6, y_face - 0.06, gz0 + 0.72), "barn_trim", uv=0.5, grain='z'))
    out.append(block((1.45, 0.028, 0.09), (0, y_face - 0.062, gz0 + 0.72), "barn_trim", rot=(0, -0.72, 0), uv=0.5))
    out.append(block((0.12, 0.9, 0.12), (0, y_face - 0.4, top - 0.25), "barn_timber_dark", uv=0.5))
    # The gable's roof: two sheets running back to the main ridge.
    for sx in (-1, 1):
        L = math.hypot(gw / 2 + 0.3, top - (gz0 + 0.75))
        ang = math.atan2(top - (gz0 + 0.75), gw / 2 + 0.3)
        depth = ridge_y - y_face + 0.55
        out.append(block((L, depth, 0.07), (sx * (gw / 4 + 0.15), y_face - 0.45 + depth / 2, (top + gz0 + 0.75) / 2 + 0.05), "barn_roof_clay",
                         rot=(0, sx * ang, 0), uv=0.45, grain=None, bevel=0))
    # Cupola with a small pyramid roof, to the left of the gable.
    cx = -W / 2 + 2.2
    out.append(block((0.9, 0.9, 0.8), (cx, ridge_y, ridge_z + 0.35), "barn_timber", uv=0.5, grain='z'))
    for sx, sy in ((1, 0), (-1, 0), (0, 1), (0, -1)):
        out.append(block((0.5 if sy else 0.03, 0.03 if sy else 0.5, 0.4), (cx + sx * 0.46, ridge_y + sy * 0.46, ridge_z + 0.42), "barn_timber_dark", uv=0.5, bevel=0))
    bm = bmesh.new()
    base = [bm.verts.new((cx + sx * 0.62, ridge_y + sy * 0.62, ridge_z + 0.75)) for sx, sy in ((-1, -1), (1, -1), (1, 1), (-1, 1))]
    tip = bm.verts.new((cx, ridge_y, ridge_z + 1.45))
    for i in range(4):
        bm.faces.new((base[i], base[(i + 1) % 4], tip))
    bm.faces.new(list(reversed(base)))
    box_uv(bm, 0.5)
    me = bpy.data.meshes.new("cap")
    bm.to_mesh(me)
    bm.free()
    out.append(link(me, "cap", "barn_roof_clay"))
    # Hay bales at one end of the walk, a bench at the other.
    solid = []
    for i, (bx, bz) in enumerate(((0, 0.23), (0.3, 0.69))):
        out.append(block((0.9, 0.45, 0.44), (-W / 2 + 0.85 + bx, -D / 2 + 0.7, bz), "barn_hay", rot=(0, 0, rnd.uniform(-0.06, 0.06)), uv=0.8, bevel=0.03))
        solid.append((-W / 2 + 0.85 + bx, -D / 2 + 0.7, bz, 0.92, 0.5, 0.44))
    bx = W / 2 - 1.2
    out.append(block((1.4, 0.36, 0.05), (bx, -D / 2 + 0.6, 0.45), "barn_timber_dark", uv=0.6))
    for sx in (-1, 1):
        out.append(block((0.06, 0.32, 0.44), (bx + sx * 0.6, -D / 2 + 0.6, 0.22), "barn_timber_dark", uv=0.6, grain='z'))
    solid.append((bx, -D / 2 + 0.6, 0.2775, 1.4, 0.36, 0.395, "Bench"))       # named, so it has the Sit button (B1444)
    return out, solid


# ------------------------------------------------------------------ textures, specs, main

rt, tt = "Ranch/Art/Textures/", "World/Art/Textures/Town/"
sign_png(os.path.join(TEX, "barn_sign_rosa_diff.jpg"), "Rosa's Horse Sales", "HORSES BOUGHT & SOLD",
         dict(style="slab", font="peralta", paint="cream", ink="green", shadow=(16, 40, 26), edge="green", flank="star", wear=0.7))
sign_png(os.path.join(TEX, "barn_sign_juan_diff.jpg"), "Juan's Breeding Barn", "STALLIONS AT STUD",
         dict(style="gilt", font="cinzel", paint="oxblood", ink="gold", flank="diamond"))
spec("barn_white", rt + "paint_white_diff.jpg", rt + "planks_white_nor.jpg", (0.82, 0.8, 0.75), 0.08)
spec("barn_trim", rt + "paint_white_diff.jpg", "", (0.93, 0.92, 0.88), 0.12)
spec("barn_roof_green", rt + "corrugated_iron_diff.jpg", rt + "corrugated_iron_nor.jpg", (0.36, 0.52, 0.42), 0.28, 0.35, cull="off")
spec("barn_base_concrete", rt + "wash_concrete_diff.jpg", rt + "wash_concrete_nor.jpg", (0.8, 0.8, 0.78), 0.1)
spec("barn_walk", rt + "wash_concrete_diff.jpg", rt + "wash_concrete_nor.jpg", (0.72, 0.7, 0.66), 0.1)
spec("barn_bedding", rt + "straw_bed_diff.jpg", rt + "straw_bed_nor.jpg", (0.95, 0.9, 0.78), 0.03)
spec("barn_hay", rt + "straw_bed_diff.jpg", rt + "straw_bed_nor.jpg", (1, 0.95, 0.8), 0.03)
spec("barn_string", "", "", (0.5, 0.4, 0.27), 0.1)
spec("barn_glass", "", "", (0.16, 0.2, 0.24), 0.85, 0.0)
spec("barn_timber", rt + "stall_boards_diff.jpg", rt + "stall_boards_nor.jpg", (0.74, 0.51, 0.38), 0.08)
spec("barn_timber_dark", rt + "stall_boards_diff.jpg", rt + "stall_boards_nor.jpg", (0.5, 0.36, 0.28), 0.08)
spec("barn_stone", tt + "town_stone_diff.jpg", tt + "town_stone_nor.jpg", (0.9, 0.88, 0.84), 0.08)
spec("barn_roof_clay", tt + "town_roof_clay_diff.jpg", tt + "town_roof_clay_nor.jpg", (0.86, 0.74, 0.68), 0.1, cull="off")
spec("barn_sign_rosa", "Economy/Art/Textures/barn_sign_rosa_diff.jpg", "", (1, 1, 1), 0.1)
spec("barn_sign_juan", "Economy/Art/Textures/barn_sign_juan_diff.jpg", "", (1, 1, 1), 0.1)

# The roof over the walk clears a rider: at 2.55 m the head and shoulders came out of the top (user, Dec 28, 2026, B1883).
rosa, rosa_info = barn("SaleBarnRosa", [("stall", 3.2)] * 5, 7.6, 2.3, 3.2, 3.4, 5.15,
                       "barn_white", "barn_trim", "barn_roof_green", "barn_base_concrete", 0.3, "barn_sign_rosa", rosa_extras)
juan, juan_info = barn("StudBarnJuan", [("stall", 3.9), ("office", 4.2), ("stall", 3.9)], 7.6, 2.3, 3.2, 3.2, 5.5,
                       "barn_timber", "barn_trim", "barn_roof_clay", "barn_stone", 0.95, "barn_sign_juan", juan_extras)


def tris(ob):
    return sum(len(p.vertices) - 2 for p in ob.data.polygons)


sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import sale_barn_shell, hay_bales
for ob in (rosa, juan):
    sale_barn_shell.barn(ob)          # which way roofs, boards and painted trim run (B1984)
    hay_bales.sale(ob)

if not PREVIEW:
    for ob in (rosa, juan):
        bpy.ops.object.select_all(action='DESELECT')
        ob.select_set(True)
        bpy.context.view_layer.objects.active = ob
        bpy.ops.export_scene.fbx(filepath=os.path.join(MODELS, ob.name + ".fbx"), use_selection=True,
                                 apply_scale_options='FBX_SCALE_ALL', bake_space_transform=True, object_types={'MESH'},
                                 mesh_smooth_type='FACE', path_mode='STRIP', embed_textures=False, add_leaf_bones=False)
        print(ob.name, tris(ob), "tris")
    json.dump({"materials": list(SPECS.values()), "barns": [rosa_info, juan_info]}, open(os.path.join(ART, "barns.json"), "w"), indent=1)
else:
    def shade(m, s):
        m.use_nodes = True
        nt = m.node_tree
        bsdf = nt.nodes["Principled BSDF"]
        bsdf.inputs["Roughness"].default_value = 1.0 - s["smoothness"]
        bsdf.inputs["Metallic"].default_value = s["metallic"]
        col = s["color"]
        if s["base"]:
            t = nt.nodes.new("ShaderNodeTexImage")
            t.image = bpy.data.images.load(os.path.join(ASSETS, s["base"]))
            mix = nt.nodes.new("ShaderNodeMix")
            mix.data_type = 'RGBA'
            mix.blend_type = 'MULTIPLY'
            mix.inputs["Factor"].default_value = 1.0
            nt.links.new(t.outputs["Color"], mix.inputs[6])
            mix.inputs[7].default_value = (*col, 1)
            nt.links.new(mix.outputs[2], bsdf.inputs["Base Color"])
        else:
            bsdf.inputs["Base Color"].default_value = (*col, 1)
        if s["normal"]:
            n = nt.nodes.new("ShaderNodeTexImage")
            n.image = bpy.data.images.load(os.path.join(ASSETS, s["normal"]))
            n.image.colorspace_settings.name = 'Non-Color'
            nm = nt.nodes.new("ShaderNodeNormalMap")
            nt.links.new(n.outputs["Color"], nm.inputs["Color"])
            nt.links.new(nm.outputs["Normal"], bsdf.inputs["Normal"])

    for nm_, s in SPECS.items():
        shade(mat(nm_), s)
    rosa.location.x = -7.5
    juan.location.x = 9.5
    bpy.ops.mesh.primitive_plane_add(size=120, location=(0, 0, 0))
    g = bpy.context.view_layer.objects.active
    g.data.materials.append(mat("ground"))
    spec("ground", "", "", (0.3, 0.27, 0.2), 0.02)
    shade(mat("ground"), SPECS["ground"])
    world = bpy.data.worlds.new("w")
    bpy.context.scene.world = world
    world.use_nodes = True
    world.node_tree.nodes["Background"].inputs["Color"].default_value = (0.55, 0.66, 0.82, 1)
    world.node_tree.nodes["Background"].inputs["Strength"].default_value = 0.9
    bpy.ops.object.light_add(type='SUN', rotation=(math.radians(52), math.radians(6), math.radians(-28)))
    bpy.context.view_layer.objects.active.data.energy = 4.0
    cam = bpy.data.objects.new("cam", bpy.data.cameras.new("cam"))
    bpy.context.scene.collection.objects.link(cam)
    cam.location = (1.0, -34.0, 6.5)
    d = Vector((1.0, 0.0, 2.0)) - cam.location
    cam.rotation_euler = d.to_track_quat('-Z', 'Y').to_euler()
    cam.data.lens = 32
    sc = bpy.context.scene
    sc.camera = cam
    sc.render.engine = 'CYCLES'
    sc.cycles.samples = 48
    sc.cycles.use_denoising = False
    sc.render.resolution_x, sc.render.resolution_y = 1600, 800
    sc.render.filepath = PREVIEW
    bpy.ops.render.render(write_still=True)
    print("tris", tris(rosa), tris(juan))
