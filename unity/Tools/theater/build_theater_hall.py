"""The Grand Theater's auditorium, stage and backstage stable (B730, B731).

Run from unity/ (Blender's bpy module, Python 3.11; pip install bpy==4.2.0 pillow numpy):
  python -I Tools/theater/build_theater_hall.py -- <polyhaven_dl_dir>
<polyhaven_dl_dir> holds the CC0 Poly Haven 1k textures velour_velvet, dark_wooden_planks, dirty_carpet and dense_sand
as <id>_diff_1k.jpg / <id>_nor_1k.jpg (curl from api.polyhaven.com/files/<id>).
Writes Assets/Theater/Art/Models/TheaterHall.fbx and Assets/Theater/Art/Textures/*.jpg.

The hall is one model in parts (each its own mesh, so each gets its own two lights in URP): Stage, StageHouse,
Curtains, Auditorium, Seats, Balcony, Backstage, Audience_0 to Audience_3 (seated people, a quarter of the house
each, shown by how famous the player is). Empties named PT_* mark the places the game needs (arrival, stage door,
stage manager, start mark, the five stage marks, the three stalls, the spotlight). Blender front = -y (the
audience side), which lands on Unity +Z. The stage floor is z = 0. Original procedural work; textures CC0.
Reuses the mesh tools of Tools/world/build_town_art.py (loaded without running its main).
"""
import math, os, random, shutil, sys
import bpy
from mathutils import Vector, Matrix

HERE = os.path.dirname(os.path.abspath(__file__))
TOWN = os.path.join(HERE, "..", "world", "build_town_art.py")
_src = open(TOWN).read()
_src = _src[:_src.rindex("\nmain()")]
_argv = sys.argv[sys.argv.index("--") + 1:]
PH = _argv[0]
sys.argv = sys.argv[:sys.argv.index("--") + 1] + ["/tmp/none", "/tmp/none", "/tmp/theater_town_art"]   # build_town_art's own args
_ns = {"__file__": TOWN, "__name__": "build_town_art"}
exec(compile(_src, "build_town_art.py", "exec"), _ns)
Mesh, clear, soften = _ns["Mesh"], _ns["clear"], _ns["soften"]

ART = os.path.join("Assets", "Theater", "Art")
MODELS, TEX = os.path.join(ART, "Models"), os.path.join(ART, "Textures")
os.makedirs(MODELS, exist_ok=True)
os.makedirs(TEX, exist_ok=True)
# meters per texture repeat (planar UVs by face)
_ns["UVS"].update({"th_velvet": 1.2, "th_velvet_dark": 1.2, "th_seat": 0.8, "th_wood": 2.4, "th_sand": 3.0, "th_carpet": 2.0,
                   "th_wall": 3.0, "th_wall_low": 3.0, "th_ceiling": 4.0, "th_drop": 6.0, "th_board": 2.4, "th_hay": 0.9, "th_white": 2.0, "th_backdrop": 24.0})
RND = random.Random(730)


def textures():
    for pid, key in (("velour_velvet", "velvet"), ("dark_wooden_planks", "planks"), ("dirty_carpet", "carpet"), ("dense_sand", "sand")):
        for kind in ("diff", "nor"):
            shutil.copy(os.path.join(PH, f"{pid}_{kind}_1k.jpg"), os.path.join(TEX, f"theater_{key}_{kind}.jpg"))


def backdrop_texture():
    """The painted backcloth: a summer evening over rolling pasture, a far ridge and a lone oak, in soft scenic
    paint (original, drawn here)."""
    from PIL import Image, ImageDraw, ImageFilter
    import numpy as np
    W, H = 1024, 512
    y = np.linspace(0, 1, H)[:, None]
    top, mid, low = np.array([0.16, 0.22, 0.42]), np.array([0.55, 0.50, 0.62]), np.array([0.95, 0.70, 0.45])
    sky = np.where(y < 0.55, top + (mid - top) * (y / 0.55), mid + (low - mid) * ((y - 0.55) / 0.45))
    img = np.repeat(sky[:, None, :], W, axis=1).reshape(H, W, 3)
    rnd = np.random.default_rng(731)
    im = Image.fromarray((img * 255).astype("uint8"))
    d = ImageDraw.Draw(im, "RGBA")
    for _ in range(14):                                         # soft clouds
        cx, cy, r = rnd.uniform(0, W), rnd.uniform(40, 220), rnd.uniform(40, 120)
        d.ellipse((cx - r * 2, cy - r * 0.35, cx + r * 2, cy + r * 0.35), fill=(250, 220, 210, 46))
    im = im.filter(ImageFilter.GaussianBlur(10))
    d = ImageDraw.Draw(im, "RGBA")
    def ridge(base, amp, freq, col, seed):
        r = np.random.default_rng(seed)
        ph = r.uniform(0, 6.28, 3)
        pts = [(0, H)]
        for x in range(0, W + 8, 8):
            t = x / W
            h = base - amp * (0.5 * np.sin(t * freq + ph[0]) + 0.3 * np.sin(t * freq * 2.3 + ph[1]) + 0.2 * np.sin(t * freq * 5.1 + ph[2]))
            pts.append((x, h))
        pts.append((W, H))
        d.polygon(pts, fill=col)
    ridge(330, 40, 5, (104, 98, 128, 255), 1)
    ridge(370, 30, 7, (86, 98, 84, 255), 2)
    ridge(420, 22, 4, (70, 88, 56, 255), 3)
    ridge(465, 14, 6, (58, 74, 44, 255), 4)
    # a lone oak on the near rise, and a post-and-rail fence line
    ox, oy = 760, 418
    d.rectangle((ox - 5, oy - 60, ox + 5, oy), fill=(48, 38, 30, 255))
    for k in range(9):
        a = rnd.uniform(-1.2, 1.2)
        d.ellipse((ox - 70 + k * 16 - 30, oy - 140 + abs(a) * 30, ox - 70 + k * 16 + 30, oy - 70 + abs(a) * 20), fill=(44, 62, 36, 255))
    for x in range(0, W, 46):
        d.rectangle((x, 452, x + 4, 482), fill=(74, 60, 48, 255))
    d.line((0, 460, W, 456), fill=(84, 70, 56, 255), width=3)
    d.line((0, 472, W, 469), fill=(84, 70, 56, 255), width=3)
    # A red barn painted round the cut in the cloth (x within 2.6 m of the middle, 4.2 m high: 42.7 px a meter),
    # so the way through to the stable reads as the barn's open door.
    cx, ground = W // 2, H
    wall_top, peak, half = H - 256, H - 345, 196
    d.polygon([(cx - half - 14, wall_top), (cx, peak - 10), (cx + half + 14, wall_top), (cx + half + 14, wall_top + 12),
               (cx, peak + 4), (cx - half - 14, wall_top + 12)], fill=(52, 48, 50, 255))          # roof edge
    d.polygon([(cx - half, wall_top + 8), (cx, peak + 6), (cx + half, wall_top + 8), (cx + half, ground), (cx - half, ground)],
              fill=(124, 46, 38, 255))
    for x in range(cx - half, cx + half, 14):                                                      # board lines
        d.line((x, peak + 14 + (wall_top - peak) * abs(x - cx) / half, x, ground), fill=(98, 34, 30, 255), width=1)
    d.rectangle((cx - 123, H - 191, cx + 123, ground), fill=(226, 218, 204, 255))                  # white door trim
    d.rectangle((cx - 111, H - 179, cx + 111, ground), fill=(30, 22, 18, 255))                     # the opening (cut away)
    d.rectangle((cx - 34, wall_top - 40, cx + 34, wall_top + 26), fill=(226, 218, 204, 255))       # hay door
    d.rectangle((cx - 28, wall_top - 34, cx + 28, wall_top + 20), fill=(104, 38, 32, 255))
    d.line((cx - 28, wall_top - 34, cx + 28, wall_top + 20), fill=(226, 218, 204, 255), width=4)
    d.line((cx + 28, wall_top - 34, cx - 28, wall_top + 20), fill=(226, 218, 204, 255), width=4)
    im = im.filter(ImageFilter.GaussianBlur(1.2))
    im.save(os.path.join(TEX, "theater_backdrop_diff.jpg"), quality=90)


def empty(name, at, yaw_deg=0.0):
    e = bpy.data.objects.new(name, None)
    e.location = at
    e.rotation_euler = (0, 0, math.radians(yaw_deg))
    bpy.context.scene.collection.objects.link(e)
    return e


def drape(m, mat, x0, x1, y, z0, z1, folds, depth=0.18, along="x", gather=1.0):
    """A pleated curtain hanging from z1 to z0 across x0..x1 at y (along x) or across y0..y1 at x (along y).
    Pleats are a sine wave, deeper at the bottom by gather; two skins back to back so it shows from both sides."""
    n = max(8, folds * 6)
    rows = 6
    for side in (0, 1):
        grid = []
        for j in range(rows + 1):
            z = z0 + (z1 - z0) * j / rows
            amp = depth * (gather + (1 - gather) * (j / rows))
            row = []
            for i in range(n + 1):
                t = i / n
                a = x0 + (x1 - x0) * t
                w = math.sin(t * folds * 2 * math.pi) * amp + (0.03 if side else -0.03)
                row.append(m.bm.verts.new((a, y + w, z) if along == "x" else (y + w, a, z)))
            grid.append(row)
        faces = []
        for j in range(rows):
            for i in range(n):
                q = [grid[j][i], grid[j][i + 1], grid[j + 1][i + 1], grid[j + 1][i]]
                if (side == 1) == (along == "x"):
                    q = q[::-1]
                faces.append(m.bm.faces.new(q))
        m._tag(faces, mat)


def seat(m, x, y, z, yaw=0.0):
    """A theater seat: upholstered seat and back, black iron standards, facing -y (the stage is at +y)."""
    m.box("th_seat", (x, y, z + 0.44), (0.48, 0.46, 0.1))
    m.box("th_seat", (x, y + 0.27, z + 0.78), (0.48, 0.09, 0.62), rot=(math.radians(-8), 0, 0))
    for sx in (-0.27, 0.27):
        m.box("th_iron", (x + sx, y + 0.04, z + 0.36), (0.05, 0.5, 0.72))
    m.box("th_gold", (x, y + 0.32, z + 1.1), (0.46, 0.02, 0.03))       # the brass rim on the back


def bust(m, x, y, z, mat, hair, rnd):
    """A seated theatergoer seen above the seat backs: rounded shoulders, neck, an oval head and hair, facing the
    stage (+y). Ordinary sizes and muted clothes: they are the house, not the show."""
    w = rnd.uniform(0.19, 0.23)
    zt = z + 0.5
    # The torso is wider than it is deep (a round one reads as a post from the stage), with upper arms down to the armrests.
    for v in m.lathe(mat, [(Vector((x, y, zt)), w * 0.9), (Vector((x, y, zt + 0.32)), w), (Vector((x, y, zt + 0.5)), w * 0.92),
                           (Vector((x, y, zt + 0.58)), w * 0.55), (Vector((x, y, zt + 0.6)), 0.0)], sides=10, tip=True):
        v.co.x = x + (v.co.x - x) * 1.12
        v.co.y = y + (v.co.y - y) * 0.62
    for sx in (-1, 1):
        m.box(mat, (x + sx * w * 1.1, y - 0.03, zt + 0.25), (0.075, 0.13, 0.4), rot=(0, sx * math.radians(6), 0))
    skin = "th_skin" + str(rnd.randint(0, 2))
    m.cyl(skin, (x, y, zt + 0.56), 0.05, 0.1, sides=8)
    x += rnd.uniform(-0.025, 0.025)                    # a slight lean: nobody sits bolt upright
    hz = zt + 0.66
    head = [(Vector((x, y, hz)), 0.06), (Vector((x, y, hz + 0.06)), 0.088), (Vector((x, y, hz + 0.14)), 0.094),
            (Vector((x, y, hz + 0.21)), 0.07), (Vector((x, y, hz + 0.245)), 0.0)]
    for v in m.lathe(skin, head, sides=10, tip=True):
        v.co.y += (v.co.y - y) * 0.15
    long_hair = rnd.random() < 0.45
    cap = [(Vector((x, y + 0.012, hz + 0.08 - (0.12 if long_hair else 0.0))), 0.098 if long_hair else 0.096),
           (Vector((x, y + 0.012, hz + 0.16)), 0.1), (Vector((x, y + 0.01, hz + 0.225)), 0.075), (Vector((x, y, hz + 0.26)), 0.0)]
    m.lathe(hair, cap, sides=10, tip=True)
    if long_hair and rnd.random() < 0.35:              # some wear it up in a bun
        m.lathe(hair, [(Vector((x, y - 0.1, hz + 0.1)), 0.0), (Vector((x, y - 0.1, hz + 0.14)), 0.05),
                       (Vector((x, y - 0.1, hz + 0.2)), 0.04), (Vector((x, y - 0.1, hz + 0.22)), 0.0)], sides=8, tip=True)


def stage():
    m = Mesh("Stage")
    # The stage floor: dark planks from the apron to the back wall, sand footing for the horses on top.
    m.box("th_wood", (0, 8.0, -0.6), (32, 20.0, 1.2))                     # y -2 .. 18
    m.box("th_wood", (0, -3.0, -0.6), (23, 2.0, 1.2))                     # the apron's front, y -4 .. -2
    m.box("th_sand", (0, 7.2, 0.01), (21.6, 18.4, 0.05))                   # footing, y -2 .. 16.4
    m.box("th_gold", (0, -4.0, -0.05), (23.2, 0.12, 0.12))                # brass nosing on the apron edge
    m.box("th_wall_low", (0, -4.02, -0.75), (23.0, 0.06, 1.3))            # the apron's face down to the pit
    m.box("th_wall_low", (0, -4.08, -1.8), (34.4, 0.1, 3.6))             # closes the space under the stage from the house
    # Footlights in a brass trough along the edge.
    m.box("th_iron", (0, -3.7, 0.06), (20.5, 0.28, 0.12))
    for k in range(29):
        m.box("th_bulb", (-10 + k * (20 / 28), -3.72, 0.14), (0.16, 0.08, 0.06))
    # Five brass stage marks the acts are cued on (centre, and four round it).
    for x, y in ((0, 7), (-6, 4), (6, 4), (-6, 11), (6, 11)):
        m.cyl("th_gold", (x, y, 0.035), 0.35, 0.012, sides=16)
    # Orchestra pit in front, with a rail on the audience side.
    m.box("th_wall_low", (0, -6.0, -2.6), (26, 4.0, 0.2))
    m.box("th_black", (0, -6.0, -3.3), (27.0, 4.8, 1.2))                   # solid under the pit floor
    m.box("th_wall_low", (0, -8.0, -1.6), (26, 0.2, 2.0))
    m.box("th_gold", (0, -8.0, -0.55), (26, 0.1, 0.1))
    for x in range(-12, 13, 3):
        m.box("th_gold", (x, -8.0, -0.6), (0.06, 0.06, 0.1))
        m.box("th_iron", (x, -6.6, -2.25), (0.5, 0.5, 0.5))                # music stands
    # The orchestra's chairs behind the stands, and the conductor's stand at the rail.
    for x in range(-12, 13, 3):
        for dx in (-0.7, 0.7):
            m.box("th_iron", (x + dx, -7.2, -2.27), (0.42, 0.42, 0.46))    # chairs; the players come with the audience
    m.box("th_wood", (0, -4.6, -1.9), (0.9, 0.5, 1.2))
    return m.finish()


def stage_house():
    m = Mesh("StageHouse")
    # Proscenium: the arch wall between house and stage, opening 21 m by 10 m.
    m.box("th_wall", (-13.75, 1.4, 8.0), (6.5, 0.8, 16.0))
    m.box("th_wall", (13.75, 1.4, 8.0), (6.5, 0.8, 16.0))
    m.box("th_wall", (0, 1.4, 13.0), (21.0, 0.8, 6.0))
    # The gilt frame round the opening, with pilasters and a crest.
    for sx in (-1, 1):
        m.box("th_gold", (sx * 10.8, 0.92, 5.0), (0.6, 0.25, 10.0))
        m.box("th_gold", (sx * 11.6, 0.95, 5.0), (0.25, 0.2, 10.0))
        m.box("th_gold", (sx * 11.2, 0.9, 0.25), (1.6, 0.4, 0.5))
        m.box("th_gold", (sx * 11.2, 0.9, 10.1), (1.7, 0.35, 0.5))
    m.box("th_gold", (0, 0.92, 10.3), (22.2, 0.25, 0.6))
    m.box("th_gold", (0, 0.95, 11.0), (22.6, 0.2, 0.2))
    m.cyl("th_gold", (0, 0.9, 10.6), 1.4, 0.3, sides=20, rot=Matrix.Translation((0, 0.9, 11.4)) @ Matrix.Rotation(math.radians(90), 4, 'X'))
    # Second pass: fluted pilasters with capitals and bases, a gilt arch over the opening, rosettes,
    # and red velvet panels in gilt frames on the proscenium wall either side.
    for sx in (-1, 1):
        for k in range(5):
            m.box("th_gold", (sx * (10.45 + k * 0.3), 0.8, 5.0), (0.12, 0.1, 9.0))
        m.box("th_gold", (sx * 11.05, 0.78, 9.75), (1.9, 0.3, 0.35))          # capital
        m.box("th_gold", (sx * 11.05, 0.78, 9.45), (1.6, 0.25, 0.12))
        m.box("th_gold", (sx * 11.05, 0.78, 0.45), (1.9, 0.3, 0.5))           # base
        m.box("th_seat", (sx * 14.2, 0.98, 5.4), (3.2, 0.04, 6.4))           # velvet panel
        for dz in (2.15, 8.65):
            m.box("th_gold", (sx * 14.2, 0.95, dz), (3.4, 0.08, 0.14))
        for dx in (-1.65, 1.65):
            m.box("th_gold", (sx * 14.2 + dx, 0.95, 5.4), (0.14, 0.08, 6.64))
        m.cyl("th_gold", (sx * 14.2, 0.9, 10.2), 0.55, 0.12, sides=16,
              rot=Matrix.Rotation(math.radians(90), 4, 'X'))
    SEG = 14
    for i in range(SEG):
        t0, t1 = i / SEG, (i + 1) / SEG
        x0, x1 = -10.6 + 21.2 * t0, -10.6 + 21.2 * t1
        z0 = 11.3 + 1.1 * math.sin(math.pi * t0)
        z1 = 11.3 + 1.1 * math.sin(math.pi * t1)
        m.beam("th_gold", (x0, 0.86, z0), (x1, 0.86, z1), 0.16)
        if i % 2 == 0 and 0 < i < SEG - 1:
            xc, zc = (x0 + x1) / 2, (z0 + z1) / 2 + 0.5
            m.cyl("th_gold", (xc, 0.9, zc), 0.22, 0.1, sides=12,
                  rot=Matrix.Rotation(math.radians(90), 4, 'X'))
    # Stage house walls, back wall with its gap to the backstage stable, and the fly tower roof.
    m.box("th_board", (-16.2, 9.8, 8.5), (0.4, 16.0, 17.0))
    m.box("th_board", (16.2, 9.8, 8.5), (0.4, 16.0, 17.0))
    m.box("th_board", (-9.75, 18.0, 8.5), (12.5, 0.4, 17.0))
    m.box("th_board", (9.75, 18.0, 8.5), (12.5, 0.4, 17.0))
    m.box("th_board", (0, 18.0, 11.2), (7.0, 0.4, 11.6))
    m.box("th_ceiling", (0, 9.8, 17.2), (32.8, 16.8, 0.4))
    # Fly gallery and pipes with lamps hanging over the stage.
    for y in (4.0, 8.5, 13.0):
        m.box("th_iron", (0, y, 11.5), (22, 0.08, 0.08))
        for x in range(-9, 10, 3):
            m.cyl("th_iron", (x, y, 11.0), 0.14, 0.42, sides=8)
            m.cyl("th_bulb", (x, y, 10.98), 0.11, 0.03, sides=8)
    for sx in (-1, 1):
        m.box("th_wood", (sx * 15.2, 9.8, 8.0), (1.6, 15.0, 0.15))
        m.box("th_iron", (sx * 14.45, 9.8, 9.0), (0.05, 15.0, 0.05))
    return m.finish()


def curtains():
    m = Mesh("Curtains")
    # Main red drape gathered at each side of the opening, and a scalloped valance across the top.
    for sx in (-1, 1):
        drape(m, "th_velvet", sx * 10.4, sx * 7.6, 2.0, 0.0, 10.0, 7, depth=0.16, gather=0.55)
        m.box("th_gold", (sx * 8.2, 2.25, 3.2), (0.9, 0.1, 0.12))          # tie-backs
    drape(m, "th_velvet", -10.6, 10.6, 2.0, 8.4, 10.2, 22, depth=0.12, gather=1.0)
    m.box("th_gold", (0, 1.82, 8.42), (21.0, 0.06, 0.12))                  # fringe
    # Black masking legs down both sides and a borders line overhead.
    for y in (5.5, 10.0, 14.0):
        for sx in (-1, 1):
            drape(m, "th_velvet_dark", sx * 12.6, sx * 10.8, y, 0.0, 11.0, 3, depth=0.1)
        drape(m, "th_velvet_dark", -12.6, 12.6, y, 9.0, 11.5, 14, depth=0.08)
    # The painted backcloth across the back, with the way through to the stable in the middle (a cut cloth).
    m.box("th_backdrop", (-7.3, 16.9, 6.0), (9.4, 0.06, 12.0))
    m.box("th_backdrop", (7.3, 16.9, 6.0), (9.4, 0.06, 12.0))
    m.box("th_backdrop", (0, 16.9, 8.1), (5.2, 0.06, 7.8))
    m.box("th_iron", (0, 16.85, 12.05), (24.4, 0.12, 0.12))             # its batten
    o = m.finish(recalc=False)        # the drapes are open sheets with their own winding: a normals recount turns both skins one way
    # The painting spans the three pieces as one picture. (Not build_town_art's set_uv_rect: that turns every
    # face on the +y side of the model to face +y, which hid the cloth from the house.)
    me = o.data
    idx = [i for i, mt in enumerate(me.materials) if mt.name == "th_backdrop"]
    sel = [p for p in me.polygons if p.material_index in idx and abs(p.normal.y) > 0.9]
    xs = [me.vertices[vi].co.x for p in sel for vi in p.vertices]
    zs = [me.vertices[vi].co.z for p in sel for vi in p.vertices]
    x0, x1, z0, z1 = min(xs), max(xs), min(zs), max(zs)
    uvl = me.uv_layers.active.data
    for p in sel:
        for li in p.loop_indices:
            c = me.vertices[me.loops[li].vertex_index].co
            uvl[li].uv = ((c.x - x0) / (x1 - x0), (c.z - z0) / (z1 - z0))
    return o


AUD_Y0, ROWS, ROW_D, RISE = -10.0, 14, 0.95, 0.24        # first row's y, rows, row pitch, rise per row
SECTIONS = ((-15.6, -5.4), (-3.9, 3.9), (5.4, 15.6))      # seat blocks across the house (aisles between)


def row_z(j):
    return -2.0 + j * RISE


def auditorium():
    m = Mesh("Auditorium")
    # Raked floor in tiers, carpet in the aisles.
    for j in range(ROWS + 1):
        y = AUD_Y0 - j * ROW_D
        z = row_z(j)
        m.box("th_wood", (0, y + ROW_D / 2 - 0.475, z - 1.5), (34, ROW_D, 3.0))
        for a, b in ((-5.4, -3.9), (3.9, 5.4), (-17, -15.6), (15.6, 17)):
            m.box("th_carpet", ((a + b) / 2, y + ROW_D / 2 - 0.475, z + 0.005), (b - a, ROW_D, 0.02))
    m.box("th_carpet", (0, -9.0, -1.99), (34, 2.0, 0.02))               # cross aisle in front of the first row
    m.box("th_wood", (0, -9.0, -3.5), (34, 2.0, 3.0))                   # under the cross aisle
    for sx in (-1, 1):                                                    # floor beside the pit
        m.box("th_wood", (sx * 15.25, -6.0, -3.5), (3.5, 4.0, 3.0))
    back = AUD_Y0 - ROWS * ROW_D                                          # about -23.3
    m.box("th_wood", (0, back - 5.0, row_z(ROWS) - 1.5), (34, 10.0, 3.0))    # promenade under the balcony
    m.box("th_carpet", (0, back - 5.0, row_z(ROWS) + 0.005), (34, 10.0, 0.02))
    yb = back - 10.0
    # Side walls: burgundy below, cream plaster with pilasters above; the back wall with doors.
    for sx in (-1, 1):
        m.box("th_wall_low", (sx * 17.2, (yb + 1.0) / 2, 0.0), (0.4, 1.0 - yb, 4.0))
        m.box("th_wall", (sx * 17.2, (yb + 1.0) / 2, 9.0), (0.4, 1.0 - yb, 14.0))
        for y in range(-4, int(yb), -5):
            m.box("th_gold", (sx * 16.95, y, 9.0), (0.12, 0.5, 14.0))
            m.box("th_bulb", (sx * 16.9, y + 1.0, 4.6), (0.08, 0.22, 0.32))   # wall sconces
            m.box("th_gold", (sx * 16.92, y + 1.0, 4.35), (0.14, 0.4, 0.12))
        # Red silk panels in gilt frames between the pilasters, a gilt chair rail and wainscot panels below.
        for y in range(-4, int(yb) + 5, -5):
            yc = y - 2.5
            m.box("th_seat", (sx * 16.98, yc, 9.6), (0.06, 3.6, 7.6))
            for dz in (5.75, 13.45):
                m.box("th_gold", (sx * 16.94, yc, dz), (0.1, 3.8, 0.14))
            for dy in (-1.85, 1.85):
                m.box("th_gold", (sx * 16.94, yc + dy, 9.6), (0.1, 0.14, 7.8))
            for k in (-1, 1):
                m.box("th_wall_low", (sx * 16.97, yc + k * 1.1, 1.0), (0.08, 1.8, 1.4))
                m.box("th_gold", (sx * 16.95, yc + k * 1.1, 1.0), (0.06, 1.9, 1.5))
        m.box("th_gold", (sx * 16.96, (yb + 1.0) / 2, 2.05), (0.12, 1.0 - yb, 0.1))
    m.box("th_wall_low", (0, yb, 2.5), (34.8, 0.4, 9.0))
    m.box("th_wall", (0, yb, 11.5), (34.8, 0.4, 9.0))
    for x in (-8, 8):
        m.box("th_wood", (x, yb + 0.22, row_z(ROWS) + 1.2), (1.8, 0.06, 2.4))
        m.box("th_bulb", (x, yb + 0.25, row_z(ROWS) + 2.7), (0.7, 0.05, 0.22))   # EXIT
    # Ceiling with a coffered rim and a round dome over the middle, and the chandelier.
    m.box("th_ceiling", (0, (yb + 1.0) / 2, 16.2), (34.8, 1.0 - yb, 0.4))
    for y in range(-4, int(yb), -5):
        m.box("th_gold", (0, y, 15.9), (34.0, 0.25, 0.2))
    m.lathe("th_ceiling", [(Vector((0, -14, 15.95)), 7.5), (Vector((0, -14, 17.0)), 6.8), (Vector((0, -14, 17.8)), 5.0),
                           (Vector((0, -14, 18.3)), 2.6), (Vector((0, -14, 18.4)), 0.0)], sides=28, flip=True)
    m.cyl("th_gold", (0, -14, 15.85), 7.7, 0.18, sides=28, cap=False)
    m.cyl("th_iron", (0, -14, 14.6), 0.03, 3.8, sides=6)
    for ring, (r, z, n) in enumerate(((2.2, 13.6, 14), (1.5, 14.2, 10), (0.8, 14.8, 6))):
        m.cyl("th_gold", (0, -14, z - 0.04), r, 0.08, sides=24)
        for k in range(n):
            a = 2 * math.pi * k / n
            m.cyl("th_bulb", (r * math.cos(a), -14 + r * math.sin(a), z + 0.02), 0.07, 0.22, sides=8, r1=0.03)
    m.lathe("th_gold", [(Vector((0, -14, 13.0)), 0.25), (Vector((0, -14, 13.4)), 0.5), (Vector((0, -14, 13.7)), 0.0)], sides=12)
    return m.finish()


def seats_and_people():
    seats = Mesh("Seats")
    crowd = [Mesh(f"Audience_{k}") for k in range(4)]
    coats = ["aud_navy", "aud_gray", "aud_wine", "aud_black", "aud_cream", "aud_green", "aud_camel"]
    hairs = ["aud_hair0", "aud_hair1", "aud_hair2", "aud_hair3"]
    rnd = random.Random(731)
    for j in range(ROWS):
        y = AUD_Y0 - j * ROW_D - 0.1
        z = row_z(j)
        for a, b in SECTIONS:
            n = int((b - a) / 0.56)
            for i in range(n):
                x = a + (b - a) * (i + 0.5) / n
                seat(seats, x, y, z)
                k = rnd.randrange(4)
                bust(crowd[k], x, y - 0.05, z, rnd.choice(coats), rnd.choice(hairs), rnd)
    # The orchestra in the pit, in black: there whenever the house is open (the first audience group).
    prnd = random.Random(733)
    for x in range(-12, 13, 3):
        for dx in (-0.7, 0.7):
            bust(crowd[0], x + dx, -7.2, -2.55, "aud_black", "aud_hair" + str(prnd.randint(0, 3)), prnd)
    # Balcony seats (four rows on the balcony tiers).
    for j in range(4):
        y = BAL_Y0 - j * 1.0
        z = BAL_Z + 0.4 + j * 0.45
        for a, b in ((-15.6, -1.0), (1.0, 15.6)):
            n = int((b - a) / 0.56)
            for i in range(n):
                x = a + (b - a) * (i + 0.5) / n
                seat(seats, x, y, z)
                k = rnd.randrange(4)
                bust(crowd[k], x, y - 0.05, z, rnd.choice(coats), rnd.choice(hairs), rnd)
    # A couple in each of two private boxes (seated on the box chairs built with the balcony).
    brnd = random.Random(735)
    for k, (sx, y) in ((1, BOXES[0]), (2, BOXES[3])):
        for dy, r in BOX_SEATS:
            bust(crowd[k], sx * r, y + dy - 0.05, BOX_Z, brnd.choice(coats), brnd.choice(hairs), brnd)
    return [seats.finish()] + [c.finish() for c in crowd]


BAL_Y0, BAL_Z = -27.0, 5.2


# The private boxes on the side walls: (side, y of the box's middle). Their floor is at BOX_Z; the bowed front
# stands out from the wall to BOX_R at its ends and BOX_R - BOX_BOW at its middle.
BOXES = ((-1, -6.0), (-1, -13.0), (1, -6.0), (1, -13.0))
BOX_Z, BOX_R, BOX_BOW, BOX_HW, BOX_SEG = 6.35, 15.0, 0.32, 1.8, 6
BOX_SEATS = ((0.3, 15.45), (0.3, 16.05))          # (dy, r) of the two front chairs in each box


def box_front_r(dy):
    """Distance of a box's front from the hall's middle line at dy along the box: a shallow bow."""
    return BOX_R - BOX_BOW * (1.0 - (dy / BOX_HW) ** 2)


def bowed(m, mat, sx, y, off, thick, z0, z1, half=BOX_HW):
    """One band of a bowed box front: BOX_SEG straight pieces along the bow, the face toward the house off meters
    proud of the bow, thick meters deep toward the wall."""
    for i in range(BOX_SEG):
        d0 = -half + 2 * half * i / BOX_SEG
        d1 = -half + 2 * half * (i + 1) / BOX_SEG
        r0, r1 = box_front_r(d0 * BOX_HW / half) - off, box_front_r(d1 * BOX_HW / half) - off
        dx, dyy = sx * (r1 - r0), d1 - d0
        L = math.hypot(dx, dyy) + 0.012                 # a hair long so the joints close
        yaw = math.atan2(-dx, dyy)
        nx, ny = math.cos(yaw), math.sin(yaw)          # the piece's local x (its depth) in plan
        rc = (r0 + r1) / 2
        cx, cy = sx * rc, y + (d0 + d1) / 2
        # local +x must point toward the wall (away from the house) so thick grows inward
        sgn = 1.0 if nx * sx > 0 else -1.0
        cx += sgn * nx * thick / 2
        cy += sgn * ny * thick / 2
        m.box(mat, (cx, cy, (z0 + z1) / 2), (thick, L, z1 - z0), rot=(0, 0, yaw))


def ycyl(m, mat, c, r, h, sides=8):
    """A cylinder lying along y, centered on c."""
    m.cyl(mat, (0, 0, 0), r, h, sides=sides, rot=Matrix.Translation((c[0], c[1] - h / 2, c[2])) @ Matrix.Rotation(math.radians(-90), 4, 'X'))


def xcyl(m, mat, x0, x1, y, z, r, sides=10):
    """A cylinder lying along x from x0 to x1."""
    m.cyl(mat, (0, 0, 0), r, x1 - x0, sides=sides, rot=Matrix.Translation((x0, y, z)) @ Matrix.Rotation(math.radians(90), 4, 'Y'))


def oval(m, mat, c, axis, ry, rz, depth, sides=12):
    """A flat oval boss: a cylinder of depth along +x (axis 'x', scaled by the side sign in depth) or +y ('y'),
    with an elliptical face ry wide and rz tall."""
    n0 = len(m.bm.verts)
    if axis == 'x':
        sg = 1 if depth > 0 else -1
        m.cyl(mat, (0, 0, 0), 1.0, abs(depth), sides=sides, rot=Matrix.Translation(c) @ Matrix.Rotation(math.radians(90 * sg), 4, 'Y'))
    else:
        m.cyl(mat, (0, 0, 0), 1.0, depth, sides=sides, rot=Matrix.Translation(c) @ Matrix.Rotation(math.radians(-90), 4, 'X'))
    m.bm.verts.ensure_lookup_table()
    for v in m.bm.verts[n0:]:
        o = v.co - Vector(c)
        if axis == 'x':
            v.co = Vector(c) + Vector((o.x, o.y * ry, o.z * rz))
        else:
            v.co = Vector(c) + Vector((o.x * ry, o.y, o.z * rz))


def tied_drape(m, mat, sx, y_out, y_in, r, z0, z1, z_tie, folds=3, depth=0.09):
    """A box curtain hung from z1 at its outer edge y_out, its inner edge y_in drawn back to a tie at z_tie, so it
    falls in an hourglass: full width at the top, gathered at the tie, loosening a little below. Two skins."""
    n, rows = folds * 6, 5
    for side in (0, 1):
        grid = []
        for j in range(rows + 1):
            t_z = j / rows
            z = z0 + (z1 - z0) * t_z
            if z >= z_tie:
                wf = 0.28 + 0.72 * ((z - z_tie) / (z1 - z_tie)) ** 1.4
            else:
                wf = 0.28 + 0.2 * ((z_tie - z) / (z_tie - z0))
            amp = depth * (0.55 + 0.6 * (1 - wf))
            row = []
            for i in range(n + 1):
                u = i / n
                a = y_out + (y_in - y_out) * u * wf
                w = math.sin(u * folds * 2 * math.pi) * amp + (0.02 if side else -0.02)
                row.append(m.bm.verts.new((sx * (r - w), a, z)))
            grid.append(row)
        faces = []
        for j in range(rows):
            for i in range(n):
                q = [grid[j][i], grid[j][i + 1], grid[j + 1][i + 1], grid[j + 1][i]]
                if side == 0:
                    q = q[::-1]
                faces.append(m.bm.faces.new(q))
        m._tag(faces, mat)


def valance(m, mat, sx, y, z_top, swags=3):
    """The pelmet across the top of a box opening: festoons that sag between hang points, following the bow."""
    n_per, rows = 6, 3
    n = n_per * swags
    for side in (0, 1):
        grid = []
        for j in range(rows + 1):
            row = []
            for i in range(n + 1):
                dy = -BOX_HW + 2 * BOX_HW * i / n
                t = (i % n_per) / n_per if i < n else 0.0
                drop = 0.16 + 0.24 * math.sin(math.pi * t)
                z = z_top - drop * (j / rows)
                bulge = 0.05 * math.sin(math.pi * t) * (j / rows)
                r = box_front_r(dy) + 0.06 - bulge + (0.018 if side else -0.018)
                row.append(m.bm.verts.new((sx * r, y + dy, z)))
            grid.append(row)
        faces = []
        for j in range(rows):
            for i in range(n):
                q = [grid[j][i], grid[j][i + 1], grid[j + 1][i + 1], grid[j + 1][i]]
                if (side == 0) == (sx > 0):
                    q = q[::-1]
                faces.append(m.bm.faces.new(q))
        m._tag(faces, mat)


def solid_profile(m, mat, sx, prof, wall, y0, y1):
    """A closed solid between the wall (at r = wall) and a carved profile [(r, z)] given top to bottom, y0..y1
    deep: all quads, so it imports cleanly."""
    vs = []
    for r, z in prof:
        vs.append([m.bm.verts.new((sx * r, yy, z)) for yy in (y0, y1)] + [m.bm.verts.new((sx * wall, yy, z)) for yy in (y0, y1)])
    faces = []
    for a, b in zip(vs, vs[1:]):
        faces.append(m.bm.faces.new((a[0], b[0], b[2], a[2])))      # the y0 side
        faces.append(m.bm.faces.new((a[3], b[3], b[1], a[1])))      # the y1 side
        faces.append(m.bm.faces.new((a[1], b[1], b[0], a[0])))      # the carved face
        faces.append(m.bm.faces.new((a[2], b[2], b[3], a[3])))      # against the wall
    t, u = vs[0], vs[-1]
    faces.append(m.bm.faces.new((t[0], t[2], t[3], t[1])))
    faces.append(m.bm.faces.new((u[1], u[3], u[2], u[0])))
    m._tag(faces, mat)


def corbel(m, sx, y):
    """A carved bracket under a box: a gilt body curving out from the wall in an ogee, a raised rib on its
    face, and gilt volutes at both ends."""
    wall, top, bot = 17.0, BOX_Z - 0.66, BOX_Z - 1.86
    reach = wall - (box_front_r(0.0) + 0.35)        # how far it stands out at the top
    def rr(t):                                         # t 0 (bottom) .. 1 (top): an ogee from the wall outward
        s = t * t * (3 - 2 * t)
        return wall - 0.18 - (reach - 0.18) * (0.15 + 0.85 * s)
    def zz(t):
        return bot + (top - bot) * t
    prof = [(rr(1 - i / 6) + 0.05, zz(1 - i / 6)) for i in range(7)]      # top to bottom, just inside the rib
    solid_profile(m, "th_gold", sx, prof, wall, y - 0.1, y + 0.1)
    pts = [(rr(i / 6), zz(i / 6)) for i in range(7)]
    for (ra, za), (rb, zb) in zip(pts, pts[1:]):
        m.beam("th_gold", (sx * ra, y, za), (sx * rb, y, zb), 0.1, 0.24)
    ycyl(m, "th_gold", (sx * (rr(0) + 0.02), y, bot + 0.02), 0.1, 0.3, sides=8)       # the bottom scroll
    ycyl(m, "th_gold", (sx * (rr(1) - 0.02), y, top - 0.03), 0.075, 0.3, sides=8)      # the top scroll
    m.box("th_gold", (sx * (wall - 0.04), y, bot - 0.12), (0.1, 0.24, 0.22))           # a drop under the bracket


def private_box(m, sx, y):
    z = BOX_Z
    # Floor: strips across the bow, from just inside the front to the wall.
    for i in range(BOX_SEG):
        d0 = -BOX_HW + 2 * BOX_HW * i / BOX_SEG
        d1 = d0 + 2 * BOX_HW / BOX_SEG
        r_in = (box_front_r(d0) + box_front_r(d1)) / 2 + 0.04
        m.box("th_wall", (sx * (r_in + 17.05) / 2, y + (d0 + d1) / 2, z - 0.12), (17.05 - r_in, d1 - d0, 0.24))
    m.box("th_carpet", (sx * (BOX_R + 0.25 + 16.84) / 2, y, z + 0.006), (16.84 - BOX_R - 0.25, 2 * BOX_HW - 0.1, 0.012))
    # The bowed front: a bellied gilt band under the floor, an ivory soffit, the parapet with gilt mouldings and
    # ribs, and a velvet-padded ledge on a gilt rail.
    bowed(m, "th_wall", sx, y, -0.06, 0.3, z - 0.62, z - 0.36)          # soffit, set back
    bowed(m, "th_gold", sx, y, 0.08, 0.34, z - 0.38, z - 0.1)           # the belly
    bowed(m, "th_gold", sx, y, 0.04, 0.22, z - 0.12, z + 0.06)          # base moulding
    bowed(m, "th_wall", sx, y, 0.0, 0.13, z + 0.02, z + 0.74)           # parapet
    bowed(m, "th_gold", sx, y, 0.035, 0.2, z + 0.68, z + 0.8)           # top moulding
    bowed(m, "th_velvet", sx, y, 0.07, 0.36, z + 0.78, z + 0.92)         # padded ledge
    for d in (-1.35, -0.7, 0.7, 1.35):                                     # gilt ribs on the parapet face
        r = box_front_r(d) - 0.02
        m.box("th_gold", (sx * r, y + d, z + 0.38), (0.06, 0.07, 0.64))
    for d in (-1.02, 1.02):                                                # small gilt rosettes between the ribs
        oval(m, "th_gold", (sx * (box_front_r(d) + 0.01), y + d, z + 0.38), 'x', 0.09, 0.09, -sx * 0.06, sides=8)
    # The cartouche on the middle: a gilt oval shield with a red field, a boss, a crown and side scrolls.
    rc = box_front_r(0.0)
    oval(m, "th_gold", (sx * (rc + 0.02), y, z + 0.38), 'x', 0.26, 0.3, -sx * 0.08, sides=14)
    oval(m, "th_wall_low", (sx * (rc - 0.04), y, z + 0.38), 'x', 0.18, 0.22, -sx * 0.04, sides=14)
    oval(m, "th_gold", (sx * (rc - 0.07), y, z + 0.38), 'x', 0.06, 0.06, -sx * 0.04, sides=8)
    m.box("th_gold", (sx * (rc - 0.03), y, z + 0.72), (0.1, 0.2, 0.08))
    for d in (-1, 1):                                                      # leaf sprays either side
        for k, zz in enumerate((z + 0.28, z + 0.5)):
            m.box("th_gold", (sx * (rc - 0.03), y + d * 0.34, zz), (0.04, 0.2, 0.05), rot=(d * math.radians(35 if k else -35), 0, 0))
    # Sides and back: partitions with gilt colonnettes at their front corners, a dark red back wall.
    m.box("th_wall_low", (sx * 16.88, y, z + 2.0), (0.08, 2 * BOX_HW, 4.0))
    for d in (-BOX_HW - 0.06, BOX_HW + 0.06):
        m.box("th_wall", (sx * (BOX_R + 0.08 + 16.95) / 2, y + d, z + 2.0), (16.95 - BOX_R - 0.08, 0.16, 4.1))
        m.cyl("th_gold", (sx * (BOX_R + 0.06), y + d, z + 1.0), 0.075, 3.05, sides=8)
        m.cyl("th_gold", (sx * (BOX_R + 0.06), y + d, z + 3.95), 0.11, 0.12, sides=8, r1=0.075)
        m.box("th_gold", (sx * (BOX_R + 0.06), y + d, z + 4.06), (0.24, 0.24, 0.1))
    # Canopy: an ivory hood following the bow with a gilt cornice and cresting.
    zc = z + 4.1
    for i in range(BOX_SEG):
        d0 = -BOX_HW + 2 * BOX_HW * i / BOX_SEG
        d1 = d0 + 2 * BOX_HW / BOX_SEG
        r_in = (box_front_r(d0) + box_front_r(d1)) / 2 + 0.04
        m.box("th_wall", (sx * (r_in + 17.0) / 2, y + (d0 + d1) / 2, zc + 0.15), (17.0 - r_in, d1 - d0, 0.3))
    bowed(m, "th_gold", sx, y, 0.06, 0.24, zc - 0.06, zc + 0.08, half=BOX_HW + 0.14)
    bowed(m, "th_gold", sx, y, 0.03, 0.2, zc + 0.28, zc + 0.36, half=BOX_HW + 0.14)
    m.box("th_gold", (sx * (box_front_r(0) + 0.02), y, zc + 0.52), (0.1, 0.5, 0.32))      # crest over the middle
    # Red velvet curtains tied back each side, and a festooned valance across the top.
    for d in (-1, 1):
        tied_drape(m, "th_velvet", sx, y + d * (BOX_HW - 0.02), y + d * 0.75, BOX_R + 0.3, z + 0.1, zc - 0.05, z + 1.55, folds=2, depth=0.09)
        r = BOX_R + 0.2
        m.cyl("th_gold", (sx * r, y + d * (BOX_HW - 0.28), z + 1.5), 0.06, 0.14, sides=8)   # tassel tie
        m.cyl("th_gold", (sx * r, y + d * (BOX_HW - 0.28), z + 1.2), 0.025, 0.3, sides=6, r1=0.05)
    valance(m, "th_velvet", sx, y, zc - 0.06)
    # Two chairs at the front of every box.
    for dy, r in BOX_SEATS:
        seat(m, sx * r, y + dy, z)
    corbel(m, sx, y - 1.1)
    corbel(m, sx, y + 1.1)


def balcony():
    m = Mesh("Balcony")
    back = AUD_Y0 - ROWS * ROW_D - 10.0
    # A deep balcony over the back of the house on two columns.
    for j in range(5):
        y0 = BAL_Y0 + 1.0 - j * 1.0
        m.box("th_wood", (0, (y0 + back) / 2, BAL_Z + j * 0.45 - 0.2), (34, y0 - back, 0.4 + j * 0.0))
    m.box("th_ceiling", (0, (BAL_Y0 + 1.0 + back) / 2, BAL_Z - 0.6), (34, BAL_Y0 + 1.0 - back, 0.4))
    # Its front: an ivory fascia with burgundy raised panels in gilt frames (a rosette on each), gilt mouldings
    # top and bottom, a velvet-padded rail, and candle sconces between the panels.
    yf = BAL_Y0 + 1.15                                    # the fascia's face toward the stage
    W = 34.3
    m.box("th_wall", (0, yf - 0.16, BAL_Z - 0.03), (W, 0.32, 1.74))            # z 4.3 .. 6.04
    m.box("th_gold", (0, yf - 0.14, BAL_Z - 0.86), (W, 0.4, 0.14))             # bottom moulding
    m.box("th_gold", (0, yf - 0.15, BAL_Z - 0.68), (W, 0.36, 0.07))
    m.box("th_gold", (0, yf - 0.16, BAL_Z + 0.68), (W, 0.37, 0.07))            # frieze bead
    m.box("th_gold", (0, yf - 0.16, BAL_Z + 0.84), (W, 0.42, 0.1))             # under the rail
    m.box("th_velvet", (0, yf - 0.17, BAL_Z + 0.93), (W, 0.4, 0.1))
    xcyl(m, "th_velvet", -W / 2, W / 2, yf - 0.1, BAL_Z + 0.96, 0.15, sides=12)   # the padded roll
    for i in range(16):
        x = -15.0 + i * 2.0
        m.box("th_gold", (x, yf + 0.02, BAL_Z - 0.02), (1.46, 0.06, 1.0))      # frame
        m.box("th_wall_low", (x, yf + 0.045, BAL_Z - 0.02), (1.28, 0.06, 0.82))  # raised panel
        oval(m, "th_gold", (x, yf + 0.07, BAL_Z - 0.02), 'y', 0.13, 0.13, 0.05, sides=8)
    for i in range(8):
        x = -14.0 + i * 4.0
        m.box("th_gold", (x, yf + 0.02, BAL_Z + 0.1), (0.14, 0.05, 0.36))     # back plate
        m.box("th_gold", (x, yf + 0.14, BAL_Z + 0.02), (0.04, 0.22, 0.04))     # arm
        m.cyl("th_gold", (x, yf + 0.26, BAL_Z + 0.02), 0.07, 0.08, sides=8, r1=0.04)   # drip pan
        m.cyl("th_bulb", (x, yf + 0.26, BAL_Z + 0.1), 0.045, 0.16, sides=8, r1=0.015)  # flame bulb
    for x in (-9, 9):
        m.cyl("th_wall", (x, BAL_Y0 + 2.0, row_z(ROWS)), 0.32, BAL_Z - row_z(ROWS) - 0.8, sides=14)
        m.cyl("th_gold", (x, BAL_Y0 + 2.0, BAL_Z - 1.0), 0.42, 0.25, sides=14, r1=0.32)
    # Two private boxes on each side wall: bowed gilt fronts on carved brackets, tied-back curtains.
    for sx, y in BOXES:
        private_box(m, sx, y)
    return m.finish()


def backstage():
    m = Mesh("Backstage")
    # The stable behind the stage: plank floor, board walls, three box stalls on the east side, hay, tack,
    # the stage manager's desk and call board, and the stage door to the street.
    m.box("th_wood", (0, 25.0, -0.6), (32, 14.0, 1.2))                     # y 18 .. 32
    m.box("th_sand", (0, 25.0, 0.01), (6.0, 14.0, 0.04))                   # the lane the horses walk
    # Walls: whitewashed above a plank dado with a rail (dark boards all the way up swallowed the lamplight).
    for sx in (-1, 1):
        m.box("th_wall", (sx * 16.2, 25.0, 3.5), (0.4, 14.0, 7.0))
        m.box("th_wood", (sx * 15.97, 25.0, 0.8), (0.08, 14.0, 1.6))
        m.box("th_board", (sx * 15.94, 25.0, 1.64), (0.12, 14.0, 0.1))
    m.box("th_wall", (-9.0, 32.0, 3.5), (14.0, 0.4, 7.0))
    m.box("th_wall", (9.0, 32.0, 3.5), (14.0, 0.4, 7.0))
    m.box("th_wall", (0, 32.0, 5.6), (4.0, 0.4, 2.8))
    for sx in (-1, 1):
        m.box("th_wood", (sx * 9.0, 31.77, 0.8), (14.0, 0.08, 1.6))
        m.box("th_board", (sx * 9.0, 31.74, 1.64), (14.0, 0.12, 0.1))
    # The stage side of the stable: the back of the stage wall, whitewashed too, with the same dado.
    for sx in (-1, 1):
        m.box("th_wall", (sx * 9.75, 18.25, 3.5), (12.5, 0.1, 7.0))
        m.box("th_wood", (sx * 9.75, 18.34, 0.8), (12.5, 0.08, 1.6))
    m.box("th_ceiling", (0, 25.0, 7.2), (32.8, 14.4, 0.4))
    for y in (20.5, 25.0, 29.5):
        m.box("th_wood", (0, y, 6.85), (32, 0.25, 0.35))                   # ceiling beams
        m.cyl("th_iron", (0, y, 6.2), 0.02, 0.6, sides=6)
        m.cyl("th_iron", (0, y, 5.95), 0.28, 0.25, sides=12, r1=0.12)      # shaded work lamps
        m.cyl("th_bulb", (0, y, 5.92), 0.12, 0.05, sides=10)
    # Stage door: a frame, a red door standing open onto a dark lobby, and a lamp over it.
    m.box("th_wood", (-1.6, 31.9, 2.1), (0.2, 0.3, 4.2))
    m.box("th_wood", (1.6, 31.9, 2.1), (0.2, 0.3, 4.2))
    m.box("th_wood", (0, 31.9, 4.25), (3.4, 0.3, 0.3))
    m.box("th_red", (-1.4, 30.9, 2.0), (0.08, 2.0, 4.0))
    m.box("th_black", (0, 32.3, 2.1), (3.0, 0.2, 4.2))
    m.box("th_bulb", (0, 31.7, 4.7), (0.5, 0.15, 0.25))
    # Box stalls along the east wall: low board walls with iron bars on top, the fronts open.
    for i, y in enumerate((20.5, 24.5, 28.5)):
        for yy in (y - 2.0, y + 2.0):
            m.box("th_wood", (12.8, yy, 0.7), (6.4, 0.12, 1.4))
            for k in range(13):
                m.box("th_iron", (9.8 + k * 0.5, yy, 1.85), (0.03, 0.03, 0.9))
            m.box("th_iron", (12.8, yy, 2.32), (6.4, 0.06, 0.06))
        m.box("th_hay", (15.4, y + 1.2, 0.3), (1.0, 0.5, 0.6))
        m.box("th_hay", (12.9, y, 0.045), (6.1, 3.8, 0.09))                 # straw bedding
        m.box("th_wood", (15.6, y - 1.0, 0.9), (0.5, 0.8, 0.12))          # feed box
    # West side: tack trunks, a saddle rack, hay bales, the stage manager's desk with a lamp and the call board.
    for k, y in enumerate((20.0, 21.6)):
        m.box("th_red", (-15.2, y, 0.35), (1.0, 1.4, 0.7))
        m.box("th_gold", (-15.2, y, 0.72), (1.02, 1.42, 0.04))
    for k in range(4):
        m.box("th_hay", (-14.6 + (k % 2) * 1.15, 29.5 + (k // 2) * 0.0, 0.3 + (k // 2) * 0.6), (1.1, 0.5, 0.6))
    m.box("th_wood", (-11.5, 24.8, 0.78), (2.4, 1.0, 0.06))                # desk
    for sx in (-1.0, 1.0):
        for sy in (-0.4, 0.4):
            m.box("th_wood", (-11.5 + sx * 1.1, 24.8 + sy, 0.38), (0.08, 0.08, 0.76))
    m.cyl("th_iron", (-12.3, 24.9, 0.81), 0.1, 0.4, sides=8)
    m.cyl("th_gold", (-12.3, 24.9, 1.2), 0.18, 0.16, sides=10, r1=0.07)
    m.box("th_wood", (-15.95, 24.8, 1.9), (0.08, 2.4, 1.4))                 # call board
    for k in range(5):
        m.box("th_drop" if k % 2 else "th_seat", (-15.88, 23.9 + k * 0.45, 1.95 + (k % 2) * 0.2), (0.02, 0.32, 0.42))
    return m.finish()


def hoop():
    """Trick riding's flower hoop: a low white rail between two posts (the jump) with a garlanded ring over it.
    Built around the origin with the rail along x; placed at PT_Hoop turned so horses jump it across the stage."""
    m = Mesh("Hoop")
    for sx in (-1.75, 1.75):
        m.cyl("th_white", (sx, 0, 0), 0.07, 1.5, sides=10)
        m.cyl("th_gold", (sx, 0, 1.5), 0.09, 0.08, sides=10)
        m.box("th_white", (sx, 0, 0.04), (0.5, 0.5, 0.08))
    m.cyl("th_white", (0, 0, 0.72), 0.06, 3.4, sides=10, rot=Matrix.Translation((-1.7, 0, 0.72)) @ Matrix.Rotation(math.radians(90), 4, 'Y'))
    m.cyl("th_white", (0, 0, 0.36), 0.04, 3.4, sides=8, rot=Matrix.Translation((-1.7, 0, 0.36)) @ Matrix.Rotation(math.radians(90), 4, 'Y'))
    # the ring: a band of short segments from post top to post top, with roses along it
    n = 22
    rr, cz = 1.75, 1.5
    rnd = random.Random(77)
    for i in range(n):
        a0, a1 = math.pi * i / n, math.pi * (i + 1) / n
        p0 = Vector((rr * math.cos(a0), 0, cz + rr * math.sin(a0) * 0.75))
        p1 = Vector((rr * math.cos(a1), 0, cz + rr * math.sin(a1) * 0.75))
        m.beam("th_gold", tuple(p0), tuple(p1), 0.07)
        for k in range(2):
            q = p0.lerp(p1, 0.25 + 0.5 * k)
            col = "th_rose" if rnd.random() < 0.6 else "th_white"
            m.cyl(col, (q.x, rnd.uniform(-0.05, 0.05), q.z - 0.06), 0.07, 0.11, sides=8, r1=0.04)
            m.cyl("th_leaf", (q.x + 0.06, 0.04, q.z - 0.05), 0.05, 0.03, sides=6)
    o = m.finish()
    o.location = (0, 11.0, 0)
    o.rotation_euler = (0, 0, math.radians(90))
    return o


def points():
    pts = []
    pts.append(empty("PT_Arrive", (0, 29.0, 0.05), 180))          # inside the stage door, facing the stage
    pts.append(empty("PT_Exit", (0, 31.4, 0.05), 0))              # walk into the doorway to go back out
    pts.append(empty("PT_Manager", (-13.4, 24.8, 0.0), 0))        # behind the desk (wall side), facing the lane
    pts.append(empty("PT_Start", (0, 15.0, 0.05), 180))           # upstage centre, facing the audience
    for i, (x, y) in enumerate(((0, 7), (-6, 4), (6, 4), (-6, 11), (6, 11))):
        pts.append(empty(f"PT_Mark_{i}", (x, y, 0.05), 180))
    for i, y in enumerate((20.5, 24.5, 28.5)):
        pts.append(empty(f"PT_Stall_{i}", (12.0, y, 0.05), 90))
    pts.append(empty("PT_Spot", (0, -26.5, BAL_Z + 3.0), 0))
    pts.append(empty("PT_HouseCam", (0, -17.0, 3.2), 0))
    pts.append(empty("PT_Chandelier", (0, -14.0, 12.4), 0))
    pts.append(empty("PT_Edge", (0, -2.0, 0.0), 0))              # front of the playing area: an unseen wall stops horses here
    pts.append(empty("PT_Hoop", (0, 11.0, 0.0), 0))              # trick riding's flower hoop, jumped across the stage
    return pts


def main():
    clear()
    textures()
    backdrop_texture()
    parts = [stage(), stage_house(), curtains(), auditorium(), balcony(), backstage()]
    parts += seats_and_people()
    for p in parts:
        soften(p, 40.0)
    obs = parts + [hoop()] + points()
    bpy.ops.object.select_all(action='DESELECT')
    for o in obs:
        o.select_set(True)
    bpy.context.view_layer.objects.active = obs[0]
    bpy.ops.export_scene.fbx(filepath=os.path.join(MODELS, "TheaterHall.fbx"), use_selection=True,
                             apply_scale_options='FBX_SCALE_ALL', bake_space_transform=True,
                             object_types={'MESH', 'EMPTY'}, mesh_smooth_type='EDGE', use_mesh_modifiers=True,
                             path_mode='STRIP', embed_textures=False, add_leaf_bones=False)
    for o in parts:
        print("RESULT part", o.name, "tris", sum(len(p.vertices) - 2 for p in o.data.polygons))


main()
