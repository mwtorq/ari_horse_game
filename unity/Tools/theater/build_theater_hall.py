"""The Grand Theater's auditorium, stage and backstage stable (B730, B731).

Run from unity/ (Blender's bpy module, Python 3.11; pip install bpy==4.2.0 pillow numpy):
  python -I Tools/theater/build_theater_hall.py -- <polyhaven_dl_dir>
<polyhaven_dl_dir> holds the CC0 Poly Haven 1k textures velour_velvet, dark_wooden_planks, dirty_carpet, dense_sand,
distressed_painted_planks and roof_slates_02 as <id>_diff_1k.jpg / <id>_nor_1k.jpg (curl from api.polyhaven.com/files/<id>),
and the tonemapped JPG of the CC0 HDRI belfast_open_field as belfast_open_field.jpg (its files' "tonemapped" url).
Writes Assets/Theater/Art/Models/TheaterHall.fbx and Assets/Theater/Art/Textures/*.jpg.

The hall is one model in parts (each its own mesh, so each gets its own two lights in URP): Stage, StageHouse,
Curtains, Auditorium, Seats, Balcony, Backstage, Audience_0 to Audience_3 (seated people, a quarter of the house
each, shown by how famous the player is). Empties named PT_* mark the places the game needs (arrival, stage door,
stage manager, start mark, the five stage marks, the three stalls, the spotlight). Blender front = -y (the
audience side), which lands on Unity +Z. The stage floor is z = 0. Original procedural work; textures CC0.
Reuses the mesh tools of Tools/world/build_town_art.py (loaded without running its main).
"""
import json, math, os, random, shutil, subprocess, sys
import bpy
import bmesh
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
seat_at = _ns["seat_at"]                                           # sit points (B1444)
SEATS_ONLY = "--seats-only" in _argv
# The hall's sit points go into the world's seats.json, under the model's name (TheaterBuild reads them).
_ns["DATA"] = os.path.normpath(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "Assets", "World", "Data"))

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
    """The backcloth: open pasture under a soft gray sky with a tree line (the CC0 Poly Haven sky photo
    belfast_open_field, its horizon band), and a weathered red barn painted round the cut in the cloth from CC0
    Poly Haven boards and shingles (distressed_painted_planks, roof_slates_02), so the way through to the stable
    reads as the barn's open door. Lit as from the front, with soft shade under the eaves."""
    from PIL import Image, ImageFilter
    import numpy as np
    W, H = 2048, 1024                                   # the cloth is 24 x 12 m: 85.3 px a meter
    PX = W / 24.0
    pano = Image.open(os.path.join(PH, "belfast_open_field.jpg")).convert("RGB")
    pw, ph = pano.size
    cw, chh = int(pw * 0.29), int(pw * 0.145)            # about 105 x 52 degrees of the view
    cx0 = int(pw * 0.547) - cw // 2                      # centered on the track through the field
    top = ph // 2 - int(chh * 0.625)                     # the horizon about 4.5 m up the cloth
    img = np.asarray(pano.crop((cx0, top, cx0 + cw, top + chh)).resize((W, H), Image.LANCZOS)).astype(np.float32) / 255
    img = img ** 1.08 * np.array([1.04, 1.0, 0.92])      # a touch warmer and deeper, as scene paint under stage light

    def tex(name, w, h, tint, gray=True):
        t = Image.open(os.path.join(PH, name + "_diff_1k.jpg")).convert("RGB")
        reps = (max(1, int(np.ceil(w / t.width))), max(1, int(np.ceil(h / t.height))))
        big = Image.new("RGB", (t.width * reps[0], t.height * reps[1]))
        for i in range(reps[0]):
            for j in range(reps[1]):
                big.paste(t, (i * t.width, j * t.height))
        a = np.asarray(big.crop((0, 0, w, h))).astype(np.float32) / 255
        if gray:
            lum = a @ np.array([0.3, 0.59, 0.11])
            rust = np.clip((a[..., 0] - a[..., 2]) * 3.0, 0, 1)            # the old paint's rust spots stay darker
            a = (lum[..., None] * 1.5) * np.array(tint) * (1 - 0.35 * rust[..., None])
        else:
            a = a * np.array(tint)
        return np.clip(a, 0, 1)

    cx = W // 2
    def X(m):
        return int(round(cx + m * PX))

    def Z(m):
        return int(round(H - m * PX))
    half, eave, peak = 4.6, 6.0, 8.4                    # the barn front: 9.2 m wide, eaves 6 m, ridge 8.4 m
    # the walls: vertical boards (a board texture tile is about 2.2 m), barn red
    boards = tex("distressed_painted_planks", X(half) - X(-half), Z(0) - Z(peak), (0.62, 0.17, 0.13))
    yy, xx = np.mgrid[Z(peak):Z(0), X(-half):X(half)]
    mx = (xx - cx) / PX
    mz = (H - yy) / PX
    inside = (np.abs(mx) <= half) & (mz <= eave + (peak - eave) * (1 - np.abs(mx) / half))
    shade = 1.0 - 0.35 * np.clip((mz - (eave - 1.2)) / 1.2, 0, 1) * (np.abs(mx) < half - 0.05)     # under the eaves
    shade *= 0.82 + 0.18 * np.clip(mz / 1.2, 0, 1)                                                  # ground bounce
    shade *= 1.0 - 0.12 * (mx + half) / (2 * half)                     # the light falls from the left
    grime = np.clip(1.0 - mz / 0.9, 0, 1) * (0.6 + 0.4 * np.sin(mx * 7.3) * np.sin(mx * 2.1))     # splashed boards
    shade *= 1.0 - 0.25 * np.clip(grime, 0, 1)
    wall = boards * shade[..., None]
    # white trim: corner boards, the door frame round the opening, the hay door and its X brace
    trim = np.array([0.74, 0.71, 0.65])
    white = (np.abs(np.abs(mx) - (half - 0.15)) < 0.15) & inside
    white |= (np.abs(mx) < 2.85) & (mz < 4.45) & ~((np.abs(mx) < 2.6) & (mz < 4.2))
    hay = (np.abs(mx) < 0.85) & (np.abs(mz - 6.3) < 0.8)
    white |= hay & ~((np.abs(mx) < 0.7) & (np.abs(mz - 6.3) < 0.65))
    brace = hay & ((np.abs((mx / 0.7) - ((mz - 6.3) / 0.65)) < 0.12) | (np.abs((mx / 0.7) + ((mz - 6.3) / 0.65)) < 0.12))
    white |= brace & (np.abs(mx) < 0.7)
    wall = np.where(white[..., None], trim * shade[..., None] * (0.92 + 0.08 * boards / np.maximum(boards.max(), 1e-3)), wall)
    # depth: the gable trim's shadow along under the roof edge, the door frame's shadow on the boards beside it,
    # and the corners of the front turning away from the light
    line_w = eave + (peak - eave) * (1 - np.abs(mx) / half)
    soffit = np.clip(1.0 - (line_w - mz) / 0.55, 0, 1) * inside
    jamb = np.clip(1.0 - (np.abs(mx) - 2.85) / 0.35, 0, 1) * (np.abs(mx) >= 2.85) * (mz < 4.6)
    head = np.clip(1.0 - (mz - 4.45) / 0.3, 0, 1) * (mz >= 4.45) * (np.abs(mx) < 3.0)
    turn = np.clip((np.abs(mx) - (half - 0.9)) / 0.9, 0, 1)
    dark = 1.0 - 0.45 * soffit - 0.25 * np.maximum(jamb, head) - 0.18 * turn
    wall = wall * np.clip(dark, 0.3, 1.0)[..., None]
    opening = (np.abs(mx) < 2.6) & (mz < 4.2)
    wall = np.where(opening[..., None], np.array([0.05, 0.04, 0.035]), wall)    # cut away in the cloth anyway
    region = img[Z(peak):Z(0), X(-half):X(half)]
    region[inside] = wall[inside]
    # the roof's gable edge: a band of shingles just above the boards, overhanging the walls
    roof = tex("roof_slates_02", X(half + 0.5) - X(-half - 0.5), Z(0) - Z(peak + 0.5), (0.55, 0.53, 0.52), gray=False)
    yy, xx = np.mgrid[Z(peak + 0.5):Z(0), X(-half - 0.5):X(half + 0.5)]
    mx = (xx - cx) / PX
    mz = (H - yy) / PX
    line = eave + (peak - eave) * (1 - np.abs(mx) / half)
    band = (mz > line) & (mz < line + 0.45) & (np.abs(mx) < half + 0.45)
    reg = img[Z(peak + 0.5):Z(0), X(-half - 0.5):X(half + 0.5)]
    reg[band] = roof[band] * 0.8
    # a soft contact shadow where the barn meets the grass, either side
    for sx in (-1, 1):
        x0, x1 = sorted((X(sx * half), X(sx * (half + 1.4))))
        g = np.linspace(1, 0, x1 - x0) if sx > 0 else np.linspace(0, 1, x1 - x0)
        img[Z(0.5):Z(0), x0:x1] *= (1 - 0.35 * g)[None, :, None]
    im = Image.fromarray((np.clip(img, 0, 1) * 255).astype("uint8")).filter(ImageFilter.GaussianBlur(0.6))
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
    seat_at(x, y, z + 0.49, 0.0, 1.0, 0.48, 0.46, 0.49)                               # B1444: facing the stage (+y)
    m.box("th_seat", (x, y + 0.27, z + 0.78), (0.48, 0.09, 0.62), rot=(math.radians(-8), 0, 0))
    for sx in (-0.27, 0.27):
        m.box("th_iron", (x + sx, y + 0.04, z + 0.36), (0.05, 0.5, 0.72))
    m.box("th_gold", (x, y + 0.32, z + 1.1), (0.46, 0.02, 0.03))       # the brass rim on the back
    # Shaped like a real upholstered theater chair (plain slabs read as boxes in the front-row stills): a rolled top
    # on the back, a wood shell behind the back, and wood arm caps.
    xcyl(m, "th_seat", x - 0.24, x + 0.24, y + 0.31, z + 1.07, 0.055, sides=6)
    m.box("th_wood", (x, y + 0.335, z + 0.76), (0.5, 0.03, 0.6), rot=(math.radians(-8), 0, 0))
    for sx in (-0.27, 0.27):
        m.box("th_wood", (x + sx, y + 0.0, z + 0.74), (0.075, 0.44, 0.04))


_CROWD = None


def crowd_data():
    """The seated people made by make_crowd_busts.py from the game's Rocketbox townsfolk (made into the download
    folder on first use; it also writes the atlas texture they share)."""
    global _CROWD
    if _CROWD is None:
        path = os.path.join(PH, "crowd_busts.json")
        if not os.path.exists(path):
            subprocess.check_call([sys.executable, "-I", os.path.join(HERE, "make_crowd_busts.py"), "--", PH])
        _CROWD = json.load(open(path))
    return _CROWD


class Crowd:
    """One audience group: real seated people (heads with faces, clothes, hands in the lap) in one mesh with one
    material, th_crowd, the atlas of their head and clothes maps."""

    def __init__(self, name):
        self.name, self.bm = name, bmesh.new()
        self.uv = self.bm.loops.layers.uv.new("UVMap")

    def person(self, x, y, z, rnd, suit=False):
        """Seats someone on the seat at (x, y, z) (the floor under it), facing the stage (+y). suit: one of the
        people in dark suits (the orchestra, the private boxes)."""
        data = crowd_data()
        p = data["people"][rnd.randrange(data["suits"])] if suit else rnd.choice(data["people"])
        head, body = p["cells"]["head"], rnd.choice(p["cells"]["body"])
        s = rnd.uniform(0.94, 1.04)
        M = Matrix.Translation((x, y + 0.08, z + 0.59)) @ Matrix.Rotation(math.pi + rnd.uniform(-0.12, 0.12), 4, 'Z') \
            @ Matrix.Scale(s, 4)
        for is_head, pos, uv in p["tris"]:
            f = self.bm.faces.new([self.bm.verts.new(M @ Vector(pos[3 * k:3 * k + 3])) for k in range(3)])
            cell = head if is_head else body
            u0, v0, u1, v1 = cell                        # its square of the atlas, with an inset against mip bleed
            for k, l in enumerate(f.loops):
                u = min(max(uv[2 * k], 0.0), 1.0) * 0.98 + 0.01
                v = min(max(uv[2 * k + 1], 0.0), 1.0) * 0.98 + 0.01
                l[self.uv].uv = (u0 + u * (u1 - u0), v0 + v * (v1 - v0))

    def finish(self):
        me = bpy.data.meshes.new(self.name)
        self.bm.to_mesh(me)
        self.bm.free()
        me.materials.append(bpy.data.materials.get("th_crowd") or bpy.data.materials.new("th_crowd"))
        ob = bpy.data.objects.new(self.name, me)
        bpy.context.scene.collection.objects.link(ob)
        return ob


def bead_panel(m, x, y, z, w, h, t=0.035):
    """A rectangle of gilt beading (four thin strips) on a wall facing the house (-y), centered at (x, y, z), with
    an inset of red velvet inside it."""
    m.box("th_velvet", (x, y + 0.005, z), (w - 0.16, 0.01, h - 0.16))
    for dz in (-h / 2, h / 2):
        m.box("th_gold", (x, y - 0.01, z + dz), (w, t, t))
    for dx in (-w / 2, w / 2):
        m.box("th_gold", (x + dx, y - 0.01, z), (t, t, h + t))


def stage():
    m = Mesh("Stage")
    # The stage floor: dark planks from the apron to the back wall, sand footing for the horses on top.
    m.box("th_wood", (0, 8.0, -0.6), (32, 20.0, 1.2))                     # y -2 .. 18
    m.box("th_wood", (0, -3.0, -0.6), (23, 2.0, 1.2))                     # the apron's front, y -4 .. -2
    m.box("th_sand", (0, 7.2, 0.01), (21.6, 18.4, 0.05))                   # footing, y -2 .. 16.4
    m.box("th_gold", (0, -4.0, -0.05), (23.2, 0.12, 0.12))                # brass nosing on the apron edge
    m.box("th_wall_low", (0, -4.02, -0.75), (23.0, 0.06, 1.3))            # the apron's face down to the pit
    m.box("th_wall_low", (0, -4.08, -1.8), (34.4, 0.1, 3.6))             # closes the space under the stage from the house
    # Gilt-beaded panels on the apron face and on the house side of the pit rail (bare dark red read as a slab).
    for k in range(7):
        bead_panel(m, -9.6 + k * 3.2, -4.14, -0.72, 2.7, 0.86)
    for k in range(8):
        bead_panel(m, -11.55 + k * 3.3, -8.11, -1.2, 2.8, 0.85)
    m.box("th_board", (0, -8.0, -0.5), (26.2, 0.34, 0.06))                 # a wood cap on the pit rail
    # Footlights in a brass trough along the edge.
    m.box("th_iron", (0, -3.7, 0.06), (20.5, 0.28, 0.12))
    for k in range(29):
        m.box("th_bulb", (-10 + k * (20 / 28), -3.72, 0.14), (0.16, 0.08, 0.06))
    # Five stage marks the acts are cued on (centre, and four round it): crosses of white spike tape laid on the
    # sand round a small worn brass stud, as a real stage marks its spots (big brass discs read as paper plates).
    for x, y in ((0, 7), (-6, 4), (6, 4), (-6, 11), (6, 11)):
        m.box("th_white", (x, y, 0.039), (0.62, 0.055, 0.008))
        m.box("th_white", (x, y, 0.040), (0.055, 0.62, 0.008))
        m.cyl("th_gold", (x, y, 0.041), 0.05, 0.01, sides=12)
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
            seat_at(x + dx, -7.2, -2.04, 0.0, 1.0, 0.42, 0.42, 0.46, back=False)   # B1444: facing the conductor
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
        # An inner gilt bead round a deeper velvet field, with a gilt medallion on it (one flat red field read as a
        # painted board from the seats).
        bead_panel(m, sx * 14.2, 0.94, 5.4, 2.6, 5.7, t=0.05)
        m.cyl("th_gold", (sx * 14.2, 0.93, 5.6), 0.36, 0.05, sides=20, rot=Matrix.Rotation(math.radians(90), 4, 'X'))
        m.cyl("th_velvet_dark", (sx * 14.2, 0.89, 5.6), 0.26, 0.03, sides=20, rot=Matrix.Rotation(math.radians(90), 4, 'X'))
        ball(m, "th_gold", (sx * 14.2, 0.87, 5.6), 0.09, sides=10)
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
    crowd = [Crowd(f"Audience_{k}") for k in range(4)]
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
                crowd[k].person(x, y, z, rnd)
    # The orchestra in the pit, in black: there whenever the house is open (the first audience group).
    prnd = random.Random(733)
    for x in range(-12, 13, 3):
        for dx in (-0.7, 0.7):
            crowd[0].person(x + dx, -7.2, -2.5, prnd, suit=True)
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
                crowd[k].person(x, y, z, rnd)
    # A couple in each of two private boxes (seated on the box chairs built with the balcony).
    brnd = random.Random(735)
    for k, (sx, y) in ((1, BOXES[0]), (2, BOXES[3])):
        for dy, r in BOX_SEATS:
            crowd[k].person(sx * r, y + dy, BOX_Z, brnd, suit=True)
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


def ball(m, mat, c, r, sides=6):
    """A small round bulb or knob."""
    x, y, z = c
    m.lathe(mat, [(Vector((x, y, z - r * 0.9)), r * 0.45), (Vector((x, y, z - r * 0.1)), r), (Vector((x, y, z + r * 0.6)), r * 0.8),
                  (Vector((x, y, z + r)), 0.0)], sides=sides, tip=True)


def ring(m, mat, c, r, w, plane="xy", n=10, ry=None):
    """A loop of rope or iron: a square-section torus of n segments round c, in the plane named (ry squashes the
    second axis). Welded quads, so it costs n * 8 tris."""
    ry = r if ry is None else ry
    c = Vector(c)
    def P(u, v):
        return Vector((u, v, 0)) if plane == "xy" else Vector((u, 0, v)) if plane == "xz" else Vector((0, u, v))
    nrm = Vector((0, 0, 1)) if plane == "xy" else Vector((0, 1, 0)) if plane == "xz" else Vector((1, 0, 0))
    loops = []
    for i in range(n):
        a = 2 * math.pi * i / n
        out = P(math.cos(a), math.sin(a) * ry / r).normalized()
        o = c + P(r * math.cos(a), ry * math.sin(a))
        h = w / 2
        loops.append([m.bm.verts.new(o + out * du + nrm * dv) for du, dv in ((-h, -h), (h, -h), (h, h), (-h, h))])
    faces = []
    for i in range(n):
        A, B = loops[i], loops[(i + 1) % n]
        for k in range(4):
            faces.append(m.bm.faces.new([A[k], A[(k + 1) % 4], B[(k + 1) % 4], B[k]]))
    m._tag(faces, mat)


def trunk(m, c, s, yaw, body):
    """A touring trunk: a box of body with two wooden slats round it, brass corner caps, a brass lock on the
    front (local -y) and iron handles on the ends. c is the middle of its bottom."""
    sx, sy, sz = s
    ca, sa = math.cos(yaw), math.sin(yaw)
    def P(dx, dy, dz):
        return (c[0] + dx * ca - dy * sa, c[1] + dx * sa + dy * ca, c[2] + dz)
    rot = (0, 0, yaw)
    m.box(body, P(0, 0, sz / 2), s, rot=rot)
    for f in (-0.3, 0.3):
        m.box("th_wood", P(f * sx, 0, sz / 2), (0.07, sy + 0.022, sz + 0.022), rot=rot)
    m.box("th_iron", P(0, 0, sz * 0.78), (sx + 0.012, sy + 0.012, 0.025), rot=rot)          # the lid's seam
    for ix in (-1, 1):
        for iy in (-1, 1):
            m.box("th_gold", P(ix * (sx / 2 - 0.035), iy * (sy / 2 - 0.035), sz - 0.035), (0.094, 0.094, 0.094), rot=rot)
        m.box("th_iron", P(ix * (sx / 2 + 0.02), 0, sz * 0.6), (0.03, 0.22, 0.04), rot=rot)
    m.box("th_gold", P(0, -sy / 2 - 0.012, sz * 0.72), (0.1, 0.03, 0.12), rot=rot)


def tube_x(m, mat, stations, sides=8):
    """A closed tube along x through elliptical sections [(x, y, z, half width in y, half height in z)]."""
    loops = []
    for (x, y, z, hw, hh) in stations:
        loops.append([m.bm.verts.new((x, y + hw * math.cos(2 * math.pi * i / sides), z + hh * math.sin(2 * math.pi * i / sides)))
                      for i in range(sides)])
    faces = [m.bm.faces.new(loops[0]), m.bm.faces.new(loops[-1][::-1])]
    for A, B in zip(loops, loops[1:]):
        for i in range(sides):
            j = (i + 1) % sides
            faces.append(m.bm.faces.new([A[i], A[j], B[j], B[i]]))
    m._tag(faces, mat)


def saddle(m, y, z0):
    """An English show saddle on a wall rack off the west wall: a lofted seat that rises to the cantle (at the
    wall) and dips before the pommel, rounded flaps over a numnah down both sides, stirrups run up on their leathers."""
    xw = -15.82
    #            u     z above z0  half width  half height
    prof = [(0.0, 0.17, 0.10, 0.03), (0.05, 0.15, 0.16, 0.05), (0.14, 0.06, 0.19, 0.06), (0.26, 0.0, 0.2, 0.06),
            (0.38, 0.02, 0.17, 0.06), (0.48, 0.08, 0.12, 0.06), (0.56, 0.13, 0.08, 0.05), (0.6, 0.12, 0.05, 0.03)]
    tube_x(m, "th_leather", [(xw + u, y, z0 + dz, hw, hh) for u, dz, hw, hh in prof], sides=10)
    xm = xw + 0.32
    for sg in (-1, 1):
        oval(m, "th_white", (xm + 0.03, y + sg * 0.2 - 0.012, z0 - 0.17), 'y', 0.36, 0.23, 0.024, sides=8)   # numnah
        oval(m, "th_leather", (xm + 0.04, y + sg * 0.225 - 0.012, z0 - 0.16), 'y', 0.25, 0.25, 0.024, sides=8)  # flap
        m.box("th_leather", (xm + 0.13, y + sg * 0.235, z0 - 0.12), (0.07, 0.02, 0.3), rot=(0, 0.25, 0))    # knee roll
        m.box("th_leather", (xm - 0.04, y + sg * 0.25, z0 - 0.22), (0.035, 0.012, 0.5))                     # leather
        sy, sz = y + sg * 0.26, z0 - 0.48
        m.box("th_iron", (xm - 0.04, sy, sz), (0.12, 0.02, 0.02))                            # stirrup tread
        for dx in (-0.06, 0.06):
            m.box("th_iron", (xm - 0.04 + dx, sy, sz + 0.07), (0.018, 0.018, 0.15))
        m.box("th_iron", (xm - 0.04, sy, sz + 0.14), (0.08, 0.02, 0.02))
    # the rack: a bar out of the wall with a brace under it
    m.box("th_wood", (-15.55, y, z0 - 0.09), (0.7, 0.08, 0.08))
    m.beam("th_wood", (-15.9, y, z0 - 0.6), (-15.35, y, z0 - 0.12), 0.06)
    m.box("th_wood", (-15.9, y, z0 - 0.35), (0.06, 0.12, 0.6))


def bridle(m, y, zh):
    """A bridle hung on a hook in the west wall: crown, cheek pieces, browband, noseband, bit and reins."""
    x = -15.8
    w = 0.022
    m.beam("th_iron", (-15.95, y, zh), (x + 0.04, y, zh + 0.03), 0.025)                       # hook
    m.beam("th_leather", (x, y - 0.07, zh - 0.04), (x, y + 0.07, zh - 0.04), w)
    for sg in (-1, 1):
        m.beam("th_leather", (x, y + sg * 0.07, zh - 0.04), (x + 0.01, y + sg * 0.075, zh - 0.55), w)
    m.beam("th_white", (x + 0.02, y - 0.08, zh - 0.12), (x + 0.02, y + 0.08, zh - 0.12), 0.026)  # browband
    m.beam("th_leather", (x + 0.02, y - 0.08, zh - 0.46), (x + 0.02, y + 0.08, zh - 0.46), 0.03)  # noseband
    m.beam("th_iron", (x + 0.02, y - 0.1, zh - 0.56), (x + 0.02, y + 0.1, zh - 0.56), 0.012)     # bit
    for sg in (-1, 1):
        ring(m, "th_iron", (x + 0.02, y + sg * 0.1, zh - 0.56), 0.035, 0.01, plane="yz", n=6)
        m.beam("th_leather", (x + 0.03, y + sg * 0.1, zh - 0.58), (x + 0.04, y + sg * 0.02, zh - 1.02), w)
    m.beam("th_leather", (x + 0.04, y - 0.02, zh - 1.02), (x + 0.04, y + 0.02, zh - 1.02), w)


def bucket(m, c):
    """A wooden water bucket with two iron hoops, a rope handle and water to the brim."""
    x, y, z = c
    m.cyl("th_wood", (x, y, z), 0.15, 0.34, sides=10, r1=0.18)
    for zz, rr in ((z + 0.06, 0.157), (z + 0.26, 0.174)):
        m.cyl("th_iron", (x, y, zz), rr + 0.006, 0.035, sides=10, cap=False)
    m.cyl("th_mirror", (x, y, z + 0.34), 0.165, 0.006, sides=10)
    for i in range(4):
        a0, a1 = math.pi * i / 4, math.pi * (i + 1) / 4
        m.beam("th_iron", (x + 0.18 * math.cos(a0), y, z + 0.33 + 0.18 * math.sin(a0)),
               (x + 0.18 * math.cos(a1), y, z + 0.33 + 0.18 * math.sin(a1)), 0.012)


def gown(m, x, y, mat, hem, rnd, coat=False):
    """A costume on a hanger, flat across x (the rail runs along x), with soft folds (jitter)."""
    if coat:
        rings = [(hem, 0.24), (1.1, 0.21), (1.35, 0.21), (1.52, 0.22), (1.6, 0.09), (1.63, 0.0)]
    else:
        rings = [(hem, 0.34 + rnd.uniform(-0.03, 0.04)), (hem + 0.35, 0.27), (1.12, 0.14), (1.34, 0.18), (1.52, 0.2), (1.6, 0.08), (1.63, 0.0)]
    for v in m.lathe(mat, [(Vector((x, y, z)), r) for z, r in rings], sides=8, jitter=0.1, tip=True):
        v.co.x = x + (v.co.x - x) * 0.42
    m.beam("th_iron", (x, y, 1.62), (x, y, 1.76), 0.012)
    m.beam("th_wood", (x, y - 0.2, 1.55), (x, y + 0.2, 1.55), 0.025)


def poster(m, x, yw, sg, z, paper, band, art, rnd, xwall=False):
    """An old show bill in a gilt frame on a wall whose face is at yw, facing sg (+1 = +y): cream paper, a colored
    title band with a gilt rule, a horse and rider (or a ring of stars), and lines of type."""
    def Y(d):
        return yw + sg * d
    if xwall:                                    # on a wall facing x: build as if on a y wall, then swap x and y
        n0 = len(m.bm.verts)
        poster(m, x, yw, sg, z, paper, band, art, rnd)
        m.bm.verts.ensure_lookup_table()
        for v in m.bm.verts[n0:]:
            v.co.x, v.co.y = v.co.y, v.co.x
        return
    W, H = 0.84, 1.18
    m.box("th_gold", (x, Y(0.02), z), (W, 0.04, H))
    m.box("th_black", (x, Y(0.035), z), (W - 0.1, 0.02, H - 0.1))
    m.box(paper, (x, Y(0.042), z), (W - 0.14, 0.02, H - 0.14))
    m.box(band, (x, Y(0.05), z + H / 2 - 0.2), (W - 0.18, 0.012, 0.2))
    m.box("th_gold", (x, Y(0.055), z + H / 2 - 0.32), (W - 0.24, 0.008, 0.02))
    for k, L in enumerate((0.5, 0.36, 0.44)):                                               # lines of type
        m.box("th_iron", (x, Y(0.05), z - H / 2 + 0.16 + k * 0.07), (L, 0.01, 0.03))
    cz = z + 0.02
    if art == "horse":                                                                       # a rearing horse, a rider up
        S = 0.9
        ink = "th_velvet_dark"
        def B(dx, dz, w, h, a):
            m.box(ink, (x + dx * S, Y(0.05), cz + dz * S), (w * S, 0.012, h * S), rot=(0, math.radians(a) * sg, 0))
        B(0.0, 0.0, 0.3, 0.12, 35)          # barrel
        B(0.12, 0.13, 0.08, 0.2, 20)        # neck
        B(0.17, 0.22, 0.12, 0.06, 55)       # head
        B(-0.1, -0.15, 0.04, 0.2, -10)      # hind legs
        B(-0.05, -0.17, 0.04, 0.2, 10)
        B(0.16, 0.0, 0.04, 0.14, -60)       # forelegs up
        B(0.13, -0.05, 0.04, 0.12, -30)
        B(-0.16, -0.06, 0.04, 0.18, 30)     # tail
        B(0.0, 0.16, 0.06, 0.14, -10)       # rider
        B(0.02, 0.26, 0.05, 0.05, 0)
    else:
        m.cyl(band, (0, 0, 0), 0.17, 0.012, sides=16, rot=Matrix.Translation((x, Y(0.044), cz)) @ Matrix.Rotation(math.radians(-90 * sg), 4, 'X'))
        for i in range(4):
            a = 2 * math.pi * i / 4 + math.pi / 4
            m.box("th_gold", (x + 0.23 * math.cos(a), Y(0.05), cz + 0.23 * math.sin(a)), (0.04, 0.01, 0.04), rot=(0, a, 0))


def dressing(m):
    """The lived-in stable: dressing table with a bulb mirror, costume rack, saddle racks and bridles, hay racks
    and buckets in the stalls, touring trunks, the fly-rail with its ropes and sandbags, and old show bills."""
    rnd = random.Random(733)
    # Dressing corner on the back wall, west of the stage door (clear of the door-to-desk walk).
    tx, ty = -8.0, 31.35
    m.box("th_wood", (tx, ty, 0.78), (1.7, 0.6, 0.05))
    m.box("th_board", (tx, ty + 0.02, 0.665), (1.6, 0.5, 0.18))
    for dx in (-0.4, 0.4):
        m.box("th_wood", (tx + dx, ty - 0.235, 0.665), (0.6, 0.04, 0.13))                       # drawer fronts
        ball(m, "th_gold", (tx + dx, ty - 0.265, 0.665), 0.022, sides=6)
    for sx in (-0.78, 0.78):
        for sy in (-0.24, 0.24):
            m.cyl("th_wood", (tx + sx, ty + sy, 0.0), 0.028, 0.755, sides=6, r1=0.04)
    my = ty + 0.18
    m.box("th_wood", (tx, my, 1.32), (1.2, 0.05, 1.0))                                           # mirror frame
    m.box("th_mirror", (tx, my - 0.03, 1.32), (1.02, 0.012, 0.82))
    for i in range(5):
        ball(m, "th_bulb", (tx - 0.48 + i * 0.24, my - 0.06, 1.76), 0.045)
    for sx in (-0.555, 0.555):
        for k in range(3):
            ball(m, "th_bulb", (tx + sx, my - 0.06, 0.98 + k * 0.24), 0.045)
    m.cyl("th_white", (tx - 0.55, ty - 0.12, 0.805), 0.07, 0.07, sides=10)                     # powder tin
    m.cyl("th_rose", (tx - 0.55, ty - 0.12, 0.875), 0.072, 0.012, sides=10)
    for k, (dx, h) in enumerate(((0.35, 0.14), (0.45, 0.1), (0.52, 0.17))):                  # scent bottles
        m.cyl("th_mirror", (tx + dx, ty - 0.05, 0.805), 0.03, h, sides=8)
        ball(m, "th_gold", (tx + dx, ty - 0.05, 0.805 + h + 0.015), 0.018, sides=6)
    m.box("th_board", (tx - 0.1, ty - 0.12, 0.82), (0.24, 0.07, 0.03), rot=(0, 0, 0.3))      # hairbrush
    m.lathe("th_velvet_dark", [(Vector((tx + 0.05, ty - 0.02, 0.806)), 0.2), (Vector((tx + 0.05, ty - 0.02, 0.82)), 0.2),
                               (Vector((tx + 0.05, ty - 0.02, 0.825)), 0.11), (Vector((tx + 0.05, ty - 0.02, 0.97)), 0.1),
                               (Vector((tx + 0.05, ty - 0.02, 0.975)), 0.0)], sides=8, tip=True)   # top hat
    m.cyl("th_red", (tx + 0.05, ty - 0.02, 0.83), 0.112, 0.03, sides=10, cap=False)
    # the stool
    sx_, sy_ = tx + 0.1, ty - 0.62
    seat_at(sx_, sy_, 0.495, 0.0, 1.0, 0.4, 0.4, 0.495, back=False)                         # B1444: at the mirror
    m.cyl("th_velvet", (sx_, sy_, 0.46), 0.2, 0.07, sides=12)
    m.cyl("th_wood", (sx_, sy_, 0.43), 0.19, 0.035, sides=12, cap=False)
    for i in range(3):
        a = 2 * math.pi * i / 3 + 0.4
        m.beam("th_wood", (sx_ + 0.13 * math.cos(a), sy_ + 0.13 * math.sin(a), 0.44), (sx_ + 0.2 * math.cos(a), sy_ + 0.2 * math.sin(a), 0.0), 0.035)
    # Rolling costume rack against the back wall, between the hay and the dressing table.
    rx0, rx1, ry = -12.75, -10.35, 31.05
    for x in (rx0, rx1):
        m.cyl("th_iron", (x, ry, 0.1), 0.022, 1.7, sides=8)
        m.box("th_iron", (x, ry, 0.1), (0.05, 0.7, 0.04))
        for dy in (-0.33, 0.33):
            m.cyl("th_iron", (x, ry + dy, 0.0), 0.04, 0.08, sides=8)
    xcyl(m, "th_iron", rx0 - 0.04, rx1 + 0.04, ry, 1.79, 0.02, sides=8)
    m.box("th_iron", ((rx0 + rx1) / 2, ry, 0.12), (rx1 - rx0, 0.03, 0.03))
    for k, (mat, hem, coat) in enumerate((("th_velvet", 0.42, False), ("th_drop", 0.95, True), ("th_gold", 0.48, False),
                                          ("th_velvet_dark", 0.9, True), ("th_drop", 0.4, False), ("th_white", 0.55, False))):
        gown(m, rx0 + 0.3 + k * 0.36, ry + rnd.uniform(-0.03, 0.03), mat, hem, rnd, coat)
        if coat:
            m.box("th_gold", (rx0 + 0.3 + k * 0.36, ry, 1.3), (0.15, 0.4, 0.03))      # gilt frogging
    # Saddle racks and bridles on the west wall, beyond the call board.
    for y in (26.8, 27.75):
        saddle(m, y, 1.42)
    for y in (28.5, 28.95):
        bridle(m, y, 2.15)
    # Touring trunks: the two by the west wall and a stack by the stage wall, all with brass corners.
    trunk(m, (-15.2, 20.0, 0.0), (1.0, 1.3, 0.66), math.radians(90), "th_red")
    trunk(m, (-15.2, 21.55, 0.0), (1.0, 1.3, 0.66), math.radians(88), "th_red")
    trunk(m, (-12.3, 18.85, 0.0), (1.4, 0.75, 0.6), 0.0, "th_board")
    trunk(m, (-12.25, 18.88, 0.6), (1.1, 0.62, 0.48), math.radians(-5), "th_drop")
    trunk(m, (-12.3, 18.86, 1.08), (0.7, 0.46, 0.36), math.radians(4), "th_leather")
    # Hay racks over the mangers and a bucket in each stall; two spare buckets by the back wall.
    for y in (20.5, 24.5, 28.5):
        yc = y + 0.35
        ycyl(m, "th_iron", (15.45, yc, 2.35), 0.018, 1.0)
        ycyl(m, "th_iron", (15.9, yc, 1.78), 0.018, 1.0)
        for k in range(5):
            yy = yc - 0.46 + k * 0.23
            m.beam("th_iron", (15.9, yy, 1.78), (15.45, yy, 2.35), 0.016)
        m.box("th_hay", (15.78, yc, 2.1), (0.24, 0.92, 0.42), rot=(0, math.radians(-30), 0))
        for k in range(3):
            yy = yc - 0.3 + k * 0.3
            m.box("th_hay", (15.5, yy, 2.4), (0.12, 0.05, 0.1), rot=(rnd.uniform(-0.6, 0.6), rnd.uniform(-0.6, 0.6), 0))
        bucket(m, (14.7, y - 1.3, 0.12))                                          # stood on the bed
    bucket(m, (9.0, 31.45, 0.0))
    # The fly-rail on the stage wall east of the opening: a pin rail, ropes up to the grid, sandbags, coils.
    py = 18.62
    m.box("th_wood", (6.9, py, 1.05), (4.4, 0.16, 0.14))
    for x in (4.95, 6.9, 8.85):
        m.box("th_wood", (x, 18.5, 1.05), (0.12, 0.24, 0.3))
    m.box("th_wood", (6.9, py, 6.55), (4.4, 0.16, 0.14))                                           # the head block beam
    for k in range(12):
        x = 4.95 + k * 0.355
        m.box("th_wood", (x, py, 1.08), (0.04, 0.04, 0.36))
        top = (x + rnd.uniform(-0.05, 0.05), py - 0.04, 6.5)
        m.beam("th_rope", (x + 0.02, py - 0.02, 1.2), top, 0.02)
        m.box("th_iron", (top[0], top[1] - 0.02, 6.42), (0.06, 0.1, 0.16))                 # pulley block
        if k % 4 == 1:                                                                         # a sandbag on the line
            bz = 2.4 + (k * 0.71 % 1.8)
            bx = x + 0.02 + (top[0] - x - 0.02) * (bz - 1.2) / 5.3
            m.lathe("th_canvas", [(Vector((bx, py - 0.16, bz - 0.28)), 0.08), (Vector((bx, py - 0.16, bz - 0.18)), 0.17),
                                  (Vector((bx, py - 0.16, bz - 0.04)), 0.13), (Vector((bx, py - 0.16, bz + 0.02)), 0.04),
                                  (Vector((bx, py - 0.16, bz + 0.08)), 0.03), (Vector((bx, py - 0.16, bz + 0.1)), 0.0)], sides=8, jitter=0.08, tip=True)
            m.beam("th_rope", (bx, py - 0.16, bz + 0.08), (bx, py - 0.03, bz + 0.2), 0.015)
        if k % 4 == 3:                                                                         # the tail coiled on its pin
            for j in range(2):
                ring(m, "th_rope", (x + 0.012 * j, py - 0.1 - 0.025 * j, 0.8), 0.12 - 0.012 * j, 0.026, plane="xz", n=8, ry=0.27)
    for (cx, cy) in ((6.15, 18.95),):
        for j in range(4):
            ring(m, "th_rope", (cx + 0.012 * (j % 2), cy, 0.022 + j * 0.04), 0.26 - 0.035 * j, 0.044, plane="xy", n=10)
    # Old show bills: on the stage wall west of the opening and on the back wall east of the door.
    poster(m, -6.0, 18.30, 1, 2.55, "th_paper", "th_red", "horse", rnd)
    poster(m, -8.2, 18.30, 1, 2.45, "th_white", "th_drop", "ring", rnd)
    poster(m, 4.4, 31.8, -1, 2.5, "th_paper", "th_drop", "horse", rnd)
    poster(m, 6.4, 31.8, -1, 2.6, "th_paper", "th_red", "ring", rnd)
    poster(m, 20.8, -16.0, 1, 2.5, "th_white", "th_red", "horse", rnd, xwall=True)
    poster(m, 28.6, -16.0, 1, 2.9, "th_paper", "th_drop", "ring", rnd, xwall=True)


def xcyl_y(m, mat, x, y0, y1, z, r, sides=10):
    """A cylinder lying along y (a rolled drop)."""
    m.cyl(mat, (x, y0, z), r, y1 - y0, sides=sides, rot=Matrix.Rotation(math.radians(-90), 4, 'X'))


def stall_dressing(m, i, y):
    """A box stall as a real stable keeps one: straw banked up the walls and loose on the bed (a flat slab of hay
    read as a yellow floor), corner posts at the front and a hinged half-barred gate standing open on its post
    along the aisle, with a brass name plate."""
    rnd = random.Random(1210 + i)
    # The bed: a rumpled sheet of straw, banked up the back wall and the partitions (a flat slab of hay read as a
    # yellow floor, and box-shaped heaps as blocks).
    x0, x1, y0, y1, nx, ny = 9.75, 15.9, y - 1.93, y + 1.93, 18, 12
    bump = [[rnd.uniform(-0.035, 0.035) for _ in range(ny + 1)] for _ in range(nx + 1)]

    def h(ix, iy):
        x, yy = x0 + (x1 - x0) * ix / nx, y0 + (y1 - y0) * iy / ny
        back = max(0.0, 1.0 - (x1 - x) / 0.9)
        side = max(0.0, 1.0 - min(yy - y0, y1 - yy) / 0.55)
        lip = 0.0 if ix else -0.09                                           # thins out at the open front
        return (x, yy, 0.12 + 0.42 * back * back + 0.22 * side * side + bump[ix][iy] + lip)
    # One closed solid (a rumpled top over a flat bottom, walled round), with shared corners: loose quads, or an
    # open sheet, get their facings turned at random by the normal recount in finish().
    T = [[m.bm.verts.new(h(ix, iy)) for iy in range(ny + 1)] for ix in range(nx + 1)]
    B = [[m.bm.verts.new((T[ix][iy].co.x, T[ix][iy].co.y, 0.0)) for iy in range(ny + 1)] for ix in range(nx + 1)]
    faces = []
    for ix in range(nx):
        for iy in range(ny):
            faces.append(m.bm.faces.new([T[ix][iy], T[ix + 1][iy], T[ix + 1][iy + 1], T[ix][iy + 1]]))
            faces.append(m.bm.faces.new([B[ix][iy], B[ix][iy + 1], B[ix + 1][iy + 1], B[ix + 1][iy]]))
    ring_ = [(ix, 0) for ix in range(nx)] + [(nx, iy) for iy in range(ny)] + [(ix, ny) for ix in range(nx, 0, -1)] + [(0, iy) for iy in range(ny, 0, -1)]
    for k, (ix, iy) in enumerate(ring_):
        jx, jy = ring_[(k + 1) % len(ring_)]
        faces.append(m.bm.faces.new([T[ix][iy], B[ix][iy], B[jx][jy], T[jx][jy]]))
    m._tag(faces, "th_hay")
    # Loose stalks on top.
    for k in range(90):
        xx, yy = rnd.uniform(9.9, 15.0), rnd.uniform(y - 1.5, y + 1.5)
        m.box("th_hay", (xx, yy, 0.16 + rnd.uniform(0, 0.03)), (rnd.uniform(0.2, 0.42), 0.018, 0.012),
              rot=(0, rnd.uniform(-0.2, 0.2), rnd.uniform(0, math.pi)))
    # Front posts on both partitions, and the gate: boards below, bars above, hung on the post by two iron
    # hinges and swung open flat along the line of the partition so the way in stays clear.
    for yy in (y - 2.0, y + 2.0):
        m.box("th_wood", (9.6, yy, 1.25), (0.18, 0.18, 2.5))
        m.box("th_iron", (9.6, yy, 2.52), (0.22, 0.22, 0.04))
    gy = y + 2.0 + 0.13
    x0, x1 = 7.85, 9.48
    xm = (x0 + x1) / 2
    m.box("th_wood", (xm, gy, 0.72), (x1 - x0, 0.07, 1.16))
    for zz in (0.16, 1.3, 2.28):
        m.box("th_wood", (xm, gy, zz), (x1 - x0, 0.09, 0.1))
    for x in (x0 + 0.04, x1 - 0.04):
        m.box("th_wood", (x, gy, 1.2), (0.09, 0.09, 2.2))
    for k in range(7):
        m.box("th_iron", (x0 + 0.24 + k * 0.2, gy, 1.8), (0.025, 0.025, 0.95))
    m.beam("th_wood", (x0 + 0.1, gy, 0.22), (x1 - 0.1, gy, 1.24), 0.05)          # the brace
    for zz in (0.45, 1.95):
        m.box("th_iron", (x1 - 0.12, gy, zz), (0.3, 0.1, 0.05))                  # strap hinges
    m.box("th_iron", (x0 + 0.08, gy - 0.07, 1.15), (0.05, 0.08, 0.14))           # latch
    m.box("th_gold", (9.6 - 0.1, y - 2.0, 1.6), (0.02, 0.14, 0.08))              # name plate on the far post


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
    # The upper walls (bare whitewash read as an empty warehouse): timber framing above the posters, wall lanterns,
    # and old drops rolled and stored high on brackets, as a working theater stable keeps them.
    for sx in (-1, 1):
        xi = sx * 15.95
        m.box("th_wood", (xi, 25.0, 3.9), (0.14, 13.6, 0.16))               # a mid rail
        m.box("th_wood", (xi, 25.0, 6.55), (0.18, 13.6, 0.22))              # the wall plate under the beams
        for y in (18.9, 22.25, 25.6, 28.95, 31.4):
            m.box("th_wood", (xi, y, 5.22), (0.16, 0.2, 2.5))               # posts from the rail to the plate
        for y in (20.6, 27.3):
            m.box("th_wood", (sx * 15.88, y, 5.2), (0.06, 0.12, 2.3), rot=(math.radians(sx * 0 + 38), 0, 0))   # braces
        for y in (23.9, 30.2):                                             # wall lanterns between the posts
            m.box("th_iron", (sx * 15.82, y, 4.45), (0.2, 0.05, 0.05))
            m.cyl("th_iron", (sx * 15.68, y, 4.2), 0.09, 0.03, sides=8)
            m.cyl("th_bulb", (sx * 15.68, y, 4.23), 0.06, 0.16, sides=8)
            m.cyl("th_iron", (sx * 15.68, y, 4.39), 0.1, 0.08, sides=8, r1=0.03)
    for sx in (-1, 1):
        m.box("th_wood", (sx * 9.0, 31.78, 3.9), (13.6, 0.14, 0.16))
        m.box("th_wood", (sx * 9.0, 31.75, 6.55), (13.6, 0.18, 0.22))
        for x in (3.2, 6.6, 10.0, 13.4):
            m.box("th_wood", (sx * x, 31.75, 5.22), (0.2, 0.16, 2.5))
    # Rolled drops on iron brackets high on the west wall and over the stage door.
    for (x0, x1, y, z) in ((-15.55, -15.55, 24.0, 5.75), (-15.55, -15.55, 26.6, 5.2)):
        for yy in (y - 3.0, y + 3.0):
            m.box("th_iron", (-15.8, yy, z - 0.2), (0.45, 0.05, 0.05))
        xcyl_y(m, "th_canvas", -15.5, y - 3.4, y + 3.4, z, 0.16)
    for x in (-3.2, 3.2):
        m.box("th_iron", (x, 31.55, 5.85), (0.05, 0.45, 0.05))
    m.cyl("th_canvas", (-3.6, 31.45, 6.05), 0.15, 7.2, sides=10, rot=Matrix.Rotation(math.radians(90), 4, 'Y'))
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
        m.box("th_hay", (14.4, y + 1.1, 0.36), (1.0, 0.5, 0.6), rot=(0, 0, 0.35))   # a bale on the bed
        m.box("th_wood", (15.6, y - 1.0, 0.9), (0.5, 0.8, 0.12))          # feed box
        stall_dressing(m, i, y)
    # West side: hay bales, the stage manager's desk with a lamp and the call board (trunks and tack in dressing()).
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
    dressing(m)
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
    if not SEATS_ONLY:
        textures()
        backdrop_texture()
    parts = [stage(), stage_house(), curtains(), auditorium(), balcony(), backstage()]
    parts += seats_and_people()
    _ns["SEATS"]["TheaterHall"] = list(_ns["_SEAT_LOG"])
    _ns["_SEAT_LOG"].clear()
    if SEATS_ONLY:
        print("RESULT seats TheaterHall", len(_ns["SEATS"]["TheaterHall"]))
        return
    for p in parts:
        # People shade smooth all over: their decimated faces and hands would show every facet at 40 degrees.
        soften(p, 180.0 if p.name.startswith("Audience_") else 40.0)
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
