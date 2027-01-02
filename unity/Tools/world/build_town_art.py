"""World map pass 2 art: the walled town, farm buildings, show-ground pieces and signs.

Run (pip bpy works):  python3 -I build_town_art.py -- <polyhaven_dl_dir> <world_data_dir> <world_art_dir> [<goods_dl_dir>] [--shops-only]
  <goods_dl_dir> holds the CC0 Poly Haven shop goods (glTF 1k, one folder per id; fetch with fetch_goods.py). With it
  every shop is dressed with what it sells (shop_goods.py, B511); without it the shops get the old simple stock.
  --shops-only rebuilds just the Shop_*.fbx models, colliders.json and the goods atlas (no Poly Haven textures needed).
  <polyhaven_dl_dir> holds the CC0 Poly Haven downloads (textures as <id>_diff_1k.jpg / <id>_nor_gl_1k.jpg and the
  glTF models modular_fort_01, horse_statue_01, street_lamp_01 in folders of their own name).
  <world_data_dir>/props.json (from make_world.py) supplies the sign texts.
Writes <world_art_dir>/Models/Town/*.fbx and <world_art_dir>/Textures/Town/*.

Models face -Y (Blender front), which lands on Unity +Z with default FBX axes (same as build_world_art.py).
Material names are the contract with Assets/World/Editor/WorldTown.cs. Everything except the Poly Haven models
and textures is original procedural work.
"""
import bpy, bmesh, json, math, os, shutil, sys
from mathutils import Vector, Matrix, Euler
from PIL import Image, ImageDraw, ImageFont, ImageFilter, ImageEnhance

argv = sys.argv[sys.argv.index("--") + 1:]
SHOPS_ONLY = "--shops-only" in argv
SIGNS_ONLY = "--signs-only" in argv          # only the sign sheet: after any change to "signs" in props.json (B1748)
CAVES_ONLY = "--caves-only" in argv          # only the explorable caves (B524)
MER_ONLY = "--mer-only" in argv              # only the mer-city models and their room boxes (B528)
COUNTRY_ONLY = "--country-only" in argv  # only the country models of the bigger world (B688)
LANDMARKS_ONLY = "--landmarks-only" in argv  # only the city landmarks and the sign sheet (B674)
RIDGE_ONLY = "--ridge-only" in argv
RUINS_ONLY = "--ruins-only" in argv          # only the Castle Ruins' walls and tower (ruins_art.py, B1551)
LODGING_ONLY = "--lodging-only" in argv      # only the stall at the places you can stay (B1412)
BLOCKS_ONLY = "--blocks-only" in argv        # only the city's ground blocks: streets, curbs, sidewalks (B2172)
CITY_ONLY = BLOCKS_ONLY or "--city-only" in argv            # only the generic city buildings and the city block (shopfronts, sidewalks)
TOWER_ONLY = "--clock-only" in argv          # only the clock tower with its stairs (B1912)
BENCH_ONLY = "--bench-only" in argv          # only the park bench (B2225)
LOOKOUT_ONLY = "--lookout-only" in argv      # only the lookout tower with its stairs (B1689)
SEABED_ONLY = "--seabed-only" in argv        # only the old sea bed's models (B1113-B1119)          # only the chapel, winery, vines and stones on the east ridge (ridge_art.py, B1020)
QUARRY_ONLY = "--quarry-only" in argv        # only the Old Quarry's benches (quarry_bench.py)
argv = [a for a in argv if not a.startswith("--")]
PH, DATA, ART = argv[0], argv[1], argv[2]
GOODS_SRC = argv[3] if len(argv) > 3 else None
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))    # shop_goods.py sits next to this script
import solid_furniture  # noqa: E402
import room_finish  # noqa: E402
from leaves_up import SHEETS as LEAF_SHEETS, leaves_up  # noqa: E402
MODELS = os.path.join(ART, "Models", "Town")
TEX = os.path.join(ART, "Textures", "Town")
os.makedirs(MODELS, exist_ok=True)
os.makedirs(TEX, exist_ok=True)
FONT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "Assets", "Fonts", "Resources", "GameFont", "Signika-Bold.ttf")   # the game font, Signika (SIL OFL, B700)
SIGN_FONT = FONT                   # road, street and place signs use the game font (B700); shop boards: sign_styles.py (B1190)

# meters per texture repeat for planar UVs
UVS = {"t_moss": 0.6, "t_sack": 0.8, "t_hoop": 0.5, "quarry_loose": 0.6, "t_quarryface": 10.0, "t_quarryface_old": 10.0, "t_quarryface_new": 10.0, "t_quarryface_gray": 10.0, "t_quarrytop": 16.0, "t_sawn": 2.0, "t_sawn_old": 2.0, "t_whitebrick": 2.4, "t_redpaintbrick": 2.4, "t_redboard": 1.2, "t_redboard_pale": 1.2, "t_lake_ice": 200.0, "t_galv_old": 3.0, "t_ballast": 2.0, "g_clay": 0.6, "t_salt": 1.5, "Garden_Lawn_turf": 4.0, "t_smokepuff": 1.0, "g_embers": 0.35, "t_menhir": 2.2, "t_stained": 1.0, "cave_floor": 3.0, "cave_wall": 3.0, "t_plaster": 3.0, "t_plaster_ochre": 3.0, "t_plaster_rose": 3.0, "t_earth": 3.0, "t_adobe_rose": 3.0, "t_timber": 1.2, "t_roof_clay": 2.2,
       "t_roof_slate": 2.2, "t_stone": 3.0, "t_cobble": 3.0, "t_wood": 2.0, "t_floorboards": 0.95, "t_wood_floor": 1.1, "t_wood_old_floor": 1.1, "t_rug_rust": 0.6, "t_rug_blue": 0.6, "t_wood_old": 2.0, "t_wood_gray": 2.0, "t_white": 2.0, "t_snow": 3.0,
       "t_corr": 2.5, "t_corr_old": 2.5, "t_siding": 1.2, "t_siding_sage": 1.2, "t_siding_blue": 1.2, "t_siding_cream": 1.2,
       "t_beam_dark": 9.0, "t_lawn": 3.0, "t_lawn_dark": 3.0, "t_vinealley": 1.0, "t_savanna": 4.0, "t_wall_sage": 3.0, "t_wall_butter": 3.0, "t_wall_blue": 3.0, "t_wall_rose": 3.0, "t_wall_gray": 3.0, "t_floor_check": 1.2, "t_ceiling": 3.0, "t_floor_wear": 2.0,
       "t_siding_red": 1.2, "t_siding_yellow": 1.2, "t_siding_gray": 1.2, "t_roof_red": 2.2, "t_brick": 2.4, "t_roof_brown": 2.2, "t_roof_green": 2.2, "t_trim": 2.0, "t_sand": 4.0, "c_fac_brick": 13.6, "c_fac_concrete": 13.6,
       "c_fac_tile": 13.6, "c_fac_glass": 13.6, "c_shopinside": 5.12, "c_asphalt": 6.0, "c_patch": 6.0, "c_pave": 4.0, "c_court": 6.0, "c_concrete": 4.0, "c_stone": 4.0, "c_setts": 3.0, "c_line": 1.0, "c_roof": 4.0,
       "t_beachrock": 1.6, "t_stallboard": 1.0, "t_stallboard_new": 1.0, "t_stallframe": 2.0, "t_roof_rust": 2.0, "t_hay": 0.9, "t_bale": 1.05, "t_driftwood": 1.4, "t_rope": 1.0,
       "m_stone": 3.0, "m_shell": 2.5, "m_column": 2.5, "m_growth": 2.5, "m_barnacle": 1.0, "m_mosaic": 3.0, "m_mosaic_old": 3.0, "m_paving": 2.2, "m_paving_old": 2.2, "t_pooltile": 1.0, "m_kelp": 1.0, "m_coral": 1.0, "m_silk": 0.5, "m_silk_pale": 0.5, "m_silk_rose": 0.5, "m_kelpleaf": 0.6}


# ------------------------------------------------------------------ textures
def copy_textures():
    src = {"plaster": "plastered_wall_02", "roof_clay": "clay_roof_tiles_02",
           "roof_slate": "roof_slates_02", "stone": "castle_wall_slates", "cobble": "cobblestone_floor_01",
           "wood": "wood_planks"}
    for key, pid in src.items():
        shutil.copy(os.path.join(PH, f"{pid}_diff_1k.jpg"), os.path.join(TEX, f"town_{key}_diff.jpg"))
        shutil.copy(os.path.join(PH, f"{pid}_nor_gl_1k.jpg"), os.path.join(TEX, f"town_{key}_nor.jpg"))
    for mdl, parts in [("modular_fort_01", ["wall", "trim", "plaster"]), ("horse_statue_01", [None]), ("street_lamp_01", [None])]:
        for p in parts:
            stem = f"{mdl}_{p}" if p else mdl
            for kind, out in (("diff", "diff"), ("nor_gl", "nor")):
                shutil.copy(os.path.join(PH, mdl, "textures", f"{stem}_{kind}_1k.jpg"), os.path.join(TEX, f"{stem}_{out}.jpg"))


def siding_textures():
    """Painted lap siding (clapboard), drawn here: eight boards per tile, white so the material tint paints it.
    Also copies the CC0 brick for foundations, chimneys and the clock tower."""
    import numpy as np
    S, N = 1024, 8
    rng = np.random.default_rng(7)
    y = np.arange(S)
    f = (y % (S // N)) / (S // N)                       # 0 at the top of a board, 1 at its bottom edge
    shade = 0.80 + 0.17 * np.clip(f * 6, 0, 1)          # shadow cast by the board above, then full light
    shade = np.where(f > 0.96, 0.62, shade)             # dark line under the bottom edge
    img = np.repeat(shade[:, None], S, axis=1)
    grain = rng.normal(0, 1, (S, S // 16)).repeat(16, axis=1)
    grain = (grain + np.roll(grain, 1, axis=0) + np.roll(grain, -1, axis=0)) / 3
    img = img * (1 + 0.018 * grain)
    for b in range(N):                                  # butt joints here and there
        for x in rng.integers(0, S, 2):
            img[b * S // N: (b + 1) * S // N, x:x + 2] *= 0.86
    rgb = np.clip(img[:, :, None] * np.array([250, 249, 244]), 0, 255).astype("uint8")
    Image.fromarray(rgb, "RGB").save(os.path.join(TEX, "town_siding_diff.jpg"), quality=92)
    # normal map: each board leans out toward its bottom edge
    ny = np.where(f > 0.96, -0.8, 0.10)
    n = np.zeros((S, S, 3))
    n[:, :, 1] = ny[:, None]
    n[:, :, 2] = np.sqrt(1 - n[:, :, 1] ** 2)
    Image.fromarray(((n * 0.5 + 0.5) * 255).astype("uint8"), "RGB").save(os.path.join(TEX, "town_siding_nor.jpg"), quality=92)
    shutil.copy(os.path.join(PH, "brick_wall_006_diff_1k.jpg"), os.path.join(TEX, "town_brick_diff.jpg"))
    shutil.copy(os.path.join(PH, "brick_wall_006_nor_gl_1k.jpg"), os.path.join(TEX, "town_brick_nor.jpg"))


def wood_bg(w, h):
    img = Image.open(os.path.join(PH, "wood_planks_diff_1k.jpg")).convert("RGB").resize((w * 2, h * 2)).crop((0, 0, w, h))
    img = ImageEnhance.Brightness(img).enhance(0.36)
    return ImageEnhance.Color(img).enhance(0.8)


def fit_font(draw, text, size, maxw, font=None):
    font = font or FONT
    while size > 18:
        f = ImageFont.truetype(font, size)
        if draw.textlength(text, font=f) <= maxw:
            return f
        size -= 2
    return ImageFont.truetype(font, size)


def sign_atlas(texts):
    """4 x 28 cells of 512 x 128. Road signs ('Name|0.4 mi', miles on the right) are white painted boards with heavy
    black sans lettering that fills the board, so they read from the saddle at a distance (B291). Shop and farm
    names are cream on dark green paint. '#A' is a dressage letter (black on white, in the cell's left square)."""
    cw, ch, cols, rows = 512, 128, 4, 50      # 200 cells (183 names by Dec 25, 2026); the sheet is squeezed to 2048 x 5120 at the end
    atlas = Image.new("RGB", (cw * cols, ch * rows), (60, 45, 32))
    import numpy as np
    rng = np.random.default_rng(11)
    # B1190: every shop and business board (ShopSign / ShopSignBig in props.json) has its own lettering and paint
    import sign_styles
    try:
        _pp = json.load(open(os.path.join(DATA, "props.json")))
        shop_names = {texts[q["c"]] for q in _pp["props"] if q["m"] in ("ShopSign", "ShopSignBig") and 0 <= q["c"] < len(texts)}
    except (OSError, ValueError, KeyError):
        shop_names = set()
    looks = sign_styles.assign(shop_names)
    for i, t in enumerate(texts[:cols * rows]):
        if t in looks:
            atlas.paste(sign_styles.business_board(t, cw, ch, looks[t]), ((i % cols) * cw, (i // cols) * ch))
            continue
        x0, y0 = (i % cols) * cw, (i // cols) * ch
        if t.startswith("#"):
            cell = Image.new("RGB", (cw, ch), (236, 236, 230))
            d = ImageDraw.Draw(cell)
            f = ImageFont.truetype(FONT, 104)
            tw = d.textlength(t[1:], font=f)
            d.text((64 - tw / 2, 8), t[1:], font=f, fill=(20, 20, 20))
            atlas.paste(cell, (x0, y0))
            continue
        street = t.startswith("@")                # a street name blade (B521): white on bright street-sign green
        name, _, dist = t.lstrip("@").partition("|")
        road = bool(dist)
        paint, ink = ((243, 240, 230), (16, 18, 16)) if road else ((24, 58, 40), (250, 244, 224))
        if street:
            paint, ink = (18, 104, 62), (250, 250, 248)
        # flat paint with a whisper of board grain: lettering must not fight the background
        grain = rng.normal(0, 1, (ch, cw // 32)).repeat(32, axis=1)
        grain = (grain + np.roll(grain, 1, axis=1) + np.roll(grain, -1, axis=1)) / 3
        bg = np.clip(np.array(paint)[None, None, :] * (1 + 0.012 * grain[:, :, None]), 0, 255).astype("uint8")
        cell = Image.fromarray(bg, "RGB")
        d = ImageDraw.Draw(cell)
        d.rectangle((3, 3, cw - 4, ch - 4), outline=ink, width=4)

        def centered(text, font, x, right=False):
            l, tp, r, b = d.textbbox((0, 0), text, font=font)
            d.text((x - r if right else x - l, (ch - (b - tp)) / 2 - tp), text, font=font, fill=ink)

        def name_block(text, x, maxw, size, middle=False):
            """The name at one tall letter size on every sign; long names are narrowed (to 70% at most) before
            they are made smaller, the way sign painters condense letters."""
            text = sign_styles.spell(text)             # curly apostrophes, "Alexis\u2019 Farm" (B1925)
            while True:
                f = ImageFont.truetype(SIGN_FONT, size)
                l, tp, r, b = d.textbbox((0, 0), text, font=f)
                w, hgt = r - l, b - tp
                if w * 0.70 <= maxw or size <= 24:
                    break
                size -= 2
            tile = Image.new("L", (w + 4, hgt + 4), 0)
            ImageDraw.Draw(tile).text((2 - l, 2 - tp), text, font=f, fill=255)
            nw = int(min(w, maxw)) + 4
            tile = tile.resize((nw, hgt + 4), Image.LANCZOS)
            px = int(x + (maxw - nw) / 2) if middle else int(x)
            cell.paste(Image.new("RGB", tile.size, ink), (px, int((ch - hgt) / 2) - 2), tile)

        if road:
            num, _, unit = dist.partition(" ")
            fd = ImageFont.truetype(SIGN_FONT, 54)
            fu = ImageFont.truetype(SIGN_FONT, 30)
            uw = d.textlength(unit, font=fu)
            dw = d.textlength(num, font=fd) + 6 + uw
            centered(unit, fu, cw - 18, right=True)
            centered(num, fd, cw - 18 - uw - 6, right=True)
            name_block(name, 18, cw - 18 - 18 - dw - 16, 78)
        else:
            name_block(name, 18, cw - 36, 78, middle=True)
        atlas.paste(cell, (x0, y0))
    atlas = atlas.resize((cw * cols, 5120), Image.LANCZOS)   # the same squeeze as 40 rows in 4096
    atlas.save(os.path.join(TEX, "town_sign_diff.png"))
    # what is painted in each cell, so sign_sheet_check.py can tell when the world's list has moved on (B1748)
    json.dump(texts, open(os.path.join(DATA, "sign_sheet.json"), "w", encoding="utf-8"), indent=0, ensure_ascii=False)


# Town road signs (B522): user, Dec 23: 'Signs indicating things like "horse crossing" in town'. Drawn here in the
# style of US road signs; the horse is a silhouette of the game's own Paint Horse (Tools/world/art).
RS_W, RS_H = 2048, 1024
RS_CELLS = {"horse": (0, 0, 512, 682), "stop": (512, 0, 1024, 512), "speed": (1024, 0, 1434, 512),
            "parking": (1434, 0, 1844, 548), "yield": (512, 512, 1024, 955)}


def _rs_shape(kind):
    """The sign's outline in its own unit box (x right, z up, 0..1), matching its atlas cell."""
    if kind == "horse":                 # diamond above a XING plate
        return [[(0.5, 1.0), (1.0, 0.625), (0.5, 0.25), (0.0, 0.625)], [(0.12, 0.0), (0.88, 0.0), (0.88, 0.2), (0.12, 0.2)]]
    if kind == "stop":
        k = 0.2929
        return [[(k, 0), (1 - k, 0), (1, k), (1, 1 - k), (1 - k, 1), (k, 1), (0, 1 - k), (0, k)]]
    if kind == "yield":
        return [[(0.0, 1.0), (1.0, 1.0), (0.5, 0.0)]]
    return [[(0, 0), (1, 0), (1, 1), (0, 1)]]


def road_sign_atlas():
    img = Image.new("RGB", (RS_W, RS_H), (120, 120, 120))
    sil = Image.open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "art", "horse_silhouette.png")).convert("L")
    def font(sz):
        return ImageFont.truetype(SIGN_FONT, sz)
    for kind, (x0, y0, x1, y1) in RS_CELLS.items():
        w, h = x1 - x0, y1 - y0
        cell = Image.new("RGB", (w, h), (120, 120, 120))
        d = ImageDraw.Draw(cell)
        def P(u, v):                    # unit box (v up) to cell pixels
            return (u * (w - 1), (1 - v) * (h - 1))
        shapes = _rs_shape(kind)
        def ctext(t, cy, sz, fill):
            f = font(sz)
            l, tp, r, b = d.textbbox((0, 0), t, font=f)
            d.text((w / 2 - (r - l) / 2 - l, cy - (b - tp) / 2 - tp), t, font=f, fill=fill)
        if kind == "horse":
            for sh in shapes:
                d.polygon([P(*q) for q in sh], fill=(20, 20, 20))
            inset = [[(0.5, 0.985), (0.985, 0.625), (0.5, 0.265), (0.015, 0.625)], [(0.135, 0.012), (0.865, 0.012), (0.865, 0.188), (0.135, 0.188)]]
            for sh in inset:
                d.polygon([P(*q) for q in sh], fill=(250, 200, 30))
            sw = int(w * 0.5); s2 = sil.resize((sw, int(sil.height * sw / sil.width)), Image.LANCZOS)
            mask = s2.point(lambda v: 255 - v)
            cx, cy = P(0.5, 0.625)
            cell.paste((15, 15, 15), (int(cx - s2.width / 2), int(cy - s2.height / 2)), mask)
            ctext("XING", P(0.5, 0.1)[1], 92, (15, 15, 15))
        elif kind == "stop":
            d.polygon([P(*q) for q in shapes[0]], fill=(250, 250, 250))
            k = 0.2929; e = 0.035
            d.polygon([P(e + (q[0] - 0.5) * (1 - 2 * e) + 0.5 - e, e + (q[1] - 0.5) * (1 - 2 * e) + 0.5 - e) for q in shapes[0]], fill=(196, 20, 26))
            ctext("STOP", h / 2, 150, (250, 250, 250))
        elif kind == "yield":
            d.polygon([P(*q) for q in shapes[0]], fill=(196, 20, 26))
            d.polygon([P(0.2, 0.89), P(0.8, 0.89), P(0.5, 0.27)], fill=(250, 250, 250))
            ctext("YIELD", P(0.5, 0.74)[1], 62, (196, 20, 26))
        elif kind == "speed":
            d.rectangle((0, 0, w - 1, h - 1), fill=(248, 248, 244))
            d.rounded_rectangle((10, 10, w - 11, h - 11), 22, outline=(15, 15, 15), width=9)
            ctext("SPEED", h * 0.17, 74, (15, 15, 15))
            ctext("LIMIT", h * 0.32, 74, (15, 15, 15))
            ctext("15", h * 0.66, 210, (15, 15, 15))
        elif kind == "parking":
            d.rectangle((0, 0, w - 1, h - 1), fill=(22, 98, 58))
            d.rounded_rectangle((10, 10, w - 11, h - 11), 20, outline=(250, 250, 248), width=8)
            ctext("HORSE", h * 0.14, 70, (250, 250, 248))
            sw = int(w * 0.62); s2 = sil.resize((sw, int(sil.height * sw / sil.width)), Image.LANCZOS)
            cell.paste((250, 250, 248), (int(w / 2 - s2.width / 2), int(h * 0.44 - s2.height / 2)), s2.point(lambda v: 255 - v))
            ctext("PARKING", h * 0.72, 66, (250, 250, 248))
            ctext("\u2192", h * 0.88, 70, (250, 250, 248))
        img.paste(cell, (x0, y0))
    img.save(os.path.join(TEX, "town_roadsign_diff.png"))


def road_sign(kind, name, width, post_h=2.1):
    """A US-style road sign on a galvanized post (B522); faces -y (Unity +Z, the model's front)."""
    x0, y0, x1, y1 = RS_CELLS[kind]
    aspect = (y1 - y0) / (x1 - x0)
    W, H = width, width * aspect
    m = Mesh(name)
    # Bare galvanized steel from behind, as real signs are, with a punched square post and bolts through the panel
    # (B1984, build 3765: the post and the whole back were flat black).
    top = post_h + H - 0.04
    m.box("t_galv", (0, 0.032, top / 2 - 0.15), (0.05, 0.05, top + 0.3))
    m.box("t_galv", (0, 0.032, 0.08), (0.062, 0.062, 0.5))                       # the sleeve it is driven into
    for k in range(int(top / 0.1)):
        for y, turn in ((0.0575, -90), (0.0065, 90)):
            if y > 0.01 or 0.1 * k < post_h - 0.1:                               # in front the panel covers the upper holes
                m.cyl("t_iron", (0, y - math.copysign(0.0008, turn), 0.36 + 0.1 * k), 0.0062, 0.0012, sides=8, rot=Matrix.Rotation(math.radians(turn), 4, 'X')) if 0.36 + 0.1 * k < top else None
    def fillet(pts, r):
        """The panel's corners cut round."""
        out = []
        for k, p_ in enumerate(pts):
            p_, a_, c_ = Vector(p_), Vector(pts[k - 1]), Vector(pts[(k + 1) % len(pts)])
            r_ = min(r, 0.4 * (a_ - p_).length, 0.4 * (c_ - p_).length)
            a_, c_ = p_ + (a_ - p_).normalized() * r_, p_ + (c_ - p_).normalized() * r_
            out += [tuple(a_ * (1 - t) ** 2 + p_ * 2 * t * (1 - t) + c_ * t * t) for t in (0, 0.25, 0.5, 0.75, 1)]
        return out
    for sh in _rs_shape(kind):
        pts = fillet([(-W / 2 + u * W, post_h + v * H) for u, v in sh], 0.022 if kind == "stop" else 0.04)
        m.prism("t_galv", pts, 'y', -0.002, 0.004)
        m.poly("t_roadsign", [(x, -0.006, z) for x, z in pts][::-1])
        z0, z1 = min(q[1] for q in pts), max(q[1] for q in pts)
        for z in ((z0 + 0.14 * (z1 - z0), z1 - 0.1 * (z1 - z0)) if z1 - z0 > 0.3 else ((z0 + z1) / 2,)):
            m.cyl("t_galv", (0, -0.0055, z), 0.011, 0.005, sides=12, rot=Matrix.Rotation(math.radians(90), 4, 'X'))       # bolt head in front
            m.cyl("t_galv", (0, 0.056, z), 0.012, 0.009, sides=6, rot=Matrix.Rotation(math.radians(-90), 4, 'X'))         # its nut behind the post
    ob = m.finish()
    set_uv_rect(ob, "t_roadsign", x0 / RS_W, 1 - y1 / RS_H, x1 / RS_W, 1 - y0 / RS_H, 0, 2)
    return ob


def clock_face():
    S = 512
    img = Image.new("RGB", (S, S), (40, 44, 48))
    d = ImageDraw.Draw(img)
    d.ellipse((12, 12, S - 12, S - 12), fill=(232, 228, 214), outline=(150, 120, 50), width=14)
    f = ImageFont.truetype(FONT, 54)
    for k, num in enumerate(["XII", "I", "II", "III", "IV", "V", "VI", "VII", "VIII", "IX", "X", "XI"]):
        a = math.radians(k * 30 - 90)
        cx, cy = S / 2 + math.cos(a) * 190, S / 2 + math.sin(a) * 190
        tw = d.textlength(num, font=f)
        d.text((cx - tw / 2, cy - 30), num, font=f, fill=(25, 25, 25))
    for a, L, w in ((math.radians(10 * 30 - 90 + 6), 120, 14), (math.radians(2 * 60 - 90), 170, 9)):
        d.line((S / 2, S / 2, S / 2 + math.cos(a) * L, S / 2 + math.sin(a) * L), fill=(20, 20, 20), width=w)
    d.ellipse((S / 2 - 14, S / 2 - 14, S / 2 + 14, S / 2 + 14), fill=(20, 20, 20))
    img.save(os.path.join(TEX, "town_clock_diff.png"))


# ------------------------------------------------------------------ mesh building
ONE_SIDED = ("t_shade", "t_corner", "t_glowwash", "t_pane", "t_art", "t_litglass", "g_leaf", "t_moss", "t_dunegrass", "t_palmleaf", "t_datepalm", "t_palmdry", "t_reed", "t_reed_dead", "t_willow")
# soft shadows and glows, clear glass (both would double), pictures, lanterns, and leaves (tens of thousands of them)


ROUND = False


class OwnUV(dict):
    """Pictures laid on a face by hand: face -> {corner: (u, v)}, kept by corner and by the corner's place."""

    def __init__(self):
        super().__init__()
        self.places = {}

    @staticmethod
    def at(v):
        return (round(v.co.x, 5), round(v.co.y, 5), round(v.co.z, 5))

    def __setitem__(self, f, uv):
        super().__setitem__(f, uv)
        self.places[f] = {self.at(v): q for v, q in uv.items()}

    def clear(self):
        super().clear()
        self.places.clear()


class Mesh:
    """Collects boxes, cylinders and polygons with material slots, then writes planar per-face UVs."""

    def __init__(self, name):
        self.name, self.bm, self.mats = name, bmesh.new(), []
        self.faced = {}                                            # face -> the way it must look: pieces of finished models, already one-sided the right way (B2425)
        self.front = set()                                         # faces that must look toward -y, however loose: painted words
        self.own_uv = OwnUV()                                      # face -> {vert: uv}, for ropes, rugs, pictures and books

    def slot(self, m):
        if m not in self.mats:
            self.mats.append(m)
        return self.mats.index(m)

    def _tag(self, faces, m):
        i = self.slot(m)
        for f in faces:
            f.material_index = i

    def box(self, m, c, s, rot=(0, 0, 0)):
        r = bmesh.ops.create_cube(self.bm, size=1.0)
        vs = r["verts"]
        M = Matrix.Translation(Vector(c)) @ Matrix.Rotation(rot[2], 4, 'Z') @ Matrix.Rotation(rot[1], 4, 'Y') @ \
            Matrix.Rotation(rot[0], 4, 'X') @ Matrix.Diagonal((s[0], s[1], s[2], 1))
        bmesh.ops.transform(self.bm, matrix=M, verts=vs)
        self._tag({f for v in vs for f in v.link_faces}, m)

    def beam(self, m, a, b, w, t=None):
        """Square-section beam from a to b. A rope thick enough to see is laid round instead (B1984)."""
        if m == "t_rope" and t is None and w >= 0.018:
            return self.rope([a, b], w * 0.55)
        a, b = Vector(a), Vector(b)
        d = b - a
        L = d.length
        q = d.normalized().to_track_quat('Z', 'Y')
        r = bmesh.ops.create_cube(self.bm, size=1.0)
        M = Matrix.Translation((a + b) / 2) @ q.to_matrix().to_4x4() @ Matrix.Diagonal((w, t or w, L, 1))
        bmesh.ops.transform(self.bm, matrix=M, verts=r["verts"])
        self._tag({f for v in r["verts"] for f in v.link_faces}, m)

    def rope(self, pts, r, sides=8, ends=True):
        """Laid rope of radius r along pts, round and smooth, its three strands twisting along it (make_rope.py)."""
        pts = [Vector(p) for p in pts]
        up, rows, at = None, [], 0.0
        for i, p in enumerate(pts):
            d = (pts[min(i + 1, len(pts) - 1)] - pts[max(i - 1, 0)]).normalized()
            up = (up - d * up.dot(d)) if up is not None else d.orthogonal()
            up.normalize()
            side = d.cross(up)
            at += (p - pts[i - 1]).length if i else 0.0
            rows.append(([self.bm.verts.new(p + (up * math.cos(6.28319 * k / sides) + side * math.sin(6.28319 * k / sides)) * r) for k in range(sides)], at / (6.28319 * r)))
        fs = set()
        for (a, va), (b, vb) in zip(rows, rows[1:]):
            for k in range(sides):
                q = (k + 1) % sides
                f = self.bm.faces.new((a[k], a[q], b[q], b[k]))
                f.smooth = True
                self.own_uv[f] = {a[k]: (k / sides, va), a[q]: ((k + 1) / sides, va), b[q]: ((k + 1) / sides, vb), b[k]: (k / sides, vb)}
                fs.add(f)
        if ends:
            fs |= {self.bm.faces.new(list(reversed(rows[0][0]))), self.bm.faces.new(rows[-1][0])}
        self._tag(fs, "t_rope_laid")

    def cyl(self, m, c, r0, h, sides=12, r1=None, cap=True, rot=None, smooth=None):
        if smooth is None:
            smooth = ROUND and sides >= 10        # B2169: landmarks shade every round post, cup and plinth round
        r = bmesh.ops.create_cone(self.bm, cap_ends=cap, cap_tris=False, segments=sides, radius1=r0,
                                  radius2=r0 if r1 is None else r1, depth=h)
        M = Matrix.Translation(Vector(c) + Vector((0, 0, h / 2)))
        if rot is not None:
            M = Matrix.Translation(Vector(c)) @ rot @ Matrix.Translation((0, 0, h / 2))
        bmesh.ops.transform(self.bm, matrix=M, verts=r["verts"])
        fs = {f for v in r["verts"] for f in v.link_faces}
        self._tag(fs, m)
        if smooth:                  # round sides shaded round; the flat ends stay flat
            for f in fs:
                f.normal_update()
                f.smooth = abs(f.normal.dot(M.to_3x3() @ Vector((0, 0, 1)))) < 0.9

    def text(self, m, words, c, size):
        """Painted words in the game font, standing upright and facing -y, centered on c (B1984: a blank board)."""
        cu = bpy.data.curves.new("words", type='FONT')
        cu.body = words
        cu.font = bpy.data.fonts.load(FONT, check_existing=True)
        cu.size = size
        cu.resolution_u = 3         # painted words: flat, and few points to a curve
        cu.align_x, cu.align_y = 'CENTER', 'CENTER'
        ob = bpy.data.objects.new("words", cu)
        bpy.context.scene.collection.objects.link(ob)
        dg = bpy.context.evaluated_depsgraph_get()
        me = bpy.data.meshes.new_from_object(ob.evaluated_get(dg))
        while me.uv_layers:                 # the words bring an empty picture layer of their own, which became the whole model's first (B2445)
            me.uv_layers.remove(me.uv_layers[0])
        old = set(self.bm.faces)
        oldv = set(self.bm.verts)
        self.bm.from_mesh(me)
        new_v = [v for v in self.bm.verts if v not in oldv]
        bmesh.ops.transform(self.bm, matrix=Matrix.Translation(Vector(c)) @ Matrix.Rotation(math.radians(90), 4, 'X'), verts=new_v)
        self._tag({f for f in self.bm.faces if f not in old}, m)
        bpy.data.objects.remove(ob)
        self.front |= set(self.bm.faces) - old                     # loose letters: recalc turned them to the wall, where no one sees them
        bpy.data.curves.remove(cu)
        bpy.data.meshes.remove(me)

    def lathe(self, m, rings, sides=9, jitter=0.0, flip=False, tip=True):
        """A tube through rings [(center, radius)], closed at the start, ending in a point if tip. Radii get
        a little random wobble per vertex (jitter, as a share of the radius)."""
        import random as _r
        rnd = _r.Random(len(self.bm.verts))
        loops = []
        last = len(rings) - 1
        for ri, (c, r) in enumerate(rings):
            if tip and ri == last:
                loops.append([self.bm.verts.new(c)])
                continue
            loop = []
            for i in range(sides):
                a = 2 * math.pi * i / sides
                rr = r * (1 + rnd.uniform(-jitter, jitter))
                loop.append(self.bm.verts.new((c[0] + rr * math.cos(a), c[1] + rr * math.sin(a), c[2])))
            loops.append(loop)
        faces = []
        def face(vs):
            faces.append(self.bm.faces.new(vs[::-1] if flip else vs))
        face(loops[0][::-1])
        for a_, b_ in zip(loops, loops[1:]):
            for i in range(sides):
                j = (i + 1) % sides
                if len(b_) == 1:
                    face([a_[i], a_[j], b_[0]])
                else:
                    face([a_[i], a_[j], b_[j], b_[i]])
        if not tip:
            face(loops[-1])
        self._tag(faces, m)
        return [v for lp in loops for v in lp]

    def crystal(self, m, base, r, h, rot, root=None):
        """A six-sided quartz point: straight prism for 72% of its height, then a pointed tip, turned by rot.
        root = a second material for the cloudy lower third, where a real point grows out of the rock (B1923); the
        tip then sits a little off the middle, as on real quartz."""
        base = Vector(base)
        R = rot.to_3x3()
        if root is None:
            rings = [(Vector((0, 0, 0)), r), (Vector((0, 0, h * 0.72)), r * 1.04), (Vector((0, 0, h)), 0.0)]
            for v in self.lathe(m, rings, sides=6, jitter=0.06, tip=True):
                v.co = base + R @ v.co
            return
        k = (len(self.bm.verts) * 37 % 100) / 100.0
        off = Vector((r * 0.28 * math.cos(k * 6.283), r * 0.28 * math.sin(k * 6.283), 0))
        vs = self.lathe(root, [(Vector((0, 0, 0)), r * 1.06), (Vector((0, 0, h * 0.34)), r)], sides=6, jitter=0.05, tip=False)
        vs += self.lathe(m, [(Vector((0, 0, h * 0.33)), r * 0.995), (Vector((0, 0, h * (0.70 + 0.1 * k))), r * 0.93),
                             (Vector((0, 0, h)) + off, 0.0)], sides=6, jitter=0.03, tip=True)
        for v in vs:
            v.co = base + R @ v.co

    def poly(self, m, pts):
        vs = [self.bm.verts.new(p) for p in pts]
        f = self.bm.faces.new(vs)
        self._tag([f], m)
        return f

    def prism(self, m, pts, depth_axis, y0, y1):
        """Extrude a polygon given in (a, z) along depth_axis ('x' or 'y') from y0 to y1."""
        def P(a, z, y):
            return (y, a, z) if depth_axis == 'x' else (a, y, z)
        front = [P(a, z, y0) for a, z in pts]
        back = [P(a, z, y1) for a, z in pts]
        self.poly(m, front[::-1] if depth_axis == 'y' else front)
        self.poly(m, back if depth_axis == 'y' else back[::-1])
        n = len(pts)
        for i in range(n):
            j = (i + 1) % n
            q = [front[i], front[j], back[j], back[i]]
            self.poly(m, q if depth_axis == 'y' else q[::-1])

    def finish_raw(self):
        return self.finish(recalc=False)

    def face_out(self):
        """Make every face show from where it can be seen (B1560). recalc_face_normals() works on pieces that share
        vertices, but prisms, arches, lawns and domes are loose faces, so it left some facing away: the game draws only
        the front of a face, and those walls and lawns were missing. Here corners at the same spot count as one: a closed
        solid gets its faces outward, and an open sheet gets a copy facing the other way."""
        bm = self.bm
        ids, keys, edges = {}, [], {}
        faces = [f for f in bm.faces if f.calc_area() > 1e-7]
        for i, f in enumerate(faces):
            k = [ids.setdefault((round(v.co.x, 3), round(v.co.y, 3), round(v.co.z, 3)), len(ids)) for v in f.verts]
            keys.append(k)
            for a, b in zip(k, k[1:] + k[:1]):
                if a != b:
                    edges.setdefault((min(a, b), max(a, b)), []).append((i, a < b))
        twice = {}
        for k in keys:
            twice[frozenset(k)] = twice.get(frozenset(k), 0) + 1
        near, is_open = [[] for _ in faces], [False] * len(faces)
        for e in edges.values():
            if len(e) == 2:
                (i, p), (j, q) = e
                near[i].append((j, p == q))                              # same direction along the edge: one of them is flipped
                near[j].append((i, p == q))
            elif len(e) % 2:
                for i, _ in e:
                    is_open[i] = True
        side, flips, sheets = [None] * len(faces), [], []
        for start in range(len(faces)):
            if side[start] is not None:
                continue
            side[start], group = False, [start]
            for i in group:
                for j, turned in near[i]:
                    if side[j] is None:
                        side[j] = side[i] != turned
                        group.append(j)
            if any(is_open[i] for i in group):
                at = [v.co for i in group for v in faces[i].verts]
                if max(max(c[k] for c in at) - min(c[k] for c in at) for k in range(3)) < 0.5:
                    continue                                             # leaves and small fittings: no one sees behind them
                sheets += [i for i in group if twice[frozenset(keys[i])] == 1]
                continue
            c = sum((faces[i].calc_center_median() for i in group), Vector()) / len(group)
            vol = 0.0
            for i in group:
                co = [v.co - c for v in faces[i].verts]
                vol += sum(co[0].dot(co[n].cross(co[n + 1])) for n in range(1, len(co) - 1)) * (-1 if side[i] else 1)
            flips += [i for i in group if side[i] != (vol < 0)]
        for i in flips:
            faces[i].normal_flip()
        for i in sheets:
            f = faces[i]
            if self.mats[f.material_index].startswith(ONE_SIDED) or f in self.faced:
                continue
            g = bm.faces.new([bm.verts.new(v.co) for v in reversed(f.verts)])
            g.material_index, g.smooth = f.material_index, f.smooth
        bm.normal_update()
        for f, n in self.faced.items():
            if f.is_valid and f.normal.dot(n) < 0:
                f.normal_flip()
        return len(flips), len(sheets)

    def finish(self, recalc=True):
        bm = self.bm
        if recalc:
            bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
            if recalc == "out":
                print("FACES turned %d, sheets given a back %d" % self.face_out())
        else:
            bm.normal_update()
        loose = [f for f in bm.faces if self.mats[f.material_index] in LEAF_SHEETS]
        if loose:
            print("LEAVES turned face up", leaves_up(bm, loose))
        for f in self.front:
            if f.is_valid and f.normal.y > 0:
                f.normal_flip()
        uv = bm.loops.layers.uv.new("UVMap")
        for f in bm.faces:
            n = f.normal
            if n.length < 1e-6:
                continue
            up = Vector((0, 0, 1))
            u = up.cross(n) if abs(n.z) < 0.95 else Vector((1, 0, 0))
            u.normalize()
            v = n.cross(u).normalized()
            s = UVS.get(self.mats[f.material_index], 1.0)
            own = self.own_uv.get(f)
            if own and any(v not in own for v in f.verts):              # big models: Blender has moved the corners in memory since, so find them by place
                own = self.own_uv.places.get(f)
                own = {v: own[OwnUV.at(v)] for v in f.verts} if all(OwnUV.at(v) in own for v in f.verts) else None
            for l in f.loops:
                if own:
                    l[uv].uv = own[l.vert]
                    continue
                p = l.vert.co
                l[uv].uv = (p.dot(u) / s, p.dot(v) / s)
        me = bpy.data.meshes.new(self.name)
        bm.to_mesh(me)
        bm.free()
        for m in self.mats:
            me.materials.append(bpy.data.materials.get(m) or bpy.data.materials.new(m))
        ob = bpy.data.objects.new(self.name, me)
        bpy.context.scene.collection.objects.link(ob)
        return ob


def set_uv_rect(ob, mat, u0, v0, u1, v1, axis_u, axis_v, flip_back=False):
    """Map faces of material `mat` to a UV rect from their extent along the two axes (text faces)."""
    me = ob.data
    idx = [i for i, m in enumerate(me.materials) if m.name == mat]
    uvl = me.uv_layers.active.data
    co = [v.co for v in me.vertices]
    sel = [p for p in me.polygons if p.material_index in idx and abs(p.normal.y) > 0.9]
    if not sel:
        return
    xs = [co[vi][axis_u] for p in sel for vi in p.vertices]
    zs = [co[vi][axis_v] for p in sel for vi in p.vertices]
    a0, a1, b0, b1 = min(xs), max(xs), min(zs), max(zs)
    for p in sel:
        back = p.center.y > 0                    # which side the face is on, not its (possibly flipped) normal
        if (p.normal.y > 0) != back:
            p.flip()
        for li in p.loop_indices:
            c = co[me.loops[li].vertex_index]
            t = (c[axis_u] - a0) / (a1 - a0)
            if back:
                t = 1 - t
            uvl[li].uv = (u0 + (u1 - u0) * t, v0 + (v1 - v0) * (c[axis_v] - b0) / (b1 - b0))


def soften(ob, angle=38.0, recalc=False):
    """Round surfaces shade smooth; edges sharper than `angle` degrees stay crisp (export with smooth=True).
    recalc: face the welded solids outward (prism() makes loose faces that finish() cannot orient)."""
    bm = bmesh.new()
    bm.from_mesh(ob.data)
    bmesh.ops.remove_doubles(bm, verts=bm.verts, dist=1e-4)
    if recalc:
        bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
    lim = math.radians(angle)
    for f in bm.faces:
        f.smooth = True
    for e in bm.edges:
        e.smooth = not (len(e.link_faces) == 2 and e.calc_face_angle(0.0) > lim)
    bm.to_mesh(ob.data)
    bm.free()
    return ob


# Models made of loose sheets (scanned rock, thin boards, cloth): _show_fronts() turns what faces away at export.
SHEETS = {"RockArch", "Hoodoo", "AdobeWall", "Waterfall", "CanyonWall", "RuinTower", "Windmill", "XcFlags", "RoadSignHorse", "RoadSignStop", "RoadSignSpeed",
          "RoadSignParking", "RoadSignYield", "FairTent", "FairTentPlain", "WindPump", "LaundryLine"}
SHOWN_BOTH = ("leaf", "needle", "grass", "fern", "palm", "willow", "petal", "vine", "ivy", "water", "glass", "weeds", "fall")      # their materials draw both sides already


def _show_fronts(ob, others=()):
    """The game draws only the front of a face (B1984). FaceOut.cs turns closed solids outward at import, but it can't judge an
    open sheet. Here the model is looked at from all around: a piece seen mostly from behind is turned over, and a face
    still seen from behind after that gets a back of its own. others are the model's parts that can stand in front of it."""
    from mathutils.bvhtree import BVHTree
    bm = bmesh.new()
    bm.from_mesh(ob.data)
    skip = [any(t in m.name for t in SHOWN_BOTH) for m in ob.data.materials]
    pts = [v.co for v in bm.verts]
    lo, hi = Vector([min(p[i] for p in pts) for i in range(3)]), Vector([max(p[i] for p in pts) for i in range(3)])
    c, R = (lo + hi) / 2, (hi - lo).length / 2 + 0.5
    to = ob.matrix_world.inverted()
    V, F = [], []
    for o in others:
        n0 = len(V)
        V += [to @ o.matrix_world @ v.co for v in o.data.vertices]
        F += [[n0 + i for i in q.vertices] for q in o.data.polygons]
    wall = BVHTree.FromPolygons(V, F) if F else None

    def look(az, n):
        bm.faces.ensure_lookup_table()
        bm.faces.index_update()
        bm.normal_update()
        T = BVHTree.FromBMesh(bm)
        front, back = [0] * len(bm.faces), [0] * len(bm.faces)
        for a in range(az):
            for el in (-12, 3, 20, 45, 75):
                a_, e_ = math.tau * (a + 0.13) / az, math.radians(el)
                d = -Vector((math.cos(a_) * math.cos(e_), math.sin(a_) * math.cos(e_), math.sin(e_)))
                s = d.orthogonal().normalized()
                u = d.cross(s)
                for i in range(n):
                    for j in range(n):
                        eye = c - d * R * 2 + s * ((i + 0.5) / n * 2 - 1) * R + u * ((j + 0.5) / n * 2 - 1) * R
                        hit = T.ray_cast(eye, d)
                        if hit[0] is not None and not (wall and wall.ray_cast(eye, d, hit[3])[0]):
                            k = bm.faces[hit[2]].normal.dot(d)
                            if k > 0.02:
                                back[hit[2]] += 1
                            elif k < -0.02:
                                front[hit[2]] += 1
        return front, back

    front, back = look(18, 90)
    seen, turned, backed = set(), 0, 0
    for f0 in bm.faces:
        if f0 in seen:
            continue
        seen.add(f0)
        group = [f0]
        for f in group:
            for e in f.edges:
                for g in e.link_faces:
                    if g not in seen and len(e.link_faces) == 2:
                        seen.add(g)
                        group.append(g)
        if sum(back[f.index] for f in group) > sum(front[f.index] for f in group):
            for f in group:
                f.normal_flip()
            turned += len(group)
    back = [a + b for a, b in zip(look(18, 90)[1], look(23, 128)[1])]
    uv = bm.loops.layers.uv.active
    for f in [f for f in bm.faces if back[f.index] and not (f.material_index < len(skip) and skip[f.material_index])]:
        vs = [bm.verts.new(l.vert.co - f.normal * 0.004) for l in f.loops][::-1]
        g = bm.faces.new(vs)
        g.material_index, g.smooth = f.material_index, False
        if uv:
            for l, m in zip(g.loops, list(f.loops)[::-1]):
                l[uv].uv = m[uv].uv
        backed += 1
    bm.to_mesh(ob.data)
    bm.free()
    print("FRONTS %s: %d faces turned over, %d given a back" % (ob.name, turned, backed))


def export(obs, name, smooth=False):
    if name in SHEETS and not SEATS_ONLY:
        alone = [o for o in obs if o.type == 'MESH' and ("_Far" in o.name or "_Close" in o.name or o.name == "CanyonWall_Mid")]
        for o in [o for o in obs if o.type == 'MESH']:
            if not all(any(t in (m.name if m else "") for t in SHOWN_BOTH) for m in o.data.materials):
                _show_fronts(o, [] if o in alone else [q for q in obs if q.type == 'MESH' and q is not o and q not in alone])
    if _SEAT_LOG:
        SEATS[name] = SEATS.get(name, []) + list(_SEAT_LOG)
        _SEAT_LOG.clear()
    if SEATS_ONLY:
        print("RESULT seats", name, len(SEATS.get(name, [])))
        return
    import no_flicker
    print("FLUSH faces lifted", name, no_flicker.lift(obs))
    bpy.ops.object.select_all(action='DESELECT')
    for o in obs:
        o.select_set(True)
    bpy.context.view_layer.objects.active = obs[0]
    bpy.ops.export_scene.fbx(filepath=os.path.join(MODELS, name + ".fbx"), use_selection=True,
                             apply_scale_options='FBX_SCALE_ALL', bake_space_transform=True,
                             object_types={'MESH', 'EMPTY'}, mesh_smooth_type='EDGE' if smooth else 'FACE', use_mesh_modifiers=True,
                             path_mode='STRIP', embed_textures=False, add_leaf_bones=False)
    tris = sum(sum(len(p.vertices) - 2 for p in o.data.polygons) for o in obs if o.type == 'MESH')
    print("RESULT model", name, "tris", tris)


def decimate(o, ratio):
    bpy.ops.object.select_all(action='DESELECT')
    o.select_set(True)
    bpy.context.view_layer.objects.active = o
    if o.data.shape_keys:
        o.shape_key_clear()
    mod = o.modifiers.new("dec", 'DECIMATE')
    mod.ratio = ratio
    bpy.ops.object.modifier_apply(modifier="dec")



# ------------------------------------------------------------------ lighter copies for phones (Android frame rate, Jan 1, 2027)
def split_room(ob, box, edge=0.03):
    """Moves a walk-in building's furniture to <model>_Inside: every face whose middle lies inside box (x0, x1, y0, y1,
    z0, z1, the room's inner wall faces, floor and ceiling) kept edge m clear of them, with all its corners within 1 cm
    of the box. The walls' own room-side faces lie on the box and stay in the shell, so a culled inside never leaves a
    wall open. WorldTown draws the copy only while the building is over 7% of the screen high. Returns the copy or None."""
    me = ob.data
    if not me.polygons:
        return None
    x0, x1, y0, y1, z0, z1 = box
    def near(v):
        return x0 - 0.01 <= v.x <= x1 + 0.01 and y0 - 0.01 <= v.y <= y1 + 0.01 and z0 - 0.01 <= v.z <= z1 + 0.01
    inside = []
    for p in me.polygons:
        c = p.center
        inside.append(x0 + edge < c.x < x1 - edge and y0 + edge < c.y < y1 - edge and z0 + edge < c.z < z1 - edge
                      and all(near(me.vertices[i].co) for i in p.vertices))
    if not any(inside):
        return None
    cp = ob.copy()
    cp.data = me.copy()
    cp.name = cp.data.name = ob.name + "_Inside"
    ob.users_collection[0].objects.link(cp)
    for o, keep in ((ob, False), (cp, True)):
        bm = bmesh.new()
        bm.from_mesh(o.data)
        bm.faces.ensure_lookup_table()
        bmesh.ops.delete(bm, geom=[f for f, i in zip(bm.faces, inside) if i != keep], context='FACES')
        bmesh.ops.delete(bm, geom=[v for v in bm.verts if not v.link_faces], context='VERTS')
        bm.to_mesh(o.data)
        bm.free()
    _drop_slots(cp)
    print("INSIDE", ob.name, len(cp.data.polygons), "faces moved,", len(ob.data.polygons), "left in the shell", flush=True)
    return cp


FAR_FOLD = {"t_corner": None, "t_wood_floor": "t_wood", "t_wood_old_floor": "t_wood", "t_veneer": "t_wood", "t_veneer_dark": "t_wood", "t_shutter_white": "t_trim", "t_pane": "t_glass", "t_iron": "t_glass", "t_timber": "t_wood", "t_wood_old": "t_wood", "c_concrete": "t_trim",
            "t_white": "t_trim", "t_galv": "t_trim", "t_rope": "t_wood", "t_rope_laid": "t_wood", "t_leather": "t_wood", "t_water": "t_glass"}


# The city's ground blocks (B2071): 515 blocks of five materials each. Far off the curb and the cobble band take the
# sidewalk's paving and the 10 cm center line is left out, so a far block is asphalt and paving: two draw calls.
BLOCK_FOLD = {"c_concrete": "c_pave", "t_cobble": "c_pave", "t_paint_yellow": None}
BLOCK_FAR = ("CityBlock", "CityRoadSide", "CityLawnBlock", "CityLawnCorner", "CityCanalBlock", "CityCanalEnd")
# The generic city buildings: the shop glass goes (the lit shop wall behind it shows), iron becomes black, and the
# water tank's boards and the dark timber become the brown of the leather-painted signs.
CITY_FOLD = {"t_pane": None, "t_tankglass": None, "t_iron": "g_black", "t_beam_dark": "g_leather", "t_wood_old": "g_leather",
             "t_corr": "c_roof", "t_roof_slate": "c_roof", "t_white": "t_canvas"}
# The middle copy (B2190): the shops, trim and awnings as near by, in three materials less.
CITY_MID_FOLD = {"t_tankglass": None, "t_iron": "g_black", "t_beam_dark": "g_leather"}


def block_set(name, fn):
    """A ground block and its far copy; the blocks with round corners and ramps make theirs from the plain square block (B2172)."""
    ob = fn()
    if name not in BLOCK_FAR:
        return [ob]
    plain = fn(far=True) if name.startswith(("CityBlock", "CityLawn")) else ob
    copy = far_copy(plain, keep=0.0, fold=BLOCK_FOLD)
    if plain is not ob:
        copy.name = copy.data.name = ob.name.split(".")[0] + "_Far"
        bpy.data.objects.remove(plain)
        ob.name = ob.data.name = name
    return [ob, copy]


def far_copy(ob, keep=0.4, fold=FAR_FOLD, thin=0.0, tall=1e9, always=None, settle=False):
    """<model>_Far, the light copy drawn from afar (as build_landmarks.make_far): pieces smaller than keep m every way are
    left out (latches, hooks, small trim), and small-part materials are folded into the nearest big one (see-through
    panes and iron into the dark window glass, timber and old boards into wood, concrete and white paint into the
    trim), so a far house is a few draw calls. thin also leaves out pieces under thin m in two directions (rails, bars,
    shelves, lettering), unless they stand tall m high or more (the legs of a roof tank, which would float without
    them); a material folded to None is left out. always = {material: n} keeps every n-th piece of that material whatever
    its size (bushes and leaf cards, which are many small pieces). settle also leaves out what the rules above left
    standing on nothing (a rail whose posts went): a piece stays if it reaches the ground or lies within 5 cm of one
    that stays, and a big piece (a roof, a spire) always stays with what joins it. Returns the copy."""
    import numpy as np
    from scipy.sparse import coo_matrix
    from scipy.sparse.csgraph import connected_components
    me = ob.data
    n = len(me.vertices)
    co = np.empty(n * 3)
    me.vertices.foreach_get("co", co)
    co = co.reshape(-1, 3)
    e = np.empty(len(me.edges) * 2, dtype=np.int64)
    me.edges.foreach_get("vertices", e)
    e = e.reshape(-1, 2)
    k, lab = connected_components(coo_matrix((np.ones(len(e)), (e[:, 0], e[:, 1])), shape=(n, n)), directed=False)
    lo = np.full((k, 3), 1e9)
    hi = np.full((k, 3), -1e9)
    np.minimum.at(lo, lab, co)
    np.maximum.at(hi, lab, co)
    ext = np.sort(hi - lo, axis=1)
    small = (ext[:, 2] < keep) | ((ext[:, 1] < thin) & ((hi - lo)[:, 2] < tall))
    free = np.zeros(k, dtype=bool)                                   # pieces of an always material
    if always:
        nm_ = [mt.name.split(".")[0] if mt else "" for mt in me.materials]
        mi = np.empty(len(me.polygons), dtype=np.int64)
        me.polygons.foreach_get("material_index", mi)
        ls = np.empty(len(me.polygons), dtype=np.int64)
        me.polygons.foreach_get("loop_start", ls)
        lv = np.empty(len(me.loops), dtype=np.int64)
        me.loops.foreach_get("vertex_index", lv)
        isl_mat = np.full(k, -1)
        isl_mat[lab[lv[ls]]] = mi
        for nm, every in always.items():
            if nm in nm_:
                ids = np.flatnonzero(isl_mat == nm_.index(nm))
                free[ids] = True
                small[ids] = (np.arange(len(ids)) % every) != 0
    if settle:
        ids = np.flatnonzero(~small & ~free)
        if len(ids):
            l_, h_ = lo[ids], hi[ids]
            near = np.ones((len(ids), len(ids)), dtype=bool)
            for ax in range(3):
                near &= (l_[:, None, ax] - 0.05 <= h_[None, :, ax]) & (h_[:, None, ax] + 0.05 >= l_[None, :, ax])
            # held: on the ground, or a big piece (a roof, a spire, a slab: those always stay, with what hangs on them)
            held = (l_[:, 2] < 0.06) | ((ext[ids, 2] >= 2.0) & (ext[ids, 1] >= 0.8))
            while True:
                more = held | near[:, held].any(axis=1)
                if (more == held).all():
                    break
                held = more
            small[ids[~held]] = True
    cp = ob.copy()
    cp.data = me.copy()
    cp.name = cp.data.name = ob.name + "_Far"
    ob.users_collection[0].objects.link(cp)
    names = [mt.name.split(".")[0] if mt else "" for mt in cp.data.materials]
    gone = {i for i, nm in enumerate(names) if nm in fold and fold[nm] is None}
    bm = bmesh.new()
    bm.from_mesh(cp.data)
    bm.verts.ensure_lookup_table()
    doomed = [v for v in bm.verts if small[lab[v.index]]]
    bmesh.ops.delete(bm, geom=[f for f in bm.faces if f.material_index in gone], context='FACES_ONLY')
    bmesh.ops.delete(bm, geom=doomed, context='VERTS')
    bmesh.ops.delete(bm, geom=[v for v in bm.verts if not v.link_faces], context='VERTS')
    bm.to_mesh(cp.data)
    bm.free()
    fold = {k_: v_ for k_, v_ in fold.items() if v_ is not None}
    mats = cp.data.materials
    for src, dst in fold.items():
        if src in names and src != dst:
            if dst not in names:
                mats.append(bpy.data.materials.get(dst) or bpy.data.materials.new(dst))
                names.append(dst)
    to = [names.index(fold.get(nm, nm)) if fold.get(nm, nm) in names else i for i, nm in enumerate(names)]
    idx = [to[p.material_index] for p in cp.data.polygons]
    cp.data.polygons.foreach_set("material_index", idx)
    _drop_slots(cp)
    print("FAR", ob.name, len(cp.data.polygons), "of", len(me.polygons), "faces,", len(cp.data.materials), "materials", flush=True)
    return cp


def join_objects(obs, name):
    """Joins obs into one object in world space, named name: one draw call per material instead of one per object."""
    bpy.ops.object.select_all(action='DESELECT')
    for o in obs:
        o.select_set(True)
    bpy.context.view_layer.objects.active = obs[0]
    if len(obs) > 1:
        bpy.ops.object.join()
    bpy.ops.object.transform_apply(location=True, rotation=True, scale=True)
    obs[0].name = obs[0].data.name = name
    return obs[0]


def far_join(obs, name, ratio):
    """<name>_Far for a model of several objects (a hoodoo's core and its rock cladding): copies of them joined into one
    and thinned to ratio of their triangles."""
    cps = []
    for o in obs:
        c = o.copy()
        c.data = o.data.copy()
        bpy.context.scene.collection.objects.link(c)
        cps.append(c)
    far = join_objects(cps, name + "_FarTmp")
    decimate(far, ratio)
    far.name = far.data.name = name + "_Far"
    print("FAR", name, len(far.data.polygons), "faces,", len(far.data.materials), "materials", flush=True)
    return far


def campfire_far(base):
    """Campfire_Far: the stone ring, logs and embers at a third of the triangles, the charring folded into the logs.
    WorldTown.cs draws two of the moving flame tongues and two smoke puffs with it."""
    far = far_copy(base, keep=0.0, fold={"c_dark": "t_driftwood"})
    decimate(far, 0.3)
    return far


def _drop_slots(o):
    """Drops the material slots no face of o uses (set the indices again after clear(), which resets them)."""
    used = sorted({p.material_index for p in o.data.polygons})
    remap = {old: new for new, old in enumerate(used)}
    mats = [o.data.materials[i] for i in used]
    new = [remap[p.material_index] for p in o.data.polygons]
    o.data.materials.clear()
    for mt in mats:
        o.data.materials.append(mt)
    o.data.polygons.foreach_set("material_index", new)


# ------------------------------------------------------------------ sit points (B1444)
# Every seat built into a model (sofas, chairs, benches, pews, stools, theater rows) leaves a sit point, so the
# player can sit on it in the game ("need to be able to sit on all such things", user, Dec 25, 2026). The helpers
# that build seats call seat_at; export() files the points under the model's name, and seats.json is written at the
# end in Unity local space (Blender (x, y, z) -> Unity (-x, z, -y)), read by WorldTown and the theater build.
# Run any builder with --seats-only to write only seats.json (no FBX is written).
import atexit
SEATS = {}
_SEAT_LOG = []
SEATS_ONLY = "--seats-only" in sys.argv


def seat_at(x, y, top, fx, fy, w=0.5, d=0.45, h=0.45, back=True):
    """A sit point: the middle of the seat's front half at its top (top is the seat's height in model space),
    the way a sitter faces (fx, fy), the seat's width and depth, its height over the floor, and whether it has a back."""
    n = math.hypot(fx, fy) or 1.0
    _SEAT_LOG.append((x, y, top, fx / n, fy / n, w, d, h, back))


def seats_along(x0, y0, x1, y1, top, fx, fy, d=0.45, h=0.45, back=True, each=0.55):
    """Sit points along a bench, pew or sofa from (x0, y0) to (x1, y1), one place per each metres."""
    L = math.hypot(x1 - x0, y1 - y0)
    n = max(1, int(L / each))
    for i in range(n):
        t = (i + 0.5) / n
        seat_at(x0 + (x1 - x0) * t, y0 + (y1 - y0) * t, top, fx, fy, min(L / n, 0.7), d, h, back)


def write_seats():
    if not SEATS:
        return
    path = os.path.join(DATA, "seats.json")
    old = json.load(open(path)).get("models", []) if os.path.exists(path) else []
    keep = [e for e in old if e["m"] not in SEATS]
    new = []
    for name, pts in SEATS.items():
        if not pts:
            continue
        flat = []
        for (x, y, top, fx, fy, w, d, h, back) in pts:
            flat += [round(v, 3) for v in (-x, top, -y, -fx, -fy, w, d, h, 1.0 if back else 0.0)]
        new.append({"m": name, "s": flat})
    note = ("Sit points (B1444), written by the seat helpers of the Tools/world and Tools/theater builders (seat_at): per point"
            " Unity local x, y (seat top), z, facing x, z, width, depth, height over the floor, back (1/0).")
    rows = ",\n".join(json.dumps(e, separators=(",", ":")) for e in sorted(keep + new, key=lambda e: e["m"]))
    with open(path, "w") as f:
        f.write('{"note":' + json.dumps(note) + ',\n"models":[\n' + rows + "\n]}\n")
    print("SEATS written", sum(len(e["s"]) // 9 for e in new), "points in", len(new), "models to", path)


atexit.register(write_seats)


def clear():
    _SEAT_LOG.clear()
    for o in list(bpy.data.objects):
        bpy.data.objects.remove(o, do_unlink=True)
    for m in list(bpy.data.meshes):
        if not m.use_fake_user:                 # the shop goods library (PG_* meshes) lives across models
            bpy.data.meshes.remove(m)


# ------------------------------------------------------------------ buildings
FLOOR, CEIL, WT = 0.18, 3.0, 0.25           # enterable shops: floor height, ceiling height, wall thickness
PENDANTS = ((-2.2, 0.2), (2.2, 0.2))       # shop pendant lamps over the display tables (Blender x, y); WorldTown matches
DOOR_W, DOOR_H = 1.5, 2.45


def adobe_shell(m, w, d, eave, wall, solid, accent, upper):
    """B1658: the outside of a desert home above its room, in place of siding, white trim and a pitched roof: thick earthen
    walls with rounded corners, a flat roof behind a parapet, round roof beams poking through the front and back, wooden
    spouts, heavy lintels and a beehive chimney. upper=True adds a smaller second storey set back on the roof terrace."""
    hw, hd = w / 2, d / 2
    out_, back_ = Matrix.Rotation(math.radians(90), 4, 'X'), Matrix.Rotation(math.radians(-90), 4, 'X')

    def parapet(cx, cy, w_, d_, z, h_, t=0.3):
        for sy in (-1, 1):
            m.box(wall, (cx, cy + sy * (d_ / 2 - t / 2), z + h_ / 2), (w_, t, h_))
        for sx in (-1, 1):
            m.box(wall, (cx + sx * (w_ / 2 - t / 2), cy, z + h_ / 2), (t, d_ - 2 * t, h_))
            for sy in (-1, 1):                                                    # corners stand a little higher, worn round
                m.cyl(wall, (cx + sx * (w_ / 2 - 0.2), cy + sy * (d_ / 2 - 0.2), z), 0.25, h_ + 0.06, sides=10, r1=0.2)

    def opening(x, y, z, ww, wh, axis, sgn, glass="t_glass", shut=True):
        """A window in a deep reveal: a heavy lintel, a sill, a cross and painted shutters. axis 'y' = front or back wall."""
        def b(mat, a_, o_, z_, sa, so, sz):
            m.box(mat, (x + a_, y + sgn * o_, z_) if axis == 'y' else (x + sgn * o_, y + a_, z_), (sa, so, sz) if axis == 'y' else (so, sa, sz))
        b(glass, 0, 0.02, z, ww, 0.04, wh)
        b("t_wood_old", 0, 0.05, z + wh / 2 + 0.11, ww + 0.6, 0.16, 0.22)
        b("t_wood_old", 0, 0.06, z - wh / 2 - 0.05, ww + 0.3, 0.2, 0.1)
        b("t_wood", 0, 0.05, z, 0.05, 0.05, wh)
        b("t_wood", 0, 0.05, z + wh * 0.1, ww, 0.05, 0.05)
        for s_ in (-1, 1):
            b("t_wood", s_ * ww / 2, 0.05, z, 0.08, 0.08, wh)
            if shut:
                b(accent, s_ * (ww / 2 + 0.27), 0.05, z, 0.44, 0.05, wh)

    import random as _rnd
    rr_ = _rnd.Random(int(w * 100 + d * 10 + (3 if upper else 0)))

    def bricks(ac_, face_, zc_, cols_, rows_, side_=False):
        """A ragged patch of bare mud brick where the plaster fell, centered at (ac_, zc_) on the wall face at face_:
        a front or back wall (ac_ along x) or, with side_, a side wall (ac_ along y). B2075: longest in the middle
        rows, bricks of uneven length and a ragged end, a centimeter proud of the plaster."""
        for r_ in range(rows_):
            n_ = max(1, cols_ - int(abs(r_ - (rows_ - 1) / 2) + 0.5) + (1 if rows_ < 3 and r_ == 0 else 0))
            n_ -= 1 if n_ > 1 and rr_.random() < 0.3 else 0
            a_ = ac_ - (n_ - 1) / 2 * 0.42 + (0.21 if r_ % 2 else 0) + rr_.uniform(-0.08, 0.08)
            sz_ = zc_ + (r_ - (rows_ - 1) / 2) * 0.19
            back_, mid_, run_ = face_ - math.copysign(0.005, face_), a_ + (n_ - 1) * 0.21, n_ * 0.42 + 0.03
            if side_:                                                             # the shaded mud joints around the row
                m.box("t_adobe_joint", (back_, mid_, sz_), (0.02, run_, 0.2))
            else:
                m.box("t_adobe_joint", (mid_, back_, sz_), (run_, 0.02, 0.2))
            for c_ in range(n_):
                ln_ = 0.38 + rr_.uniform(-0.05, 0.0)
                at_ = a_ + c_ * 0.42 + rr_.uniform(-0.015, 0.015)
                if side_:
                    m.box("t_adobe", (face_, at_, sz_), (0.02, ln_, 0.15))
                else:
                    m.box("t_adobe", (at_, face_, sz_), (ln_, 0.02, 0.15))

    def splash(a0_, a1_, face_, side_=False):
        """Earth splashed up the foot of a wall from a0_ to a1_, its top ragged (B2075: one even band read as a stripe)."""
        n_ = max(2, int((a1_ - a0_) / 0.32))
        h_ = rr_.uniform(0.28, 0.42)
        for k_ in range(n_):
            h_ = min(0.5, max(0.2, h_ + rr_.uniform(-0.07, 0.07)))
            at_, wd_ = a0_ + (a1_ - a0_) * (k_ + 0.5) / n_, (a1_ - a0_) / n_ + 0.004
            if side_:
                m.box("t_street_dirt", (face_, at_, h_ / 2 - 0.01), (0.03, wd_, h_))
            else:
                m.box("t_street_dirt", (at_, face_, h_ / 2 - 0.01), (wd_, 0.03, h_))
    parapet(0, 0, w, d, eave, 0.45)
    for sx in (-1, 1):
        for sy in (-1, 1):                                                        # battered corners
            m.cyl(wall, (sx * (hw - 0.12), sy * (hd - 0.12), -0.15), 0.42, eave + 0.2, sides=12, r1=0.24)
        for y in (-hd * 0.45, hd * 0.5):                                          # wooden spouts that drain the roof
            m.box("t_wood_old", (sx * (hw + 0.2), y, eave + 0.06), (0.7, 0.18, 0.12))
            for dy_, wd_, f_ in ((0.0, 0.12, 1.0), (-0.1, 0.09, 0.62), (0.09, 0.07, 0.36)):        # B2055: its rain stain, down to the
                ln_ = (eave - 2.85) * f_                                                  # window head; B2075: three runs that thin out
                m.box("t_street_dirt", (sx * (hw + 0.012), y + dy_, eave - ln_ / 2), (0.02, wd_, ln_))
        for y in (-hd * 0.45, hd * 0.3):
            opening(sx * hw, y, 2.0, 0.85, 1.05, 'x', sx)
        # weathering on the side walls (B1984): earth splashed up the foot of the wall from the street, and patches where
        # the plaster has fallen away from the mud bricks
        # B2075: the single flat boxes read as pasted-on rectangles, so the earth band has a ragged top and each bare
        # patch is a ragged cluster of mud bricks
        splash(-(d - 0.9) / 2, (d - 0.9) / 2, sx * (hw + 0.012), True)
        for j, (y, z, nc_, nr_) in enumerate(((-hd * 0.05, 0.9, 3, 3), (hd * 0.72, 2.9, 2, 2), (-hd * 0.7, 1.3, 2, 3))):
            bricks(y + sx * 0.3 * j, sx * (hw + 0.006), z, nc_, nr_, True)
    n = int((w - 1.2) / 0.85)
    for k in range(n + 1):                                                        # roof beams
        x = -(w - 1.2) / 2 + (w - 1.2) * k / n
        ln = 0.5 + 0.07 * (k * 3 % 4)
        m.cyl("t_wood_old", (x, -hd + 0.05, eave - 0.24), 0.095, ln, sides=8, rot=out_)
        m.cyl("t_wood_old", (x, hd - 0.05, eave - 0.24), 0.095, ln, sides=8, rot=back_)
    for x in (-w / 3, w / 3):
        opening(x, -hd, 1.95, 2.0, 1.6, 'y', -1, glass="t_pane", shut=False)
        opening(x, hd, 2.0, 0.9, 1.1, 'y', 1)
    ch = eave + (3.7 if upper else 1.5)                                           # the hearth's chimney, with a clay pot
    m.cyl(wall, (-0.3, hd - 0.5, eave - 0.1), 0.52, ch - eave + 0.1, sides=12, r1=0.3)
    m.cyl("t_roof_clay", (-0.3, hd - 0.5, ch), 0.2, 0.35, sides=12, r1=0.16)
    if upper:
        uw, ud, uh, ux, uy = w * 0.62, d * 0.5, 2.55, w * 0.19 - 0.02, hd - d * 0.25 - 1.1
        solid(wall, (ux, uy, eave + uh / 2), (uw, ud, uh))
        parapet(ux, uy, uw, ud, eave + uh, 0.32, 0.26)
        for k in range(6):
            m.cyl("t_wood_old", (ux - uw / 2 + 0.5 + (uw - 1.0) * k / 5, uy - ud / 2 + 0.05, eave + uh - 0.2), 0.085, 0.5, sides=8, rot=out_)
        opening(ux + uw * 0.24, uy - ud / 2, eave + 1.35, 1.0, 1.1, 'y', -1)
        opening(ux + uw / 2, uy, eave + 1.35, 0.9, 1.0, 'x', 1)
        opening(ux + uw * 0.1, uy + ud / 2, eave + 1.35, 0.9, 1.0, 'y', 1)
        dx_ = ux - uw * 0.22                                                      # the terrace door
        m.box(accent, (dx_, uy - ud / 2 - 0.03, eave + 1.0), (0.95, 0.07, 2.0))
        m.box("t_wood_old", (dx_, uy - ud / 2 - 0.05, eave + 2.1), (1.4, 0.16, 0.2))
        lx, ly = ux - uw / 2 - 0.12, uy                                           # a pole ladder up to the top roof
        for s_ in (-1, 1):
            m.beam("t_wood_old", (lx - 0.75, ly + s_ * 0.24, eave), (lx - 0.02, ly + s_ * 0.2, eave + 3.5), 0.07)
        for k in range(8):
            f_ = (k + 1) / 9.0
            m.beam("t_wood", (lx - 0.75 + 0.73 * f_, ly - 0.27, eave + 3.5 * f_), (lx - 0.75 + 0.73 * f_, ly + 0.27, eave + 3.5 * f_), 0.045)
    # desert village realism pass (B2055, 84%: "plain box houses with flat plaster walls, few door and window
    # details, and little street clutter"): the plaster worn through to the mud bricks in places, earth splashed up
    # the foot of the front and back walls, a built-in adobe bench on the porch, clay water jars, a lantern by the
    # door, and a beehive oven and a woodpile out back
    fy_, by_ = -hd - 0.006, hd + 0.006
    bricks(-1.35, fy_, 0.9, 2, 2)                                                 # front: by the door, over the bench
    bricks(0.0, fy_, 3.03, 2, 2)                                                  # over the door head, under the beams
    bricks(-1.3, by_, 1.2, 3, 3)                                                  # back: three patches between the windows
    bricks(1.25, by_, 2.55, 3, 2)
    bricks(0.15, by_, 0.75, 2, 2)
    for x0_, x1_ in ((-hw + 0.5, -2.95), (2.95, hw - 0.5)):                        # earth splashed up the foot of the front
        splash(x0_, x1_, -hd - 0.012)
    splash(-(w - 1.0) / 2, (w - 1.0) / 2, hd + 0.012)                             # and of the back
    ban_t, ban_d = 0.09 + 0.45, 0.42                                             # the porch bench, one with the wall
    for x0_, x1_, end_ in ((-2.7, -1.05, -2.7), (1.05, 2.75, 2.75)):
        solid(wall, ((x0_ + x1_) / 2, -hd - ban_d / 2, 0.09 + 0.225), (x1_ - x0_, ban_d, 0.45))
        m.cyl(wall, (end_, -hd - ban_d / 2, 0.09), ban_d / 2, 0.45, sides=10)   # its rounded outer end
        m.box("t_wood_old", ((x0_ + x1_) / 2, -hd - ban_d / 2, ban_t + 0.015), (x1_ - x0_ - 0.1, ban_d - 0.06, 0.03))
        seats_along(x0_ + 0.15, -hd - ban_d / 2, x1_ - 0.15, -hd - ban_d / 2, ban_t + 0.03, 0.0, -1.0, ban_d, ban_t + 0.03, back=True)   # B1444
    ox_, r_ = -3.2, 0.2                                                           # a clay water jar (olla) past the bench end
    m.cyl("g_clay", (ox_, -hd - 0.3, 0.09), r_ * 0.55, r_ * 0.7, sides=12, r1=r_)
    m.cyl("g_clay", (ox_, -hd - 0.3, 0.09 + r_ * 0.7), r_, r_ * 0.9, sides=12, r1=r_ * 0.45)
    m.cyl("g_clay", (ox_, -hd - 0.3, 0.09 + r_ * 1.6), r_ * 0.45, 0.06, sides=12, r1=r_ * 0.55)
    lx_ = 1.42                                                                    # a tin lantern on an iron bracket
    m.beam("t_iron", (lx_, -hd, 2.5), (lx_, -hd - 0.32, 2.5), 0.025)
    m.beam("t_iron", (lx_, -hd - 0.32, 2.5), (lx_, -hd - 0.32, 2.38), 0.015)
    _lantern(m, (lx_, -hd - 0.32, 2.03), hung=True, size=1.05)
    ox_, oy_ = hw - 1.5, hd + 1.15                                                # the beehive oven (horno) out back
    solid(wall, (ox_, oy_, 0.25), (1.5, 1.5, 0.5))
    m.cyl(wall, (ox_, oy_, 0.5), 0.72, 0.55, sides=16, r1=0.62)
    m.cyl(wall, (ox_, oy_, 1.05), 0.62, 0.35, sides=16, r1=0.3)
    m.cyl(wall, (ox_, oy_, 1.4), 0.3, 0.12, sides=12, r1=0.08)
    m.box("g_black", (ox_, oy_ - 0.655, 0.8), (0.36, 0.06, 0.34))                # its sooty mouth and board door
    m.box("t_wood_old", (ox_ + 0.32, oy_ - 0.72, 0.8), (0.42, 0.03, 0.38))
    wx_ = -hw + 1.4                                                               # a woodpile against the back wall
    solid("t_wood_old", (wx_, hd + 0.35, 0.35), (1.8, 0.6, 0.7))
    for rz_ in range(4):
        for c_ in range(6 - rz_ % 2):
            m.cyl("t_wood", (wx_ - 0.75 + c_ * 0.3 + 0.15 * (rz_ % 2), hd + 0.64, 0.1 + rz_ * 0.17), 0.075, 0.03, sides=7, rot=Matrix.Rotation(math.radians(-90), 4, 'X'))
    for x, sg in ((-1.12, -1), (1.12, 1)):                                        # strings of red chilies by the door
        m.box("t_rope", (x, -hd - 0.05, 2.62), (0.02, 0.02, 0.24))
        for k in range(16):
            a_ = 2.4 * k
            m.beam("t_red", (x, -hd - 0.08, 2.52 - 0.045 * k), (x + 0.09 * math.cos(a_), -hd - 0.1 - 0.05 * abs(math.sin(a_)), 2.42 - 0.045 * k), 0.035)


def _shutter(m, paint, c, size, facing):
    """A louvered shutter on a front (facing -1) or back (+1) wall: a thin board whose face carries the drawn slats (B1984)."""
    mat = paint.replace("t_", "t_shutter_") if paint in ("t_white", "t_green", "t_red", "t_blue") else paint
    before = set(m.bm.faces)
    m.box(mat, c, size)
    if mat != paint:
        for f in set(m.bm.faces) - before:
            flat = abs((f.verts[1].co - f.verts[0].co).cross(f.verts[2].co - f.verts[1].co).normalized().y) > 0.9
            m.own_uv[f] = {v: ((v.co.x - c[0]) / size[0] * (0.999 if flat else 0.1) + 0.5, (v.co.z - c[2]) / size[2] * 0.999 + 0.5) for v in f.verts}


def _chimney_smoke(name, shift):
    """Smoke for a chimney (B1984): sixteen cards, half a meter square, stacked up to 8 m over the pot. The World/ChimneySmoke
    shader moves each one; the specks at the corners keep the space the smoke drifts in from being cut off at the edge of the
    picture. shift 2 marks a chimney that smokes only in winter."""
    m = Mesh(name)
    def face(pts, uvs):
        f = m.bm.faces.new([m.bm.verts.new(p) for p in pts])
        m._tag([f], "t_chimneysmoke")
        m.own_uv[f] = dict(zip(f.verts, uvs))
    for k in range(16):
        z = (k + 0.5) * 0.5
        face([(-0.25, 0, z - 0.25), (0.25, 0, z - 0.25), (0.25, 0, z + 0.25), (-0.25, 0, z + 0.25)],
             [(shift, 0), (shift + 1, 0), (shift + 1, 1), (shift, 1)])
    for x in (-6, 6):
        for y in (-6, 6):
            for z in (-0.5, 6):
                face([(x, y, z), (x + 0.01, y, z), (x, y, z + 0.01)], [(5, 5)] * 3)
    return m.finish()


def c_chimneysmoke():
    """Smoke over a chimney of the snow country, all year."""
    return _chimney_smoke("ChimneySmoke", 0)


def c_chimneysmokewinter():
    """Smoke over a chimney of the green country, only while snow lies."""
    return _chimney_smoke("ChimneySmokeWinter", 2)


def _snowsheet(m, at, wide, long, deep, seed, clear=()):
    """Snow lying on a roof (B1984: the winter roofs were bare gray boards). at(u, v) gives the roof's own surface and its up
    direction for u along the eave and v from the front eave to the back, both in meters. Wind has laid it in soft waves, it rolls
    over the edges, the eave line wanders, and it has melted back around what is listed in clear (u, v, radius)."""
    from mathutils import noise
    nu, nv = max(6, int(wide / 0.36)), max(4, int(long / 0.34))
    rows = []
    for j in range(nv + 1):
        row = []
        for i in range(nu + 1):
            fu, fv = i / nu, j / nv
            u, v = -wide / 2 + wide * fu, long * fv
            edge = min(v, long - v)
            if edge < 0.01:                                                      # the eave line comes and goes
                v += (1 if v < long / 2 else -1) * (0.12 + 0.13 * noise.noise(Vector((u * 0.9, seed * 5.3, v))))
            rim = min(1.0, min(edge, u + wide / 2, wide / 2 - u) / 0.34)
            h_ = deep * (1 + 0.38 * noise.noise(Vector((u * 0.42, v * 0.75, seed * 3.7))) + 0.16 * noise.noise(Vector((u * 1.3, v * 1.9, seed * 1.9))))
            h_ *= 0.30 + 0.70 * math.sin(rim * math.pi / 2)
            for cu, cv, r in clear:
                h_ -= 1.3 * deep * max(0.0, 1 - math.hypot(u - cu, v - cv) / (r * (1 + 0.25 * noise.noise(Vector((u * 2, v * 2, seed))))))
            p, n = at(u, v)
            row.append((p, n, max(-0.03, h_)))
        rows.append(row)
    bm = m.bm
    top = [[bm.verts.new(p + n * h_) for p, n, h_ in row] for row in rows]
    fs = []
    for a, b in zip(top, top[1:]):
        for i in range(nu):
            fs.append(bm.faces.new((a[i], a[i + 1], b[i + 1], b[i])))
    ring = [(0, i) for i in range(nu)] + [(j, nu) for j in range(nv)] + [(nv, i) for i in range(nu, 0, -1)] + [(j, 0) for j in range(nv, 0, -1)]
    low = {k: bm.verts.new(rows[k[0]][k[1]][0] - rows[k[0]][k[1]][1] * 0.02) for k in ring}
    for a, b in zip(ring, ring[1:] + ring[:1]):
        fs.append(bm.faces.new((low[a], low[b], top[b[0]][b[1]], top[a[0]][a[1]])))
    for f in fs:
        f.normal_update()
        f.smooth = True
    for f in fs[:nu * nv]:
        if f.normal.z < 0:
            f.normal_flip()
    m._tag(fs, "t_snow_pack")


def _icicles(m, a, b, seed):
    """Icicles in uneven clusters along an eave from a to b."""
    import random
    rnd = random.Random(seed)
    a, b = Vector(a), Vector(b)
    L, q = (b - a).length, 0.0
    while q < L:
        q += rnd.uniform(0.07, 0.24) if rnd.random() < 0.8 else rnd.uniform(0.5, 1.5)
        if q < L:
            long = rnd.uniform(0.07, 0.2) if rnd.random() < 0.75 else rnd.uniform(0.2, 0.42)
            m.cyl("t_ice", a + (b - a) * (q / L) - Vector((0, 0, long)), 0.002, long, sides=6, r1=0.010 + 0.035 * long, smooth=True)


def house(name, w, d, eave, wall, roof, shop=False, shutters=None, seed=0, theme=None, layout=None, city=None, adobe=None):
    """A country-town house: painted lap siding, white trim, brick footing and chimney (B198). With shop=True the ground floor is a hollow room with an open doorway, see-through
    shop windows, a counter, shelves and goods (theme); returns (object, collider boxes) instead of the object."""
    m = Mesh(name)
    snowy = roof == "t_snow"                    # dark shingles under a blanket of snow (B1984)
    roof = "t_roof_slate" if snowy else roof
    hw, hd = w / 2, d / 2
    cols = []                                   # collider boxes in Blender coords: (cx, cy, cz, sx, sy, sz)
    seat0 = len(_SEAT_LOG)                      # B1444: sit points this house logs slide back with it (see BK below)
    global LAST_GOODS, LAST_STOCK
    LAST_GOODS, LAST_STOCK = None, []
    store = shop and theme != "home"            # B400: shops get a storefront, homes stay houses
    # B602: every shop has its own layout (counter, tables, shelves, finishes); None keeps the classic one
    lay = shop_goods.make_layout(layout, name, theme, w) if (layout is not None and store and theme != "hotel") else {}
    BK = (hd - 5.0) if (store and theme not in ("hotel", "sales", "breeding")) else 0.0     # B603: depth beyond 10 m
    if lay:
        lay["bk"] = BK
    if city and lay:
        lay.update(city.get("lay", {}))      # B1090: a city store's own floor plan (display grid, see build_city_shops.py)
    shop_goods.set_layout(lay)
    if shop and theme != "home":
        # For the world layout (make_world.py): each shop's size and where its keeper stands, in Unity local x, z
        # (Blender (x, y) -> Unity (-x, -y)). The front wall stays at local z = +5; the keeper stands 1.55 m in
        # front of the back wall, behind the counter.
        SHOP_ROOMS.append({"m": name, "w": round(w, 2), "d": round(d, 2), "keeper": [0.0, round(-(3.45 + 2 * BK), 2)]})
    room = theme in ("home", "hotel")           # the city hotel (B510) has a storefront and a furnished room
    accent = shutters or "t_red"
    def solid(mat, c, sz):
        m.box(mat, c, sz)
        cols.append((*c, *sz))
    if not shop:
        m.box("t_brick", (0, 0, 0.3), (w + 0.12, d + 0.12, 0.9))                   # brick footing, sunk 0.15
        m.box(wall, (0, 0, 0.75 + (eave - 0.75) / 2), (w, d, eave - 0.75))
    else:
        solid("t_brick", (0, 0, FLOOR / 2 - 0.2), (w + 0.12, d + 0.12, FLOOR + 0.4 - 0.02))      # footing under the floor
        m.box(lay.get("floor", "t_wood_floor"), (0, 0, FLOOR - 0.01), (w - 2 * WT, d - 2 * WT, 0.04))    # plank (or tile) floor
        solid(wall, (0, 0, CEIL + (eave - CEIL) / 2), (w, d, eave - CEIL))                          # upper floor, solid
        hgt = CEIL - FLOOR
        zc = FLOOR + hgt / 2
        solid(wall, (0, hd - WT / 2, zc), (w, WT, hgt))                                             # back wall
        for sx in (-1, 1):
            solid(wall, (sx * (hw - WT / 2), 0, zc), (WT, d - 2 * WT, hgt))                         # side walls
        if city:
            city["front"](m, w, d, wall, cols, lay)    # B1090: a plate-glass city storefront
        else:
            # front wall around the doorway and the two shop windows (openings 2.0 x 1.6 at x = -+w/3, z 1.15..2.75;
            # B603: shops come in different widths, and the windows sit a third of the width out, as window() puts them)
            yf = -hd + WT / 2
            WX0, WX1 = w / 3 - 1.0, w / 3 + 1.0
            for sx in (-1, 1):
                seg = hw - DOOR_W / 2
                cols.append((sx * (DOOR_W / 2 + seg / 2), yf, zc, seg, WT, hgt))                        # one collider per side
                m.box(wall, (sx * (DOOR_W / 2 + seg / 2), yf, FLOOR + (1.15 - FLOOR) / 2), (seg, WT, 1.15 - FLOOR))
                m.box(wall, (sx * (DOOR_W / 2 + seg / 2), yf, 2.75 + (CEIL - 2.75) / 2), (seg, WT, CEIL - 2.75))
                m.box(wall, (sx * (hw + WX1) / 2, yf, 1.95), (hw - WX1, WT, 1.6))
                m.box(wall, (sx * (DOOR_W / 2 + (WX0 - DOOR_W / 2) / 2), yf, 1.95), (WX0 - DOOR_W / 2, WT, 1.6))
            solid(wall, (0, yf, DOOR_H + FLOOR + (CEIL - DOOR_H - FLOOR) / 2), (DOOR_W, WT, CEIL - DOOR_H - FLOOR))
        # Ceiling beams (city: a flat ceiling, B1092). A shop has two pairs and none in the middle, where a beam ran into
        # the "Thank You, Come Again" sign over the door (B1829).
        for x in (() if city else (-hw * 0.62, -hw * 0.21, hw * 0.21, hw * 0.62) if store else (-hw * 0.62, 0, hw * 0.62)):
            m.box("t_timber", (x, 0, CEIL - 0.09), (0.2, d - 2 * WT, 0.18))
        home_in = theme == "home" and wall.startswith("t_siding")     # a home's room had the outside's painted siding on its walls (B1984)
        if store and not room or home_in:
            # B511: a real shop room inside, not the outside siding: wood wainscot to 1 m with a chair rail,
            # plaster above, a baseboard and a board ceiling between the beams. 1 cm liners on the room side.
            T, WN = 0.012, 1.0
            iw, idp = w - 2 * WT, d - 2 * WT
            wallm, wains = lay.get("wall", "t_plaster"), lay.get("wains", "t_wood_floor")
            if home_in:
                wallm = ("t_wall_butter", "t_wall_sage", "t_plaster", "t_wall_blue", "t_wall_rose", "t_plaster", "t_wall_butter", "t_wall_gray")[seed % 8]
                wains = "t_wood" if seed % 2 else None
            if wains is None:
                WN = 0.0
            ph = CEIL - FLOOR - WN - 0.01
            for sx in (-1, 1):
                x = sx * (hw - WT - T / 2)
                if wains:
                    m.box(wains, (x, 0, FLOOR + WN / 2), (T, idp, WN))
                    m.box("t_trim", (sx * (hw - WT - 0.02), 0, FLOOR + WN), (0.04, idp, 0.05))  # chair rail
                m.box(wallm, (x, 0, FLOOR + WN + ph / 2), (T, idp, ph))
                m.box("t_trim", (sx * (hw - WT - 0.015), 0, FLOOR + 0.07), (0.03, idp, 0.14))  # baseboard
            y = hd - WT - T / 2
            if wains:
                m.box(wains, (0, y, FLOOR + WN / 2), (iw, T, WN))
                m.box("t_trim", (0, hd - WT - 0.02, FLOOR + WN), (iw, 0.04, 0.05))
            m.box(wallm, (0, y, FLOOR + WN + ph / 2), (iw, T, ph))
            m.box("t_trim", (0, hd - WT - 0.015, FLOOR + 0.07), (iw, 0.03, 0.14))
            if not city:
                yf = -hd + WT + T / 2                                                                   # front wall, beside the windows
                for sx in (-1, 1):
                    seg = hw - WT - DOOR_W / 2
                    m.box(wains or wallm, (sx * (DOOR_W / 2 + seg / 2), yf, FLOOR + (1.15 - FLOOR) / 2), (seg, T, 1.15 - FLOOR))
                    m.box("t_trim", (sx * (DOOR_W / 2 + seg / 2), -hd + WT + 0.02, 1.15), (seg, 0.04, 0.05))
                    # the room side of the front wall around the window and over it, in the wall color (it showed the
                    # outside siding or brick)
                    m.box(wallm, (sx * (DOOR_W / 2 + seg / 2), yf, 2.75 + (CEIL - 2.75) / 2), (seg, T, CEIL - 2.75))
                    m.box(wallm, (sx * (hw - WT + WX1) / 2, yf, 1.95), (hw - WT - WX1, T, 1.6))
                    m.box(wallm, (sx * (DOOR_W / 2 + (WX0 - DOOR_W / 2) / 2), yf, 1.95), (WX0 - DOOR_W / 2, T, 1.6))
                m.box(wallm, (0, yf, DOOR_H + FLOOR + (CEIL - DOOR_H - FLOOR) / 2), (DOOR_W, T, CEIL - DOOR_H - FLOOR))
            m.box("t_ceiling", (0, 0, CEIL - 0.006), (iw, idp, T))                                   # plastered ceiling (a board one made the whole room brown)
    if city:
        city["shell"](m, w, d, wall, accent, solid, lay)   # B1090: storeys, sign band, cornice and roof of a city building
    elif adobe:
        adobe_shell(m, w, d, eave, wall, solid, accent, adobe == "upper")          # B1658: a flat-roofed desert home
    else:
        pitch = math.radians(33)
        rise = hd * math.tan(pitch)
        gable = [(-hd, eave), (hd, eave), (0, eave + rise)]
        m.prism(wall, [(a, z) for a, z in gable], 'x', -hw, hw)                    # gable ends (plaster)
        # roof slabs with overhang
        ov, slope_len = 0.55, (hd + 0.55) / math.cos(pitch)
        for sgn in (-1, 1):
            cy = sgn * (hd + ov) / 2
            cz = eave + rise / 2 - ov * math.tan(pitch) / 2 + 0.1
            m.box(roof, (0, cy, cz), (w + 0.9, slope_len, 0.16), rot=(-sgn * pitch, 0, 0))
        m.box(roof, (0, 0, eave + rise + 0.13), (w + 0.95, 0.3, 0.12))            # ridge cap
        if snowy:                                                                 # one blanket over the ridge, from eave to eave
            half = slope_len
            def over(u, v, c_=math.cos(pitch), s_=math.sin(pitch)):
                t_ = v - half                                                       # along the slope from the ridge
                z_ = eave + rise + 0.19 - abs(t_) * s_
                return Vector((u, t_ * c_, z_)), Vector((0, (1 if t_ > 0 else -1) * s_ * min(1, abs(t_) / 0.3), c_)).normalized()
            hole = [] if store else [(hw * 0.55 * (1 if seed % 2 else -1), half + hd * 0.3 / math.cos(pitch), 0.95)]
            _snowsheet(m, over, w + 0.98, 2 * half + 0.06, 0.24, seed, hole)
            ez = eave - ov * math.tan(pitch) + 0.03
            for sgn in (-1, 1):
                _icicles(m, (-hw - 0.4, sgn * (hd + ov + 0.02), ez), (hw + 0.4, sgn * (hd + ov + 0.02), ez), seed * 7 + sgn)
            # Wind leaves it against the walls (B1984: they rose out of a level field): long low drifts, uneven, none by the front door.
            import random as _rd
            dr, had = _rd.Random(900 + seed), set(m.bm.verts)
            for sgn in (-1, 1):
                for q_ in range(4):
                    _blob(m, "t_snow_pack", (sgn * (hw + 0.1), -hd + d * (q_ + 0.5 + dr.uniform(-0.2, 0.2)) / 4, -0.06), (dr.uniform(0.45, 0.8), d / 8 * dr.uniform(1.1, 1.6), dr.uniform(0.26, 0.5)), 40 + q_ + 7 * sgn + seed, sub=2, rough=0.18, freq=1.0)
            for q_ in range(4):
                _blob(m, "t_snow_pack", (-hw + w * (q_ + 0.5 + dr.uniform(-0.2, 0.2)) / 4, hd + 0.1, -0.06), (w / 8 * dr.uniform(1.1, 1.6), dr.uniform(0.5, 0.9), dr.uniform(0.3, 0.6)), 70 + q_ + seed, sub=2, rough=0.18, freq=1.0)
            for v_ in m.bm.verts:                                                  # nothing of it comes through into the room
                if v_ not in had and abs(v_.co.x) < hw - 0.02 and abs(v_.co.y) < hd - 0.02:
                    if hw - abs(v_.co.x) < hd - v_.co.y:
                        v_.co.x = math.copysign(hw - 0.02, v_.co.x)
                    else:
                        v_.co.y = hd - 0.02
        # chimney (homes only)
        cx = hw * 0.55 * (1 if seed % 2 else -1)
        if not store:
            m.box("t_brick", (cx, hd * 0.3, eave + rise * 0.6 + 0.8), (0.75, 0.75, rise * 1.2 + 1.2))
            m.box("t_brick", (cx, hd * 0.3, eave + rise * 1.2 + 1.45), (0.9, 0.9, 0.14))
        if store:
            # False front (B400): a tall flat facade above the awning that hides the house roof from the street and
            # carries the big name board (ShopSignBig, placed by make_world.py), with a cornice and a stepped top.
            fy, ft = -hd - 0.1, 0.16
            top = eave + 1.75
            m.box(wall, (0, fy, 3.3 + (top - 3.3) / 2), (w + 0.36, ft, top - 3.3))
            m.box(wall, (0, fy, top + 0.35), (w * 0.52, ft, 0.7))
            for wz, ww_, hh_, dp in ((top, w + 0.6, 0.2, 0.34), (top + 0.7, w * 0.52 + 0.3, 0.18, 0.32), (3.42, w + 0.44, 0.14, 0.24)):
                m.box("t_trim", (0, fy - 0.02, wz), (ww_, dp, hh_))
            m.box(accent, (0, fy - 0.03, top - 0.22), (w + 0.4, 0.2, 0.2))                 # painted band under the cornice
            for sx in (-1, 1):
                m.box("t_trim", (sx * (hw + 0.12), fy - 0.02, 3.3 + (top - 3.3) / 2), (0.22, 0.22, top - 3.3))
                for bx_ in (hw - 0.5, hw * 0.3):
                    m.box("t_trim", (sx * bx_, fy - 0.14, top - 0.2), (0.14, 0.22, 0.36))       # cornice brackets
                m.beam("t_timber", (sx * hw * 0.7, fy + 0.1, top - 0.6), (sx * hw * 0.7, fy + 2.3, eave + 0.9), 0.1)   # back stays
        # white trim: water table, frieze under the eaves, corner boards (no exposed timber frame)
        out = 0.03
        lowz = 0.28 if shop else 0.82
        for y in (-hd - out, hd + out):
            for z, t in ((lowz, 0.16), (eave - 0.12, 0.24)):
                if shop and z == lowz and y < 0:                                       # leave the doorway clear
                    for sx in (-1, 1):
                        seg = hw - DOOR_W / 2 - 0.1
                        m.box("t_trim", (sx * (DOOR_W / 2 + 0.1 + seg / 2), y, z), (seg, 0.08, t))
                    continue
                m.box("t_trim", (0, y, z), (w + 0.1, 0.08, t))
        for x in (-hw - out, hw + out):
            m.box("t_trim", (x, 0, lowz), (0.08, d + 0.1, 0.16))
            m.box("t_trim", (x, 0, eave - 0.12), (0.08, d + 0.1, 0.24))
        for x in (-hw, hw):
            for y in (-hd, hd):
                m.box("t_trim", (x, y, lowz + (eave - lowz) / 2), (0.2, 0.2, eave - lowz))

        def window(x, y, z, ww, wh, facing, shut=True, pane="t_glass"):
            """facing: -1 front (-Y), +1 back (+Y), 'x-' or 'x+' gable ends."""
            if facing in (-1, 1):
                yy = y + facing * 0.05
                m.box(pane, (x, yy, z), (ww, 0.04, wh))
                for dz in (-wh / 2, wh / 2):
                    m.box("t_trim", (x, yy + facing * 0.036, z + dz), (ww + 0.22, 0.1, 0.12))
                for dx in (-ww / 2, ww / 2):
                    m.box("t_trim", (x + dx, yy + facing * 0.03, z), (0.1, 0.1, wh + 0.2))
                m.box("t_trim", (x, yy + facing * 0.04, z), (0.05, 0.05, wh))
                m.box("t_trim", (x, yy + facing * 0.04, z + wh * 0.1), (ww, 0.05, 0.05))
                m.box("t_trim", (x, yy + facing * 0.1, z - wh / 2 - 0.08), (ww + 0.3, 0.18, 0.08))     # sill
                if snowy:
                    _blob(m, "t_snow_pack", (x, yy + facing * 0.11, z - wh / 2 - 0.05), (ww / 2 + 0.11, 0.085, 0.07), int(x * 9 + z * 5) + 300, sub=1, rough=0.14, freq=1.5)
                if shut and shutters:
                    for dx in (-1, 1):
                        _shutter(m, shutters, (x + dx * (ww / 2 + 0.28), yy + facing * 0.04, z), (0.48, 0.05, wh + 0.05), facing)
            else:
                sx = 1 if facing == 'x+' else -1
                xx = x + sx * 0.05
                m.box("t_glass", (xx, y, z), (0.04, ww, wh))
                for dz in (-wh / 2, wh / 2):
                    m.box("t_trim", (xx + sx * 0.036, y, z + dz), (0.1, ww + 0.22, 0.12))
                for dy in (-ww / 2, ww / 2):
                    m.box("t_trim", (xx + sx * 0.03, y + dy, z), (0.1, 0.1, wh + 0.2))
                m.box("t_trim", (xx + sx * 0.04, y, z), (0.05, 0.05, wh))                      # muntins and sill, as on the long sides
                m.box("t_trim", (xx + sx * 0.04, y, z + wh * 0.1), (0.05, ww, 0.05))
                m.box("t_trim", (xx + sx * 0.1, y, z - wh / 2 - 0.08), (0.18, ww + 0.3, 0.08))

        nwin = max(2, int(w / 2.6))
        xs = [-hw + (i + 0.5) * w / nwin for i in range(nwin)]
        door_i = nwin // 2
        for i, x in enumerate(xs):
            if not store:
                window(x, -hd, 4.35, 0.9, 1.25, -1)                                   # upper floor front
            window(x, hd, 4.35, 0.9, 1.25, 1)
            if i == door_i:
                continue
            if shop:
                window(x, -hd, 1.95, 2.0, 1.6, -1, shut=False, pane="t_pane")
            else:
                window(x, -hd, 2.0, 0.9, 1.2, -1)
            if not shop:
                window(x, hd, 2.0, 0.9, 1.2, 1)
        for x, f in ((-hw, 'x-'), (hw, 'x+')):
            if not shop:
                window(x, 0, 2.0, 0.8, 1.1, f)
            window(x, 0, eave + 0.8, 0.7, 0.9, f)
        if shop and not store:
            # B2063: a home's back and gable walls were blank below the upper floor, and its gable ends showed only
            # the attic window (Willowmere, realism audit 84%): windows on the ground floor at the back, two on each
            # floor of both gable ends, and gutters along both eaves with downspouts at the corners.
            for x in xs:
                window(x, hd, 1.75, 0.9, 1.3, 1)
            for x, f in ((-hw, 'x-'), (hw, 'x+')):
                for y in (-hd * 0.5, hd * 0.5):
                    window(x, y, 1.75, 0.9, 1.3, f)
                    window(x, y, 4.35, 0.9, 1.25, f)
        if shop and not store or store and not (city or adobe):       # B1984: the shops have them too, and a back door
            for sg in (-1, 1):
                yg = sg * (hd + 0.62)
                m.box("t_trim", (0, yg, eave - 0.33), (w + 0.9, 0.15, 0.14))                       # gutter
                m.box("t_trim", (0, yg + sg * 0.07, eave - 0.29), (w + 0.9, 0.02, 0.07))           # its lip
                zb = 0.36 if sg > 0 else 2.93                                                      # the front ones end on the porch roof
                for sx in (-1, 1):
                    x = sx * (hw - 0.3)
                    m.beam("t_trim", (x, yg - sg * 0.02, eave - 0.36), (x, sg * (hd + 0.1), eave - 0.92), 0.08)
                    m.box("t_trim", (x, sg * (hd + 0.1), (eave - 0.92 + zb) / 2), (0.08, 0.08, eave - 0.92 - zb))
                    for z in (zb + 0.5, eave - 1.3):
                        m.box("t_iron", (x, sg * (hd + 0.07), z), (0.11, 0.05, 0.03))                     # straps
                    if sg > 0:
                        m.beam("t_trim", (x, hd + 0.1, zb + 0.02), (x, hd + 0.42, 0.12), 0.08)         # kicked out at the foot
                        m.box("c_concrete", (x, hd + 0.62, 0.03), (0.3, 0.55, 0.06))                    # onto a splash block
        if store and not (city or adobe):
            for x, f in ((-hw, 'x-'), (hw, 'x+')):                                  # the rooms over the shop
                for y in (-hd * 0.42, hd * 0.42):
                    window(x, y, 4.35, 0.9, 1.25, f)
            _back_door(m, hw * 0.3, hd, cols)
        dx = xs[door_i]
        if not shop:
            # door with a stone step and a small canopy
            m.box("t_wood", (dx, -hd - 0.05, 0.75 + 1.15), (1.2, 0.08, 2.3))
            m.box("t_trim", (dx, -hd - 0.08, 0.75 + 2.35), (1.5, 0.14, 0.16))
            for s_ in (-1, 1):
                m.box("t_trim", (dx + s_ * 0.68, -hd - 0.08, 0.75 + 1.15), (0.14, 0.14, 2.4))
            m.box("c_concrete", (dx, -hd - 0.45, 0.62), (1.7, 0.8, 0.22))
            m.box("t_iron", (dx + 0.4, -hd - 0.1, 1.85), (0.05, 0.06, 0.05))
            return m.finish()
    # open doorway: frame, the door leaf swung in against the wall, a low stone step
    post = "t_wood_old" if adobe else "t_trim"
    m.box(post, (0, -hd - 0.08, FLOOR + DOOR_H + 0.08), (DOOR_W + 0.3, 0.14, 0.16))
    for s_ in (-1, 1):
        m.box(post, (s_ * (DOOR_W / 2 + 0.07), -hd - 0.08, FLOOR + DOOR_H / 2), (0.14, 0.14, DOOR_H))
    if not store or theme == "hotel":
        solid("t_wood", (-DOOR_W / 2 - 0.02, -hd + WT + 0.66, FLOOR + 1.15), (0.07, 1.3, 2.3))
    # a shop's doors are objects of their own that swing (WorldTown.ShutDoor.cs, B1910); one drawn here stood open, and you walked through it
    if not city:
        # boardwalk porch: plank deck (top at 0.09), four white posts and a shed roof under the sign
        pw, pd = w * 0.94, 1.6
        solid("t_wood", (0, -hd - pd / 2, -0.06), (pw, pd, 0.3))
        if adobe:                                                                  # a shade of peeled poles on the porch beam
            for k in range(15):
                m.cyl("t_wood_old" if k % 3 else "t_wood", (-(pw / 2) + pw * k / 14, -hd + 0.02, 2.95), 0.055, 1.8 + 0.06 * (k * 5 % 4), sides=6, rot=Matrix.Rotation(math.radians(90), 4, 'X'))
            for x, hh in ((-pw / 2 + 0.45, 0.55), (pw / 2 - 0.45, 0.8), (pw / 2 - 0.95, 0.35)):   # cactus in clay pots
                m.cyl("g_clay", (x, -hd - 0.45, 0.09), 0.16, 0.32, sides=12, r1=0.22)
                m.cyl("t_green", (x, -hd - 0.45, 0.38), 0.09, hh, sides=10, r1=0.075)
                if hh > 0.5:
                    m.cyl("t_green", (x + 0.17, -hd - 0.45, 0.38 + hh * 0.45), 0.05, hh * 0.4, sides=8, r1=0.04)
                    m.beam("t_green", (x, -hd - 0.45, 0.4 + hh * 0.45), (x + 0.17, -hd - 0.45, 0.42 + hh * 0.45), 0.07)
        elif not store:
            slope_ = math.radians(13)
            for k in range(6):                                                     # B1984: lapped courses on rafters, trim at the eave, brackets on the posts (it was one thin board on bare sticks)
                y_ = -hd - 0.75 + (k - 2.5) * 0.262
                m.box(roof, (0, y_, 3.04 + (y_ + hd + 0.75) * math.tan(slope_)), (pw + 0.3, 0.32, 0.035), rot=(slope_ - 0.07, 0, 0))
            if snowy:
                _snowsheet(m, lambda u, v: (Vector((u, -hd - 1.56 + v, 3.065 + (v - 0.81) * math.tan(slope_))), Vector((0, -math.sin(slope_), math.cos(slope_)))), pw + 0.34, 1.52, 0.17, seed + 50)
                _icicles(m, (-pw / 2, -hd - 1.59, 2.84), (pw / 2, -hd - 1.59, 2.84), seed * 7 + 3)
            m.box("t_trim", (0, -hd - 1.565, 2.82), (pw + 0.32, 0.03, 0.15))
            for k in range(9):
                x = (pw - 0.1) * (k / 8 - 0.5)
                m.beam("t_trim", (x, -hd - 0.02, 3.13), (x, -hd - 1.53, 2.785), 0.06, 0.1)
            for x in (-pw / 2 + 0.1, -1.7, 1.7, pw / 2 - 0.1):
                m.box(post, (x, -hd - 1.45, 0.19), (0.2, 0.2, 0.2))                 # each post's base and cap
                m.box(post, (x, -hd - 1.45, 2.3), (0.19, 0.19, 0.05))
                m.box(post, (x, -hd - 1.45, 2.66), (0.2, 0.2, 0.08))
                for sx in (-1, 1):
                    if abs(x + sx * 0.4) > pw / 2:
                        continue
                    arc = [(x + sx * (0.07 + 0.42 * (1 - math.cos(a))), -hd - 1.45, 2.30 + 0.42 * math.sin(a)) for a in (math.pi / 2 * q / 5 for q in range(6))]
                    for a_, b_ in zip(arc, arc[1:]):
                        m.beam(post, a_, b_, 0.05, 0.06)
                    m.cyl(post, (x + sx * 0.17, -hd - 1.475, 2.60), 0.05, 0.05, sides=10, rot=Matrix.Rotation(math.radians(-90), 4, 'X'))
        else:
            # striped canvas awning with a hanging valance, in the shop's own color
            ns = 2 * int((pw + 0.3) / 1.1) + 1
            sw = (pw + 0.3) / ns
            for k in range(ns):
                x = -(pw + 0.3) / 2 + (k + 0.5) * sw
                col_ = accent if k % 2 == 0 else "t_canvas"
                m.box(col_, (x, -hd - 0.75, 3.02), (sw, 1.6, 0.06), rot=(math.radians(-13), 0, 0))
                m.box(col_, (x, -hd - 1.54, 2.72), (sw, 0.03, 0.26))
            # goods out on the boardwalk, clear of the doorway (dressed shops get real ones from shop_goods.extras)
            gz = 0.09
            def crate(x, y, sz_=0.5, z=gz):
                m.box("t_wood_old", (x, y, z + sz_ / 2), (sz_ * 1.2, sz_, sz_))
                for dz_ in (0.08, sz_ - 0.08):
                    m.box("t_wood", (x, y - sz_ / 2 - 0.01, z + dz_), (sz_ * 1.2 + 0.02, 0.02, 0.07))
            def keg(x, y):
                m.cyl("t_wood", (x, y, gz), 0.27, 0.78, sides=12, r1=0.25)
                for z_ in (0.14, 0.62):
                    m.cyl("t_iron", (x, y, gz + z_), 0.285, 0.04, sides=12)
            def pot(x, y, r_=0.2):
                m.cyl("g_clay", (x, y, gz), r_ * 0.75, r_ * 1.5, sides=10, r1=r_)
                _blob(m, "t_green", (x, y, gz + r_ * 1.5 + r_ * 0.9), (r_ * 1.3, r_ * 1.3, r_ * 1.1), seed + x, sub=2, rough=0.35)
            xl, xr, yg = -pw / 2 + 0.75, pw / 2 - 0.75, -hd - 0.55
            if GOODS is not None and theme in shop_goods.THEMES:
                pass
            elif theme == "garden":
                for k, (x, y) in enumerate(((xl, yg), (xl + 0.55, yg - 0.35), (xr, yg), (xr - 0.55, yg - 0.3), (xl + 1.0, yg + 0.1))):
                    pot(x, y, 0.2 + 0.04 * (k % 2))
            elif theme in ("treats", "clothing"):
                crate(xl, yg); crate(xl, yg, 0.4, gz + 0.5); keg(xr, yg)
                m.box("t_wood", (xr - 1.1, yg + 0.1, gz + 0.45), (1.2, 0.4, 0.06))                  # bench
                seats_along(xr - 1.55, yg + 0.1, xr - 0.65, yg + 0.1, gz + 0.48, 0.0, -1.0, 0.4, 0.48, back=False)   # B1444
                for bx_ in (-0.5, 0.5):
                    m.box("t_wood_old", (xr - 1.1 + bx_, yg + 0.1, gz + 0.21), (0.07, 0.36, 0.42))
            else:
                keg(xl, yg); keg(xl + 0.62, yg - 0.2); crate(xr, yg, 0.55)
                m.box("g_tan", (xr - 0.75, yg, gz + 0.16), (0.7, 0.42, 0.32))                       # feed sacks
                m.box("g_tan", (xr - 0.7, yg, gz + 0.44), (0.66, 0.4, 0.24))
        m.box(post, (0, -hd - 1.45, 2.80), (pw + 0.2, 0.1, 0.18))                                   # fascia
        for x in (-pw / 2 + 0.1, -1.7, 1.7, pw / 2 - 0.1):
            solid(post, (x, -hd - 1.45, 0.09 + 1.31), (0.14, 0.14, 2.62))
    if room and city and city.get("lobby"):
        city["lobby"](m, w, d, solid, cols)       # B1091: the city hotel's lobby (build_city_shops.py)
    elif room:
        # a lived-in room instead of a shop floor (B212): table and chairs, bed, wardrobe, brick hearth, rug, shelf
        quilt = ("t_blue", "t_red", "t_green", "g_clay")[seed % 4]
        field, edge = (("t_rug_rust", "t_rug_blue"), ("t_rug_blue", "t_rug_rust"))[seed % 2]         # B2340: a woven rug with a border (it was one flat color)
        for k_, (mt_, rw, rl) in enumerate(((edge, 2.9, 1.9), ("g_cream", 2.6, 1.6), (field, 2.5, 1.5))):
            m.box(mt_, (0.2, -1.6, FLOOR + 0.008 + k_ * 0.004), (rw, rl, 0.016))
        tx, ty = -2.2, 0.9
        solid("t_wood", (tx, ty, FLOOR + 0.74), (1.6, 0.9, 0.06))                                    # table top
        for sx in (-1, 1):
            for sy in (-1, 1):
                m.box("t_wood_old", (tx + sx * 0.7, ty + sy * 0.36, FLOOR + 0.36), (0.07, 0.07, 0.72))
        for cx_, cy_, back in ((tx - 0.45, ty - 0.75, -1), (tx + 0.45, ty - 0.75, -1), (tx - 0.45, ty + 0.75, 1), (tx + 0.45, ty + 0.75, 1)):
            m.box("t_wood_old", (cx_, cy_, FLOOR + 0.44), (0.42, 0.42, 0.05))                        # chair seat
            for sx in (-1, 1):
                for sy in (-1, 1):
                    m.box("t_wood_old", (cx_ + sx * 0.18, cy_ + sy * 0.18, FLOOR + 0.21), (0.045, 0.045, 0.42))
            for sx in (-1, 1):                                                                       # chair back: posts and three rails (B2370: a slab)
                m.box("t_wood_old", (cx_ + sx * 0.19, cy_ + back * 0.2, FLOOR + 0.72), (0.04, 0.04, 0.52))
            for z_, h_ in ((0.94, 0.1), (0.78, 0.06), (0.63, 0.06)):
                m.box("t_wood_old", (cx_, cy_ + back * 0.2, FLOOR + z_), (0.36, 0.022, h_))
            seat_at(cx_, cy_ - back * 0.03, FLOOR + 0.465, 0.0, -back, 0.42, 0.42, 0.465)       # B1444: facing the table
        m.cyl("g_clay", (tx, ty, FLOOR + 0.77), 0.13, 0.1, sides=12, r1=0.16)                         # bowl
        m.cyl("g_cream", (tx + 0.45, ty + 0.1, FLOOR + 0.77), 0.05, 0.16, sides=10)                   # jug
        cols.append((tx, ty, FLOOR + 0.4, 1.7, 2.0, 0.8))
        bx, by = hw - WT - 0.75, hd - WT - 1.05                                                       # bed in the back corner
        solid("t_wood_old", (bx, by, FLOOR + 0.2), (1.4, 2.0, 0.4))
        m.box("g_cream", (bx, by, FLOOR + 0.47), (1.32, 1.92, 0.16))
        m.box(quilt, (bx, by - 0.3, FLOOR + 0.56), (1.36, 1.3, 0.06))
        for e in (-1, 1):
            _cushion(m, "t_white", (bx + e * 0.32, by + 0.7, FLOOR + 0.61), (0.58, 0.42, 0.17))       # B2370: stuffed pillows, a fold of sheet, a blanket at the foot
        m.box("t_white", (bx, by + 0.36, FLOOR + 0.575), (1.37, 0.24, 0.045))
        m.box("g_cream", (bx, by - 0.74, FLOOR + 0.6), (1.39, 0.34, 0.05))
        m.box("t_wood_old", (bx, by + 1.0, FLOOR + 0.55), (1.4, 0.06, 1.1))                           # headboard
        solid("t_wood_old", (-hw + WT + 0.35, hd - WT - 0.75, FLOOR + 1.0), (0.6, 1.2, 2.0))          # wardrobe
        m.box("t_wood", (-hw + WT + 0.66, hd - WT - 0.75, FLOOR + 1.0), (0.02, 0.02, 1.8))
        # brick hearth on the back wall with a dark firebox and a mantel
        hy = hd - WT - 0.3
        solid("t_brick", (-0.3, hy, FLOOR + 1.41), (1.7, 0.6, CEIL - FLOOR))
        m.box("c_dark", (-0.3, hy - 0.31, FLOOR + 0.45), (0.9, 0.04, 0.8))
        m.box("t_wood", (-0.3, hy - 0.36, FLOOR + 1.25), (1.9, 0.22, 0.07))
        m.cyl("g_gold", (-0.8, hy - 0.36, FLOOR + 1.29), 0.04, 0.2, sides=8)                          # candlestick
        del HOME_ART[:]
        if theme == "home":
            _home_room(m, hw, hd, seed, adobe, solid, cols, quilt)                                    # B2370
        # a low shelf with jars by the side wall, a bench by the door
        sx_ = hw - WT - 0.22
        solid("t_wood_old", (sx_, -1.6, FLOOR + 0.45), (0.4, 1.8, 0.9))
        for k_ in range(5):
            m.cyl(("g_clay", "g_cream", "g_tan")[k_ % 3], (sx_, -2.3 + k_ * 0.35, FLOOR + 0.9), 0.08, 0.2, sides=10)
        solid("t_wood", (-hw + WT + 0.3, -3.0, FLOOR + 0.24), (0.45, 1.5, 0.48))
    else:
        # counter across the room, shelves on the back and side walls
        cy = 2.3 + BK
        cx0, cx1, cret = lay.get("x0", -2.2), lay.get("x1", 2.2), lay.get("ret", 0)
        cmid, cw = (cx0 + cx1) / 2, cx1 - cx0
        front = lay.get("front", "t_wood_old")
        solid(front, (cmid, cy, FLOOR + 0.48), (cw, 0.62, 0.96))
        m.box("t_wood", (cmid, cy, FLOOR + 0.99), (cw + 0.3, 0.8, 0.06))
        _counter_front(m, cmid, cy - 0.31, cw, front)
        if cret:                                                                                       # L-shaped: a leg back toward the wall shelves
            rx = (cx0 + 0.31) if cret < 0 else (cx1 - 0.31)
            solid(front, (rx, cy + 0.31 + 0.85, FLOOR + 0.48), (0.62, 1.7, 0.96))
            m.box("t_wood", (rx, cy + 0.31 + 0.85, FLOOR + 0.99), (0.8, 1.76, 0.06))
        if GOODS is None or theme not in shop_goods.THEMES:                                            # dressed shops get a brass register from shop_goods
            m.box("t_iron", (cx0 + 0.55, cy, FLOOR + 1.12), (0.42, 0.36, 0.2))                         # till
            m.box("t_iron", (cx0 + 0.55, cy + 0.1, FLOOR + 1.28), (0.34, 0.1, 0.12))
        yb = hd - WT - 0.2
        def shelf(c0, c1, depth_dir):
            """Shelf unit between two floor points; returns [(point, along unit vector, usable length, board z)]."""
            a, b = Vector((c0[0], c0[1], 0)), Vector((c1[0], c1[1], 0))
            L = (b - a).length
            u = (b - a) / L
            mid = (a + b) / 2
            ang = math.atan2(u.y, u.x)
            for t in (0, 0.5, 1):
                pt = a + u * (L * t)
                m.box("t_wood_old", (pt.x, pt.y, FLOOR + 1.15), (0.06, 0.4, 2.3), rot=(0, 0, ang))
            rows = []
            n = Vector((-u.y, u.x, 0))                       # the board's front edge faces the room
            if n.dot(-mid) < 0:
                n = -n
            ntag = max(1, int(L / 0.55))
            for z in (0.35, 0.95, 1.5, 2.05):
                m.box("t_wood", (mid.x, mid.y, FLOOR + z), (L, 0.4, 0.04), rot=(0, 0, ang))
                rows.append((a, u, L, FLOOR + z + 0.02))
                if store:
                    # B511: little white price tags along the front edge of each shelf board
                    for k_ in range(ntag):
                        pt = a + u * (L * (k_ + 0.5) / ntag) + n * 0.203
                        m.box("t_white", (pt.x, pt.y, FLOOR + z - 0.005), (0.075, 0.006, 0.035), rot=(0, 0, ang))
            cols.append((mid.x, mid.y, FLOOR + 1.15, abs(u.x) * L + abs(u.y) * 0.4, abs(u.y) * L + abs(u.x) * 0.4, 2.3))
            return rows
        nook = lay.get("nook", 0)
        NX, NY = hw - 1.6, shop_goods.NOOK_Y + BK
        bx0 = -(hw - 0.6) if nook != -1 else -(NX - 0.12)               # back shelves stop at the stockroom wall
        bx1 = (hw - 0.6) if nook != 1 else NX - 0.12
        if nook:
            # B602: a stockroom walled off in the rear corner (the shop floor becomes L-shaped), with an open doorway
            # in its front wall and crates stacked inside
            wallm, wains = lay.get("wall", "t_plaster"), lay.get("wains", "t_wood_floor")
            hgt = CEIL - FLOOR
            zc = FLOOR + hgt / 2
            ylen = hd - WT - NY
            solid(wallm, (nook * NX, NY + ylen / 2, zc), (0.12, ylen, hgt))                               # long wall
            xo = hw - WT                                                                                  # outer wall face
            dw = 0.86                                                                                     # doorway beside the outer wall
            seg = xo - NX - dw
            solid(wallm, (nook * (NX + seg / 2), NY, zc), (seg + 0.12, 0.12, hgt))
            m.box(wallm, (nook * (xo - dw / 2), NY, FLOOR + 2.05 + (hgt - 2.05) / 2), (dw, 0.12, hgt - 2.05))
            m.box("t_trim", (nook * (xo - dw), NY - 0.07, FLOOR + 1.03), (0.07, 0.03, 2.06))
            m.box("t_trim", (nook * (xo - dw / 2), NY - 0.07, FLOOR + 2.09), (dw + 0.07, 0.03, 0.07))
            if wains:
                m.box(wains, (nook * (NX - 0.066), NY + ylen / 2, FLOOR + 0.5), (0.012, ylen, 1.0))
                m.box("t_trim", (nook * (NX - 0.08), NY + ylen / 2, FLOOR + 1.0), (0.04, ylen, 0.05))
                m.box(wains, (nook * (NX + seg / 2), NY - 0.066, FLOOR + 0.5), (seg + 0.12, 0.012, 1.0))
            m.box("t_trim", (nook * (NX - 0.075), NY + ylen / 2, FLOOR + 0.07), (0.03, ylen, 0.14))
            for k_, (cx_, cy_, cs_) in enumerate([(0.75, 3.2 + BK, 0.7), (0.72, 2.3 + BK, 0.55), (0.75, 3.2 + BK, 0.5)]):   # crates inside
                zb = FLOOR + (cs_ / 2 if k_ < 2 else 0.7 + cs_ / 2)
                solid("t_wood_old", (nook * (NX + cx_), cy_, zb), (cs_, cs_, cs_)) if k_ < 2 else \
                    m.box("t_wood", (nook * (NX + cx_), cy_, zb), (cs_, cs_, cs_), rot=(0, 0, 0.3))
        if lay.get("back") == "split":
            # two shelf units with the back-room door between them, behind the shopkeeper
            rows = shelf((bx0, yb), (-0.8, yb), 1) + shelf((0.8, yb), (bx1, yb), 1)
            yw = hd - WT
            m.box("t_trim", (0, yw - 0.02, FLOOR + 1.04), (1.16, 0.04, 2.08))
            m.box("t_wood_old", (0, yw - 0.035, FLOOR + 1.0), (0.96, 0.04, 2.0))
            m.cyl("t_iron", (0.36, yw - 0.06, FLOOR + 1.0), 0.03, 0.05, sides=8, rot=Matrix.Rotation(math.pi / 2, 4, 'X'))
        else:
            rows = shelf((bx0, yb), (bx1, yb), 1)
        dressed = GOODS is not None and theme in shop_goods.THEMES
        if not dressed or shop_goods.wants_side_shelves(theme):     # tack, clothing, farrier hang goods on the walls
            side = lay.get("side", "long")
            for sx in (-1, 1):
                if side == "one" and sx != lay.get("one_side", 1):
                    solid("t_wood_old", (sx * (hw - WT - 0.24), 0.2, FLOOR + 0.45), (0.42, 1.6, 0.06))   # a bench on the bare wall
                    seats_along(sx * (hw - WT - 0.2), -0.5, sx * (hw - WT - 0.2), 0.9, FLOOR + 0.48, -sx, 0.0, 0.42, 0.48)   # B1444
                    for by in (-0.7, 0.7):
                        m.box("t_wood_old", (sx * (hw - WT - 0.24), 0.2 + by, FLOOR + 0.21), (0.36, 0.06, 0.42))
                    continue
                y0 = 0.3 if side == "short" else -2.2
                if sx == nook:
                    # along the stockroom wall, and (when the shelves run long) on the outer wall in front of it
                    rows += shelf((sx * (NX - 0.26), NY + 0.35), (sx * (NX - 0.26), 3.6 + BK), sx)
                    if side != "short":
                        rows += shelf((sx * (hw - WT - 0.2), -2.2), (sx * (hw - WT - 0.2), NY - 0.75), sx)
                    continue
                rows += shelf((sx * (hw - WT - 0.2), y0), (sx * (hw - WT - 0.2), 3.6 + BK), sx)
            sv = lay.get("stove", 0)
            if sv and sv != nook:
                # a cast-iron stove on a stone pad against the bare wall, its pipe up through the ceiling
                px, py = sv * (hw - WT - 0.5), -1.5
                m.box("t_stone", (px, py, FLOOR + 0.03), (0.9, 0.9, 0.06))
                cols.append((px, py, FLOOR + 0.55, 0.56, 0.56, 1.1))
                m.cyl("t_iron", (px, py, FLOOR + 0.18), 0.25, 0.62, sides=12)
                m.cyl("t_iron", (px, py, FLOOR + 0.8), 0.27, 0.05, sides=12)
                m.cyl("t_iron", (px, py, FLOOR + 0.85), 0.07, CEIL - FLOOR - 0.85, sides=8)
                for lx_ in (-0.17, 0.17):
                    for ly_ in (-0.17, 0.17):
                        m.box("t_iron", (px + lx_, py + ly_, FLOOR + 0.12), (0.04, 0.04, 0.14))
        if city and city.get("aisles"):
            rows += city["aisles"](m, w, d, BK, cols, theme)    # B1090: shelf aisles in a city supermarket
        if dressed:
            # B511: what the shop really sells, from the shared goods library (one material, one atlas)
            shop_goods.SEAT = seat_at
            LAST_GOODS = shop_goods.dress(GOODS, theme, rows, hw, hd, seed, cols, FLOOR, WT, CEIL).finish(name + "_Goods")
            if shop_goods.STOCK is not None:                    # B1508: the garden center's plants, with their own materials
                LAST_STOCK, shop_goods.STOCK = shop_goods.STOCK.finish(name + "_Plants_Goods"), None
        else:
            stock_shop(m, theme if theme in ("garden", "sales", "breeding", "treats", "tack", "clothing", "equipment") else "garden",
                       rows, hw, hd, seed, cols)
    if store and theme != "hotel" and layout is not None and layout % 2 == 0:
        # B511: a ceiling fan in the middle of the ceiling in every other shop: iron rod and hub, four wooden blades
        fx, fy, fz = 0.0, -1.3, 2.58
        ftop = CEIL                                                                                 # rod up to the ceiling, between the beams
        m.box("t_iron", (fx, fy, (fz + ftop) / 2), (0.03, 0.03, ftop - fz))
        m.cyl("t_iron", (fx, fy, fz - 0.07), 0.09, 0.12, sides=12)
        m.cyl("lamp_bulb", (fx, fy, fz - 0.13), 0.07, 0.06, sides=10, r1=0.05)
        for kb in range(4):
            ab = math.radians(22 + 90 * kb)
            m.box("t_iron", (fx + math.cos(ab) * 0.16, fy + math.sin(ab) * 0.16, fz - 0.01), (0.2, 0.035, 0.012), rot=(0, 0, ab))
            m.box("t_wood", (fx + math.cos(ab) * 0.5, fy + math.sin(ab) * 0.5, fz - 0.01), (0.52, 0.13, 0.012), rot=(math.radians(9), 0, ab))
    if store:
        # B511: two enamel pendant lamps hung from the side beams, over the display tables and out of the view of
        # the trade board from the door (WorldTown puts a downward spot light in each)
        for px_, py_ in PENDANTS:
            m.box("t_iron", (px_, py_, (CEIL + 2.42) / 2), (0.015, 0.015, CEIL - 2.42))                 # cord from the ceiling
            m.cyl(lay.get("shade", "t_green"), (px_, py_, 2.27), 0.26, 0.16, sides=24, r1=0.06)          # enamel shade
            m.cyl("t_white", (px_, py_, 2.262), 0.27, 0.012, sides=24)                                    # rolled white rim
            m.cyl("lamp_bulb", (px_, py_, 2.255), 0.235, 0.008, sides=24)                                 # lit inside of the shade
            m.cyl("t_iron", (px_, py_, 2.42), 0.04, 0.04, sides=8)
            m.cyl("lamp_bulb", (px_, py_, 2.2), 0.055, 0.09, sides=10, r1=0.04)
    else:
        # a lantern under the middle beam
        m.box("t_iron", (0, -0.6, CEIL - 0.35), (0.03, 0.03, 0.4))
        m.cyl("g_cream", (0, -0.6, CEIL - 0.76), 0.24, 0.24, sides=24, r1=0.15)                       # B2370: a cloth shade (it was a white block)
    if store and theme != "hotel":
        # B511 wear: a soft trail of foot traffic on the floor from the door to the counter (see-through decal)
        y0, y1 = -hd + WT + 0.02, 2.3 + BK - 0.33
        m.poly("t_floor_wear", [(-1.05, y0, FLOOR + 0.006), (1.05, y0, FLOOR + 0.006), (1.05, y1, FLOOR + 0.006), (-1.05, y1, FLOOR + 0.006)])
        # and boot scuffs along the foot of the counter front, fading out by knee height
        kx0, kx1, ky = lay.get("x0", -2.2), lay.get("x1", 2.2), 2.3 + BK - 0.341
        m.poly("t_floor_wear", [(kx0, ky, FLOOR + 0.01), (kx1, ky, FLOOR + 0.01), (kx1, ky, FLOOR + 0.5), (kx0, ky, FLOOR + 0.5)])
    if shop:                                    # shade in the corners and under the furniture, as in the city's halls (B2340)
        inner = [(-hw + WT, hw - WT, -hd + WT, hd - WT, FLOOR, CEIL)]
        del room_finish.CORNER[:]               # no shade along the front wall: it is mostly window
        room_finish.room_corners(m, *inner[0][:4], FLOOR - 0.028, CEIL, skin=0.06, edges="new", drop=0.042)
        room_finish.floor_shade(m, name, [(*inner[0][:4], FLOOR - 0.045, CEIL)])
    ob = m.finish()
    if theme == "home":
        _home_art_uvs(ob)
    if shop:
        room_finish.corner_uvs(ob)
        # counters, tables and shelves take one grain along each piece; the wainscot keeps its boards
        room_finish.joinery(ob, name, inner, lambda lo, hi: hi[2] - lo[2] > 0.5 and max(hi[0] - lo[0], hi[1] - lo[1]) > 3.0)
    if store and theme != "hotel":
        me_ = ob.data
        wi = [i for i, mt in enumerate(me_.materials) if mt.name == "t_floor_wear"]
        for p_ in me_.polygons:
            if p_.material_index in wi:
                upright = abs(p_.normal.z) < 0.5
                if (p_.normal.y > 0) if upright else (p_.normal.z < 0):
                    p_.flip()
                for li in p_.loop_indices:
                    c_ = me_.vertices[me_.loops[li].vertex_index].co
                    # the texture is strongest along its middle (u 0.5) and fades to the sides: floor trail across u,
                    # counter scuffs from the middle (foot of the counter) to the edge (knee height)
                    me_.uv_layers.active.data[li].uv = (0.5 + 0.5 * (c_.z - FLOOR) / 0.5, 0.05 + 0.15 * (c_.x - kx0) / (kx1 - kx0)) \
                        if upright else ((c_.x + 1.05) / 2.1, (c_.y - y0) / (y1 - y0))
    if shop:                                    # every stool, chest and table in here is solid (B1908)
        solid_furniture.add(name, shop_parts(ob), cols, w, d, FLOOR, (0.0, hd - 1.55))
    if BK:
        # built centered on the room; slide it back so the front wall, door and porch stay where every shop has them
        for o in shop_parts(ob):
            for v in o.data.vertices:
                v.co.y += BK
        cols = [(c[0], c[1] + BK) + tuple(c[2:]) for c in cols]
        _SEAT_LOG[seat0:] = [(t[0], t[1] + BK) + tuple(t[2:]) for t in _SEAT_LOG[seat0:]]
    return ob, cols


def _padding(m, mat, c, size):
    """Upholstery: a box whose every edge and corner is rounded (B2456)."""
    w, d, h = size
    r = 0.47 * min(size)
    loops = []
    for a, zc in ((-60, -1), (0, -1), (0, 1), (60, 1)):
        rr, zz = max(0.004, r * math.cos(math.radians(a))), zc * (h / 2 - r) + r * math.sin(math.radians(a))
        loops.append([m.bm.verts.new((c[0] + sx * (w / 2 - r) + rr * math.cos(t), c[1] + sy * (d / 2 - r) + rr * math.sin(t), c[2] + zz))
                      for q, (sx, sy) in enumerate(((1, 1), (-1, 1), (-1, -1), (1, -1))) for t in (math.radians(90 * q + 45 * j) for j in range(3))])
    slot, n = m.slot(mat), len(loops[0])
    for q, smooth in [(loops[0][::-1], False), (loops[-1], False)] + [((lo[i], lo[(i + 1) % n], hi[(i + 1) % n], hi[i]), True)
                                                                      for lo, hi in zip(loops, loops[1:]) for i in range(n)]:
        f = m.bm.faces.new(q)
        f.material_index, f.smooth = slot, smooth
        f.normal_update()


def _counter_front(m, x, y, w, paint, h=0.96):
    """A joiner's front on a shop counter facing -y (B2456: it was one bare sheet): a dark toe, stiles and rails, and raised panels with
    sloping edges between them, so that the light picks out each one. y = the counter's face, paint = the counter's own material."""
    frame = "t_wood_old" if paint == "t_wood" else paint
    panel = "t_wood" if paint == "t_wood_old" else paint
    z = FLOOR
    m.box("g_black", (x, y - 0.004, z + 0.045), (w, 0.01, 0.09))
    m.box(frame, (x, y - 0.014, z + 0.15), (w, 0.028, 0.12))                                  # the rails
    m.box(frame, (x, y - 0.014, z + h - 0.055), (w, 0.028, 0.11))
    m.box("t_wood", (x, y - 0.024, z + h - 0.014), (w + 0.04, 0.05, 0.028))                   # a molding under the top
    n = max(3, round(w / 0.72))
    step = (w - 0.09) / n
    for k in range(n + 1):
        m.box(frame, (x - w / 2 + 0.045 + k * step, y - 0.014, z + (0.21 + h - 0.11) / 2), (0.09, 0.028, h - 0.32))
    slot = m.slot(panel)
    for k in range(n):
        u, a, z0, z1 = x - w / 2 + 0.045 + (k + 0.5) * step, (step - 0.09) / 2 - 0.018, z + 0.228, z + h - 0.128
        out = [(u - a, z0), (u + a, z0), (u + a, z1), (u - a, z1)]
        e = 0.055
        inn = [(u - a + e, z0 + e), (u + a - e, z0 + e), (u + a - e, z1 - e), (u - a + e, z1 - e)]
        loops = [[m.bm.verts.new((px, yy, pz)) for px, pz in lp] for lp, yy in ((out, y + 0.004), (out, y - 0.003), (inn, y - 0.024))]
        faces = [loops[0][::-1], loops[2]] + [[lo[i], lo[(i + 1) % 4], hi[(i + 1) % 4], hi[i]] for lo, hi in zip(loops, loops[1:]) for i in range(4)]
        for q in faces:
            f = m.bm.faces.new(q)
            f.material_index = slot
            f.normal_update()
        m.box("g_black", (u, y - 0.001, (z0 + z1) / 2), (2 * a + 0.036, 0.003, z1 - z0 + 0.036))        # the dark joint round the panel


HOME_ART = []     # (x, y, z, tile of town_art_diff) of each picture in the home being built


def _home_picture(m, x, y, z, w, h, tile, axis, sgn, frame="t_wood_old"):
    """A framed picture on a home's wall (B2370). axis 'x' hangs on a wall along x, sgn is the way it faces."""
    if axis == 'x':
        m.box(frame, (x, y + sgn * 0.02, z), (w + 0.1, 0.04, h + 0.1))
        m.box("t_art", (x, y + sgn * 0.045, z), (w, 0.012, h))
    else:
        m.box(frame, (x + sgn * 0.02, y, z), (0.04, w + 0.1, h + 0.1))
        m.box("t_art", (x + sgn * 0.045, y, z), (0.012, w, h))
    HOME_ART.append((x, y, z, tile))


def _home_art_uvs(ob):
    """Each picture shows its own square of the painting atlas, cropped to its shape (as build_landmarks.fix_posters)."""
    me = ob.data
    ids = [i for i, mm in enumerate(me.materials) if mm and mm.name == "t_art"]
    if not ids or not HOME_ART:
        return
    uvl = me.uv_layers.active.data
    for p in me.polygons:
        if p.material_index != ids[0]:
            continue
        n, vs = p.normal, [me.vertices[me.loops[li].vertex_index].co for li in p.loop_indices]
        tile = min(HOME_ART, key=lambda q: (Vector(q[:3]) - p.center).length)[3]
        us, zs = [-n.y * v.x + n.x * v.y for v in vs], [v.z for v in vs]
        wide, tall = max(us) - min(us), max(zs) - min(zs)
        for li, u, zz in zip(p.loop_indices, us, zs):
            if wide < 0.05 or tall < 0.05:
                uvl[li].uv = (0.8, 0.1)                                   # its edges are dark
                continue
            a, b = (u - min(us)) / wide, (zz - min(zs)) / tall
            a, b = (a, 0.5 + (b - 0.5) * tall / wide) if wide >= tall else (0.5 + (a - 0.5) * wide / tall, b)
            row, col = divmod(tile, 4)
            uvl[li].uv = ((col + 0.004 + a * 0.992) / 4, (3 - row + 0.004 + b * 0.992) / 4)


def _home_window(m, x, y, axis, sgn, cloth, ww=0.9, wh=1.3, z=1.75):
    """The room side of a home's window (B2370: the walls had windows outside and were blank inside): a painted casing, panes, a sill,
    and a pair of gathered curtains on a rod. axis and sgn as in _home_picture."""
    def b(mat, a_, o_, z_, sa, so, sz):
        m.box(mat, (x + a_, y + sgn * o_, z_) if axis == 'x' else (x + sgn * o_, y + a_, z_), (sa, so, sz) if axis == 'x' else (so, sa, sz))
    b("t_glass", 0, 0.012, z, ww, 0.016, wh)
    for e in (-1, 1):
        b("t_trim", e * (ww / 2 + 0.05), 0.02, z, 0.1, 0.04, wh + 0.2)
    b("t_trim", 0, 0.02, z + wh / 2 + 0.05, ww + 0.2, 0.04, 0.1)
    b("t_trim", 0, 0.03, z, ww, 0.022, 0.05)
    b("t_trim", 0, 0.028, z, 0.035, 0.018, wh)
    b("t_trim", 0, 0.06, z - wh / 2 - 0.02, ww + 0.34, 0.12, 0.04)
    b("t_trim", 0, 0.02, z - wh / 2 - 0.09, ww + 0.2, 0.03, 0.09)
    zr = z + wh / 2 + 0.16
    b("t_wood_old", 0, 0.11, zr, ww + 0.66, 0.026, 0.026)
    for e in (-1, 1):
        b("t_wood_old", e * (ww / 2 + 0.34), 0.11, zr, 0.05, 0.05, 0.05)
        b("t_wood_old", e * (ww / 2 + 0.24), 0.06, zr, 0.025, 0.1, 0.025)
        for k in range(5):                                               # folds: close together at the rod, wider at the hem
            a_ = e * (ww / 2 + 0.24 - k * 0.062)
            o_ = 0.1 + 0.018 * (k % 2)
            m.cyl(cloth, (x + a_, y + sgn * o_, z - wh / 2 - 0.16) if axis == 'x' else (x + sgn * o_, y + a_, z - wh / 2 - 0.16), 0.042, wh + 0.31, sides=8, r1=0.03)


def _home_armchair(m, x, y, rot, mat):
    """A stuffed armchair on turned feet with a knitted cushion, facing local -y (B2370)."""
    R = Matrix.Rotation(rot, 4, 'Z')
    def at(u, v, w_):
        q = R @ Vector((u, v, 0))
        return (x + q.x, y + q.y, FLOOR + w_)
    m.box(mat, at(0, 0.02, 0.24), (0.66, 0.66, 0.2), rot=(0, 0, rot))
    _cushion(m, mat, at(0, -0.05, 0.42), (0.58, 0.64, 0.2), rot=R)
    _cushion(m, mat, at(0, 0.3, 0.68), (0.74, 0.72, 0.24), rot=R @ Matrix.Rotation(math.radians(78), 4, 'X'))
    for e in (-1, 1):
        _cushion(m, mat, at(e * 0.37, -0.02, 0.46), (0.2, 0.74, 0.34), rot=R)
        for v in (-0.26, 0.28):
            m.cyl("t_wood_old", at(e * 0.28, v, 0.0), 0.022, 0.15, sides=8, r1=0.032)
    _cushion(m, "g_cream", at(0.08, 0.13, 0.64), (0.38, 0.36, 0.13), rot=R @ Matrix.Rotation(math.radians(72), 4, 'X') @ Matrix.Rotation(0.2, 4, 'Z'))
    f = R @ Vector((0, -1, 0))
    seat_at(at(0, -0.08, 0)[0], at(0, -0.08, 0)[1], FLOOR + 0.5, f.x, f.y, 0.55, 0.5, 0.5)


def _home_room(m, hw, hd, seed, adobe, solid, cols, quilt):
    """What makes a village home lived in (B2370: bare walls round four sticks of furniture): curtained windows where the outside has them,
    pictures, a dresser of plates, an armchair and a log basket by the hearth, and a kettle, clock and plates on the mantel."""
    xl, xr, yb = -hw + WT + 0.012, hw - WT - 0.012, hd - WT - 0.012
    cloth = "g_cream" if seed % 8 in (1, 3, 4, 7) or adobe else ("t_wall_blue", "t_wall_sage")[seed // 2 % 2]
    for wx, e in ((xl, 1), (xr, -1)):
        for wy in ((-hd * 0.45, hd * 0.3) if adobe else (-hd * 0.5, hd * 0.5)):       # as adobe_shell and house() cut them outside
            _home_window(m, wx, wy, 'y', e, cloth, *((0.85, 1.05, 2.0) if adobe else ()))
    _home_window(m, -2.72 if not adobe else -2.5, yb, 'x', -1, cloth, ww=0.8)
    _home_window(m, 2.95, yb, 'x', -1, cloth, ww=0.8, wh=1.05 if adobe else 1.1, z=2.0 if adobe else 1.9)     # over the bed's headboard
    # the dresser on the left wall: a cupboard with two doors, and two shelves of plates and cups over it
    dx, dy = xl + 0.24, -0.36 if adobe else 0.35
    solid("t_wood_old", (dx, dy, FLOOR + 0.44), (0.46, 1.5, 0.86))
    m.box("t_wood", (dx + 0.01, dy, FLOOR + 0.89), (0.52, 1.58, 0.045))
    for e in (-1, 1):
        m.box("t_wood", (dx + 0.236, dy + e * 0.36, FLOOR + 0.36), (0.02, 0.62, 0.56))
        m.box("t_wood_old", (dx + 0.248, dy + e * 0.36, FLOOR + 0.36), (0.012, 0.44, 0.38))
        m.box("t_wood", (dx + 0.236, dy + e * 0.36, FLOOR + 0.75), (0.02, 0.62, 0.14))
        for z_ in (0.42, 0.75):
            m.cyl("g_gold", (dx + 0.262, dy + e * (0.13 if z_ < 0.5 else 0.36), FLOOR + z_ - 0.012), 0.014, 0.024, sides=8)
        m.box("t_wood_old", (dx - 0.1, dy + e * 0.74, FLOOR + 1.4), (0.24, 0.035, 1.0))
    m.box("t_wood_old", (dx - 0.215, dy, FLOOR + 1.4), (0.02, 1.48, 1.0))
    m.box("t_wood", (dx - 0.08, dy, FLOOR + 1.92), (0.32, 1.62, 0.05))
    for k, z_ in enumerate((1.24, 1.58)):
        m.box("t_wood", (dx - 0.1, dy, FLOOR + z_), (0.24, 1.45, 0.03))
        for q in range(5):
            py = dy - 0.56 + q * 0.28
            mt = ("t_white", "g_cream", "t_blue", "t_white")[(q + k + seed) % 4]
            m.cyl(mt, (dx - 0.17, py, FLOOR + z_ + 0.135), 0.115, 0.014, sides=20, rot=Matrix.Rotation(math.radians(80), 4, 'Y'))
            m.cyl("g_cream" if mt == "t_blue" else "t_wall_blue", (dx - 0.155, py, FLOOR + z_ + 0.138), 0.07, 0.006, sides=16, rot=Matrix.Rotation(math.radians(80), 4, 'Y'))
    for q in range(4):                                                    # jars, a bread box and a bowl of apples on the top
        m.cyl(("g_clay", "g_cream", "g_tan", "t_white")[q], (dx - 0.02, dy - 0.6 + q * 0.17, FLOOR + 0.912), 0.06 - 0.006 * q, 0.2 - 0.025 * q, sides=14, r1=0.05 - 0.006 * q)
        m.cyl("t_wood_old", (dx - 0.02, dy - 0.6 + q * 0.17, FLOOR + 1.112 - 0.025 * q), 0.048 - 0.006 * q, 0.02, sides=12)
    m.cyl("g_cream", (dx + 0.02, dy + 0.42, FLOOR + 0.912), 0.08, 0.08, sides=18, r1=0.15)
    for q in range(6):
        a_ = q * 1.05
        _cushion(m, ("t_red", "t_red", "t_green")[q % 3], (dx + 0.02 + 0.075 * math.cos(a_), dy + 0.42 + 0.075 * math.sin(a_), FLOOR + 1.0), (0.085, 0.085, 0.08), nu=10, nv=6)
    # pictures: over the mantel, beside the bed and over the low shelf
    L, O = (0, 1, 2, 3, 4), (8, 9, 10, 11)
    _home_picture(m, -0.3, yb - 0.6, 2.22, 1.0, 0.72, L[seed % 5], 'x', -1, "g_gold" if seed % 2 else "t_wood_old")
    _home_picture(m, xr, -0.05 if adobe else 0.15, 1.78, 0.62, 0.5, O[seed % 4], 'y', -1)
    _home_picture(m, xr, -0.85 if adobe else -0.75, 1.72, 0.42, 0.52, (5, 6, 7)[seed % 3], 'y', -1)
    if not adobe:
        _home_picture(m, xl, -1.22, 1.82, 0.74, 0.56, L[(seed + 2) % 5], 'y', 1)
    # the hearth: a slab, logs on irons in the firebox, a basket of logs, and things on the mantel
    hy = hd - WT - 0.3
    m.box("t_brick", (-0.3, hy - 0.52, FLOOR + 0.03), (1.7, 0.44, 0.06))
    for k, (u, z_, r_) in enumerate(((-0.16, 0.15, 0.06), (0.1, 0.16, 0.055), (-0.02, 0.26, 0.05))):
        _tube(m, ("t_wood_old", "t_timber", "t_wood")[k], [(-0.66 + 0.03 * k, hy - 0.43 + u * 0.5, FLOOR + z_), (-0.3, hy - 0.43 + u * 0.35, FLOOR + z_ + 0.01), (0.05 - 0.03 * k, hy - 0.43 + u * 0.5, FLOOR + z_)], r_, sides=10)
    for e in (-1, 1):
        m.box("g_black", (-0.3 + e * 0.24, hy - 0.46, FLOOR + 0.085), (0.03, 0.26, 0.03))
        m.cyl("g_black", (-0.3 + e * 0.24, hy - 0.57, FLOOR + 0.06), 0.014, 0.3, sides=8)
    m.cyl("g_tan", (-1.48, hy + 0.0, FLOOR), 0.2, 0.3, sides=18, r1=0.25)
    for k in range(5):
        a_ = 1.3 * k
        m.cyl("t_wood_old", (-1.48 + 0.1 * math.cos(a_), hy + 0.1 * math.sin(a_), FLOOR + 0.06), 0.045, 0.42 + 0.04 * (k % 3), sides=8)
    m.cyl("g_gold", (0.35, hy - 0.36, FLOOR + 1.285), 0.032, 0.016, sides=12)
    m.cyl("g_gold", (0.35, hy - 0.36, FLOOR + 1.3), 0.012, 0.16, sides=8)
    m.cyl("g_cream", (0.35, hy - 0.36, FLOOR + 1.46), 0.014, 0.13, sides=8)
    m.cyl("g_cream", (-0.8, hy - 0.36, FLOOR + 1.49), 0.014, 0.13, sides=8)
    m.box("t_wood_old", (-0.3, hy - 0.37, FLOOR + 1.385), (0.24, 0.1, 0.2))           # the mantel clock
    m.cyl("t_wood_old", (-0.3, hy - 0.32, FLOOR + 1.485), 0.12, 0.1, sides=20, rot=Matrix.Rotation(math.radians(90), 4, 'X'))
    m.cyl("t_white", (-0.3, hy - 0.42, FLOOR + 1.44), 0.075, 0.006, sides=20, rot=Matrix.Rotation(math.radians(90), 4, 'X'))
    m.box("g_black", (-0.3, hy - 0.4285, FLOOR + 1.46), (0.008, 0.003, 0.05))
    m.box("g_black", (-0.28, hy - 0.4285, FLOOR + 1.44), (0.045, 0.003, 0.008))
    # an armchair turned to the fire, and a small table with a book and a mug
    ax_, ay_ = 1.5, 2.35
    _home_armchair(m, ax_, ay_, math.pi - 0.75, ("g_leather", "g_tan")[seed % 2])
    cols.append((ax_, ay_, FLOOR + 0.4, 0.85, 0.85, 0.8))
    m.cyl("t_wood", (0.78, 1.75, FLOOR + 0.5), 0.23, 0.03, sides=20)
    m.cyl("t_wood_old", (0.78, 1.75, FLOOR + 0.03), 0.025, 0.47, sides=10)
    m.cyl("t_wood_old", (0.78, 1.75, FLOOR), 0.15, 0.03, sides=16)
    cols.append((0.78, 1.75, FLOOR + 0.26, 0.4, 0.4, 0.52))
    m.box("t_blue" if seed % 2 else "t_red", (0.74, 1.72, FLOOR + 0.548), (0.16, 0.22, 0.035), rot=(0, 0, 0.3))
    m.cyl("t_white", (0.9, 1.86, FLOOR + 0.53), 0.036, 0.085, sides=14)


def _back_door(m, x, hd, cols):
    """A shop's locked delivery door in its back wall, with a stone step, a small roof, a lamp, a transom window and the
    electric meter. The back was one blank wall under the upper windows (B1984)."""
    f = hd + 0.03
    m.box("t_trim", (x, f, 1.2), (1.14, 0.06, 2.36))                                 # casing
    m.box("t_wood_old", (x, f + 0.02, 1.1), (0.94, 0.06, 2.06))                      # the door: planks, rails and a brace
    for k in range(5):
        m.box("t_wood_old", (x - 0.37 + k * 0.185, f + 0.052, 1.1), (0.176, 0.016, 2.04))
    for z in (0.35, 1.1, 1.9):
        m.box("t_wood_old", (x, f + 0.07, z), (0.92, 0.03, 0.14))
    m.beam("t_wood_old", (x - 0.38, f + 0.066, 0.42), (x + 0.38, f + 0.066, 1.04), 0.03, 0.12)
    for z in (0.35, 1.9):
        m.box("t_iron", (x - 0.26, f + 0.088, z), (0.4, 0.01, 0.045))                # strap hinges
    m.box("t_iron", (x + 0.38, f + 0.085, 1.16), (0.05, 0.016, 0.2))                 # latch plate and pull
    m.beam("t_iron", (x + 0.38, f + 0.13, 1.1), (x + 0.38, f + 0.13, 1.24), 0.02)
    for z in (1.1, 1.24):
        m.beam("t_iron", (x + 0.38, f + 0.08, z), (x + 0.38, f + 0.135, z), 0.018)
    m.box("c_concrete", (x, hd + 0.42, 0.02), (1.5, 0.78, 0.12))                     # step, 8 cm
    cols.append((x, hd + 0.42, 0.02, 1.5, 0.78, 0.12))
    sl = math.radians(20)                                                            # a little roof on two brackets
    m.box("t_trim", (x, hd + 0.4, 2.66), (1.6, 0.84, 0.05), rot=(-sl, 0, 0))
    for k in range(3):
        m.box("t_roof_brown", (x, hd + 0.15 + k * 0.27, 2.79 - k * 0.27 * math.tan(sl)), (1.68, 0.32, 0.03), rot=(-sl + 0.07, 0, 0))
    for s_ in (-1, 1):
        m.beam("t_trim", (x + s_ * 0.68, hd + 0.04, 2.1), (x + s_ * 0.68, hd + 0.62, 2.52), 0.06)
        m.box("t_trim", (x + s_ * 0.68, hd + 0.04, 2.38), (0.07, 0.06, 0.72))
    lx = x - 0.95                                                                    # barn lamp
    m.beam("t_iron", (lx, hd, 2.05), (lx, hd + 0.2, 2.16), 0.025)
    m.cyl("t_iron", (lx, hd + 0.22, 1.99), 0.13, 0.13, sides=14, r1=0.03)
    m.cyl("t_glass", (lx, hd + 0.22, 1.91), 0.045, 0.09, sides=10)
    ex = x + 1.5                                                                     # electric meter and its pipe
    m.box("t_galv", (ex, hd + 0.06, 1.5), (0.24, 0.12, 0.36))
    m.cyl("t_glass", (ex, hd + 0.11, 1.55), 0.075, 0.07, sides=14, rot=Matrix.Rotation(math.radians(-90), 4, 'X'))
    m.cyl("t_galv", (ex, hd + 0.05, 1.66), 0.022, 1.6, sides=8)
    wx = x - 2.1                                                                     # a small high window over the stock room
    m.box("t_glass", (wx, hd + 0.03, 1.9), (0.8, 0.04, 0.5))
    for dz in (-0.27, 0.27):
        m.box("t_trim", (wx, hd + 0.05, 1.9 + dz), (1.0, 0.1, 0.1))
    for dx in (-0.42, 0, 0.42):
        m.box("t_trim", (wx + dx, hd + 0.045, 1.9), (0.1 if dx else 0.04, 0.09, 0.5))


SHOP_ROOMS = []       # per shop model: width, depth and keeper spot, written to Data/shop_rooms.json
# B1090: the city's Main Street stores and the Grand Hotel are city buildings, built by build_city_shops.py
CITY_SHOPS = {"Nora", "Owen", "Ida", "Leo", "Bea", "Cal", "Gus", "Vera", "Finn", "Jade", "Ben", "Gwen", "Hotel"}
GOODS = None          # shop_goods.Library, built once in main() when the goods downloads are given
LAST_GOODS = None     # the goods object of the last shop house() built
LAST_STOCK = []       # and its plants and seed packets, when it is a garden center (garden_stock.py)


def stock_shop(m, theme, rows, hw, hd, seed, cols):
    """Goods on the shelves and a few floor displays, by shop theme."""
    import random
    rnd = random.Random(100 + seed)
    def jar(p, col, r=0.09, h=0.24):
        m.cyl(col, (p.x, p.y, p.z), r, h, sides=10)
        m.cyl("t_wood_old", (p.x, p.y, p.z + h), r * 0.8, 0.03, sides=10)
    def box_(p, col, sx=0.3, sy=0.26, sz=0.2):
        m.box(col, (p.x, p.y, p.z + sz / 2), (sx, sy, sz), rot=(0, 0, rnd.uniform(-0.15, 0.15)))
    def sack(p, col="g_tan"):
        m.cyl(col, (p.x, p.y, p.z), 0.17, 0.36, sides=10, r1=0.13)
    def pot(p):
        m.cyl("g_clay", (p.x, p.y, p.z), 0.1, 0.16, sides=10, r1=0.13)
        m.cyl("t_green", (p.x, p.y, p.z + 0.14), 0.14, 0.24, sides=8, r1=0.04)
    def bucket(p, col):
        m.cyl(col, (p.x, p.y, p.z), 0.12, 0.26, sides=12, r1=0.16)
    def folded(p, col):
        for k in range(rnd.randint(2, 4)):
            m.box(col[k % len(col)], (p.x, p.y, p.z + 0.035 + k * 0.07), (0.34, 0.28, 0.065))
    def helmet(p, col="g_black"):
        m.cyl(col, (p.x, p.y, p.z), 0.13, 0.15, sides=12, r1=0.07)
        m.box(col, (p.x, p.y - 0.12, p.z + 0.03), (0.2, 0.1, 0.02))
    def boots(p):
        for dx in (-0.08, 0.08):
            m.cyl("g_leather", (p.x + dx, p.y, p.z), 0.055, 0.34, sides=8)
            m.box("g_leather", (p.x + dx, p.y - 0.07, p.z + 0.04), (0.1, 0.2, 0.08))
    def bottle(p, col):
        m.cyl(col, (p.x, p.y, p.z), 0.045, 0.2, sides=8)
        m.cyl(col, (p.x, p.y, p.z + 0.2), 0.02, 0.08, sides=6)
    def rolled(p, col):
        m.cyl(col, (p.x - 0.17, p.y, p.z + 0.1), 0.1, 0.34, sides=10, rot=Matrix.Rotation(math.radians(90), 4, 'Y'))
    def trophy(p):
        m.cyl("g_gold", (p.x, p.y, p.z), 0.07, 0.04, sides=10)
        m.cyl("g_gold", (p.x, p.y, p.z + 0.04), 0.02, 0.1, sides=6)
        m.cyl("g_gold", (p.x, p.y, p.z + 0.14), 0.05, 0.14, sides=10, r1=0.09)
    def ledger(p, col):
        for k in range(rnd.randint(3, 6)):
            m.box(col[k % len(col)], (p.x - 0.14 + k * 0.055, p.y, p.z + 0.14), (0.045, 0.2, 0.28))
    cols3 = ["t_red", "t_blue", "t_green", "g_cream", "g_tan"]
    T = {
        "garden": [lambda p: sack(p), lambda p: pot(p), lambda p: pot(p), lambda p: bucket(p, "t_green"), lambda p: box_(p, "g_tan"),
                   lambda p: bottle(p, "t_green"), lambda p: sack(p, "g_cream")],
        "sales": [lambda p: ledger(p, cols3), lambda p: trophy(p), lambda p: rolled(p, "t_red"), lambda p: box_(p, "g_leather"),
                  lambda p: rolled(p, "t_blue"), lambda p: helmet(p)],
        "breeding": [lambda p: ledger(p, cols3), lambda p: trophy(p), lambda p: bottle(p, "g_cream"), lambda p: jar(p, "g_cream"),
                     lambda p: box_(p, "g_cream"), lambda p: bucket(p, "t_blue")],
        "treats": [lambda p: jar(p, "t_red"), lambda p: jar(p, "g_orange"), lambda p: jar(p, "g_gold"), lambda p: jar(p, "t_green"),
                   lambda p: box_(p, "g_orange", 0.3, 0.26, 0.14), lambda p: sack(p, "g_cream"), lambda p: jar(p, "g_cream", 0.11, 0.3)],
        "tack": [lambda p: rolled(p, "g_leather"), lambda p: folded(p, ["t_blue", "t_red", "g_cream"]), lambda p: helmet(p),
                 lambda p: box_(p, "g_leather"), lambda p: bucket(p, "g_black"), lambda p: boots(p), lambda p: rolled(p, "t_green")],
        "clothing": [lambda p: folded(p, ["t_red", "g_cream", "t_blue"]), lambda p: folded(p, ["t_green", "g_tan", "g_cream"]),
                     lambda p: helmet(p), lambda p: boots(p), lambda p: folded(p, ["t_blue", "g_black"]), lambda p: helmet(p, "g_leather")],
        "equipment": [lambda p: bucket(p, "t_blue"), lambda p: bucket(p, "t_red"), lambda p: box_(p, "g_tan"), lambda p: rolled(p, "g_black"),
                      lambda p: bottle(p, "t_blue"), lambda p: jar(p, "g_black", 0.1, 0.42), lambda p: box_(p, "t_green", 0.36, 0.26, 0.26)],
    }[theme]
    for a, u, L, z in rows:
        t = 0.3
        while t < L - 0.25:
            if abs(t - L / 2) > 0.2 and rnd.random() < 0.88:
                pt = a + u * t
                T[rnd.randrange(len(T))](Vector((pt.x, pt.y, z)))
            t += rnd.uniform(0.38, 0.5)
    # floor displays in the two front corners and on the counter
    fl = FLOOR + 0.02
    for sx in (-1, 1):
        base = Vector((sx * (hw - 1.1), -hd + 1.2, fl))
        if theme in ("garden", "treats", "breeding"):
            for k, (ox, oy, oz) in enumerate([(0, 0, 0), (0.36, 0.05, 0), (0.18, 0.3, 0), (0.18, 0.12, 0.36)]):
                sack(base + Vector((ox * sx, oy, oz)), "g_tan" if k % 2 else "g_cream")
        elif theme in ("tack", "sales"):
            # saddle stand: a trestle with a saddle-shaped pad over it
            m.box("t_wood_old", (base.x, base.y, fl + 0.45), (0.9, 0.08, 0.9))
            m.cyl("t_wood", (base.x - 0.5, base.y, fl + 0.95), 0.16, 1.0, sides=10, rot=Matrix.Rotation(math.radians(90), 4, 'Y'))
            m.cyl("g_leather", (base.x - 0.3, base.y, fl + 0.97), 0.2, 0.6, sides=12, rot=Matrix.Rotation(math.radians(90), 4, 'Y'))
            m.box("g_leather", (base.x, base.y, fl + 0.85), (0.5, 0.5, 0.05))
        else:
            m.cyl("t_wood_old", (base.x, base.y, fl), 0.34, 0.8, sides=14)                # barrel with stock in it
            for k in range(5):
                m.cyl("t_wood", (base.x + 0.15 * math.cos(k * 1.3), base.y + 0.15 * math.sin(k * 1.3), fl + 0.5), 0.02, 1.0, sides=6)
        cols.append((base.x, base.y, fl + 0.5, 0.9, 0.9, 1.0))
    ctr = Vector((1.0, 2.3, FLOOR + 1.02))
    for k in range(3):
        T[k % len(T)](ctr + Vector((k * 0.5, 0, 0)))


TOWER_LAMPS = ((2.7, -2.0, 2.6), (-2.7, 0.0, 8.6), (2.7, 0.0, 14.6))            # lanterns inside it, by the stairs
TOWER_FL, TOWER_TOP, TOWER_FLIGHTS = 0.18, 20.25, 10          # the clock tower's ground floor, belfry floor and flights of stairs


def tower_way():
    """The way up the clock tower, for the build's climbing check: (x, y) of the foot and the head of every flight."""
    c = ((2.1, -2.1), (2.1, 2.1), (-2.1, 2.1), (-2.1, -2.1))
    return [c[k % 4] for k in range(TOWER_FLIGHTS + 1)]


def clock_tower():
    """The brick clock tower. You walk in on foot (B1912; user, Dec 29, 2026: "Can't enter clocktower", "Go up stairs to top"):
    a doorway with real doors (WorldTown.ShutDoor.cs hangs them), ten flights of timber stairs round the walls with an open
    well in the middle, and an open belfry under the bell with a railing round it. Before, it was one solid block."""
    m, n = Mesh("ClockTower"), Mesh("ClockTower_In")
    B, H, TH = 6.0, 20.0, 0.3
    FL, TOP = TOWER_FL, TOWER_TOP
    R = B / 2 - TH                                             # inside half width
    def wall(ax, sg, a0, a1, z0, z1):
        """A piece of one wall between a0 and a1 along it, brick outside and in."""
        if a1 - a0 < 0.005 or z1 - z0 < 0.005:
            return
        c, l = (a0 + a1) / 2, a1 - a0
        for mesh, off in ((m, TH / 4), (n, 3 * TH / 4)):       # the outer half of the wall, and the inner half
            q = sg * (B / 2 - off)
            mesh.box("t_brick", (c, q, (z0 + z1) / 2) if ax == 'y' else (q, c, (z0 + z1) / 2), (l, TH / 2, z1 - z0) if ax == 'y' else (TH / 2, l, z1 - z0))
    for ax in 'xy':
        for sg in (-1, 1):
            e = B / 2 if ax == 'y' else R                      # the front and back walls run through the corners
            front = ax == 'y' and sg < 0
            wall(ax, sg, -e, -0.75, -0.4, H)
            wall(ax, sg, 0.75, e, -0.4, H)
            holes = [(FL, FL + 2.46)] if front else []
            for z in (4.9, 9.5, 13.0):
                if front and z < 5:
                    continue
                holes.append((z - 0.85, z + 0.85))
            z0 = -0.4
            for a, b in holes:
                wall(ax, sg, -0.75, 0.75, z0, a)
                z0 = b
                if b - a > 2:
                    continue
                for s in (-1, 1):                              # a slit window 1 m wide: brick beside it, a frame, clear panes
                    wall(ax, sg, *sorted((s * 0.5, s * 0.75)), a, b)
                q, zc = sg * (B / 2 - 0.1), (a + b) / 2
                def bit(mat, along, z, wl, t, hh, mesh=m):
                    mesh.box(mat, (along, q, z) if ax == 'y' else (q, along, z), (wl, t, hh) if ax == 'y' else (t, wl, hh))
                bit("t_glass", 0, zc, 1.0, 0.03, b - a)
                for s in (-1, 1):
                    bit("t_trim", s * 0.465, zc, 0.07, 0.1, b - a)
                    bit("t_trim", 0, zc + s * ((b - a) / 2 - 0.035), 0.86, 0.1, 0.07)
                bit("t_trim", 0, zc, 0.04, 0.07, b - a - 0.14)
                bit("t_trim", 0, zc + 0.02, 0.86, 0.06, 0.04)
            wall(ax, sg, -0.75, 0.75, z0, H)
    # the stone foot, with the doorway through it, and the threshold a step up from the square
    P = B / 2 + 0.25
    for sg in (-1, 1):
        m.box("c_concrete", (sg * (B / 2 + 0.125), 0, 0.35), (0.25, 2 * P, 0.9))
    m.box("c_concrete", (0, B / 2 + 0.125, 0.35), (B, 0.25, 0.9))
    for sg in (-1, 1):
        m.box("c_concrete", (sg * (B / 2 + 0.78) / 2, -B / 2 - 0.125, 0.35), (B / 2 - 0.78, 0.25, 0.9))
    m.box("c_concrete", (0, -B / 2 - 0.05, FL / 2 - 0.12), (1.5, 0.9, FL + 0.24))
    n.box("t_wood", (0, 0, FL - 0.1), (2 * R, 2 * R, 0.2))
    for z in (7.0, 16.8):
        for sg in (-1, 1):
            m.box("t_trim", (0, sg * (B / 2 + 0.0875), z), (B + 0.35, 0.175, 0.35))
            m.box("t_trim", (sg * (B / 2 + 0.0875), 0, z), (0.175, B, 0.35))
    # the doorway's jambs, lintel and a lamp over it
    for s in (-1, 1):
        m.box("t_trim", (s * 0.84, -B / 2 - 0.05, FL + 1.23), (0.18, 0.1, 2.46))
    m.box("t_trim", (0, -B / 2 - 0.1, FL + 2.61), (2.1, 0.2, 0.3))
    # dressed stone on the brick, as such towers have: quoins up the corners, a sill and a lintel at every window,
    # and a hood on two brackets over the door
    i, z = 0, 0.82
    while z + 0.28 < H:
        if all(abs(z + 0.14 - zb_) > 0.34 for zb_ in (7.0, 16.8)):
            la, lb = (0.62, 0.34) if i % 2 == 0 else (0.34, 0.62)
            for sx in (-1, 1):
                for sy in (-1, 1):
                    m.box("t_trim", (sx * (B / 2 + 0.03 - la / 2), sy * (B / 2 - 0.01), z + 0.14), (la, 0.08, 0.28))
                    m.box("t_trim", (sx * (B / 2 - 0.01), sy * (B / 2 + 0.03 - lb / 2), z + 0.14), (0.08, lb, 0.28))
        i, z = i + 1, z + 0.3
    for ax in 'xy':
        for sg in (-1, 1):
            for zc in (4.9, 9.5, 13.0):
                if ax == 'y' and sg < 0 and zc < 5:
                    continue
                q = sg * (B / 2 + 0.03)
                for dz, wl, t, hh in ((-0.91, 1.34, 0.2, 0.12), (0.97, 1.44, 0.14, 0.24)):
                    m.box("t_trim", (0, q, zc + dz) if ax == 'y' else (q, 0, zc + dz), (wl, t, hh) if ax == 'y' else (t, wl, hh))
    for s in (-1, 1):
        m.box("t_trim", (s * 0.98, -B / 2 - 0.14, FL + 2.62), (0.16, 0.28, 0.34))
        m.box("t_trim", (s * 0.98, -B / 2 - 0.08, FL + 2.36), (0.14, 0.16, 0.2))
    m.box("t_trim", (0, -B / 2 - 0.2, FL + 2.85), (2.5, 0.48, 0.12))
    m.box("t_trim", (0, -B / 2 - 0.17, FL + 2.94), (2.3, 0.4, 0.07))
    # clock faces
    for f in (-1, 1):
        m.cyl("t_clock", (0, f * (B / 2 + 0.06), 18.6), 1.25, 0.1, sides=32,
              rot=Matrix.Rotation(math.radians(90), 4, 'X'))
        m.cyl("t_clock", (f * (B / 2 + 0.06), 0, 18.6), 1.25, 0.1, sides=32,
              rot=Matrix.Rotation(math.radians(90), 4, 'Y'))

    # ---- the stairs: flight k runs along one wall from corner to corner, turning round the open well
    IN, OUT, MID = 1.55, R, (1.55 + R) / 2
    RISE = (TOP - FL) / TOWER_FLIGHTS
    NT = 10                                                    # treads to a flight; the landing is the last step
    dirs = (((1, 0), (0, 1)), ((0, 1), (-1, 0)), ((-1, 0), (0, -1)), ((0, -1), (1, 0)))      # (out to the wall, along)
    def at(k, along, out, z):
        (ox, oy), (ax, ay) = dirs[k % 4]
        return (ox * out + ax * along, oy * out + ay * along, z)
    def flat(k, mat, a0, a1, o0, o1, z0, z1):
        p, q = at(k, a0, o0, z0), at(k, a1, o1, z1)
        n.box(mat, tuple((u + v) / 2 for u, v in zip(p, q)), tuple(abs(u - v) for u, v in zip(p, q)))
    run = 2 * IN / NT
    for k in range(TOWER_FLIGHTS):
        z0 = FL + k * RISE
        for i in range(NT):
            z = z0 + RISE * (i + 1) / (NT + 1)
            a = -IN + run * i
            flat(k, "t_wood", a - 0.03, a + run, IN + 0.04, OUT, z - 0.05, z)
            flat(k, "t_wood_old", a, a + 0.025, IN + 0.06, OUT, z - RISE / (NT + 1), z - 0.05)
        zs, ze = z0 + 0.02, z0 + RISE - 0.16
        n.beam("t_timber", at(k, -IN - 0.02, IN + 0.02, zs), at(k, IN + 0.05, IN + 0.02, ze + 0.02), *((0.06, 0.26) if k % 2 == 0 else (0.26, 0.06)))
        if k < TOWER_FLIGHTS - 1:                              # the corner landing, on two joists let into the walls
            z = z0 + RISE
            flat(k, "t_wood", IN - 0.02, OUT, IN, OUT, z - 0.06, z)
            flat(k, "t_timber", IN + 0.02, IN + 0.14, IN, OUT, z - 0.24, z - 0.06)
            flat(k, "t_timber", IN + 0.14, OUT, IN + 0.02, IN + 0.14, z - 0.24, z - 0.06)
        # the rail on the well side: newel posts at both ends, balusters, a handrail and a middle rail
        def rail_z(t):
            return z0 + 0.1 + (t + IN) / (2 * IN) * RISE
        for i in range(NT):
            t = -IN + run * (i + 0.5)
            c = at(k, t, IN + 0.02, rail_z(t) + 0.45)
            n.box("t_timber", c, (0.045, 0.045, 0.9))
        for h, w in ((0.95, 0.07), (0.48, 0.045)):
            n.beam("t_wood", at(k, -IN, IN + 0.02, rail_z(-IN) + h), at(k, IN, IN + 0.02, rail_z(IN) + h), w)
        c = at(k, IN + 0.02, IN + 0.02, z0 + RISE + 0.45)
        n.box("t_timber", c, (0.1, 0.1, 1.5))
    n.box("t_timber", at(0, -IN - 0.02, IN + 0.02, FL + 0.6), (0.1, 0.1, 1.2))

    # ---- the belfry floor, open over the last flight and over the turn before it, for headroom
    K = TOWER_FLIGHTS - 1                                      # the last flight runs along the back wall, from +x to -x
    OPEN = 0.55                                                # and the flight before it is clear of the floor up from here (its y)
    zt, zb = TOP, TOP - 0.2
    def floor(x0, x1, y0, y1):
        n.box("t_wood", ((x0 + x1) / 2, (y0 + y1) / 2, TOP - 0.03), (x1 - x0, y1 - y0, 0.06))
        n.box("t_timber", ((x0 + x1) / 2, (y0 + y1) / 2, TOP - 0.13), (x1 - x0, y1 - y0, 0.14))
    floor(-R, IN - 0.02, -R, IN - 0.02)                        # the middle and the front and left sides
    floor(IN - 0.02, R, -R, OPEN)                              # the right side, up to the opening
    floor(-R, -IN, IN - 0.02, R)                               # where the last flight lets you out
    for sg in (-1, 1):                                         # the walls' stone cap
        m.box("t_trim", (0, sg * (B / 2 - TH / 2), H + 0.1), (B, TH, 0.3))
        m.box("t_trim", (sg * (B / 2 - TH / 2), 0, H + 0.1), (TH, 2 * R, 0.3))
    # corner piers (hollow to the inside, so nobody's head meets one on the stairs), the ceiling, the spire
    for x in (-1, 1):
        for y in (-1, 1):
            m.box("t_trim", (x * (B / 2 - 0.5), y * (B / 2 - TH / 2), H + 2.025), (1.0, TH, 3.55))
            m.box("t_trim", (x * (B / 2 - TH / 2), y * (B / 2 - TH - 0.35), H + 2.025), (TH, 0.7, 3.55))
    m.box("t_trim", (0, 0, H + 4.05), (B + 0.3, B + 0.3, 0.5))
    # railings: between the piers, and round the stairs' opening
    def railing(p, q, z, h, mat="t_iron", gap=0.14):
        L = math.hypot(q[0] - p[0], q[1] - p[1])
        for i in range(max(1, round(L / gap)) + 1):
            u = i / max(1, round(L / gap))
            n.box(mat, (p[0] + (q[0] - p[0]) * u, p[1] + (q[1] - p[1]) * u, z + h / 2), (0.022, 0.022, h))
        for t, w in ((h, 0.06), (0.1, 0.035)):
            n.box(mat, ((p[0] + q[0]) / 2, (p[1] + q[1]) / 2, z + t), (abs(p[0] - q[0]) + w, abs(p[1] - q[1]) + w, w * 0.7))
    e = B / 2 - TH / 2
    for sg in (-1, 1):
        railing((-2.0, sg * e), (2.0, sg * e), TOP, 1.1)
        railing((sg * e, -2.0), (sg * e, 2.0), TOP, 1.1)
    i0 = IN - 0.07
    railing((-IN, i0), (i0, i0), TOP, 1.0)
    railing((i0, OPEN - 0.05), (i0, i0), TOP, 1.0)
    railing((i0, OPEN - 0.05), (R, OPEN - 0.05), TOP, 1.0)
    # the bell on its beam, over head height
    m.box("t_wood", (0, 0, H + 3.62), (B - 0.62, 0.22, 0.24))
    z = H + 2.38
    for r0, r1, dz, h in ((0.62, 0.55, 0.0, 0.1), (0.55, 0.42, 0.1, 0.25), (0.42, 0.36, 0.35, 0.4), (0.36, 0.2, 0.75, 0.2)):
        m.cyl("t_iron", (0, 0, z + dz), r0, h, sides=24, r1=r1)
    m.cyl("t_iron", (0, 0, z + 0.95), 0.07, 0.22, sides=8)
    m.cyl("t_iron", (0, 0, z - 0.09), 0.08, 0.12, sides=10)
    # the clock's works in the well, under the belfry floor, and its two weights on their cables
    n.box("t_wood_old", (0, 0, 19.3), (1.1, 0.8, 1.2))
    for dy in (-1, 1):
        for x, z, r in ((-0.2, 19.45, 0.26), (0.2, 19.2, 0.18), (0.08, 19.62, 0.1)):
            rot = Matrix.Rotation(math.radians(90), 4, 'X')
            n.cyl("w_gilt", (x, dy * 0.44 + 0.02, z), r, 0.04, sides=24, rot=rot)
            n.cyl("t_iron", (x, dy * 0.47 + 0.03, z), 0.03, 0.06, sides=8, rot=rot)
    for x, z in ((-0.35, 11.5), (0.35, 14.2)):
        n.cyl("t_iron", (x, 0, z + 0.9), 0.012, 18.7 - z - 0.9, sides=6)
        n.cyl("t_iron", (x, 0, z), 0.13, 0.9, sides=16)
    # lanterns on the walls, at the corners where the lamps shine (WorldTown.RoomLamps)
    for x, y, z in TOWER_LAMPS:
        sx = 1 if x > 0 else -1
        n.box("t_iron", (sx * (R - 0.06), y, z + 0.2), (0.12, 0.05, 0.05))
        _lantern(n, (sx * (R - 0.14), y, z - 0.18), hung=True, size=1.15, turn=math.pi / 2)
    # slate spire and finial
    m.cyl("t_roof_slate", (0, 0, H + 4.3), (B + 0.6) / math.sqrt(2), 4.6, sides=4, r1=0.05,
          rot=Matrix.Rotation(math.radians(45), 4, 'Z'))
    m.cyl("t_iron", (0, 0, H + 8.7), 0.06, 1.6, sides=6)
    # the inside of the walls is a mesh of its own, so the lamps in here light it and the street lamps don't
    inside = n.finish()
    ob = m.finish()
    for p in ob.data.polygons:                  # clock dials: map the front disc faces to the whole texture
        pass
    me = ob.data
    ci = [i for i, mm in enumerate(me.materials) if mm.name == "t_clock"][0]
    uvl = me.uv_layers.active.data
    for p in me.polygons:
        if p.material_index != ci:
            continue
        n = p.normal
        c = Vector((0, math.copysign(B / 2 + 0.06, n.y), 18.6)) if abs(n.y) > 0.9 else \
            Vector((math.copysign(B / 2 + 0.06, n.x), 0, 18.6)) if abs(n.x) > 0.9 else None
        for li in p.loop_indices:
            co = me.vertices[me.loops[li].vertex_index].co
            if c is None:
                uvl[li].uv = (0.02, 0.02)
                continue
            d = co - c
            a = d.x if abs(n.y) > 0.9 else -d.y
            if n.y > 0.9 or n.x < -0.9:
                a = -a
            uvl[li].uv = (0.5 + a / 2.5, 0.5 + d.z / 2.5)
    return [ob, inside]


def fountain(statue_path):
    m = Mesh("Fountain")
    R, n = 4.2, 8
    ring_o = [(R * math.cos(2 * math.pi * (i + 0.5) / n), R * math.sin(2 * math.pi * (i + 0.5) / n)) for i in range(n)]
    for i in range(n):
        a, b = Vector((*ring_o[i], 0)), Vector((*ring_o[(i + 1) % n], 0))
        mid = (a + b) / 2
        L = (b - a).length
        ang = math.atan2(b.y - a.y, b.x - a.x)
        inward = Vector((-mid.x, -mid.y, 0)).normalized()
        c = mid + inward * 0.22
        m.box("t_stone", (c.x, c.y, 0.33), (L + 0.12, 0.45, 0.66), rot=(0, 0, ang))
        cc = mid + inward * 0.18
        m.box("t_stone", (cc.x, cc.y, 0.7), (L + 0.2, 0.62, 0.1), rot=(0, 0, ang))
    m.cyl("t_stone", (0, 0, 0), R - 0.3, 0.15, sides=n)
    m.cyl("t_water", (0, 0, 0.0), R - 0.35, 0.52, sides=n * 2)
    m.cyl("t_stone", (0, 0, 0), 0.75, 0.25, sides=8)
    m.cyl("t_stone", (0, 0, 0.25), 0.5, 1.15, sides=8, r1=0.42)
    m.cyl("t_stone", (0, 0, 1.4), 0.5, 0.25, sides=12, r1=1.5)
    m.cyl("t_stone", (0, 0, 1.65), 1.5, 0.12, sides=12)
    m.cyl("t_water", (0, 0, 1.55), 1.38, 0.19, sides=12)
    m.cyl("t_stone", (0, 0, 1.6), 0.55, 0.55, sides=8, r1=0.45)
    ob = m.finish()
    # bronze rearing horse (Poly Haven CC0), about 2.1 m tall on the plinth
    bpy.ops.import_scene.gltf(filepath=statue_path)
    st = [o for o in bpy.context.selected_objects if o.type == 'MESH'][0]
    decimate(st, 0.3)
    st.parent = None
    bb = [st.matrix_world @ Vector(v) for v in st.bound_box]
    zmin = min(v.z for v in bb)
    hgt = max(v.z for v in bb) - zmin
    cx = sum(v.x for v in bb) / 8
    cy = sum(v.y for v in bb) / 8
    s = 2.1 / hgt
    st.matrix_world = Matrix.Translation((0, 0, 2.12)) @ Matrix.Rotation(math.radians(90), 4, 'Z') @ \
        Matrix.Diagonal((s, s, s, 1)) @ Matrix.Translation((-cx, -cy, -zmin)) @ st.matrix_world
    bpy.ops.object.select_all(action='DESELECT')
    st.select_set(True)
    bpy.context.view_layer.objects.active = st
    bpy.ops.object.transform_apply(location=True, rotation=True, scale=True)
    for slot in st.material_slots:
        slot.material.name = "statue" if slot.material.name == "horse_statue_01" else "statue_base"
    st.name = "Statue"
    return [ob, st]


def plaza():
    m = Mesh("PlazaCobble")
    n, R = 64, 18.4
    top = [(R * math.cos(2 * math.pi * i / n), R * math.sin(2 * math.pi * i / n), 0.06) for i in range(n)]
    m.poly("t_cobble", top)
    for i in range(n):
        a, b = top[i], top[(i + 1) % n]
        m.poly("t_stone", [(a[0] * 1.012, a[1] * 1.012, -0.25), (b[0] * 1.012, b[1] * 1.012, -0.25), b, a])
    # A closed solid, so the normal recalculation in finish() knows which way is out (an open cap got turned
    # face down and was culled in Unity: the plaza showed bare dirt).
    m.poly("t_stone", [(x * 1.012, y * 1.012, -0.25) for x, y, _ in top][::-1])
    ob = m.finish()
    # finish() recalculates normals per connected piece, and a lone flat face can come out face down (the
    # plaza was culled in Unity and showed bare dirt). Turn the two caps the right way by hand.
    for p in ob.data.polygons:
        if len(p.vertices) > 4 and (p.normal.z > 0) != (p.center.z > 0):
            p.flip()
    ob.data.update()
    return ob


def windmill():
    """An old tower mill (B1984: it was a smooth gray cone with black boxes for windows): whitewash over fieldstone, one
    picture around the whole tower (make_mill_wall.py), a plinth of laid stones, framed windows with sills and shutters, a
    plank door under a lintel with steps up to it, a slated cap with a curb and a tail pole, and cloth on latticed sails."""
    import random as _r
    rnd = _r.Random(3766)
    m = Mesh("Windmill")
    S_, R0, R1, TOP = 40, 3.6, 2.5, 12.0
    rows = [-0.3, 0.6, 1.6, 3.0, 4.6, 6.2, 7.8, 9.4, 10.8, TOP]
    rad = lambda z: R0 + (R1 - R0) * (z + 0.3) / 12.3
    loops = []
    for z in rows:
        loops.append([m.bm.verts.new((rad(z) * math.sin(2 * math.pi * i / S_) * (1 + 0.006 * math.sin(5 * i + z)),
                                      -rad(z) * math.cos(2 * math.pi * i / S_) * (1 + 0.006 * math.sin(3 * i - z)), z)) for i in range(S_)])
    m._tag([m.bm.faces.new((p[i], p[(i + 1) % S_], q[(i + 1) % S_], q[i])) for p, q in zip(loops, loops[1:]) for i in range(S_)], "t_millwall")
    for row in range(2):                                                          # the plinth's stones, two courses
        n = 22 - row
        for k in range(n):
            a = 2 * math.pi * (k + 0.5 * row + rnd.uniform(-0.1, 0.1)) / n
            if abs((a + math.pi) % (2 * math.pi) - math.pi) < 0.24:
                continue                                                          # the door's steps
            m.box("t_stone", (3.66 * math.sin(a), -3.66 * math.cos(a), -0.05 + 0.42 * row), (1.0 + rnd.uniform(-0.08, 0.05), 0.5 + rnd.uniform(-0.08, 0.1) - 0.12 * row, 0.43),
                  rot=(rnd.uniform(-0.04, 0.04), rnd.uniform(-0.03, 0.03), a))
    lean = math.atan((R0 - R1) / 12.3)

    def on_wall(ang, z):
        """A frame to build in: x along the wall, y out of it, z up it."""
        c = Vector((rad(z) * math.sin(ang), -rad(z) * math.cos(ang), z))
        return Matrix.Translation(c) @ Matrix.Rotation(ang, 4, 'Z') @ Matrix.Rotation(-lean, 4, 'X')

    def part(F, mat, c, s, roll=0.0):
        r = bmesh.ops.create_cube(m.bm, size=1.0)
        bmesh.ops.transform(m.bm, matrix=F @ Matrix.Translation((c[0], -c[1], c[2])) @ Matrix.Rotation(roll, 4, 'Y') @ Matrix.Diagonal((*s, 1)), verts=r["verts"])
        m._tag({f for v in r["verts"] for f in v.link_faces}, mat)

    for z in (5.0, 8.5):
        for a in (0, 120, 240):
            F = on_wall(math.radians(a + 30), z)
            part(F, "t_glass", (0, 0.0, 0), (0.74, 0.10, 1.04))
            for sx in (-1, 1):
                part(F, "t_timber", (sx * 0.42, 0.03, 0), (0.11, 0.20, 1.26))
                part(F, "t_wood_old", (sx * 0.83, 0.07, rnd.uniform(-0.02, 0.02)), (0.62, 0.05, 1.18), rnd.uniform(-0.02, 0.02))     # shutters, hooked open
                for zz in (-0.38, 0.38):
                    part(F, "t_timber", (sx * 0.83, 0.11, zz), (0.56, 0.03, 0.09))
            part(F, "t_timber", (0, 0.04, 0.61), (1.02, 0.24, 0.15))
            part(F, "t_stone", (0, 0.10, -0.63), (1.16, 0.36, 0.13))
            part(F, "t_timber", (0, 0.06, 0), (0.05, 0.05, 1.04))
            for zz in (-0.17, 0.17):
                part(F, "t_timber", (0, 0.06, zz), (0.74, 0.05, 0.045))
    D_ = on_wall(0.0, 1.75)
    for k in range(6):                                                            # the door: six planks, three ledges, a ring
        part(D_, "t_wood_old", (-0.5 + 0.2 * k, 0.06, 0), (0.19, 0.09 + 0.012 * (k % 2), 2.24))
    for zz in (-0.8, 0.0, 0.8):
        part(D_, "t_iron", (0, 0.125, zz), (1.12, 0.02, 0.07))
    part(D_, "t_iron", (0.42, 0.15, -0.12), (0.10, 0.05, 0.16))
    for sx in (-1, 1):
        part(D_, "t_timber", (sx * 0.70, 0.07, 0), (0.17, 0.30, 2.4))
    part(D_, "t_timber", (0, 0.09, 1.26), (1.72, 0.36, 0.24))
    for k in range(3):                                                            # stone steps
        m.box("t_stone", (0, -3.72 - 0.34 * k, 0.46 - 0.21 * k - 0.15), (1.7 + 0.22 * k, 0.62, 0.34))
    m.cyl("t_timber", (0, 0, 11.86), 2.72, 0.30, sides=32, smooth=True)          # the curb the cap turns on
    # the cap: courses of slates, each a little wider than the one over it
    z, n = 12.14, 9
    for k in range(n):
        f0, f1 = k / n, (k + 1) / n
        r0, r1 = 2.98 * math.cos(f0 * 1.36) + 0.06, 2.98 * math.cos(f1 * 1.36) + 0.02
        h_ = 2.75 * (math.sin(f1 * 1.36) - math.sin(f0 * 1.36))
        m.cyl("t_roof_slate", (0, 0, z), r0, h_ + 0.03, sides=32, r1=r1, smooth=True)
        z += h_
    m.cyl("t_timber", (0, 0, z - 0.05), 0.5, 0.34, sides=10, r1=0.1)
    m.beam("t_timber", (0, 0.6, 13.0), (0, -3.2, 13.0), 0.5)
    m.box("t_timber", (0, -2.62, 12.98), (1.5, 0.5, 1.15))                        # the weather beam's housing
    m.beam("t_timber", (0, 2.3, 12.6), (0, 6.4, 3.4), 0.22)                       # the tail pole that turns the cap, and its braces
    for sx in (-1, 1):
        m.beam("t_timber", (sx * 2.2, 1.4, 12.2), (0, 5.3, 5.8), 0.13)
    tower = m.finish()
    uvl = tower.data.uv_layers.active.data
    for poly in tower.data.polygons:
        if tower.data.materials[poly.material_index].name != "t_millwall":
            continue
        mid = math.atan2(poly.center.x, -poly.center.y) % (2 * math.pi)
        for li in poly.loop_indices:
            co = tower.data.vertices[tower.data.loops[li].vertex_index].co
            a = math.atan2(co.x, -co.y) % (2 * math.pi)
            if a - mid > math.pi:
                a -= 2 * math.pi
            elif mid - a > math.pi:
                a += 2 * math.pi
            uvl[li].uv = (a / (2 * math.pi), co.z / 12.0)
        poly.use_smooth = True
    s = Mesh("Sails")
    hub = Vector((0, -3.3, 13.0))
    s.cyl("t_timber", (0, 0, 0), 0.55, 0.6, sides=12, rot=Matrix.Rotation(math.radians(90), 4, 'X'))
    s.cyl("t_iron", (0, -0.58, 0), 0.24, 0.12, sides=12, rot=Matrix.Rotation(math.radians(90), 4, 'X'))
    for k in range(4):
        a = math.radians(45 + 90 * k)
        u = Vector((math.cos(a), 0, math.sin(a)))
        side = Vector((-math.sin(a), 0, math.cos(a)))
        s.beam("t_timber", (0, -0.2, 0), tuple(u * 9.2 + Vector((0, -0.2, 0))), 0.22)
        bars = [1.6 + 0.55 * i for i in range(14)]
        for t in bars:
            p = u * t + Vector((0, -0.3, 0))
            s.beam("t_wood_old", tuple(p - side * 0.28), tuple(p + side * 1.74), 0.055)
        for w_ in (0.9, 1.7):
            s.beam("t_wood_old", tuple(u * 1.6 + side * w_ + Vector((0, -0.3, 0))), tuple(u * 9.0 + side * w_ + Vector((0, -0.3, 0))), 0.06)
        # the cloth: it lies on the bars and sags a little between them, rolled back from the tip by a different amount on each sail
        end = (9.0, 8.3, 8.85, 8.55)[k]
        n_ = 26
        rows_ = []
        for i in range(n_ + 1):
            t = 1.75 + (end - 1.75) * i / n_
            sag = 0.05 * math.sin(math.pi * (((t - 1.6) / 0.55) % 1.0)) ** 2
            rows_.append([s.bm.verts.new(u * t + side * (0.10 + 1.52 * q / 4 + 0.03 * math.sin(3.1 * t + k) * (q == 4)) +
                                         Vector((0, -0.235 + sag + 0.05 * math.sin(math.pi * q / 4), 0))) for q in range(5)])
        fs = [s.bm.faces.new((p[q], p[q + 1], r_[q + 1], r_[q])) for p, r_ in zip(rows_, rows_[1:]) for q in range(4)]
        back = [s.bm.faces.new([s.bm.verts.new(v.co + Vector((0, 0.012, 0))) for v in reversed(f.verts)]) for f in fs]
        s._tag(fs + back, "t_sail")
        s.beam("t_sail", tuple(u * (end + 0.05) + side * 0.1 + Vector((0, -0.25, 0))), tuple(u * (end + 0.05) + side * 1.62 + Vector((0, -0.25, 0))), 0.13)
    sails = s.finish(recalc=False)
    for poly in sails.data.polygons:                                               # the cloth's seams run along the sail
        if sails.data.materials[poly.material_index].name == "t_sail":
            for li in poly.loop_indices:
                co = sails.data.vertices[sails.data.loops[li].vertex_index].co
                k = round((math.atan2(co.z, co.x) - math.radians(55)) / (math.pi / 2))
                a = math.radians(45 + 90 * k)
                sails.data.uv_layers.active.data[li].uv = ((-math.sin(a) * co.x + math.cos(a) * co.z) / 1.7, (math.cos(a) * co.x + math.sin(a) * co.z) / 1.7)
    sails.location = hub
    return [tower, sails]


def silo():
    """A farm silo of galvanized sheets (B1984: a bare white tube): courses of plates with their bolted seams, hoops with
    turnbuckles, a ribbed dome with a vent, a chute of hatches, a caged ladder and a plank door in a concrete footing."""
    m = Mesh("Silo")
    _round(m, "c_concrete", (0, 0, -0.3), [(3.42, 0.0), (3.42, 0.82), (3.36, 0.9), (2.9, 0.9)], 40)
    R, Z0, Z1 = 3.0, 0.5, 13.0
    n = 9
    for k in range(n):                                                            # nine courses, each tucked under the one above, so a line of shade runs around
        a, b = Z0 + (Z1 - Z0) * k / n, Z0 + (Z1 - Z0) * (k + 1) / n
        _round(m, "t_galv_old", (0, 0, 0), [(R + 0.022, a), (R + 0.004, b)], 40, turns=6)
        for q in range(8):                                                        # upright seams, staggered from course to course
            t = math.tau * (q + 0.5 * (k % 2)) / 8
            m.box("t_galv_old", ((R + 0.018) * math.cos(t), (R + 0.018) * math.sin(t), (a + b) / 2), (0.02, 0.09, b - a), rot=(0, 0, t))
    for k in range(13):                                                           # steel hoops, closer together low down where the load is
        z = 0.9 + 11.8 * (k / 12) ** 1.25
        _tube(m, "t_rust", [((R + 0.035) * math.cos(math.tau * q / 40), (R + 0.035) * math.sin(math.tau * q / 40), z) for q in range(40)], 0.015, sides=4, closed=True)
        t = -1.1 + 0.07 * (k % 2)
        m.box("t_iron", ((R + 0.06) * math.cos(t), (R + 0.06) * math.sin(t), z), (0.05, 0.16, 0.06), rot=(0, 0, t))
    dome = [(R + 0.10, 12.96), (R + 0.06, 13.05)] + [(R * math.cos(x) * 1.01, 13.05 + 2.0 * math.sin(x)) for x in (0.12, 0.35, 0.6, 0.85, 1.1, 1.3)]
    _round(m, "t_galv_old", (0, 0, 0), dome, 40, lid="t_galv_old", turns=6)
    for k in range(20):                                                           # ribs of the dome
        t = math.tau * k / 20
        pts = [(q * math.cos(t), q * math.sin(t), z + 0.015) for q, z in dome[1:]]
        for a, b in zip(pts, pts[1:]):
            m.beam("t_galv_old", a, b, 0.05, 0.03)
    _round(m, "t_galv", (0, 0, 14.9), [(0.42, 0.0), (0.42, 0.34)], 20)             # the vent and its hat
    _round(m, "t_galv", (0, 0, 15.3), [(0.60, 0.0), (0.05, 0.26)], 20, lid="t_galv", base="t_galv")
    for k in range(4):
        t = math.tau * k / 4
        m.beam("t_iron", (0.4 * math.cos(t), 0.4 * math.sin(t), 15.1), (0.5 * math.cos(t), 0.5 * math.sin(t), 15.34), 0.03)
    for x in (-0.25, 0.25):                                                       # the ladder, held off the wall, in its safety cage
        m.box("t_iron", (x, -3.2, 7.5), (0.035, 0.05, 13.2))
        for k in range(7):
            m.beam("t_iron", (x, -3.2, 1.3 + 2.0 * k), (x, -3.0, 1.3 + 2.0 * k), 0.03)
    for i in range(43):
        m.box("t_iron", (0, -3.2, 1.0 + i * 0.3), (0.5, 0.025, 0.025))
    for k in range(10):
        z = 3.2 + 1.08 * k
        arc = [(0.36 * math.cos(x), -3.22 - 0.62 * math.sin(x), z) for x in (0.0, 0.5, 1.05, math.pi / 2, 2.1, 2.64, math.pi)]
        for a, b in zip(arc, arc[1:]):
            m.beam("t_iron", a, b, 0.012, 0.045)
    for x in (0.5, 1.05, math.pi / 2, 2.1, 2.64):
        m.box("t_iron", (0.36 * math.cos(x), -3.22 - 0.62 * math.sin(x), 8.1), (0.03, 0.012, 9.9))
    for k in range(5):                                                            # the chute: a hatch to each course
        t = math.radians(-58)
        z = 2.6 + 2.35 * k
        m.box("t_galv", ((R + 0.05) * math.cos(t), (R + 0.05) * math.sin(t), z), (0.08, 0.62, 0.72), rot=(0, 0, t))
        m.box("t_rust", ((R + 0.10) * math.cos(t), (R + 0.10) * math.sin(t), z), (0.03, 0.72, 0.05), rot=(0, 0, t))
    for t in (math.radians(-128),):                                               # a plank door low in the wall
        M_ = lambda d, w, z: ((R + d) * math.cos(t) - w * math.sin(t), (R + d) * math.sin(t) + w * math.cos(t), z)
        for k in range(6):
            m.box("t_wood_old", M_(0.06, -0.5 + 0.2 * k, 1.62), (0.06, 0.19, 2.0), rot=(0, 0, t))
        for z in (1.0, 2.25):
            m.box("t_wood_old", M_(0.1, 0, z), (0.03, 1.16, 0.13), rot=(0, 0, t))
        for w in (-0.66, 0.66):
            m.box("t_timber", M_(0.05, w, 1.66), (0.14, 0.13, 2.2), rot=(0, 0, t))
        m.box("t_timber", M_(0.05, 0, 2.76), (0.16, 1.5, 0.15), rot=(0, 0, t))
    return m.finish()


def fence_rail():
    m = Mesh("FenceRail")
    m.box("t_wood_old", (-1.5, 0, 0.62), (0.14, 0.14, 1.5))
    for z in (0.45, 0.85, 1.22):
        m.box("t_wood_old", (0, 0.08, z), (3.02, 0.04, 0.15))
    return m.finish()


def fence_rail_post():
    """The post at a paddock's way in, where the next length of FenceRail starts without one of its own (B2346, fence_ends.py)."""
    m = Mesh("FenceRailPost")
    m.box("t_wood_old", (0, 0, 0.62), (0.14, 0.14, 1.5))
    return m.finish()


def arena_board():
    m = Mesh("ArenaBoard")
    m.box("t_white", (-1.0, 0, 0.25), (0.09, 0.09, 0.55))
    m.box("t_white", (0, 0.06, 0.3), (2.02, 0.03, 0.26))
    return m.finish()


def track_rail():
    m = Mesh("TrackRail")
    m.box("t_white", (-1.5, 0, 0.5), (0.1, 0.1, 1.2))
    m.box("t_white", (0, 0.07, 1.02), (3.02, 0.12, 0.09), rot=(0, 0, 0))
    m.box("t_white", (0, 0.07, 0.55), (3.02, 0.03, 0.12))
    return m.finish()


def track_gate():
    """The training track's way in (B2224): a pipe gate standing open on its post. The post is at x 0 and the gate runs
    along +x, so the builder turns it out of the way. The track's own rails used to end in the air at the gap."""
    m = Mesh("TrackGate")
    m.box("t_white", (0, 0, 0.53), (0.15, 0.15, 1.5))
    m.cyl("t_white", (0, 0, 1.28), 0.115, 0.05, sides=4, r1=0.02, rot=Matrix.Rotation(math.radians(45), 4, 'Z'))
    a, b, lo, hi = 0.13, 3.35, 0.24, 1.14
    for z in (lo, 0.5, 0.78, hi):
        m.beam("t_steel", (a, 0, z), (b, 0, z), 0.042)
    for x in (a, (a + b) / 2, b):
        m.beam("t_steel", (x, 0, lo), (x, 0, hi), 0.042)
    m.beam("t_steel", (a, 0.03, lo), ((a + b) / 2, 0.03, hi), 0.024)
    for z in (0.36, 1.0):                                                       # hinges
        m.cyl("t_iron", (0.1, 0, z - 0.06), 0.028, 0.12, sides=8)
    m.beam("t_iron", (b, 0, 0.3), (b, 0, -0.06), 0.03)                          # the drop rod it rests on
    m.box("t_iron", (b, -0.03, 0.96), (0.05, 0.03, 0.14))
    return m.finish()


def track_pole():
    """A furlong pole on the infield: striped, with a ball on top (B2224)."""
    m = Mesh("TrackPole")
    m.cyl("t_white", (0, 0, -0.3), 0.06, 3.0, sides=12, smooth=True)
    for z in (0.55, 1.25, 1.95):
        m.cyl("t_red", (0, 0, z), 0.0635, 0.35, sides=12, smooth=True)
    m.lathe("t_red", [((0, 0, 2.68 + 0.115 * (1 - math.cos(a))), 0.115 * math.sin(a) + 0.002) for a in (0.15, 0.8, 1.57, 2.3, 3.1)], sides=12)
    return m.finish()


def track_drag():
    """The chain harrow that leaves the furrows, left by the gate: a steel bar with a mat of links behind it (B2224)."""
    m = Mesh("TrackDrag")
    m.beam("t_wood_old", (-0.95, -0.62, 0.07), (0.95, -0.62, 0.07), 0.13)
    for x in (-0.8, 0.8):
        m.beam("t_iron", (x, -0.66, 0.11), (0, -1.5, 0.05), 0.02)
    m.cyl("t_iron", (0, -1.53, 0.03), 0.05, 0.03, sides=10)
    nx, ny, w, d = 14, 9, 1.72, 1.06
    for i in range(nx):
        for k in range(ny):
            x, y = -w / 2 + w * i / (nx - 1), -0.5 + d * k / (ny - 1)
            z = 0.022 + 0.012 * math.sin(i * 1.7 + k * 2.3)
            if i < nx - 1 and (i + k) % 2 == 0:
                m.beam("t_iron", (x, y, z), (x + w / (nx - 1), y + (d / (ny - 1) if k < ny - 1 else -d / (ny - 1)), z + 0.006), 0.014)
            elif i < nx - 1:
                m.beam("t_iron", (x, y + (d / (ny - 1) if k < ny - 1 else 0), z + 0.006), (x + w / (nx - 1), y, z), 0.014)
            if (i + k) % 3 == 0:
                m.beam("t_iron", (x, y, z + 0.01), (x, y + 0.01, -0.03), 0.012)
    return m.finish()


def arena_letter():
    m = Mesh("ArenaLetter")
    # the board stands on top of its post: the letter is on both sides, and the post used to run up over it at the back (B1879)
    m.box("t_white", (0, 0, 0.18), (0.08, 0.08, 0.5))
    m.box("t_sign", (0, 0, 0.62), (0.42, 0.05, 0.42))
    ob = m.finish()
    set_uv_rect(ob, "t_sign", 0, 0, 0.25, 1, 0, 2)
    return ob


def judge_box():
    """A judge's and announcer's booth on a board-sided base (B2061): lap-sided skirting on corner posts, a floor at
    1.3 m, half walls with a counter and open windows on three sides, a full back wall, steps and a landing at the
    +x side, a tin gable roof on rafters and a pair of loudspeaker horns on a pole. 2.6 m square."""
    m = Mesh("JudgeBox")
    H, Z, E = 1.3, 2.3, 3.3                                                       # floor, counter, eave
    for x in (-1.24, 1.24):
        for y in (-1.24, 1.24):
            m.box("t_white", (x, y, E / 2 - 0.03), (0.14, 0.14, E + 0.06))            # corner posts, ground to eave
    m.box("t_siding", (0, -1.24, H / 2), (2.34, 0.08, H))                            # the base's lap siding, set in
    m.box("t_siding", (0, 1.24, H / 2), (2.34, 0.08, H))
    m.box("t_siding", (-1.24, 0, H / 2), (0.08, 2.34, H))
    m.box("t_siding", (1.24, -0.32, H / 2), (0.08, 1.7, H))                          # +x side: a door under the landing
    m.box("t_wood_old", (1.25, 0.86, 0.62), (0.06, 0.6, 1.14))                       # its plank door, a store under the booth
    m.box("t_siding", (1.24, 0.86, 1.25), (0.08, 0.62, 0.1))                         # boards over it
    m.box("t_iron", (1.29, 0.62, 0.62), (0.03, 0.05, 0.12))                          # latch
    for y in (-1.27, 1.27):
        m.box("t_white", (0, y, 0.08), (2.5, 0.05, 0.16))                            # base boards
    m.box("t_white", (-1.27, 0, 0.08), (0.05, 2.5, 0.16))
    m.box("t_wood", (0, 0, H - 0.03), (2.5, 2.5, 0.06))                              # the booth floor
    m.box("t_white", (0, -1.27, H + 0.02), (2.62, 0.06, 0.12))                       # a belt board round the floor line
    m.box("t_white", (-1.27, 0, H + 0.02), (0.06, 2.62, 0.12))
    # half walls with a counter on the front (-y) and the two sides; the +x side opens to the landing at its back half
    m.box("t_siding", (0, -1.22, (H + Z) / 2), (2.34, 0.06, Z - H))
    m.box("t_siding", (-1.22, 0, (H + Z) / 2), (0.06, 2.34, Z - H))
    m.box("t_siding", (1.22, -0.55, (H + Z) / 2), (0.06, 1.24, Z - H))
    m.box("t_wood", (0, -1.2, Z + 0.025), (2.5, 0.36, 0.05))                          # counters
    m.box("t_wood", (-1.2, 0, Z + 0.025), (0.36, 2.2, 0.05))
    m.box("t_wood", (1.2, -0.55, Z + 0.025), (0.36, 1.24, 0.05))
    m.box("t_siding", (0, 1.22, (H + E) / 2), (2.34, 0.06, E - H))                   # the back wall, full height
    m.box("t_white", (1.24, 0.13, (H + E) / 2), (0.12, 0.12, E - H))                 # door post
    for y in (-1.27, 1.27):
        m.box("t_white", (0, y, E - 0.09), (2.62, 0.07, 0.18))                       # plates at the eave
    # the landing and steps up the +x side, with a rail
    m.box("t_wood", (1.82, 0.7, H - 0.03), (0.9, 0.9, 0.06))
    for x, y in ((2.22, 0.25), (2.22, 1.15)):
        m.box("t_white", (x, y, (H + 0.95) / 2), (0.1, 0.1, H + 0.95))               # landing posts up to the rail
    for k in range(4):                                                                # steps down toward -y
        z = H - 0.26 * (k + 1)
        m.box("t_wood", (1.82, 0.1 - 0.28 * k, z - 0.02), (0.9, 0.3, 0.05))
    for x in (1.4, 2.24):
        m.beam("t_white", (x, -1.05, 0.0), (x, 0.3, H - 0.05), 0.06, 0.2)             # stringers
    m.beam("t_white", (2.24, -0.98, 0.95), (2.24, 0.25, H + 0.92), 0.06)              # handrail
    m.box("t_white", (2.24, -0.98, 0.47), (0.08, 0.08, 0.95))
    m.box("t_white", (2.22, 0.7, H + 0.92), (0.06, 0.92, 0.06))                     # landing rail
    # a tin gable roof, ridge along x, on rafters, with white fascia and gable boards
    pitch = math.atan2(0.8, 1.55)
    for s in (-1, 1):
        m.box("t_corr", (0, s * 0.78, E + 0.44), (3.2, math.hypot(1.55, 0.8) + 0.12, 0.05), rot=(-s * pitch, 0, 0))
        m.box("t_white", (0, s * 1.6, E - 0.02), (3.24, 0.04, 0.16))                 # fascia
        for x in (-1.2, -0.4, 0.4, 1.2):
            m.beam("t_timber", (x, s * 1.45, E - 0.02), (x, 0, E + 0.78), 0.05, 0.12)
    for x in (-1.58, 1.58):
        m.prism("t_siding", [(-1.52, E - 0.01), (1.52, E - 0.01), (0, E + 0.77)], 'x', x - 0.02, x + 0.02)
    m.box("t_galv", (0, 0, E + 0.86), (3.24, 0.16, 0.05))                           # ridge cap
    # the loudspeakers on a pole at the ridge, one horn each way
    m.cyl("t_iron", (-1.0, 0, E + 0.8), 0.03, 0.9, sides=8)
    for s in (-1, 1):
        rot = Matrix.Rotation(math.radians(-90 * s), 4, 'X')
        m.cyl("t_galv", (-1.0, s * 0.06, E + 1.6), 0.05, 0.36, sides=10, r1=0.17, rot=rot)
        m.cyl("t_iron", (-1.0, 0.0, E + 1.6), 0.07, 0.08, sides=8, rot=rot)
    return m.finish("out")


def jump(name, oxer):
    """A show jump: wing standards with slats and cups, turned poles in painted bands, and a brush box in front (B1984: the
    standards were bare frames and the box a green block)."""
    import random as _r
    rnd = _r.Random(77 + oxer)
    m = Mesh(name)
    col = "t_blue" if oxer else "t_red"
    rows = (-0.5, 0.5) if oxer else (0.0,)
    for y in rows:
        heights = (0.55, 0.9, 1.22) if (not oxer or y < 0) else (0.9, 1.28)
        for x in (-1.95, 1.95):
            sx = 1 if x > 0 else -1
            for dx in (-0.3, 0.3):
                m.box("t_white", (x + dx, y, 0.85), (0.09, 0.09, 1.7))
                m.box("t_white", (x + dx, y, 0.045), (0.09, 0.56, 0.09))          # a foot under each post
                for q in (-1, 1):
                    m.beam("t_white", (x + dx, y + q * 0.25, 0.08), (x + dx, y, 0.42), 0.05)
                _round(m, col, (x + dx, y, 1.70), [(0.05, 0.0), (0.05, 0.015), (0.03, 0.03), (0.045, 0.06), (0.03, 0.09), (0.005, 0.10)], 12)
            for z in (0.28, 1.58):
                m.box("t_white", (x, y, z), (0.52, 0.045, 0.10))
            for k in range(4):                                                    # slats between the posts
                m.box("t_white" if k % 2 else col, (x - 0.165 + 0.11 * k, y, 0.93), (0.062, 0.022, 1.22))
            for z in heights:                                                     # a steel cup holds each pole's end
                xc = x - sx * 0.34
                m.box("t_steel", (x - sx * 0.30, y - 0.05, z), (0.07, 0.012, 0.16))
                _tube(m, "t_steel", [(xc + q, y + 0.0, z - 0.056) for q in (-0.03, 0.03)], 0.02, sides=6)
        for z in heights:
            for k in range(6):
                x0 = -1.78 + k * 3.56 / 6
                _tube(m, "t_white" if k % 2 == 0 else col, [(x0, y, z), (x0 + 3.56 / 6, y, z)], 0.05, sides=14)
    yb = -0.9 if oxer else -0.5                                                   # the brush box: boards, end blocks and clipped brush standing in it
    for sy in (-1, 1):
        for k in range(2):
            m.box("t_green", (0, yb + sy * 0.17, 0.09 + 0.135 * k), (2.96, 0.03, 0.128))
    for x in (-1.5, 0, 1.5):
        m.box("t_white", (x, yb, 0.14), (0.05, 0.40, 0.28))
    m.box("g_soil", (0, yb, 0.11), (2.94, 0.31, 0.2))
    fs, fs2 = [], []
    for k in range(420):
        x, y_ = rnd.uniform(-1.46, 1.46), yb + rnd.uniform(-0.14, 0.14)
        h, a, w = rnd.uniform(0.15, 0.24), rnd.uniform(0, math.pi), rnd.uniform(0.008, 0.016)
        lx, ly = rnd.uniform(-0.05, 0.05), rnd.uniform(-0.05, 0.05)
        b = Vector((x, y_, 0.2))
        d = Vector((math.cos(a), math.sin(a), 0)) * w
        q = [m.bm.verts.new(b - d), m.bm.verts.new(b + d), m.bm.verts.new(b + Vector((lx, ly, h)))]
        (fs if k % 3 else fs2).append(m.bm.faces.new(q))
        q = [m.bm.verts.new(v.co) for v in reversed(q)]
        (fs if k % 3 else fs2).append(m.bm.faces.new(q))
    m._tag(fs, "t_fern")
    m._tag(fs2, "g_leaf")
    return m.finish()


def _round(m, mat, c, prof, sides=24, lid=None, base=None, turns=None, sharp=0.9):
    """A turned shape standing at c through prof [(radius, height)], foot first, smooth around, its picture laid around it
    in one piece (B1984). lid and base name the materials that close its top and its foot; None leaves them open."""
    c, sc = Vector(c), UVS.get(mat, 1.0)
    dirs = [(math.cos(math.tau * k / sides), math.sin(math.tau * k / sides)) for k in range(sides)]
    ring = lambda q, z: [m.bm.verts.new(c + Vector((q * x, q * y, z))) for x, y in dirs]
    turns = turns or max(1, round(math.tau * max(q for q, _ in prof) / sc))
    along, fs, first, last, before = 0.0, [], None, None, None
    for (q0, z0), (q1, z1) in zip(prof, prof[1:]):
        d = Vector((q1 - q0, z1 - z0))
        if d.length < 1e-6:
            continue
        a = last if last and before.dot(d.normalized()) > sharp else ring(q0, z0)     # a corner keeps its own points, so it stays crisp
        b = ring(q1, z1)
        first = first or a
        v0, along = along, along + d.length / sc
        for k in range(sides):
            n = (k + 1) % sides
            f = m.bm.faces.new((a[k], a[n], b[n], b[k]))
            f.smooth = True
            u0, u1 = turns * k / sides, turns * (k + 1) / sides
            m.own_uv[f] = {a[k]: (u0, v0), a[n]: (u1, v0), b[n]: (u1, along), b[k]: (u0, along)}
            fs.append(f)
        last, before = b, d.normalized()
    m._tag(fs, mat)
    if lid:
        m._tag([m.bm.faces.new(ring(*prof[-1]))], lid)
    if base:
        m._tag([m.bm.faces.new(ring(*prof[0])[::-1])], base)


def _drum(m, mat, c, r, h, sides=32, top=None):
    """A steel drum standing at c: rolled rims, two hoops pressed out of the side, a sunk lid with its two bungs. Its
    picture goes around it in one piece, so a chip or a run of rust never breaks at a face's edge (B1984)."""
    rim = 0.012
    prof = [(r - 0.012, 0.0), (r + rim, 0.004), (r + rim, 0.018), (r, 0.03)]
    for z in (0.335 * h, 0.66 * h):
        prof += [(r, z - 0.022), (r + 0.016, z - 0.008), (r + 0.016, z + 0.008), (r, z + 0.022)]
    prof += [(r, h - 0.03), (r + rim, h - 0.018), (r + rim, h - 0.003), (r - 0.002, h), (r - 0.008, h - 0.02)]
    _round(m, mat, c, prof, sides, lid=top or mat, base=top or mat, turns=round(math.tau * r) or 1, sharp=0.5)
    for x, q in ((-0.62, 0.032), (0.66, 0.018)):
        m.cyl("t_iron", Vector(c) + Vector((x * r, 0.1 * r, h - 0.022)), q, 0.014, sides=10)


def barrel():
    m = Mesh("Barrel")
    _drum(m, "t_drum", (0, 0, 0), 0.29, 0.88, top="t_rust")
    return m.finish()


def grandstand():
    """Covered wooden bleachers, 16 m wide (B2061): five stepped rows of three seat boards each, posts, stringers
    and cross braces under them, a board-and-batten back wall, a tin shed roof on rafters that the front posts now
    reach (it used to hang over them), aisle stairs with a handrail at both ends and a capped front rail."""
    import random as _r
    rnd = _r.Random(2059)
    m = Mesh("Grandstand")
    W = 16.0
    ZF, ZB, YF, YB = 5.1, 4.5, 0.15, 5.85                                         # the roof: front and back eave heights, at these y
    def roof_z(y):
        return ZF + (ZB - ZF) * (y - YF) / (YB - YF)
    for i in range(5):
        y = 1.0 + i * 0.85
        z = 0.5 + i * 0.5
        for k, dy in enumerate((-0.27, 0.0, 0.27)):                                # seat boards with gaps between
            m.box("t_wood" if rnd.random() < 0.7 else "t_wood_old", (0, y + dy, z - rnd.uniform(0, 0.006)), (W, 0.25, 0.07))
        seats_along(-W / 2 + 0.4, y - 0.1, W / 2 - 0.4, y - 0.1, z + 0.04, 0.0, -1.0, 0.5, 0.45, back=False)   # B1444
        m.box("t_wood_old", (0, y - 0.38, z - 0.25), (W, 0.05, 0.5))              # riser
        for x in (-W / 2 + 0.02, -W / 4, 0, W / 4, W / 2 - 0.02):
            m.box("t_timber", (x, y, z - 0.1), (0.12, 0.84, 0.12))                 # a bearer under each row at every frame
    # the back wall: vertical boards, battens over the joints, rails inside
    top = roof_z(5.4) - 0.1
    n = 52
    for k in range(n):
        x = -W / 2 + (k + 0.5) * W / n
        h = top - rnd.uniform(0.0, 0.03)
        m.box("t_wood" if rnd.random() < 0.65 else "t_wood_old", (x, 5.4, h / 2), (W / n - 0.004, 0.08 + rnd.uniform(0, 0.012), h))
    for k in range(n + 1):
        x = -W / 2 + k * W / n
        m.box("t_wood_old", (x, 5.47, top / 2), (0.07, 0.03, top))
    for z in (0.3, 2.2, top - 0.15):
        m.box("t_timber", (0, 5.3, z), (W, 0.1, 0.14))                            # girts inside
    # the frame: five bents of a front post, a back post, a stringer and a brace, all up to the roof
    for x in (-W / 2, -W / 4, 0, W / 4, W / 2):
        zf = roof_z(0.6) - 0.08
        m.box("t_timber", (x, 0.6, zf / 2), (0.18, 0.18, zf))
        m.box("t_timber", (x, 5.25, (top + 0.05) / 2), (0.18, 0.18, top + 0.05))
        m.beam("t_timber", (x, 1.0, 0.3), (x, 5.0, 2.5), 0.14)
        m.beam("t_timber", (x, 0.7, 0.2), (x, 5.15, 0.2), 0.12)                    # ground sill
        m.beam("t_timber", (x, 0.7, zf - 0.3), (x, 5.15, roof_z(5.15) - 0.3), 0.12, 0.16)   # tie beam under the roof
        m.beam("t_timber", (x, 5.1, 0.35), (x, 3.0, 1.2), 0.09)                    # brace under the seats, clear of the rows
        m.beam("t_timber", (x, 0.7, zf - 0.9), (x, 1.5, zf - 0.32), 0.09)         # knee brace to the tie
    for x0, x1 in ((-W / 2, -W / 4), (W / 4, W / 2)):                                # X braces in the end bays, behind the wall
        m.beam("t_timber", (x0, 5.2, 0.3), (x1, 5.2, top - 0.3), 0.08)
        m.beam("t_timber", (x1, 5.2, 0.3), (x0, 5.2, top - 0.3), 0.08)
    # the roof: corrugated tin on rafters and purlins, a fascia board along the front
    pitch = math.atan2(ZF - ZB, YB - YF)
    L = math.hypot(YB - YF, ZF - ZB)
    m.box("t_corr", (0, (YF + YB) / 2, (ZF + ZB) / 2 + 0.04), (W + 0.8, L, 0.06), rot=(-pitch, 0, 0))
    m.box("t_wood", (0, YF - 0.02, ZF - 0.04), (W + 0.84, 0.05, 0.24))
    m.box("t_wood", (0, YB + 0.02, ZB - 0.04), (W + 0.84, 0.05, 0.2))
    for k in range(9):
        x = -W / 2 + k * W / 8
        m.beam("t_timber", (x, YF + 0.05, ZF - 0.06), (x, YB - 0.05, ZB - 0.06), 0.07, 0.16)
    for y in (0.6, 2.4, 4.2, 5.25):
        m.box("t_timber", (0, y, roof_z(y) - 0.2), (W + 0.4, 0.08, 0.1))
    # the front: a kick board with a capped rail
    # (it stood at y 0.5, through the knees of whoever sat on the front bench; now there is leg room, B2104)
    m.box("t_wood_old", (0, 0.03, 0.45), (W, 0.06, 0.9))
    m.box("t_wood", (0, 0.03, 0.93), (W + 0.2, 0.16, 0.05))
    for x in (-W / 2, -W / 4, 0, W / 4, W / 2):                                # an arm and a sill from each front post hold it
        m.box("t_timber", (x, 0.3, 0.84), (0.09, 0.5, 0.1))
        m.box("t_timber", (x, 0.37, 0.2), (0.12, 0.66, 0.12))
    # aisle stairs at both ends: half steps to every row, stringers, and a rail on posts outside
    for s in (-1, 1):
        xi, xo = s * (W / 2 + 0.08), s * (W / 2 + 0.94)
        for j in range(10):
            zt = 0.25 * (j + 1)
            m.box("t_wood" if j % 3 else "t_wood_old", (s * (W / 2 + 0.51), 0.2 + 0.425 * j + 0.2125, zt - 0.03), (0.86, 0.43, 0.06))
        for x in (xi, xo):
            m.beam("t_timber", (x, 0.05, 0.0), (x, 4.6, 2.45), 0.06, 0.24)
        for j in (0, 3, 6, 9):
            zt = 0.25 * (j + 1)
            yp = 0.2 + 0.425 * j + 0.2125
            m.box("t_timber", (xo + s * 0.05, yp, zt / 2 + 0.45), (0.09, 0.09, zt + 0.9))
        m.beam("t_wood", (xo + s * 0.05, 0.41, 1.15), (xo + s * 0.05, 4.24, 3.4), 0.07)
        m.beam("t_wood", (xo + s * 0.05, 0.41, 0.72), (xo + s * 0.05, 4.24, 2.97), 0.05)
    return m.finish()


def homestead_shed():
    """Run-in shed for a homestead (B406): three board walls, open front (Blender -Y), a lean-to tin roof, a water
    trough and a stack of firewood beside it. 7 m wide, 4.6 m deep. B2061: white corner boards, a few boards patched,
    kick boards and a hay rack inside, straw bedding, tied hay bales, purlins under the tin, a gutter and downspout
    into a rain barrel, a bucket and a halter on the front posts and a fork against the wall."""
    import random as _r
    rnd_ = _r.Random(2059)
    m = Mesh("HomesteadShed")
    W, Dp, HF, HB = 7.0, 4.6, 3.3, 2.5
    m.box("t_siding_red", (0, Dp / 2, HB / 2), (W, 0.14, HB))                               # back wall
    for sx in (-1, 1):
        m.box("t_siding_red", (sx * W / 2, 0, HB / 2), (0.14, Dp, HB))                      # side walls
        m.prism("t_siding_red", [(-Dp / 2, HB), (Dp / 2, HB), (-Dp / 2, HF)], 'x', sx * W / 2 - 0.07, sx * W / 2 + 0.07)
        m.box("t_trim", (sx * (W / 2 + 0.03), Dp / 2 + 0.03, HB / 2), (0.16, 0.16, HB))     # corner boards
        m.box("t_trim", (sx * (W / 2 + 0.085), -Dp / 2 + 0.2, HF / 2 - 0.05), (0.03, 0.14, HF - 0.1))
        m.box("t_trim", (sx * (W / 2 + 0.085), 0, 0.09), (0.03, Dp, 0.18))                 # base board
        m.box("t_wood_old", (sx * (W / 2 - 0.1), 0.1, 0.6), (0.06, Dp - 0.5, 1.2))         # kick boards inside
    m.box("t_trim", (0, Dp / 2 + 0.085, 0.09), (W, 0.03, 0.18))
    m.box("t_wood_old", (0, Dp / 2 - 0.1, 0.6), (W - 0.32, 0.06, 1.2))
    for k in range(3):                                                                      # boards patched with bare wood
        sx, y, z = (-1, 1, 1)[k], (0.6, -0.9, 1.3)[k], (1.1, 0.5, 1.7)[k]
        m.box("t_wood_old", (sx * (W / 2 + 0.078), y, z), (0.016, 1.1 + 0.3 * k, 0.15))
    m.box("t_wood_old", (1.4, Dp / 2 + 0.078, 1.5), (1.3, 0.016, 0.15))
    for x in (-W / 2, 0, W / 2):
        m.box("t_timber", (x, -Dp / 2, HF / 2), (0.2, 0.2, HF))                             # front posts
    m.box("t_timber", (0, -Dp / 2, HF - 0.1), (W + 0.3, 0.2, 0.22))                         # front beam
    m.box("t_trim", (0, Dp / 2 - 0.08, HB - 0.05), (W + 0.2, 0.1, 0.16))
    pitch = math.atan2(HF - HB, Dp)
    m.box("t_corr", (0, 0.0, (HF + HB) / 2 + 0.12), (W + 0.9, Dp / math.cos(pitch) + 0.9, 0.08), rot=(-pitch, 0, 0))
    for y in (-1.2, 0.0, 1.2):                                                              # purlins under the tin
        m.box("t_timber", (0, y, HF - (HF - HB) * (y + Dp / 2) / Dp - 0.02), (W - 0.2, 0.1, 0.12))
    yg = Dp / 2 + 0.5                                                                       # the gutter under the low eave
    zg = HF - (HF - HB) * (yg + Dp / 2) / Dp + 0.02
    m.cyl("t_galv", (-W / 2 - 0.4, yg, zg), 0.07, W + 0.8, sides=8, rot=Matrix.Rotation(math.radians(90), 4, 'Y'))
    m.cyl("t_galv", (W / 2 + 0.3, yg, 0.75), 0.045, zg - 0.75, sides=8)                   # downspout
    m.cyl("t_wood_old", (W / 2 + 0.3, yg - 0.05, 0.0), 0.32, 0.78, sides=14)               # into a rain barrel
    for z in (0.15, 0.62):
        m.cyl("t_iron", (W / 2 + 0.3, yg - 0.05, z), 0.328, 0.04, sides=14)
    m.cyl("t_water", (W / 2 + 0.3, yg - 0.05, 0.74), 0.29, 0.02, sides=14)
    # trough in front, left
    m.box("t_wood_old", (-1.9, -Dp / 2 - 1.3, 0.38), (2.2, 0.7, 0.5))
    m.box("t_water", (-1.9, -Dp / 2 - 1.3, 0.6), (2.0, 0.5, 0.06))
    for x in (-2.85, -0.95):
        m.box("t_timber", (x, -Dp / 2 - 1.3, 0.2), (0.14, 0.8, 0.4))
    # firewood against the right wall, outside
    rnd = __import__("random").Random(5)
    for row in range(4):
        for k in range(9 - row):
            y_, r_ = -1.7 + k * 0.36 + row * 0.18, 0.165 + rnd.uniform(-0.02, 0.014)
            _log(m, (W / 2 + 0.20 + rnd.uniform(-0.03, 0.03), y_, 0.17 + row * 0.31), (W / 2 + 0.90 + rnd.uniform(-0.03, 0.03), y_, 0.17 + row * 0.31), r_, seed=row * 9 + k, wander=0.0, taper=0.97, sides=9)
    # straw bedding, a hay rack on the back wall and tied bales inside
    m.box("t_bale", (-0.9, 0.2, 0.015), (4.6, 3.6, 0.03))
    for k in range(9):                                                                      # the rack: slats leaning out from the wall
        x = -2.9 + k * 0.3
        m.beam("t_wood_old", (x, Dp / 2 - 0.16, 0.95), (x, Dp / 2 - 0.55, 1.65), 0.04)
    m.box("t_wood_old", (-1.7, Dp / 2 - 0.55, 1.65), (2.6, 0.06, 0.08))
    m.box("t_wood_old", (-1.7, Dp / 2 - 0.2, 0.93), (2.6, 0.12, 0.06))
    m.prism("t_bale", [(Dp / 2 - 0.16, 1.0), (Dp / 2 - 0.5, 1.62), (Dp / 2 - 0.16, 1.62)], 'x', -2.95, -0.45)
    for k, (x, y, z, a_) in enumerate(((1.55, 1.3, 0.02, 0.02), (2.6, 1.28, 0.02, -0.03), (2.05, 1.31, 0.385, 0.05), (1.7, 0.45, 0.02, -0.16))):
        _bale(m, (x, y, z), (a_, 0.0), 80 + k)                                              # B1984: they were smooth boxes
    # a bucket and a halter on the front posts, a fork against the left wall
    _round(m, "t_galv", (0.0, -Dp / 2 - 0.2, 1.05), [(0.14, 0.0), (0.17, 0.29), (0.178, 0.3), (0.162, 0.3), (0.135, 0.02)], 18, lid="t_galv", base="t_galv")
    m.beam("t_iron", (0.0, -Dp / 2 - 0.1, 1.5), (0.0, -Dp / 2 - 0.2, 1.35), 0.015)
    m.beam("t_leather", (-W / 2 + 0.11, -Dp / 2 - 0.05, 1.7), (-W / 2 + 0.13, -Dp / 2 - 0.05, 1.25), 0.05, 0.015)
    m.beam("t_leather", (-W / 2 + 0.13, -Dp / 2 - 0.05, 1.25), (-W / 2 + 0.32, -Dp / 2 - 0.05, 1.32), 0.05, 0.015)
    m.beam("t_rope", (-W / 2 + 0.2, -Dp / 2 - 0.07, 1.3), (-W / 2 + 0.22, -Dp / 2 - 0.07, 0.55), 0.025)
    m.beam("t_wood", (-W / 2 + 0.2, 1.6, 0.03), (-W / 2 + 0.2, 1.35, 1.45), 0.035)
    for k in range(4):
        m.beam("t_iron", (-W / 2 + 0.2 + 0.05 * (k - 1.5), 1.62, 0.02), (-W / 2 + 0.2 + 0.05 * (k - 1.5), 1.64, 0.32), 0.012)
    m.box("t_iron", (-W / 2 + 0.2, 1.63, 0.33), (0.2, 0.03, 0.03))
    return m.finish()


def signpost():
    m = Mesh("Signpost")
    m.box("t_wood_old", (0, 0, 1.3), (0.13, 0.13, 2.9))
    m.cyl("t_timber", (0, 0, 2.75), 0.11, 0.12, sides=4, r1=0.02, rot=Matrix.Rotation(math.radians(45), 4, 'Z') @ Matrix.Translation((0, 0, 0)))
    return m.finish()


def sign_board():
    """Arrow board: rectangle from x = -0.1 to -1.25 (Unity +X) with a point to -1.45; text on both faces."""
    m = Mesh("SignBoard")
    t = 0.045
    pts = [(-0.08, -0.14), (-1.25, -0.14), (-1.45, 0.0), (-1.25, 0.14), (-0.08, 0.14)]
    m.prism("t_wood", [(a, z) for a, z in pts], 'y', -t / 2, t / 2)
    # text faces slightly proud of the board
    for y in (-t / 2 - 0.004, t / 2 + 0.004):
        q = [(-0.14, y, -0.13), (-1.2, y, -0.13), (-1.2, y, 0.13), (-0.14, y, 0.13)]
        m.poly("t_sign", q if y > 0 else q[::-1])
    ob = m.finish()
    set_uv_rect(ob, "t_sign", 0, 0, 1, 1, 0, 2)
    return ob


def flat_sign(name, w, hgt, posts):
    m = Mesh(name)
    t = 0.06
    z0 = 1.75 if posts else 0.0
    m.box("t_timber", (0, 0, z0), (w + 0.16, t, hgt + 0.16))
    for y in (-t / 2 - 0.004, t / 2 + 0.004):
        q = [(w / 2, y, z0 - hgt / 2), (-w / 2, y, z0 - hgt / 2), (-w / 2, y, z0 + hgt / 2), (w / 2, y, z0 + hgt / 2)]
        m.poly("t_sign", q if y > 0 else q[::-1])
    if posts:
        for x in (-w / 2 - 0.25, w / 2 + 0.25):
            m.box("t_wood_old", (x, 0, 1.05), (0.16, 0.16, 2.4))
        m.box("t_wood_old", (0, 0, 2.3), (w + 0.9, 0.16, 0.16))
    ob = m.finish()
    set_uv_rect(ob, "t_sign", 0, 0, 1, 1, 0, 2)
    return ob


def lamp(path):
    bpy.ops.import_scene.gltf(filepath=path)
    obs = [o for o in bpy.context.selected_objects if o.type == 'MESH']
    for o in obs:
        decimate(o, 0.15)
        o.parent = None
        o.name = "StreetLamp"
    bpy.ops.object.select_all(action='DESELECT')
    for o in obs:
        o.select_set(True)
    bpy.ops.object.transform_apply(location=False, rotation=True, scale=True)
    for o in obs:
        for slot in o.material_slots:
            slot.material.name = {"street_lamp_01": "lamp", "street_lamp_01_glass": "lamp_glass",
                                  "street_lamp_01_bulb": "lamp_bulb"}.get(slot.material.name, slot.material.name)
    return obs


def fort_pieces(path):
    bpy.ops.import_scene.gltf(filepath=path)
    want = {"tower_round": "FortTower", "wall_thin_straight_01": "FortWall", "wall_thin_straight_04": "FortWallShort",
            "wall_thin_gate_01": "FortGate"}
    out = {}
    for o in list(bpy.context.scene.objects):
        if o.type != 'MESH':
            continue
        key = o.name.replace("modular_fort_01_", "")
        if key not in want:
            bpy.data.objects.remove(o, do_unlink=True)
            continue
        o.parent = None
        bb = [o.matrix_world @ Vector(v) for v in o.bound_box]
        cx = (min(v.x for v in bb) + max(v.x for v in bb)) / 2
        cy = (min(v.y for v in bb) + max(v.y for v in bb)) / 2
        zmin = min(v.z for v in bb)
        o.matrix_world = Matrix.Translation((-cx, -cy, -zmin)) @ o.matrix_world
        bpy.ops.object.select_all(action='DESELECT')
        o.select_set(True)
        bpy.context.view_layer.objects.active = o
        bpy.ops.object.transform_apply(location=True, rotation=True, scale=True)
        for slot in o.material_slots:
            slot.material.name = slot.material.name.replace("modular_fort_01_", "fort_").replace("_1", "")
        o.name = want[key]
        out[want[key]] = o
    return out


# ------------------------------------------------------------------ pass 3 landmarks: mine, cave mouth, city
def sheave_wheel(m, x, z, r=1.25, spokes=8):
    """A mine's winding wheel: an open iron rim with a groove for the rope, a hub on its axle, and spokes, so the sky
    shows through it. A solid disc read as a black blob on top of the tower (B1843)."""
    n = 28
    prof = [(r, -0.09), (r, -0.05), (r - 0.06, 0.0), (r, 0.05), (r, 0.09), (r - 0.16, 0.07), (r - 0.16, -0.07)]
    q = len(prof)
    at = lambda i, k: (x + prof[k % q][1], math.cos(i / n * math.tau) * prof[k % q][0], z + math.sin(i / n * math.tau) * prof[k % q][0])
    for i in range(n):
        for k in range(q):
            m.poly("t_iron", [at(i, k), at(i, k + 1), at(i + 1, k + 1), at(i + 1, k)])
    across = Matrix.Rotation(math.radians(90), 4, 'Y')
    m.cyl("t_iron", (x - 0.15, 0, z), 0.2, 0.3, sides=12, rot=across)                # hub
    m.cyl("t_iron", (x - 0.26, 0, z), 0.06, 0.52, sides=8, rot=across)               # axle, into its bearings
    for i in range(spokes):
        a = (i + 0.5) / spokes * math.tau
        d = (math.cos(a), math.sin(a))
        m.beam("t_iron", (x, d[0] * 0.17, z + d[1] * 0.17), (x, d[0] * (r - 0.13), z + d[1] * (r - 0.13)), 0.07)


def mine_headframe():
    """Timber headframe over the shaft: four raked legs, braces, sheave deck with two wheels, back stays."""
    m = Mesh("MineHeadframe")
    H, b, t = 14.0, 3.2, 1.25                       # height, half base, half top
    legs = [((sx * b, sy * b, -0.4), (sx * t, sy * t, H)) for sx in (-1, 1) for sy in (-1, 1)]
    for a, c in legs:
        m.beam("t_timber", a, c, 0.42)
    def at(sx, sy, z):
        k = b + (t - b) * z / H
        return (sx * k, sy * k, z)
    levels = [0.6, 4.2, 7.8, 11.2, H - 0.2]
    for z in levels:
        for (ax, ay), (bx, by) in (((-1, -1), (1, -1)), ((1, -1), (1, 1)), ((1, 1), (-1, 1)), ((-1, 1), (-1, -1))):
            m.beam("t_timber", at(ax, ay, z), at(bx, by, z), 0.3)
    for z0, z1 in zip(levels[:-1], levels[1:]):
        for (ax, ay), (bx, by) in (((-1, -1), (1, -1)), ((1, -1), (1, 1)), ((1, 1), (-1, 1)), ((-1, 1), (-1, -1))):
            m.beam("t_timber", at(ax, ay, z0), at(bx, by, z1), 0.2)
    m.box("t_wood", (0, 0, H + 0.12), (3.6, 3.6, 0.24))                             # sheave deck
    for x in (-0.45, 0.45):                                                          # two sheave wheels
        sheave_wheel(m, x, H + 1.75)
        for sy in (-1, 1):
            for sx in (-1, 1):                                                       # its bearers, one pair on each side
                m.beam("t_wood_old", (x + sx * 0.24, sy * 1.5, H + 0.2), (x + sx * 0.24, 0, H + 1.75), 0.13)
    for sx in (-1, 1):                                                               # back stays to the winding house
        m.beam("t_wood_old", (sx * 1.0, 9.5, -0.4), (sx * t, t, H - 0.4), 0.38)
    m.beam("t_wood_old", (-1.0, 6.3, 4.8), (1.0, 6.3, 4.8), 0.26)
    m.beam("t_iron", (0.45, 0, H + 1.75), (0.45, 10.5, 2.2), 0.05)                   # hoist rope to the winder
    m.beam("t_iron", (-0.45, 0, H + 2.9), (-0.45, 0, 0.0), 0.05)                     # rope down the shaft
    # shaft collar: timber curb and a dark mouth
    for sx, sy, w, d in ((0, -1.7, 3.8, 0.4), (0, 1.7, 3.8, 0.4), (-1.7, 0, 0.4, 3.0), (1.7, 0, 0.4, 3.0)):
        m.box("t_wood_old", (sx, sy, 0.25), (w, d, 0.9))
    m.box("c_dark", (0, 0, 0.3), (3.0, 3.0, 0.12))
    # winding house: corrugated shed on a stone footing
    m.box("t_stone", (0, 12.5, 0.2), (6.4, 5.4, 0.8))
    m.box("t_corr_old", (0, 12.5, 2.2), (5.9, 4.9, 3.4))
    import random as _r
    rnd = _r.Random(2760)                                                         # B1984: sheets of different ages on a timber frame (it was one pale box)
    for k in range(6):
        x = -2.5 + 1.0 * k
        for y in (9.995, 15.005):
            if y < 12 and k in (2, 3):
                continue
            m.box(("t_roof_rust", "t_corr_old", "t_corr_old")[rnd.randrange(3)], (x, y + rnd.uniform(-0.006, 0.006), 2.2), (1.02, 0.03, 3.38))
    for k in range(5):
        y = 10.5 + 1.0 * k
        for sx in (-1, 1):
            m.box(("t_roof_rust", "t_corr_old", "t_corr_old")[rnd.randrange(3)], (sx * (2.995 + rnd.uniform(-0.006, 0.006)), y, 2.2), (0.03, 1.02, 3.38))
    _prism(m, "t_corr_old", (0, 12.5, 3.84), 5.4, 5.9, 1.27, along="y")
    slope = math.atan2(1.45, 3.3)
    for sx in (-1, 1):
        for k in range(5):
            m.box(("t_roof_rust", "t_corr_old", "t_roof_rust")[(k + (sx > 0)) % 3], (sx * 1.72, 10.34 + 1.08 * k, 5.34 - 1.72 * 1.45 / 3.3 + 0.008 * (k % 2)), (3.66, 1.14, 0.025), rot=(0, sx * slope, 0))
        for y in (10.0, 15.0):
            m.box("t_timber", (sx * 3.0, y, 2.15), (0.17, 0.17, 3.4))
        m.beam("t_timber", (sx * 3.42, 9.82, 3.78), (0, 9.82, 5.26), 0.05, 0.16)
        m.beam("t_timber", (sx * 3.42, 15.18, 3.78), (0, 15.18, 5.26), 0.05, 0.16)
    m.box("t_corr_old", (0.12, 12.5, 5.34), (0.34, 5.5, 0.02), rot=(0, slope, 0))
    m.box("t_corr_old", (-0.12, 12.5, 5.34), (0.34, 5.5, 0.02), rot=(0, -slope, 0))
    for k in range(6):                                                            # double plank doors under the rope's slot
        m.box("t_wood_old", (-0.8 + 0.32 * k, 9.96, 1.62), (0.31, 0.06, 2.2))
    for sx in (-1, 1):
        for z in (0.95, 2.3):
            m.box("t_timber", (sx * 0.49, 9.915, z), (0.9, 0.035, 0.15))
        m.beam("t_timber", (sx * 0.9, 9.915, 1.04), (sx * 0.08, 9.915, 2.2), 0.03, 0.12)
        m.box("t_timber", (sx * 1.07, 9.94, 1.7), (0.15, 0.1, 2.4))
    m.box("t_timber", (0, 9.94, 2.93), (2.4, 0.12, 0.17))
    for x in (-2.0, 2.0):
        m.box("t_glass", (x, 9.97, 2.4), (0.96, 0.04, 0.86))
        for d in (-0.5, 0.5):
            m.box("t_wood_gray", (x + d, 9.94, 2.4), (0.09, 0.08, 1.04))
            m.box("t_wood_gray", (x, 9.94, 2.4 + d * 0.94), (1.1, 0.09, 0.09))
        for d in (-0.16, 0.16):
            m.box("t_wood_gray", (x + d, 9.945, 2.4), (0.03, 0.03, 0.86))
        m.box("t_wood_gray", (x, 9.945, 2.4), (0.96, 0.03, 0.03))
    return m.finish()


def mine_shed():
    """The mine's tool and change house: a fieldstone footing, weathered upright boards with battens, corner posts, rusting
    iron on rafters that show under the eaves, a ledged door up a step, paned windows, a stovepipe, and timber props,
    tools and a lamp outside (B1984: it was a plain box with a door painted on). Walls and roof keep their size."""
    import random as _r
    rnd = _r.Random(2786)
    m = Mesh("MineShed")
    m.box("t_stone", (0, 0, 0.15), (8.4, 5.4, 0.7))
    m.box("t_wood_old", (0, 0, 1.9), (7.9, 4.9, 3.0))
    for sy in (-1, 1):                                                            # upright boards, none quite flush, battens over the joints
        for k in range(32):
            x = -4 + 8.0 * (k + 0.5) / 32
            m.box("t_wood_gray" if rnd.random() < 0.86 else "t_wood_old", (x, sy * (2.47 + rnd.uniform(0, 0.012)), 1.94 + rnd.uniform(-0.03, 0.02)), (0.244, 0.05, 2.9))
            if k:
                m.box("t_wood_old", (x - 0.125, sy * 2.515, 1.95), (0.045, 0.025, 2.9))
    for sx in (-1, 1):
        for k in range(20):
            y = -2.5 + 5.0 * (k + 0.5) / 20
            top = 4.52 - abs(y) * 0.431                                           # up to the slope of the roof
            m.box("t_wood_gray" if rnd.random() < 0.86 else "t_wood_old", (sx * (3.97 + rnd.uniform(0, 0.012)), y, (0.48 + top) / 2), (0.05, 0.244, top - 0.48))
        for y in (-2.5, 2.5):
            m.box("t_timber", (sx * 4.0, y, 1.92), (0.17, 0.17, 2.96))            # corner posts
    slope = math.atan2(1.25, 2.9)
    for sy in (-1, 1):                                                            # the iron lies on rafters, its edge ragged over the eave
        for k in range(9):
            x = -4.25 + 8.5 * k / 8
            m.beam("t_timber", (x, sy * 3.0, 3.13), (x, sy * 0.05, 4.42), 0.09, 0.13)
        for k in range(8):                                                        # eight sheets to a side, some newer than others
            x = -3.85 + 1.1 * k
            n = 1.45 + rnd.uniform(-0.03, 0.03)
            m.box(("t_roof_rust", "t_corr_old", "t_roof_rust", "t_roof_rust", "t_corr_old")[(k * 3 + (sy > 0)) % 5],
                  (x, sy * (n + 0.02) * 0.995, 4.66 - n * 1.25 / 2.9 + 0.008 * (k % 2)), (1.17, 3.24, 0.022), rot=(-sy * slope, 0, 0))
        m.box("t_timber", (0, sy * 2.98, 3.30), (8.7, 0.04, 0.16))
    m.box("t_corr_old", (0, 0.11, 4.70), (8.84, 0.30, 0.02), rot=(-slope, 0, 0))    # the ridge cap
    m.box("t_corr_old", (0, -0.11, 4.70), (8.84, 0.30, 0.02), rot=(slope, 0, 0))
    m.box("t_iron", (-1.6, -2.50, 1.55), (1.16, 0.06, 2.16))                      # the doorway, and a ledged and braced door in it
    for k in range(5):
        m.box("t_wood", (-1.6 - 0.44 + 0.22 * k, -2.55, 1.55), (0.212, 0.045, 2.08))
    for z in (0.85, 2.3):
        m.box("t_wood_old", (-1.6, -2.585, z), (1.04, 0.03, 0.14))
        m.box("t_iron", (-1.95, -2.605, z), (0.4, 0.012, 0.045))                  # strap hinges
    m.beam("t_wood_old", (-2.05, -2.585, 0.94), (-1.15, -2.585, 2.2), 0.03, 0.12)
    for sx in (-1, 1):
        m.box("t_timber", (-1.6 + sx * 0.64, -2.55, 1.6), (0.13, 0.1, 2.3))
    m.box("t_timber", (-1.6, -2.56, 2.76), (1.5, 0.12, 0.15))
    _tube(m, "t_iron", [(-1.2, -2.60, 1.45), (-1.2, -2.66, 1.47), (-1.2, -2.66, 1.63), (-1.2, -2.60, 1.65)], 0.011, sides=6)
    m.box("t_timber", (-1.6, -2.86, 0.38), (1.5, 0.36, 0.16))                     # a step
    for x in (1.2, 3.0):                                                          # windows: six small panes, a sill, a frame
        m.box("t_glass", (x, -2.53, 2.1), (0.98, 0.03, 0.88))
        for dx in (-0.53, 0.53):
            m.box("t_wood_gray", (x + dx, -2.555, 2.1), (0.1, 0.07, 1.08))
        for dz in (-0.49, 0.49):
            m.box("t_wood_gray", (x, -2.555, 2.1 + dz), (1.16, 0.07 if dz > 0 else 0.13, 0.1))
        for dx in (-0.165, 0.165):
            m.box("t_wood_gray", (x + dx, -2.55, 2.1), (0.03, 0.03, 0.9))
        m.box("t_wood_gray", (x, -2.55, 2.1), (1.0, 0.03, 0.03))
    _round(m, "t_rust", (2.9, 1.3, 3.6), [(0.1, 0.0), (0.1, 1.75)], 14)            # stovepipe, flashed at the roof, with its cap
    _round(m, "t_galv", (2.9, 1.3, 4.06), [(0.24, 0.0), (0.12, 0.16)], 14)
    _round(m, "t_rust", (2.9, 1.3, 5.36), [(0.19, 0.0), (0.02, 0.12)], 14, base="t_rust")
    for k in range(7):                                                            # timber props stacked outside
        row = 1 if k > 3 else 0
        y = -1.2 + 0.40 * (k - 4 * row) + 0.2 * row
        _log(m, (-4.65, y, 0.18 + 0.33 * row), (-7.2 + rnd.uniform(-0.15, 0.15), y, 0.18 + 0.33 * row), 0.19, seed=k, taper=0.92, wander=0.02, sides=12)
    for k, (x, lean) in enumerate(((0.05, 0.05), (0.3, -0.04))):                  # a shovel and a long bar leaned on the wall
        m.beam("t_wood", (x, -2.9, 0.5), (x + lean, -2.56, 1.85), 0.034)
    m.box("t_rust", (0.045, -2.93, 0.34), (0.22, 0.02, 0.32), rot=(-0.24, 0, 0))
    m.beam("t_iron", (-1.6, -2.56, 2.95), (-1.6, -2.84, 3.0), 0.025)               # the lamp over the door
    _round(m, "t_galv", (-1.6, -2.84, 2.88), [(0.15, 0.0), (0.05, 0.09), (0.03, 0.12)], 14)
    m.cyl("lamp_bulb", (-1.6, -2.84, 2.83), 0.045, 0.06, sides=8)
    return m.finish()


def ore_cart():
    """A mine's ore tub: a planked body flared on iron bands, corner straps, a brake lever and couplings, on spoked flanged
    wheels, loaded with broken ore (B1984: it was four boards on disks)."""
    import random as _r
    rnd = _r.Random(2800)
    m = Mesh("OreCart")
    rx_ = Matrix.Rotation(math.radians(90), 4, 'Y')
    for sx in (-0.33, 0.33):                                                      # the frame, its buffers and the couplings
        m.box("t_iron", (sx, 0, 0.42), (0.09, 1.86, 0.12))
    for sy in (-1, 1):
        m.box("t_timber", (0, sy * 0.88, 0.43), (0.92, 0.12, 0.15))
        _tube(m, "t_iron", [(0.05 * math.cos(math.tau * k / 10), sy * (1.0 + 0.055 * math.sin(math.tau * k / 10)), 0.41) for k in range(10)], 0.012, sides=6, closed=True)
    m.box("t_wood_old", (0, 0, 0.5), (0.94, 1.66, 0.05))
    z0, z1, w0, w1, l0, l1 = 0.5, 1.34, 0.46, 0.60, 0.80, 0.90                    # the body opens upward
    P = lambda t, sx, v: Vector((sx * (w0 + (w1 - w0) * t), v * (l0 + (l1 - l0) * t), z0 + (z1 - z0) * t))
    for k in range(4):
        a, b = k / 4 + 0.006, (k + 1) / 4 - 0.006
        t = (a + b) / 2
        for sx in (-1, 1):                                                        # four planks to each side, four to each end
            m.beam("t_wood_old", P(t, sx, -1), P(t, sx, 1), 0.05, (b - a) * 0.85)
        for sy in (-1, 1):
            m.beam("t_wood_old", P(t, -1, sy), P(t, 1, sy), 0.05, (b - a) * 0.85)
    for sx in (-1, 1):
        for v in (-0.55, 0.55):                                                   # iron bands up the sides and over the rim
            m.beam("t_rust", P(0, sx, v) + Vector((sx * 0.03, 0, -0.03)), P(1, sx, v) + Vector((sx * 0.03, 0, 0.02)), 0.012, 0.07)
        for sy in (-1, 1):
            m.beam("t_rust", P(0, sx, sy) + Vector((sx * 0.022, sy * 0.022, -0.02)), P(1, sx, sy) + Vector((sx * 0.022, sy * 0.022, 0.02)), 0.075)
        m.beam("t_rust", P(1, sx, -1.03), P(1, sx, 1.03), 0.065, 0.02)
    for sy in (-1, 1):
        m.beam("t_rust", P(1, -1, sy), P(1, 1, sy), 0.065, 0.02)
    m.box("t_orebed", (0, 0, 1.18), (1.06, 1.62, 0.06))                           # the load: broken rock heaped over the rim
    for k in range(46):
        x, y = rnd.uniform(-0.46, 0.46), rnd.uniform(-0.72, 0.72)
        r = rnd.uniform(0.075, 0.16)
        z = 1.2 + 0.20 * (1 - (x / 0.55) ** 2) * (1 - (y / 0.85) ** 2) + rnd.uniform(-0.03, 0.03)
        _blob(m, "t_menhir" if k % 3 else "t_orebed", (x, y, z), (r, r * rnd.uniform(0.7, 1.1), r * rnd.uniform(0.6, 0.9)), 300 + k, sub=1, rough=0.5, freq=1.4)
    for sy in (-1, 1):
        m.cyl("t_iron", (-0.48, sy * 0.5, 0.25), 0.03, 0.96, sides=8, rot=rx_)     # axles
        for sx in (-1, 1):
            x = sx * 0.40
            ring = [Vector((x, sy * 0.5 + 0.215 * math.cos(math.tau * k / 20), 0.25 + 0.215 * math.sin(math.tau * k / 20))) for k in range(20)]
            _tube(m, "t_iron", ring, 0.034, sides=6, closed=True)
            lip = [Vector((x - sx * 0.035, sy * 0.5 + 0.245 * math.cos(math.tau * k / 20), 0.25 + 0.245 * math.sin(math.tau * k / 20))) for k in range(20)]
            _tube(m, "t_iron", lip, 0.016, sides=5, closed=True)                  # the flange inside the rail
            m.cyl("t_iron", (x - 0.06, sy * 0.5, 0.25), 0.06, 0.12, sides=10, rot=rx_)
            for k in range(6):
                a = math.tau * k / 6 + 0.3
                m.beam("t_iron", (x, sy * 0.5, 0.25), (x, sy * 0.5 + 0.2 * math.cos(a), 0.25 + 0.2 * math.sin(a)), 0.035, 0.05)
    m.beam("t_iron", (0.64, -0.1, 0.42), (0.70, 0.62, 0.98), 0.03, 0.02)           # brake lever
    m.box("t_wood_old", (0.56, -0.12, 0.3), (0.07, 0.16, 0.14))
    return m.finish()


def mine_track():
    """6 m of narrow-gauge track along local X."""
    m = Mesh("MineTrack")
    for k in range(9):
        m.box("t_timber", (-2.67 + k * 0.667, 0.02 * ((k * 5) % 3 - 1), 0.06), (0.2, 1.3, 0.12), rot=(0, 0, 0.02 * ((k * 7) % 3 - 1)))
        for sy in (-1, 1):
            for q in (-1, 1):
                m.box("t_rust", (-2.67 + k * 0.667 + 0.03 * q, sy * 0.38 + 0.05 * q, 0.13), (0.03, 0.03, 0.03))
    for sy in (-1, 1):
        _rail(m, (-3.0, sy * 0.38, 0.118), (3.0, sy * 0.38, 0.118), 0.62)
    return m.finish()


def cave_mouth(path=None, open_back=False, rock="rock_face"):
    """A rock outcrop with an arched cave mouth in it. Front (the mouth) is Blender -Y; the mouth is about 5 m wide and
    high and its floor is open to walk into. The outcrop, the arch and the short tunnel are one skin: rings that start at
    the cave's first cross-section (cave_layout: 4.8 x 4.9 m at y 6.8), come out through the tunnel, turn over the lip and
    spread over the face to the hill behind. (Until B1984 it was a smooth dome clad in scanned sheets with a square box
    for a doorway: build 3765 showed a brown bell with a door in it, and daylight past the box's corner.)
    rock: the face's material (pale stone for the one in the desert hills). path is no longer used."""
    import random
    from mathutils import noise
    rnd = random.Random(7)
    N = 132                                               # points over the arch, plus two below the floor on each side
    def n3(x, y, z, f, s_=0.0):
        return noise.noise(Vector((x * f + s_, y * f + 1.7 * s_, z * f - s_)))
    def ring(w, h_, pw, rough, seed):
        """An arch: (x, z) from its right foot over the top to its left foot."""
        out = [(w, -1.6), (w, -0.7)]
        for i in range(N + 1):
            a = math.pi * i / N
            k = 1 + rough * (0.5 + 0.5 * noise.noise(Vector((3.1 * math.cos(a) + seed, 2.9 * math.sin(a), seed * 0.7)))) \
                + rough * 0.5 * max(0.0, noise.noise(Vector((9.0 * math.cos(a), 9.0 * math.sin(a), seed))))
            out.append((w * math.cos(a) * k, h_ * max(0.0, math.sin(a)) ** pw * k))
        return out + [(-w, -0.7), (-w, -1.6)]
    rows = []                                             # (points, material index)
    # the lip inside: closes the join with the cave beyond, seen from within
    if open_back:
        rows.append(([Vector((x, 7.75, z)) for x, z in ring(3.1, 5.7, 0.7, 0.0, 0.0)], 1))
    TUN = 13
    for j in range(TUN + 1):
        f = j / TUN                                       # 0 at the cave, 1 at the mouth
        e = f * f * (3 - 2 * f)
        rr = ring(2.2 + 0.42 * e, 4.5 + 0.55 * e, 0.7 - 0.12 * e, 0.16 * min(1.0, 4 * f) + 0.08 * e, 1.0 + 0.35 * j)
        y = 7.7 - 8.1 * f
        rows.append(([Vector((x, y + 0.5 * n3(x, y, z, 0.7, 4.0) * min(1.0, 3 * f) * min(1.0, 2.5 * (1 - f) + 0.4), z)) for x, z in rr], 1))
    lip = rows[-1][0]
    T = 58
    K = len(lip)
    for j in range(1, T + 1):
        f = j / T
        t_ = f ** 1.25 * 1.42                             # 1 = the outcrop's outline, more = back into the hill
        pts = []
        for i in range(K):
            u = min(1.0, max(0.0, (i - 2) / N))
            a = math.pi * u
            foot = i < 2 or i > K - 3
            ca, sa = math.cos(a), max(0.0, math.sin(a))
            big = 1 + 0.16 * noise.noise(Vector((2.1 * ca, 2.1 * sa, 11.0))) + 0.07 * noise.noise(Vector((6.0 * ca, 6.0 * sa, 3.0)))
            ox, oz = 13.2 * ca * big, 11.2 * sa ** 0.62 * big
            x0, z0 = lip[i].x, lip[i].z
            m_ = min(1.0, t_)
            x, z = x0 + (ox - x0) * m_, z0 + (oz - z0) * m_
            if foot:
                z = z0
            y = -0.4 + 5.6 * m_ ** 2.6
            over = max(0.0, t_ - 1.0) / 0.42              # behind the outline: back and a little in, under the hill's turf
            y += 9.0 * over
            x *= 1 - 0.07 * over
            z = z * (1 - 0.10 * over) if z > 0 else z
            p = Vector((x, y, z))
            # outward: the way you look at it from the front, turning to the side and the top toward the outline
            r_ = math.hypot(x, max(z, 0.0)) or 1.0
            q = m_ ** 1.6
            d = Vector((x / r_ * q, -(1 - 0.75 * q), max(z, 0.0) / r_ * q)).normalized()
            keep = min(1.0, t_ / 0.13)                    # the lip keeps the arch's own line
            keep = keep * keep * (3 - 2 * keep)
            w_ = Vector((p.x, p.y * 0.6, p.z))
            lay = p.z / 1.05 + 0.9 * n3(p.x, p.y, p.z, 0.13, 2.0) + 0.05 * p.x     # beds about a meter thick, dipping a little
            fr = lay - math.floor(lay)
            bed = noise.noise(Vector((math.floor(lay) * 3.7, 0.15 * p.x, 5.0)))    # each bed stands out or sits back by its own measure
            dist, cells = noise.voronoi(Vector((w_.x * 0.52, w_.y * 0.4, lay * 0.62)))
            c0 = cells[0]
            block = noise.cell(c0 * 7.3)                                            # so does each block between its joints
            crack = max(0.0, 1 - (dist[1] - dist[0]) / 0.09)
            push = 1.25 * n3(p.x, p.y, p.z, 0.16, 6.0) + 0.42 * (1 - fr) ** 1.6 + 0.7 * bed + 0.55 * (block - 0.5) - 0.30 * crack \
                + 0.16 * n3(p.x, p.y, p.z, 1.3, 8.0) + 0.06 * n3(p.x, p.y, p.z, 3.4, 9.0)
            p += d * push * (0.12 + 0.88 * keep) * (0.5 if foot else 1.0)
            if i <= 2 or i >= K - 3:
                p.z = min(p.z, z0 if foot else 0.0)
            pts.append(p)
        rows.append((pts, 0))
    bm = bmesh.new()
    V = [[bm.verts.new(p) for p in pts] for pts, _m in rows]
    for j in range(len(V) - 1):
        for i in range(K - 1):
            f = bm.faces.new((V[j][i], V[j][i + 1], V[j + 1][i + 1], V[j + 1][i]))
            f.material_index = rows[j + 1][1] if j else 1
    bm.normal_update()
    probe = min((f for f in bm.faces if f.material_index == 0), key=lambda f: (f.calc_center_median() - Vector((6, 0, 4))).length)
    if probe.normal.y > 0:
        for f in bm.faces:
            f.normal_flip()
    bmesh.ops.triangulate(bm, faces=bm.faces[:], quad_method='SHORT_EDGE')
    uvl = bm.loops.layers.uv.new("UVMap")
    me = bpy.data.meshes.new("CaveMound")
    bm.to_mesh(me)
    bm.free()
    for n_ in (rock, "cave_wall"):
        me.materials.append(bpy.data.materials.get(n_) or bpy.data.materials.new(n_))
    mound = bpy.data.objects.new("CaveMound", me)
    bpy.context.scene.collection.objects.link(mound)
    _box_uv(mound, 4.0)
    soften(mound, angle=42.0)
    # blocks that have come off the face, on both sides of the way in
    t = Mesh("CaveRock")
    for q in range(15):
        sx = -1 if q % 2 else 1
        r = rnd.uniform(0.28, 0.6) if q > 4 else rnd.uniform(0.8, 1.35)
        x = sx * rnd.uniform(4.2 + r, 10.5)
        _blob(t, rock, (x, -1.0 - rnd.uniform(0.2, 2.2) + 0.03 * x * x * 0.6, 0.1 + r * 0.2), (r, r * rnd.uniform(0.65, 0.9), r * rnd.uniform(0.55, 0.8)),
              20 + q, sub=3 if r > 0.7 else 2, rough=0.6, freq=1.5)
    if not open_back:
        t.box("c_dark", (0, 7.9, 2.3), (7.0, 0.3, 7.0))
    rocks = t.finish()
    _box_uv(rocks, 4.0, only=rock)
    soften(rocks, angle=45.0)
    return [mound, rocks]


def cave_system(k):
    """An explorable cave (B524) behind a CaveMouthOpen: the passage and chambers of cave_layout.layout(k), as a few
    inward-facing rock pieces (each lit by its own lanterns in Unity: URP lights at most 8 per piece), a gravel floor,
    lanterns on iron posts, glowing crystals and a few stalagmites. Empties named CaveLight mark where WorldTown puts
    a point light. The mouth's own tunnel ends at y 7.8; this starts at y 6.8."""
    import cave_layout
    from mathutils import noise
    L = cave_layout.layout(k)
    MINE_ = bool(L.get("mine"))
    st = L["stations"]
    NF, NA = 9, 30                                        # floor points across, wall and roof points over the arch
    POOLS = cave_pools(k, L)                              # (x, y, a, b, turn, depth): hollows in the floor that hold water (B1924)

    def dip(px, py):
        """How far the floor is sunk at (px, py) for the pools."""
        d = 0.0
        for (cx, cy, a, b, turn, depth) in POOLS:
            e = _pool_e(px - cx, py - cy, a, b, turn)
            if e < 1.1:
                t_ = max(0.0, min(1.0, (e - 0.3) / 0.8))
                d = max(d, depth * (1 - t_ * t_ * (3 - 2 * t_)))
        return d

    def ring_list(line, smooth_start):
        rings = []
        for j, (x, y, fl, w, hgt) in enumerate(line):
            nx, ny = cave_layout._normal(line, j)
            pts = []
            for i in range(NF):
                u = -1 + 2 * i / (NF - 1)
                px, py = x + nx * u * w / 2 * 0.94, y + ny * u * w / 2 * 0.94
                # uneven floor: nearly level down the middle for riding, bumpier toward the walls, rising into rubble
                bump = (0.05 + 0.2 * abs(u) ** 2) * noise.noise(Vector((px * 0.7, py * 0.7, 3.0))) + \
                    0.03 * noise.noise(Vector((px * 2.3, py * 2.3, 5.0)))
                pts.append(Vector((px, py, fl + bump + 0.3 * max(0.0, abs(u) - 0.7) / 0.3)))
            for i in range(1, NA):
                a = math.pi * i / NA
                # a mine drift (B1454) is cut square: near-upright walls and a flat back, and less rough
                lat, up = math.cos(a) * w / 2, hgt * math.sin(a) ** (0.3 if MINE_ else 0.7)
                q = Vector((x + nx * lat, y + ny * lat, fl + up))
                k_ = 1 + (0.45 if MINE_ else 1.0) * (0.2 * noise.noise(q * 0.2) + 0.09 * noise.noise(q * 0.75)) + 0.07 * noise.noise(q * 2.2)
                # rock strata: layers about 0.8 m high that stick out at their base and cut back above, so the
                # walls read as fractured bands with ledges instead of a smooth tube (walls only, not the roof)
                wall = abs(math.cos(a)) ** 0.8
                sv = (fl + up) / 0.8 + 0.7 * noise.noise(q * 0.35)
                fr = sv - math.floor(sv)
                k_ += wall * (0.2 * (1 - fr) ** 3 - 0.05) * (1 + 0.5 * noise.noise(q * 0.6))
                if smooth_start and j < 8:
                    k_ = 1 + (k_ - 1) * j / 8             # smooth where it meets the mouth's straight tunnel
                pts.append(Vector((x + nx * lat * k_, y + ny * lat * k_, fl + up * k_)))
            pts.append(pts[0].copy())                     # closing copy, so the wall texture has no wrap seam
            rings.append(pts)
        return rings

    def inside(p, br):
        """True where point p lies well inside the cross-section of side branch br near its start."""
        for j in range(min(8, len(br))):
            x, y, fl, w, hgt = br[j]
            nx, ny = cave_layout._normal(br, j)
            dx, dy = p.x - x, p.y - y
            lat = abs(dx * nx + dy * ny)
            along = abs(dx * ny - dy * nx)
            if along > cave_layout.STEP * 0.75 or lat > w / 2 * 0.62:
                continue
            if fl + 0.2 < p.z < fl + 0.7 * hgt * max(0.0, 1 - (lat / (w / 2)) ** 2) ** 0.35:
                return True
        return False

    def opening(quad, br):
        """A main-passage wall face whose middle lies inside a side branch's mouth is cut away. The branch flares
        where it meets the chamber wall, so the ragged hole stays inside it and nothing beyond can show through."""
        return inside(sum((v.co for v in quad), Vector()) / 4, br)

    def densify(line):
        """Half-step cross-sections (0.75 m apart), so the rock's bumps and ledges show along the passage too."""
        out = []
        for a, b in zip(line, line[1:]):
            out.append(a)
            out.append(tuple((p + q) / 2 for p, q in zip(a, b)))
        return out + [line[-1]]

    obs = []
    SEG = 28
    HSTEP = cave_layout.STEP / 2
    lines = [(st, True, [])] + [(br, False, None) for br in L["branches"]]
    for li, (line0, is_main, _) in enumerate(lines):
        line = densify(line0)
        rings = ring_list(line, is_main)
        # The rock's beds lie level along both walls (B1984, build 3765: they ran up one wall, over the roof and down the
        # other, so every ledge drew them as a stack of bent ribs). The picture is measured up from the floor on each side
        # and meets itself at the crown; the measure is the mean of nine rings, so bumps and ledges do not shear it.
        half_up = []
        for pts in rings:
            arc = [0.0]
            for i in range(1, len(pts)):
                arc.append(arc[-1] + (pts[i] - pts[i - 1]).length)
            lo, hi = arc[NF - 1], arc[-1]
            half_up.append([a_ if i < NF - 1 else min(a_ - lo, hi - a_) for i, a_ in enumerate(arc)])
        bed_v = []
        for j in range(len(rings)):
            near_ = half_up[max(0, j - 4):j + 5]
            bed_v.append([sum(r_[i] for r_ in near_) / len(near_) for i in range(len(rings[0]))])
        for s0 in range(0, len(rings) - 1, SEG):
            s1 = min(len(rings) - 1, s0 + SEG)
            bm = bmesh.new()
            V = [[bm.verts.new(p) for p in rings[j]] for j in range(s0, s1 + 1)]
            uvl = bm.loops.layers.uv.new("UVMap")
            K = len(rings[0])
            for jj in range(len(V) - 1):
                for i in range(K - 1):
                    quad = (V[jj][i], V[jj + 1][i], V[jj + 1][i + 1], V[jj][i + 1])
                    if is_main and i >= NF - 1:
                        if any(opening(quad, br) for br in L["branches"]):
                            continue
                    f = bm.faces.new(quad)
                    f.material_index = 0 if i < NF - 1 else 1
                    f.smooth = True
                    for l in f.loops:
                        r_ = jj if l.vert in V[jj] else jj + 1
                        ii = V[r_].index(l.vert)
                        l[uvl].uv = ((s0 + r_) * HSTEP / 4.0, bed_v[s0 + r_][ii] / 4.0)
            if s1 == len(rings) - 1:                      # the far end: close the last ring onto a point
                x, y, fl, w, hgt = line[-1]
                hd = Vector((line[-1][0] - line[-2][0], line[-1][1] - line[-2][1], 0)).normalized()
                # the floor runs on level to its own end point; the walls close over it onto a point higher up
                cf = bm.verts.new(Vector((x, y, fl)) + hd * min(3.0, w * 0.3))
                cr = bm.verts.new(Vector((x, y, fl + hgt * 0.45)) + hd * min(2.2, w * 0.22))
                last = V[-1]
                tris = [(last[i], cf, last[i + 1], 0) for i in range(NF - 1)] + \
                       [(last[i], cr, last[i + 1], 1) for i in range(NF - 1, K - 1)] + \
                       [(last[NF - 1], cf, cr, 1), (last[K - 1], cr, cf, 1)]
                for (a0, b0, c0, mi) in tris:
                    f = bm.faces.new((a0, b0, c0))
                    f.material_index = mi
                    f.smooth = True
                    for l in f.loops:                     # measured across the passage, whichever way it heads
                        l[uvl].uv = ((l.vert.co.y * hd.x - l.vert.co.x * hd.y) / 4.0, l.vert.co.z / 4.0) if mi else (l.vert.co.x / 4.0, l.vert.co.y / 4.0)
            loose = [v for v in bm.verts if not v.link_faces]
            if loose:
                bmesh.ops.delete(bm, geom=loose, context='VERTS')
            # Pools (B1924): the floor is cut finer under and round each one (its points are up to 2 m apart across a
            # chamber, too coarse to hold a hollow), then sunk to the hollow's shape.
            under = []
            for f in bm.faces:
                if f.material_index != 0:
                    continue
                xs, ys = [v.co.x for v in f.verts], [v.co.y for v in f.verts]
                if any(min(xs) - 1.5 * max(a_, b_) < cx_ < max(xs) + 1.5 * max(a_, b_) and min(ys) - 1.5 * max(a_, b_) < cy_ < max(ys) + 1.5 * max(a_, b_)
                       for (cx_, cy_, a_, b_, _t, _d) in POOLS):
                    under.append(f)
            if under:
                bmesh.ops.subdivide_edges(bm, edges=list({e for f in under for e in f.edges}), cuts=4, use_grid_fill=True)
                for v in bm.verts:
                    if any(f.material_index == 0 for f in v.link_faces):
                        v.co.z -= dip(v.co.x, v.co.y)
            bm.normal_update()
            # inward: the floor's faces must look up
            if sum(f.normal.z for f in bm.faces if f.material_index == 0) < 0:
                for f in bm.faces:
                    f.normal_flip()
            # triangles from here, not left to the game's importer: the pools' wet rims are fitted to this very floor (B1924)
            bmesh.ops.triangulate(bm, faces=bm.faces[:], quad_method='FIXED')
            # How near the floor each point of the wall is (black at the floor, white from about 0.6 m up, more here and less there): World/CaveRock banks
            # the floor's gravel up against the rock there, where a ruled line ran along the passage (B1984).
            tone = bm.loops.layers.color.new("Foot")
            foot = {v for f in bm.faces if f.material_index == 0 for v in f.verts}
            fz_ = {}
            for v in foot:
                fz_.setdefault((round(v.co.x / 1.5), round(v.co.y / 1.5)), []).append(v.co)
            for f in bm.faces:
                for l in f.loops:
                    far_ = 1.0
                    if f.material_index == 1 and l.vert not in foot:
                        c_ = l.vert.co
                        high_ = 0.6 + 0.5 * noise.noise(Vector((c_.x * 0.45, c_.y * 0.45, 9.0)))
                        kx, ky = round(c_.x / 1.5), round(c_.y / 1.5)
                        for p_ in (q_ for ix in (-1, 0, 1) for iy in (-1, 0, 1) for q_ in fz_.get((kx + ix, ky + iy), ())):
                            far_ = min(far_, (p_ - c_).length / high_)
                    elif f.material_index == 1:
                        far_ = 0.0
                    l[tone] = (far_, far_, far_, 1.0)
            me = bpy.data.meshes.new("CaveRock%d" % len(obs))
            bm.to_mesh(me)
            bm.free()
            for m in ("cave_floor", "cave_wall"):
                me.materials.append(bpy.data.materials.get(m) or bpy.data.materials.new(m))
            ob = bpy.data.objects.new("CaveRock%d" % len(obs), me)
            bpy.context.scene.collection.objects.link(ob)
            obs.append(ob)
    # lanterns, crystals, stalagmites and stalactites
    import random as _r
    ALL = cave_layout.all_stations(L)
    rnd, rs = _r.Random(500 + k), _r.Random(9100 + k)

    def near(x, y):
        return min(ALL, key=lambda t_: (t_[0] - x) ** 2 + (t_[1] - y) ** 2)

    def roof_at(x, y, fl, hgt):
        q = Vector((x, y, fl + hgt))
        return fl + hgt * (1 + 0.2 * noise.noise(q * 0.2) + 0.09 * noise.noise(q * 0.75))

    DRIP = "cave_wall" if MINE_ else "cave_drip"

    def drip(rings, sides, tip, flute=0.1):
        """Dripstone through rings [(center, radius)], bottom up or top down: ribbed down its length as the water ran, its
        picture wrapped around it and running with the ribs (B1984, build 3766: the walls' level rock beds drew rings
        around every column)."""
        bm, up = t.bm, rings[-1][0].z > rings[0][0].z
        ph, n1 = rs.uniform(0, 6.283), rs.choice((3, 4, 5))
        big = max(r_ for _c, r_ in rings)
        turns, u0 = max(1, round(6.283 * big * 0.6 / 0.8)), rs.uniform(0, 1)
        loops, along, last = [], 0.0, None
        # B1984: as plain turned shapes they read as wooden posts. Lumps that wander around and up it, and on the thick ones
        # the tiers of old flows: each swells toward its lower lip and is undercut there.
        seed = Vector((rs.uniform(0, 90), rs.uniform(0, 90), rs.uniform(0, 90)))
        tier, tall = rs.uniform(0.42, 0.62), big > 0.3
        for ri, (c_, r_) in enumerate(rings):
            along += 0.0 if last is None else (c_ - last).length
            last = c_
            if tip and ri == len(rings) - 1:
                loops.append(([bm.verts.new(c_)] * sides, along))
                continue
            row = []
            for i in range(sides):
                a_ = 6.2832 * i / sides
                k_ = 1 + flute * math.sin(n1 * a_ + ph + 0.5 * along) + 0.6 * flute * math.sin((2 * n1 + 1) * a_ + 2 * ph - 0.4 * along) 
                d_ = Vector((math.cos(a_), math.sin(a_), 0.0))
                k_ += 0.34 * noise.noise(seed + d_ * 1.1 + Vector((0, 0, c_.z * 1.25))) + 0.16 * noise.noise(seed * 2 + d_ * 2.4 + Vector((0, 0, c_.z * 3.1)))
                if tall:
                    w_ = (c_.z + 0.5 * noise.noise(seed + d_ * 0.9 + Vector((0, 0, c_.z * 0.3)))) / tier
                    k_ += 0.17 * ((1 - w_ % 1.0) ** 0.7 * min(1.0, (w_ % 1.0) * 5.0) - 0.45)
                row.append(bm.verts.new((c_.x + r_ * k_ * math.cos(a_), c_.y + r_ * k_ * math.sin(a_), c_.z)))
            loops.append((row, along))
        faces = []
        for (a_, va), (b_, vb) in zip(loops, loops[1:]):
            for i in range(sides):
                j = (i + 1) % sides
                uv_ = [(a_[i], (i, va)), (a_[j], (i + 1, va)), (b_[j], (i + 1, vb)), (b_[i], (i, vb))]
                if b_[0] is b_[1]:
                    uv_ = uv_[:2] + [(b_[0], (i + 0.5, vb))]
                f = bm.faces.new([q_[0] for q_ in (uv_ if up else uv_[::-1])])
                f.smooth = True
                t.own_uv[f] = {q_[0]: (u0 + turns * q_[1][0] / sides, u0 + q_[1][1] / 2.0 * (1 if up else -1)) for q_ in uv_}
                faces.append(f)
        t._tag(faces, DRIP)

    def spire(m_, base, r, h_, down=False, lump=0.16, n=5, sides=9):
        """A dripstone spire: a broad foot, a slim uneven body that wanders a little, a blunt tip. (As a plain cone of
        nine flat sides it read as a paper hat: B1984, build 3765.) rnd is drawn from as often as it always was, so all
        that is placed after it stays where it is; the shape has its own dice."""
        for _ in range((n + 1) * 3):
            rnd.uniform(0, 1)
        sgn = -1 if down else 1
        m_n, sd = max(8, int(h_ / 0.17)) if r > 0.12 else max(7, n + 2), 14 if r > 0.16 else 9
        cx, cy, wob = 0.0, 0.0, rs.uniform(0, 6.283)
        rings = []
        for i in range(m_n + 1):
            f = i / m_n
            cx += (0.05 * math.cos(wob + 5 * f) + rs.uniform(-0.03, 0.03)) * r
            cy += (0.05 * math.sin(wob + 4 * f) + rs.uniform(-0.03, 0.03)) * r
            body = 0.62 * (1 - f) ** 0.62 if down else 0.80 * (1 - f ** 2.4) ** 0.62          # what grows from the floor is stout and round-topped
            rr = r * (body + 0.5 * (1 - f) ** 5) * (1 + 0.1 * math.sin(wob + 17 * f) + rs.uniform(-lump, lump) * 0.5) + 0.02
            rings.append((Vector((base[0] + cx, base[1] + cy, base[2] + sgn * h_ * f)), rr))
        drip(rings, sd, tip=True)

    from mathutils.bvhtree import BVHTree
    skins = [BVHTree.FromPolygons([v.co for v in o.data.vertices], [p.vertices for p in o.data.polygons]) for o in obs]

    def hang(px, py, tip, fl, r):
        """A stalactite from the rock that is really over (px, py) down to height tip. (Hung from the height the roof has
        on average, its cut-off top showed under a higher spot of the roof: B1984.)"""
        hits = [h_[0].z for h_ in (b_.ray_cast(Vector((px, py, max(fl + 1.6, tip - 0.5))), Vector((0, 0, 1))) for b_ in skins) if h_[0]]
        base = (min(hits) if hits else tip + 1.0) + 0.35
        spire("cave_wall", (px, py, base), r * (0.8 + 0.2 * min(3.0, base - tip)), max(0.5, base - tip), down=True, lump=0.1)

    t = Mesh("CaveDressing")
    for (x, y, z, side) in L["lanterns"]:
        cx_, cy_ = near(x, y)[:2]
        dx, dy = cx_ - x, cy_ - y
        dl = max(0.01, math.hypot(dx, dy))
        dx, dy = dx / dl, dy / dl
        t.cyl("t_iron", (x, y, z - 0.1), 0.055, 2.55, sides=8)
        t.cyl("t_iron", (x, y, z - 0.1), 0.12, 0.12, sides=8, r1=0.07)           # foot
        bow = [(0.0, 2.05), (0.06, 2.22), (0.17, 2.36), (0.31, 2.43), (0.43, 2.41), (0.47, 2.33)]                # a bent iron arm, and a barn lantern on its hook
        for (u, h), (v, k_) in zip(bow, bow[1:]):
            t.beam("t_iron", (x + dx * u, y + dy * u, z + h), (x + dx * v, y + dy * v, z + k_), 0.026)
        _lantern(t, (x + dx * 0.46, y + dy * 0.46, z + 1.89), hung=True, size=1.3, turn=math.atan2(dy, dx))
    for (x, y, z, size, tilt, turn) in L["crystals"]:
        # A quartz cluster (B1923: the old ones were a few tall plain shards): a lumpy bed of the cave's rock, two or three
        # big points leaning apart, a ring of smaller ones round them and a crust of little ones on the bed, each
        # cloudy at the root and clear toward its tip.
        size *= 0.85
        bed = 0.34 * size + 0.14
        t.lathe("cave_wall", [(Vector((x, y, z - 0.32)), bed * 1.25), (Vector((x, y, z - 0.08)), bed),
                              (Vector((x + 0.04, y - 0.03, z + 0.06 * size)), bed * 0.55)], sides=8, jitter=0.2, tip=False)
        big = rnd.randint(3, 4)
        for q in range(big + 8 + 10):
            ring = 0 if q < big else 1 if q < big + 8 else 2
            a = math.radians(turn + q * 137.5 + rnd.uniform(-20, 20))
            lean = (rnd.uniform(6, 22), rnd.uniform(18, 40), rnd.uniform(20, 55))[ring] + (tilt * 0.3 if ring == 0 else 0)
            rot = Matrix.Rotation(a, 4, 'Z') @ Matrix.Rotation(math.radians(lean), 4, 'X')
            h_ = size * (rnd.uniform(0.55, 0.8), rnd.uniform(0.3, 0.5), rnd.uniform(0.12, 0.24))[ring]
            r_ = size * (rnd.uniform(0.085, 0.11), rnd.uniform(0.05, 0.075), rnd.uniform(0.025, 0.04))[ring]
            d_ = bed * (rnd.uniform(0.05, 0.3), rnd.uniform(0.3, 0.6), rnd.uniform(0.5, 0.85))[ring]
            o = Vector((x - d_ * math.sin(a), y + d_ * math.cos(a), z - 0.1 + (0.05 * size if ring == 0 else 0.0)))
            t.crystal("m_quartz", o, r_, h_, rot, root="m_quartz_root")
    for (x, y, r, h_) in L["rocks"]:
        fz = _floor_at(st, x, y) - 0.15
        spire("cave_wall", (x, y, fz), r, h_)
        for _ in range(rnd.randint(1, 3)):                                          # little ones beside it
            a = rnd.uniform(0, 6.283)
            d = r * rnd.uniform(1.2, 1.9)
            spire("cave_wall", (x + d * math.cos(a), y + d * math.sin(a), fz), r * rnd.uniform(0.3, 0.5),
                  h_ * rnd.uniform(0.25, 0.5))
    # stalactites over the passage, keeping 3.2 m of headroom for a rider
    for (x, y, fl, w, hgt) in ALL[6::3]:
        if rnd.random() > 0.3:
            continue
        for _ in range(rnd.randint(1, 4)):
            px, py = x + rnd.uniform(-0.15, 0.15) * w, y + rnd.uniform(-0.6, 0.6)
            top = roof_at(px, py, fl, hgt)
            room = top - (fl + 3.2)
            if room < 0.4:
                continue
            ln = min(room, rnd.uniform(0.4, 1.7))
            hang(px, py, top - ln, fl, 0.13 + 0.08 * ln)
    # scree along the foot of the walls and shallow puddles on the floor (B672)
    def stone(cx, cy, fz, r, h, sub):
        """A broken stone: uneven, about h high over the floor, its lower third in the gravel."""
        n0 = len(t.bm.verts)
        a = rs.uniform(0, 6.283)
        _blob(t, "cave_wall", (0, 0, 0), (r, r * rs.uniform(0.62, 0.9), h * 0.75), rs.uniform(0, 90), sub=sub, rough=0.46, freq=1.5)
        t.bm.verts.ensure_lookup_table()
        ca, sa = math.cos(a), math.sin(a)
        for v in t.bm.verts[n0:]:
            x_, y_ = v.co.x, v.co.y
            v.co = Vector((cx + x_ * ca - y_ * sa, cy + x_ * sa + y_ * ca, fz + h * 0.22 + v.co.z))

    def pebble(cx, cy, fz, r):                            # (flat seven-sided plates until B1984, hung on the wall in side branches)
        h = r * rnd.uniform(0.45, 0.8)
        rnd.uniform(0, 1), rnd.uniform(0, 1)
        stone(cx, cy, fz, r, h, 1)
    for i in range(1, len(ALL) - 1, 2):
        (x0, y0), (x1, y1) = ALL[i - 1][:2], ALL[i + 1][:2]
        dl = math.hypot(x1 - x0, y1 - y0)
        if dl < 0.5 or dl > 9.0:
            continue
        nx, ny = -(y1 - y0) / dl, (x1 - x0) / dl
        x, y, fl, w, hgt = ALL[i]
        for sd in (-1, 1):
            for _ in range(rnd.randint(2, 5)):
                off = sd * w * rnd.uniform(0.36, 0.46) * 0.96
                px, py = x + nx * off + rnd.uniform(-0.8, 0.8) * (x1 - x0) / dl, y + ny * off + rnd.uniform(-0.8, 0.8) * (y1 - y0) / dl
                # on this passage's own floor, which rises toward the wall (the main passage's height left them in the air in a branch)
                pebble(px, py, fl + 0.3 * max(0.0, abs(off) / (w / 2 * 0.94) - 0.7) / 0.3, rnd.uniform(0.08, 0.32))
    if L.get("quarry"):
        quarry_works(t, L, st, rnd)
    elif MINE_:
        mine_works(t, L, st, rnd)
    else:
        # Cave formations (B672, B524: the chambers were bare between the lanterns): columns where a stalactite has met
        # its stalagmite, fallen blocks at the foot of the walls, stalagmite groups and clusters of thin stalactites
        # over the sides of the chambers. All stand off the riding line down the middle and clear of the pools,
        # lanterns, crystals, gems and side passages; hanging ones keep 3.2 m of headroom.
        taken = [(x, y, 1.7) for (x, y, _z, _s) in L["lanterns"]] + [(c[0], c[1], 1.5) for c in L["crystals"]] + \
                [(g_[0], g_[1], 1.6) for g_ in L["gems"]] + [(r_[0], r_[1], r_[2] + 1.0) for r_ in L["rocks"]] + \
                [(p_[0], p_[1], max(p_[2], p_[3]) + 0.9) for p_ in POOLS] + \
                [(br[0][0], br[0][1], br[0][3] * 0.75 + 1.0) for br in L["branches"]]

        def free(px, py, r):
            return all((px - qx) ** 2 + (py - qy) ** 2 > (qr + r) ** 2 for (qx, qy, qr) in taken)

        def block(cx, cy, fz, r):
            """A fallen block: angular, wider than high, its top broken to one side."""
            h = r * rnd.uniform(0.5, 0.9)
            rnd.uniform(0, 1), rnd.uniform(0, 1)
            rnd.uniform(0.45, 0.7), rnd.choice((5, 6, 6, 7))
            stone(cx, cy, fz, r, h * 1.15, 2)

        n_col = n_blk = n_grp = n_hang = 0
        for i in range(9, len(ALL) - 3):
            (x0, y0), (x1, y1) = ALL[i - 1][:2], ALL[i + 1][:2]
            dl = math.hypot(x1 - x0, y1 - y0)
            if dl < 0.5 or dl > 9.0:
                continue
            tx, ty = (x1 - x0) / dl, (y1 - y0) / dl
            nx, ny = -ty, tx
            x, y, fl, w, hgt = ALL[i]
            wide = w > 9.0

            def spot(u, along=0.7):
                """A point at fraction u of the half width off the middle line, its floor and the rock over it."""
                a_ = rnd.uniform(-along, along)
                px, py = x + nx * u * w / 2 + tx * a_, y + ny * u * w / 2 + ty * a_
                fz = fl + 0.3 * max(0.0, abs(u) / 0.94 - 0.7) / 0.3
                top = fl + hgt * max(0.05, 1 - u * u) ** 0.35
                return px, py, fz, top

            for sd in (-1, 1):
                if wide and rnd.random() < 0.3:                       # a column, floor to roof
                    px, py, fz, top = spot(sd * rnd.uniform(0.5, 0.66))
                    r = rnd.uniform(0.24, 0.42)
                    if free(px, py, r + 0.5) and top - fz > 2.2:
                        hh = top * 1.22 + 0.4 - (fz - 0.3)
                        waist = rnd.uniform(0.42, 0.6)
                        rings, cx, cy = [], 0.0, 0.0
                        for q in range(27):                       # drawn as often as it always was: all placed after it stays put
                            rnd.uniform(0, 1)
                        # slim at the waist, spreading smoothly into the floor and the roof, with a few soft swellings
                        wob, lean = rs.uniform(0, 6.283), rs.uniform(-0.5, 0.5)
                        nq = max(18, int(hh / 0.15))
                        for q in range(nq + 1):
                            f = q / nq
                            up_, dn_ = hh * f, hh * (1 - f)
                            cx = r * (lean * (f - 0.4) + 0.22 * math.sin(wob + 4.2 * f))
                            cy = r * (-0.6 * lean * (f - 0.4) + 0.22 * math.cos(wob + 3.4 * f))
                            rr = r * (0.56 + 0.5 * abs(f - waist) ** 1.3 + 0.95 * math.exp(-up_ / 0.42) + 0.3 * math.exp(-up_ / 1.3)
                                      + 1.0 * math.exp(-dn_ / 0.55) + 0.05 * math.sin(wob + 13 * f) + 0.04 * math.sin(2 * wob + 29 * f))
                            rings.append((Vector((px + cx, py + cy, fz - 0.3 + hh * f)), rr))
                        drip(rings, 20, tip=False, flute=0.085)
                        for q in range(rs.randint(2, 4)):       # smaller ones grown together with its foot
                            a = rs.uniform(0, 6.283)
                            hq = rs.uniform(0.35, 1.1)
                            kept = rnd.getstate()                  # (they draw nothing from the dice that place the rest)
                            spire("cave_wall", (px + r * 1.35 * math.cos(a), py + r * 1.35 * math.sin(a), fz - 0.2), 0.12 + 0.11 * hq, hq + 0.2, n=4, sides=7)
                            rnd.setstate(kept)
                        taken.append((px, py, r + 0.6))
                        n_col += 1
                if rnd.random() < (0.42 if wide else 0.14):               # fallen blocks at the foot of the wall
                    px, py, fz, top = spot(sd * rnd.uniform(0.74, 0.84))
                    r = rnd.uniform(0.35, 0.75)
                    if free(px, py, r + 0.2):
                        block(px, py, fz, r)
                        for _ in range(rnd.randint(1, 3)):
                            a = rnd.uniform(0, 6.283)
                            d = r * rnd.uniform(1.1, 1.7)
                            if free(px + d * math.cos(a), py + d * math.sin(a), 0.3):
                                block(px + d * math.cos(a), py + d * math.sin(a), fz, r * rnd.uniform(0.35, 0.6))
                        taken.append((px, py, r * 1.9))
                        n_blk += 1
                if rnd.random() < (0.36 if wide else 0.08):             # a group of stalagmites off the riding line
                    px, py, fz, top = spot(sd * rnd.uniform(0.58, 0.76))
                    if free(px, py, 0.9):
                        for q in range(rnd.randint(3, 5)):
                            a = rnd.uniform(0, 6.283)
                            d = 0.0 if q == 0 else rnd.uniform(0.3, 0.8)
                            hq = rnd.uniform(0.7, 1.5) if q == 0 else rnd.uniform(0.25, 0.8)
                            spire("cave_wall", (px + d * math.cos(a), py + d * math.sin(a), fz - 0.2), 0.1 + 0.11 * hq, hq + 0.2, n=4, sides=7)
                        taken.append((px, py, 1.0))
                        n_grp += 1
                if rnd.random() < (0.3 if wide else 0.12):              # thin stalactites in a cluster overhead
                    px, py, fz, top = spot(sd * rnd.uniform(0.2, 0.62))
                    room = top - (fl + 3.2)
                    if room > 0.3:
                        for q in range(rnd.randint(4, 8)):
                            a = rnd.uniform(0, 6.283)
                            d = rnd.uniform(0.0, 0.9)
                            ln = min(room, rnd.uniform(0.4, 1.8))
                            qx, qy = px + d * math.cos(a), py + d * math.sin(a)
                            hang(qx, qy, top - ln, fl, 0.08 + 0.07 * ln)
                        n_hang += 1
        print("RESULT cave", k, "formations: columns", n_col, "block heaps", n_blk, "stalagmite groups", n_grp, "stalactite clusters", n_hang)
    dress = t.finish()
    _box_uv(dress, 3.0, only="cave_wall")                 # one picture over a whole stone or spire, not a scrap of it on every face
    soften(dress, angle=50.0)
    obs.append(dress)
    if POOLS:
        obs += cave_pool_mesh(POOLS, [o for o in obs if o.name.startswith("CaveRock")])
    if MINE_:                                             # the name board over the portal (its words: the prop's sign cell)
        sg = Mesh("MineSign")
        sw, sh, sz, sy = 2.9, 0.62, 5.42, -0.9
        sg.box("t_timber", (0, sy + 0.05, sz), (sw + 0.18, 0.08, sh + 0.18))
        sg.poly("t_sign", [(sw / 2, sy - 0.004, sz - sh / 2), (sw / 2, sy - 0.004, sz + sh / 2), (-sw / 2, sy - 0.004, sz + sh / 2), (-sw / 2, sy - 0.004, sz - sh / 2)])
        for x in (-sw / 2 + 0.3, sw / 2 - 0.3):           # hung on two iron straps from the header
            sg.box("t_iron", (x, sy + 0.06, sz + sh / 2 + 0.12), (0.05, 0.03, 0.3))
        so = sg.finish()
        set_uv_rect(so, "t_sign", 0, 0, 1, 1, 0, 2)
        obs.append(so)
    for gi, (x, y, z, turn) in enumerate(L["gems"]):
        g = Mesh("CaveGem%d" % gi)
        g.cyl("cave_wall", (0, 0, -0.1), 0.45, 0.35, sides=7, r1=0.3)       # the cave's own rock (rock_face is a scan's picture sheet: it smeared, B1923)
        for q in range(5):
            a = math.radians(turn + q * 72)
            rx = Matrix.Rotation(math.radians(18 + 8 * (q % 2)), 4, 'X') @ Matrix.Rotation(a, 4, 'Z')
            g.crystal("m_gem", Vector((0.1 * math.cos(a), 0.1 * math.sin(a), 0.12)), 0.07 + 0.015 * q, 0.35 + 0.08 * q, rx)
        if L.get("mine"):
            # a mine vein is a cluster, not one stone (pass 2): small gems and milky quartz round the big ones,
            # on a wider bed of the mine's rock, all on the floor
            g.cyl("cave_wall", (0, 0, -0.12), 0.7, 0.3, sides=8, r1=0.5)
            for q in range(9):
                a = math.radians(turn + 20 + q * 40 + (q * 37) % 15)
                rr = 0.34 + 0.08 * (q % 3)
                rx = Matrix.Rotation(math.radians(24 + 9 * (q % 3)), 4, 'X') @ Matrix.Rotation(a, 4, 'Z')
                g.crystal("m_gem" if q % 3 else "m_quartz", Vector((rr * math.cos(a), rr * math.sin(a), 0.08)),
                          0.035 + 0.01 * (q % 3), 0.16 + 0.05 * (q % 4), rx)
        go = g.finish()
        soften(go, angle=50.0)
        go.location = (x, y, z)
        obs.append(go)
    for fi, (x, y, z, turn) in enumerate(L.get("finds", [])):          # cut stone to take (EconomyBuild.PlaceStones, B1682)
        e = bpy.data.objects.new("QuarryFind%02d" % fi, None)
        e.location = (x, y, z)
        e.rotation_euler = (0, 0, math.radians(turn))
        bpy.context.scene.collection.objects.link(e)
        obs.append(e)
    for (x, y, z, rng) in L["lights"]:
        e = bpy.data.objects.new("CaveLight", None)
        e.location = (x, y, z)
        bpy.context.scene.collection.objects.link(e)
        obs.append(e)
    if L.get("quarry"):                                   # the hill here is the quarry's own pale stone, not the caves' brown rock
        for ob in obs:
            if ob.type == 'MESH':
                for i_, m_ in enumerate(ob.data.materials):
                    to = {"cave_wall": "quarry_wall", "cave_drip": "quarry_wall", "rock_face": "quarry_wall", "cave_floor": "quarry_floor"}.get(m_.name if m_ else "")
                    if to:
                        ob.data.materials[i_] = bpy.data.materials.get(to) or bpy.data.materials.new(to)
                if any(m_ and m_.name == "quarry_top" for m_ in ob.data.materials):
                    _box_uv(ob, 16.0, "quarry_top")                # the ground's own rock picture at the ground's own size
    return obs


def mine_works(t, L, st, rnd):
    """The Gem Mine's workings (B1454): timber sets (two posts, a cap and lagging boards over it) along every drift and
    in the mouth's own tunnel, rails on sleepers down the main drift, ore carts on them, and the stope furniture
    (timber stacks, a tool rack, powder crates, a water barrel). Model axes as in cave_system."""
    def tset(x, y, fl, w, hgt, nx, ny, lag_to=None):
        half = min(w / 2 - 0.42, 1.95)
        ch = min(hgt - 0.55, 3.55)
        ax, ay = -ny, nx                                  # along the drift
        for sd in (-1, 1):
            px, py = x + nx * sd * half, y + ny * sd * half
            t.box("t_timber", (px, py, fl - 0.2 + (ch + 0.2) / 2), (0.26, 0.26, ch + 0.2), rot=(0, 0, math.atan2(ny, nx)))
            # a wedge block where the cap sits on the post
            t.box("t_wood_old", (px - nx * sd * 0.05, py - ny * sd * 0.05, fl + ch - 0.12), (0.3, 0.3, 0.1), rot=(0, 0, math.atan2(ny, nx)))
        t.beam("t_timber", (x - nx * (half + 0.2), y - ny * (half + 0.2), fl + ch + 0.14), (x + nx * (half + 0.2), y + ny * (half + 0.2), fl + ch + 0.14), 0.3, 0.28)
        if lag_to is not None:                            # lagging boards from this cap to the next one
            x2, y2 = lag_to
            for q in range(5):
                u = (-0.8 + 0.4 * q) * half
                t.beam("t_wood_old", (x + nx * u, y + ny * u, fl + ch + 0.34), (x2 + nx * u, y2 + ny * u, fl + ch + 0.34), 0.24, 0.06)
    tim = L["timbers"]
    for i, (x, y, fl, w, hgt, nx, ny) in enumerate(tim):
        nxt = tim[i + 1] if i + 1 < len(tim) else None
        lag = (nxt[0], nxt[1]) if nxt is not None and math.hypot(nxt[0] - x, nxt[1] - y) < 2.8 else None
        tset(x, y, fl, w, hgt, nx, ny, lag)
    for j, y in enumerate((1.2, 3.4, 5.6)):               # the mouth's tunnel (4.4 x 4.6), level at the floor
        tset(0.0, y, 0.0, 4.4, 4.6, 1.0, 0.0, (0.0, y + 2.2))
    # The portal at the mouth: two heavy posts on sills, a double header with knee braces, and dressed rock walls
    # either side where the face was cut back square to the hill (outside is -y)
    py = -0.55
    for sx in (-1, 1):
        t.box("t_timber", (sx * 2.5, py, -0.4 + 2.55), (0.4, 0.4, 5.1))                       # post
        t.box("t_wood_old", (sx * 2.5, py, -0.3), (0.6, 0.6, 0.3))                             # sill block
        t.beam("t_timber", (sx * 2.5, py, 3.75), (sx * 1.75, py, 4.55), 0.24, 0.24)            # knee brace
        for q in range(5):                                                                      # cut rock wall
            for r_ in range(4):
                bx = sx * (3.25 + q * 0.62 + (r_ % 2) * 0.31)
                if abs(bx) > 5.9:
                    continue
                t.box("cave_wall", (bx, py + 0.35 + rnd.uniform(-0.04, 0.04), -0.35 + 0.5 + r_ * 1.0 - 0.05 * q),
                      (0.6, 0.9 + rnd.uniform(-0.05, 0.05), 0.96), rot=(0, 0, rnd.uniform(-0.03, 0.03)))
    t.box("t_timber", (0, py, 4.78), (6.0, 0.46, 0.46))                                         # header
    t.box("t_timber", (0, py - 0.02, 5.2), (6.4, 0.42, 0.36))                                   # second header
    for q in range(9):                                                                          # boards over the portal
        t.box("t_wood_old", (-2.4 + q * 0.6, py + 0.3, 5.75), (0.56, 1.2, 0.06))
    # Tailings: heaps of broken waste rock tipped beside the yard, with a few big blocks round their feet
    for (hx, hy, hr, hh) in ((-8.5, -9.0, 3.4, 0.95), (-12.0, -15.5, 4.2, 1.15), (8.8, -11.5, 3.0, 0.8)):
        # a tipped heap of waste rock: a low mound buried under broken stone, so its outline is rubble and never a
        # smooth dome (B1984; it was a smooth cone, a pair of boulders, then bare domes in the build 3713 stills)
        # the mound is the cap of a much bigger ball sunk in the ground, so its sides lie at a heap's slope
        ax, ay, az = hr * 1.22, hr * 1.16, 2.2 * hh
        _blob(t, "cave_floor", (hx, hy, -1.2 * hh), (ax, ay, az), int(hx * 13 + 500), sub=3, rough=0.03, freq=7.0)
        for q in range(110):                                                       # the broken stone that covers it
            a = q * 2.399963
            u = ((q + 0.5) / 110.0) ** 0.5                                    # sunflower spread (a golden-ratio radius with a golden angle draws one spiral)
            d = hr * 1.1 * u
            x, y = d * math.cos(a), d * math.sin(a)
            zz = 1.0 - (x / ax) ** 2 - (y / ay) ** 2
            top = max(-1.2 * hh + az * math.sqrt(max(zz, 0.0)), 0.0)
            rr = 0.16 + 0.26 * ((q * 7) % 9) / 8
            _blob(t, "cave_wall" if q % 3 == 0 else "cave_floor", (hx + x, hy + y, top + 0.08 + rr * 0.3),     # clear of the mound's own bumps, which buried them
                  (rr * 1.35, rr, rr * 0.8), int(hx * 13 + 530 + q), sub=1, rough=0.32, freq=2.5)
        for q in range(40):                     # a skirt of stone down its sides to below the yard, as the ground falls away
            a = q * 2.399963 + 0.4              # beside the yard and showed the mound's smooth flanks (B1984, build 3729)
            d = hr * (0.92 + 0.32 * ((q + 0.5) / 54.0))
            rr = 0.22 + 0.3 * ((q * 5) % 7) / 6
            _blob(t, "cave_wall" if q % 2 else "cave_floor", (hx + d * math.cos(a), hy + d * math.sin(a), -1.1 + 1.3 * ((q * 0.381966) % 1.0)),
                  (rr * 1.4, rr * 1.1, rr * 0.9), int(hx * 13 + 700 + q), sub=1, rough=0.3, freq=2.5)
        for _ in range(9):
            a = rnd.uniform(0, 6.283)
            d = hr * rnd.uniform(0.85, 1.15)
            rr = rnd.uniform(0.16, 0.42)
            t.lathe("cave_wall", [(Vector((hx + d * math.cos(a), hy + d * math.sin(a), -0.35)), rr),
                                  (Vector((hx + d * math.cos(a), hy + d * math.sin(a), -0.05 + rr * 0.6)), rr * 0.5)],
                    sides=6, jitter=0.3, tip=True)
    # rails on sleepers from the mouth down the main drift
    rl = L["rails"]
    for (x0, y0, f0), (x1, y1, f1) in zip(rl, rl[1:]):
        for sd in (-0.36, 0.36):
            t.beam("t_iron", (x0 + sd, y0, f0 + 0.11), (x1 + sd, y1, f1 + 0.11), 0.06, 0.09)
        for q in range(2):
            u = q / 2
            t.box("t_wood_old", (x0 + (x1 - x0) * u, y0 + (y1 - y0) * u, f0 + (f1 - f0) * u + 0.04), (1.15, 0.16, 0.1))
    for y in (6.5, 7.6):                                  # the rails run out of the mouth onto the yard
        for sd in (-0.36, 0.36):
            t.beam("t_iron", (sd, y - 7.6, 0.11), (sd, y - 6.5, 0.11), 0.06, 0.09)
    def cart(x, y, fl):
        z = fl + 0.305                                                             # wheels (0.17) on the rail heads at 0.155 (B1923: they stood on the sleepers)
        t.box("t_iron", (x, y, z + 0.2), (0.9, 1.3, 0.12))                       # chassis
        for sy in (-0.42, 0.42):
            t.cyl("t_iron", (x - 0.45, y + sy, z + 0.02), 0.03, 0.9, sides=6, rot=Matrix.Rotation(math.radians(90), 4, 'Y'))   # axle
        for sx in (-0.36, 0.36):
            for sy in (-0.42, 0.42):
                t.cyl("t_iron", (x + sx - 0.035, y + sy, z + 0.02), 0.17, 0.07, sides=12, rot=Matrix.Rotation(math.radians(90), 4, 'Y'))
                t.cyl("t_iron", (x + sx * 0.875 - 0.01, y + sy, z + 0.02), 0.205, 0.02, sides=12, rot=Matrix.Rotation(math.radians(90), 4, 'Y'))   # flange inside the rail
        t.box("t_wood_old", (x, y, z + 0.3), (0.86, 1.2, 0.06))
        for sx in (-1, 1):                                                         # flared iron-bound sides
            t.box("t_wood_old", (x + sx * 0.5, y, z + 0.58), (0.06, 1.24, 0.6), rot=(0, math.radians(sx * -12), 0))
            t.box("t_iron", (x + sx * 0.56, y, z + 0.86), (0.05, 1.28, 0.05))
        for sy in (-1, 1):
            t.box("t_wood_old", (x, y + sy * 0.62, z + 0.58), (1.0, 0.06, 0.6), rot=(math.radians(sy * 12), 0, 0))
        for q in range(7):                                                         # ore heaped in it
            t.lathe("cave_wall", [(Vector((x + rnd.uniform(-0.3, 0.3), y + rnd.uniform(-0.4, 0.4), z + 0.36)), 0.18),
                                  (Vector((x + rnd.uniform(-0.3, 0.3), y + rnd.uniform(-0.4, 0.4), z + 0.72)), 0.1)], sides=6, jitter=0.25)
    for s_ in (23.5, 57.0):                               # in the stopes, past the walk check's 22 m and out of the way
        i = min(len(rl) - 1, int(s_ / cave_layout_step()))
        cart(rl[i][0], rl[i][1], rl[i][2])
    # stope furniture by the walls of the first stope
    (cx, cy, cr), fl = L["chambers"][0], _floor_at(st, *L["chambers"][0][:2])
    for q in range(6):                                                             # a stack of spare timbers
        t.box("t_timber", (cx - cr + 1.6, cy - 2.0 + (q % 3) * 0.3, fl + 0.13 + (q // 3) * 0.27), (0.26, 3.2, 0.26))
    for q in range(3):                                                             # powder crates
        t.box("t_wood_old", (cx + cr - 1.5, cy + 2.4 - q * 0.7, fl + 0.22 + 0.44 * (q == 1)), (0.6, 0.55, 0.44))
    t.cyl("t_wood_old", (cx + cr - 1.6, cy - 2.2, fl), 0.34, 0.9, sides=12)       # water barrel
    t.cyl("t_iron", (cx + cr - 1.6, cy - 2.2, fl + 0.15), 0.35, 0.05, sides=12)
    t.cyl("t_iron", (cx + cr - 1.6, cy - 2.2, fl + 0.72), 0.35, 0.05, sides=12)
    rx, ry = cx - cr + 1.3, cy + 2.6                                               # tool rack with picks and shovels
    for sy in (-0.7, 0.7):
        t.box("t_timber", (rx, ry + sy, fl + 0.8), (0.12, 0.12, 1.6))
    t.box("t_timber", (rx, ry, fl + 1.45), (0.12, 1.6, 0.1))
    for q in range(3):
        hy = ry - 0.45 + q * 0.45
        t.beam("t_wood", (rx + 0.1, hy, fl + 0.1), (rx + 0.1, hy, fl + 1.42), 0.045)
        t.box("t_iron", (rx + 0.1, hy, fl + 1.5), (0.06, 0.62, 0.07))


def hewn(m, mat, c, s, rnd, rot=(0, 0, 0), chip=0.05, rough=0.012, step=0.45):
    """A block of quarried stone (B2333): a box with its edges chipped off unevenly and its faces a little rough, and its own
    piece of the stone's picture, so a wall of them reads as separate stones. Same size as Mesh.box's."""
    def cuts(h):
        b = min(chip, h * 0.3)
        n = max(1, round((2 * h - 2 * b) / step))
        return [-h] + [-h + b + (2 * h - 2 * b) * k / n for k in range(n + 1)] + [h]
    half = [v / 2 for v in s]
    grid = [cuts(h) for h in half]
    M = Matrix.Translation(Vector(c)) @ Matrix.Rotation(rot[2], 4, 'Z') @ Matrix.Rotation(rot[1], 4, 'Y') @ Matrix.Rotation(rot[0], 4, 'X')
    made, faces = {}, []
    def corner(ijk):
        if ijk not in made:
            p, ends = [grid[a][ijk[a]] for a in range(3)], [a for a in range(3) if ijk[a] in (0, len(grid[a]) - 1)]
            if len(ends) > 1:                                          # an edge: knocked back, here a little and there a lot
                k = rnd.uniform(0.12, 0.4) if rnd.random() < 0.72 else rnd.uniform(0.5, 1.0)
                for a in ends:
                    p[a] -= math.copysign(min(chip, half[a] * 0.3) * k, p[a])
            else:
                p[ends[0]] -= math.copysign(rnd.uniform(0, rough), p[ends[0]])
            made[ijk] = m.bm.verts.new(M @ Vector(p))
        return made[ijk]
    du, dv = rnd.random(), rnd.random()
    size = UVS.get(mat, 1.0)
    for a in range(3):
        b, d = (a + 1) % 3, (a + 2) % 3
        for side in (0, len(grid[a]) - 1):
            for i in range(len(grid[b]) - 1):
                for j in range(len(grid[d]) - 1):
                    q = []
                    for (x, y) in ((i, j), (i + 1, j), (i + 1, j + 1), (i, j + 1)):
                        k = [0, 0, 0]
                        k[a], k[b], k[d] = side, x, y
                        q.append(tuple(k))
                    if side == 0:
                        q.reverse()
                    f = m.bm.faces.new([corner(k) for k in q])
                    u, v = (b, d) if d == 2 else (d, b) if b == 2 else (0, 1)      # upright on the sides
                    m.own_uv[f] = {made[k]: (grid[u][k[u]] / size + du, grid[v][k[v]] / size + dv) for k in q}
                    faces.append(f)
    m._tag(faces, mat)


def drill_marks(m, c, s, rnd, rot, sides=((0, -1), (1, 1)), gap=0.17):
    """Half drill holes down the split faces of a block: short dark grooves from its top edge."""
    M = Matrix.Translation(Vector(c)) @ Matrix.Rotation(rot, 4, 'Z')
    for axis, sg in sides:
        other, n = 1 - axis, int((s[1 - axis] - 0.24) / gap)
        for k in range(n + 1):
            long_ = rnd.uniform(0.2, 0.34) * min(1.0, s[2])
            p = [0.0, 0.0, s[2] / 2 - 0.05 - long_ / 2]
            p[axis], p[other] = sg * (s[axis] / 2 - 0.004), -n * gap / 2 + k * gap
            d = [0.03, 0.03, long_]
            d[axis] = 0.02
            m.box("t_sawn_old", M @ Vector(p), d, rot=(0, 0, rot))


def quarry_works(t, L, st, rnd):
    """The Old Quarry's gallery (B1679): a portal of cut stone set into the quarry face, a rock lid over the cutting behind
    it that lies level with the first bench, the mouth's own tunnel, rails with a flat car of sawn blocks, and in the
    sawing rooms stacked blocks, stone left standing in steps where it was cut out, a tripod hoist, wedges and tools.
    Model axes as in cave_system; the bench is 7 m over the floor."""
    # the portal: courses of big blocks either side of the opening (4.4 x 4.6), one great lintel, and blocks over it
    import random
    course, y0 = 0.92, -0.35
    chips = random.Random(2350)                                # the stones' own chance: the rooms' must stay as it is
    for r_ in range(-1, 8):
        z0 = r_ * course
        x = -7.2 + (0.0 if r_ % 2 else 0.55)
        while x < 7.2:
            w = min(rnd.uniform(1.2, 1.9), 7.2 - x)
            a, b = x, x + w
            x = b
            if z0 < 4.6 + 0.9 and b > -2.3 and a < 2.3:                 # leave the opening, and the lintel's bed over it
                if a < -2.3:
                    b = -2.3
                elif b > 2.3:
                    a = 2.3
                else:
                    continue
            if b - a < 0.15:
                continue
            luck, tall = (chips, 7.26 - z0) if r_ == 7 else (rnd, course)                            # the top course, lower than the rest
            hewn(t, "t_sawn" if luck.random() < 0.75 else "t_sawn_old", ((a + b) / 2, y0 + 1.6 * luck.uniform(-0.05, 0.05), z0 + tall / 2),
                 (b - a - 0.02, 1.3, tall - 0.02), chips, chip=0.06, rough=0.03, step=0.6)
    for (x0_, x1_, z0_, z1_) in ((-6.9, -2.35, -0.9, 7.2), (2.35, 6.9, -0.9, 7.2), (-2.4, 2.4, 5.0, 7.2)):      # solid stone behind the joints: daylight showed through them (build 3765)
        t.box("t_sawn_old", ((x0_ + x1_) / 2, y0 + 0.1, (z0_ + z1_) / 2), (x1_ - x0_, 1.0, z1_ - z0_))
    hewn(t, "t_sawn", (0, y0 - 0.12, 5.06), (6.2, 1.5, 0.92), chips, chip=0.07, rough=0.025, step=0.6)                                     # the lintel
    for sx in (-1, 1):                                                                             # its two bearing stones, and the jambs
        for (z_, h_) in ((0.9, 1.5), (2.4, 1.5), (3.9, 1.42)):
            hewn(t, "t_sawn", (sx * 2.55, y0 - 0.1, z_), (0.6, 1.46, h_ - 0.02), chips, chip=0.05, step=0.6)
        hewn(t, "t_sawn", (sx * 2.75, y0 - 0.2, 0.2), (1.1, 1.7, 0.5), chips, chip=0.05, step=0.6)
    # the lid: the bench's rock over the cutting, a rough slab with its rim sunk into the ground beside it
    # Behind the cutting the next bench climbs, and the ground is open over the tunnel's first meters there, so the sky
    # showed through the hill (build 3765): the lid now climbs with it. Rows of (y, rock height at x -8, -4, 0, 4, 8).
    nx_, ny_ = 12, 17
    climb = ((-9.0, (7.03,) * 5), (12.8, (7.03,) * 5), (14.0, (7.15, 7.05, 7.05, 7.25, 7.25)), (15.0, (7.3, 8.5, 8.6, 8.8, 7.6)), (16.0, (8.0, 9.5, 9.8, 9.5, 8.1)),
             (17.0, (8.9, 9.9, 10.3, 10.2, 8.9)), (19.0, (10.3, 10.6, 10.8, 10.8, 10.4)))
    def ground(x, y):
        u = max(0.0, min(3.999, (x + 8.0) / 4.0))
        q = next(k for k in range(1, len(climb)) if y <= climb[k][0])
        (ya, ra), (yb, rb) = climb[q - 1], climb[q]
        f, g, k = (y - ya) / (yb - ya), u - int(u), int(u)
        return (ra[k] * (1 - g) + ra[k + 1] * g) * (1 - f) + (rb[k] * (1 - g) + rb[k + 1] * g) * f
    def top(i, j):
        x, y = -7.6 + 15.2 * i / nx_, -0.6 + 18.7 * j / ny_
        rim = i in (0, nx_) or j == ny_
        return (x, y, ground(x, y) + (-0.5 if rim else 0.06 + 0.1 * math.sin(x * 1.9 + y) * math.cos(y * 1.3)))
    up = [[t.bm.verts.new(top(i, j)) for j in range(ny_ + 1)] for i in range(nx_ + 1)]
    lo = [[t.bm.verts.new((*top(i, j)[:2], top(i, j)[2] - 0.9)) for j in range(ny_ + 1)] for i in range(nx_ + 1)]
    lid = [[g_[i][j], g_[i + 1][j], g_[i + 1][j + 1], g_[i][j + 1]] for g_ in (up, lo) for i in range(nx_) for j in range(ny_)]
    rim = [(i, 0) for i in range(nx_)] + [(nx_, j) for j in range(ny_)] + [(i, ny_) for i in range(nx_, 0, -1)] + [(0, j) for j in range(ny_, 0, -1)]
    lid += [[up[a][b], up[c][d], lo[c][d], lo[a][b]] for (a, b), (c, d) in zip(rim, rim[1:] + rim[:1])]
    t._tag([t.bm.faces.new(f_) for f_ in lid], "quarry_top")
    for q in range(6):                                                                             # loose rock along the lip
        x, rr = -6.0 + q * 2.4 + rnd.uniform(-0.6, 0.6), rnd.uniform(0.18, 0.4)
        t.lathe("quarry_top", [(Vector((x, 0.5, 6.95)), rr), (Vector((x, 0.5, 7.0 + rr * 0.7)), rr * 0.6)], sides=7, jitter=0.25, tip=True)
    # the mouth's tunnel (4.4 x 4.6), through to where the drift's own rock begins at y 6.8
    for sx in (-1, 1):
        t.box("cave_wall", (sx * 2.5, 4.0, 2.3), (0.6, 7.6, 5.2))
    t.box("cave_wall", (0, 4.0, 4.9), (5.6, 7.6, 0.6))
    # timber sets where the roof wanted holding
    for (x, y, fl, w, hgt, nx, ny) in L["timbers"]:
        half, ch, turn = min(w / 2 - 0.42, 2.2), min(hgt - 0.55, 3.7), math.atan2(ny, nx)
        for sd in (-1, 1):
            t.box("t_timber", (x + nx * sd * half, y + ny * sd * half, fl - 0.2 + (ch + 0.2) / 2), (0.28, 0.28, ch + 0.2), rot=(0, 0, turn))
        t.beam("t_timber", (x - nx * (half + 0.25), y - ny * (half + 0.25), fl + ch + 0.14), (x + nx * (half + 0.25), y + ny * (half + 0.25), fl + ch + 0.14), 0.32, 0.28)
    # rails on sleepers down the drift
    rl = L["rails"]
    rl = [(0.0, y, 0.0) for y in (1.2, 2.7, 4.2, 5.7)] + rl if rl[0][1] > 6 else rl
    for (x0, y0_, f0), (x1, y1, f1) in zip(rl, rl[1:]):
        for sd in (-0.36, 0.36):
            t.beam("t_iron", (x0 + sd, y0_, f0 + 0.11), (x1 + sd, y1, f1 + 0.11), 0.06, 0.09)
        for q in range(2):
            u = q / 2
            t.box("t_wood_old", (x0 + (x1 - x0) * u, y0_ + (y1 - y0_) * u, f0 + (f1 - f0) * u + 0.04), (1.15, 0.16, 0.1))

    def block(x, y, z, sx, sy, sz, turn=0.0):
        t.box("t_sawn", (x, y, z + sz / 2), (sx, sy, sz), rot=(rnd.uniform(-0.01, 0.01), rnd.uniform(-0.01, 0.01), turn))
    # a flat car standing in each room with a block roped down on it (B1923: flanged wheels on the rail heads, axles, a
    # frame and a plank deck; the load is a quarried block with drill marks along its split faces, on two bearers)
    for c in L["chambers"]:
        i = min(range(len(rl)), key=lambda q: abs(rl[q][1] - c[1] - 1.5))
        x, y, f = rl[i]
        ax = f + 0.155 + 0.16                                          # rail head + wheel radius
        quarter = Matrix.Rotation(math.radians(90), 4, 'Y')
        for sy in (-0.55, 0.55):
            t.cyl("t_iron", (x - 0.47, y + sy, ax), 0.032, 0.94, sides=6, rot=quarter)                 # axle (a turned cyl runs from its c along +x)
            for sx in (-1, 1):
                t.cyl("t_iron", (x + sx * 0.36 - 0.035, y + sy, ax), 0.16, 0.07, sides=14, rot=quarter)           # tread on the rail
                t.cyl("t_iron", (x + sx * 0.315 - 0.01, y + sy, ax), 0.2, 0.02, sides=14, rot=quarter)   # flange inside it
                t.box("t_iron", (x + sx * 0.44, y + sy, ax + 0.06), (0.05, 0.16, 0.2))                    # axle box
        for sx in (-0.44, 0.44):
            t.box("t_iron", (x + sx, y, ax + 0.2), (0.07, 1.86, 0.12))                                  # side frames
        for sy in (-0.95, 0.95):
            t.box("t_timber", (x, y + sy, ax + 0.2), (1.22, 0.12, 0.16))                                # buffer beams
        top = ax + 0.26
        for q in range(6):                                                                               # plank deck
            t.box("t_wood_old", (x - 0.5 + q * 0.2, y, top + 0.03), (0.19, 1.9, 0.06), rot=(0, 0, rnd.uniform(-0.004, 0.004)))
        top += 0.06
        for sy in (-0.42, 0.42):
            t.box("t_wood", (x, y + sy, top + 0.04), (1.0, 0.1, 0.08))                                  # bearers
        bz, bw, bl, bh = top + 0.08, 0.86, 1.36, 0.7
        t.box("t_sawn", (x, y, bz + bh / 2), (bw, bl, bh), rot=(0, 0, 0.03))
        for sx in (-1, 1):                                                                               # drill marks down the split faces
            for q in range(8):
                t.box("t_sawn_old", (x + sx * (bw / 2 + 0.002), y - 0.56 + q * 0.16, bz + bh - 0.065), (0.008, 0.022, 0.13), rot=(0, 0, 0.03))
        for sy in (-0.4, 0.42):                                                                          # ropes over the load, down to the frame
            pts = [(x - 0.47, y + sy, top - 0.1), (x - bw / 2 - 0.02, y + sy, bz + bh + 0.015), (x + bw / 2 + 0.02, y + sy, bz + bh + 0.015), (x + 0.47, y + sy, top - 0.1)]
            for a_, b_ in zip(pts, pts[1:]):
                t.beam("t_rope", a_, b_, 0.024)
        for sx in (-1, 1):                                                                               # chocks on the rail behind a wheel
            t.box("t_wood", (x + sx * 0.36, y - 0.55 - 0.24, f + 0.2), (0.1, 0.16, 0.09), rot=(math.radians(-20), 0, 0))
    # the sawing rooms: stone left standing in steps along one wall, stacks along the other
    for ci, (cx, cy, cr) in enumerate(L["chambers"]):
        fl, side = _floor_at(st, cx, cy), (-1 if ci else 1)
        for k in range(3):                                             # in from the wall and down toward the floor
            for q in range(3 - k):
                xx = cx + side * (cr - 1.1 - 0.95 * q)
                block(xx, cy - 5.6 + 0.35 * k, fl - 0.15 + k * 0.85, 0.93, 2.3 - 0.3 * k, 0.88)
        for (dx, dy, w, d, z) in ((0, 0, 1.6, 0.95, 0.0), (0.1, 1.05, 1.5, 0.9, 0.0), (0.05, 0.5, 1.4, 0.95, 0.72)):
            block(cx - side * (cr - 1.7) + dx, cy - 5.4 + dy, fl - 0.05 + z, w, d, 0.72, rnd.uniform(-0.05, 0.05))
        # the tripod hoist over a block, off to the side of the rails
        hx, hy = cx + side * 4.0, cy + 4.6
        fz, ap = _floor_at(st, hx, hy), 3.5
        for q in range(3):
            a = math.radians(90 + 120 * q)
            t.beam("t_timber", (hx + 1.35 * math.cos(a), hy + 1.35 * math.sin(a), fz - 0.1), (hx + 0.06 * math.cos(a), hy + 0.06 * math.sin(a), fz + ap), 0.15)
        t.cyl("t_iron", (hx, hy, fz + ap - 0.45), 0.12, 0.3, sides=10)
        t.cyl("t_iron", (hx, hy, fz + 0.95), 0.018, ap - 1.35, sides=5)
        block(hx, hy, fz - 0.05, 0.85, 0.7, 0.95, 0.3)
        t.box("t_iron", (hx, hy, fz + 0.93), (0.5, 0.07, 0.07), rot=(0, 0, 0.3))
    # a bench of tools by the first room's wall: hammers, bars and wedges, with a water barrel at its end
    cx, cy, cr = L["chambers"][0]
    fl = _floor_at(st, cx, cy)
    bx, by = cx - cr + 2.0, cy + 4.2
    t.box("t_wood_old", (bx, by, fl + 0.8), (0.7, 1.9, 0.08))
    for sx in (-0.27, 0.27):
        for sy in (-0.8, 0.8):
            t.box("t_timber", (bx + sx, by + sy, fl + 0.36), (0.1, 0.1, 0.84))
    for q in range(4):
        t.box("t_iron", (bx + rnd.uniform(-0.15, 0.15), by - 0.65 + q * 0.18, fl + 0.87), (0.24, 0.06, 0.06), rot=(0, 0, rnd.uniform(-0.3, 0.3)))
    for q in range(2):
        t.beam("t_wood", (bx - 0.25, by + 0.2 + q * 0.4, fl + 0.87), (bx + 0.3, by + 0.3 + q * 0.4, fl + 0.87), 0.04)
        t.box("t_iron", (bx + 0.3, by + 0.3 + q * 0.4, fl + 0.9), (0.1, 0.24, 0.1))
    t.cyl("t_wood_old", (bx, by - 1.6, fl - 0.05), 0.34, 0.95, sides=12)
    for z in (0.12, 0.68):
        t.cyl("t_iron", (bx, by - 1.6, fl + z), 0.35, 0.05, sides=12)


def _quarrybench(quarter):
    """A quarter of the Old Quarry's benches in cut stone (quarry_bench.py, B1984). z = 0 is the yard's floor; the model
    stands turned nowhere at the quarry's middle."""
    import random
    import quarry_bench
    m = Mesh("QuarryBench%d" % (quarter + 1))
    quarry_bench.bench(m, quarter, random.Random(3769 + quarter), Vector)
    return m.finish(recalc=False)


def c_quarryblocks():
    """A stack of sawn stone blocks waiting for the derrick (B1679), about 2.6 m long, set 25 cm into the ground."""
    import random
    rnd = random.Random(1679)
    m = Mesh("QuarryBlocks")
    for (x, y, z, sx, sy, sz) in ((-0.72, 0, -0.25, 1.35, 1.1, 1.05), (0.68, 0.06, -0.25, 1.3, 1.0, 1.05), (-0.1, 0.02, 0.8, 1.5, 0.95, 0.7),
                                  (0.35, 1.05, -0.25, 1.1, 0.8, 0.8), (-0.95, -0.98, -0.25, 0.8, 0.7, 0.65)):
        turn = rnd.uniform(-0.06, 0.06)
        hewn(m, "t_sawn" if z < 0.5 and x < 0.6 else "t_sawn_old", (x, y, z + sz / 2), (sx, sy, sz - 0.01), rnd, rot=(0, 0, turn))
        drill_marks(m, (x, y, z + sz / 2), (sx, sy, sz - 0.01), rnd, turn)
    for x in (-0.45, 0.3):                                             # laths between the courses
        m.box("t_wood_old", (x, 0.02, 0.8), (0.1, 1.15, 0.05))
    return m.finish()


def c_quarryrubble():
    """Waste rock by a quarry face (B2333): broken angular blocks lying where they fell, in the quarry's own gray stone. As
    wide as the BeachRock whose places it takes (brown, rounded by the sea); placed 1.9 to 3.9 times this size."""
    import random
    rnd = random.Random(2351)
    m = Mesh("QuarryRubble")
    spots = [(0.02, 0.0, 0.5), (-0.52, 0.12, 0.36), (0.55, -0.1, 0.38), (0.2, 0.46, 0.3), (-0.25, -0.44, 0.28), (0.86, 0.32, 0.17), (-0.86, -0.2, 0.18),
             (0.5, -0.55, 0.16), (-0.5, 0.55, 0.15), (0.98, -0.3, 0.1), (-0.05, -0.72, 0.11), (-1.0, 0.25, 0.09), (0.62, 0.66, 0.12), (-0.72, -0.56, 0.1)]
    for (x, y, r) in spots:
        sx, sy, sz = r * rnd.uniform(0.85, 1.2), r * rnd.uniform(0.65, 0.95), r * rnd.uniform(0.6, 0.9)
        M = Matrix.Translation((x, y, sz * 0.35)) @ Euler((rnd.uniform(-0.45, 0.45), rnd.uniform(-0.45, 0.45), rnd.uniform(0, 6.3))).to_matrix().to_4x4()
        vs = []
        for cx in (-1, 1):                                                 # a block with its corners broken off: three cuts at each
            for cy in (-1, 1):
                for cz in (-1, 1):
                    for a in range(3):
                        p = [cx * sx * rnd.uniform(0.86, 1.0), cy * sy * rnd.uniform(0.86, 1.0), cz * sz * rnd.uniform(0.86, 1.0)]
                        p[a] *= rnd.uniform(0.45, 0.85)
                        vs.append(m.bm.verts.new(M @ Vector(p)))
        hull = bmesh.ops.convex_hull(m.bm, input=vs)
        drop = list({g for g in hull["geom_interior"] + hull["geom_unused"] if isinstance(g, bmesh.types.BMVert)})
        faces = [g for g in hull["geom"] if isinstance(g, bmesh.types.BMFace)]
        m._tag(faces, "quarry_loose")
        bmesh.ops.delete(m.bm, geom=drop, context='VERTS')
    return m.finish()


def c_quarryderrick():
    """The quarry's timber derrick (B1679): a mast on a stone footing, stayed by two stiff legs, with its boom out over -y
    and a block of stone hanging from it, and a hand winch at the mast's foot. z = 0 is the ground."""
    import random
    rnd = random.Random(2350)
    m = Mesh("QuarryDerrick")
    hewn(m, "t_sawn", (0, 0, 0.1), (1.7, 1.7, 0.9), rnd)
    m.beam("t_timber", (0, 0, 0.5), (0, 0, 8.6), 0.42)
    for sx in (-1, 1):                                                 # stiff legs back to their own footings
        m.beam("t_timber", (sx * 0.1, 0.1, 8.1), (sx * 3.4, 4.6, 0.35), 0.28)
        hewn(m, "t_sawn", (sx * 3.4, 4.6, 0.05), (1.0, 1.0, 0.8), rnd)
        m.beam("t_timber", (sx * 0.15, 0.2, 0.85), (sx * 3.3, 4.4, 0.62), 0.22)
    tip = (0, -7.4, 7.0)
    m.beam("t_timber", (0, -0.2, 1.3), tip, 0.32)                       # the boom, its topping lift and the fall
    m.beam("t_iron", (0, 0, 8.5), tip, 0.035)
    m.beam("t_iron", (0, -0.3, 1.5), (0, -7.2, 6.75), 0.03)
    m.beam("t_iron", (0, -7.4, 6.9), (0, -7.4, 3.2), 0.035)
    m.cyl("t_iron", (-0.06, -7.4, 6.85), 0.2, 0.12, sides=14, rot=Matrix.Rotation(math.radians(90), 4, 'Y'))
    m.box("t_iron", (0, -7.4, 3.1), (0.14, 0.14, 0.3))
    for sx in (-1, 1):
        m.beam("t_iron", (0, -7.4, 3.0), (sx * 0.55, -7.4, 2.3), 0.03)
    hewn(m, "t_sawn", (0, -7.4, 1.85), (1.25, 0.9, 0.9), rnd)
    drill_marks(m, (0, -7.4, 1.85), (1.25, 0.9, 0.9), rnd, 0.0)
    for z in (2.6, 5.2, 7.8):                                          # iron bands on the mast
        m.box("t_iron", (0, 0, z), (0.48, 0.48, 0.12))
    for sx in (-1, 1):                                                 # the winch
        m.box("t_timber", (sx * 0.62, 1.05, 0.75), (0.14, 0.7, 1.5))
        m.cyl("t_iron", (sx * 0.8 - 0.03, 1.05, 1.15), 0.36, 0.06, sides=18, rot=Matrix.Rotation(math.radians(90), 4, 'Y'))
    m.cyl("t_wood", (-0.6, 1.05, 1.15), 0.2, 1.2, sides=12, rot=Matrix.Rotation(math.radians(90), 4, 'Y'))
    return m.finish()


def cave_layout_step():
    import cave_layout
    return cave_layout.STEP


def _pool_e(dx, dy, a, b, turn):
    """Distance from a pool's middle as a share of its outline (1 = on the outline; an ellipse a by b turned by `turn`)."""
    c, s_ = math.cos(turn), math.sin(turn)
    u, v = (dx * c + dy * s_) / a, (-dx * s_ + dy * c) / b
    return math.hypot(u, v) / _pool_lobes(math.atan2(v, u), a, turn)


def _pool_lobes(ang, a, turn):
    """How far a pool's shore reaches at an angle, as a share of its ellipse, never over 1 (B1984, build 3766: a clean oval
    on the floor read as a dark disc laid on it)."""
    q = a * 37.0 + turn * 5.0
    return 0.84 + 0.07 * math.sin(2 * ang + q) + 0.055 * math.sin(3 * ang + 2.3 * q) + 0.035 * math.sin(5 * ang + 4.1 * q)


def cave_pools(k, L):
    """Where water stands in cave k (B1924, user: "water should be better drawn in caves/quarry/mine"): hollows in the
    floor, off the rails and clear of lanterns, crystals, gem veins, finds, timber and the works' furniture, at least
    9 m apart and away from where passages meet. Returns [(x, y, a, b, turn, depth)]."""
    import random as _r
    import cave_layout
    rnd = _r.Random(7300 + k)
    st, works = L["stations"], bool(L.get("mine"))
    off = [(q[0], q[1], 0.9) for q in L["lanterns"]] + [(q[0], q[1], 1.1) for q in L["crystals"]] + \
          [(q[0], q[1], 1.1) for q in L["gems"]] + [(q[0], q[1], 0.8) for q in L.get("finds", [])] + \
          [(q[0], q[1], q[2] * 2.2 + 0.7) for q in L["rocks"]]
    for (x, y, fl, w, hgt, nx, ny) in L.get("timbers", []):
        half = min(w / 2 - 0.42, 2.2)
        off += [(x + nx * sd * half, y + ny * sd * half, 0.7) for sd in (-1, 1)]
    for ci, (cx, cy, cr) in enumerate(L["chambers"] if works else []):
        if L.get("quarry"):
            side = -1 if ci else 1
            off += [(cx + side * (cr - 2.0), cy - 5.4, 2.8), (cx - side * (cr - 1.7), cy - 4.9, 2.0), (cx + side * 4.0, cy + 4.6, 2.2)]
            if ci == 0:
                off += [(cx - cr + 2.0, cy + 4.2, 1.7), (cx - cr + 2.0, cy + 2.6, 1.0)]
        elif ci == 0:
            off += [(cx - cr + 1.6, cy - 1.7, 2.1), (cx + cr - 1.5, cy + 1.7, 1.5), (cx + cr - 1.6, cy - 2.2, 1.0), (cx - cr + 1.3, cy + 2.6, 1.4)]
    joins = [(b[j][0], b[j][1]) for b in L["branches"] for j in range(min(3, len(b)))]
    out = []
    for li, line in enumerate([st] + L["branches"]):
        for j in range(5 if li == 0 else 7, len(line) - 4):
            x, y, fl, w, hgt = line[j]
            nx, ny = cave_layout._normal(line, j)
            for _ in range(3):
                on_rails = works and li == 0                          # the rails run down the middle of a mine's main drift
                R = min(rnd.uniform(0.95, 1.5), (0.33 * w - 0.2 - (0.85 if on_rails else 0.0)) / (2.5 if on_rails else 1.25))
                if R < 0.72:
                    continue                                          # too narrow here for a pool beside the way
                a, b = R * rnd.uniform(1.1, 1.25), R * rnd.uniform(0.8, 0.95)
                room = 0.33 * w - 0.2 - a                            # how far off the middle its center may lie, on the level floor
                need = (a + 0.85) if on_rails else 0.0
                if room < need or (not works and rnd.random() > 0.3):
                    continue
                lat = rnd.choice((-1, 1)) * rnd.uniform(need, room)
                px, py = x + nx * lat, y + ny * lat
                if any(math.hypot(px - q[0], py - q[1]) < q[2] + a for q in off) or any(math.hypot(px - q[0], py - q[1]) < a + 3.2 for q in joins) \
                        or any(math.hypot(px - q[0], py - q[1]) < (9.0 if works else 17.0) for q in out):
                    continue
                out.append((px, py, a, b, rnd.uniform(0, math.pi), 0.3 + 0.05 * R))
                break
    return out


def cave_pool_mesh(pools, rocks):
    """The pools of one cave, pieces named CavePool0, CavePool1 ..., all in the one material cave_water (the game's World/CaveWater shader):
    a level sheet of water in each hollow, and round it a thin skin on the rock that the shader draws as wet stone, fading
    out. Both are fitted to the floor as built (rocks = the CaveRock pieces). UV: water (depth in m, -1); wet rock
    (0, how wet 0..1). Nothing here is solid: you wade through."""
    from mathutils.bvhtree import BVHTree
    from mathutils import noise
    vs, tris = [], []
    for ob in rocks:
        n0 = len(vs)
        vs += [v.co.copy() for v in ob.data.vertices]
        tris += [[n0 + i for i in p.vertices] for p in ob.data.polygons if p.material_index == 0]
    tree = BVHTree.FromPolygons(vs, tris)

    def floor(x, y, z):
        hit = tree.ray_cast(Vector((x, y, z + 2.0)), Vector((0, 0, -1)), 6.0)
        return hit[0].z if hit[0] is not None else None

    made = []
    for (cx, cy, a, b, turn, depth) in pools:
        bm = bmesh.new()                                             # one piece a pool, so each is lit by the lanterns near it (8 lights a piece)
        uvl = bm.loops.layers.uv.new("UVMap")
        c, s_ = math.cos(turn), math.sin(turn)
        def at(e, ang):
            e = e * _pool_lobes(ang, a, turn)
            u, v = a * e * math.cos(ang), b * e * math.sin(ang)
            return cx + u * c - v * s_, cy + u * s_ + v * c
        z0 = floor(cx, cy, 0.0)
        if z0 is None:
            z0 = floor(cx, cy, -3.0)
        if z0 is None:
            continue
        rim = [floor(*at(1.12, 2 * math.pi * q / 24), z0) for q in range(24)]
        if any(r_ is None for r_ in rim):
            continue
        level = min(rim) - 0.025                                    # the water stands just under the lowest point of the brim
        if level - z0 < 0.08:
            continue
        SEG = 44
        def grid(es, zfun, uvfun, keep):
            rows = []
            for e in es:
                row = []
                for q in range(SEG):
                    ang = 2 * math.pi * q / SEG
                    x, y = at(e, ang)
                    g = floor(x, y, z0)
                    row.append(None if g is None else (bm.verts.new((x, y, zfun(g))), uvfun(e, ang, g), g))
                rows.append(row)
            for r0, r1 in zip(rows, rows[1:]):
                for q in range(SEG):
                    quad = [r0[q], r0[(q + 1) % SEG], r1[(q + 1) % SEG], r1[q]]
                    if any(w_ is None for w_ in quad) or not keep([w_[2] for w_ in quad]):
                        continue
                    f = bm.faces.new([w_[0] for w_ in quad])
                    for l, w_ in zip(f.loops, quad):
                        l[uvl].uv = w_[1]
            return rows
        # wet rock first: from inside the waterline out to where it dries, with an uneven edge
        def wet(e, ang, g):
            edge = 1.3 + 0.25 * noise.noise(Vector((cx + 3 * math.cos(ang), cy + 3 * math.sin(ang), 1.0)))
            t_ = max(0.0, min(1.0, (e - 1.0) / max(0.1, edge - 1.0)))
            return (0.0, 1.0 - t_ * t_ * (3 - 2 * t_))
        grid([0.45 + 0.13 * q for q in range(14)], lambda g: g + 0.018, wet, lambda gs: max(gs) > level - 0.01)
        # the water: level, with its depth at every point for the shader
        rows = grid([0.14 + 0.14 * q for q in range(8)], lambda g: level, lambda e, ang, g: (max(0.0, level - g), -1.0),
                    lambda gs: min(gs) < level)
        mid = bm.verts.new((cx, cy, level))
        for q in range(SEG):
            p0, p1 = rows[0][q], rows[0][(q + 1) % SEG]
            if p0 is None or p1 is None:
                continue
            f = bm.faces.new([mid, p0[0], p1[0]])
            for l, uv_ in zip(f.loops, ((level - z0, -1.0), p0[1], p1[1])):
                l[uvl].uv = uv_
        bm.normal_update()
        for f in bm.faces:
            if f.normal.z < 0:
                f.normal_flip()
            f.smooth = True
        me = bpy.data.meshes.new("CavePool%d" % len(made))
        bm.to_mesh(me)
        bm.free()
        me.materials.append(bpy.data.materials.get("cave_water") or bpy.data.materials.new("cave_water"))
        ob = bpy.data.objects.new("CavePool%d" % len(made), me)
        bpy.context.scene.collection.objects.link(ob)
        made.append(ob)
    print("RESULT pools %d of %d hold water" % (len(made), len(pools)))
    return made


def quarry_wall_texture():
    """The Old Quarry gallery's own rock picture (B1923): the caves' bedded rock, drained of its rust and paled to the
    quarry's limestone, so it still repeats cleanly. (It used rock_face_01's picture, which is a scan's sheet of
    separate pieces and not a repeating picture: every face showed a smeared scrap of it.)"""
    im = Image.open(os.path.join(TEX, "cave_wall_diff.jpg")).convert("RGB")
    gray = im.convert("L").convert("RGB")
    im = Image.blend(im, gray, 0.78)
    im = ImageEnhance.Contrast(im).enhance(0.8)
    r, g, b = ImageEnhance.Brightness(im).enhance(1.5).split()
    Image.merge("RGB", [ch.point(lambda v, q=q: int(min(255, v * q))) for ch, q in zip((r, g, b), (1.0, 0.975, 0.91))]).save(
        os.path.join(TEX, "quarry_wall_diff.jpg"), quality=90)


def cave_rock_texture():
    """The caves' own rock picture (B1984): the same beds with most of their rust drained, a tan and gray stone that the
    lanterns warm. At full strength it glowed orange against the gray gravel. Made beside the old one, which the quarry's
    and the red sandstone pictures are still made from."""
    im = Image.open(os.path.join(TEX, "cave_wall_diff.jpg")).convert("RGB")
    im = Image.blend(im, im.convert("L").convert("RGB"), 0.58)
    r, g, b = ImageEnhance.Brightness(im).enhance(1.12).split()
    Image.merge("RGB", [ch.point(lambda v, q=q: int(min(255, v * q))) for ch, q in zip((r, g, b), (1.0, 0.97, 0.90))]).save(
        os.path.join(TEX, "cave_rock_diff.jpg"), quality=90)


def _floor_at(st, x, y):
    j = min(range(len(st)), key=lambda i: (st[i][0] - x) ** 2 + (st[i][1] - y) ** 2)
    return st[j][2]


def facade_textures():
    """The layout of the four facade pictures (4 window bays x 4 floors, 13.6 m square) and the city's paving pictures. The facades
    themselves come from facade_relief.py since B2117, in this same layout; this no longer writes them."""
    S, G = 1024, 4
    def base(pid, reps, tint=(1, 1, 1), bright=1.0):
        im = Image.open(os.path.join(PH, f"{pid}_diff_1k.jpg")).convert("RGB").resize((S // reps, S // reps))
        out = Image.new("RGB", (S, S))
        for i in range(reps):
            for j in range(reps):
                out.paste(im, (i * (S // reps), j * (S // reps)))
        out = ImageEnhance.Brightness(out).enhance(bright)
        r, g, b = out.split()
        return Image.merge("RGB", [ch.point(lambda v, k=k: int(min(255, v * k))) for ch, k in zip((r, g, b), tint)])
    import random
    def windows(img, wfrac, hfrac, frame, glass, seed, sill=True, mullion=1):
        d = ImageDraw.Draw(img)
        rnd = random.Random(seed)
        c = S // G
        for i in range(G):
            for j in range(G):
                x0, y0 = i * c + c * (1 - wfrac) / 2, j * c + c * (1 - hfrac) * 0.42
                x1, y1 = x0 + c * wfrac, y0 + c * hfrac
                d.rectangle((x0 - 5, y0 - 5, x1 + 5, y1 + 5), fill=frame)
                k = rnd.uniform(0.75, 1.25)
                col = tuple(int(min(255, v * k)) for v in glass)
                d.rectangle((x0, y0, x1, y1), fill=col)
                if rnd.random() < 0.3:                                   # a blind or curtain in some windows
                    d.rectangle((x0, y0, x1, y0 + (y1 - y0) * rnd.uniform(0.25, 0.6)), fill=(170, 165, 150))
                d.rectangle((x0, y0, x1, y0 + (y1 - y0) * 0.16), fill=tuple(int(v * 0.6) for v in col))   # reveal shadow
                for q in range(1, mullion + 1):
                    xm = x0 + (x1 - x0) * q / (mullion + 1)
                    d.rectangle((xm - 2, y0, xm + 2, y1), fill=frame)
                if sill:
                    d.rectangle((x0 - 9, y1 + 5, x1 + 9, y1 + 13), fill=(196, 190, 178))
                    d.rectangle((x0 - 9, y1 + 13, x1 + 9, y1 + 17), fill=(70, 62, 56))
        return img
    brick = windows(base("brick_wall_006", 4, bright=0.95), 0.42, 0.56, (226, 220, 206), (44, 56, 70), 1)
    # B2117: brick is no longer saved; facade_relief.py makes city_facade_brick.jpg, with its relief and shine
    conc = windows(base("concrete_wall_004", 2, bright=1.1), 0.62, 0.5, (58, 60, 64), (50, 66, 82), 2, sill=False, mullion=2)
    # B2117: conc is no longer saved; facade_relief.py makes city_facade_concrete.jpg, with its relief and shine
    tile = windows(base("rectangular_facade_tiles", 4, tint=(1.0, 0.97, 0.9), bright=1.15), 0.5, 0.6, (60, 56, 52), (40, 52, 64), 3)
    # B2117: tile is no longer saved; facade_relief.py makes city_facade_tile.jpg, with its relief and shine
    # curtain wall: glass with mullions and a spandrel band per floor
    g = Image.new("RGB", (S, S), (52, 74, 96))
    d = ImageDraw.Draw(g)
    rnd = random.Random(5)
    c = S // G
    for i in range(G * 2):
        for j in range(G):
            k = rnd.uniform(0.82, 1.18)
            d.rectangle((i * c // 2, j * c, (i + 1) * c // 2, (j + 1) * c), fill=(int(52 * k), int(76 * k), int(100 * k)))
    for j in range(G):
        d.rectangle((0, j * c + int(c * 0.78), S, (j + 1) * c), fill=(36, 46, 58))
        d.rectangle((0, j * c + int(c * 0.76), S, j * c + int(c * 0.78)), fill=(150, 156, 160))
    for i in range(G * 2):
        d.rectangle((i * c // 2 - 3, 0, i * c // 2 + 3, S), fill=(150, 156, 160))
    # B2117: g is no longer saved; facade_relief.py makes city_facade_glass.jpg, with its relief and shine
    for pid, out in (("asphalt_02", "city_asphalt"), ("concrete_pavement", "city_pave"), ("concrete_wall_004", "city_concrete")):
        shutil.copy(os.path.join(PH, f"{pid}_diff_1k.jpg"), os.path.join(TEX, f"{out}_diff.jpg"))
        shutil.copy(os.path.join(PH, f"{pid}_nor_gl_1k.jpg"), os.path.join(TEX, f"{out}_nor.jpg"))


BAY = 3.4          # one window bay and one floor; facade textures hold 4 x 4 of them


SHOP_PAINT = ("t_green", "g_black", "t_red", "g_leather", "t_blue", "t_beam_dark")   # build 3738: the canvas sign board read as a blank white panel


# A street's center line: each cell's yellow strip, and where it ends: at the stop lines, 10.65 m from the crossing's middle
# (CityLifeBuild.Crosswalks). It ran through the crosswalks and out into the crossing (B2172).
CENTER_LINE, LINE_END = 36.9, 26.35


SHOP_ROW, SHEET_ROOMS, SHOP_TALL = 86 / 2048, 608 / 2048, 480 / 2048      # the sheet of Tools/city/join_shops.py


def shop_window(ob_seed, x, y, w, d):
    """Which window of a city building a point on its shop floor belongs to, and what is sold there: (the window's middle
    along the wall, shop 0 pantry, 1 clothes or 2 home, its number). Next-door windows always differ. CityLifeBuild.WindowDisplays
    works the shop out the same way, so what stands in a window goes with the room behind it: keep the two alike."""
    if abs(abs(x) - w / 2) < abs(abs(y) - d / 2):
        side, t, L = 2 if x < 0 else 3, y, d
    else:
        side, t, L = 0 if y < 0 else 1, x, w
    i = max(0, min(int(round(L / BAY)) // 2 - 1, int((t + L / 2) // (2 * BAY))))
    return -L / 2 + BAY + i * 2 * BAY, (ob_seed + side + i) % 3, side * 5 + i


def shop_sign_uvs(ob, seed, w, d):
    """Lay city_shops.jpg (Tools/city/join_shops.py) on a city building: a shop of its own behind each window (B2230; every
    window along a wall showed the same shelves), a name board and hanging signs for what that shop sells."""
    me = ob.data
    idx = [i for i, mm in enumerate(me.materials) if mm.name == "c_shopinside"]
    uvl = me.uv_layers.active.data
    for p in me.polygons:
        if p.material_index not in idx:
            continue
        n, c = p.normal, p.center
        u = Vector((0, 0, 1)).cross(n) if abs(n.z) < 0.95 else Vector((1, 0, 0))
        v = n.cross(u)
        co = [me.vertices[me.loops[l].vertex_index].co for l in p.loop_indices]
        us, vs = [q.dot(u) for q in co], [q.dot(v) for q in co]
        mid, kind, k = shop_window(seed, c.x, c.y, w, d)
        if c.z < 2.3:                                                   # the room: 1.7 m, half way up the back wall
            turned, slide = -1 if k % 7 > 3 else 1, (k * 0.37) % 1
            at = mid * (u.y if abs(u.y) > abs(u.x) else u.x)
            for l, a, q in zip(p.loop_indices, us, co):
                uvl[l].uv = (turned * (a - at) / 5.12 + slide, 1 - SHEET_ROOMS - SHOP_TALL * kind - SHOP_TALL * min(0.992, max(0.008, (2.9 - q.z) / 2.4)))
            continue
        if c.z > 2.9:                                                   # the name over the window
            j = kind * 4 + (seed // 3 + k + k // 3) % 4
            u0, du, top = (j % 2) / 2, 0.5, (j // 2) * SHOP_ROW
        else:                                                           # a square sign on a pier
            j = (0, 4, 8)[kind] + (seed + k) % (4, 4, 3)[kind]
            u0, du, top = j / 11, 1 / 11, 6 * SHOP_ROW
        for l, a, b in zip(p.loop_indices, us, vs):
            uvl[l].uv = (u0 + du * (a - min(us)) / max(1e-6, max(us) - min(us)), 1 - top - SHOP_ROW * (1 - (b - min(vs)) / max(1e-6, max(vs) - min(vs))))


def _shopfronts(m, w, d, bx, by, seed, doors=True):
    """B1984 (build 3729, city street life 78%): the street floor was a concrete block with flat dark glass boxes on it.
    Now each shopfront is set back between piers under a header: a low stall riser, clear glass, a lit shop behind it
    (an unlit warm back wall with a stocked shelf), a sign panel on the header and, on the front, a framed glass door
    and blade signs on the piers. Boxes only, about 70 triangles a shopfront, for the phones' frame rate."""
    T = BAY + 0.4                                                       # the base course, -0.4 to 3.4 as before
    # B2088, second pass: the shops have real depth. The core stands 1.1 m in, so a room 0.8 m deep runs behind the
    # piers all the way around, with a wood floor and a ceiling; the picture of the stocked shop is its back wall, and
    # window displays stand on the floor behind each pane
    m.box("c_concrete", (0, 0, BAY / 2 - 0.2), (w - 2.2, d - 2.2, T))  # the core behind the shops
    m.box("t_beam_dark", (0, 0, 0.52), (w - 0.6, d - 0.6, 0.06))       # the shops' floor, level with the stall risers
    m.box("t_white", (0, 0, 2.9), (w - 0.6, d - 0.6, 0.06))            # and their ceiling (a material the model already has)
    for sx_ in (-1, 1):                                                 # the back walls: a shop of its own for each window (B2230)
        for L, across in ((d, True), (w, False)):
            n = int(round(L / BAY)) // 2
            for i in range(n):
                a, b = max(-L / 2 + 1.09, -L / 2 + i * 2 * BAY), min(L / 2 - 1.09, -L / 2 + (i + 1) * 2 * BAY)
                at, size = ((sx_ * (w / 2 - 1.09), (a + b) / 2, 1.7), (0.02, b - a, 2.4)) if across else (((a + b) / 2, sx_ * (d / 2 - 1.09), 1.7), (b - a, 0.02, 2.4))
                m.box("c_shopinside", at, size)
    # An end wall from each corner of the core to the corner pier: without it you saw the sky through the corner shop, in at
    # one street's window and out of the other's.
    for sx_ in (-1, 1):
        for sy_ in (-1, 1):
            m.box("c_shopinside", (sx_ * (w / 2 - 0.69), sy_ * (d / 2 - 0.69), 1.7), (1.16, 0.03, 2.4), rot=(0, 0, sx_ * sy_ * math.pi / 4))
    ow = BAY * 1.5
    k0 = 0
    for side in ("-y", "y", "-x", "x"):
        along_y = side in ("-x", "x")
        L, n = (d, by // 2) if along_y else (w, bx // 2)
        sg = -1 if side.startswith("-") else 1
        face = (w if along_y else d) / 2 + 0.25                         # the piers' street face
        front = side == "-y"

        def put(mat, a, c, z, sa, sc, h):
            """A box at a along the side and c out from the middle, sa long and sc deep."""
            if along_y:
                m.box(mat, (sg * c, a, z), (sc, sa, h))
            else:
                m.box(mat, (a, sg * c, z), (sa, sc, h))

        cs = [-L / 2 + BAY + k * 2 * BAY for k in range(n)]
        end = L / 2 + (-0.3 if along_y else 0.25)                       # the side walls stop behind the front's corner piers
        edges = [-end] + [x for c in cs for x in (c - ow / 2, c + ow / 2)] + [end]
        for a, b in zip(edges[0::2], edges[1::2]):                      # piers, up to the header (they ran through it,
            put("c_concrete", (a + b) / 2, face - 0.275, 1.225, b - a, 0.55, 3.25)      # two faces in one plane)
        put("c_concrete", 0, face - 0.275, 3.125, 2 * end, 0.55, 0.55)   # the header over the shop windows
        for i, c in enumerate(cs):
            k0 += 1
            paint = SHOP_PAINT[(seed + k0 * 7) % len(SHOP_PAINT)]
            put("c_concrete", c, face - 0.4, 0.075, ow, 0.3, 0.95)       # stall riser under the glass
            put("t_tankglass", c, face - 0.25, 1.7, ow, 0.03, 2.3)      # the shop window: nearly clear glass (t_pane laid a milky veil over the shop in sunlight)
            # B2088: the flat cream panel and one long colored slab read as a blank wall from the sidewalk. Now a
            # picture of a stocked, lit shop stands behind the glass (make_shop_inside.py, mapped by position, so
            # each window shows another part of it), and the glass has a storefront frame
            # The window display itself is a real one, stood in the windows near the player by the city scene (B2175,
            # CityLifeBuild.WindowDisplays); the boxes, green cones and faceted dress forms that were built in here are gone.
            for j in (-1, 1):
                put("g_black", c + j * ow / 6, face - 0.25, 1.7, 0.05, 0.06, 2.3)   # two mullions
            put("g_black", c, face - 0.25, 2.42, ow, 0.05, 0.05)                    # and a transom bar, a hair thinner: their faces lay in one plane and flickered
            if not front:                                               # the front's awnings cover its header
                put(paint, c, face + 0.02, 3.12, ow - 0.4, 0.04, 0.42)              # sign panel on the header
                put("c_shopinside", c, face + 0.05, 3.12, ow - 0.5, 0.03, 0.34)     # the shop's name (shop_sign_uvs; it was a blank white bar)
            else:
                dx = c + (ow / 2 - 0.7) * (1 if (seed + i) % 2 else -1)              # a glass door at one end
                for j in (-0.52, 0.52):
                    put("g_black", dx + j, face - 0.23, 1.15, 0.06, 0.08, 2.3)
                put("g_black", dx, face - 0.23, 2.33, 1.1, 0.08, 0.06)
                # B2180: the door itself (the frame stood open in front of the low wall under the window): stiles, rails, a
                # painted panel with a raised field below the glass, a kick plate and a pull handle on its plate
                if doors:
                    put(paint, dx, face - 0.215, 0.44, 0.98, 0.05, 0.84)
                    put(paint, dx, face - 0.185, 0.56, 0.62, 0.03, 0.36)
                    put("t_iron", dx, face - 0.186, 0.15, 0.94, 0.012, 0.2)
                    for j in (-0.425, 0.425):
                        put(paint, dx + j, face - 0.215, 1.575, 0.13, 0.05, 1.43)
                    put(paint, dx, face - 0.215, 2.215, 0.72, 0.05, 0.15)
                    hx = dx + 0.425 * (-1 if (seed + i) % 2 else 1)
                    put("t_iron", hx, face - 0.186, 1.08, 0.07, 0.012, 0.34)
                    put("t_iron", hx, face - 0.135, 1.08, 0.028, 0.028, 0.3)
                    for z_ in (0.95, 1.21):
                        put("t_iron", hx, face - 0.16, z_, 0.02, 0.06, 0.02)
        if front:
            for a, b in list(zip(edges[0::2], edges[1::2]))[1:-1]:      # blade signs on every other pier
                if (seed + int(a)) % 2:
                    put(SHOP_PAINT[(seed + int(a * 3)) % len(SHOP_PAINT)], (a + b) / 2, face + 0.375, 2.55, 0.05, 0.75, 0.8)      # fixed to the pier (it hung 5 cm off it)
                    put("c_shopinside", (a + b) / 2, face + 0.39, 2.55, 0.08, 0.64, 0.7)      # what the shop sells, on both sides


AWN_OUT, AWN_TOP, AWN_LOW = 1.42, 3.44, 2.92                             # how far out, and its height at the wall and at the front bar


def _city_awning(m, cx, yF, w):
    """A canvas awning over a shopfront of a city building (B2179): a sheet that sags between its four arms, a side panel at
    each end, and a hanging edge cut in scallops. They were flat colored boards. yF is the piers' street face."""
    nx, ny = 6, 3

    def at(i, j):
        u, f = i / nx, j / ny
        sag = 0.035 * math.sin(u * 3 * math.pi) ** 2 * math.sin(f * math.pi * 0.85) + 0.03 * math.sin(f * math.pi)
        return (cx - w / 2 + u * w, yF - 0.01 - f * AWN_OUT, AWN_TOP + (AWN_LOW - AWN_TOP) * f - sag)

    for j in range(ny):
        for i in range(nx):
            m.poly("c_awning", [at(i, j), at(i + 1, j), at(i + 1, j + 1), at(i, j + 1)])
    for i in (0, nx):                                                     # the ends
        foot = [(at(i, j)[0], at(i, j)[1], min(at(i, j)[2] - 0.02, AWN_LOW - 0.04)) for j in range(ny + 1)]
        for j in range(ny):
            m.poly("c_awning", [at(i, j), at(i, j + 1), foot[j + 1], foot[j]])
    n, yV = int(round(w / 0.34)) * 3, yF - 0.012 - AWN_OUT
    xs = [cx - w / 2 + w * q / n for q in range(n + 1)]
    zs = [AWN_LOW - (0.19, 0.265, 0.265)[q % 3] for q in range(n + 1)]
    for a, b, za, zb in zip(xs, xs[1:], zs, zs[1:]):
        m.poly("c_awning", [(a, yV, AWN_LOW), (b, yV, AWN_LOW), (b, yV - 0.012, zb), (a, yV - 0.012, za)])
    m.beam("t_iron", (cx - w / 2, yF - AWN_OUT + 0.02, AWN_LOW - 0.035), (cx + w / 2, yF - AWN_OUT + 0.02, AWN_LOW - 0.035), 0.035)     # the front bar
    for i in range(4):                                                    # and the arms that hold it, from the header
        x = cx - w / 2 + 0.05 + i * (w - 0.1) / 3
        m.beam("t_iron", (x, yF + 0.02, AWN_LOW - 0.05), (x, yF - AWN_OUT + 0.02, AWN_LOW - 0.045), 0.028)


def awning_finish(ob, yF, w0, seed):
    """Lay city_awning_diff.jpg (Tools/city/make_awning.py: four bands, 2.04 m across) on the awnings, and turn the cloth's
    faces up and out: it is drawn from both sides."""
    me = ob.data
    idx = [i for i, mm in enumerate(me.materials) if mm.name == "c_awning"]
    bm = bmesh.new()
    bm.from_mesh(me)
    uvl = bm.loops.layers.uv.active
    bmesh.ops.remove_doubles(bm, verts=list({v for f in bm.faces if f.material_index in idx for v in f.verts}), dist=0.0005)      # one cloth, smooth over its folds
    for f in bm.faces:
        if f.material_index not in idx:
            continue
        c, n = f.calc_center_median(), f.normal
        hang, side = c.y < yF - AWN_OUT - 0.002, abs(n.x) > 0.9
        bay = int((c.x + w0 / 2) // (2 * BAY))
        band = (seed + bay) % 4
        if (hang and n.y > 0) or (not hang and not side and n.z < 0):
            f.normal_flip()
        f.smooth = not side
        for l in f.loops:
            p = l.vert.co
            down = (yF - p.y) / AWN_OUT
            if hang:
                u, r = p.x / 2.04, 200 + (AWN_LOW - p.z) / 0.265 * 54
            elif side:                                                    # the end panel: one color, the stripe next to the edge
                u, r = 0.03 + 0.05 * (AWN_TOP - p.z), 8 + min(max(down, 0), 1) * 186
            else:
                u, r = p.x / 2.04, 1 + min(max(down, 0), 1) * 197
            l[uvl].uv = (u, 1 - (band * 256 + r) / 1024)
    bm.to_mesh(me)
    bm.free()


def city_models(name, tiers, fac, crown):
    """A city building and its light copy for far streets (B2067), whose awnings are plain boards."""
    plain = city_building(name, tiers, fac, crown, boards=True)
    far = far_copy(plain, keep=0.7, fold=CITY_FOLD, thin=0.35, tall=2.5, settle=True)
    bpy.data.meshes.remove(plain.data)                                    # its object goes with it
    half = city_building(name, tiers, fac, crown, mid=True)
    mid = far_copy(half, keep=0.3, fold=CITY_MID_FOLD)
    bpy.data.meshes.remove(half.data)
    near = city_building(name, tiers, fac, crown)
    mid.name = mid.data.name = name + "_Mid"
    return [near, mid, far, city_outline(name, tiers, fac, crown)]


def city_outline(name, tiers, facade, crown):
    """<name>_Block: a city building far down the street or across town, under a tenth of the screen high (B2190): its walls,
    its band of shop windows, its parapets and the big shapes on its roof, in four or five materials and 120 to 250
    triangles. Hundreds of them are in view at once from any street."""
    m = Mesh(name + "_Block")
    w, d, z = tiers[0][0] * BAY, tiers[0][1] * BAY, BAY
    m.box("c_concrete", (0, 0, BAY / 2), (w + 0.5, d + 0.5, BAY))
    m.box("c_shopinside", (0, 0, 1.7), (w - 2.0, d + 0.56, 2.3))
    m.box("c_shopinside", (0, 0, 1.701), (w + 0.56, d - 2.0, 2.298))
    for k in range(1, tiers[0][0] // 2):                                     # the piers between the shops, right through the building
        m.box("c_concrete", (-w / 2 + 2 * k * BAY, 0, 1.7), (BAY / 2, d + 0.6, 2.32))
    for k in range(1, tiers[0][1] // 2):
        m.box("c_concrete", (0, -d / 2 + 2 * k * BAY, 1.7), (w + 0.6, BAY / 2, 2.32))
    for bx, by, fl in tiers:
        w, d, h = bx * BAY, by * BAY, fl * BAY
        m.box(facade, (0, 0, z + h / 2), (w, d, h))
        z += h
        m.box("c_concrete", (0, 0, z + 0.33), (w + 0.4, d + 0.4, 0.94))
        m.box("c_roof", (0, 0, z + 0.45), (w - 0.35, d - 0.35, 0.74))
    z += 0.8
    m.box("c_roof", (w * 0.18, -d * 0.15, z + 0.75), (min(4.0, w * 0.3), min(3.0, d * 0.3), 1.6))
    m.box("c_concrete", (-w * 0.22, d * 0.22, z + 0.85), (2.4, 3.0, 1.8))
    if crown == "tank":
        m.cyl("g_leather", (-w * 0.25, -d * 0.2 + 1.2, z + 2.2), 1.7, 2.8, sides=8)
        m.cyl("c_roof", (-w * 0.25, -d * 0.2 + 1.2, z + 5.0), 1.85, 1.1, sides=8, r1=0.05)
        m.box("g_leather", (-w * 0.25, -d * 0.2 + 1.2, z + 1.05), (0.5, 0.5, 2.3))
    elif crown == "spire":
        m.cyl("c_concrete", (0, 0, z - 0.6), 2.2, 6.2, sides=8, r1=1.0)
        m.cyl("c_roof", (0, 0, z + 5.6), 0.25, 14.0, sides=4, r1=0.05)
    ob = m.finish()
    shop_sign_uvs(ob, sum(map(ord, name)), tiers[0][0] * BAY, tiers[0][1] * BAY)
    return ob


# Where facade_relief.py paints the window in each 3.4 m bay: its width and height as parts of the bay.
CITY_WINDOW = {"c_fac_brick": (0.42, 0.56), "c_fac_concrete": (0.62, 0.5), "c_fac_tile": (0.5, 0.6)}


def _city_trim(m, facade, w, d, z0, floors, low, mid=False):
    """Stonework that stands out from a city building's walls and throws real shadows (B2187; the walls were flat pictures
    from the shops to the roof): sills and heads on the windows of the two floors over the shops, long and short corner
    stones on brick, a belt over the second floor, brackets under the cornice, and metal fins up the glass towers.
    low is the building's lowest tier. All in materials the model already has."""
    top = z0 + floors * BAY

    def put(mat, side, a, out, z, sa, h):
        """A box a along a side, standing out from the wall by out, its middle at z, sa long and h high."""
        sg = -1 if side.startswith("-") else 1
        if side in ("-x", "x"):
            m.box(mat, (sg * (w / 2 + out / 2 - 0.02), a, z), (out + 0.04, sa, h))
        else:
            m.box(mat, (a, sg * (d / 2 + out / 2 - 0.02), z), (sa, out + 0.04, h))

    sides = [(s, w if s.endswith("y") else d) for s in ("-y", "y", "-x", "x")]
    if facade == "c_fac_glass":
        for side, L in sides:
            n = int(round(L / BAY))
            for k in range(1, n):
                put("t_white", side, -L / 2 + k * BAY, 0.10, (z0 + top) / 2, 0.07, top - z0 - 0.4)
            if low:
                for f in range(1, 4):
                    put("t_white", side, 0, 0.06, z0 + f * BAY - 0.04, L + (0.11 if side.endswith("y") else -0.05), 0.08)
        return
    wf, hf = CITY_WINDOW[facade]
    ww, foot = wf * BAY, BAY * (1 - (1 - hf) * 0.42 - hf)                  # the window's width, and its foot above the floor line
    head = foot + hf * BAY
    for side, L in sides:
        n = int(round(L / BAY))
        for f in range(2 if low else 0):
            for k in range(n):
                a, zf = -L / 2 + (k + 0.5) * BAY, z0 + f * BAY
                if facade == "c_fac_concrete":                            # a cast frame around the whole window
                    put("c_concrete", side, a, 0.14, zf + foot - 0.07, ww + 0.28, 0.10)
                    put("c_concrete", side, a, 0.16, zf + head + 0.07, ww + 0.28, 0.10)
                    for s_ in (-1, 1):
                        put("c_concrete", side, a + s_ * (ww / 2 + 0.08), 0.12, zf + (foot + head) / 2, 0.10, hf * BAY + 0.06)
                else:
                    put("c_concrete", side, a, 0.11, zf + foot - 0.055, ww + 0.20, 0.09)
                    put("c_concrete", side, a, 0.07, zf + head + (0.14 if facade == "c_fac_brick" else 0.10), ww + 0.28, 0.20 if facade == "c_fac_brick" else 0.14)
        if low and floors > 3:
            put("c_concrete", side, 0, 0.09, z0 + 2 * BAY - 0.03, L + (0.17 if side.endswith("y") else -0.05), 0.16)                # the belt
        if facade != "c_fac_concrete":
            put("c_concrete", side, 0, 0.12, top - 0.43, L + (0.23 if side.endswith("y") else -0.05), 0.14)                         # a second step under the cornice
            for k in range(0 if mid else 2 * n):                          # and its brackets
                put("c_concrete", side, -L / 2 + (k + 0.5) * BAY / 2, 0.20, top - 0.50, 0.14, 0.28)
    if facade == "c_fac_brick":                                           # corner stones, long and short by turns
        for sx in (-1, 1):
            for sy in (-1, 1):
                if not low:
                    m.box("c_concrete", (sx * (w / 2 + 0.035 - 0.25), sy * (d / 2 + 0.035 - 0.25), (z0 + top) / 2 - 0.2), (0.5, 0.5, top - z0 - 0.7))
                    continue
                z, k, high = z0 + 0.14, 0, 1.25 if mid else 0.62
                while z + high < top - 0.5:
                    a, b = (0.62, 0.38) if k % 2 else (0.38, 0.62)
                    m.box("c_concrete", (sx * (w / 2 + 0.035 - a / 2), sy * (d / 2 + 0.035 - b / 2), z + high / 2), (a, b, high - 0.01))
                    z += high + 0.01
                    k += 1


def _window_units(m, facade, w, d, z0, floors, low, seed, stairs, mid=False, sides=("-y", "y", "-x", "x")):
    """Air conditioners in some of the windows over the shops (B2388; the walls above the third floor were flat from end to end):
    a gray metal box on the sill with a dark grille and a bracket under it, in clusters as people buy them. More of them on the
    brick and tile apartment houses than in the concrete blocks; none in glass. stairs: a fire escape climbs the +x side.
    Far copies leave them out; the middle one has the boxes alone."""
    if facade == "c_fac_glass":
        return
    import random
    rnd = random.Random(seed * 31 + floors)
    wf, hf = CITY_WINDOW[facade]
    ww, foot = wf * BAY, BAY * (1 - (1 - hf) * 0.42 - hf)
    share = 0.07 if facade == "c_fac_concrete" else 0.15
    for side, L in [(s, w if s.endswith("y") else d) for s in sides]:
        sg, n = -1 if side.startswith("-") else 1, int(round(L / BAY))
        column = [rnd.uniform(0.3, 2.0) for _ in range(n)]                     # one line of flats has more of them than the next
        for f in range(floors):
            for k in range(n):
                hit, off, deep = rnd.random() < share * column[k], rnd.choice((-1, 1, 1)), rnd.uniform(0.30, 0.44)
                a = -L / 2 + (k + 0.5) * BAY
                if not hit or (stairs and side == "x" and abs(a) < 1.6 * BAY):
                    continue
                a += off * (ww / 2 - 0.40)
                z = z0 + f * BAY + foot + (0.02 if low and f < 2 else 0.0)

                def put(mat, along, out0, out1, zc, sa, h):
                    o, t = (out0 + out1) / 2, out1 - out0
                    if side in ("-x", "x"):
                        m.box(mat, (sg * (w / 2 + o), a + along, zc), (t, sa, h))
                    else:
                        m.box(mat, (a + along, sg * (d / 2 + o), zc), (sa, t, h))

                put("t_corr", 0, -0.02, deep, z + 0.20, 0.62, 0.39)
                if mid:
                    continue
                put("g_black", 0, deep, deep + 0.008, z + 0.20, 0.50, 0.27)
                put("t_iron", 0, 0.0, deep - 0.06, z - 0.02, 0.06, 0.05)
                if f < 4:                                                       # the grille's bars, where they can be told apart
                    for j in range(3):
                        put("t_corr", 0, deep, deep + 0.016, z + 0.12 + j * 0.08, 0.50, 0.018)


def _city_parapet(m, w, d, z, far):
    """A flat roof behind a stone parapet with a coping (B2188): the deck lies 50 cm below the top of the wall, and the roofing
    turns up against the wall's foot. It was a bare slab laid over the walls."""
    if far:                                                                  # the same outline in two boxes
        m.box("c_concrete", (0, 0, z + 0.33), (w + 0.34, d + 0.34, 0.94))
        m.box("c_roof", (0, 0, z + 0.45), (w - 0.35, d - 0.35, 0.74))
        return
    m.box("c_roof", (0, 0, z - 0.02), (w - 0.1, d - 0.1, 0.44))
    for sg in (-1, 1):
        for along_x in (True, False):
            half, L = (d / 2, w + 0.3) if along_x else (w / 2, d - 0.3)      # the walls on the x sides stop against the others

            def put(mat, at, thick, lo, hi, cut=0.0):
                c, s_ = (0, sg * at, (lo + hi) / 2), (L - cut, thick, hi - lo)
                m.box(mat, c if along_x else (c[1], 0, c[2]), s_ if along_x else (thick, L - cut, hi - lo))
            put("c_concrete", half, 0.30, z - 0.14, z + 0.70)
            put("c_concrete", half, 0.40, z + 0.70, z + 0.80, -0.1 if along_x else 0.1)
            put("c_roof", half - 0.165, 0.03, z + 0.19, z + 0.45, 0.63 if along_x else 0.06)


def _roof_tank(m, x, y, z, far):
    """A wooden water tank on an iron stand: boards, hoops, a pointed roof, braces, a ladder and a pipe down (B2188)."""
    R, FOOT, H = 1.7, 2.8, 2.8
    legs = [(x + sx * 1.1, y + sy * 1.1) for sx, sy in ((-1, -1), (1, -1), (1, 1), (-1, 1))]
    for lx, ly in legs:
        m.beam("t_iron", (lx, ly, z - 0.02), (lx, ly, z + FOOT), 0.14)
    m.cyl("t_wood_old", (x, y, z + FOOT), R, H, sides=14 if far else 24, smooth=not far)
    m.cyl("t_roof_slate", (x, y, z + FOOT + H), R + 0.15, 1.1, sides=14 if far else 24, r1=0.05, smooth=False)
    if far:
        return
    for k in range(4):
        (ax, ay), (bx, by) = legs[k], legs[(k + 1) % 4]
        m.beam("t_iron", (ax, ay, z + FOOT - 0.08), (bx, by, z + FOOT - 0.08), 0.16)
        m.beam("t_iron", (ax, ay, z + 0.25), (bx, by, z + FOOT - 0.3), 0.05)
        m.beam("t_iron", (bx, by, z + 0.25), (ax, ay, z + FOOT - 0.3), 0.05)
    for h in (0.18, 0.55, 0.98, 1.5, 2.1, 2.62):                             # the hoops sit closer near the foot, where the water pushes most
        m.cyl("t_iron", (x, y, z + FOOT + h), R + 0.022, 0.05, sides=24, cap=False, smooth=True)
    m.cyl("t_iron", (x, y, z - 0.02), 0.09, FOOT + 0.04, sides=8, cap=False, smooth=True)
    for s_ in (-0.2, 0.2):
        m.beam("t_iron", (x + s_, y - R - 0.16, z), (x + s_, y - R - 0.16, z + FOOT + H + 0.15), 0.04)
    for k in range(18):
        m.beam("t_iron", (x - 0.2, y - R - 0.16, z + 0.3 + k * 0.3), (x + 0.2, y - R - 0.16, z + 0.3 + k * 0.3), 0.025)
    for h in (FOOT + 0.5, FOOT + H - 0.3):
        m.box("t_iron", (x, y - R - 0.07, z + h), (0.44, 0.2, 0.04))


def _city_rooftop(m, w, d, z, seed, crown, far):
    """What stands on a city roof, whose deck is at z (B2188; it was three plain boxes): a corrugated machine house with a
    louver, a masonry stair house with its door, air conditioners with fan grilles on feet, a duct, vent pipes and a hatch,
    and a wooden tank on the older buildings. far: the same outlines only."""
    px, py, pw, pd = w * 0.18, -d * 0.15, min(4.0, w * 0.3), min(3.0, d * 0.3)
    if crown == "spire":                                                     # the spire stands in the middle
        px, py, pw, pd = w * 0.33, -d * 0.30, 2.4, 2.4
    sx, sy, sw, sd = -w * 0.22, d * 0.22, 2.3, 2.9
    m.box("t_corr", (px, py, z + 1.1), (pw, pd, 2.24))
    m.box("c_concrete", (sx, sy, z + 1.18), (sw, sd, 2.4))
    m.box("c_roof", (sx, sy, z + 2.43), (sw + 0.3, sd + 0.3, 0.12))
    units = [(-w * 0.3 + k * 2.4, -d * 0.32) for k in range(3 if w >= 20 else 2)]
    if crown == "tank":                                                      # clear of the tank's legs
        units = [(x + 0.4, -d / 2 + 1.5) for x, _ in units]
        _roof_tank(m, -w * 0.25, -d * 0.2 + 1.2, z, far)
    for ax, ay in units:
        m.box("t_corr", (ax, ay, z + 0.62), (1.6, 1.1, 0.84))
        m.cyl("g_black", (ax, ay, z + 1.03), 0.42, 0.035, sides=10 if far else 16)
    if far:
        return
    m.box("t_iron", (px, py, z + 2.26), (pw + 0.16, pd + 0.16, 0.10))        # the machine house's roof edge and base
    m.box("t_iron", (px, py, z + 0.06), (pw + 0.10, pd + 0.10, 0.14))
    lw = pw * 0.55
    m.box("g_black", (px, py - pd / 2 - 0.005, z + 1.25), (lw, 0.03, 1.1))    # a louver on the front
    for k in range(9):
        m.box("t_corr", (px, py - pd / 2 - 0.035, z + 0.77 + k * 0.12), (lw, 0.07, 0.02), rot=(math.radians(35), 0, 0))
    for s_ in (-1, 1):
        m.box("t_iron", (px + s_ * (lw / 2 + 0.03), py - pd / 2 - 0.03, z + 1.25), (0.06, 0.08, 1.2))
    dy = sy - sd / 2                                                         # the stair house's door, on the front
    m.box("t_iron", (sx, dy - 0.01, z + 1.03), (0.92, 0.05, 2.02))
    for s_ in (-1, 1):
        m.box("c_roof", (sx + s_ * 0.52, dy - 0.02, z + 1.06), (0.10, 0.10, 2.10))
    m.box("c_roof", (sx, dy - 0.02, z + 2.16), (1.14, 0.10, 0.10))
    m.box("t_corr", (sx + 0.34, dy - 0.07, z + 1.0), (0.13, 0.05, 0.03))
    m.cyl("t_corr", (sx, dy - 0.08, z + 2.24), 0.07, 0.10, sides=8)           # the lamp over it
    for k, (ax, ay) in enumerate(units):
        for s_ in (-1, 1):
            m.box("t_iron", (ax + s_ * 0.6, ay, z + 0.10), (0.10, 1.2, 0.22))  # feet
            m.box("g_black", (ax + s_ * 0.805, ay, z + 0.62), (0.02, 0.86, 0.58))
            m.box("g_black", (ax, ay + s_ * 0.555, z + 0.62), (1.3, 0.02, 0.58))
            for j in range(4):                                               # the coils' guards
                m.box("t_corr", (ax, ay + s_ * 0.57, z + 0.42 + j * 0.135), (1.32, 0.02, 0.025))
        m.cyl("t_iron", (ax, ay, z + 1.02), 0.46, 0.09, sides=16, cap=False, smooth=True)
        for j in range(4):
            a = math.pi * j / 4
            m.beam("t_iron", (ax - 0.45 * math.cos(a), ay - 0.45 * math.sin(a), z + 1.10), (ax + 0.45 * math.cos(a), ay + 0.45 * math.sin(a), z + 1.10), 0.018)
        m.beam("t_iron", (ax + 0.5, ay + 0.5, z + 0.3), (ax + 0.5, ay + 1.3, z + 0.04), 0.05)
    # a duct out of the machine house's side that turns down into the roof
    run = min(3.2, w / 2 - px - pw / 2 - 1.0)
    if run > 1.0:
        x0 = px + pw / 2
        m.box("t_corr", (x0 + run / 2 - 0.02, py + 0.3, z + 1.35), (run + 0.04, 0.6, 0.5))
        m.box("t_corr", (x0 + run + 0.22, py + 0.3, z + 0.79), (0.5, 0.64, 1.64))
        for k in range(int(run / 0.9)):
            m.box("t_iron", (x0 + 0.6 + k * 0.9, py + 0.3, z + 1.35), (0.05, 0.66, 0.56))
        m.box("t_iron", (x0 + run + 0.22, py + 0.3, z + 0.05), (0.66, 0.80, 0.14))
    import random
    rnd = random.Random(seed)
    spots = [(x, y) for x in (-0.38, -0.08, 0.12, 0.40) for y in (-0.06, 0.16, 0.36)]
    rnd.shuffle(spots)
    stands = [(px + run / 2, py, (pw + run) / 2 + 1.2, pd / 2 + 1), (sx, sy, sw / 2 + 1, sd / 2 + 1)]
    if crown == "tank":
        stands.append((-w * 0.25, -d * 0.2 + 1.2, 2.3, 2.5))
    if crown == "spire":
        stands.append((0, 0, 3.0, 3.0))
    clear = [(x * w, y * d) for x, y in spots if all(abs(x * w - a) > p or abs(y * d - b) > q for a, b, p, q in stands)]
    for k, (x, y) in enumerate(clear[:6]):
        m.cyl("c_roof", (x, y, z - 0.02), 0.20, 0.10, sides=10, r1=0.10, cap=False)     # the collar where it comes through
        if k % 3 == 0:                                                       # a round vent with a hood
            m.cyl("t_corr", (x, y, z), 0.17, 0.62, sides=12, cap=False, smooth=True)
            m.cyl("t_corr", (x, y, z + 0.60), 0.30, 0.07, sides=12, smooth=False)
            m.cyl("t_corr", (x, y, z + 0.67), 0.30, 0.15, sides=12, r1=0.05, smooth=False)
        else:                                                                # a drain vent
            m.cyl("t_iron", (x, y, z), 0.055, 0.55 + 0.25 * (k % 2), sides=8, smooth=True)
    if len(clear) > 6:                                                       # a roof hatch on a curb
        x, y = clear[6]
        m.box("c_concrete", (x, y, z + 0.17), (1.0, 1.0, 0.36))
        m.box("t_corr", (x, y, z + 0.38), (1.1, 1.1, 0.08))
    ax, ay = sx - 0.8, sy + 1.1                                              # an aerial on the stair house
    m.beam("t_iron", (ax, ay, z + 2.45), (ax, ay, z + 4.9), 0.04)
    m.beam("t_iron", (ax - 0.75, ay, z + 4.6), (ax + 0.75, ay, z + 4.6), 0.025)
    for k in range(6):
        h = 0.42 - 0.045 * k
        m.beam("t_iron", (ax - 0.7 + k * 0.28, ay - h, z + 4.6), (ax - 0.7 + k * 0.28, ay + h, z + 4.6), 0.018)


def _fire_escape(m, wall, f, far, mid=False):
    """One floor of an iron fire escape on a building's side at x = wall (B2189): a landing of bars you can see through, a
    railing, brackets to the wall, and a stair with treads up to the next landing. It was a solid black plate with one beam.
    The floors high over the street have wider bars and no treads."""
    x0, zf, half = wall + 0.75, BAY * (f + 1) - 0.1, BAY * 0.8
    if far:
        m.box("t_iron", (x0 - 0.05, 0, zf), (1.4, 2 * half, 0.06))
        m.box("t_iron", (x0 + 0.62, 0, zf + 0.5), (0.04, 2 * half, 0.04))
        m.beam("t_iron", (x0, -BAY * 0.6, zf), (x0, BAY * 0.6, zf + BAY), 0.08)
        return
    near = f <= 3 and not mid
    inner, outer, split = wall - 0.02, wall + 1.42, wall + 0.72             # people walk along the wall; the stair runs outside them
    foot, top = -BAY * 0.62, BAY * 0.62                                      # where the stair starts and ends along the wall
    for x in (inner + 0.03, split, outer - 0.03):
        m.box("t_iron", (x, 0, zf), (0.05, 2 * half, 0.09))
    for sg in (-1, 1):
        m.box("t_iron", (wall + 0.70, sg * (half - 0.025), zf - 0.001), (1.44, 0.05, 0.088))
    bars = 9 if near else 3 if mid else 4
    for k in range(bars):                                                    # the landing's bars, along the wall
        x = inner + 0.10 + (split - inner - 0.16) * (k + 0.5) / bars
        m.box("t_iron", (x, 0, zf + 0.02), (0.035 if near else 0.08, 2 * half - 0.08, 0.03))
    # the outer half is open over the stair that comes up from below, and barred at its foot end
    lo, hi = -half, -BAY * 0.05 if f > 1 else half
    for k in range(bars):
        x = split + 0.06 + (outer - split - 0.14) * (k + 0.5) / bars
        m.box("t_iron", (x, (lo + hi) / 2, zf + 0.02), (0.035 if near else 0.08, hi - lo - 0.08, 0.03))
    if f > 1:                                                                # the step off the stair's top, past the opening
        m.box("t_iron", (wall + 1.06, (top + half) / 2 + 0.04, zf + 0.02), (0.66, half - top - 0.02, 0.03))
        m.box("t_iron", (wall + 1.06, hi, zf), (0.66, 0.05, 0.088))
    for h in ((0.55, 1.0) if near else (1.0,)):                              # rails on the three open sides
        m.box("t_iron", (outer - 0.03, 0, zf + h), (0.035, 2 * half, 0.035))
        for sg in (-1, 1):
            m.box("t_iron", (wall + 0.69, sg * (half - 0.02), zf + h), (1.40, 0.035, 0.034))
    posts = 9 if near else 3 if mid else 5
    for k in range(posts):
        m.box("t_iron", (outer - 0.03, -half + 0.02 + (2 * half - 0.04) * k / (posts - 1), zf + 0.5), (0.03, 0.03, 1.0))
    for sg in (-1, 1):
        m.beam("t_iron", (inner, sg * half * 0.85, zf - 0.95), (outer - 0.1, sg * half * 0.85, zf - 0.03), 0.05)       # brackets
    for x in (split + 0.06, outer - 0.10):                                   # the stair: two stringers, treads, a hand rail
        m.beam("t_iron", (x, foot, zf + 0.02), (x, top, zf + BAY - 0.02), 0.03, 0.14)
    if near:
        for k in range(1, 14):
            t = k / 14
            m.box("t_iron", (split + 0.35, foot + (top - foot) * t, zf + BAY * t), (0.52, 0.20, 0.025))
    m.beam("t_iron", (split + 0.05, foot, zf + 0.9), (split + 0.05, top - 0.6, zf + BAY * 0.86 + 0.9 - 0.02), 0.03)
    m.beam("t_iron", (split + 0.05, foot, zf), (split + 0.05, foot, zf + 0.9), 0.03)
    if f == 1:                                                               # the drop ladder, hung up out of reach
        for y in (half - 0.55, half - 0.15):
            m.beam("t_iron", (outer + 0.02, y, zf - 2.3), (outer + 0.02, y, zf + 1.1), 0.04)
        for k in range(11):
            m.beam("t_iron", (outer + 0.02, half - 0.55, zf - 2.2 + k * 0.3), (outer + 0.02, half - 0.15, zf - 2.2 + k * 0.3), 0.025)


def city_building(name, tiers, facade, crown=None, boards=False, mid=False):
    """tiers: [(bays_x, bays_y, floors)] stacked from the ground; bays are even so windows meet the corners whole."""
    m = Mesh(name)
    z = BAY                                                             # ground floor is the base course
    bx, by, _ = tiers[0]
    w, d = bx * BAY, by * BAY
    _shopfronts(m, w, d, bx, by, sum(map(ord, name)), doors=not boards)
    for bx, by, fl in tiers:
        w, d, h = bx * BAY, by * BAY, fl * BAY
        m.box(facade, (0, 0, z + h / 2), (w, d, h))
        m.box("c_concrete", (0, 0, z + 0.06), (w + 0.18, d + 0.18, 0.12))   # string course over the base (B521)
        z += h
        m.box("c_concrete", (0, 0, z - 0.25), (w + 0.5, d + 0.5, 0.22))     # a cornice that throws a shadow line
        _city_parapet(m, w, d, z, boards)
        if not boards:
            _city_trim(m, facade, w, d, z - h, fl, z - h < BAY + 0.1, mid)
            _window_units(m, facade, w, d, z - h, fl, z - h < BAY + 0.1, sum(map(ord, name)), facade in ("c_fac_brick", "c_fac_tile"), mid,
                          ("-y", "y") if name == "CityLow3" else ("-y", "y", "-x", "x"))         # CityLow3 stands wall to wall with its neighbors
        elif facade == "c_fac_brick":                                    # far off, the corner stones read as one strip
            for sx in (-1, 1):
                for sy in (-1, 1):
                    m.box("c_concrete", (sx * (w / 2 + 0.03 - 0.24), sy * (d / 2 + 0.03 - 0.24), z - h / 2 - 0.3), (0.48, 0.48, h - 0.8))
    w, d = tiers[-1][0] * BAY, tiers[-1][1] * BAY
    _city_rooftop(m, w, d, z + 0.2, sum(map(ord, name)), crown, boards or mid)
    # Street level (B521): a canvas awning over each shopfront on the front (-y) and an iron fire escape up the
    # side of the brick and tile buildings, landing at each floor.
    bx0, by0, fl0 = tiers[0]
    w0, d0 = bx0 * BAY, by0 * BAY
    for k in range(bx0 // 2):
        cx = -w0 / 2 + BAY + k * 2 * BAY
        if not boards:
            _city_awning(m, cx, -d0 / 2 - 0.25, BAY * 1.55)
            continue
        m.box(("t_green", "t_red", "t_canvas")[k % 3], (cx, -d0 / 2 - 0.85, 3.25), (BAY * 1.55, 1.6, 0.06), rot=(math.radians(18), 0, 0))    # for the far copy
        m.box("t_iron", (cx, -d0 / 2 - 1.6, 3.0), (BAY * 1.55, 0.04, 0.3))
    if facade in ("c_fac_brick", "c_fac_tile") and fl0 >= 4 and name != "CityLow3":     # CityLow3 fills 13 m store slots
        for f in range(1, fl0):
            _fire_escape(m, w0 / 2, f, boards, mid)
    if crown == "spire":
        m.cyl("c_concrete", (0, 0, z + 0.15), 2.2, 6.25, sides=8, r1=1.0)
        m.cyl("t_iron", (0, 0, z + 6.4), 0.25, 14.0, sides=6, r1=0.05)
    ob = m.finish()
    shop_sign_uvs(ob, sum(map(ord, name)), tiers[0][0] * BAY, tiers[0][1] * BAY)
    if crown == "tank":                                                  # the tank's boards stand on end
        k = [x.name for x in ob.data.materials].index("t_wood_old")
        uv = ob.data.uv_layers.active.data
        for p in ob.data.polygons:
            if p.material_index == k:
                for i in p.loop_indices:
                    uv[i].uv = uv[i].uv.yx
    if not boards:
        awning_finish(ob, -d0 / 2 - 0.25, w0, sum(map(ord, name)))
    return ob


CITY_MODELS = [("CityLow1", [(6, 4, 4)], "c_fac_brick", "tank"), ("CityLow2", [(8, 4, 3)], "c_fac_concrete", None),
               ("CityLow3", [(4, 4, 5)], "c_fac_tile", None),
               ("CityMid1", [(6, 6, 9)], "c_fac_tile", None), ("CityMid2", [(8, 6, 8), (6, 4, 5)], "c_fac_brick", "tank"),
               ("CityMid3", [(6, 4, 12)], "c_fac_concrete", None),
               ("CityTower1", [(8, 8, 16), (6, 6, 10)], "c_fac_glass", None),
               ("CityTower2", [(6, 6, 20), (4, 4, 12)], "c_fac_glass", "spire"),
               ("CityTower3", [(8, 6, 22)], "c_fac_concrete", None)]


def _sidewalk_edge(m, sides=("-y", "x", "y", "-x")):
    """The outer 1.5 m of a block's sidewalk (B2172): a granite curb with a worn top edge, the band of brick pavers behind it,
    corners rounded to 1.5 m, and a curb ramp for each crosswalk, 1 m wide with sloped sides, from the street up to the
    paving. Corners were square and every curb was a 15 cm step. Flat strips between the lines d meters in from the curb's face;
    where a neighbor side has no street, the sidewalk runs straight on to the cell's edge. CityLifeBuild.CurbRamps lays the
    raised-dot pads on the ramps and stays in step with RAMP."""
    R, TOP, ROAD = 1.5, 0.2, 0.05
    lines = ((0.0, 0.17), (0.03, TOP), (0.31, TOP), (1.5, TOP))                # d, height
    mats = ("c_concrete", "c_concrete", "t_cobble")
    RAMP = (27.0, 27.2, 28.2, 28.4)                                            # along the side: flare, ramp, ramp, flare
    order = ("-y", "x", "y", "-x")                                             # going round against the clock
    out = {"-y": Vector((0, -1, 0)), "x": Vector((1, 0, 0)), "y": Vector((0, 1, 0)), "-x": Vector((-1, 0, 0))}

    def face(mat, pts, want):
        keep = [p for i, p in enumerate(pts) if (p - pts[i - 1]).length > 1e-5]
        if len(keep) < 3:
            return
        if (keep[1] - keep[0]).cross(keep[2] - keep[0]).dot(want) < 0:
            keep.reverse()
        return m.poly(mat, keep)

    def ramp(pts, mid):
        """A ramp and its sides are one pour of concrete (B2267): the clear middle of the curb's picture, so none of its joints
        and none of the sidewalk's squares run across it in short strokes. mid: the ramp's middle along the side."""
        f = face("c_concrete", pts, up)
        if f:
            m.own_uv[f] = {v: (((v.co.dot(t) - mid) / 2 + 0.72) / 2, ((29.25 - v.co.dot(n)) / 2 + 0.72) / 2) for v in f.verts}

    up = Vector((0, 0, 1))
    for i, s in enumerate(order):
        if s not in sides:
            continue
        n, t = out[s], out[order[(i + 1) % 4]]                                 # out of the block, and along the side
        before, after = order[i - 1] in sides, order[(i + 1) % 4] in sides
        at = lambda a, d, z: t * a + n * (30.0 - d) + up * z
        cuts = ([-28.5] + [-a for a in reversed(RAMP)] if before else [-37.0]) + (list(RAMP) + [28.5] if after else [37.0])
        for a, b in zip(cuts, cuts[1:]):
            mid = abs(a + b) / 2
            end = after if a + b > 0 else before
            spot = math.copysign((RAMP[1] + RAMP[2]) / 2, a + b)
            if end and RAMP[1] < mid < RAMP[2]:                                # the ramp itself
                ramp([at(a, 0, ROAD + 0.005), at(b, 0, ROAD + 0.005), at(b, 1.5, TOP), at(a, 1.5, TOP)], spot)
                continue
            if end and (RAMP[0] < mid < RAMP[1] or RAMP[2] < mid < RAMP[3]):   # its sloped sides
                lo, hi = (b, a) if (mid < RAMP[1]) == (a + b > 0) else (a, b)
                ramp([at(lo, 0, ROAD + 0.005), at(hi, 0, 0.17), at(hi, 0.03, TOP)], spot)
                ramp([at(lo, 0, ROAD + 0.005), at(hi, 0.03, TOP), at(lo, 1.5, TOP)], spot)
                ramp([at(hi, 0.03, TOP), at(hi, 1.5, TOP), at(lo, 1.5, TOP)], spot)
                face("c_concrete", [at(lo, 0, ROAD), at(hi, 0, ROAD), at(hi, 0, 0.17)], n)
                continue
            face("c_concrete", [at(a, 0, 0), at(b, 0, 0), at(b, 0, 0.17), at(a, 0, 0.17)], n)
            for (d0, z0), (d1, z1), mat in zip(lines, lines[1:], mats):
                face(mat, [at(a, d0, z0), at(b, d0, z0), at(b, d1, z1), at(a, d1, z1)], up)
        if after:                                                              # round the corner to the next side
            c, steps = (n + t) * 28.5, 6
            arc = lambda k, d, z: c + (n * math.cos(k * math.pi / 2 / steps) + t * math.sin(k * math.pi / 2 / steps)) * (R - d) + up * z
            for k in range(steps):
                face("c_concrete", [arc(k, 0, 0), arc(k + 1, 0, 0), arc(k + 1, 0, 0.17), arc(k, 0, 0.17)], n + t)
                for (d0, z0), (d1, z1), mat in zip(lines, lines[1:], mats):
                    face(mat, [arc(k, d0, z0), arc(k + 1, d0, z0), arc(k + 1, d1, z1), arc(k, d1, z1)], up)


def city_block(pool=None, far=False):
    """One street cell, 74 m square: asphalt with a raised 60 m paved block in the middle and lane lines. pool (x0, x1, y0, y1)
    is left open through all of it: the block under the City Pool, whose basins go down there (B1809)."""
    m = Mesh("CityBlock" if pool is None else "CityBlockPool")
    if far:                                                            # from past 130 m: a plain square block, no curb
        m.box("c_asphalt", (0, 0, -0.2), (74.0, 74.0, 0.5))
        m.box("c_court", (0, 0, 0.0), (48.8, 48.8, 0.4))               # the brick inside shows from afar too, so the swap is not seen
        for sg in (-1, 1):
            m.box("c_pave", (0, sg * 27.2, 0.0), (60.0, 5.6, 0.4))
            m.box("c_pave", (sg * 27.2, 0, 0.0), (5.6, 48.8, 0.4))
        return m.finish()
    if pool is None:
        m.box("c_asphalt", (0, 0, -0.2), (74.0, 74.0, 0.5))
        m.box("c_court", (0, 0, 0.0), (48.4, 48.4, 0.4))
    else:
        for mat, half, z0, z1 in (("c_asphalt", 37.0, -0.45, 0.05), ("c_court", 24.2, -0.2, 0.2)):
            x0, x1, y0, y1 = pool
            for a, b, c, d in ((-half, half, -half, y0), (-half, half, y1, half), (-half, x0, y0, y1), (x1, half, y0, y1)):
                m.box(mat, ((a + b) / 2, (c + d) / 2, (z0 + z1) / 2), (b - a, d - c, z1 - z0))
    # B1984 (build 3729: "wide bare slabs"): a granite curb round the block and a 1.2 m band of brick pavers along it, where
    # the lamps and trees stand, so the sidewalk reads as a city sidewalk.
    _sidewalk_edge(m)
    # The sidewalk is 5.5 m wide, with a stone edge; behind it the block is paved in brick up to the buildings (B2173).
    # It was one gray field of slabs 15 m deep, which read as an empty parade ground.
    for mat, a, b in (("c_pave", 28.5, 24.5), ("c_concrete", 24.5, 24.2)):
        for sg in (-1, 1):
            m.box(mat, (0, sg * (a + b) / 2, 0.0), (2 * a, a - b, 0.4))
            m.box(mat, (sg * (a + b) / 2, 0, 0.0), (a - b, 2 * b, 0.4))
    # The center line of each two-way street: a solid double yellow line, as on American streets (it was white dashes).
    # Each cell paints its own strip 5 cm in from its edge and the next cell paints the other, so they lie 10 cm apart.
    # They stop before the crossings, where the dashes did.
    for sgn in (-1, 1):
        m.box("t_paint_yellow", (0, sgn * CENTER_LINE, 0.055), (2 * LINE_END, 0.1, 0.01))
        m.box("t_paint_yellow", (sgn * CENTER_LINE, 0, 0.055), (0.1, 2 * LINE_END, 0.01))
    return m.finish(recalc=False)


def city_edge(name, open_sides=(), canal=False, canal_ends=(), far=False):
    """The street half, curb and sidewalk round a street cell that has no paved block: the parks' lawns and the canal's quays
    (B1867, user: "Grass in the road"; the cell's lawn ran out to the middle of every street round it). Sides are "-x", "x", "-y",
    "y". open_sides have no street: Central Park's cells join there. canal: the quays bring their own paving, and the canal
    goes on under the cross streets' own bridges, except at canal_ends, where it stops short of the street."""
    m = Mesh(name)
    has = {s: s not in open_sides for s in ("-x", "x", "-y", "y")}

    def ring(mat, out, inn, z0, z1):
        """Strips between the squares of half size inn and out, on the sides that have a street."""
        x0, x1 = -out if has["-x"] else -37.0, out if has["x"] else 37.0
        y0, y1 = -inn if has["-y"] else -37.0, inn if has["y"] else 37.0
        for s, sg in (("-y", -1), ("y", 1)):
            if has[s]:
                m.box(mat, ((x0 + x1) / 2, sg * (out + inn) / 2, (z0 + z1) / 2), (x1 - x0, out - inn, z1 - z0))
        for s, sg in (("-x", -1), ("x", 1)):
            if not has[s]:
                continue
            spans = [(y0, y1)] if not canal or s in canal_ends else [(y0, -13.8), (13.8, y1)]       # the bridges' ends
            for a, b in spans:
                m.box(mat, (sg * (out + inn) / 2, (a + b) / 2, (z0 + z1) / 2), (out - inn, b - a, z1 - z0))

    ring("c_asphalt", 37.0, 30.0, -0.45, 0.05)
    if not canal:
        ring("c_pave", 30.0 if far else 28.5, 27.0, -0.2, 0.2)
        if not far:
            _sidewalk_edge(m, [s for s in has if has[s]])                # curb, pavers, round corners and ramps, as city_block
        ring("c_concrete", 27.0, 26.6, -0.2, 0.1)                       # a low edge down to the lawn
    for sgn, a, b in ((-1, "-x", "-y"), (1, "x", "y")):                # the same solid yellow center lines as city_block
        if has[b]:
            m.box("t_paint_yellow", (0, sgn * CENTER_LINE, 0.055), (2 * LINE_END, 0.1, 0.01))
        if has[a] and (not canal or a in canal_ends):
            m.box("t_paint_yellow", (sgn * CENTER_LINE, 0, 0.055), (0.1, 2 * LINE_END, 0.01))
        elif has[a]:                                                    # the canal crosses the middle: a line on each side of it
            for e in (-1, 1):
                m.box("t_paint_yellow", (sgn * CENTER_LINE, e * (LINE_END + 20.7) / 2, 0.055), (0.1, LINE_END - 20.7, 0.01))
    return m.finish(recalc=False)


def city_road_rim(name, corner=False):
    """The outer half of a street on the city's edge (B1957, user: "Road lane ends in dirt"): each cell brings only its own
    half of the streets round it, so past the last block a lane ran out into bare ground. CityRoadSide is the 7 m lane along
    one side of an empty cell (Blender -y, Unity +z), between the crossings; CityRoadCorner is its quarter of a crossing
    (Blender -x, -y), plain asphalt. The lane's outer edge is a flush concrete band, not a raised curb: country roads drive in across it."""
    m = Mesh(name)
    if corner:
        m.box("c_asphalt", (-33.5, -33.5, -0.2), (7.0, 7.0, 0.5))
    else:
        m.box("c_asphalt", (0, -33.5, -0.2), (60.0, 7.0, 0.5))
        m.box("c_concrete", (0, -29.8, -0.2), (60.0, 0.4, 0.5))
        m.box("t_paint_yellow", (0, -CENTER_LINE, 0.055), (2 * LINE_END, 0.1, 0.01))     # its half of the double yellow center line, as city_block lays it
    return m.finish()


# Unity local x is Blender -x and z is -y, so a corner's streets are at +x and +z there; make_world.py turns it for each corner.
CITY_EDGES = {"CityRoadSide": lambda: city_road_rim("CityRoadSide"), "CityRoadCorner": lambda: city_road_rim("CityRoadCorner", corner=True),
              "CityLawnBlock": lambda far=False: city_edge("CityLawnBlock", far=far),
              "CityLawnCorner": lambda far=False: city_edge("CityLawnCorner", open_sides=("x", "y"), far=far),
              "CityCanalBlock": lambda: city_edge("CityCanalBlock", canal=True),
              "CityCanalEnd": lambda: city_edge("CityCanalEnd", canal=True, canal_ends=("x",))}      # the full street is at Unity -x




# ------------------------------------------------------------------ city landmarks (B674: "city needs substantially more landmarks")
# Each sits on one 60 m paved block (or a 2 x 2 group, 134 m) with its front to -y (Unity +Z); origin at the paving top.
def _prism(m, mat, c, w, d, h, along="x"):
    """A gable roof: a triangular prism w x d at its base, ridge h above, the ridge running along x (or y)."""
    bm = m.bm
    x, y, z = c
    if along == "x":
        p = [(-w / 2, -d / 2, 0), (w / 2, -d / 2, 0), (w / 2, d / 2, 0), (-w / 2, d / 2, 0), (-w / 2, 0, h), (w / 2, 0, h)]
        fs = [(0, 1, 5, 4), (2, 3, 4, 5), (1, 2, 5), (3, 0, 4), (3, 2, 1, 0)]
    else:
        p = [(-w / 2, -d / 2, 0), (w / 2, -d / 2, 0), (w / 2, d / 2, 0), (-w / 2, d / 2, 0), (0, -d / 2, h), (0, d / 2, h)]
        fs = [(1, 2, 5, 4), (3, 0, 4, 5), (0, 1, 4), (2, 3, 5), (3, 2, 1, 0)]
    vs = [bm.verts.new((x + a, y + b, z + cc)) for a, b, cc in p]
    m._tag([bm.faces.new([vs[i] for i in f]) for f in fs], mat)


def _columns(m, mat, x0, x1, y, z0, h, n, r=0.55):
    """A row of n round columns with square bases and capitals."""
    for k in range(n):
        x = x0 + (x1 - x0) * k / max(1, n - 1)
        m.box(mat, (x, y, z0 + 0.25), (r * 2.6, r * 2.6, 0.5))
        m.cyl(mat, (x, y, z0 + 0.5), r, h - 1.0, sides=14, r1=r * 0.88)
        m.box(mat, (x, y, z0 + h - 0.25), (r * 2.6, r * 2.6, 0.5))


def _steps(m, mat, cx, y_front, w, n, rise=0.18, run=0.45, z0=0.0):
    """Front steps climbing from y_front toward +y."""
    for k in range(n):                                             # each step a slab reaching back under the next
        depth = run * (n - k)
        m.box(mat, (cx, y_front + run * k + depth / 2, z0 + rise * (k + 0.5)), (w, depth, rise))


def _flag(m, x, y, h=12.0):
    m.cyl("t_iron", (x, y, 0), 0.09, h, sides=8)
    m.box("t_red", (x + 0.9, y, h - 0.8), (1.6, 0.03, 1.0))


def _block_base(m, w=60.0, d=60.0, mat="c_pave"):
    m.box(mat, (0, 0, -0.1), (w, d, 0.2))


def lm_station():
    m = Mesh("LmStation")
    m.box("t_brick", (0, 0, 6.0), (44, 18, 12))
    m.cyl("t_roof_slate", (0, 0, 12), 9.2, 44.4, sides=24, cap=True, rot=Matrix.Rotation(math.radians(90), 4, 'Y'))
    m.box("c_concrete", (0, 0, 12.0), (44.6, 18.6, 0.5))
    for k in range(5):                                            # tall arched windows on the front
        x = -16 + 8 * k
        m.box("t_glass", (x, -9.05, 5.5), (3.2, 0.08, 7.0))
        m.cyl("t_glass", (x, -9.05, 9.0), 1.6, 0.08, sides=16, rot=Matrix.Rotation(math.radians(90), 4, 'X'))
        m.box("c_concrete", (x, -9.2, 1.4), (3.8, 0.3, 0.3))
    m.box("t_brick", (0, -9.6, 9.0), (10, 2, 18))                 # clock bay
    m.cyl("t_white", (0, -10.65, 14.5), 1.8, 0.1, sides=32, rot=Matrix.Rotation(math.radians(90), 4, 'X'))
    m.box("g_black", (0, -10.72, 15.2), (0.12, 0.04, 1.4))
    m.box("g_black", (0.5, -10.72, 14.5), (1.0, 0.04, 0.12))
    m.box("t_iron", (0, -10.9, 3.6), (14, 3.2, 0.3))               # entrance canopy
    for k in range(2):                                            # platforms, canopies and rails behind
        y = 15 + k * 12
        m.box("c_concrete", (0, y, 0.5), (56, 5, 1.0))
        for x in range(-26, 27, 6):
            m.cyl("t_iron", (x, y, 1.0), 0.15, 4.0, sides=8)
        m.box("t_corr", (0, y, 5.1), (56, 6.5, 0.2), rot=(math.radians(4), 0, 0))
        for ry in (y + 4.0, y + 5.5):
            m.box("t_iron", (0, ry, 0.08), (58, 0.12, 0.16))
        for x in range(-28, 29, 2):
            m.box("t_wood_old", (x, y + 4.75, 0.03), (0.3, 2.6, 0.08))
    return m.finish()


def lm_museum():
    m = Mesh("LmMuseum")
    m.box("c_concrete", (0, 2, 0.9), (48, 34, 1.8))
    m.box("t_stone", (0, 4, 1.8 + 7.5), (42, 26, 15))
    m.box("t_stone", (0, 4, 1.8 + 15.4), (43, 27, 0.8))
    _columns(m, "t_stone", -16, 16, -11, 1.8, 12.5, 8, 0.7)
    m.box("t_stone", (0, -11, 1.8 + 12.9), (36, 4, 0.8))
    _prism(m, "t_stone", (0, -11, 1.8 + 13.3), 36, 4.2, 4.5)
    m.box("c_roof", (0, 4, 1.8 + 15.9), (41, 25, 0.3))
    _prism(m, "t_roof_slate", (0, 6, 1.8 + 16.0), 40, 22, 3.5)
    for k in range(10):
        m.box("t_stone", (0, -14.2 - 0.45 * k, 1.8 - 0.18 * (k + 1)), (30, 0.9 + 0.45 * k * 0, 0.18))
    m.box("t_wood", (0, -9.05, 1.8 + 3.0), (4, 0.1, 6))
    for x in (-24, 24):
        m.box("t_stone", (x, -17, 1.2), (3, 3, 2.4))
    return m.finish()


def lm_library():
    m = Mesh("LmLibrary")
    m.box("t_brick", (0, 3, 6.0), (40, 24, 12))
    m.box("t_stone", (0, 3, 12.2), (41, 25, 0.6))
    m.box("t_stone", (0, 3, 0.6), (41, 25, 1.2))
    _columns(m, "t_stone", -9, 9, -10.5, 1.2, 9.5, 6, 0.55)
    m.box("t_stone", (0, -10.5, 11.0), (22, 3, 1.4))
    _prism(m, "t_stone", (0, -10.5, 11.7), 22, 3.2, 3.0)
    for x in (-15, -12, 12, 15):
        m.box("t_glass", (x, -9.05, 6.5), (1.8, 0.08, 6.0))
    m.box("t_wood", (0, -9.05, 3.5), (3, 0.1, 4.6))
    m.box("c_roof", (0, 3, 12.6), (39, 23, 0.4))
    m.cyl("t_roof_green", (0, 3, 12.8), 6.5, 5.0, sides=24, r1=1.0)
    for k in range(6):
        m.box("t_stone", (0, -12.2 - 0.45 * k, 1.2 - 0.2 * (k + 1)), (16, 0.9, 0.2))
    return m.finish()


def lm_stadium():
    m = Mesh("LmStadium")
    _block_base(m, 134, 134, "c_concrete")
    m.cyl("t_green", (0, 0, 0.0), 34.0, 0.12, sides=48)
    for k in range(5):                                             # the white lines of the pitch
        m.box("t_white", (0, -24 + 12 * k, 0.13), (40, 0.25, 0.02))
    m.box("t_white", (0, 0, 0.13), (0.25, 50, 0.02))
    _ring(m, "c_concrete", (0, 0, 0), 37.0, 62.0, 0.0, 3.0, segs=48)
    _ring(m, "t_red", (0, 0, 0), 38.0, 56.0, 3.0, 18.0, segs=48, r_in1=56.0, r_out1=58.0)      # the stands rise outward
    _ring(m, "c_fac_concrete", (0, 0, 0), 58.0, 62.0, 3.0, 20.0, segs=48)
    _ring(m, "c_roof", (0, 0, 0), 46.0, 63.0, 22.0, 22.8, segs=48)
    for a in range(0, 360, 30):
        x, y = 62.5 * math.cos(math.radians(a)), 62.5 * math.sin(math.radians(a))
        m.beam("t_iron", (x, y, 3.0), (x * 0.76, y * 0.76, 22.3), 0.5)
    for sx in (-1, 1):
        for sy in (-1, 1):
            x, y = sx * 50, sy * 50
            m.cyl("t_iron", (x, y, 0), 0.6, 34, sides=10, r1=0.35)
            m.box("t_iron", (x * 0.98, y * 0.98, 34.5), (5, 1.2, 3), rot=(0, 0, math.atan2(y, x) + math.pi / 2))
            m.box("lamp_glass", (x * 0.96, y * 0.96, 34.5), (4.4, 0.2, 2.4), rot=(0, 0, math.atan2(y, x) + math.pi / 2))
    for a in (90 + 0, 270):
        m.box("c_concrete", (0, 62 * math.sin(math.radians(a)), 2.0), (10, 6, 4))
    return m.finish()


def lm_cathedral():
    m = Mesh("LmCathedral")
    m.box("t_stone", (0, 6, 9), (20, 44, 18))
    _prism(m, "t_roof_slate", (0, 6, 18), 21, 45, 9, along="y")
    m.box("t_stone", (0, 16, 8), (40, 12, 16))
    _prism(m, "t_roof_slate", (0, 16, 16), 41, 12.6, 7)
    for sx in (-1, 1):
        x = sx * 8
        m.box("t_stone", (x, -17, 15), (8, 8, 30))
        m.box("t_stone", (x, -17, 30.3), (9, 9, 0.6))
        m.cyl("t_roof_slate", (x, -17, 30.6), 5.4, 16.0, sides=8, r1=0.1)
        m.cyl("t_iron", (x, -17, 46.4), 0.08, 2.5, sides=6)
        for z in (12, 22):
            m.box("t_glass", (x, -21.05, z), (1.6, 0.08, 4.5))
    m.cyl("t_glass", (0, -15.95, 16.0), 3.2, 0.12, sides=24, rot=Matrix.Rotation(math.radians(90), 4, 'X'))
    m.box("t_stone", (0, -16.5, 5.5), (8.0, 1.2, 11))
    m.box("t_wood", (0, -17.15, 3.0), (3.2, 0.1, 6.0))
    for k in range(5):                                             # lancet windows down the nave, buttresses between
        y = -6 + 7 * k
        for sx in (-1, 1):
            m.box("t_glass", (sx * 10.05, y, 10), (0.08, 2.0, 8.0))
            m.box("t_stone", (sx * 11.2, y + 3.5, 6), (2.4, 1.2, 12), rot=(0, sx * math.radians(-6), 0))
    return m.finish()


def lm_conservatory():
    m = Mesh("LmConservatory")
    m.box("t_stone", (0, 0, 0.5), (24, 24, 1.0))
    _shell_dome(m, "t_pane", (0, 0, 1.0), 11.0, 13.0, 0.08, segs=24, rings=8)
    for k in range(12):                                            # iron ribs
        a = 2 * math.pi * k / 12
        pts = [(11.05 * math.cos(t) * math.cos(a), 11.05 * math.cos(t) * math.sin(a), 1.0 + 13.05 * math.sin(t)) for t in [i * math.pi / 16 for i in range(9)]]
        for p0, p1 in zip(pts, pts[1:]):
            m.beam("t_iron", p0, p1, 0.18)
    for sx in (-1, 1):                                             # glass wings with gable glass roofs
        x = sx * 21
        m.box("t_stone", (x, 0, 0.4), (18, 12, 0.8))
        m.box("t_pane", (x, 0, 3.8), (18, 12, 6.0))
        _prism(m, "t_pane", (x, 0, 6.8), 18, 12, 3.5)
        for k in range(7):
            m.box("t_iron", (x - 9 + 3 * k, -6.05, 3.8), (0.15, 0.15, 6.0))
            m.box("t_iron", (x - 9 + 3 * k, 6.05, 3.8), (0.15, 0.15, 6.0))
        m.box("t_iron", (x, 0, 6.85), (18.2, 12.2, 0.15))
    m.cyl("t_iron", (0, 0, 14.0), 0.5, 2.0, sides=8, r1=0.1)
    return m.finish()


def lm_mall():
    m = Mesh("LmMall")
    m.box("c_fac_concrete", (0, 4, 6), (56, 44, 12))
    m.box("c_concrete", (0, 4, 12.2), (56.6, 44.6, 0.5))
    m.box("t_glass", (0, -18.2, 7), (18, 1.2, 14))                  # glass atrium over the doors
    _prism(m, "t_pane", (0, -14, 14), 18, 10, 3)
    m.box("t_pane", (0, -14, 9.5), (18, 9, 9))
    m.box("t_iron", (0, -19.4, 4.2), (24, 3, 0.3))
    for x in (-20, 20):
        m.box("t_green", (x, -18.1, 10.4), (12, 0.2, 2.0))
    for k in range(4):
        m.box("t_pane", (-18 + 12 * k, 12, 12.9), (6, 18, 1.2))
    return m.finish()


def lm_police():
    m = Mesh("LmPolice")
    m.box("c_fac_concrete", (0, 3, 6), (36, 22, 12))
    m.box("t_blue", (0, -8.1, 9.2), (36.2, 0.3, 1.2))
    m.box("c_concrete", (0, 3, 12.2), (36.5, 22.5, 0.5))
    m.box("t_glass", (0, -8.05, 2.2), (8, 0.1, 3.6))
    m.box("c_concrete", (0, -10, 4.4), (12, 4.5, 0.4))
    for x in (-5.5, 5.5):
        m.cyl("c_concrete", (x, -11.8, 0), 0.3, 4.4, sides=10)
        m.box("t_blue", (x, -11.8, 4.9), (0.5, 0.5, 0.6))
    _steps(m, "c_concrete", 0, -13, 12, 3)
    _flag(m, -15, -12)
    return m.finish()


def lm_fire():
    m = Mesh("LmFire")
    m.box("t_brick", (0, 3, 5), (30, 20, 10))
    m.box("t_stone", (0, 3, 10.2), (30.6, 20.6, 0.5))
    for k in range(3):
        x = -9 + 9 * k
        m.box("t_red", (x, -7.05, 2.7), (6.5, 0.12, 5.2))
        for z in (1.0, 2.2, 3.4, 4.6):
            m.box("t_white", (x, -7.15, z), (6.5, 0.04, 0.06))
        m.box("t_stone", (x, -7.2, 5.6), (7.4, 0.3, 0.6))
    m.box("t_brick", (12, 10, 9), (5, 5, 18))
    m.box("t_stone", (12, 10, 18.2), (5.6, 5.6, 0.5))
    m.box("t_red", (0, -7.15, 8.0), (14, 0.1, 1.2))
    m.box("c_asphalt", (0, -15, -0.05), (30, 16, 0.12))
    return m.finish()


def lm_hospital():
    m = Mesh("LmHospital")
    m.box("t_plaster", (-8, 6, 15), (28, 22, 30))
    m.box("c_concrete", (-8, 6, 30.2), (28.6, 22.6, 0.5))
    m.box("t_plaster", (12, 0, 6), (24, 30, 12))
    m.box("c_concrete", (12, 0, 12.2), (24.5, 30.5, 0.5))
    for sx, sy, sz in ((0.0, 4.0, 1.2), (4.0, 0.0, 1.2)):
        m.box("t_red", (-8, -5.1, 26), (sx + 1.2, 0.2, sy + 1.2))
    for k in range(14):
        m.box("t_glass", (-20 + 1.8 * k, -5.05, 15), (1.1, 0.08, 26))
    m.box("t_white", (12, -16.5, 4.4), (16, 5, 0.5))
    for x in (5, 19):
        m.cyl("t_white", (x, -18.5, 0), 0.25, 4.4, sides=8)
    m.box("t_red", (12, -19.05, 4.4), (8, 0.1, 0.8))
    m.box("t_glass", (12, -15.05, 2.0), (6, 0.1, 3.4))
    m.cyl("c_concrete", (-8, 6, 30.4), 6.0, 0.3, sides=24)
    m.box("t_white", (-8, 6, 30.75), (6, 0.5, 0.05))
    return m.finish()


def lm_university():
    m = Mesh("LmUniversity")
    _block_base(m, 134, 134, "t_cobble")
    for (cx, cy, w, d, rot) in ((0, 44, 76, 18, "x"), (0, -48, 50, 14, "x"), (-46, 0, 18, 64, "y"), (46, 0, 18, 64, "y")):
        m.box("t_brick", (cx, cy, 7), (w, d, 14))
        m.box("t_stone", (cx, cy, 14.2), (w + 0.6, d + 0.6, 0.5))
        _prism(m, "t_roof_slate", (cx, cy, 14.4), w + 0.8, d + 0.8, 6, along=rot)
    m.box("t_brick", (0, 44, 14), (10, 10, 28))                      # bell tower over the north hall
    m.box("t_stone", (0, 44, 28.3), (11, 11, 0.6))
    for sx in (-1, 1):
        for sy in (-1, 1):
            m.box("t_stone", (sx * 4.2, 44 + sy * 4.2, 31), (1.4, 1.4, 5))
    m.box("t_stone", (0, 44, 33.7), (11, 11, 0.6))
    m.cyl("t_roof_slate", (0, 44, 34.0), 7.6, 9, sides=4, r1=0.1, rot=Matrix.Rotation(math.radians(45), 4, 'Z'))
    m.cyl("t_white", (0, 38.9, 24), 2.0, 0.1, sides=32, rot=Matrix.Rotation(math.radians(90), 4, 'X'))
    _columns(m, "t_stone", -8, 8, 33.5, 0, 9, 5, 0.5)
    m.box("t_stone", (0, 33.5, 9.3), (19, 2.4, 0.8))
    m.box("t_green", (0, -2, 0.02), (70, 72, 0.04))                 # the lawn of the quad, with cross paths
    m.box("t_cobble", (0, -2, 0.05), (4, 72, 0.04))
    m.box("t_cobble", (0, -2, 0.05), (70, 4, 0.04))
    return m.finish()


def lm_theater():
    m = Mesh("LmTheater")
    m.box("t_plaster_ochre", (0, 6, 9), (34, 40, 18))
    m.box("t_trim", (0, 6, 18.2), (34.6, 40.6, 0.6))
    m.box("t_plaster_ochre", (0, -14.5, 10), (34, 1.4, 20))
    _columns(m, "t_white", -12, 12, -15.8, 6.5, 11, 6, 0.45)
    m.box("t_white", (0, -15.8, 17.8), (28, 1.6, 0.8))
    m.box("g_black", (0, -18.2, 5.6), (24, 4.6, 1.4))               # marquee with its bulbs
    m.box("t_sign", (0, -20.55, 5.6), (22, 0.08, 1.0))
    for k in range(23):
        m.box("lamp_bulb", (-11 + k, -20.56, 6.25), (0.18, 0.05, 0.18))
        m.box("lamp_bulb", (-11 + k, -20.56, 4.95), (0.18, 0.05, 0.18))
    m.box("t_red", (14, -16.0, 11), (1.2, 2.5, 12))                 # the upright sign
    for z in range(6, 17, 2):
        m.box("lamp_bulb", (14, -17.3, z), (0.9, 0.05, 0.25))
    for x in (-8, 0, 8):
        m.box("t_glass", (x, -15.25, 2.2), (4, 0.1, 3.6))
    return m.finish()


def lm_markethall():
    m = Mesh("LmMarketHall")
    for x in range(-24, 25, 6):
        for y in (-14, 14):
            m.cyl("t_iron", (x, y, 0), 0.22, 7.0, sides=8)
    m.box("t_iron", (0, -14, 7.1), (49, 0.3, 0.4))
    m.box("t_iron", (0, 14, 7.1), (49, 0.3, 0.4))
    _prism(m, "t_pane", (0, 0, 7.2), 50, 29, 6.5)
    for x in range(-24, 25, 6):
        m.beam("t_iron", (x, -14.5, 7.2), (x, 0, 13.7), 0.2)
        m.beam("t_iron", (x, 14.5, 7.2), (x, 0, 13.7), 0.2)
    m.box("t_iron", (0, 0, 13.75), (50, 0.4, 0.3))
    cols = ["t_red", "t_green", "t_canvas", "t_blue"]
    for i, x in enumerate(range(-20, 21, 8)):
        for j, y in enumerate((-7, 7)):
            m.box("t_wood", (x, y, 0.5), (5, 2.2, 1.0))
            m.box(cols[(i + j) % 4], (x, y, 2.6), (5.4, 2.8, 0.1), rot=(math.radians(10 if y < 0 else -10), 0, 0))
            for k in range(4):
                m.box(("g_orange", "g_leaf", "g_gold", "g_clay")[(i + k) % 4], (x - 1.8 + 1.2 * k, y, 1.15), (0.9, 1.6, 0.3))
            m.cyl("t_wood", (x - 2.4, y + 1.2, 0), 0.06, 2.6, sides=6)
            m.cyl("t_wood", (x + 2.4, y + 1.2, 0), 0.06, 2.6, sides=6)
    return m.finish()


def lm_obstower():
    m = Mesh("LmObsTower")
    m.cyl("c_concrete", (0, 0, 0), 9.0, 1.2, sides=24)
    m.cyl("c_concrete", (0, 0, 1.2), 4.2, 108, sides=20, r1=3.0)
    m.cyl("c_concrete", (0, 0, 108), 9.0, 2.0, sides=28, r1=11.0)
    m.cyl("t_glass", (0, 0, 110), 11.0, 5.0, sides=28)
    m.cyl("c_concrete", (0, 0, 115), 11.0, 1.2, sides=28, r1=8.0)
    m.cyl("t_iron", (0, 0, 116.2), 0.5, 24, sides=8, r1=0.08)
    m.box("t_glass", (0, -4.0, 2.8), (3, 1.0, 3.2))
    for a in range(0, 360, 60):
        x, y = 8.5 * math.cos(math.radians(a)), 8.5 * math.sin(math.radians(a))
        m.beam("c_concrete", (x, y, 1.2), (x * 0.4, y * 0.4, 20), 0.8)
    return m.finish()


def lm_equestrian():
    m = Mesh("LmEquestrian")
    _block_base(m, 134, 134, "c_pave")
    m.box("t_siding_red", (0, 30, 5.5), (70, 34, 11))                # indoor arena
    m.cyl("t_roof_green", (0, 30, 11), 17.2, 70.4, sides=20, rot=Matrix.Rotation(math.radians(90), 4, 'Y'))
    m.box("t_white", (0, 12.95, 3.5), (8, 0.1, 6.5))
    for x in range(-30, 31, 10):
        m.box("t_glass", (x, 12.95, 8.5), (5, 0.08, 1.2))
    m.box("t_siding_red", (-40, -20, 3.2), (12, 60, 6.4))            # stable row with Dutch doors
    _prism(m, "t_roof_green", (-40, -20, 6.4), 13, 61, 3.0, along="y")
    for k in range(10):
        y = -46 + 5.8 * k
        m.box("t_wood_old", (-33.95, y, 1.6), (0.12, 2.0, 3.0))
        m.box("t_white", (-33.9, y, 3.15), (0.14, 2.3, 0.14))
    m.box("g_tan", (18, -24, 0.05), (64, 44, 0.1))                    # outdoor ring footing (fenced in the world)
    return m.finish()


def lm_courthouse():
    m = Mesh("LmCourthouse")
    m.box("t_stone", (0, 3, 1.0), (46, 30, 2.0))
    m.box("t_stone", (0, 4, 2 + 7), (40, 24, 14))
    _columns(m, "t_stone", -12, 12, -10.5, 2, 12, 6, 0.6)
    m.box("t_stone", (0, -10.5, 14.4), (28, 3.2, 0.8))
    _prism(m, "t_stone", (0, -10.5, 14.8), 28, 3.4, 3.6)
    m.box("c_roof", (0, 4, 16.2), (40.5, 24.5, 0.4))
    m.cyl("t_stone", (0, 6, 16.4), 7.5, 5.0, sides=24)
    _dome(m, "t_roof_green", (0, 6, 21.4), 7.8, 7.5, segs=24, rings=8)
    m.cyl("t_stone", (0, 6, 28.8), 1.2, 2.5, sides=12)
    m.cyl("t_roof_green", (0, 6, 31.3), 1.4, 2.2, sides=12, r1=0.1)
    for k in range(8):
        m.box("t_stone", (0, -13 - 0.45 * k, 2.0 - 0.22 * (k + 1)), (22, 0.9, 0.22))
    return m.finish()


def lm_opera():
    m = Mesh("LmOpera")
    m.box("t_stone", (0, 0, 1.5), (54, 40, 3))
    for k, (x, y, r, h) in enumerate(((-14, 4, 11, 20), (2, 6, 12, 24), (17, 8, 9, 16))):
        _dome(m, "t_white", (x, y, 3.0), r, h, segs=24, rings=8)
        m.box("t_glass", (x, y - r * 0.55, 3 + h * 0.25), (r * 1.2, 0.1, h * 0.5))
    for k in range(10):
        m.box("t_stone", (0, -21 - 0.45 * k, 3.0 - 0.3 * (k + 1)), (40, 0.9, 0.3))
    return m.finish()


def lm_monument():
    m = Mesh("LmMonument")
    m.box("t_cobble", (0, 0, 0.05), (44, 44, 0.1))
    for k in range(3):
        m.box("t_stone", (0, 0, 0.4 * k + 0.2), (14 - 3 * k, 14 - 3 * k, 0.4))
    m.box("t_stone", (0, 0, 3.2), (5, 5, 5))
    m.cyl("t_stone", (0, 0, 5.7), 2.6, 36, sides=4, r1=1.4, rot=Matrix.Rotation(math.radians(45), 4, 'Z'))
    m.cyl("t_stone", (0, 0, 41.7), 1.0, 2.6, sides=4, r1=0.02, rot=Matrix.Rotation(math.radians(45), 4, 'Z'))
    m.box("t_sign", (0, -2.55, 3.4), (3.6, 0.06, 1.2))
    return m.finish()


def lm_gallery():
    m = Mesh("LmGallery")
    m.box("c_concrete", (0, 4, 4), (36, 26, 8))
    m.box("t_white", (-4, 0, 11), (28, 20, 6), rot=(0, 0, math.radians(8)))
    m.box("c_fac_glass", (6, 8, 16), (16, 14, 6), rot=(0, 0, math.radians(-6)))
    m.box("t_glass", (0, -9.05, 3.2), (24, 0.1, 5.6))
    m.box("t_red", (-14, -9.2, 6.8), (6, 0.2, 1.0))
    return m.finish()


def lm_convention():
    m = Mesh("LmConvention")
    m.box("c_fac_glass", (0, 0, 6), (56, 46, 12))
    for k in range(7):                                             # sawtooth roof lights
        y = -20 + 6.6 * k
        m.box("c_roof", (0, y, 12.6), (56, 3.4, 1.2))
        m.box("t_pane", (0, y + 1.9, 13.1), (56, 0.1, 2.2), rot=(math.radians(-25), 0, 0))
    m.box("t_iron", (0, -25, 6.5), (40, 5, 0.4))
    for x in range(-18, 19, 6):
        m.cyl("t_iron", (x, -27, 0), 0.2, 6.5, sides=8)
    return m.finish()


def lm_science():
    m = Mesh("LmScience")
    m.box("c_concrete", (0, 8, 5), (46, 20, 10))
    m.cyl("c_concrete", (0, -8, 0), 15.5, 4, sides=32)
    _dome(m, "t_white", (0, -8, 4), 15.5, 13, segs=32, rings=10)
    m.box("t_glass", (0, -2.1, 5), (14, 0.1, 9.6))
    m.cyl("t_iron", (16, 14, 10), 2.0, 4, sides=16)
    _dome(m, "t_white", (16, 14, 14), 2.6, 2.4, segs=16, rings=6)
    return m.finish()


def lm_busdepot():
    m = Mesh("LmBusDepot")
    m.box("c_asphalt", (0, 0, -0.05), (58, 58, 0.12))
    m.box("t_brick", (0, 20, 4), (30, 12, 8))
    m.box("c_concrete", (0, 20, 8.2), (30.5, 12.5, 0.5))
    m.box("t_glass", (0, 13.95, 2.4), (20, 0.1, 3.6))
    for k in range(4):
        y = -18 + 9 * k
        m.box("c_concrete", (0, y, 0.12), (40, 2.2, 0.24))
        for x in range(-18, 19, 6):
            m.cyl("t_iron", (x, y, 0.2), 0.12, 3.6, sides=8)
        m.box("t_corr", (0, y, 3.9), (42, 4.6, 0.15))
        for x in (-12, 0, 12):
            m.box("t_white", (x, y - 4.4, 0.02), (0.15, 6, 0.01))
    return m.finish()


def lm_watertower():
    m = Mesh("LmWaterTower")
    m.box("t_cobble", (0, 0, 0.05), (30, 30, 0.1))
    for sx in (-1, 1):
        for sy in (-1, 1):
            m.beam("t_iron", (sx * 5, sy * 5, 0), (sx * 3.4, sy * 3.4, 22), 0.45)
    for z in (6, 12, 18):
        for (a, b) in (((-1, -1), (1, -1)), ((1, -1), (1, 1)), ((1, 1), (-1, 1)), ((-1, 1), (-1, -1))):
            k = 5 - 1.6 * z / 22
            m.beam("t_iron", (a[0] * k, a[1] * k, z), (b[0] * k, b[1] * k, z), 0.2)
    m.cyl("t_wood_old", (0, 0, 22), 6.0, 7.5, sides=24)
    m.cyl("t_roof_slate", (0, 0, 29.5), 6.4, 3.2, sides=24, r1=0.2)
    m.cyl("t_iron", (0, 0, 22.5), 6.05, 0.3, sides=24)
    m.cyl("t_iron", (0, 0, 26.5), 6.05, 0.3, sides=24)
    return m.finish()


def lm_lanterngate():
    m = Mesh("LmLanternGate")
    for x in (-7, -2.6, 2.6, 7):
        m.box("t_stone", (x, 0, 0.4), (1.4, 1.4, 0.8))
        m.cyl("t_red", (x, 0, 0.8), 0.42, 8.0 if abs(x) < 3 else 6.0, sides=12)
    m.box("t_red", (0, 0, 7.6), (16.4, 0.8, 0.6))
    m.box("t_red", (0, 0, 9.0), (6.4, 0.8, 0.6))
    m.box("t_sign", (0, -0.45, 8.3), (3.6, 0.06, 0.9))
    for (cx, w, z) in ((0, 8.6, 9.4), (-5.2, 6.0, 7.9), (5.2, 6.0, 7.9)):
        m.box("t_roof_green", (cx, 0, z + 0.35), (w, 2.6, 0.3))
        _prism(m, "t_roof_green", (cx, 0, z + 0.5), w - 0.4, 2.4, 0.8)
    for x in (-5, 5):
        for y in (-0.9, 0.9):
            m.cyl("t_red", (x, y, 6.6), 0.35, 0.8, sides=12)
            m.cyl("lamp_bulb", (x, y, 6.75), 0.28, 0.5, sides=12)
    return m.finish()


def lm_canal():
    m = Mesh("LmCanal")
    m.box("t_stone", (0, -21, -0.1), (60, 18, 0.2))
    m.box("t_stone", (0, 21, -0.1), (60, 18, 0.2))
    for sy in (-1, 1):
        m.box("t_stone", (0, sy * 12.6, -1.6), (60, 1.2, 3.2))           # canal walls
        m.box("t_stone", (0, sy * 12.4, 0.15), (60, 1.6, 0.3))
        for x in range(-28, 29, 4):
            m.cyl("t_iron", (x, sy * 12.0, 0.3), 0.05, 1.0, sides=6)
        m.box("t_iron", (0, sy * 12.0, 1.3), (60, 0.06, 0.08))
    m.box("t_stone", (0, 0, -3.2), (60, 24, 0.3))
    m.box("t_water", (0, 0, -1.0), (60, 24, 0.05))
    for k in range(9):                                             # the arched stone bridge
        a0, a1 = math.pi * k / 9, math.pi * (k + 1) / 9
        y0, y1 = -12.6 * math.cos(a0), -12.6 * math.cos(a1)
        z0, z1 = 2.6 * math.sin(a0) - 0.2, 2.6 * math.sin(a1) - 0.2
        m.beam("t_stone", (0, y0, z0), (0, y1, z1), 8.0, 0.9)
        for sx in (-1, 1):
            m.beam("t_stone", (sx * 3.7, y0, z0 + 0.6), (sx * 3.7, y1, z1 + 0.6), 0.5, 1.2)
    m.box("t_stone", (0, 0, -1.6), (8.5, 3.0, 3.4))
    m.cyl("lamp", (3.8, -12.8, 0.3), 0.12, 3.6, sides=8)
    m.cyl("lamp", (-3.8, 12.8, 0.3), 0.12, 3.6, sides=8)
    return m.finish()


def lm_bandshell():
    m = Mesh("LmBandshell")
    m.cyl("t_stone", (0, 0, 0), 9.0, 1.2, sides=24)
    bm = m.bm                                                      # a quarter-sphere shell, open to the front (-y)
    segs, rings = 16, 8
    def shell_rows(R, H):
        out = []
        for j in range(rings + 1):
            t = (math.pi / 2) * j / rings
            rr, zz = R * math.cos(t), H * math.sin(t)
            out.append([bm.verts.new((rr * math.cos(math.pi * i / segs), 2 + rr * math.sin(math.pi * i / segs), 1.2 + zz)) for i in range(segs + 1)])
        return out
    outer, inner = shell_rows(8.5, 8.0), shell_rows(8.35, 7.85)
    faces = []
    for j in range(rings):
        for i in range(segs):
            a_, b_ = outer[j], outer[j + 1]
            faces.append(bm.faces.new((a_[i + 1], a_[i], b_[i], b_[i + 1])))
            a_, b_ = inner[j], inner[j + 1]
            faces.append(bm.faces.new((a_[i], a_[i + 1], b_[i + 1], b_[i])))
    m._tag(faces, "t_white")
    m.box("t_wood", (0, -1, 1.25), (16, 8, 0.1))
    return m.finish()


LANDMARK_MODELS = [("LmStation", lm_station), ("LmMuseum", lm_museum), ("LmLibrary", lm_library), ("LmStadium", lm_stadium),
                   ("LmCathedral", lm_cathedral), ("LmConservatory", lm_conservatory), ("LmMall", lm_mall),
                   ("LmPolice", lm_police), ("LmFire", lm_fire), ("LmHospital", lm_hospital), ("LmUniversity", lm_university),
                   ("LmTheater", lm_theater), ("LmMarketHall", lm_markethall), ("LmObsTower", lm_obstower),
                   ("LmEquestrian", lm_equestrian), ("LmCourthouse", lm_courthouse), ("LmOpera", lm_opera),
                   ("LmMonument", lm_monument), ("LmGallery", lm_gallery), ("LmConvention", lm_convention),
                   ("LmScience", lm_science), ("LmBusDepot", lm_busdepot), ("LmWaterTower", lm_watertower),
                   ("LmLanternGate", lm_lanterngate), ("LmCanal", lm_canal), ("LmBandshell", lm_bandshell)]


def export_landmarks():
    for name, fn in LANDMARK_MODELS:
        clear()
        export([fn()], name)


# ------------------------------------------------------------------ country places for the bigger world (B676-B684, B688)
# Blender: z up, the front faces -y (Unity +Z). Sizes in meters.
def _ring_wall(m, mat, c, r, t, z0, z1, gap=None, n=24):
    """A round wall of n flat panels, radius r to the wall's middle, t thick, from z0 to z1. gap = (angle, width in m)
    leaves a doorway centered on that angle (radians, 0 = +x)."""
    x, y = c
    for k in range(n):
        a = 2 * math.pi * (k + 0.5) / n
        if gap is not None:
            d = math.atan2(math.sin(a - gap[0]), math.cos(a - gap[0]))
            if abs(d) * r < gap[1] / 2 + 0.6 * math.pi * r / n:
                continue
        w = 2 * (r + t / 2) * math.tan(math.pi / n) + 0.02
        m.box(mat, (x + r * math.cos(a), y + r * math.sin(a), (z0 + z1) / 2), (t, w, z1 - z0), rot=(0, 0, a))


def c_lighthouse():
    """The lighthouse on Point Lookout, with its keeper's cottage. Both can be walked into (B1438: every landmark can
    be entered): steps up the rock footing to the tower's open door, a round stone room with a stair winding up to the
    lamp, the keeper's desk and log book, oil cans, rope and a lantern; and the cottage beside it with a stove, a table
    and a bunk."""
    m = Mesh("Lighthouse")
    F = 1.2                                                                       # the tower room's floor
    m.cyl("t_stone", (0, 0, 0), 4.4, F, sides=24)                                 # rock-built footing
    DOOR = -math.pi / 2                                                           # the door faces -y, the path
    # one smooth wall, its brick running on around it (build 3769: 72 panels all wore the same patch of brick, and a flat slab
    # stood out of the curve over the door)
    laps = round(math.tau * 3.4 / UVS.get("t_whitebrick", 1.0))
    _round_lining(m, "t_whitebrick", (0, 0), 3.4, 3.1, F, 3.54, gap=(DOOR, 0.235), turns=laps)
    _round_lining(m, "t_whitebrick", (0, 0), 3.4, 3.1, 3.54, 4.6, turns=laps)
    # B1984: the tower in painted masonry, round and smooth, with a corbeled crown, a railed gallery and a glazed lantern room
    at = lambda z: 3.4 - (3.4 - 2.3) * (z - 4.6) / 15.6
    TS = 48
    bands = ((4.6, 7.0, "t_whitebrick"), (7.0, 9.2, "t_redpaintbrick"), (9.2, 14.0, "t_whitebrick"), (14.0, 16.2, "t_redpaintbrick"), (16.2, 19.3, "t_whitebrick"))
    for z0, z1, mat_ in bands:
        _round(m, mat_, (0, 0, 0), [(at(z0), z0), (at(z1), z1)], sides=TS, turns=8)
    _round(m, "t_whitebrick", (0, 0, 0), [(3.43, 4.52), (3.47, 4.56), (3.47, 4.72), (3.395, 4.76)], sides=TS, turns=8)          # a string course over the lower room
    _round(m, "t_whitebrick", (0, 0, 0), [(at(19.3), 19.3), (2.52, 19.45), (2.52, 19.62), (2.72, 19.78), (2.72, 19.95), (2.95, 20.2)], sides=TS, turns=8, sharp=2)   # the crown steps out
    for k in range(16):                                                           # cast-iron brackets under the gallery
        a = math.tau * (k + 0.5) / 16
        ca, sa = math.cos(a), math.sin(a)
        m.beam("t_iron", (2.42 * ca, 2.42 * sa, 19.35), (3.2 * ca, 3.2 * sa, 20.16), 0.07, 0.1)
    _round(m, "t_iron", (0, 0, 0), [(3.2, 20.18), (3.36, 20.2), (3.36, 20.34), (3.3, 20.37)], sides=TS, lid="t_iron", base="t_iron")   # gallery deck
    ring_ = lambda r, z: [(r * math.cos(math.tau * k / TS), r * math.sin(math.tau * k / TS), z) for k in range(TS)]
    for k in range(24):                                                           # gallery railing: posts with balls, three rails
        a = math.tau * k / 24
        m.cyl("t_iron", (3.16 * math.cos(a), 3.16 * math.sin(a), 20.36), 0.028, 1.1, sides=6)
        if k % 2 == 0:
            m.cyl("t_iron", (3.16 * math.cos(a), 3.16 * math.sin(a), 21.45), 0.05, 0.07, sides=8, r1=0.02)
    for z in (20.72, 21.08):
        _tube(m, "t_iron", ring_(3.16, z), 0.014, sides=4, closed=True)
    _tube(m, "t_iron", ring_(3.16, 21.44), 0.032, sides=6, closed=True)
    _round(m, "t_whitebrick", (0, 0, 0), [(1.95, 20.36), (1.95, 21.0), (2.0, 21.03), (2.0, 21.1), (1.84, 21.12)], sides=32, turns=5)   # the lantern room: a low wall, panes in iron bars
    m.cyl("t_glass", (0, 0, 21.1), 1.78, 2.42, sides=16)
    for k in range(16):
        a, b = math.tau * k / 16, math.tau * (k + 1) / 16
        m.beam("t_iron", (1.79 * math.cos(a), 1.79 * math.sin(a), 21.1), (1.79 * math.cos(a), 1.79 * math.sin(a), 23.52), 0.05, 0.06)
        for z in (21.9, 22.7):
            m.beam("t_iron", (1.79 * math.cos(a), 1.79 * math.sin(a), z), (1.79 * math.cos(b), 1.79 * math.sin(b), z), 0.03, 0.03)
    _round(m, "lamp_bulb", (0, 0, 21.3), [(0.3, 0.0), (0.5, 0.25), (0.58, 0.65), (0.5, 1.05), (0.3, 1.3)], sides=20, lid="lamp_bulb", base="lamp_bulb")   # the lens, in its ringed frame
    for z in (21.35, 21.65, 21.95, 22.25, 22.55):
        q = 0.60 - 0.24 * ((z - 21.95) / 0.6) ** 2
        _tube(m, "t_goldleaf", [(q * math.cos(math.tau * k / 20), q * math.sin(math.tau * k / 20), z) for k in range(20)], 0.018, sides=5, closed=True)
    _round(m, "t_red", (0, 0, 0), [(1.86, 23.46), (2.1, 23.46), (2.12, 23.56), (1.72, 23.95), (1.1, 24.55), (0.42, 25.02), (0.3, 25.08)], sides=32, base="t_iron", sharp=0.8)   # a domed iron roof, a vent ball and the rod
    for k in range(16):                                                           # its standing seams
        a = math.tau * k / 16
        rib = [(r_ * math.cos(a), r_ * math.sin(a), z + 0.012) for r_, z in ((2.12, 23.56), (1.72, 23.95), (1.1, 24.55), (0.42, 25.02))]
        for p_, q_ in zip(rib, rib[1:]):
            m.beam("t_red", p_, q_, 0.025, 0.03)
    _round(m, "t_iron", (0, 0, 25.02), [(0.2, 0.0), (0.2, 0.14), (0.32, 0.26), (0.34, 0.4), (0.26, 0.55), (0.08, 0.64)], sides=16, lid="t_iron")
    m.cyl("t_iron", (0, 0, 25.6), 0.025, 1.3, sides=6)
    for sx in (-1, 1):                                                            # door frame and the door, open inward
        m.box("t_wood", (sx * 0.72, -3.3, (F + 3.5) / 2), (0.14, 0.42, 3.5 - F))
    m.box("t_wood", (0, -3.3, 3.57), (1.6, 0.42, 0.14))
    m.box("t_wood", (0.95, -2.55, F + 1.1), (0.08, 1.15, 2.2), rot=(0, 0, math.radians(-20)))
    for k in range(7):                                                            # steps up the footing to the door, 0.2 m rises
        top = F - 0.2 * (k + 1)
        m.box("t_stone", (0, -4.55 - 0.3 * k, (top - 1.0) / 2), (1.8, 0.32, top + 1.0))
    for z, deg in ((6.0, -90), (11.5, -90), (17.4, -90), (8.9, 30), (14.9, 150)):   # small deep windows up the tower: stone sill and head, sash bars
        a = math.radians(deg)
        r_, turn = at(z), a + math.pi / 2
        out = lambda d, side=0.0: (d * math.cos(a) - side * math.sin(a), d * math.sin(a) + side * math.cos(a))
        m.box("t_glass", (*out(r_ + 0.0), z), (0.6, 0.12, 0.9), rot=(0, 0, turn))
        for sd in (-0.35, 0.35):
            m.box("t_trim", (*out(r_ + 0.03, sd), z), (0.12, 0.2, 1.06), rot=(0, 0, turn))
        m.box("t_trim", (*out(r_ + 0.05), z + 0.52), (0.9, 0.24, 0.13), rot=(0, 0, turn))
        m.box("t_trim", (*out(r_ + 0.08), z - 0.51), (0.94, 0.32, 0.1), rot=(0, 0, turn))
        m.box("t_trim", (*out(r_ + 0.07), z), (0.04, 0.03, 0.9), rot=(0, 0, turn))
        m.box("t_trim", (*out(r_ + 0.07), z + 0.05), (0.6, 0.03, 0.05), rot=(0, 0, turn))
    # inside the tower room: stone floor, a stair winding up the wall to a hatch, the keeper's desk, oil, rope
    m.cyl("t_cobble", (0, 0, F), 3.12, 0.02, sides=24)
    m.cyl("t_white", (0, 0, 4.56), 3.12, 0.04, sides=24)                          # whitewashed ceiling
    for a_ in (0, 60, 120):                                                       # joists across it
        r_ = math.radians(a_)
        m.beam("t_timber", (-3.05 * math.cos(r_), -3.05 * math.sin(r_), 4.45), (3.05 * math.cos(r_), 3.05 * math.sin(r_), 4.45), 0.16, 0.18)
    _round_lining(m, "t_plaster", (0, 0), 3.055, 3.09, F + 1.03, 4.54, gap=(DOOR, 0.275))   # lime-washed plaster on the stone
    bx, by, bt = 2.36, -1.36, math.radians(60)                                    # a bench against the wall
    m.box("t_wood", (bx, by, F + 0.45), (1.2, 0.38, 0.05), rot=(0, 0, bt))
    for d_ in (-0.45, 0.45):
        m.box("t_wood", (bx + d_ * math.cos(bt), by + d_ * math.sin(bt), F + 0.22), (0.06, 0.34, 0.44), rot=(0, 0, bt))
    seats_along(bx - 0.55 * math.cos(bt), by - 0.55 * math.sin(bt), bx + 0.55 * math.cos(bt), by + 0.55 * math.sin(bt),
                F + 0.475, -math.sin(bt), math.cos(bt), 0.38, 0.455, back=False)
    def on_wall(deg, r=3.0):                                                      # a spot on the round wall and the turn that faces the room
        t_ = math.radians(deg)
        return r * math.cos(t_), r * math.sin(t_), t_ + math.pi / 2
    wx_, wy_, wr_ = on_wall(28)                                                   # a peg rail with the keeper's oilskins and a sou'wester
    m.box("t_wood_old", (wx_, wy_, F + 1.85), (1.5, 0.04, 0.1), rot=(0, 0, wr_))
    for j, d_ in enumerate((-0.5, 0.0, 0.5)):
        px_, py_ = wx_ + d_ * math.cos(wr_), wy_ + d_ * math.sin(wr_)
        ix_, iy_ = px_ - 0.07 * math.cos(wr_ - math.pi / 2), py_ - 0.07 * math.sin(wr_ - math.pi / 2)
        m.cyl("t_iron", (ix_, iy_, F + 1.83), 0.012, 0.06, sides=6)
        if j < 2:                                                                 # a long oilskin coat, hanging in folds (build 3765: boards)
            kx_, ky_ = px_ - 0.115 * math.cos(wr_ - math.pi / 2), py_ - 0.115 * math.sin(wr_ - math.pi / 2)
            _hung_coat(m, "t_oilcloth", (kx_, ky_, F + 1.79), wr_ + math.pi, long=1.02 + 0.06 * j, wide=0.42, seed=j)
        else:                                                                     # the sou'wester: a round crown on a brim that droops at the back
            hx_, hy_ = px_ - 0.16 * math.cos(wr_ - math.pi / 2), py_ - 0.16 * math.sin(wr_ - math.pi / 2)
            crown = []
            for rr_, hh_ in ((0.20, -0.045), (0.19, -0.03), (0.105, 0.0), (0.098, 0.05), (0.075, 0.09), (0.035, 0.11)):
                crown.append([m.bm.verts.new((hx_ + rr_ * math.cos(a), hy_ + rr_ * math.sin(a), F + 1.72 + hh_ - (0.03 * max(0.0, math.cos(a - wr_)) if rr_ > 0.15 else 0))) for a in [math.tau * k / 20 for k in range(20)]])
            fs_ = {m.bm.faces.new(crown[-1]), m.bm.faces.new(list(reversed(crown[0])))}
            for a_, b_ in zip(crown, crown[1:]):
                for k in range(20):
                    f_ = m.bm.faces.new((a_[k], a_[(k + 1) % 20], b_[(k + 1) % 20], b_[k]))
                    f_.smooth = True
                    fs_.add(f_)
            m._tag(fs_, "t_oilcloth")
    wx_, wy_, wr_ = on_wall(140)                                                  # a shelf of lamp oil, wicks and a spare lantern
    for z_ in (F + 1.45, F + 1.95):
        m.box("t_wood_old", (wx_ - 0.13 * math.cos(wr_ - math.pi / 2), wy_ - 0.13 * math.sin(wr_ - math.pi / 2), z_), (1.3, 0.26, 0.035), rot=(0, 0, wr_))
        for d_ in (-0.55, 0.55):
            m.box("t_iron", (wx_ + d_ * math.cos(wr_) - 0.1 * math.cos(wr_ - math.pi / 2), wy_ + d_ * math.sin(wr_) - 0.1 * math.sin(wr_ - math.pi / 2), z_ - 0.09), (0.03, 0.2, 0.15), rot=(0, 0, wr_))
    for j, (d_, mat_, r_, h_, z_) in enumerate(((-0.45, "t_galv", 0.09, 0.26, F + 1.47), (-0.2, "t_galv", 0.09, 0.26, F + 1.47), (0.1, "t_red", 0.07, 0.2, F + 1.47),
                                                 (0.4, "t_rust", 0.06, 0.16, F + 1.47), (-0.4, "t_glass", 0.055, 0.2, F + 1.97), (-0.2, "t_glass", 0.055, 0.2, F + 1.97),
                                                 (0.0, "t_canvas", 0.08, 0.1, F + 1.97), (0.35, "t_iron", 0.075, 0.24, F + 1.97))):
        cx_ = wx_ + d_ * math.cos(wr_) - 0.13 * math.cos(wr_ - math.pi / 2)
        cy_ = wy_ + d_ * math.sin(wr_) - 0.13 * math.sin(wr_ - math.pi / 2)
        m.cyl(mat_, (cx_, cy_, z_), r_, h_, sides=10)
        if mat_ == "t_galv":
            m.cyl("t_galv", (cx_, cy_, z_ + h_), r_, 0.05, sides=10, r1=0.02)       # an oil can's cone and spout
    wx_, wy_, wr_ = on_wall(222)                                                  # a coil of heaving line on the wall
    ox_, oy_ = wx_ + 0.6 * math.cos(wr_), wy_ + 0.6 * math.sin(wr_)
    nx_, ny_ = -math.cos(wr_ - math.pi / 2), -math.sin(wr_ - math.pi / 2)            # into the room
    line = []
    for i in range(6 * 18 + 1):                                                   # its laps hang long from the peg, none quite on the last
        a, lap = math.tau * i / 18, i / 18
        rx2, rz2 = 0.15 + 0.010 * math.sin(lap * 2.3), 0.235 + 0.014 * math.sin(lap * 3.1)
        line.append((ox_ + math.cos(wr_) * rx2 * math.sin(a) + nx_ * (0.03 + 0.016 * (lap % 3)), oy_ + math.sin(wr_) * rx2 * math.sin(a) + ny_ * (0.03 + 0.016 * (lap % 3)), F + 1.45 + rz2 * math.cos(a)))
    m.rope(line, 0.010, sides=6)
    m.cyl("t_wood", (ox_, oy_, F + 1.655), 0.014, 0.13, sides=8, rot=Matrix.Rotation(wr_, 4, 'Z') @ Matrix.Rotation(math.radians(90), 4, 'X'))
    m.box("t_iron", (0, 2.95, F + 2.2), (0.04, 0.25, 0.04))                       # a lamp on a wall bracket
    _lantern(m, (0, 2.83, F + 1.86), hung=True)
    m.cyl("t_iron", (0, 0.4, F), 0.09, 3.4, sides=10)                             # the stair's center post
    for k in range(9):                                                            # iron treads winding round it, from the back
        a = math.radians(20 + 34 * k)
        ca, sa = math.cos(a), math.sin(a)
        zt_ = F + 0.25 + 0.32 * k                                                 # wedge-shaped, as treads around a post are: narrow at it, deep at the rail
        plate = [(0.08, -0.10), (1.80, -0.21), (1.80, 0.36), (0.08, 0.10)]
        lo_, hi_ = [[m.bm.verts.new((u * ca - v * sa, 0.4 + u * sa + v * ca, zt_ + dz)) for u, v in plate] for dz in (-0.02, 0.02)]
        m._tag({m.bm.faces.new(hi_), m.bm.faces.new(lo_[::-1])} | {m.bm.faces.new((lo_[i], lo_[(i + 1) % 4], hi_[(i + 1) % 4], hi_[i])) for i in range(4)}, "t_iron")                                         # each tread: a nosing bar along its front edge and a bracket up from the post
        z_ = F + 0.25 + 0.32 * k
        m.beam("t_iron", (0.12 * ca + 0.2 * sa, 0.4 + 0.12 * sa - 0.2 * ca, z_ + 0.02), (1.78 * ca + 0.2 * sa, 0.4 + 1.78 * sa - 0.2 * ca, z_ + 0.02), 0.035, 0.07)
        m.beam("t_iron", (0.1 * ca, 0.4 + 0.1 * sa, z_ - 0.32), (0.9 * ca, 0.4 + 0.9 * sa, z_ - 0.03), 0.03, 0.05)
        for j in range(9):                                                        # raised ribs across the plate, so it reads as cast iron
            r_ = 0.28 + 0.17 * j
            m.box("t_iron", (r_ * ca - 0.07 * r_ / 1.8 * sa, 0.4 + r_ * sa + 0.07 * r_ / 1.8 * ca, z_ + 0.022), (0.022, 0.16 + 0.33 * r_ / 1.8, 0.008), rot=(0, 0, a))
    m.box("c_dark", (0, 0.4, 4.53), (1.2, 1.2, 0.06))                             # the hatch up into the tower
    tread = [(math.radians(20 + 34 * k), F + 0.25 + 0.32 * k) for k in range(9)]
    for (a0_, z0_), (a1_, z1_) in zip(tread, tread[1:]):                         # outer stringer and hand rail joining the treads
        p0 = (1.78 * math.cos(a0_), 0.4 + 1.78 * math.sin(a0_))
        p1 = (1.78 * math.cos(a1_), 0.4 + 1.78 * math.sin(a1_))
        m.beam("t_iron", (p0[0], p0[1], z0_ - 0.05), (p1[0], p1[1], z1_ - 0.05), 0.06, 0.16)
        m.beam("t_iron", (p0[0], p0[1], z0_ + 0.9), (p1[0], p1[1], z1_ + 0.9), 0.04)
    for a_, z_ in tread:
        m.cyl("t_iron", (1.78 * math.cos(a_), 0.4 + 1.78 * math.sin(a_), z_), 0.02, 0.9, sides=6)
    _round_lining(m, "t_stone", (0, 0), 3.0, 3.1, F, F + 0.96, gap=(DOOR, 0.275))      # a rubble dado around the room in one piece (B1984)
    _round_lining(m, "t_wood", (0, 0), 2.97, 3.08, F + 0.95, F + 1.03, gap=(DOOR, 0.275))
    sx_, sy_, sr_ = on_wall(188, 2.985)                                            # the coast's own sea chart, framed, hung flat on the round wall (B1984: half of it was inside the plaster)
    along, inward = Vector((math.cos(sr_), math.sin(sr_), 0)), Vector((-math.cos(sr_ - math.pi / 2), -math.sin(sr_ - math.pi / 2), 0))
    hang = lambda u, z, d: Vector((sx_, sy_, F + 1.78)) + along * u + Vector((0, 0, z)) + inward * d
    m.box("t_wood_old", hang(0, 0, 0), (1.06, 0.02, 0.73), rot=(0, 0, sr_))
    sheet_ = m.bm.faces.new([m.bm.verts.new(hang(u, z, 0.014)) for u, z in ((-0.5, -0.344), (0.5, -0.344), (0.5, 0.344), (-0.5, 0.344))])
    sheet_.normal_update()
    flip_ = sheet_.normal.dot(inward) < 0
    if flip_:
        sheet_.normal_flip()
    m._tag({sheet_}, "t_sea_chart")
    right_ = along.dot(Vector((-inward.y, inward.x, 0)))                          # +1 when `along` runs to the right as you face the chart
    m.own_uv[sheet_] = {v: ((0.5 + right_ * (v.co - hang(0, 0, 0.014)).dot(along)), (v.co.z - F - 1.78 + 0.344) / 0.688) for v in sheet_.verts}
    for u, z, w_, h_ in ((-0.535, 0, 0.07, 0.83), (0.535, 0, 0.07, 0.83), (0, 0.38, 1.0, 0.07), (0, -0.38, 1.0, 0.07)):
        m.box("t_wood", hang(u, z, 0.022), (w_, 0.045, h_), rot=(0, 0, sr_))
    bx_, by_, br_ = on_wall(-15, 3.04)                                             # the barometer: a turned oak back, brass bezel, white dial and blue steel hands
    n_ = Vector((-math.cos(br_ - math.pi / 2), -math.sin(br_ - math.pi / 2), 0))  # out of the wall, into the room
    r_ax = Vector((-n_.y, n_.x, 0))
    dial = lambda x, z, d: Vector((bx_, by_, F + 1.6)) + r_ax * x + Vector((0, 0, z)) + n_ * d
    turn_ = Vector((0, 0, 1)).rotation_difference(n_).to_matrix().to_4x4()
    m.cyl("t_wood", dial(0, 0, 0), 0.19, 0.035, sides=24, rot=turn_, r1=0.175)
    m.cyl("g_cream", dial(0, 0, 0.034), 0.135, 0.006, sides=24, rot=turn_)
    _tube(m, "g_gold", [dial(0.142 * math.cos(a), 0.142 * math.sin(a), 0.042) for a in [math.tau * k / 24 for k in range(24)]], 0.013, sides=8, closed=True)
    for k in range(31):
        a = math.radians(-60 + 10 * k)
        m.beam("t_iron", dial(0.108 * math.cos(a), 0.108 * math.sin(a), 0.041), dial((0.124 if k % 5 else 0.129) * math.cos(a), (0.124 if k % 5 else 0.129) * math.sin(a), 0.041), 0.0025 if k % 5 else 0.005)
    for a, l_, w_, mat_ in ((2.0, 0.10, 0.006, "c_dark"), (1.1, 0.085, 0.004, "g_gold")):
        m.beam(mat_, dial(-0.03 * math.cos(a), -0.03 * math.sin(a), 0.045), dial(l_ * math.cos(a), l_ * math.sin(a), 0.045), w_)
    m.cyl("g_gold", dial(0, 0, 0.040), 0.011, 0.012, sides=10, rot=turn_)
    wx_, wy_, wr_ = on_wall(216, 2.90)                                             # the keeper's wool coat on a peg by the door
    _hung_coat(m, "t_weave_dark", (wx_, wy_, F + 1.86), wr_ + math.pi, long=1.0, wide=0.48, seed=5)
    ca_, sa_ = math.cos(math.radians(55)), math.sin(math.radians(55))             # the keeper's desk against the wall: it stood end-on, on two legs (B1984)
    on_ = lambda u, v, z: (-1.96 + u * ca_ - v * sa_, 1.37 + u * sa_ + v * ca_, F + z)
    flat_ = (0, 0, math.radians(55))
    for k in range(4):                                                            # its top in four boards
        m.box("t_wood" if k % 2 else "t_wood_old", on_(0, -0.225 + 0.15 * k, 0.755 - 0.002 * (k % 2)), (1.24, 0.147, 0.035), rot=flat_)
    for u in (-0.55, 0.55):
        for v in (-0.24, 0.24):
            m.box("t_wood", on_(u, v, 0.37), (0.06, 0.06, 0.74), rot=flat_)
        m.box("t_wood", on_(u, 0, 0.66), (0.03, 0.42, 0.14), rot=flat_)
        m.box("t_wood_old", on_(u, 0, 0.16), (0.03, 0.42, 0.04), rot=flat_)
    for v in (-0.24, 0.24):
        m.box("t_wood", on_(0, v, 0.66), (1.04, 0.03, 0.14), rot=flat_)
    m.box("t_wood_old", on_(0, 0, 0.16), (1.08, 0.04, 0.03), rot=flat_)
    m.box("t_wood_old", on_(0.05, -0.262, 0.66), (0.46, 0.02, 0.11), rot=flat_)      # a drawer and its knob
    _round(m, "t_iron", on_(0.05, -0.285, 0.65), [(0.008, 0.0), (0.014, 0.008), (0.008, 0.018)], 10, base="t_iron", lid="t_iron")
    m.box("t_red", on_(-0.05, -0.03, 0.779), (0.46, 0.31, 0.008), rot=flat_)        # the log book, open at today's page
    for e in (-1, 1):
        for k in range(3):
            m.box("t_linen", on_(-0.05 + e * (0.108 - 0.004 * k), -0.03, 0.787 + 0.006 * k), (0.205 - 0.012 * k, 0.285 - 0.004 * k, 0.006), rot=(0, e * 0.02, math.radians(55)))
        for k in range(9):
            m.box("c_dark", on_(-0.05 + e * 0.1, 0.075 - 0.024 * k, 0.8025), (0.15 - 0.03 * ((k * 5) % 3), 0.0035, 0.001), rot=(0, e * 0.02, math.radians(55)))
    _round(m, "t_iron", on_(0.30, 0.12, 0.773), [(0.03, 0.0), (0.032, 0.03), (0.018, 0.042), (0.02, 0.05)], 12, base="t_iron", lid="c_dark")     # the inkwell
    _lantern(m, on_(0.46, -0.02, 0.773))
    for k, a in enumerate((0.5, 0.5 + math.tau / 3, 0.5 + 2 * math.tau / 3)):      # his stool
        q = on_(-0.1, -0.62, 0)
        m.beam("t_wood_old", (q[0] + 0.19 * math.cos(a), q[1] + 0.19 * math.sin(a), F), (q[0] + 0.1 * math.cos(a), q[1] + 0.1 * math.sin(a), F + 0.44), 0.035)
    _round(m, "t_wood", on_(-0.1, -0.62, 0.43), [(0.165, 0.0), (0.175, 0.012), (0.175, 0.032), (0.165, 0.042)], 20, base="t_wood", lid="t_wood")
    seat_at(*on_(-0.1, -0.62, 0)[:2], F + 0.47, -sa_, ca_, back=False)
    for k, (x, y) in enumerate(((2.2, 1.6), (2.45, 1.15), (1.95, 1.95))):         # oil cans
        h_, mat_ = 0.5 - 0.08 * k, "t_red" if k == 1 else "t_galv"
        m.cyl(mat_, (x, y, F), 0.17, h_, sides=24, smooth=True)
        for z_ in (0.012, h_ * 0.5, h_ - 0.012):                                  # rolled seams
            _tube(m, mat_, [(x + 0.171 * math.cos(a), y + 0.171 * math.sin(a), F + z_) for a in [math.tau * i / 24 for i in range(24)]], 0.006, sides=5, closed=True)
        m.cyl(mat_, (x, y, F + h_), 0.165, 0.06, sides=24, r1=0.05, smooth=True)   # a coned top, a screw cap and a carrying handle
        m.cyl("g_gold", (x, y, F + h_ + 0.055), 0.035, 0.035, sides=14, smooth=True)
        _tube(m, "t_iron", [(x + 0.12 * math.cos(a), y, F + h_ + 0.02 + 0.13 * math.sin(a)) for a in [math.pi * i / 10 for i in range(11)]], 0.006, sides=6)
    _rope_coil(m, (-1.35, -2.1, F + 0.02), 0.20, 0.36, r=0.018, layers=4, turns=4)  # a coil of rope
    _cask(m, (-2.25, -1.1, F), 0.29, 0.72)                                        # a barrel
    # the keeper's cottage, a walk-in room: walls with a door gap, floor, stove, table, bunk
    CX, CY, W, D, H = 8.1, 1.0, 7.0, 5.4, 3.4
    m.box("t_stone", (CX, CY, -0.15), (W + 0.3, D + 0.3, 0.45))                   # its floor slab, 0.075 above the ground
    m.box("t_wood", (CX, CY, 0.09), (W - 0.4, D - 0.4, 0.03))
    for sy in (-1, 1):
        if sy < 0:
            for sx in (-1, 1):
                m.box("t_whitebrick", (CX + sx * (W / 2 + 0.65) / 2, CY - D / 2 + 0.1, H / 2), (W / 2 - 0.65, 0.2, H))
            m.box("t_whitebrick", (CX, CY - D / 2 + 0.1, 2.95 + (H - 2.95) / 2), (1.3, 0.2, H - 2.95))
        else:
            m.box("t_whitebrick", (CX, CY + D / 2 - 0.1, H / 2), (W, 0.2, H))
    for sx in (-1, 1):
        m.box("t_whitebrick", (CX + sx * (W / 2 - 0.1), CY, H / 2), (0.2, D, H))
    m.box("t_white", (CX, CY, H - 0.03), (W, D, 0.06))                            # ceiling
    _prism(m, "t_whitebrick", (CX, CY, H - 0.02), W, D, 1.99)                    # gables, and a roof of lapped courses on rafter tails (B1984)
    hr, rr = 3.15, 2.32
    for sy in (-1, 1):
        tl = math.atan2(rr, hr)
        for k in range(9):
            f = (k + 0.5) / 9
            m.box("t_roof_red", (CX, CY + sy * hr * (1 - f), H - 0.12 + rr * f + 0.06), (7.9, math.hypot(hr, rr) / 9 + 0.07, 0.035), rot=(-sy * (tl - 0.06), 0, 0))
        m.box("t_trim", (CX, CY + sy * (hr + 0.01), H - 0.13), (7.9, 0.04, 0.16))
        for k in range(12):
            x = CX - 3.7 + 7.4 * k / 11
            m.beam("t_trim", (x, CY + sy * (D / 2 - 0.05), H + 0.17), (x, CY + sy * (hr - 0.04), H - 0.12), 0.06, 0.1)
        for sx in (-1, 1):
            m.beam("t_trim", (CX + sx * 3.96, CY + sy * (hr + 0.02), H - 0.1), (CX + sx * 3.96, CY, H - 0.1 + rr + 0.03), 0.05, 0.2)
    m.box("t_roof_red", (CX, CY, H - 0.12 + rr + 0.085), (7.92, 0.3, 0.05))
    yf = CY - D / 2
    for sx in (-1, 1):                                                            # casing around the door, and a flat stone at it
        m.box("t_trim", (CX + sx * 0.71, yf - 0.02, 1.5), (0.13, 0.08, 2.95))
    m.box("t_trim", (CX, yf - 0.03, 3.0), (1.66, 0.1, 0.15))
    for x in (CX - 1.9, CX + 1.9):                                                # windows: casing, sill, sash bars and board shutters
        for sx in (-1, 1):
            m.box("t_trim", (x + sx * 0.54, yf - 0.02, 2.0), (0.1, 0.08, 1.06))
            for q in range(3):
                m.box("t_siding_blue", (x + sx * (0.68 + 0.13 * q), yf - 0.025, 2.0), (0.122, 0.035, 1.02))
            for dz in (-0.34, 0.34):
                m.box("t_siding_blue", (x + sx * 0.81, yf - 0.05, 2.0 + dz), (0.37, 0.02, 0.08))
        m.box("t_trim", (x, yf - 0.03, 2.53), (1.24, 0.1, 0.12))
        m.box("t_trim", (x, yf - 0.06, 1.48), (1.3, 0.18, 0.06))
        m.box("t_trim", (x, yf - 0.02, 2.0), (0.035, 0.03, 0.9))
        m.box("t_trim", (x, yf - 0.02, 2.02), (1.0, 0.03, 0.045))
    m.box("t_wood", (CX + 0.62, CY - D / 2 + 0.55, 1.15), (0.06, 0.95, 2.1))      # the door, open inward
    for x in (CX - 1.9, CX + 1.9):
        m.box("t_glass", (x, CY - D / 2 + 0.02, 2.0), (1.0, 0.06, 0.9))
        m.box("t_glass", (x, CY - D / 2 + 0.22, 2.0), (1.0, 0.04, 0.9))
    m.box("t_brick", (CX + 2.1, CY + 1.6, 5.1), (0.7, 0.7, 2.0))                  # chimney, its top courses stepping out, two clay pots
    for z, w_ in ((6.06, 0.78), (6.16, 0.86), (6.26, 0.78)):
        m.box("t_brick", (CX + 2.1, CY + 1.6, z), (w_, w_, 0.1))
    for dx_ in (-0.17, 0.17):
        _round(m, "g_clay", (CX + 2.1 + dx_, CY + 1.6, 6.3), [(0.12, 0.0), (0.105, 0.3), (0.13, 0.34), (0.13, 0.4), (0.09, 0.4)], sides=12, lid="c_dark")
    # inside (B1984: bare white walls, a box for a stove and a slab for a bed)
    from mathutils import noise
    x0, x1, y0, y1, FL = CX - W / 2 + 0.2, CX + W / 2 - 0.2, CY - D / 2 + 0.2, CY + D / 2 - 0.2, 0.105
    for a_, b_ in ((x0, CX - 0.72), (CX + 0.72, x1)):                             # baseboard, a tongue-and-groove dado and its cap rail
        m.box("t_wood", ((a_ + b_) / 2, y0 + 0.012, FL + 0.5), (b_ - a_, 0.024, 1.0))
        m.box("t_trim", ((a_ + b_) / 2, y0 + 0.025, FL + 1.02), (b_ - a_, 0.05, 0.05))
        m.box("t_trim", ((a_ + b_) / 2, y0 + 0.022, FL + 0.07), (b_ - a_, 0.044, 0.14))
    for c_, sz_ in (((CX, y1 - 0.012), (x1 - x0, 0.024)), ((x0 + 0.012, CY), (0.024, y1 - y0)), ((x1 - 0.012, CY), (0.024, y1 - y0))):
        m.box("t_wood", (*c_, FL + 0.5), (*sz_, 1.0))
        m.box("t_trim", (*c_, FL + 1.02), (sz_[0] + (0.026 if sz_[0] < 0.1 else 0), sz_[1] + (0.026 if sz_[1] < 0.1 else 0), 0.05))
        m.box("t_trim", (*c_, FL + 0.07), (sz_[0] + (0.02 if sz_[0] < 0.1 else 0), sz_[1] + (0.02 if sz_[1] < 0.1 else 0), 0.14))
    for x in (CX - 2.2, CX, CX + 2.2):                                            # ceiling joists
        m.box("t_timber", (x, CY, H - 0.13), (0.14, y1 - y0, 0.16))
    for x in (CX - 1.9, CX + 1.9):                                                # each window: casing, sill, bars, and curtains on a rod
        for sx in (-1, 1):
            m.box("t_trim", (x + sx * 0.55, y0 + 0.03, 2.0), (0.10, 0.07, 1.1))
        m.box("t_trim", (x, y0 + 0.03, 2.5), (1.24, 0.08, 0.11))
        m.box("t_trim", (x, y0 + 0.07, 1.51), (1.3, 0.16, 0.05))
        m.box("t_trim", (x, y0 + 0.05, 2.0), (0.03, 0.03, 0.9))
        m.box("t_trim", (x, y0 + 0.05, 2.0), (1.0, 0.03, 0.04))
        m.cyl("t_iron", (x - 0.74, y0 + 0.14, 2.60), 0.010, 1.48, sides=10, rot=Matrix.Rotation(math.radians(90), 4, 'Y'))
        for sx in (-1, 1):
            def drape(u, v, sx=sx, x=x):
                w_ = 0.34 - 0.10 * math.exp(-((v - 0.62) / 0.16) ** 2) + 0.03 * v
                return (x + sx * (0.74 - w_ * u), y0 + 0.14 + (0.014 + 0.012 * v) * math.sin(u * 31 + sx + 1.4 * noise.noise(Vector((u * 3, v * 1.5, x + sx)))), 2.62 - 1.14 * v)
            _cloth(m, ["t_linen"], drape, 22, 7, thick=0.004)
    # a cast-iron range on claw feet: lids on its top, oven and fire doors with nickel handles, a kettle, a pipe with its collar
    sx_, sy_ = CX + 2.1, CY + 1.95
    m.box("t_brick", (sx_, sy_ - 0.05, FL + 0.02), (1.25, 1.05, 0.05))
    m.box("t_iron", (sx_, sy_, FL + 0.50), (0.86, 0.56, 0.58))
    m.box("t_iron", (sx_, sy_, FL + 0.81), (0.96, 0.66, 0.04))
    m.box("t_iron", (sx_, sy_ + 0.30, FL + 1.02), (0.96, 0.05, 0.40))              # the back with its warming shelf
    m.box("t_iron", (sx_, sy_ + 0.20, FL + 1.20), (0.96, 0.24, 0.025))
    for ax in (-1, 1):
        for ay in (-1, 1):
            m.cyl("t_iron", (sx_ + ax * 0.36, sy_ + ay * 0.22, FL + 0.03), 0.045, 0.19, sides=10, r1=0.03)
        for ay in (-0.13, 0.12):
            m.cyl("t_iron", (sx_ + ax * 0.22, sy_ + ay, FL + 0.828), 0.105, 0.010, sides=18)
            m.cyl("t_galv", (sx_ + ax * 0.22 + 0.06, sy_ + ay, FL + 0.838), 0.012, 0.004, sides=8)
    for dx_, w_, h_ in ((-0.17, 0.42, 0.36), (0.26, 0.26, 0.20)):                 # doors on the front
        m.box("t_iron", (sx_ + dx_, sy_ - 0.29, FL + 0.56), (w_, 0.025, h_))
        m.beam("t_galv", (sx_ + dx_ - w_ * 0.3, sy_ - 0.33, FL + 0.56 + h_ * 0.38), (sx_ + dx_ + w_ * 0.3, sy_ - 0.33, FL + 0.56 + h_ * 0.38), 0.018)
        for k in (-1, 1):
            m.beam("t_galv", (sx_ + dx_ + k * w_ * 0.27, sy_ - 0.30, FL + 0.56 + h_ * 0.38), (sx_ + dx_ + k * w_ * 0.27, sy_ - 0.335, FL + 0.56 + h_ * 0.38), 0.012)
    m.cyl("t_iron", (sx_, sy_ + 0.20, FL + 1.21), 0.085, H - FL - 1.24, sides=20, smooth=True)
    for z_ in (FL + 1.215, 2.3, H - 0.075):
        m.cyl("t_iron", (sx_, sy_ + 0.20, z_), 0.105, 0.03, sides=20, smooth=True)
    m.cyl("t_iron", (sx_ - 0.22, sy_ + 0.02, FL + 0.84), 0.10, 0.11, sides=18, r1=0.075, smooth=True)          # the kettle: body, lid, spout, bail
    m.cyl("t_iron", (sx_ - 0.22, sy_ + 0.02, FL + 0.95), 0.05, 0.015, sides=14, r1=0.02)
    _tube(m, "t_iron", [(sx_ - 0.30, sy_ + 0.02, FL + 0.87), (sx_ - 0.36, sy_ + 0.02, FL + 0.91), (sx_ - 0.385, sy_ + 0.02, FL + 0.96)], (0.018, 0.013, 0.010), sides=8)
    _tube(m, "t_iron", [(sx_ - 0.22 + 0.085 * math.cos(a), sy_ + 0.02, FL + 0.93 + 0.11 * math.sin(a)) for a in [math.pi * i / 10 for i in range(11)]], 0.005, sides=6)
    # the table in its cloth, two chairs, a supper laid, an oil lamp
    tx, ty, tz = CX - 0.9, CY + 0.25, FL + 0.74
    m.box("t_wood", (tx, ty, tz), (1.2, 0.74, 0.04))
    for ax in (-1, 1):
        for ay in (-1, 1):
            m.cyl("t_wood", (tx + ax * 0.50, ty + ay * 0.32, FL), 0.024, 0.72, sides=10, r1=0.036, smooth=True)
        m.box("t_wood", (tx + ax * 0.50, ty, tz - 0.07), (0.03, 0.60, 0.10))
    for ay in (-1, 1):
        m.box("t_wood", (tx, ty + ay * 0.32, tz - 0.07), (1.0, 0.03, 0.10))
    def cover(u, v):                                                              # the cloth lies flat and hangs over the table's two long sides
        t_ = (v - 0.5) * 1.34
        over = max(0.0, abs(t_) - 0.41)
        y = ty + math.copysign(min(abs(t_), 0.41) + 0.012 * (over > 0) + 0.014 * (over / 0.26) * (1 + math.sin(u * 27 + 2 * noise.noise(Vector((u * 3, 1.0, v))))), t_)
        return (tx - 0.56 + 1.12 * u, y, tz + 0.026 - over)
    _cloth(m, ["t_linen", "t_blue", "t_linen", "t_linen", "t_linen", "t_linen", "t_linen", "t_blue", "t_linen"], cover, 3, 18, thick=0.004)
    for cx_, cy_, fy in ((tx - 0.05, ty - 0.66, 1), (tx + 0.1, ty + 0.66, -1)):    # ladder-back chairs, facing the table
        for ax in (-1, 1):
            _tube(m, "t_wood", [(cx_ + ax * 0.19, cy_ - fy * 0.18, FL), (cx_ + ax * 0.19, cy_ - fy * 0.18, FL + 0.46), (cx_ + ax * 0.185, cy_ - fy * 0.24, FL + 1.0)], 0.018, sides=8)
            m.cyl("t_wood", (cx_ + ax * 0.20, cy_ + fy * 0.18, FL), 0.018, 0.45, sides=8, smooth=True)
            m.beam("t_wood", (cx_ + ax * 0.195, cy_ - fy * 0.18, FL + 0.2), (cx_ + ax * 0.195, cy_ + fy * 0.18, FL + 0.2), 0.02)
        for k in range(3):
            m.box("t_wood", (cx_, cy_ - fy * (0.195 + 0.022 * k), FL + 0.60 + 0.15 * k), (0.36, 0.014, 0.07))
        m.beam("t_wood", (cx_ - 0.19, cy_ + fy * 0.18, FL + 0.24), (cx_ + 0.19, cy_ + fy * 0.18, FL + 0.24), 0.02)
        _cushion(m, "t_hay", (cx_, cy_, FL + 0.45), (0.43, 0.41, 0.05), nu=16, nv=6)     # a rush seat
        seat_at(cx_, cy_, FL + 0.475, 0.0, fy, 0.43, 0.41, 0.475)
    for dx_, dy_ in ((-0.1, -0.2), (0.12, 0.2)):
        m.cyl("g_cream", (tx + dx_, ty + dy_, tz + 0.028), 0.075, 0.016, sides=20, r1=0.115, smooth=True)
        m.cyl("t_blue", (tx + dx_ + 0.2, ty + dy_, tz + 0.028), 0.032, 0.08, sides=14, r1=0.037, smooth=True)
    m.cyl("g_gold", (tx - 0.36, ty + 0.02, tz + 0.028), 0.07, 0.03, sides=18, r1=0.03, smooth=True)                 # the lamp: foot, font, burner, chimney
    m.cyl("g_gold", (tx - 0.36, ty + 0.02, tz + 0.058), 0.06, 0.07, sides=18, r1=0.045, smooth=True)
    m.cyl("lamp_bulb", (tx - 0.36, ty + 0.02, tz + 0.13), 0.018, 0.05, sides=10, r1=0.004)
    m.cyl("t_pane", (tx - 0.36, ty + 0.02, tz + 0.128), 0.032, 0.20, sides=16, r1=0.022, smooth=True)
    # a bed with an iron head and foot, its quilt and pillow
    bx0, bx1, by_ = CX - 3.12, CX - 1.22, CY + 1.95
    for x, h_ in ((bx0, 1.05), (bx1, 0.80)):
        for ay in (-1, 1):
            m.cyl("t_iron", (x, by_ + ay * 0.42, FL), 0.016, h_, sides=10, smooth=True)
            m.cyl("g_gold", (x, by_ + ay * 0.42, FL + h_), 0.024, 0.04, sides=12, r1=0.010, smooth=True)
        m.cyl("t_iron", (x, by_ - 0.42, FL + h_ - 0.04), 0.011, 0.84, sides=8, rot=Matrix.Rotation(math.radians(-90), 4, 'X'))
        for k in range(1, 6):
            m.cyl("t_iron", (x, by_ - 0.42 + 0.14 * k, FL + 0.34), 0.007, h_ - 0.38, sides=6)
    for ay in (-1, 1):
        m.box("t_iron", ((bx0 + bx1) / 2, by_ + ay * 0.42, FL + 0.32), (bx1 - bx0, 0.02, 0.05))
    _cushion(m, "t_linen", ((bx0 + bx1) / 2, by_, FL + 0.44), (1.90, 0.90, 0.24), nu=20)
    def quilt(u, v):
        fall = max(0.0, v - 0.72) / 0.28
        y = by_ + 0.44 - 0.91 * min(1.0, v / 0.72) - 0.03 * min(1, fall * 4)
        x = bx1 - 0.05 - 1.32 * u
        z = FL + 0.575 + 0.008 * math.sin(x * 21) * math.sin(y * 21) - 0.07 * max(0.0, abs(y - by_) - 0.32) / 0.13 * (fall == 0) - (0.07 + 0.27 * fall) * (fall > 0)
        return (x, y - 0.02 * math.sin(x * 15 + 2 * noise.noise(Vector((x * 2, 7.0, 0)))) * fall, z)
    _cloth(m, ["t_blue", "t_linen", "t_weave_blue", "t_linen", "t_blue", "t_linen", "t_weave_blue", "t_linen", "t_blue"], quilt, 2, 14, thick=0.016)
    _cushion(m, "t_linen", (bx0 + 0.26, by_, FL + 0.62), (0.40, 0.70, 0.16), rot=Matrix.Rotation(math.radians(8), 4, 'Y'))
    _rag_rug(m, (CX + 0.9, CY - 0.55, FL + 0.002), 1.05, 0.72, rings=12)
    # on the walls: shelves of crockery and books, a seascape in a frame, the keeper's cap and slicker by the door
    for k in range(2):
        z_ = FL + 1.42 + 0.34 * k
        m.box("t_wood", (x1 - 0.11, CY - 0.35, z_), (0.22, 1.5, 0.028))
        for ay in (-0.6, 0.6):
            m.box("t_iron", (x1 - 0.10, CY - 0.35 + ay, z_ - 0.07), (0.18, 0.02, 0.11))
        for i in range(6 if k == 0 else 11):
            y_ = CY - 0.95 + 0.20 * i
            if k == 0:
                m.cyl(("g_cream", "t_blue", "g_cream", "t_galv", "g_cream", "t_rust")[i], (x1 - 0.12, y_, z_ + 0.014), 0.055, 0.10 + 0.04 * (i % 2), sides=16, r1=0.06 if i % 2 else 0.045, smooth=True)
            else:
                y_ = CY - 1.0 + 0.044 * i
                m.box(("t_red", "t_blue", "g_leather", "t_weave_green", "g_tan")[i % 5], (x1 - 0.11, y_, z_ + 0.014 + (0.10 + 0.015 * (i % 3))), (0.14, 0.036, 0.20 + 0.03 * (i % 3)), rot=(math.radians(0 if i < 10 else -12), 0, 0))
    fx, fz = CX - 0.1, FL + 1.66
    for ax, az, w_, h_ in ((0, 0.25, 0.78, 0.05), (0, -0.25, 0.78, 0.05), (-0.365, 0, 0.05, 0.5), (0.365, 0, 0.05, 0.5)):
        m.box("g_gold", (fx + ax, y1 - 0.02, fz + az), (w_, 0.035, h_))
    m.box("t_pane", (fx, y1 - 0.008, fz + 0.09), (0.70, 0.012, 0.28))              # sky over sea, a schooner on it
    m.box("t_weave_blue", (fx, y1 - 0.010, fz - 0.14), (0.70, 0.014, 0.19))
    m.box("t_wood_old", (fx + 0.05, y1 - 0.020, fz - 0.05), (0.18, 0.004, 0.03))
    for ax, h_ in ((-0.02, 0.15), (0.06, 0.19), (0.12, 0.12)):
        m.box("t_linen", (fx + ax, y1 - 0.020, fz - 0.03 + h_ / 2), (0.055, 0.004, h_))
    m.box("t_wood_old", (x0 + 0.02, CY - 1.2, FL + 1.75), (0.03, 0.9, 0.09))
    for k, ay in enumerate((-0.28, 0.28)):
        m.cyl("t_iron", (x0 + 0.02, CY - 1.2 + ay, FL + 1.76), 0.008, 0.10, sides=8, rot=Matrix.Rotation(math.radians(90), 4, 'Y'))
        _hung_coat(m, ("t_weave_dark", "g_leather")[k], (x0 + 0.115, CY - 1.2 + ay, FL + 1.75), math.radians(90), long=1.0 - 0.2 * k, wide=0.44, seed=6 + k)
    return m.finish()


def c_coveredbridge():
    """A covered bridge, 26 m along y, its deck at z = 0 (B1984): red upright boards weathered by the plank, a timber truss
    with an arch inside, rafters under a shingle roof, board gables over the two portals, stone abutments in the banks."""
    import random
    rnd = random.Random(1852)
    m = Mesh("CoveredBridge")
    L, W = 26.0, 5.6
    hw = W / 2
    for x in (-2.3, -0.8, 0.8, 2.3):                                              # stringers under the deck
        m.box("t_timber", (x, 0, -0.29), (0.3, L - 0.3, 0.34))
    n = 74
    for k in range(n):                                                            # deck planks laid across, worn level
        y = -L / 2 + L * (k + 0.5) / n
        m.box("t_wood_old" if rnd.random() < 0.7 else "t_wood_gray", (rnd.uniform(-0.03, 0.03), y, -0.06), (W + 0.16, L / n - 0.014, 0.12))
    m.box("t_timber", (0, 0, -0.135), (W - 0.1, L - 0.1, 0.02))                    # boards under the joints: a hoof or a foot never finds the gap between two planks
    for sy in (-1, 1):
        m.box("t_stone", (0, sy * (L / 2 - 1.5), -2.72), (W + 1.2, 3.0, 4.56))    # stone abutments in the banks
        for k in range(5):                                                        # and their cap stones
            m.box("t_stone", (-2.72 + 1.36 * k, sy * (L / 2 - 1.5), -0.45), (1.34, 3.16, 0.1))
    nb = 76
    for sx in (-1, 1):                                                            # upright boards: a low wall, an open strip
        for k in range(nb):                                                       # for light and a high wall
            y = -L / 2 + L * (k + 0.5) / nb
            o = sx * (hw + 0.03 + rnd.uniform(-0.006, 0.006))
            w_ = L / nb - 0.012
            for z0, z1 in ((-0.34 - rnd.uniform(0, 0.03), 1.12), (2.18, 3.72)):
                m.box("t_redboard" if rnd.random() < 0.72 else "t_redboard_pale", (o, y, (z0 + z1) / 2), (0.035, w_, z1 - z0))
        for z in (0.1, 1.06, 2.26, 3.64):                                         # girts the boards are nailed to
            m.box("t_timber", (sx * (hw - 0.05), 0, z), (0.12, L, 0.16))
        m.box("t_wood_gray", (sx * (hw + 0.03), 0, 1.15), (0.22, L, 0.05))        # sill of the open strip
        bays = 8
        for k in range(bays + 1):                                                 # the truss: posts with braces toward the middle
            y = -L / 2 + 0.12 + (L - 0.24) * k / bays
            m.box("t_timber", (sx * (hw - 0.09), y, 1.85), (0.2, 0.22, 3.7))
            if k < bays:
                y1 = -L / 2 + 0.12 + (L - 0.24) * (k + 1) / bays
                lo, hi = (y, y1) if k < bays / 2 else (y1, y)
                m.beam("t_timber", (sx * (hw - 0.12), lo, 0.2), (sx * (hw - 0.12), hi, 3.55), 0.13, 0.17)
        arch = [(sx * (hw - 0.25), (L / 2 - 0.5) * (2 * t / 18 - 1), 0.15 + 2.75 * (1 - (2 * t / 18 - 1) ** 2)) for t in range(19)]
        for a, b in zip(arch, arch[1:]):                                          # the long arch bolted to the posts
            m.beam("t_wood_old", a, b, 0.1, 0.3)
    eave, rise, over = 3.74, 2.1, 0.62
    run = hw + over
    ang = math.atan2(rise, run)
    drop = lambda x: eave + rise * (1 - abs(x) / run)
    for k in range(14):                                                           # rafters, tie beams and knee braces
        y = -L / 2 + 0.12 + (L - 0.24) * k / 13
        for sx in (-1, 1):
            m.beam("t_timber", (sx * (run - 0.06), y, drop(run - 0.06) - 0.05), (0, y, drop(0) - 0.09), 0.09, 0.16)
            if k % 2 == 0:
                m.beam("t_timber", (sx * (hw - 0.1), y, 3.0), (sx * (hw - 0.85), y, 3.72), 0.11, 0.11)
        if k % 2 == 0:
            m.box("t_timber", (0, y, 3.76), (W, 0.18, 0.2))
    length = math.hypot(run, rise)
    for sx in (-1, 1):                                                            # courses of shingles, each lapping the one below
        rows = 12
        for r_ in range(rows):
            f = (r_ + 0.5) / rows
            m.box("t_roof_slate", (sx * run * (1 - f), 0, eave + rise * f + 0.055), (length / rows + 0.06, L + 1.0, 0.03),
                  rot=(0, sx * (ang - 0.045), 0))
        m.beam("t_trim", (sx * (run + 0.02), -L / 2 - 0.5, eave - 0.03), (sx * (run + 0.02), L / 2 + 0.5, eave - 0.03), 0.04, 0.18)
        m.box("t_roof_slate", (sx * 0.11, 0, eave + rise + 0.075), (0.26, L + 1.02, 0.03), rot=(0, sx * ang, 0))
        for sy in (-1, 1):                                                        # white barge boards
            m.beam("t_trim", (sx * (run + 0.02), sy * (L / 2 + 0.5), eave - 0.02), (0, sy * (L / 2 + 0.5), eave + rise - 0.02), 0.05, 0.2)
    for sy in (-1, 1):                                                            # the gables: boards down to a low arch over the road
        yb = sy * (L / 2 + 0.03)
        for k in range(21):
            x = -2.94 + 0.294 * k
            top = drop(x) - 0.06
            low = 3.05 + 0.42 * math.sqrt(max(0.0, 1 - (x / 2.5) ** 2)) if abs(x) < 2.5 else -0.3
            m.box("t_redboard" if rnd.random() < 0.72 else "t_redboard_pale", (x, yb + rnd.uniform(-0.006, 0.006), (low + top) / 2), (0.282, 0.035, top - low))
        edge = [(2.5 * math.cos(math.pi * k / 12), yb + sy * 0.03, 3.03 + 0.42 * math.sin(math.pi * k / 12)) for k in range(13)]
        for a, b in zip(edge, edge[1:]):
            m.beam("t_trim", a, b, 0.05, 0.12)
        for sx in (-1, 1):
            m.box("t_trim", (sx * 2.5, yb + sy * 0.03, 1.4), (0.12, 0.05, 3.3))
            m.box("t_trim", (sx * 2.98, yb + sy * 0.03, 1.7), (0.12, 0.06, 4.0))
    return m.finish()


def _log(m, a, b, r, seed=0, mat="t_bark", sides=14, taper=0.9, wander=0.03, ends=True, rough=0.05):
    """A felled log from a to b, butt first: not quite straight, not quite round, a little thinner at the top, its bark
    running along it in one piece and the saw's cut with its rings on both ends (make_log_end.py, B1984)."""
    from mathutils import noise
    a, b = Vector(a), Vector(b)
    d = b - a
    L = d.length
    d.normalize()
    up = d.orthogonal().normalized()
    side = d.cross(up)
    n = max(1, int(L / (1.1 if wander >= 0.01 else 2.4)) + 1)
    sc = UVS.get(mat, 1.0)
    turns = max(1, round(math.tau * r / sc))
    loops = []
    for i in range(n + 1):
        t = i / n
        w = Vector((seed * 5.1, t * L * 0.5, seed * 1.7))
        mid = a + d * (L * t) + (up * noise.noise(w) + side * noise.noise(w + Vector((9, 0, 0)))) * (wander * math.sin(math.pi * t) * 2)
        rr = r * (1 - (1 - taper) * t) * (1 + 0.10 * max(0.0, 1 - t * L / 0.5) * (rough > 0.03))
        loop = []
        for k in range(sides):
            g = math.tau * k / sides
            q = rr * (1 + rough * 2 * noise.noise(Vector((math.cos(g) * 1.1 + seed * 3.3, math.sin(g) * 1.1, t * L * 0.9))))
            loop.append(m.bm.verts.new(mid + (up * math.cos(g) + side * math.sin(g)) * q))
        loops.append(loop)
    fs = []
    along = mat in ("t_wood_old", "t_wood", "t_wood_gray")                        # these pictures' grain runs across, the bark's runs up
    for i, (p_, q_) in enumerate(zip(loops, loops[1:])):
        for k in range(sides):
            k1 = (k + 1) % sides
            f = m.bm.faces.new((p_[k], p_[k1], q_[k1], q_[k]))
            f.smooth = True
            v0, v1 = L * i / n / sc + seed * 0.37, L * (i + 1) / n / sc + seed * 0.37
            u0, u1 = turns * k / sides + seed * 0.21, turns * (k + 1) / sides + seed * 0.21
            uv = {p_[k]: (u0, v0), p_[k1]: (u1, v0), q_[k1]: (u1, v1), q_[k]: (u0, v1)}
            m.own_uv[f] = {v: (w_[1], w_[0]) for v, w_ in uv.items()} if along else uv
            fs.append(f)
    m._tag(fs, mat)
    caps = []
    for loop, way in ((loops[0][::-1], -1), (loops[-1], 1)):
        f = m.bm.faces.new(loop)
        spin = seed * 2.4 + way
        m.own_uv[f] = {v: (0.5 + 0.475 * math.cos(g), 0.5 + 0.475 * math.sin(g)) for v, g in zip(loop, [spin - way * math.tau * k / sides for k in range(sides)])}
        caps.append(f)
    m._tag(caps, "t_logend")


def c_logpile():
    """Felled logs stacked four high between stakes, bark on, sawn ends showing (B1984: they were planed ten-sided rods)."""
    import random as _r
    rnd = _r.Random(5557)
    m = Mesh("LogPile")
    k_ = 0
    for row, n in enumerate((5, 4, 3, 2)):
        for k in range(n):
            y = (k - (n - 1) / 2) * 0.62
            r = rnd.uniform(0.275, 0.31)
            off, way = rnd.uniform(-0.16, 0.16), rnd.choice((-1, 1))
            z = 0.3 + row * 0.53
            _log(m, (-3.0 * way + off, y, z), (3.0 * way + off, y, z), r, seed=k_, taper=0.93, wander=0.015)
            k_ += 1
    for x in (-1.9, 1.9):                                                         # stakes that hold the bottom row
        for sy in (-1, 1):
            m.beam("t_wood_old", (x, sy * 1.60, -0.15), (x + 0.03, sy * 1.66, 0.95), 0.09)
    return m.finish()


def c_sawmill():
    """The logging camp's sawmill: an open timber shed with knee braces and purlins under an iron roof, the log carriage
    and saw with its belt to the engine house, a log deck, stickered stacks of sawn boards, a slab pile and sawdust
    (B1984). The floor and the posts stay where they were."""
    m = Mesh("Sawmill")
    ry_ = Matrix.Rotation(math.radians(90), 4, 'Y')
    rx_ = Matrix.Rotation(math.radians(90), 4, 'X')
    for x in (-7, -2.3, 2.3, 7):                                                  # open timber shed
        for y in (-4, 4):
            m.box("t_timber", (x, y, 2.6), (0.35, 0.35, 5.2))
            sy = -1 if y < 0 else 1
            m.beam("t_timber", (x, y, 4.0), (x, y - sy * 1.0, 5.0), 0.16)           # knee braces to the tie beam
            for sx in (-1, 1):
                if abs(x + sx * 1.0) < 7.3:
                    m.beam("t_timber", (x, y, 4.1), (x + sx * 0.9, y, 4.95), 0.16)
        m.box("t_timber", (x, 0, 5.1), (0.3, 8.0, 0.36))                          # tie beams across
        m.beam("t_timber", (x, 0, 5.2), (x, 0, 7.0), 0.2)                         # king posts
    m.box("t_timber", (0, -4, 5.1), (14.6, 0.3, 0.4))
    m.box("t_timber", (0, 4, 5.1), (14.6, 0.3, 0.4))
    m.box("t_timber", (0, 0, 7.0), (14.6, 0.24, 0.3))                             # ridge beam
    for sy in (-1, 1):
        for q in (1.4, 2.9):                                                      # purlins under the iron
            m.box("t_timber", (0, sy * q, 5.32 + 1.8 * (1 - q / 4.7) - 0.12), (15.0, 0.14, 0.14))
    _prism(m, "t_corr", (0, 0, 5.3), 15.4, 9.4, 1.8)
    m.box("t_wood_old", (0, 0, 0.08), (13.96, 7.96, 0.16))                        # the floor: joists' edge, and broad planks laid loose on it
    import random as _r
    rnd = _r.Random(5541)
    for k in range(40):
        x = -7 + 14.0 * (k + 0.5) / 40
        cut = rnd.uniform(-1.6, 1.6)
        for y0, y1 in ((-4, cut - 0.004), (cut + 0.004, 4)):
            m.box(rnd.choice(("t_wood_old", "t_wood_old", "t_wood")), (x, (y0 + y1) / 2, 0.178 + rnd.uniform(-0.004, 0.003)), (14.0 / 40 - 0.012, y1 - y0, 0.045))
    for y in (-0.45, 0.45):                                                       # log carriage rails on sleepers
        m.box("t_iron", (0, y, 0.38), (12.0, 0.08, 0.1))
    for k in range(13):
        m.box("t_wood_old", (-6 + k, 0, 0.27), (0.2, 1.3, 0.14))
    m.box("t_timber", (-4.5, 0, 0.62), (4.2, 1.2, 0.2))                           # the carriage: a frame on four small wheels
    for x in (-6.3, -2.7):
        for y in (-0.45, 0.45):
            m.cyl("t_iron", (x, y - 0.04, 0.5), 0.14, 0.08, sides=12, rot=rx_)
    for x in (-5.8, -4.5, -3.2):                                                  # head blocks holding the log
        m.box("t_iron", (x, 0.42, 0.95), (0.12, 0.3, 0.5))
    _log(m, (-6.9, -0.12, 1.12), (-2.1, -0.12, 1.12), 0.4, seed=3, taper=0.97, wander=0.0, rough=0.02)         # a log on the carriage, one face already sawn flat
    m.box("t_wood", (-4.5, -0.5, 1.12), (4.8, 0.02, 0.62))
    teeth = 44                                                                    # the saw blade: hooked teeth all around a thin steel plate
    disc = []
    for y in (0.626, 0.614):
        ring = []
        for k in range(teeth):
            a0 = math.tau * k / teeth
            for da, q in ((0.0, 0.84), (0.10, 0.90), (0.55, 0.845)):
                t = a0 + da * math.tau / teeth
                ring.append(m.bm.verts.new((q * math.cos(t), y, 1.0 + q * math.sin(t))))
        disc.append(ring)
    hub = [m.bm.verts.new((0, y, 1.0)) for y in (0.626, 0.614)]
    fs = []
    for k in range(3 * teeth):
        q = (k + 1) % (3 * teeth)
        fs += [m.bm.faces.new((hub[0], disc[0][q], disc[0][k])), m.bm.faces.new((hub[1], disc[1][k], disc[1][q])), m.bm.faces.new((disc[0][k], disc[0][q], disc[1][q], disc[1][k]))]
    m._tag(fs, "t_blade")
    m.cyl("t_iron", (0, 0.5, 1.0), 0.16, 0.26, sides=12, rot=rx_)                 # its arbor and collar
    m.box("t_iron", (0, 1.2, 0.55), (0.5, 1.5, 0.7))                              # the husk frame under it
    m.box("t_wood_old", (0, 0.62, 2.0), (2.2, 0.1, 0.5))                          # a board guard over the blade
    for x in (-1.05, 1.05):
        m.box("t_wood_old", (x, 0.62, 1.2), (0.1, 0.1, 2.1))
    m.cyl("t_iron", (0, 1.75, 1.0), 0.32, 0.22, sides=16, rot=rx_)                # the driven pulley and the belt to the engine house
    m.cyl("t_iron", (-7.2, 1.75, 1.5), 0.55, 0.22, sides=18, rot=rx_)
    for dz in (-1, 1):
        m.beam("t_leather", (0, 1.86, 1.0 + dz * 0.32), (-7.2, 1.86, 1.5 + dz * 0.55), 0.03, 0.2)
    for k in range(3):                                                            # rollers carrying boards off the saw
        m.cyl("t_iron", (1.6 + 1.1 * k, -0.4, 0.85), 0.07, 1.0, sides=8, rot=rx_)
        for y in (-0.4, 0.6):
            m.box("t_wood_old", (1.6 + 1.1 * k, y, 0.5), (0.1, 0.1, 0.7))
    m.box("t_wood", (2.7, 0.1, 0.95), (3.4, 0.32, 0.05))                          # a fresh board on them
    for sx_, n_ in ((3.2, 13), (4.9, 9)):                                          # sawn boards stacked on stickers to dry
        for k in range(n_):
            for b in range(5):                                                    # five boards to a layer, none quite the same length
                w = 0.25 - rnd.uniform(0.008, 0.022)
                m.box("t_wood", (sx_ - 0.5 + 0.25 * b + rnd.uniform(-0.004, 0.004), -2.6 + rnd.uniform(-0.05, 0.05), 0.3 + 0.088 * k), (w, 3.75 + rnd.uniform(-0.12, 0.1), 0.05), rot=(0, 0, rnd.uniform(-0.004, 0.004)))
            for y in (-4.1, -2.6, -1.1):
                m.box("t_wood_old", (sx_ + rnd.uniform(-0.03, 0.03), y + rnd.uniform(-0.02, 0.02), 0.256 + 0.088 * k), (1.28, 0.045, 0.038))
    for y in (2.4, 3.4):                                                          # the log deck: logs waiting on skids, bark on
        m.box("t_timber", (-4.6, y, 0.32), (4.6, 0.2, 0.24))
    for k, (x, r) in enumerate(((-6.3, 0.36), (-5.5, 0.4), (-4.65, 0.34), (-3.85, 0.42), (-5.9, 0.33), (-5.05, 0.36))):
        z = 0.44 + r if k < 4 else 1.08 + r
        _log(m, (x, 1.62 + 0.05 * (k % 3), z), (x, 4.15 + 0.06 * (k % 2), z), r, seed=10 + k, wander=0.01, taper=0.95)
    _heap(m, "t_sawdust", (0.3, -1.6, 0.2), 1.7, 1.25, 0.62, 5)                   # sawdust heaped under the saw's chute, and strewn about it
    _heap(m, "t_sawdust", (0.0, -0.2, 0.2), 1.2, 0.7, 0.10, 6)
    for k in range(8):                                                            # the slab pile: bark-backed offcuts thrown in a heap
        m.box("t_bark", (5.6 + 0.12 * (k % 3), 2.6 + 0.1 * (k % 2), 0.28 + 0.1 * k), (0.4, 2.6 - 0.15 * k, 0.09), rot=(0.05 * (k % 3 - 1), 0, 0.12 * (k % 4 - 1.5)))
    m.beam("t_wood_old", (6.75, 3.6, 0.2), (6.85, 3.75, 1.75), 0.05)              # a cant hook and a peavey against the post
    m.box("t_iron", (6.83, 3.72, 1.45), (0.03, 0.03, 0.4), rot=(0.5, 0, 0))
    m.beam("t_wood_old", (6.6, 3.7, 0.2), (6.7, 3.85, 1.6), 0.05)
    m.beam("t_wood_old", (6.3, -3.8, 0.2), (6.75, -3.8, 4.4), 0.06)              # a ladder against the corner post
    m.beam("t_wood_old", (6.3, -3.3, 0.2), (6.75, -3.3, 4.4), 0.06)
    for k in range(9):
        m.box("t_wood_old", (6.33 + 0.047 * k, -3.55, 0.55 + 0.44 * k), (0.04, 0.5, 0.04))
    _drum(m, "t_rust", (-5.6, -3.2, 0.2), 0.29, 0.88, sides=24)                   # an oil drum and a can beside the engine house
    m.cyl("t_red", (-5.05, -3.3, 0.2), 0.13, 0.3, sides=10)
    m.cyl("t_red", (-5.05, -3.3, 0.5), 0.13, 0.06, sides=10, r1=0.03)
    for x in (-2.3, 2.3):                                                         # lanterns on the middle posts
        m.box("t_iron", (x, -3.75, 3.2), (0.04, 0.3, 0.04))
        _lantern(m, (x, -3.62, 2.86), hung=True)
    m.box("t_corr_old", (-9.5, 0, 1.6), (4.0, 5.0, 3.2))                          # engine house
    m.box("t_timber", (-9.5, 0, 3.25), (4.2, 5.2, 0.12))
    m.box("t_wood_old", (-7.48, -1.2, 1.1), (0.05, 1.0, 2.0))                     # its plank door and a window
    m.box("t_iron", (-7.45, -0.8, 1.1), (0.03, 0.06, 0.2))
    m.box("t_trim", (-7.48, 1.1, 2.3), (0.05, 1.0, 0.8))
    m.box("t_glass", (-7.46, 1.1, 2.3), (0.03, 0.86, 0.66))
    m.cyl("t_iron", (-10.6, 1.2, 3.2), 0.25, 3.5, sides=10)                       # stack, with a rain cap
    m.cyl("t_iron", (-10.6, 1.2, 6.85), 0.42, 0.12, sides=10, r1=0.1)
    for a_ in (0, 120, 240):
        m.beam("t_iron", (-10.6 + 0.2 * math.cos(math.radians(a_)), 1.2 + 0.2 * math.sin(math.radians(a_)), 6.65),
               (-10.6 + 0.3 * math.cos(math.radians(a_)), 1.2 + 0.3 * math.sin(math.radians(a_)), 6.87), 0.025)
    return m.finish()


def _tube(m, mat, pts, r, sides=6, flat=1.0, closed=False):
    """A round (or flattened) rod bent along pts: hoops, bezels, sleeves. r is one radius or one for each point."""
    pts = [Vector(p) for p in pts]
    n = len(pts)
    rr = list(r) if hasattr(r, "__len__") else [r] * n
    up, rows = None, []
    for i, p in enumerate(pts):
        d = (pts[(i + 1) % n if closed else min(i + 1, n - 1)] - pts[(i - 1) % n if closed else max(i - 1, 0)]).normalized()
        up = (up - d * up.dot(d)) if up is not None else d.orthogonal()
        up.normalize()
        side = d.cross(up)
        rows.append([m.bm.verts.new(p + up * math.cos(math.tau * k / sides) * rr[i] * flat + side * math.sin(math.tau * k / sides) * rr[i]) for k in range(sides)])
    fs = set()
    if closed:                                                    # the last ring may be turned against the first: join it at the nearest corner
        turn = min(range(sides), key=lambda q: (rows[0][q].co - rows[-1][0].co).length)
        rows.append([rows[0][(k + turn) % sides] for k in range(sides)])
    sc, along = UVS.get(mat, 1.0), [0.0]
    for i in range(1, len(rows)):
        along.append(along[-1] + (pts[i % n] - pts[i - 1]).length / sc)
    girth = math.tau * max(rr) / sc
    for i, (a, b) in enumerate(zip(rows, rows[1:])):
        for k in range(sides):
            q = (k + 1) % sides
            f = m.bm.faces.new((a[k], a[q], b[q], b[k]))
            f.smooth = True
            m.own_uv[f] = {a[k]: (along[i], girth * k / sides), a[q]: (along[i], girth * (k + 1) / sides), b[q]: (along[i + 1], girth * (k + 1) / sides), b[k]: (along[i + 1], girth * k / sides)}
            fs.add(f)
    if not closed:
        fs |= {m.bm.faces.new(list(reversed(rows[0]))), m.bm.faces.new(rows[-1])}
    m._tag(fs, mat)


def _rag_rug(m, c, rx, ry, rings=12, seg=40):
    """An oval braided rug on the floor: one round braid beside the next (make_cloth_goods.py), B1984."""
    row = (ry / rings)
    core = rx - ry                                                # an oval braid starts as a straight one in the middle
    def at(r, a, z):
        return (c[0] + (core if math.cos(a) > 0 else -core) * min(1.0, abs(math.cos(a)) * 3) + r * math.cos(a), c[1] + r * math.sin(a), c[2] + z)
    lines = [[m.bm.verts.new(at(0.5 * k * row, math.tau * (i + 0.5) / seg, 0.014 if k % 2 else 0.008)) for i in range(seg)] for k in range(2 * rings + 1)]
    low = [m.bm.verts.new(at(ry, math.tau * (i + 0.5) / seg, 0.0)) for i in range(seg)]
    fs = set()
    for k in range(rings):
        reps = max(1, round((math.tau * (k + 0.5) * row + 4 * core) / (24.4 * row)))
        for h in (0, 1):
            a, b = lines[2 * k + h], lines[2 * k + h + 1]
            va, vb = 1 - (k + 0.5 * h) / rings, 1 - (k + 0.5 * h + 0.5) / rings
            for i in range(seg):
                j = (i + 1) % seg
                if k == 0 and h == 0 and (a[i].co - a[j].co).length < 1e-6 and core < 1e-6:
                    continue
                f = m.bm.faces.new((a[i], b[i], b[j], a[j]))
                f.smooth = True
                u0, u1 = reps * i / seg, reps * (i + 1) / seg
                m.own_uv[f] = {a[i]: (u0, va), b[i]: (u0, vb), b[j]: (u1, vb), a[j]: (u1, va)}
                fs.add(f)
    for i in range(seg):
        j = (i + 1) % seg
        f = m.bm.faces.new((lines[-1][i], low[i], low[j], lines[-1][j]))
        m.own_uv[f] = {lines[-1][i]: (reps * i / seg, 0.01), low[i]: (reps * i / seg, 0), low[j]: (reps * (i + 1) / seg, 0), lines[-1][j]: (reps * (i + 1) / seg, 0.01)}
        fs.add(f)
    fs.add(m.bm.faces.new(low))                                   # its underside, so the rug is a closed solid
    m._tag(fs, "t_rag_rug")


def _pelt(m, mat, at, w, h, seed=0, seg=36, rings=3, thick=0.012):
    """A small animal's skin: a body, four short legs and the stub of a tail, fur side out. at(x, y, lift) gives the
    point x across, y up the skin and lift off it."""
    import random
    rng = random.Random(seed)
    def edge(a):
        r = 1.0 / math.sqrt((math.cos(a) / (0.40 * w)) ** 2 + (math.sin(a) / (0.44 * h)) ** 2)
        for leg, far, wide in ((0.72, 0.30, 0.17), (math.pi - 0.72, 0.30, 0.17), (-0.80, 0.34, 0.19), (math.pi + 0.80, 0.34, 0.19), (-math.pi / 2, 0.22, 0.11), (math.pi / 2, 0.16, 0.22)):
            d = math.atan2(math.sin(a - leg), math.cos(a - leg))
            r *= 1 + far * math.exp(-(d / wide) ** 2)
        return r
    ang = [math.tau * (i + 0.5) / seg for i in range(seg)]
    rad = [edge(a) * rng.uniform(0.975, 1.03) for a in ang]
    xy = lambda i, t: (rad[i] * t * math.cos(ang[i]), rad[i] * t * math.sin(ang[i]))
    grid, pos = [], {}
    def vert(x, y, lift):
        v = m.bm.verts.new(at(x, y, lift))
        pos[v] = (x * 2.2 + seed * 0.37, y * 2.2)
        return v
    mid = vert(0, 0, thick * 1.6)
    for k in range(1, rings + 1):
        t = (k / rings) ** 0.8
        grid.append([vert(*xy(i, t), thick * (1.6 if k < rings - 1 else 1.3 if k < rings else 0.55)) for i in range(seg)])
    back = [vert(*xy(i, 0.985), 0.0) for i in range(seg)]
    hub = vert(0, 0, 0.0)
    fs = set()
    def face(*vs):
        f = m.bm.faces.new(vs)
        f.smooth = True
        m.own_uv[f] = {v: pos[v] for v in vs}
        fs.add(f)
    for i in range(seg):
        j = (i + 1) % seg
        face(mid, grid[0][i], grid[0][j])
        for a, b in zip(grid, grid[1:] + [back]):
            face(a[i], b[i], b[j], a[j])
        face(hub, back[j], back[i])
    m._tag(fs, mat)


def _cushion(m, mat, c, size, rot=None, slump=0.0, nu=14, nv=8):
    """A stuffed pillow or sack: thick in the middle, pinched along its seam, with pulled-out corners."""
    R = rot if rot is not None else Matrix.Identity(4)
    from mathutils import noise
    rows = []
    for j in range(1, nv):
        b = math.pi * (j / nv - 0.5)
        ring = []
        for i in range(nu):
            a = math.tau * i / nu
            e = lambda q, p: math.copysign(abs(q) ** p, q)
            x, y, z = e(math.cos(b), 0.55) * e(math.cos(a), 0.5), e(math.cos(b), 0.55) * e(math.sin(a), 0.5), e(math.sin(b), 1.25)
            z *= 1 - 0.45 * (x * x * y * y)
            d = 1 + 0.06 * noise.noise(Vector((x * 2.1, y * 2.1, z * 2.1 + size[0] * 31)))
            z -= slump * (1 - z) * 0.2 * (x * x)
            ring.append(m.bm.verts.new((Matrix.Translation(Vector(c)) @ R) @ Vector((x * size[0] / 2 * d, y * size[1] / 2 * d, z * size[2] / 2 * d))))
        rows.append(ring)
    lo = m.bm.verts.new((Matrix.Translation(Vector(c)) @ R) @ Vector((0, 0, -size[2] / 2)))
    hi = m.bm.verts.new((Matrix.Translation(Vector(c)) @ R) @ Vector((0, 0, size[2] / 2)))
    fs = set()
    for i in range(nu):
        j = (i + 1) % nu
        fs |= {m.bm.faces.new((lo, rows[0][j], rows[0][i])), m.bm.faces.new((hi, rows[-1][i], rows[-1][j]))}
        for a, b in zip(rows, rows[1:]):
            fs.add(m.bm.faces.new((a[i], a[j], b[j], b[i])))
    for f in fs:
        f.smooth = True
    m._tag(fs, mat)


def _hung_coat(m, mat, peg, yaw, long=1.05, wide=0.44, seed=0):
    """A coat hanging from a peg by its collar: shoulders fall away from it, the body drops in folds that open toward the
    hem, and the sleeves hang at its sides. peg is the point on the peg; yaw turns its back to the wall (+y)."""
    from mathutils import noise
    M = Matrix.Translation(Vector(peg)) @ Matrix.Rotation(yaw, 4, 'Z')
    n = 28
    sect = ((0.00, 0.060, 0.045, 0), (-0.05, 0.075, 0.055, 0), (-0.075, 0.13, 0.060, 0), (-0.12, wide * 0.43, 0.066, 0.02), (-0.22, wide * 0.44, 0.072, 0.07),
            (-0.42, wide * 0.43, 0.072, 0.13), (-0.66, wide * 0.46, 0.078, 0.20), (-0.86, wide * 0.50, 0.086, 0.27), (-1.0, wide * 0.53, 0.094, 0.32))
    rows = []
    for z, rx, ry, fold in sect:
        ring = []
        for i in range(n):
            a = math.tau * i / n
            w = math.sin(a * 7 + seed * 1.7 + 1.5 * noise.noise(Vector((math.cos(a) * 1.3, math.sin(a) * 1.3, z * 0.9 + seed * 5.1))))
            k = 1 + fold * w
            e = math.copysign(abs(math.sin(a)) ** 0.75, math.sin(a))
            ring.append(m.bm.verts.new(M @ Vector((rx * math.cos(a) * (1 + fold * 0.15 * w), ry * e * k - 0.012 * (1 + z), z * long + 0.012 * math.cos(a * 2 + seed) * (z < -0.9)))))
        rows.append(ring)
    fs = {m.bm.faces.new(rows[0]), m.bm.faces.new(list(reversed(rows[-1])))}
    for a, b in zip(rows, rows[1:]):
        for i in range(n):
            j = (i + 1) % n
            f = m.bm.faces.new((a[i], b[i], b[j], a[j]))
            f.smooth = True
            k = rows.index(a)
            m.own_uv[f] = {v: (1.2 * (i + d) / n, -sect[k + e][0] * long) for v, d, e in ((a[i], 0, 0), (b[i], 0, 1), (b[j], 1, 1), (a[j], 1, 0))}
            fs.add(f)
    m._tag(fs, mat)
    for s in (-1, 1):                                                                 # sleeves, a little bent at the elbow
        x0 = s * wide * 0.37
        pts = [(x0, 0, -0.10 * long), (x0 + s * 0.055, -0.005, -0.20 * long), (x0 + s * 0.085, -0.016, -0.38 * long), (x0 + s * 0.082, -0.036, -0.55 * long), (x0 + s * 0.07, -0.05, -0.64 * long)]
        _tube(m, mat, [M @ Vector(p) for p in pts], (0.050, 0.062, 0.058, 0.055, 0.060), sides=10, flat=0.85)
    p = [M @ Vector((0.018 * math.sin(k * 1.3 + seed), -(0.066 + 0.010 * k) - 0.004, (-0.13 - 0.17 * k) * long)) for k in range(5)]
    for q in p:                                                                       # buttons down the front
        m.cyl("t_iron", q, 0.011, 0.012, sides=8, rot=Matrix.Rotation(yaw, 4, 'Z') @ Matrix.Rotation(math.radians(90), 4, 'X'))
    _tube(m, mat, [M @ Vector((0.075 * math.cos(a), 0.058 * math.sin(a), -0.035 + 0.008 * math.sin(a))) for a in [math.tau * k / 12 for k in range(12)]], 0.017, sides=6, closed=True)   # the collar, turned down


def _round_lining(m, mat, c, r0, r1, z0, z1, gap=None, seg=72, turns=None):
    """A round room's lining in one smooth piece, its picture running on around it: from r0 (the face you see) out to r1.
    gap = (angle, half width in radians) leaves the doorway."""
    a0, a1 = (gap[0] + gap[1], gap[0] + math.tau - gap[1]) if gap else (0.0, math.tau)
    sc = UVS.get(mat, 1.0)
    turns = turns or (max(1, round(math.tau * r0 / sc)) if gap is None else math.tau * r0 / sc)
    col = []
    for i in range(seg + 1):
        a = a0 + (a1 - a0) * i / seg
        u = -turns * a / math.tau
        ring = [(r0, z0, z0 / sc), (r0, z1, z1 / sc), (r1, z1, (z1 + r1 - r0) / sc), (r1, z0, (z0 - r1 + r0) / sc)]
        col.append(([m.bm.verts.new((c[0] + r * math.cos(a), c[1] + r * math.sin(a), z)) for r, z, _ in ring], [(u, v) for _, _, v in ring]))
    fs = set()
    for (a, ua), (b, ub) in zip(col, col[1:]):
        for k in range(4):
            q = (k + 1) % 4
            if k == 2:
                continue                                          # the back lies against the wall
            f = m.bm.faces.new((a[k], a[q], b[q], b[k]))
            f.smooth = k == 0
            m.own_uv[f] = {a[k]: ua[k], a[q]: ua[q], b[q]: ub[q], b[k]: ub[k]}
            fs.add(f)
    if gap:
        for (v, uv_), flip in ((col[0], False), (col[-1], True)):
            f = m.bm.faces.new(v if flip else v[::-1])
            m.own_uv[f] = {v[0]: uv_[0], v[1]: uv_[1], v[2]: (uv_[1][0] + (r1 - r0) / sc, uv_[1][1]), v[3]: (uv_[0][0] + (r1 - r0) / sc, uv_[0][1])}
            fs.add(f)
        for (a, ua), (b, ub) in zip(col, col[1:]):                 # closed behind, so its faces turn the right way
            f = m.bm.faces.new((a[2], a[3], b[3], b[2]))
            fs.add(f)
    m._tag(fs, mat)


def _cask(m, c, r, h, mat="t_wood_old", sides=24):
    """A standing barrel: staves that swell to the middle, a head set down inside the chime, four iron hoops."""
    sc = UVS.get(mat, 1.0)
    prof = [(0.84, 0.0), (0.90, 0.10), (0.97, 0.28), (1.0, 0.5), (0.97, 0.72), (0.90, 0.90), (0.84, 1.0), (0.77, 1.0), (0.77, 0.955)]
    rows = [[m.bm.verts.new((c[0] + r * k * math.cos(math.tau * i / sides), c[1] + r * k * math.sin(math.tau * i / sides), c[2] + h * z)) for i in range(sides)] for k, z in prof]
    fs = {m.bm.faces.new(rows[0][::-1]), m.bm.faces.new(rows[-1])}
    for n, (a, b) in enumerate(zip(rows, rows[1:])):
        for i in range(sides):
            j = (i + 1) % sides
            f = m.bm.faces.new((a[i], a[j], b[j], b[i]))
            f.smooth = n < 6
            u0, u1, v0, v1 = h * prof[n][1] / sc, h * prof[n + 1][1] / sc + (0.03 if n > 5 else 0), math.tau * r * i / sides / sc, math.tau * r * (i + 1) / sides / sc
            m.own_uv[f] = {a[i]: (u0, v0), a[j]: (u0, v1), b[j]: (u1, v1), b[i]: (u1, v0)}
            fs.add(f)
    m._tag(fs, mat)
    for z, k in ((0.03, 0.875), (0.25, 0.975), (0.70, 0.985), (0.92, 0.905)):
        m.cyl("t_iron", (c[0], c[1], c[2] + h * z), r * k + 0.006, 0.045 * h / 0.6, sides=sides, r1=r * (k + (0.03 if z < 0.5 else -0.03)) + 0.006, cap=False, smooth=True)


# Painted capitals as strokes: each group is one line of the brush, from x, y to x, y in quarters
_STROKES = {"A": "0024 2440 1232", "B": "0004 0434 3432 3202 3241 4100 ", "C": "4334 3414 1403 0301 0110 1030 3041", "D": "0004 0424 2442 4220 2000", "E": "4404 0400 0040 0232",
            "G": "4334 3414 1403 0301 0110 1030 3041 4142 4222", "H": "0004 4044 0242", "I": "2024", "J": "3431 3120 2010 1001", "K": "0004 4402 1340", "L": "0400 0040", "M": "0004 0422 2244 4440",
            "N": "0004 0440 4044", "O": "1030 3041 4143 4334 3414 1403 0301 0110", "P": "0004 0434 3443 4332 3202", "R": "0004 0434 3443 4332 3202 2240", "S": "4334 3414 1403 0312 1232 3241 4130 3010 1001",
            "T": "0444 2420", "U": "0401 0110 1030 3041 4144", "V": "0420 2044", "W": "0410 1023 2330 3044", "0": "1030 3041 4143 4334 3414 1403 0301 0110", "1": "1324 2420", "2": "0314 1434 3443 4342 4200 0040",
            "3": "0444 4422 2232 3241 4130 3010 1001", "4": "3034 3401 0141", "5": "4404 0402 0232 3241 4130 3000", "6": "3403 0301 0110 1030 3041 4132 3202", "7": "0444 4410", "8": "1232 3243 4334 3414 1403 0312 1201 0110 1030 3041 4132", "9": "4232 3212 1203 0314 1434 3443 4341 4120", ":": "2122 2324"}


def _letters(m, mat, text, x, y, z, h, w=None):
    """Text in strokes on a wall that faces -y: starts at x, stands on z, h tall. Returns where it ends."""
    w = w or h * 0.62
    for ch in text:
        for a in _STROKES.get(ch, "").split():
            x0, z0, x1, z1 = (int(q) / 4 for q in a)
            m.beam(mat, (x + w * x0, y, z + h * z0), (x + w * x1, y, z + h * z1), h * 0.11, 0.003)
        x += w * (0.75 if ch in ": I1" else 1.0) + h * 0.2
    return x


def _lantern(m, c, hung=False, size=1.0, turn=0.0):
    """A lit barn lantern standing at c (B1984: they were plain glowing tubes): oil tank, burner, glass globe with the flame's
    light in it, two guard wires, chimney with its cap, and the bail handle, up when it hangs. 0.33 m high at size 1."""
    at, c, had = Vector(c), Vector((0, 0, 0)), set(m.bm.verts)
    _round(m, "t_iron", c, [(0.075, 0.0), (0.082, 0.012), (0.082, 0.05), (0.055, 0.066), (0.036, 0.072), (0.036, 0.088), (0.05, 0.094)], 14, base="t_iron", lid="t_iron")
    _round(m, "lamp_bulb", c + Vector((0, 0, 0.094)), [(0.036, 0.0), (0.056, 0.03), (0.058, 0.06), (0.046, 0.10), (0.034, 0.118)], 14, lid="lamp_bulb")
    _round(m, "t_iron", c + Vector((0, 0, 0.21)), [(0.046, 0.0), (0.05, 0.012), (0.032, 0.022), (0.032, 0.046), (0.05, 0.052), (0.03, 0.072)], 14, base="t_iron", lid="t_iron")
    for sx in (-1, 1):                                                            # side tubes, and wires around the globe
        pts = [(0.078, 0.04), (0.092, 0.08), (0.092, 0.17), (0.07, 0.215), (0.04, 0.226)]
        for (a, za), (b, zb) in zip(pts, pts[1:]):
            m.beam("t_iron", c + Vector((sx * a, 0, za)), c + Vector((sx * b, 0, zb)), 0.011)
        for (a, za), (b, zb) in zip([(0.05, 0.094), (0.063, 0.14), (0.05, 0.2)], [(0.063, 0.14), (0.05, 0.2), (0.045, 0.212)]):
            m.beam("t_iron", c + Vector((0, sx * a, za)), c + Vector((0, sx * b, zb)), 0.004)
    arc = [(0.092 * math.cos(t), 0.11 * math.sin(t)) for t in [math.pi * k / 8 for k in range(9)]]
    for (a, u), (b, w) in zip(arc, arc[1:]):
        q = (lambda a_, u_: Vector((a_, 0, 0.17 + u_ * 1.45))) if hung else (lambda a_, u_: Vector((a_, 0.09 * u_ / 0.11, 0.17 - 0.07 * u_ / 0.11)))
        m.beam("t_iron", c + q(a, u), c + q(b, w), 0.005)
    bmesh.ops.transform(m.bm, matrix=Matrix.Translation(at) @ Matrix.Rotation(turn, 4, 'Z') @ Matrix.Scale(size, 4), verts=[v for v in m.bm.verts if v not in had])


def _rope_coil(m, c, r_in, r_out, r=0.016, layers=3, turns=5):
    """Rope coiled down on the floor, lap beside lap and layer on layer."""
    pts = []
    for L in range(layers):
        n = turns * 18
        for i in range(n):
            t = i / n
            rr = r_in + (r_out - r_in) * (t if L % 2 == 0 else 1 - t) - 0.15 * r * L
            a = math.tau * (turns * (t + L)) + 0.4
            pts.append((c[0] + rr * math.cos(a), c[1] + rr * math.sin(a), c[2] + r + 1.75 * r * L + 0.15 * r * math.sin(3 * a)))
    m.rope(pts, r, sides=6)


def c_hutsnow():
    """Snow for the Trapper's Cabin (B1984: its roofs were bare in the deepest snow of the map): laid over c_mountainhut's two roofs,
    melted around the chimney, with icicles. Stands at the cabin's own place and turn; nothing solid."""
    m = Mesh("HutSnow")
    rn, rs, hy = 3.72, 3.0, 4.0
    tl, half = math.atan2(rs, rn), math.hypot(rn, rs) + 0.06
    def over(u, v):
        t = v - half
        return Vector((u, t * math.cos(tl), hy + rs + 0.10 - abs(t) * math.sin(tl))), Vector((0, (1 if t > 0 else -1) * math.sin(tl) * min(1, abs(t) / 0.3), math.cos(tl))).normalized()
    _snowsheet(m, over, 9.3, 2 * half, 0.30, 61, [(3.0, half + 2.0 / math.cos(tl), 1.25)])
    ps = math.radians(12)
    _snowsheet(m, lambda u, v: (Vector((u, -5.58 + v, 4.02 + (-5.58 + v + 4.25) * math.tan(ps))), Vector((0, -math.sin(ps), math.cos(ps)))), 8.66, 2.45, 0.22, 62)
    _icicles(m, (-4.5, rn + 0.08, hy + 0.03), (4.5, rn + 0.08, hy + 0.03), 63)
    _icicles(m, (-4.2, -5.60, 3.66), (4.2, -5.60, 3.66), 64)
    for k, x in enumerate((-4.3, 4.3)):                                          # drifts against the end walls
        _blob(m, "t_snow_pack", (x * 1.06, 0.4, -0.1), (0.9, 2.9, 0.62), 65 + k, sub=3, rough=0.2, freq=1.1)
    return m.finish()


def c_mountainhut():
    """A log cabin for the hills and the range: round logs notched at the corners with their ends showing, on a stone
    footing, a slate roof, a stone chimney, shuttered windows, and a porch under its own shed roof up three steps.
    You can walk in (user, Dec 25: "Trappers Cabin can't be entered - all landmarks should be enterable"; B1437): the
    plank door stands open against the wall, and inside are a plank floor and ceiling, a stone fireplace with embers
    under the chimney, a bunk with a wool blanket and a fur, a table and stools, a shelf of tins and jars, pelts and
    traps on the wall and a lantern. The cabin keeps its mesh collider, so the walls, door gap and steps are what you
    walk on and bump into."""
    m = Mesh("MountainHut")
    F = 1.26                                                                      # the floor's top
    m.box("t_stone", (0, 0, 0.6), (8.4, 6.4, 1.2))                                # stone footing on the slope
    m.box("t_wood", (0, 0, F - 0.03), (7.5, 5.5, 0.06))                           # plank floor
    for k in range(9):                                                            # its board joints
        m.box("t_wood_old", (-3.3 + k * 0.82, 0, F + 0.001), (0.012, 5.5, 0.004))
    DX, DT = 0.8, 3.45                                                            # door half width and its top
    # the chinked walls behind the logs, 0.2 m thick, with the door gap in the front one
    for sy in (-1, 1):
        if sy < 0:
            for sx in (-1, 1):
                m.box("t_wood_old", (sx * (DX + 3.75) / 2, sy * 2.75, (F + 4.0) / 2), (3.75 - DX, 0.2, 4.0 - F))
            m.box("t_wood_old", (0, -2.75, (DT + 4.0) / 2), (2 * DX, 0.2, 4.0 - DT))
        else:
            m.box("t_wood_old", (0, 2.75, (F + 4.0) / 2), (7.7, 0.2, 4.0 - F))
    for sx in (-1, 1):
        m.box("t_wood_old", (sx * 3.75, 0, (F + 4.0) / 2), (0.2, 5.7, 4.0 - F))
    rx_, ry_ = Matrix.Rotation(math.radians(90), 4, 'Y'), Matrix.Rotation(math.radians(-90), 4, 'X')
    wall_log = lambda a, b, n: _log(m, a, b, 0.152, seed=n, mat="t_wood_old", sides=10, taper=0.96, wander=0.008, rough=0.03)      # peeled, weathered, ends showing their rings
    for k in range(10):                                                           # round logs, crossing at the corners
        z_ = 1.35 + 0.28 * k
        for sy in (-1, 1):
            zz = z_ + (0.14 if k % 2 else 0)
            if sy < 0 and zz - 0.15 < DT:                                         # logs below the lintel stop at the door
                wall_log((-4.3, -2.85, zz), (-DX, -2.85, zz), k)
                wall_log((4.3, -2.85, zz), (DX, -2.85, zz), k + 20)
            else:
                wall_log((-4.3, sy * 2.85, zz), (4.3, sy * 2.85, zz), k + (40 if sy < 0 else 60))
        for sx in (-1, 1):
            zz = z_ + (0 if k % 2 else 0.14)
            wall_log((sx * 3.85, -3.3, zz), (sx * 3.85, 3.3, zz), k + (80 if sx < 0 else 100))
    m.box("t_wood_old", (0, 0, 4.26), (7.9, 5.9, 0.6))                            # the walls go up to the roof: sky showed between gable and shingles
    _prism(m, "t_wood_old", (0, 0, 4.56), 7.9, 5.9, 2.39)                         # boarded gables (B1984), under lapped shingle courses on rafters
    rn_, rs_, hy = 3.72, 3.0, 4.0
    tl_ = math.atan2(rs_, rn_)
    for sy in (-1, 1):
        for k in range(11):
            f = (k + 0.5) / 11
            m.box("t_roof_slate", (0, sy * rn_ * (1 - f), hy + rs_ * f + 0.05), (9.2, math.hypot(rn_, rs_) / 11 + 0.08, 0.04), rot=(-sy * (tl_ - 0.055), 0, 0))
        m.box("t_wood_old", (0, sy * rn_ * 0.5, hy + rs_ * 0.5 - 0.01), (9.0, math.hypot(rn_, rs_), 0.03), rot=(-sy * tl_, 0, 0))    # the boards the shingles are nailed to
        for k in range(10):                                                       # pole rafters showing at the eaves
            x = -4.3 + 8.6 * k / 9
            m.beam("t_timber", (x, sy * (rn_ - 0.06), hy - 0.02), (x, sy * 2.6, hy + rs_ * (1 - 2.6 / rn_) - 0.09), 0.1, 0.12)
        for sx in (-1, 1):
            m.beam("t_timber", (sx * 4.62, sy * (rn_ + 0.02), hy + 0.0), (sx * 4.62, 0, hy + rs_ + 0.02), 0.06, 0.2)
    m.box("t_roof_slate", (0, -0.13, hy + rs_ + 0.045), (9.22, 0.3, 0.035), rot=(tl_, 0, 0))
    m.box("t_roof_slate", (0, 0.13, hy + rs_ + 0.045), (9.22, 0.3, 0.035), rot=(-tl_, 0, 0))
    m.box("t_wood", (0, 0, 3.97), (7.3, 5.3, 0.05))                               # plank ceiling
    for x in (-2.4, 0, 2.4):                                                      # and the beams under it
        m.box("t_wood_old", (x, 0, 3.84), (0.22, 5.3, 0.22))
    m.box("t_stone", (3.0, 2.0, 5.2), (0.9, 0.9, 3.6))                            # chimney
    m.box("t_stone", (3.0, 2.0, 7.05), (1.05, 1.05, 0.15))                        # its cap
    # door frame: posts, lintel, and the plank door standing open inward against the wall
    for sx in (-1, 1):
        m.box("t_timber", (sx * (DX + 0.06), -2.9, (F + DT) / 2), (0.12, 0.3, DT - F))
    m.box("t_timber", (0, -2.9, DT + 0.07), (2 * DX + 0.3, 0.3, 0.14))
    m.box("t_wood", (DX + 0.1, -2.1, F + 1.0), (0.07, 1.25, 1.98))
    m.box("t_iron", (DX + 0.15, -1.6, F + 1.0), (0.03, 0.08, 0.08))               # latch
    for x in (-2.4, 2.4):
        m.box("t_glass", (x, -3.06, 2.8), (1.0, 0.1, 0.8))
        m.box("t_timber", (x, -3.1, 2.35), (1.2, 0.16, 0.1))                      # sill
        for dz in (-0.44, 0.44):                                                  # a frame of hewn timber, sash bars, and shutters of three boards on two ledges
            m.box("t_timber", (x, -3.13, 2.8 + dz), (1.16, 0.12, 0.1))
        for dx in (-0.53, 0.53):
            m.box("t_timber", (x + dx, -3.125, 2.8), (0.1, 0.1, 0.98))
        m.box("t_timber", (x, -3.12, 2.8), (0.04, 0.05, 0.8))
        m.box("t_timber", (x, -3.12, 2.8), (1.0, 0.045, 0.04))
        for sx in (-1, 1):
            for q in range(3):
                m.box("t_wood_old", (x + sx * (0.66 + 0.15 * q), -3.14, 2.8), (0.142, 0.04, 0.96))
            for dz in (-0.3, 0.3):
                m.box("t_timber", (x + sx * 0.81, -3.17, 2.8 + dz), (0.42, 0.025, 0.09))
        m.box("t_glass", (x, -2.62, 2.8), (1.0, 0.04, 0.8))                       # the same panes from inside
        m.box("t_timber", (x, -2.58, 2.35), (1.2, 0.12, 0.06))
    # porch, level with the floor, and steps down from it with rises of 0.21 m: well under the 0.35 m a walker's
    # body steps up, which a real CharacterController (skin width included) did not manage at 0.32 m (user, Dec 25:
    # "can't enter trapper's cabin"). The last ones meet ground that falls away.
    for k in range(40):                                                           # porch planks, laid front to back
        m.box("t_wood" if (k * 7) % 5 else "t_wood_old", (-3.9 + 0.2 * k, -4.2 - 0.01 * ((k * 3) % 4), F - 0.05), (0.19, 2.2, 0.1))
    m.box("t_timber", (0, -5.24, F - 0.14), (8.0, 0.1, 0.16))
    m.box("t_stone", (0, -4.15, (F - 0.15 - 1.5) / 2), (7.7, 2.0, F - 0.15 + 1.5))   # on stone, not on air (B1688)
    for k in range(8):
        top = F - 0.21 * (k + 1)
        m.box("t_wood_old", (0, -5.45 - 0.3 * k, (top - 1.5) / 2), (3.0, 0.32, top + 1.5))
    m.box("t_wood", (-2.6, -4.6, F + 0.38), (1.8, 0.4, 0.1))                      # bench
    seats_along(-3.3, -4.6, -1.9, -4.6, F + 0.43, 0.0, -1.0, 0.4, 0.43, back=False)   # B1444
    for x in (-3.4, -1.8):
        m.box("t_wood", (x, -4.6, F + 0.18), (0.08, 0.35, 0.36))
    for x in (-3.8, 3.8):
        _log(m, (x, -5.2, F - 0.02), (x, -5.2, 3.58), 0.125, seed=int(x * 3) + 50, mat="t_wood_old", sides=10, taper=0.94, wander=0.01, rough=0.03)   # porch posts: peeled logs with braces
        m.beam("t_timber", (x, -5.2, 2.95), (x - math.copysign(0.62, x), -5.2, 3.58), 0.09)
    m.box("t_timber", (0, -5.2, 3.65), (8.2, 0.22, 0.2))                          # the beam they carry
    ps = math.radians(12)
    pz = lambda y: 3.95 + (y + 4.25) * math.tan(ps)                               # the porch's shed roof: courses on boards on pole rafters
    for k in range(8):
        y = -5.52 + 2.56 * (k + 0.5) / 8
        m.box("t_roof_slate", (0, y, pz(y) + 0.05), (8.6, 0.40, 0.035), rot=(ps - 0.06, 0, 0))
    m.box("t_wood_old", (0, -4.25, 3.95), (8.5, 2.6, 0.03), rot=(ps, 0, 0))
    for k in range(9):
        x = -4.1 + 8.2 * k / 8
        m.beam("t_timber", (x, -5.5, pz(-5.5) - 0.07), (x, -3.0, pz(-3.0) - 0.07), 0.09, 0.1)
    _log(m, (3.0, -4.0, F - 0.01), (3.0, -4.0, F + 0.62), 0.27, seed=9, mat="t_bark", sides=14, taper=0.96, wander=0.01, rough=0.06)   # a chopping block and split wood
    for y, z in ((-3.6, 0.08), (-3.76, 0.08), (-3.92, 0.08), (-3.68, 0.22), (-3.84, 0.22)):
        m.cyl("t_wood_old", (1.7, y, F + z), 0.08, 0.9, sides=6, rot=rx_)
    # --- inside
    # the walls show their logs inside too: half-round logs on light chinking, cut round the door and the windows
    for (ax, fixed, a0, a1) in (("x", -2.65, -3.65, 3.65), ("x", 2.65, -3.65, 3.65), ("y", -3.65, -2.65, 2.65), ("y", 3.65, -2.65, 2.65)):
        inward = -1 if fixed > 0 else 1
        if ax == "x":
            # in the front wall the chinking stops at the door: in one piece it closed the doorway (B1642)
            if fixed < 0:
                for sx in (-1, 1):
                    m.box("t_plaster", (sx * (DX + 3.65) / 2, fixed + inward * 0.006, (F + 3.73) / 2), (3.65 - DX, 0.01, 3.73 - F))
                m.box("t_plaster", (0, fixed + inward * 0.006, (DT + 3.73) / 2), (2 * DX, 0.01, 3.73 - DT))
            else:
                m.box("t_plaster", (0, fixed + inward * 0.006, (F + 3.73) / 2), (7.3, 0.01, 3.73 - F))
        else:
            m.box("t_plaster", (fixed + inward * 0.006, 0, (F + 3.73) / 2), (0.01, 5.3, 3.73 - F))
        for k in range(9):
            zc = F + 0.15 + 0.27 * k
            cuts = []
            if ax == "x" and fixed < 0:
                if zc - 0.13 < DT:
                    cuts.append((-DX - 0.12, DX + 0.12))
                for wx in (-2.4, 2.4):
                    if 2.3 < zc + 0.13 and zc - 0.13 < 3.25:
                        cuts.append((wx - 0.62, wx + 0.62))
            runs, at = [], a0
            for c0, c1 in sorted(cuts):
                if c0 > at:
                    runs.append((at, c0))
                at = max(at, c1)
            if at < a1:
                runs.append((at, a1))
            for r0, r1 in runs:
                if r1 - r0 < 0.1:
                    continue
                if ax == "x":
                    m.cyl("t_wood_old", (r0, fixed + inward * 0.02, zc), 0.13, r1 - r0, sides=8, rot=rx_)
                else:
                    m.cyl("t_wood_old", (fixed + inward * 0.02, r0, zc), 0.13, r1 - r0, sides=8, rot=ry_)
    for sx in (-1, 1):                                                            # the bunk's corner posts
        for sy in (-1, 1):
            m.box("t_wood_old", (-2.4 + sx * 1.0, 2.1 + sy * 0.45, F + 0.48), (0.1, 0.1, 0.96))
    for k in range(2):                                                            # snowshoes on the wall by the door: bent ash frames laced with rawhide
        sx_, sz_ = -1.3 - 0.45 * k, F + 1.5
        shoe = [(sx_ + 0.145 * math.sin(a) * (1.0 if math.cos(a) > 0 else 1.0 - 0.75 * math.cos(a) ** 2), -2.475, sz_ + (0.30 if math.cos(a) > 0 else 0.46) * math.cos(a)) for a in [math.tau * i / 22 for i in range(22)]]
        _tube(m, "t_wood", shoe, 0.012, sides=6, closed=True)
        _tube(m, "t_wood", [(sx_, -2.475, sz_ - 0.45), (sx_, -2.475, sz_ - 0.66)], 0.012, sides=6)          # its tail
        for z_, w_ in ((0.14, 0.126), (-0.13, 0.126)):
            m.beam("t_wood", (sx_ - w_, -2.475, sz_ + z_), (sx_ + w_, -2.475, sz_ + z_), 0.018)
        for d_ in range(-3, 4):
            for t_ in (-1, 1):
                x0_, x1_ = d_ * 0.036, d_ * 0.036 + t_ * 0.07
                m.beam("t_rope", (sx_ + max(-0.13, min(0.13, x0_)), -2.475, sz_ - 0.13), (sx_ + max(-0.13, min(0.13, x1_)), -2.475, sz_ + 0.14), 0.005)
        m.cyl("t_iron", (sx_, -2.5, sz_ + 0.27), 0.008, 0.06, sides=6, rot=Matrix.Rotation(math.radians(-90), 4, 'X'))
    # fireplace under the chimney, in the back right corner: a stone breast with a dark firebox, logs and embers
    m.box("t_stone", (3.0, 2.25, (F + 3.84) / 2), (1.5, 0.8, 3.84 - F))
    m.box("c_dark", (3.0, 1.84, F + 0.45), (0.8, 0.04, 0.7))
    m.box("t_stone", (3.0, 1.5, F + 0.06), (1.7, 0.7, 0.12))                      # hearth stone
    m.box("t_wood_old", (3.0, 1.8, F + 1.05), (1.7, 0.22, 0.1))                     # mantel
    for k, x in enumerate((-0.2, 0.15)):
        m.cyl("t_wood_old", (3.0 + x - 0.25, 1.74, F + 0.2 + 0.1 * k), 0.07, 0.5, sides=6, rot=rx_)
    m.box("g_embers", (3.0, 1.74, F + 0.14), (0.6, 0.18, 0.04))
    m.cyl("t_iron", (2.55, 1.6, F + 0.12), 0.16, 0.18, sides=10)                  # a kettle on the hearth
    m.cyl("t_iron", (3.6, 1.8, F + 1.15), 0.05, 0.12, sides=8)                    # tins on the mantel
    m.cyl("t_rust", (3.35, 1.8, F + 1.15), 0.05, 0.14, sides=8)
    # bunk along the back wall, left: frame, straw tick, wool blanket, a fur at its foot
    m.box("t_wood", (-2.4, 2.1, F + 0.25), (2.1, 1.0, 0.5))
    _cushion(m, "t_canvas", (-2.4, 2.1, F + 0.57), (2.06, 0.98, 0.20), nu=20)        # a straw tick in its canvas cover
    from mathutils import noise
    def spread(u, v):                                                             # the wool blanket: over the tick, tucked at the wall, hanging down the open side
        x = -1.50 - 1.33 * u
        fall = max(0.0, v - 0.70) / 0.30
        y = 2.56 - 1.0 * min(1.0, v / 0.70) - 0.035 * min(1, fall * 4)
        z = F + 0.685 + 0.018 * noise.noise(Vector((x * 4, y * 5, 1.0))) - 0.08 * max(0.0, abs(y - 2.1) - 0.36) / 0.14 * (fall == 0) - (0.08 + 0.30 * fall) * (fall > 0)
        return (x, y - 0.018 * math.sin(x * 17 + 2 * noise.noise(Vector((x * 2, 3.0, 0)))) * fall, z + 0.012 * math.sin(x * 5) * fall)
    _cloth(m, ["t_weave_red", "t_weave_dark", "t_weave_red", "g_cream", "t_weave_red", "t_weave_red", "t_weave_red", "t_weave_red", "t_weave_red", "t_weave_red"], spread, 2, 14, thick=0.014)
    _cushion(m, "t_linen", (-3.13, 2.1, F + 0.74), (0.42, 0.74, 0.17), rot=Matrix.Rotation(math.radians(6), 4, 'Y'))      # pillow
    _pelt(m, "t_fur_brown", lambda x, y, h: (-2.15 + x, 2.08 + y, F + 0.70 + 0.5 * h - 0.05 * max(0.0, abs(y) - 0.3) / 0.15), 0.92, 0.98, seed=4)          # a pelt thrown over it
    # table and two stools, left of the door
    m.box("t_wood", (-2.3, -0.9, F + 0.74), (1.3, 0.8, 0.06))
    for sx in (-1, 1):
        for sy in (-1, 1):
            m.box("t_wood_old", (-2.3 + sx * 0.55, -0.9 + sy * 0.32, F + 0.36), (0.07, 0.07, 0.72))
    for x, y in ((-2.3, -0.2), (-1.4, -1.0)):
        m.cyl("t_wood", (x, y, F + 0.42), 0.18, 0.05, sides=10)
        seat_at(x, y, F + 0.47, -2.3 - x, -0.9 - y, 0.36, 0.36, 0.47, back=False)      # B1444: a stool by the table
        for a in (0, 2.1, 4.2):
            m.cyl("t_wood_old", (x + 0.11 * math.cos(a), y + 0.11 * math.sin(a), F), 0.025, 0.42, sides=5)
    m.cyl("t_iron", (-2.0, -0.8, F + 0.77), 0.06, 0.1, sides=8)                   # a tin cup
    _lantern(m, (-2.6, -1.0, F + 0.77))                                           # the lantern, lit
    # shelf on the left wall with tins and jars, pegs with a coat and snowshoes
    m.box("t_wood", (-3.5, 0.6, F + 1.5), (0.3, 1.6, 0.04))
    for k in range(5):
        m.cyl(("t_rust", "t_glass", "t_iron", "t_pane", "t_rust")[k], (-3.5, 0.0 + 0.3 * k, F + 1.52), 0.06, 0.16 + 0.03 * (k % 2), sides=8)
    m.box("t_wood", (-3.5, 0.6, F + 1.05), (0.3, 1.6, 0.04))
    _cushion(m, "g_cream", (-3.5, 0.25, F + 1.19), (0.20, 0.30, 0.25))              # a sack of flour, its neck tied
    m.cyl("g_cream", (-3.5, 0.25, F + 1.29), 0.035, 0.09, sides=10, r1=0.05)
    m.rope([(-3.5 + 0.038 * math.cos(a), 0.25 + 0.038 * math.sin(a), F + 1.315) for a in [math.tau * k / 10 for k in range(11)]], 0.005, sides=5)
    for k, (y_, r_, h_) in enumerate(((0.58, 0.06, 0.13), (0.76, 0.07, 0.11), (1.02, 0.055, 0.17), (1.2, 0.055, 0.17))):   # crocks and jars beside it
        m.cyl("t_pane" if k > 1 else "g_cream", (-3.5, y_, F + 1.07), r_, h_, sides=14)
        m.cyl("t_wood", (-3.5, y_, F + 1.07 + h_), r_ * 0.9, 0.02, sides=14)
    _hung_coat(m, "t_weave_dark", (-3.42, -1.9, F + 1.74), math.radians(90), long=1.0, wide=0.5, seed=2)                   # a wool coat on a peg
    m.cyl("t_timber", (-3.53, -1.9, F + 1.75), 0.015, 0.16, sides=8, rot=rx_)
    # the trapper's wall, right side: stretched pelts on hoops, and steel traps on nails
    for k, (y, h) in enumerate(((-1.6, 1.9), (-0.7, 2.0), (0.2, 1.85))):
        zc_ = F + h - 0.45
        rim = [(3.475, y + 0.37 * math.cos(a), zc_ + 0.46 * math.sin(a)) for a in [math.tau * i / 24 for i in range(24)]]
        _tube(m, "t_wood", rim, 0.013, sides=6, closed=True)                      # a willow hoop
        _pelt(m, ("t_fur_brown", "t_fur_tan", "t_fur_gray")[k], lambda a, b, lift, y=y, zc_=zc_: (3.475 - lift, y + a, zc_ + b), 0.60, 0.74, seed=k)
        for i in range(0, 24, 2):                                                 # laced to it
            a = math.tau * (i + 0.5) / 24
            m.beam("t_rope", (3.472, y + 0.36 * math.cos(a), zc_ + 0.45 * math.sin(a)), (3.472, y + 0.24 * math.cos(a), zc_ + 0.31 * math.sin(a)), 0.005)
        m.cyl("t_iron", (3.45, y, zc_ + 0.47), 0.007, 0.07, sides=6, rot=rx_)
    for y in (-1.15, -0.25):                                                      # steel traps: two jaws shut, a spring each side, on a chain
        for s_ in (-1, 1):
            _tube(m, "t_iron", [(3.47 + 0.008 * s_, y + 0.11 * math.cos(a), F + 0.93 + 0.11 * math.sin(a) * (1 if s_ > 0 else 0.92)) for a in [math.pi * i / 8 for i in range(9)]], 0.006, sides=5)
            _tube(m, "t_iron", [(3.47, y + s_ * 0.10, F + 0.94), (3.47, y + s_ * 0.17, F + 0.96), (3.47, y + s_ * 0.24, F + 0.93), (3.47, y + s_ * 0.17, F + 0.915), (3.47, y + s_ * 0.10, F + 0.925)], 0.008, sides=5, flat=0.6)
        m.beam("t_iron", (3.47, y - 0.11, F + 0.93), (3.47, y + 0.11, F + 0.93), 0.014)
        for i in range(9):                                                        # the links
            a = 0 if i % 2 else 1
            m.box("t_iron", (3.475, y, F + 1.05 + 0.028 * i), (0.006 + 0.008 * a, 0.014 - 0.008 * a, 0.034))
        m.cyl("t_iron", (3.45, y, F + 1.30), 0.007, 0.07, sides=6, rot=rx_)
    # a chest under the trapper's wall and a rag rug in the middle
    m.box("t_wood_old", (3.25, 0.55, F + 0.25), (0.6, 0.7, 0.5))
    m.box("t_iron", (3.25, 0.55, F + 0.51), (0.62, 0.06, 0.02))
    _rag_rug(m, (0.4, 0.3, F + 0.002), 1.3, 0.92)                                  # a braided rag rug, oval, each braid a round of its own
    for wx in (-2.4, 2.4):                                                        # curtains on a rod at each window, gathered in folds
        m.cyl("t_iron", (wx - 0.78, -2.45, 3.3), 0.011, 1.56, sides=10, rot=rx_)
        for sx in (-1, 1):
            def hang_(u, v, sx=sx, wx=wx):
                w_ = 0.36 - 0.10 * math.exp(-((v - 0.62) / 0.16) ** 2) + 0.03 * v    # pulled in a little by its tie
                fold = (0.014 + 0.012 * v) * math.sin(u * 31 + sx + 1.4 * noise.noise(Vector((u * 3, v * 1.5, wx + sx))))
                return (wx + sx * (0.78 - w_ * u), -2.455 + fold, 3.325 - 1.12 * v)
            _cloth(m, ["t_linen"], hang_, 22, 7, thick=0.004)
            tie = [(wx + sx * (0.78 - 0.13 + 0.15 * math.cos(a)), -2.455 + 0.034 * math.sin(a), 3.325 - 1.12 * 0.62) for a in [math.tau * k / 12 for k in range(13)]]
            m.rope(tie, 0.006, sides=5)
    m.box("t_timber", (0, -2.585, DT + 0.15), (2 * DX + 0.62, 0.12, 0.28))          # the door's casing inside, over the chinking's raw edge
    for sx in (-1, 1):
        m.box("t_timber", (sx * (DX + 0.11), -2.60, (F + DT) / 2), (0.20, 0.10, DT - F))
    m.box("t_wood_old", (1.8, 2.15, F + 0.3), (0.62, 0.6, 0.6))                  # wood box by the fire, full of split logs
    for k in range(4):
        m.cyl("t_wood_old", (1.55, 1.95 + 0.13 * k, F + 0.62), 0.06, 0.5, sides=6, rot=rx_)
    for k, x in enumerate((1.55, 2.0)):                                           # a pan and a pot hung beside the chimney
        m.cyl("t_iron", (x, 2.48, F + 1.7 - 0.1 * k), 0.17 + 0.03 * k, 0.04, sides=14, rot=Matrix.Rotation(math.radians(90), 4, 'X'))
        m.box("t_iron", (x, 2.47, F + 1.98 - 0.1 * k), (0.02, 0.02, 0.2))
    m.beam("t_wood_old", (-3.3, -2.25, F), (-3.35, -2.3, F + 1.3), 0.03)          # a broom in the corner
    m.cyl("t_hay", (-3.3, -2.25, F), 0.12, 0.3, sides=8, r1=0.04)
    for k in range(6):                                                            # herbs drying from the left beam, clear of the lamp
        y_ = -1.3 + 0.42 * k
        m.box("t_rope", (-2.4, y_, 3.66), (0.008, 0.008, 0.14))
        for j in range(12):                                                       # a tied bunch: stems up, tips fanning a little
            a_ = 2.4 * j
            r_ = 0.012 + 0.0045 * j
            m.beam("t_moss" if (j + k) % 3 else "t_rope", (-2.4 + 0.2 * r_ * math.cos(a_), y_ + 0.2 * r_ * math.sin(a_), 3.61),
                   (-2.4 + r_ * math.cos(a_), y_ + r_ * math.sin(a_), 3.36 + 0.012 * (j % 5)), 0.011)
        m.cyl("t_wood_old", (-2.4, y_, 3.555), 0.017, 0.02, sides=6)
    return m.finish()


def _cloth(m, mats, at, cols, rows, thick=0.006):
    """A sheet of striped cloth seen from both sides: at(u, v) gives its point, u across the stripes and v down from the
    top, both 0 to 1. One stripe for each entry of mats, `cols` cells wide. Smooth, so its folds shade as cloth."""
    from mathutils import Vector as V_
    nx = cols * len(mats)
    P = [[V_(at(i / nx, j / rows)) for j in range(rows + 1)] for i in range(nx + 1)]
    def nrm(i, j):
        a, b = P[min(nx, i + 1)][j] - P[max(0, i - 1)][j], P[i][min(rows, j + 1)] - P[i][max(0, j - 1)]
        return a.cross(b).normalized()
    both = []
    for side in (1, -1):
        g = [[m.bm.verts.new(P[i][j] + nrm(i, j) * thick * 0.5 * side) for j in range(rows + 1)] for i in range(nx + 1)]
        both.append(g)
        for k, mat in enumerate(mats):
            fs = set()
            for i in range(k * cols, (k + 1) * cols):
                for j in range(rows):
                    q = (g[i][j], g[i + 1][j], g[i + 1][j + 1], g[i][j + 1])
                    f = m.bm.faces.new(q if side > 0 else q[::-1])
                    f.smooth = True
                    fs.add(f)
            m._tag(fs, mat)
    # its hem all around joins the two sides: as two loose sheets both were turned the same way, and from one side there was no cloth
    f0, f1 = both
    rim = [(i, 0) for i in range(nx)] + [(nx, j) for j in range(rows)] + [(i, rows) for i in range(nx, 0, -1)] + [(0, j) for j in range(rows, 0, -1)]
    for (i, j), (a, b) in zip(rim, rim[1:] + rim[:1]):
        m._tag({m.bm.faces.new((f0[a][b], f0[i][j], f1[i][j], f1[a][b]))}, mats[min(len(mats) - 1, min(i, a) // cols)])


def _snowcap(m, a, b, wide, high, seed, n=None, mat="t_snow"):
    """Snow lying along the top of something from a to b: rounded over, uneven in height, thin and ragged at its ends (B1984)."""
    from mathutils import noise
    a, b = Vector(a), Vector(b)
    L = (b - a).length
    d = (b - a) / L
    side = Vector((-d.y, d.x, 0)).normalized()
    n = n or max(4, int(L / 0.16))
    shape = [(-1.0, 0.0), (-1.06, 0.3), (-0.8, 0.74), (-0.35, 0.97), (0.0, 1.0), (0.35, 0.97), (0.8, 0.74), (1.06, 0.3), (1.0, 0.0)]
    rows = []
    for i in range(n + 1):
        t = i / n
        thin = min(1.0, math.sin(math.pi * min(t, 1 - t) / max(0.24 / L, 1e-3) * 0.5) if min(t, 1 - t) * L < 0.24 else 1.0)
        h_ = high * (0.25 + 0.75 * thin) * (0.82 + 0.5 * noise.noise(Vector((t * L * 1.9, seed * 3.1, 0.0))))
        w_ = wide * (0.72 + 0.28 * thin) * (1 + 0.16 * noise.noise(Vector((t * L * 2.6, seed * 7.7, 4.0))))
        o = a + d * (L * t)
        rows.append([m.bm.verts.new(o + side * (w_ * u) + Vector((0, 0, h_ * v))) for u, v in shape])
    fs = []
    for p_, q_ in zip(rows, rows[1:]):
        for k in range(len(shape) - 1):
            fs.append(m.bm.faces.new((p_[k], q_[k], q_[k + 1], p_[k + 1])))
        fs.append(m.bm.faces.new((p_[-1], q_[-1], q_[0], p_[0])))
    for f in fs:
        f.smooth = True
    fs += [m.bm.faces.new(rows[0][::-1]), m.bm.faces.new(rows[-1])]
    m._tag(fs, mat)


def c_snowwoodpile():
    """Split firewood stacked between two stakes for the winter (B1984, the Winter Village's yards): four rows of quartered
    logs, cut ends out, snow thick along the top and drifted against its foot, a chopping block with an axe beside it."""
    import random
    m = Mesh("SnowWoodpile")
    rnd = random.Random(44)
    for sx in (-1, 1):
        for y in (-0.16, 0.16):
            m.cyl("t_bark", (sx * 1.36, y, -0.1), 0.045, 1.42, sides=14, smooth=True)
    z = 0.06
    for row in range(8):
        x = -1.27 + 0.03 * (row % 2)
        while x < 1.22:
            r = rnd.uniform(0.072, 0.098)
            turn, flip = rnd.uniform(0, math.tau), rnd.uniform(-0.03, 0.03)
            whole = rnd.random() < 0.28                                           # some round, most split in quarters
            prof = [(r * 0.92 * math.cos(math.tau * k / 14), r * 0.92 * math.sin(math.tau * k / 14)) for k in range(14)] if whole else \
                   [(-r * 0.75, -r * 0.62)] + [(-r * 0.75 + 1.62 * r * math.cos(math.radians(g)), -r * 0.62 + 1.62 * r * math.sin(math.radians(g))) for g in range(0, 91, 15)]
            c_, s_ = math.cos(turn), math.sin(turn)
            ends = []
            for y in (-0.21 + rnd.uniform(-0.03, 0.02), 0.21 + rnd.uniform(-0.02, 0.03)):
                ends.append([m.bm.verts.new((x + r + u * c_ - v * s_ + flip * (1 if y > 0 else -1), y, z + r * 0.85 + u * s_ + v * c_)) for u, v in prof])
            e0, e1 = ends
            k_ = len(prof)
            skin, cut = [], []
            for k in range(k_):
                q = (k + 1) % k_
                f = m.bm.faces.new((e0[k], e0[q], e1[q], e1[k]))
                (skin if whole or 1 <= k < k_ - 1 else cut).append(f)
                f.smooth = whole or 1 <= k < k_ - 1
            cut += [m.bm.faces.new(e0[::-1]), m.bm.faces.new(e1)]
            m._tag(skin, "t_bark")
            m._tag(cut, "t_sawn_old" if rnd.random() < 0.6 else "t_sawn")
            x += r * 1.86
        z += 0.15
    _snowcap(m, (-1.44, 0, z - 0.02), (1.44, 0, z - 0.02), 0.26, 0.17, 3)
    for x, y, sx_, sy_, sz_ in ((-0.7, -0.3, 0.95, 0.3, 0.16), (0.75, -0.3, 0.8, 0.26, 0.12), (0.1, 0.33, 1.5, 0.3, 0.2)):
        _blob(m, "t_snow", (x, y, -0.05), (sx_, sy_, sz_), int(50 + x * 9), sub=3, rough=0.2, freq=1.3)
    _log(m, (2.05, -0.35, -0.05), (2.05, -0.35, 0.46), 0.21, seed=5, wander=0.0)   # the chopping block
    m.beam("t_wood", (2.02, -0.33, 0.5), (2.42, -0.62, 1.06), 0.032, 0.024)        # the axe stuck in it
    m.box("t_steel", (2.045, -0.345, 0.53), (0.17, 0.035, 0.1), rot=(0, 0.6, -0.63))
    for k in range(6):                                                            # split pieces left lying in the snow
        g = k * 1.1 + 0.3
        m.beam("t_sawn_old", (2.05 + 0.55 * math.cos(g), -0.35 + 0.5 * math.sin(g), 0.03), (2.05 + 0.55 * math.cos(g) + 0.3 * math.cos(g * 2.3), -0.35 + 0.5 * math.sin(g) + 0.3 * math.sin(g * 2.3), 0.06), 0.09, 0.07)
    return m.finish()


def c_snowshed():
    """A plank woodshed in the Winter Village (B1984): weathered boards on a stone-leveled sill, a batten door, a hay hatch in the
    gable, tools on the wall, and snow a hand deep on its roof with an edge that hangs over the eaves."""
    from mathutils import noise
    m = Mesh("SnowShed")
    w, d, eave, ridge = 3.0, 3.6, 2.05, 3.15                                       # its gable and door to -y
    import random
    rnd = random.Random(9)
    for x in (-w / 2, w / 2):
        m.box("t_timber", (x, 0, 0.06), (0.17, d, 0.2))
        k_ = int(d / 0.2)
        for k in range(k_):
            y = -d / 2 + d * (k + 0.5) / k_
            m.box("t_wood_old" if rnd.random() < 0.8 else "t_wood_gray", (x + rnd.uniform(-0.004, 0.004), y, 0.1 + eave / 2), (0.035, d / k_ - 0.008, eave))
    top = lambda x: eave + (ridge - eave) * (1 - abs(x) / (w / 2)) + 0.08
    for y in (-d / 2, d / 2):
        m.box("t_timber", (0, y, 0.06), (w, 0.17, 0.2))
        for k in range(15):
            x = -w / 2 + w * (k + 0.5) / 15
            door = y < 0 and abs(x) < 0.55
            z0, z1 = (2.0 if door else 0.1), top(x)
            o = rnd.uniform(-0.004, 0.004)
            m.box("t_wood_old" if rnd.random() < 0.8 else "t_wood_gray", (x, y + o, (z0 + z1) / 2), (w / 15 - 0.008, 0.035, z1 - z0))
    for x in (-w / 2, w / 2):
        for y in (-d / 2, d / 2):
            m.box("t_timber", (x, y, 0.1 + eave / 2), (0.13, 0.13, eave))
    for k in range(6):                                                            # the door, its battens, hinges and latch
        m.box("t_timber", (-0.46 + 0.184 * k, -d / 2 - 0.025, 1.08), (0.177, 0.035, 1.82))
    for z in (0.5, 1.68):
        m.box("t_wood_old", (0, -d / 2 - 0.055, z), (1.06, 0.03, 0.13))
        m.box("t_iron", (-0.28, -d / 2 - 0.075, z), (0.5, 0.012, 0.045))
    m.beam("t_wood_old", (-0.47, -d / 2 - 0.055, 0.56), (0.47, -d / 2 - 0.055, 1.62), 0.12, 0.028)
    m.box("t_iron", (0.42, -d / 2 - 0.08, 1.12), (0.17, 0.025, 0.035))
    for x in (-0.62, 0.62):
        m.box("t_timber", (x, -d / 2 - 0.03, 1.07), (0.12, 0.05, 2.0))
    m.box("t_timber", (0, -d / 2 - 0.03, 2.1), (1.36, 0.05, 0.14))
    m.box("g_black", (0, -d / 2 - 0.022, 2.58), (0.42, 0.012, 0.42))               # the hatch
    for sx in (-1, 1):
        run = math.hypot(w / 2 + 0.28, (ridge - eave) * (w / 2 + 0.28) / (w / 2))
        ang = math.atan2(ridge - eave, w / 2)
        mid = (sx * (w / 2 + 0.28) / 2, 0, ridge + 0.1 - (ridge - eave) * (w / 2 + 0.28) / w)
        m.box("t_wood_old", mid, (run, d + 0.5, 0.035), rot=(0, sx * ang, 0))      # roof boards
        for y in (-d / 2 - 0.25, d / 2 + 0.25):
            m.beam("t_timber", (0, y, ridge + 0.05), (sx * (w / 2 + 0.28), y, ridge + 0.05 - (ridge - eave) * (w / 2 + 0.28) / (w / 2)), 0.05, 0.13)
        def snow(u, v, lift):                                                      # the snow on it: thick, soft at the edge, bulging over the eave
            x = sx * (w / 2 + 0.34) * v
            y = (-d / 2 - 0.3 + (d + 0.6) * u) * (-sx)
            edge = min(1.0, min(u, 1 - u) / 0.07, (1 - v) / 0.08 + 0.35)
            deep = (0.2 + 0.05 * noise.noise(Vector((x * 1.1, y * 0.9, 3.0)))) * math.sin(edge * math.pi / 2)
            base = ridge + 0.12 - (ridge - eave) * abs(x) / (w / 2)
            return Vector((x, y, base + (deep if lift else 0.0) - (0.05 * max(0.0, v - 0.93) / 0.07 if lift else 0.0)))
        nu, nv = 26, 12
        g = [[[m.bm.verts.new(snow(i / nu, j / nv, lift)) for j in range(nv + 1)] for i in range(nu + 1)] for lift in (1, 0)]
        fs = []
        for i in range(nu):
            for j in range(nv):
                f = m.bm.faces.new((g[0][i][j], g[0][i][j + 1], g[0][i + 1][j + 1], g[0][i + 1][j]))
                f.smooth = True
                fs.append(f)
        rim = [(i, nv) for i in range(nu + 1)]
        for (i, j), (a, b) in zip(rim, rim[1:]):
            fs.append(m.bm.faces.new((g[0][i][j], g[1][i][j], g[1][a][b], g[0][a][b])))
        for i in (0, nu):
            for j in range(nv):
                fs.append(m.bm.faces.new((g[0][i][j], g[1][i][j], g[1][i][j + 1], g[0][i][j + 1])))
        m._tag(fs, "t_snow")
    for k, (x, L_) in enumerate(((0.85, 1.25), (1.06, 1.35), (1.25, 1.15))):       # a shovel, a broom and a rake leaned by the door
        foot, head = (x, -d / 2 - 0.3, 0.02), (x + 0.03, -d / 2 - 0.04, L_ + 0.2)
        m.beam("t_wood", foot, head, 0.03)
        m.box(("t_steel", "t_bale", "t_iron")[k], (x, -d / 2 - 0.285, 0.14 if k < 2 else 0.05), (0.2 if k != 1 else 0.24, 0.03 if k else 0.02, 0.27 if k < 2 else 0.05), rot=(-0.2, 0, 0))
    for sx in (-1, 1):                                                            # snow slid from the roof and banked along its sides
        _blob(m, "t_snow", (sx * (w / 2 + 0.3), 0.1, -0.08), (0.5, 2.0, 0.42), 31 + sx, sub=3, rough=0.2, freq=1.0)
    _blob(m, "t_snow", (0.2, d / 2 + 0.25, -0.06), (1.6, 0.45, 0.34), 35, sub=3, rough=0.2, freq=1.0)
    return m.finish()


def c_snowfence():
    """A split-rail fence panel under snow (B1984): a hewn post and three rails that are not quite straight, a soft cap on the
    post and along each rail, and a drift at its foot. 3 m long, post at its left, as FenceRail is."""
    m = Mesh("SnowFence")
    _log(m, (-1.5, 0, -0.25), (-1.5, 0.01, 1.3), 0.085, seed=3, mat="t_wood_old", wander=0.01, rough=0.09)
    _blob(m, "t_snow", (-1.5, 0, 1.29), (0.115, 0.115, 0.07), 5, sub=2, rough=0.12, freq=2.0)
    for k, z in enumerate((0.42, 0.78, 1.12)):
        o = 0.03 * (-1) ** k
        _log(m, (-1.56, 0.07, z + o * 0.6), (1.56, 0.07, z - o * 0.6), 0.055, seed=7 + k, mat="t_wood_old", wander=0.025, rough=0.1, taper=0.85)
        _snowcap(m, (-1.38, 0.07, z + o * 0.5 + 0.03), (1.38, 0.07, z - o * 0.5 + 0.03), 0.05, 0.055, 20 + k)
    _blob(m, "t_snow", (0.1, 0.05, -0.07), (1.55, 0.35, 0.2), 9, sub=3, rough=0.22, freq=1.2)
    return m.finish()


def c_sleigh():
    """A horse-drawn cutter left standing in the snow (B1984): a dark green curled body with a red buttoned seat and a plaid
    lap robe on two iron-shod runners that sweep up in front, its shafts resting on the ground ahead (-y)."""
    m = Mesh("Sleigh")
    run = [(y, 0.03) for y in (1.15, 0.6, 0.0, -0.6, -1.0)] + [(-1.0 - 0.42 * math.sin(math.radians(g)), 0.03 + 0.42 * (1 - math.cos(math.radians(g)))) for g in range(20, 171, 15)]
    for sx in (-1, 1):
        x = sx * 0.52
        for (y0, z0), (y1, z1) in zip(run, run[1:]):
            m.beam("t_wood", (x, y0, z0 + 0.03), (x, y1, z1 + 0.03), 0.045, 0.06)
            m.beam("t_iron", (x, y0, z0 - 0.002), (x, y1, z1 - 0.002), 0.046, 0.012)
        for y in (-0.65, 0.1, 0.8):                                               # bent-iron knees up to the body
            m.beam("t_iron", (x, y, 0.06), (x * 0.86, y, 0.44), 0.03)
            m.beam("t_iron", (x, y + 0.14, 0.06), (x * 0.86, y, 0.42), 0.022)
    for y in (-0.65, 0.1, 0.8):
        m.beam("t_wood", (-0.5, y, 0.43), (0.5, y, 0.43), 0.05)
    side = [(-1.02, 0.94), (-0.98, 0.72), (-0.84, 0.54), (-0.6, 0.47), (0.0, 0.46), (0.6, 0.46), (0.88, 0.52), (1.06, 0.78), (1.16, 1.12), (1.22, 1.28), (1.02, 1.22), (0.78, 0.98), (0.45, 0.86), (0.05, 0.8),
            (-0.2, 0.66), (-0.5, 0.64), (-0.74, 0.72), (-0.88, 0.96)]                # the body's side, curled up front and back
    for sx in (-1, 1):
        x = sx * 0.46
        for o, flip in ((0.018, sx > 0), (-0.018, sx < 0)):
            pts = [(x + o, y, z) for y, z in side]
            m.poly("t_green", pts if flip else pts[::-1])
        loop = side + side[:1]
        for (y0, z0), (y1, z1) in zip(loop, loop[1:]):
            m.beam("t_paint_yellow", (x, y0, z0), (x, y1, z1), 0.04, 0.022)
    floor = side[:10]
    for (y0, z0), (y1, z1) in zip(floor, floor[1:]):                               # floor, dash and back between the sides
        m.beam("t_green", (0, y0, z0), (0, y1, z1 + 0.0001), 0.92, 0.03)
    _pad = lambda y0, z0, y1, z1, n_: [_cushion(m, "t_velvet_red", y0, z0, y1, z1, k, n_) for k in range(n_)]
    def _cushion(m, mat, y0, z0, y1, z1, k, n_):
        x0 = -0.43 + 0.86 * k / n_
        r = 0.86 / n_ / 2
        m.beam(mat, (x0 + r, y0, z0), (x0 + r, y1, z1), r * 1.92, 0.1)
    _pad(0.2, 0.83, 0.8, 0.8, 4)                                                   # the seat, and its leaning back
    _pad(0.86, 0.86, 1.08, 1.24, 4)
    m.box("t_wood", (0, 0.5, 0.63), (0.88, 0.62, 0.3))                             # the box under it
    _cloth(m, ["t_weave_red"], lambda u, v: (-0.38 + 0.66 * u, 0.62 - 0.72 * v, 0.9 - 0.02 * math.sin(u * 7) - (0.0 if v < 0.55 else (v - 0.55) * 0.72) + 0.012 * math.sin(v * 16 + u * 4)), 10, 12, thick=0.014)
    for x in (-0.2, 0.22):
        seat_at(x, 0.5, 0.88, 0.0, -1.0, 0.42, 0.45, 0.42)
    for sx in (-1, 1):                                                            # the shafts, their tips down in the snow
        pts = [(sx * (0.42 - 0.1 * t), -1.12 - 2.0 * t, 0.42 - 0.38 * t + 0.1 * math.sin(math.pi * t)) for t in [k / 8 for k in range(9)]]
        for a, b in zip(pts, pts[1:]):
            m.beam("t_wood", a, b, 0.045)
    m.beam("t_wood", (-0.43, -1.12, 0.42), (0.43, -1.12, 0.42), 0.05)
    _snowcap(m, (-0.42, 0.45, 0.905), (0.2, 0.52, 0.905), 0.12, 0.035, 4)
    _blob(m, "t_snow", (0.55, 0.1, -0.05), (0.3, 1.0, 0.12), 8, sub=2, rough=0.2, freq=1.4)
    return m.finish()


def c_railtrack_old():
    """Where the old line was torn up (B1984): one length of railroad along y whose far half (+y) gives out. The bed thins into
    grass, ties lie askew with gaps between them, one rail ends short and the other is pried loose."""
    import random as _r
    from mathutils import noise
    rnd = _r.Random(91)
    m = Mesh("RailTrackOld")
    nx, ny = 14, 24
    def bed(i, j):
        x, y = -1.85 + 3.7 * i / nx, -6.0 + 12.0 * j / ny
        e = min(1.0, max(0.0, (1.85 - abs(x)) / 0.5))
        fade = 1.0 if y < -1.0 else max(-0.35, 1 - (y + 1.0) / 5.5 + 0.5 * noise.noise(Vector((x * 1.4, y * 0.9, 7.0))))
        ring = Vector((x * 2.7, math.sin(math.tau * j / ny) * 2.2, math.cos(math.tau * j / ny) * 2.2))
        edge = 0.13 * noise.noise(Vector((x, math.sin(math.tau * j / ny) * 3, math.cos(math.tau * j / ny) * 3))) if i in (0, nx) else 0
        return (x + edge, y, 0.115 * e ** 0.7 * (1 + 0.22 * noise.noise(ring)) * fade - 0.02 * (i in (0, nx)))
    P = [[m.bm.verts.new(bed(i, j)) for j in range(ny + 1)] for i in range(nx + 1)]
    fs = []
    for i in range(nx):
        for j in range(ny):
            f = m.bm.faces.new((P[i][j], P[i + 1][j], P[i + 1][j + 1], P[i][j + 1]))
            f.smooth = True
            m.own_uv[f] = {v: (v.co.x / 2.0, v.co.y / 2.0) for v in f.verts}
            fs.append(f)
    m._tag(fs, "t_ballast")
    for k in range(20):
        y, gone = -5.7 + 0.6 * k, max(0.0, (k - 8) / 11)
        if rnd.random() < gone * 0.55:
            continue
        x, yaw = rnd.uniform(-0.05, 0.05) + gone * rnd.uniform(-0.35, 0.35), rnd.uniform(-0.015, 0.015) + gone * rnd.uniform(-0.5, 0.5)
        m.box("t_timber", (x, y, 0.085 - 0.07 * gone), (2.5 + rnd.uniform(-0.06, 0.06) - gone * rnd.uniform(0, 0.7), 0.22, 0.15), rot=(0, rnd.uniform(-0.03, 0.03) * gone, yaw))
        if k < 11:
            for sx in (-0.72, 0.72):
                m.box("t_rust", (sx, y, 0.166), (0.2, 0.16, 0.014))
    _rail(m, (-0.72, -6.0, 0.17), (-0.72, 0.6, 0.17))
    _rail(m, (0.72, -6.0, 0.17), (0.72, -1.2, 0.17))
    _rail(m, (0.95, -0.2, 0.15), (1.75, 4.7, 0.04))                                # the pried one, lying off the bed
    for k in range(34):                                                           # grass grown up through it
        y = -4.5 + 10.3 * (k / 33) ** 0.75 + rnd.uniform(-0.4, 0.4)
        x = rnd.choice((-1, 1)) * rnd.uniform(0.95, 1.75) if y < 0 else rnd.uniform(-1.6, 1.6)
        for b in range(7):
            a = b * 0.9 + k
            m.beam("t_dunegrass", (x + 0.03 * math.cos(a), y + 0.03 * math.sin(a), 0.0), (x + 0.16 * math.cos(a), y + 0.16 * math.sin(a), rnd.uniform(0.28, 0.5)), 0.011, 0.005)
    return m.finish()


def c_railbuffer():
    """The bumping post at the end of a track (B1984): two timbers set in the bed and braced from behind, a heavy crossbeam with
    iron straps at a coupler's height, its red paint worn off, and a bank of ballast at its foot. Cars come from -y."""
    m = Mesh("RailBuffer")
    for sx in (-0.72, 0.72):
        m.box("t_timber", (sx, 0, 0.62), (0.28, 0.3, 1.5))
        m.beam("t_timber", (sx, 1.55, -0.05), (sx, 0.1, 1.05), 0.22)
        for z in (0.92, 1.18):
            m.cyl("t_rust", (sx, -0.36, z), 0.035, 0.04, sides=12, rot=Matrix.Rotation(math.radians(90), 4, 'X'))
        m.box("t_rust", (sx, -0.165, 1.05), (0.1, 0.42, 0.5))
    m.box("t_paint_oldred", (0, -0.2, 1.05), (2.3, 0.26, 0.36))
    m.box("t_timber", (0, 0.05, 0.42), (1.9, 0.22, 0.26))
    _heap(m, "t_ballast", (0, 0.5, -0.05), 1.75, 1.3, 0.42, 17)
    return m.finish()


def c_boxcar():
    """An old wooden boxcar on a siding (B1984), along y: weathered red boards on two arch-bar trucks, a sliding door half open on
    a dark, straw-strewn floor, truss rods under the frame, ladders, a brake wheel and a walk along its tin roof."""
    import random as _r
    rnd = _r.Random(1893)
    m = Mesh("Boxcar")
    ry, rx = Matrix.Rotation(math.radians(90), 4, 'Y'), Matrix.Rotation(math.radians(90), 4, 'X')
    L, W, lo, hi, R = 5.1, 1.32, 1.18, 3.42, 0.235                                 # half length, half width, floor, eave, rail top
    m.box("t_timber", (0, 0, lo - 0.05), (2 * W, 2 * L, 0.1))
    for x in (-W + 0.1, -0.35, 0.35, W - 0.1):
        m.box("t_timber", (x, 0, lo - 0.22), (0.16, 2 * L, 0.26))                  # sills
    for x in (-0.85, 0.85):                                                       # truss rods over their queen posts
        pts = [(x, -L + 0.6, lo - 0.2), (x, -1.2, lo - 0.62), (x, 1.2, lo - 0.62), (x, L - 0.6, lo - 0.2)]
        for a, b in zip(pts, pts[1:]):
            m.beam("t_rust", a, b, 0.03)
        for y in (-1.2, 1.2):
            m.box("t_rust", (x, y, lo - 0.46), (0.09, 0.09, 0.32))
    n = 68
    for sx in (-1, 1):                                                            # upright boards, the doorway open between -0.9 and 0.9
        for k in range(n):
            y = -L + 2 * L * (k + 0.5) / n
            if abs(y) < 0.9:
                continue
            m.box("t_redboard_pale", (sx * W + rnd.uniform(-0.004, 0.004), y, (lo + hi) / 2 - 0.02), (0.035, 2 * L / n - 0.009, hi - lo + 0.1))
        y0 = 0.62 if sx < 0 else 0.0                                              # its door: shut on one side, rolled half back on the other
        for k in range(12):
            m.box("t_redboard", (sx * (W + 0.06), y0 - 0.935 + 0.17 * k, (lo + hi) / 2 - 0.05), (0.035, 0.162, hi - lo - 0.08))
        for z in (lo + 0.18, (lo + hi) / 2, hi - 0.3):
            m.box("t_rust", (sx * (W + 0.085), y0, z), (0.018, 2.0, 0.07))
        m.box("t_rust", (sx * (W + 0.07), 0.3, hi - 0.03), (0.07, 3.6, 0.06))      # the door's rail
        for y in (y0 - 0.7, y0 + 0.7):
            m.cyl("t_rust", (sx * (W + 0.06) - 0.02, y, hi - 0.02), 0.055, 0.04, sides=16, rot=ry, smooth=True)
        for y in (-0.95, 0.95):
            m.box("t_timber", (sx * (W + 0.01), y, (lo + hi) / 2), (0.08, 0.1, hi - lo))
        m.box("t_rust", (sx * (W + 0.012), 0, lo - 0.1), (0.05, 2 * L, 0.12))
    for sy in (-1, 1):
        for k in range(18):
            x = -W + 2 * W * (k + 0.5) / 18
            z1 = hi + 0.34 * (1 - abs(x) / W)
            m.box("t_redboard_pale", (x, sy * L + rnd.uniform(-0.004, 0.004), (lo + z1) / 2), (2 * W / 18 - 0.009, 0.035, z1 - lo))
        m.box("t_timber", (0, sy * (L + 0.04), lo - 0.12), (2 * W + 0.05, 0.16, 0.26))      # the end sill, and a knuckle coupler in it
        m.box("t_rust", (0, sy * (L + 0.24), 0.9), (0.16, 0.42, 0.18))
        m.box("t_rust", (0.05, sy * (L + 0.5), 0.9), (0.27, 0.17, 0.26))
        for x in (-W, W):
            m.box("t_rust", (x, sy * L, (lo + hi) / 2), (0.1, 0.1, hi - lo + 0.1))           # corner irons
    for sx in (-1, 1):                                                            # the tin roof and its walk
        m.box("t_corr_old", (sx * (W + 0.08) / 2, 0, hi + 0.2), (math.hypot(W + 0.08, 0.36), 2 * L + 0.2, 0.03), rot=(0, sx * math.atan2(0.36, W + 0.08), 0))
        m.box("t_wood_gray", (sx * 0.14, 0, hi + 0.46), (0.22, 2 * L + 0.3, 0.035))
    for k in range(7):
        m.box("t_wood_gray", (0, -L + 0.3 + (2 * L - 0.6) * k / 6, hi + 0.42), (0.4, 0.07, 0.06))
    for sx, sy in ((-1, -1), (1, 1)):                                             # grab irons up the corners and an iron step
        for k in range(6):
            z = lo + 0.16 + 0.37 * k
            m.cyl("t_rust", (sx * (W + 0.07), sy * (L - 0.62), z), 0.011, 0.42, sides=10, rot=rx, smooth=True) if sy < 0 else \
                m.cyl("t_rust", (sx * (W + 0.07), sy * (L - 0.2), z), 0.011, 0.42, sides=10, rot=rx, smooth=True)
        y = sy * (L - 0.41)
        for dy in (-0.2, 0.2):
            m.beam("t_rust", (sx * W, y + dy, lo - 0.1), (sx * W, y + dy, lo - 0.5), 0.03)
        m.box("t_rust", (sx * W, y, lo - 0.5), (0.05, 0.43, 0.02))
    m.cyl("t_rust", (W - 0.35, L + 0.14, lo + 0.2), 0.016, 2.9, sides=10, smooth=True)     # the brake staff and its wheel over the roof
    for k in range(20):
        a0, a1 = math.tau * k / 20, math.tau * (k + 1) / 20
        m.beam("t_rust", (W - 0.35 + 0.2 * math.cos(a0), L + 0.14 + 0.2 * math.sin(a0), lo + 3.1), (W - 0.35 + 0.2 * math.cos(a1), L + 0.14 + 0.2 * math.sin(a1), lo + 3.1), 0.024)
    for k in range(4):
        a = math.tau * k / 4
        m.beam("t_rust", (W - 0.35, L + 0.14, lo + 3.1), (W - 0.35 + 0.2 * math.cos(a), L + 0.14 + 0.2 * math.sin(a), lo + 3.1), 0.018)
    for ty in (-L + 1.35, L - 1.35):                                              # trucks: arch bars, springs, journal boxes, four wheels each
        m.box("t_timber", (0, ty, 0.72), (2.0, 0.32, 0.26))
        for sx in (-1, 1):
            x = sx * 0.98
            for a, b in (((-0.95, 0.66), (-0.35, 0.9)), ((-0.35, 0.9), (0.35, 0.9)), ((0.35, 0.9), (0.95, 0.66)), ((-0.95, 0.6), (-0.35, 0.36)), ((-0.35, 0.36), (0.35, 0.36)), ((0.35, 0.36), (0.95, 0.6)), ((-0.95, 0.46), (0.95, 0.46))):
                m.beam("t_rust", (x, ty + a[0], a[1]), (x, ty + b[0], b[1]), 0.1, 0.035)
            for dy in (-0.12, 0.12):
                m.cyl("t_rust", (x, ty + dy, 0.4), 0.075, 0.24, sides=16, smooth=True)
            for dy in (-0.84, 0.84):
                m.box("t_rust", (x + sx * 0.03, ty + dy, 0.64), (0.24, 0.24, 0.24))
        for dy in (-0.84, 0.84):
            m.cyl("t_rust", (-0.95, ty + dy, R + 0.4), 0.06, 1.9, sides=14, rot=ry, smooth=True)
            for sx in (-1, 1):
                x0 = 0.665 if sx > 0 else -0.79
                m.cyl("t_rust", (x0, ty + dy, R + 0.4), 0.4, 0.125, sides=36, rot=ry, smooth=True)
                m.cyl("t_rust", (0.64 if sx > 0 else -0.67, ty + dy, R + 0.4), 0.43, 0.03, sides=36, rot=ry, smooth=True)
                m.cyl("g_black", (0.792 if sx > 0 else -0.797, ty + dy, R + 0.4), 0.27, 0.005, sides=28, rot=ry, smooth=True)
    for k in range(26):                                                           # straw on its floor
        x, y, a = rnd.uniform(-1.1, 1.1), rnd.uniform(-1.4, 1.4), rnd.uniform(0, 3.1)
        m.beam("t_hay", (x, y, lo + 0.01), (x + 0.3 * math.cos(a), y + 0.3 * math.sin(a), lo + 0.03), 0.05, 0.02)
    return m.finish()


def _stump(m, x, y, r, high, seed):
    """A sawn stump: bark that flares into roots at the ground, a hinge of torn wood left across the cut."""
    from mathutils import noise
    n, rows = 26, 7
    lean = Vector((noise.noise(Vector((seed, 1, 2))), noise.noise(Vector((seed, 5, 2))), 0)) * 0.1
    ring = []
    for i in range(rows):
        t = i / (rows - 1)
        flare = (1 - t) ** 2.6
        loop = []
        for k in range(n):
            a = math.tau * k / n
            root = max(0.0, noise.noise(Vector((math.cos(a) * 1.7 + seed * 3.1, math.sin(a) * 1.7, 0.5)))) * 1.5 + 0.12
            q = r * (1 + 0.95 * flare * root + 0.07 * noise.noise(Vector((math.cos(a) * 3, math.sin(a) * 3, t * 2 + seed))))
            loop.append(m.bm.verts.new((x + q * math.cos(a) + lean.x * t, y + q * math.sin(a) + lean.y * t, -0.12 + (high + 0.12) * t + (0.035 * math.sin(a + seed) if i == rows - 1 else 0))))
        ring.append(loop)
    fs = []
    for i, (a_, b_) in enumerate(zip(ring, ring[1:])):
        for k in range(n):
            q = (k + 1) % n
            f = m.bm.faces.new((a_[k], a_[q], b_[q], b_[k]))
            f.smooth = True
            m.own_uv[f] = {a_[k]: (2.0 * k / n, i * 0.12), a_[q]: (2.0 * (k + 1) / n, i * 0.12), b_[q]: (2.0 * (k + 1) / n, (i + 1) * 0.12), b_[k]: (2.0 * k / n, (i + 1) * 0.12)}
            fs.append(f)
    m._tag(fs, "t_bark")
    cap = m.bm.faces.new([m.bm.verts.new(v.co + Vector((0, 0, 0.002))) for v in ring[-1]])
    c = sum((v.co for v in ring[-1]), Vector()) / n
    m.own_uv[cap] = {v: (0.5 + 0.47 * (v.co.x - c.x) / r / 1.1, 0.5 + 0.47 * (v.co.y - c.y) / r / 1.1) for v in cap.verts}
    m._tag([cap], "t_logend")
    for k in range(7):                                                            # the hinge, splintered
        u = -0.75 + 0.25 * k
        h_ = 0.05 + 0.07 * abs(math.sin(k * 2.7 + seed))
        m.beam("t_sawn", (c.x + u * r, c.y + 0.1 * r, c.z - 0.01), (c.x + u * r + 0.01, c.y + 0.12 * r, c.z + h_), 0.035 * r / 0.3, 0.02)


def c_stumps():
    """Three stumps of a felled stand, wood chips around the newest (B1984, the logging camp)."""
    import random as _r
    rnd = _r.Random(12)
    m = Mesh("Stumps")
    for x, y, r, h_, s_ in ((0, 0, 0.36, 0.5, 1), (2.9, 1.5, 0.27, 0.38, 4), (-1.7, 2.7, 0.31, 0.62, 7)):
        _stump(m, x, y, r, h_, s_)
    for k in range(46):
        a, d = rnd.uniform(0, math.tau), 0.5 + abs(rnd.gauss(0, 0.45))
        m.box("t_sawn" if k % 3 else "t_sawn_old", (d * math.cos(a), d * math.sin(a), 0.015), (rnd.uniform(0.05, 0.11), rnd.uniform(0.025, 0.05), 0.012), rot=(rnd.uniform(-0.3, 0.3), rnd.uniform(-0.3, 0.3), a * 2))
    return m.finish()


def c_slashpile():
    """A heap of limbs and tops dragged together where trees were felled (B1984, the logging camp)."""
    import random as _r
    rnd = _r.Random(29)
    m = Mesh("SlashPile")
    for k in range(58):
        a, d = rnd.uniform(0, math.tau), rnd.uniform(0, 1.9)
        z = max(0.03, 0.95 * (1 - (d / 2.3) ** 2) * rnd.uniform(0.25, 1.0))
        L, g, r = rnd.uniform(1.1, 3.1), rnd.uniform(0, math.pi), rnd.uniform(0.018, 0.06)
        c = Vector((d * math.cos(a), 0.75 * d * math.sin(a), z))
        u = Vector((math.cos(g), math.sin(g), rnd.uniform(-0.16, 0.16)))
        e0, e1 = c - u * L / 2, c + u * L / 2
        e0.z, e1.z = max(0.02, e0.z), max(0.02, e1.z)
        _log(m, e0, e1, r, seed=k, sides=7, taper=0.35, wander=0.07, rough=0.06)
        for q in range(rnd.randint(0, 2)):                                       # side twigs
            t = rnd.uniform(0.35, 0.95)
            p_ = e0 + (e1 - e0) * t
            g2 = g + rnd.choice((-1, 1)) * rnd.uniform(0.5, 1.0)
            _log(m, p_, p_ + Vector((math.cos(g2), math.sin(g2), rnd.uniform(0, 0.7))) * rnd.uniform(0.3, 0.7), r * 0.35, seed=k + q, sides=5, taper=0.3, wander=0.03, ends=False)
    return m.finish()


def c_fairwagon():
    """A concession wagon at the County Fair (B1984), its open side to -y: a cream and red board body on two rubber tires under
    a curved tin roof, its serving hatch propped up as a striped awning over the counter, a popcorn machine, a glass crock of
    lemonade and paper cups inside, a chalked price board, a gas bottle and a step at the back door."""
    import random
    import numpy as np
    m = Mesh("FairWagon")
    rx, ry = Matrix.Rotation(math.radians(90), 4, 'X'), Matrix.Rotation(math.radians(90), 4, 'Y')
    L, W, lo, hi = 2.1, 1.0, 0.62, 2.55                                            # half length, half width, floor and eave
    m.box("t_iron", (0, 0, lo - 0.09), (2 * L - 0.1, 2 * W - 0.25, 0.1))           # the chassis and the floor
    m.box("t_wood_old_floor", (0, 0, lo - 0.01), (2 * L, 2 * W, 0.06))
    for x in np.arange(-L + 0.07, L, 0.14).tolist():                               # upright boards: red below the counter, cream above
        for y, top in ((-W, 1.5), (W, hi)):
            m.box("t_red", (x, y, (lo + 1.5) / 2), (0.134, 0.035, 1.5 - lo))
            if y > 0:
                m.box("t_siding_cream", (x, y, (1.5 + hi) / 2), (0.134, 0.035, hi - 1.5))
        if abs(x) > 1.5:
            m.box("t_siding_cream", (x, -W, (1.5 + hi) / 2), (0.134, 0.035, hi - 1.5))
    for sx in (-1, 1):
        for y in np.arange(-W + 0.07, W, 0.14).tolist():
            door = sx > 0 and abs(y - 0.3) < 0.36
            m.box("t_red" if not door else "t_siding_cream", (sx * L, y, (lo + 1.5) / 2), (0.035, 0.134, 1.5 - lo))
            m.box("t_siding_cream", (sx * L, y, (1.5 + hi) / 2), (0.035, 0.134, hi - 1.5))
        for y in (-W, W):
            m.box("t_trim", (sx * L, y, (lo + hi) / 2), (0.07, 0.07, hi - lo))     # corner posts
        m.box("t_trim", (sx * (L + 0.022), 0, 1.5), (0.02, 2 * W, 0.07))
    m.box("t_trim", (0, W + 0.022, 1.5), (2 * L, 0.02, 0.07))
    for x in (-1.5, 1.5):
        m.box("t_trim", (x, -W - 0.02, (1.5 + hi) / 2), (0.07, 0.03, hi - 1.5))    # the hatch's frame
    m.box("t_trim", (0, -W - 0.02, hi - 0.06), (2 * L, 0.03, 0.14))
    for dy in (-0.07, 0.67):                                                       # the back door's trim and its handle
        m.box("t_trim", (L + 0.03, dy, (lo + 2.35) / 2), (0.02, 0.05, 2.35 - lo))
    m.box("t_trim", (L + 0.03, 0.3, 2.35), (0.02, 0.79, 0.05))
    m.cyl("t_steel", (L + 0.05, 0.02, 1.45), 0.012, 0.16, sides=12, smooth=True)
    bar = [(-W - 0.16 + (2 * W + 0.32) * k / 12, 0.34 * math.sin(math.pi * k / 12) ** 0.8) for k in range(13)]                # the barrel roof
    for (y0, z0), (y1, z1) in zip(bar, bar[1:]):
        m.beam("t_galv_old", (0, y0, hi + z0), (0, y1, hi + z1 + 0.0001), 2 * L + 0.24, 0.025)
    for sx in (-1, 1):                                                             # its ends boarded in
        m.poly("t_siding_cream", [(sx * L, y, hi + z - 0.012) for y, z in (bar[1:-1] if sx > 0 else bar[1:-1][::-1])])
        m.poly("t_siding_cream", [(sx * (L - 0.03), y, hi + z - 0.012) for y, z in (bar[1:-1] if sx < 0 else bar[1:-1][::-1])])
    m.cyl("t_galv", (-1.2, 0.4, hi + 0.22), 0.07, 0.42, sides=20, smooth=True)     # the popcorn machine's flue and its cap
    m.cyl("t_galv", (-1.2, 0.4, hi + 0.66), 0.13, 0.07, sides=20, r1=0.02, smooth=True)
    def awning(u, v):                                                              # the hatch propped up: striped cloth on its frame
        x = -1.55 + 3.1 * u
        return (x, -W - 0.05 - 1.15 * v, hi - 0.12 - 0.42 * v - 0.035 * math.sin(math.pi * v) * (1 + 0.4 * math.sin(x * 5.0)))
    _cloth(m, ["t_red" if k % 2 == 0 else "t_canvas" for k in range(10)], awning, 4, 5)
    def frill(u, v):
        a = awning(u, 1.0)
        return (a[0], a[1] - 0.012 * math.sin(a[0] * 11.0) * v, a[2] - v * (0.1 + 0.09 * abs(math.sin(math.pi * u * 10))))
    _cloth(m, ["t_red" if k % 2 == 0 else "t_canvas" for k in range(10)], frill, 8, 2)
    for x in (-1.52, 1.52):
        m.beam("t_iron", (x, -W - 0.02, 1.62), (x, -W - 1.17, hi - 0.56), 0.022)
        m.beam("t_iron", (x, -W - 0.05, hi - 0.14), (x, -W - 1.19, hi - 0.56), 0.022)
    m.cyl("t_iron", (-1.53, -W - 1.19, hi - 0.555), 0.012, 3.06, sides=12, rot=ry, smooth=True)
    m.box("t_wood", (0, -W - 0.17, 1.515), (3.1, 0.42, 0.045))                     # the counter and its brackets
    for x in (-1.3, 0, 1.3):
        m.beam("t_iron", (x, -W - 0.02, 1.22), (x, -W - 0.33, 1.49), 0.025)
    m.box("t_wood_old", (0, W - 0.2, 1.9), (3.6, 0.3, 0.03))                       # a shelf on the back wall, stacked cups and tins on it
    for k in range(9):
        x = -1.6 + 0.16 * k + (0.9 if k > 4 else 0.0)
        for q in range(3 + k % 3):
            m.cyl("t_white" if k % 2 else "t_red", (x, W - 0.2, 1.917 + 0.045 * q), 0.036, 0.1, sides=20, r1=0.048, smooth=True)
    for k in range(4):
        m.cyl(("t_galv", "t_blue", "t_galv", "t_green")[k], (-0.1 + 0.2 * k, W - 0.2, 1.915), 0.08, 0.2, sides=24, smooth=True)
    m.box("t_wood_old", (0, -0.55, 1.3), (3.9, 0.5, 0.05))                         # the work table inside
    px, py = -0.95, -0.55                                                          # the popcorn machine: red base and hood, glass sides, corn heaped in it
    m.box("t_red", (px, py, 1.37), (0.62, 0.42, 0.1))
    m.box("t_red", (px, py, 2.07), (0.66, 0.46, 0.09))
    m.box("t_paint_yellow", (px, py - 0.232, 2.07), (0.5, 0.008, 0.055))
    for sx in (-1, 1):
        for sy in (-1, 1):
            m.cyl("t_steel", (px + sx * 0.29, py + sy * 0.19, 1.42), 0.013, 0.61, sides=12, smooth=True)
    for sy in (-1, 1):
        m.box("t_pane", (px, py + sy * 0.19, 1.72), (0.56, 0.006, 0.6))
    for sx in (-1, 1):
        m.box("t_pane", (px + sx * 0.29, py, 1.72), (0.006, 0.36, 0.6))
    _round(m, "t_steel", (px + 0.06, py, 1.8), [(0.05, 0.0), (0.1, 0.02), (0.115, 0.08), (0.11, 0.14)], sides=20, lid="t_steel")
    m.cyl("t_steel", (px + 0.06, py, 1.94), 0.008, 0.1, sides=8)
    rnd = random.Random(77)
    _heap_ = [(rnd.uniform(-0.25, 0.25), rnd.uniform(-0.16, 0.16)) for _ in range(90)]
    for hx, hy in _heap_:                                                          # popped corn
        z = 1.43 + max(0.0, 0.17 - 0.33 * abs(hx + 0.05) - 0.2 * abs(hy)) * rnd.uniform(0.5, 1.0)
        _ball(m, "t_canvas" if rnd.random() < 0.75 else "t_crust", (px + hx, py + hy, z), rnd.uniform(0.018, 0.028), seg=6)
    lx, ly = 0.55, -W - 0.16                                                       # a glass crock of lemonade on the counter, cups and striped bags beside it
    _round(m, "t_paint_yellow", (lx, ly, 1.56), [(0.1, 0.0), (0.118, 0.03), (0.118, 0.2)], sides=28, lid="t_paint_yellow")
    _round(m, "t_pane", (lx, ly, 1.545), [(0.105, 0.0), (0.127, 0.03), (0.127, 0.3), (0.1, 0.34)], sides=28)
    m.cyl("t_steel", (lx, ly, 1.885), 0.104, 0.02, sides=28, r1=0.09, smooth=True)
    _ball(m, "t_steel", (lx, ly, 1.92), 0.018, seg=12)
    m.cyl("t_steel", (lx, ly - 0.12, 1.6), 0.012, 0.06, sides=12, rot=rx, smooth=True)
    for k in range(3):
        for q in range(4 - k):
            m.cyl("t_white", (lx + 0.3 + 0.11 * k, ly + 0.03, 1.54 + 0.035 * q), 0.03, 0.095, sides=20, r1=0.041, smooth=True)
    for k in range(4):
        bx = -0.55 + 0.17 * k
        m.box("t_canvas", (bx, ly, 1.62), (0.11, 0.07, 0.16), rot=(0, 0, 0.1 * (k - 1.5)))
        for q in (-0.033, 0.0, 0.033):
            m.box("t_red", (bx + q, ly, 1.62), (0.014, 0.0725, 0.158), rot=(0, 0, 0.1 * (k - 1.5)))
        for q in range(7):
            _ball(m, "t_canvas", (bx + rnd.uniform(-0.04, 0.04), ly + rnd.uniform(-0.02, 0.02), 1.705 + rnd.uniform(0, 0.02)), 0.02, seg=6)
    m.box("t_green", (0, -W - 0.035, 1.06), (2.9, 0.02, 0.46))                     # the painted sign under the counter
    m.box("t_paint_yellow", (0, -W - 0.03, 1.06), (2.98, 0.018, 0.54))
    m.text("t_canvas", "Popcorn & Lemonade", (0, -W - 0.0465, 1.06), 0.27)
    for y in (-W + 0.02, W - 0.02):                                                # tires under round mudguards
        s_ = -1 if y < 0 else 1
        m.cyl("g_black", (0.1, y + 0.09, 0.33), 0.325, 0.18, sides=36, rot=rx, smooth=True)
        m.cyl("t_steel", (0.1, y + (0.1 if s_ > 0 else -0.085), 0.33), 0.17, 0.012, sides=28, rot=rx, smooth=True)
        m.cyl("t_iron", (0.1, y + (0.115 if s_ > 0 else -0.09), 0.33), 0.055, 0.03, sides=20, rot=rx, smooth=True)
        arc = [(0.1 + 0.41 * math.cos(math.pi * k / 12), 0.33 + 0.37 * math.sin(math.pi * k / 12)) for k in range(13)]
        for (x0, z0), (x1, z1) in zip(arc, arc[1:]):
            m.beam("t_iron", (x0, y, z0), (x1, y, z1), 0.25, 0.018)
    m.beam("t_iron", (-L, 0.45, lo - 0.1), (-L - 1.15, 0, 0.46), 0.07)             # the drawbar on its jack
    m.beam("t_iron", (-L, -0.45, lo - 0.1), (-L - 1.15, 0, 0.46), 0.07)
    m.cyl("t_iron", (-L - 1.0, 0, 0.03), 0.028, 0.75, sides=16, smooth=True)
    m.cyl("t_iron", (-L - 1.0, 0, 0.0), 0.11, 0.03, sides=20, smooth=True)
    _round(m, "t_white", (-L - 0.42, 0.0, 0.56), [(0.1, 0.0), (0.15, 0.04), (0.155, 0.12), (0.155, 0.42), (0.12, 0.5), (0.05, 0.53)], sides=28, lid="t_steel")
    m.cyl("t_steel", (-L - 0.42, 0.0, 1.08), 0.03, 0.07, sides=16, smooth=True)    # a gas bottle on the drawbar
    m.box("t_iron", (-L - 0.42, 0, 0.53), (0.4, 0.7, 0.03))
    for x, y in ((-L + 0.15, -W + 0.15), (-L + 0.15, W - 0.15), (L - 0.15, -W + 0.15), (L - 0.15, W - 0.15)):
        m.cyl("t_iron", (x, y, 0.03), 0.03, lo - 0.1, sides=16, smooth=True)       # corner jacks on wood blocks
        m.box("t_wood_old", (x, y, 0.01), (0.26, 0.26, 0.07), rot=(0, 0, 0.2 * x))
    for k in range(2):                                                             # steps to the back door
        m.box("t_wood_old", (L + 0.5 - 0.24 * k, 0.3, 0.18 + 0.2 * k), (0.28, 0.66, 0.04))
        for dy in (-0.28, 0.28):
            m.box("t_wood_old", (L + 0.5 - 0.24 * k, 0.3 + dy, 0.08 + 0.1 * k), (0.24, 0.04, 0.17 + 0.2 * k))
    m.box("g_black", (1.83, -W - 0.05, 1.98), (0.44, 0.02, 0.66))                  # the chalked price board
    m.box("t_wood_old", (1.83, -W - 0.045, 1.98), (0.5, 0.018, 0.72))
    for k, words in enumerate(("TODAY", "Popcorn 2", "Lemonade 1", "Apples 1")):
        m.text("t_canvas", words, (1.83, -W - 0.0615, 2.2 - 0.145 * k), 0.085 if k else 0.1)
    return m.finish()


def c_fairlights():
    """A string of lamps and pennants over the County Fair's walk (B1984): two peeled poles 11 m apart along y, guyed back with
    rope, a cord that sags between them with a bulb every 70 cm, and cloth pennants on a line under it."""
    m = Mesh("FairLights")
    from mathutils import noise
    S_ = 5.5
    for s_ in (-1, 1):
        y = s_ * S_
        m.cyl("t_wood_old", (0, y, -0.15), 0.075, 4.5, sides=20, r1=0.05, smooth=True)
        m.cyl("t_iron", (0, y, 4.33), 0.056, 0.03, sides=20, smooth=True)
        m.beam("t_rope", (0, y, 4.1), (0.15, y + s_ * 1.5, 0.05), 0.02)
        m.beam("t_wood_old", (0.15, y + s_ * 1.46, 0.3), (0.15, y + s_ * 1.58, -0.12), 0.05)
    lamp = lambda v: (0.03 * math.sin(v * 9), -S_ + 2 * S_ * v, 4.2 - 0.62 * 4 * v * (1 - v))
    flag = lambda v: (0.02, -S_ + 2 * S_ * v, 3.82 - 0.5 * 4 * v * (1 - v))
    m.rope([lamp(k / 32) for k in range(33)], 0.009, sides=6)
    m.rope([flag(k / 32) for k in range(33)], 0.007, sides=6)
    for k in range(1, 16):
        x, y, z = lamp(k / 16)
        m.cyl("g_black", (x, y, z - 0.07), 0.021, 0.07, sides=12, smooth=True)     # the socket and its bulb
        _ball(m, "lamp_bulb", (x, y, z - 0.105), 0.042, seg=14)
    cols = ("t_red", "t_canvas", "t_blue", "t_paint_yellow", "t_green")
    for k in range(27):                                                            # three-cornered flags, each turned a little by the air
        v0 = (k + 0.62) / 28
        a, b = Vector(flag(v0)), Vector(flag(v0 + 0.022))
        turn = 0.13 * noise.noise(Vector((k * 0.7, 3.0, 1.0)))
        mid = (a + b) / 2
        tip = mid + Vector((turn * 1.4, 0.02 * math.sin(k * 2.3), -0.30))
        half = (a + b + tip * 1.0) / 3 + Vector((turn * 0.35, 0, 0))
        for side in (1, -1):
            o = Vector((0.003 * side, 0, 0))
            for p, q in ((a, b), (b, tip), (tip, a)):
                tri = [p + o, q + o, half + o]
                m.poly(cols[k % 5], tri if side > 0 else tri[::-1])
    return m.finish()


def _fairtent_cloth(m):
    m.box("t_canvas", (0.45, -2.25, 1.05), (1.9, 0.6, 0.012))                     # a checked cloth under the pies
    for k in range(4):
        m.box("t_red", (-0.3 + 0.5 * k, -2.25, 1.053), (0.08, 0.6, 0.008))


def c_fairtent(plain=False):
    """A stall at the County Fair: iron poles and guy ropes, a striped canvas roof with a scalloped valance, a counter
    with a cloth skirt, jars, pies and a cash box on it, crates behind and bunting across the front (B1984).
    `plain` is the same tent with a bare counter and no food or boards, for stalls away from the fair."""
    m = Mesh("FairTentPlain" if plain else "FairTent")
    for x in (-3, 3):
        for y in (-2.5, 2.5):
            m.cyl("t_iron", (x, y, 0), 0.05, 2.6, sides=20, smooth=True)         # round poles (build 3757: eight-sided in the foreground)
            sx, sy = (1 if x > 0 else -1), (1 if y > 0 else -1)
            m.beam("t_rope", (x, y, 2.55), (x + sx * 1.1, y + sy * 0.9, 0.05), 0.02)        # guy rope to a peg
            m.beam("t_wood_old", (x + sx * 1.05, y + sy * 0.86, 0.3), (x + sx * 1.14, y + sy * 0.93, -0.1), 0.05)
    for y in (-2.5, 2.5):
        m.cyl("t_iron", (-3, y, 2.58), 0.035, 6.0, sides=16, rot=Matrix.Rotation(math.radians(90), 4, 'Y'), smooth=True)
    m.box("t_wood", (0, -2.1, 0.5), (5.6, 0.8, 1.0))                              # the counter
    m.box("t_wood_old", (0, -2.1, 1.02), (5.8, 0.95, 0.05))                       # its top, overhanging
    # The canvas hangs (B1984, build 3765: flat painted boards stood for it): walls in folds that open toward the hem, a
    # roof that sags between ridge and eave, and a valance cut in round scallops.
    from mathutils import noise
    stripes = lambda n: ["t_red" if k % 2 == 0 else "t_canvas" for k in range(n)]
    def hang(u, v, run, seed, deep):
        """How far the cloth stands off its flat line: folds about half a meter apart, tight at the top and loose at the hem."""
        x = u * run
        return deep * (0.25 + 0.75 * v) * (math.sin(x * 12.5 + 2.2 * noise.noise(Vector((x * 1.3, seed, v * 0.8)))) * 0.6 + 1.3 * noise.noise(Vector((x * 2.1, seed + 9.0, v * 1.2))))
    _cloth(m, stripes(14), lambda u, v: (-2.8 + 5.6 * u, -2.53 + hang(u, v, 5.6, 1.0, 0.030), 1.0 - 0.97 * v), 4, 3)           # a skirt down the counter's front
    _cloth(m, stripes(12), lambda u, v: (3.0 - 6.0 * u, 2.55 + hang(u, v, 6.0, 4.0, 0.075), 2.62 - 2.58 * v), 5, 6)              # back wall in the roof's stripes
    for sx in (-1, 1):                                                            # half side walls at the back, striped too
        _cloth(m, stripes(4), lambda u, v: (sx * 3.02 + hang(u, v, 2.0, 6.0 + sx, 0.075), 2.5 - 2.0 * (u if sx < 0 else 1 - u), 2.62 - 2.58 * v), 5, 6)
        m.beam("t_wood_old", (sx * 3.03, 0.56, 0.22), (sx * 3.05, 0.5, -0.1), 0.035)                                            # its corner pegged down
    def roof(x, v, sy):
        """The roof from ridge (v 0) to eave (v 1): hung from the ridge pole, hollow between, a little low between its ropes."""
        sag = 0.085 * math.sin(math.pi * v) * (1 + 0.35 * math.sin(x * 2.1 + sy)) + 0.05 * v * math.cos(math.pi * x / 6.0) + 0.02 * noise.noise(Vector((x * 1.7, v * 2.2, sy * 3.0)))
        return (x, sy * 2.8 * v, 3.7 - 1.1 * v - sag)
    for sy in (-1, 1):
        _cloth(m, stripes(6), lambda u, v: roof((-3.0 + 6.0 * u) * (-sy), v, sy), 4, 7)
        def valance(u, v):
            x = (-3.0 + 6.0 * u) * (-sy)
            q = abs(math.sin(math.pi * u * 12))                                   # twelve scallops, two to a stripe
            top = roof(x, 1.0, sy)
            return (x, sy * (2.81 + 0.03 * v * math.sin(x * 9.0)), top[2] - v * (0.17 + 0.11 * q))
        _cloth(m, stripes(6), valance, 8, 2)
    m.cyl("t_iron", (-3.05, 0, 3.66), 0.035, 6.1, sides=16, rot=Matrix.Rotation(math.radians(90), 4, 'Y'), smooth=True)       # the ridge pole
    for sx, mat_ in ((-1, "t_red"), (1, "t_canvas")):                             # the gable ends
        def gable(u, v):
            y = (-2.8 + 5.6 * u) * (-sx)
            z1 = roof(sx * 3.0, abs(y) / 2.8, 1 if y > 0 else -1)[2]
            return (sx * (2.985 - 0.05 * math.sin(math.pi * v) * (1 - abs(y) / 2.8)), y, z1 + (2.5 - z1) * v)
        _cloth(m, [mat_], gable, 16, 4)
    for k in range(13):                                                           # bunting on a line across the front
        x = -3.0 + 0.5 * k
        z = 2.28 - 0.22 * math.sin(math.pi * k / 12)
        if k < 12:
            m.beam("t_rope", (x, -2.56, z), (x + 0.5, -2.56, 2.28 - 0.22 * math.sin(math.pi * (k + 1) / 12)), 0.012)
        if 0 < k < 12:
            m.box(("t_red", "t_blue", "t_paint_yellow", "t_green")[k % 4], (x, -2.56, z - 0.1), (0.16, 0.012, 0.2), rot=(0, math.radians(45), 0))
    if not plain:
        for k in range(6):                                                            # jars of preserves in a row, cloth caps tied on
            x = -2.4 + 0.24 * k
            # (build 3766: straight-sided tubs with flat white lids read as paint pots.) A preserve jar: a body that rounds in
            # at the shoulder to a threaded neck, a paper label round its middle, and a gingham-like cloth cap puffed over the
            # lid, tied on with string, its skirt hanging loose.
            col_ = ("t_jam_red", "t_jam_honey", "t_jam_peach")[k % 3]      # deep, glassy preserves (build 3769, linear color: paint colors read as plastic tubs)
            m.cyl(col_, (x, -2.2, 1.045), 0.062, 0.012, sides=28, r1=0.066, smooth=True)                # the rounded foot
            m.cyl(col_, (x, -2.2, 1.057), 0.066, 0.118, sides=28, smooth=True)                          # round, not eight-sided (build 3757)
            m.cyl(col_, (x, -2.2, 1.175), 0.066, 0.022, sides=28, r1=0.052, smooth=True)                # the shoulder
            m.cyl(col_, (x, -2.2, 1.197), 0.052, 0.012, sides=28, smooth=True)                          # the neck
            m.cyl("g_tan", (x, -2.2, 1.085), 0.0672, 0.042, sides=28, cap=False, smooth=True)           # the brown paper label
            m.text("t_iron", ("JAM", "HONEY", "PEACH")[k % 3], (x, -2.2 - 0.0685, 1.106), 0.022)      # written on the label, facing the fans
            cap_ = ("t_weave_red", "t_gingham", "t_weave_blue", "t_gingham", "t_weave_red", "t_weave_blue")[k]    # woven cloth, not plain white (build 3770: white caps read as plastic lids)
            m.cyl(cap_, (x, -2.2, 1.214), 0.058, 0.01, sides=28, r1=0.046, smooth=True)          # the cloth puffed over the lid
            m.cyl(cap_, (x, -2.2, 1.19), 0.074, 0.025, sides=28, r1=0.058, cap=False, smooth=True)  # its short skirt
            for q in range(11):                                                       # gathered into soft folds under the string
                a_ = 2 * math.pi * (q + 0.37 * k) / 11
                m.box(cap_, (x + 0.067 * math.cos(a_), -2.2 + 0.067 * math.sin(a_), 1.2 - 0.002 * (q % 3)), (0.008, 0.012, 0.026 + 0.004 * (q % 2)),
                      rot=(0, math.radians(-24), a_))
            m.cyl("t_rope", (x, -2.2, 1.203), 0.0545, 0.006, sides=28, smooth=True)                     # tied on with string
        for k in range(3):                                                            # pies cooling on the counter
            x = -0.6 + 0.55 * k
            m.cyl("t_galv", (x, -2.1, 1.045), 0.2, 0.035, sides=32, r1=0.23, smooth=True)
            m.cyl("g_tan", (x, -2.1, 1.075), 0.2, 0.05, sides=32, r1=0.15, smooth=True)
            for q in range(24):                                                       # the crimped crust round the edge
                a_ = 2 * math.pi * q / 24
                _ball(m, "g_tan", (x + 0.2 * math.cos(a_), -2.1 + 0.2 * math.sin(a_), 1.082), 0.024, seg=8)
            for q in range(3):                                                        # steam slits cut in the lid
                a_ = 2 * math.pi * q / 3 + 0.4
                m.box("t_wood_old", (x + 0.06 * math.cos(a_), -2.1 + 0.06 * math.sin(a_), 1.126), (0.05, 0.008, 0.004), rot=(0, 0, a_))
        m.box("t_iron", (1.3, -2.0, 1.105), (0.36, 0.26, 0.12))                       # a cash box, and a basket of apples
        # (B1984: the basket was a 12-sided tub and the apples 6-sided balls, about 68%.) A round woven basket with a rolled
        # rim, and round apples, a little squat, each with a dimple and a stalk; all smooth shaded.
        bm_ = m.bm
        # The wall is coils of straw, one on the next: seven rounded ridges up the outside, then the thicker rim coil.
        prof = [(0.17, 0.0)]
        for q in range(7):
            r_ = 0.196 + 0.058 * (q / 6) ** 0.8
            z_ = 0.006 + 0.023 * q
            prof += [(r_ - 0.004, z_), (r_ + 0.004, z_ + 0.0115), (r_ - 0.003, z_ + 0.023)]
        prof += [(0.262, 0.172), (0.258, 0.183), (0.245, 0.176), (0.234, 0.13)]
        seg_, rows_ = 32, []
        for r_, z_ in prof:
            rows_.append([bm_.verts.new((2.1 + r_ * math.cos(2 * math.pi * q / seg_), -2.1 + r_ * math.sin(2 * math.pi * q / seg_), 1.045 + z_)) for q in range(seg_)])
        fs_ = set()
        for i_ in range(len(rows_) - 1):
            for q in range(seg_):
                fs_.add(bm_.faces.new((rows_[i_][q], rows_[i_][(q + 1) % seg_], rows_[i_ + 1][(q + 1) % seg_], rows_[i_ + 1][q])))
        fs_.add(bm_.faces.new(list(reversed(rows_[0]))))
        for f_ in fs_:
            f_.smooth = True
        m._tag(fs_, "t_hay")
        m.cyl("t_hay", (2.1, -2.1, 1.045 + 0.1), 0.23, 0.02, sides=32)                # the straw the apples lie on
        for k in range(8):
            a_ = 0.9 * k
            rr_ = 0.125 if k < 7 else 0.0
            c_ = (2.1 + rr_ * math.cos(a_), -2.1 + rr_ * math.sin(a_), (1.205 if k < 7 else 1.27) + 0.012 * (k % 3))
            ap_ = bmesh.ops.create_uvsphere(bm_, u_segments=18, v_segments=12, radius=0.062)
            for v_ in ap_["verts"]:
                h_ = v_.co.z / 0.062
                rad_ = math.hypot(v_.co.x, v_.co.y) / 0.062
                v_.co.z *= 0.9
                v_.co.x *= 1 + 0.07 * h_; v_.co.y *= 1 + 0.07 * h_                    # broader at the shoulder than the base
                if abs(h_) > 0.8:
                    v_.co.z -= math.copysign(0.014 * (1 - rad_) ** 2 * 2.2, h_)       # the dimples at stalk and blossom
            tilt_ = Matrix.Rotation(0.35 * math.sin(k * 2.1), 4, 'X') @ Matrix.Rotation(0.3 * math.cos(k * 1.3), 4, 'Y')
            bmesh.ops.transform(bm_, matrix=Matrix.Translation(c_) @ tilt_, verts=ap_["verts"])
            af_ = {f for v in ap_["verts"] for f in v.link_faces}
            for f_ in af_:
                f_.smooth = True
            m._tag(af_, "t_red")          # all red: a squashed green one read as a bottle (build 3757)
            top_ = Matrix.Translation(c_) @ tilt_ @ Vector((0, 0, 0.05))
            m.cyl("t_wood_old", (top_.x, top_.y, top_.z), 0.003, 0.02, sides=5)
    for k, (x, y, z, mat_) in enumerate(((-2.2, 1.9, 0.25, "t_wood_old"), (-1.5, 1.95, 0.25, "t_wood"), (-1.9, 1.9, 0.75, "t_wood"), (2.0, 1.9, 0.25, "t_wood_old"))):
        m.box(mat_, (x, y, z), (0.6, 0.48, 0.48))                                 # crates stacked at the back, slatted
        for q in range(3):
            m.box(mat_, (x, y - 0.245, z - 0.16 + 0.16 * q), (0.62, 0.02, 0.12))
        for sx_ in (-1, 1):
            m.box("t_wood_old", (x + sx_ * 0.29, y - 0.25, z), (0.04, 0.025, 0.5))
        m.box("t_iron", (x, y - 0.255, z), (0.64, 0.01, 0.05))
    m.cyl("t_wood_old", (1.0, 1.8, 0), 0.3, 0.8, sides=28, smooth=True)          # a barrel, hooped
    for z in (0.15, 0.65):
        m.cyl("t_iron", (1.0, 1.8, z), 0.31, 0.04, sides=28, smooth=True)
    for k in range(11):                                                           # a string of bulbs under the front eave
        _ball(m, "lamp_bulb", (-2.75 + 0.55 * k, -2.7, 2.5 - 0.06 * math.sin(math.pi * k / 10)), 0.045, seg=6)
    m.cyl("t_iron", (-2.75, -2.7, 2.52), 0.008, 5.5, sides=4, rot=Matrix.Rotation(math.radians(90), 4, 'Y'))
    _fairtent_cloth(m)
    if plain:
        m.box("t_iron", (1.3, -2.0, 1.105), (0.36, 0.26, 0.12))                   # its cash box
        return m.finish()
    m.box("g_black", (-2.2, 2.43, 1.75), (0.7, 0.03, 0.9))                        # a chalked price board, lines of chalk on slate
    m.box("t_wood", (-2.2, 2.44, 1.75), (0.8, 0.02, 1.0))
    for k in range(5):
        m.box("t_white", (-2.25 + 0.03 * (k % 2), 2.41, 2.05 - 0.15 * k), (0.4 - 0.05 * (k % 3), 0.005, 0.03))
    m.box("t_wood", (0, 2.44, 1.9), (2.4, 0.04, 0.5))                             # a painted board on the back wall
    m.box("t_paint_yellow", (0, 2.415, 1.9), (2.2, 0.01, 0.34))
    m.text("t_red", "PIES  JAM  APPLES", (0, 2.408, 1.9), 0.2)                        # its lettering (build 3757: blank)
    return m.finish()


def c_xclog():
    m = Mesh("XcLog")
    rot = Matrix.Rotation(math.radians(90), 4, 'Y')
    _log(m, (-2.4, 0, 0.75), (2.4, 0, 0.75), 0.42, seed=2, taper=0.95, wander=0.02, sides=16)
    for x in (-1.8, 1.8):
        m.beam("t_wood_old", (x, -0.5, 0), (x, 0.5, 0.55), 0.2)
        m.beam("t_wood_old", (x, 0.5, 0), (x, -0.5, 0.55), 0.2)
    return m.finish()


def c_xcbrush():
    """A brush fence on the cross-country course (B1984): a box of old rails packed with cut birch twigs, trimmed level on
    top, between two white flag posts."""
    import random
    rnd = random.Random(77)
    m = Mesh("XcBrush")
    for sy in (-1, 1):                                                            # the box: rails on short posts
        for k in range(3):
            _log(m, (-2.05 - rnd.uniform(0, 0.08), sy * 0.54, 0.09 + 0.165 * k), (2.05 + rnd.uniform(0, 0.08), sy * 0.54, 0.09 + 0.165 * k), 0.083, seed=k + 9 * sy + 20, mat="t_bark", sides=7, rough=0.03)
        for x in (-1.35, 0, 1.35):
            m.cyl("t_timber", (x, sy * 0.66, -0.25), 0.055, 0.83, sides=7)
    for sx in (-1, 1):
        for k in range(3):
            m.box("t_timber", (sx * 1.95, 0, 0.09 + 0.165 * k), (0.07, 1.0, 0.155))
    m.box("t_brushwood", (0, 0, 0.42), (3.84, 0.8, 0.76))                        # the packed middle, dark between the twigs
    bm = m.bm
    sets = {"t_brushwood": [], "t_brushgreen": []}
    for k in range(1150):
        x, y = rnd.uniform(-1.92, 1.92), rnd.choice((-1, 1)) * (0.5 * rnd.random() ** 0.8)
        h_ = 1.13 + rnd.uniform(-0.07, 0.05)
        lx, ly = rnd.uniform(-0.1, 0.1), y * 0.16 + rnd.uniform(-0.04, 0.04)
        z0 = 0.4 if abs(y) > 0.38 else 0.72
        r_ = rnd.uniform(0.022, 0.036)
        a0 = rnd.uniform(0, math.tau)
        base = [bm.verts.new((x + r_ * math.cos(a0 + math.tau * q / 3), y + r_ * math.sin(a0 + math.tau * q / 3), z0)) for q in range(3)]
        tip = bm.verts.new((x + lx, y + ly, h_))
        sets["t_brushgreen" if k % 5 < 3 else "t_brushwood"].extend(bm.faces.new((base[q], base[(q + 1) % 3], tip)) for q in range(3))
    for mat, fs in sets.items():
        m._tag(fs, mat)
    for x in (-2.16, 2.16):                                                       # flag posts
        m.cyl("t_white", (x, 0, -0.2), 0.045, 2.15, sides=8, r1=0.035)
        m.box("t_red" if x > 0 else "t_white", (x + 0.17, 0, 1.82), (0.3, 0.012, 0.2))
    return m.finish()


# The lookout tower's stairs (B1689), shared with nothing else: a square spiral inside the legs, six flights of ten
# 0.2 m rises up to the deck at LOOKOUT_DECK. WorldTowerCheck.cs walks a player-sized body up the same path.
LOOKOUT_DECK = 12.0
LOOKOUT_IN, LOOKOUT_OUT = 1.35, 2.35      # inner and outer edge of the stairs, from the tower's middle


def _lookout_flight(k):
    """How flight k lies: a function from (along the flight, outward from the middle, height) to model space."""
    u, o = (1, 0), (0, 1)
    for _ in range(k):
        u, o = (-o[0], -o[1]), u
    return lambda a, b, z: (u[0] * a + o[0] * b, u[1] * a + o[1] * b, z)


def c_lookout():
    """A timber lookout tower you can climb: stairs with handrails go up inside the braced legs to an open railed deck,
    with a roofed bench along its back (+y) and a clear view to the front."""
    import random as _r
    rng = _r.Random(1689)
    m = Mesh("LookoutTower")
    T, IN, OUT, MID = LOOKOUT_DECK, LOOKOUT_IN, LOOKOUT_OUT, (LOOKOUT_IN + LOOKOUT_OUT) / 2
    posts = set()
    D, RAIL = 3.3, 1.3                                                            # half the deck; its railing's height

    def flat(p, q, mat, lo, hi):                                                  # an upright box between two plan points
        m.box(mat, ((p[0] + q[0]) / 2, (p[1] + q[1]) / 2, (lo + hi) / 2), (abs(p[0] - q[0]) + 0.06, abs(p[1] - q[1]) + 0.06, hi - lo))

    def railing(p, q, z, h):
        """Posts and three rails from p to q on a floor at z."""
        L = math.hypot(q[0] - p[0], q[1] - p[1])
        n = max(1, round(L / 1.2))
        for i in range(n + 1):
            x, y = p[0] + (q[0] - p[0]) * i / n, p[1] + (q[1] - p[1]) * i / n
            spot = (round(x, 2), round(y, 2), round(z, 2))
            if spot in posts:
                continue                                                          # two railings share a corner post
            posts.add(spot)
            m.box("t_timber", (x, y, z + h / 2 - 0.05), (0.09, 0.09, h + 0.1))
        for t, w in ((0.36, 0.05), (0.7, 0.05), (1.0, 0.07)):
            flat(p, q, "t_wood", z + h * t - w, z + h * t + 0.03)

    # legs, girts and cross braces
    def leg(sx, sy, z):
        r = 3.05 - 0.30 * z / T
        return (sx * r, sy * r, z)
    corners = ((-1, -1), (1, -1), (1, 1), (-1, 1))
    for c in corners:
        m.beam("t_timber", leg(*c, -1.4), leg(*c, T - 0.05), 0.28)
    for z0, z1 in ((0.3, 4.0), (4.0, 8.0), (8.0, T - 0.3)):
        for a, b in zip(corners, corners[1:] + corners[:1]):
            m.beam("t_timber", leg(*a, z1), leg(*b, z1), 0.18)
            if z0 < 1.0 and a == (-1, 1):
                continue                                                          # the way in
            m.beam("t_timber", leg(*a, z0), leg(*b, z1), 0.13)
            m.beam("t_timber", leg(*b, z0), leg(*a, z1), 0.13)

    # stairs
    for k in range(6):
        at, z0 = _lookout_flight(k), 2.0 * k
        across = k % 2 == 1                                                       # flights along y
        for i in range(1, 10):
            w = (0.32, OUT - IN + 0.02)
            c = at(-IN + 0.3 * (i - 0.5), MID, z0 + 0.2 * i - 0.03)
            m.box("t_wood", c, (w[1], w[0], 0.06) if across else (w[0], w[1], 0.06))
        for b in (IN - 0.04, OUT + 0.04):
            m.beam("t_timber", at(-IN - 0.12, b, z0 - 0.16), at(IN + 0.05, b, z0 + 1.80), 0.26 if not across else 0.07, 0.07 if not across else 0.26)
            for t in (-1.2, 0.0, 1.2):                                            # handrails, both sides
                zt = z0 + 0.1 + (t + IN) / 0.3 * 0.2
                m.beam("t_timber", at(t, b, zt - 0.25), at(t, b, zt + 1.0), 0.07)
            for h in (0.5, 1.0):
                m.beam("t_wood", at(-IN, b, z0 + 0.1 + h), at(IN, b, z0 + 1.9 + h), 0.06)
        if k < 5:                                                                 # the landing at its head
            z = z0 + 2.0
            c = at(MID, MID, z - 0.05)
            m.box("t_wood", c, (1.06, 1.06, 0.1))
            m.beam("t_timber", at(IN, IN, z - 0.17), leg(*[1 if v > 0 else -1 for v in c[:2]], z - 0.17), 0.14)
            m.beam("t_timber", at(IN - 0.04, OUT, z - 0.17), at(OUT, OUT, z - 0.17), 0.12)
            m.beam("t_timber", at(OUT, IN - 0.04, z - 0.17), at(OUT, OUT, z - 0.17), 0.12)
            railing(at(IN, OUT + 0.04, 0)[:2], at(OUT + 0.04, OUT + 0.04, 0)[:2], z, 1.0)
            railing(at(OUT + 0.04, OUT + 0.04, 0)[:2], at(OUT + 0.04, IN, 0)[:2], z, 1.0)
    # the foot: a plank landing, and steps on down for ground that falls away
    m.box("t_wood", (-MID, MID, -0.28), (1.06, 1.06, 0.6))
    for i in range(4):
        m.box("t_wood", (-OUT - 0.18 - 0.32 * i, MID, -0.44 - 0.18 * i), (0.34, 1.0, 0.6))
    railing((-OUT, OUT + 0.04), (-IN, OUT + 0.04), 0.02, 1.0)
    railing((-OUT, IN - 0.04), (-IN, IN - 0.04), 0.02, 1.0)

    # the deck, planked round the stairwell
    X0 = 0.30                                                                     # the well reaches this far over the flight below, for headroom
    n = 33
    for i in range(n):
        y = -D + (i + 0.5) * 2 * D / n
        wells = [] if y < -IN else [(IN - 0.05, OUT + 0.05)] if y < IN - 0.05 else [(X0, OUT + 0.05)] if y < OUT + 0.05 else []
        x = -D
        for a, b in wells + [(D, D)]:
            if a - x > 0.02:
                m.box("t_wood", ((x + a) / 2, y, T - 0.025 + rng.uniform(-0.004, 0.0)), (a - x, 2 * D / n - 0.012, 0.05))
            x = b
    for x in (-3.15, -2.1, -1.05, 0.0, X0 - 0.06, OUT + 0.12, 3.15):              # joists
        m.box("t_timber", (x, 0, T - 0.13), (0.1, 2 * D, 0.16))
    m.box("t_timber", (IN - 0.11, (-D + IN) / 2, T - 0.13), (0.1, D + IN - 0.1, 0.16))
    for sy in (-1, 1):
        m.box("t_timber", (0, sy * 2.76, T - 0.30), (2 * D, 0.2, 0.2))            # the beams the joists sit on
        m.box("t_timber", (0, sy * (D - 0.03), T - 0.12), (2 * D, 0.06, 0.24))    # and the fascia
        m.box("t_timber", (sy * (D - 0.03), 0, T - 0.12), (0.06, 2 * D, 0.24))
    e = D - 0.08
    for p, q in (((-e, -e), (e, -e)), ((e, -e), (e, e)), ((e, e), (0.2, e)), ((-e, -e), (-e, 1.9))):
        railing(p, q, T, RAIL)
    railing((IN - 0.06, -IN), (IN - 0.06, IN - 0.1), T, 1.1)                      # round the stairwell, open where you step off
    railing((X0 - 0.04, IN - 0.1), (IN - 0.06, IN - 0.1), T, 1.1)
    railing((X0 - 0.04, IN - 0.1), (X0 - 0.04, OUT + 0.1), T, 1.1)
    railing((X0 - 0.04, OUT + 0.1), (OUT + 0.1, OUT + 0.1), T, 1.1)
    railing((OUT + 0.1, OUT + 0.1), (OUT + 0.1, -IN), T, 1.1)

    # the shelter: board walls at the back and ends, a bench, windows that glow at night
    xa, xb, ya, yb, H = -e, 0.1, 1.9, e, 2.35
    for x in (xa, xb):
        for y in (ya, yb):
            m.box("t_timber", (x, y, T + H / 2), (0.14, 0.14, H))
        m.box("t_wood_old", (x, (ya + yb) / 2, T + 0.55), (0.06, yb - ya, 1.1))
        m.box("t_glass", (x, (ya + yb) / 2, T + 1.55), (0.04, yb - ya - 0.14, 0.9))
        m.box("t_wood_old", (x, (ya + yb) / 2, T + 2.17), (0.06, yb - ya, 0.36))
    m.box("t_wood_old", ((xa + xb) / 2, yb, T + 0.6), (xb - xa, 0.06, 1.2))
    m.box("t_wood_old", ((xa + xb) / 2, yb, T + 2.17), (xb - xa, 0.06, 0.36))
    m.box("t_glass", ((xa + xb) / 2, yb, T + 1.6), (xb - xa - 0.14, 0.04, 0.8))
    for x in (-2.15, -1.0):
        m.box("t_timber", (x, yb, T + 1.6), (0.08, 0.09, 0.8))
    m.box("t_timber", ((xa + xb) / 2, ya, T + H - 0.06), (xb - xa + 0.14, 0.14, 0.14))
    _prism(m, "t_roof_brown", ((xa + xb) / 2, (ya + yb) / 2, T + H - 0.02), xb - xa + 0.6, yb - ya + 0.7, 0.75)
    m.box("t_wood", (-1.55, 2.86, T + 0.42), (2.7, 0.46, 0.06))                    # bench
    for x in (-2.7, -1.55, -0.4):
        m.box("t_timber", (x, 2.86, T + 0.2), (0.08, 0.4, 0.4))
    seats_along(-2.8, 2.76, -0.3, 2.76, T + 0.45, 0, -1)
    return m.finish()


def c_railstation():
    """Juniper Junction's depot on its platform. The waiting room can be walked into (B1438): steps up each end of the
    platform, an open door, benches, a ticket window with a grille, a stove, a clock and a notice board."""
    m = Mesh("RailStation")
    P = 0.9                                                                       # the platform's top
    m.box("c_concrete", (0, 1.0, (P - 0.03) / 2), (22.0, 4.0, P - 0.03))          # the platform along the track, decked with planks (B1984)
    import random as _r
    rnd = _r.Random(6700)
    for k in range(18):
        y = -1.0 + 4.0 * (k + 0.5) / 18
        cut = [-11.0] + sorted(rnd.uniform(-9, 9) for _ in range(3)) + [11.0]
        for a_, b_ in zip(cut, cut[1:]):
            if b_ - a_ > 0.05:
                m.box("t_wood_gray" if rnd.random() < 0.6 else "t_wood_old", ((a_ + b_) / 2, y, P - 0.018 + rnd.uniform(-0.003, 0.002)), (b_ - a_ - 0.008, 4.0 / 18 - 0.01, 0.036))
    m.box("t_timber", (0, -1.03, P - 0.11), (22.06, 0.1, 0.22))                   # its edge beam, a white line along it, and brick below
    m.box("t_white", (0, -0.86, P + 0.003), (21.9, 0.10, 0.006))
    m.box("t_brick", (0, -1.01, (P - 0.2) / 2 - 0.1), (22.02, 0.04, P - 0.02))
    m.box("c_concrete", (0, 6.0, P / 2), (12.4, 6.4, P))                          # the depot stands on it too
    for sx in (-1, 1):                                                            # steps up each end, rises of 0.225 m
        for k in range(4):
            top = P - 0.225 * (k + 1)
            m.box("c_concrete", (sx * (11.15 + 0.3 * k), 1.0, (top - 0.5) / 2), (0.32, 2.4, top + 0.5))
    X0, Y0, W, D, H = 0, 6.0, 12.0, 6.0, 4.0
    DX = 0.8
    for sx in (-1, 1):                                                            # front wall with the doorway
        m.box("t_siding_yellow", (sx * (W / 2 + DX) / 2, Y0 - D / 2 + 0.1, P + (H - P) / 2), (W / 2 - DX, 0.2, H - P))
    m.box("t_siding_yellow", (0, Y0 - D / 2 + 0.1, 3.25 + (H - 3.25) / 2), (2 * DX, 0.2, H - 3.25))
    m.box("t_siding_yellow", (0, Y0 + D / 2 - 0.1, P + (H - P) / 2), (W, 0.2, H - P))
    for sx in (-1, 1):
        m.box("t_siding_yellow", (sx * (W / 2 - 0.1), Y0, P + (H - P) / 2), (0.2, D, H - P))
    m.box("t_wood", (0, Y0, P + 0.015), (W - 0.4, D - 0.4, 0.03))                 # plank floor
    m.box("t_wood", (0, Y0, H - 0.03), (W, D, 0.06))                              # plank ceiling
    for k in range(int(W / 0.3)):
        m.box("t_wood_old", (-W / 2 + 0.3 * (k + 0.5), Y0, H - 0.061), (0.012, D - 0.1, 0.004))
    _prism(m, "t_roof_brown", (0, 6.0, 4.0), 13.6, 9.6, 2.0)
    for sx in (-1, 1):
        m.box("t_trim", (sx * (DX + 0.06), 2.95, (P + 3.25) / 2), (0.12, 0.2, 3.25 - P))
    m.box("t_trim", (0, 2.95, 3.32), (2 * DX + 0.3, 0.2, 0.14))
    m.box("t_wood", (DX + 0.1, 3.65, P + 1.05), (0.07, 1.25, 2.1))                # the door, open inward
    for x in (-4, -2.2, 2.2, 4):
        m.box("t_glass", (x, 2.95, 2.1), (1.0, 0.1, 1.2))
        m.box("t_glass", (x, 3.23, 2.1), (1.0, 0.04, 1.2))
    yb = Y0 + D / 2                                                               # the back and the ends were blank walls (B1984, build 3766): windows, corner boards, water table, freight door
    for x in (-4.3, -1.9, 4.3):
        for y_, z_, w_, h_, d_ in ((yb + 0.02, 2.35, 1.0, 1.35, 0.04), (yb + 0.045, 2.35 + 0.02, 0.05, 1.35, 0.05), (yb + 0.045, 2.45, 1.0, 0.05, 0.05)):
            m.box("t_glass" if d_ == 0.04 else "t_trim", (x, y_, z_), (w_, d_, h_))
        for dz in (-0.72, 0.72):
            m.box("t_trim", (x, yb + 0.05, 2.35 + dz), (1.26, 0.1, 0.12))
        for dx in (-0.56, 0.56):
            m.box("t_trim", (x + dx, yb + 0.046, 2.35), (0.12, 0.09, 1.5))
        m.box("t_trim", (x, yb + 0.09, 1.56), (1.36, 0.16, 0.06))
    for sx in (-1, 1):
        xe = sx * W / 2
        for y in (Y0 - 1.3, Y0 + 1.3):
            m.box("t_glass", (xe + sx * 0.02, y, 2.35), (0.04, 0.9, 1.35))
            m.box("t_trim", (xe + sx * 0.045, y, 2.37), (0.05, 0.05, 1.35))
            m.box("t_trim", (xe + sx * 0.045, y, 2.45), (0.05, 0.9, 0.05))
            for dz in (-0.72, 0.72):
                m.box("t_trim", (xe + sx * 0.05, y, 2.35 + dz), (0.1, 1.16, 0.12))
            for dy in (-0.51, 0.51):
                m.box("t_trim", (xe + sx * 0.046, y + dy, 2.35), (0.09, 0.12, 1.5))
        m.box("t_trim", (xe + sx * 0.02, Y0, P + 0.1), (0.06, D + 0.1, 0.2))
        for y in (Y0 - D / 2, yb):
            m.box("t_trim", (xe, y, P + (H - P) / 2), (0.18, 0.18, H - P - 0.01))
    m.box("t_trim", (0, yb + 0.02, P + 0.1), (W - 0.2, 0.06, 0.2))
    m.box("t_trim", (0, yb + 0.02, H - 0.12), (W - 0.2, 0.06, 0.2))
    m.box("t_wood_old", (1.4, yb + 0.06, P + 1.2), (1.9, 0.06, 2.3))              # the freight door hangs on a rail
    for k in range(9):
        m.box("t_wood_old", (1.4 - 0.84 + 0.21 * k, yb + 0.095, P + 1.2), (0.2, 0.02, 2.28))
    for z in (P + 0.35, P + 2.1):
        m.box("t_wood_old", (1.4, yb + 0.115, z), (1.86, 0.03, 0.16))
    m.beam("t_wood_old", (0.6, yb + 0.113, P + 0.44), (2.2, yb + 0.113, P + 2.02), 0.03, 0.15)
    m.box("t_iron", (2.0, yb + 0.1, P + 2.5), (3.4, 0.05, 0.07))
    for x in (0.8, 2.0):
        m.box("t_iron", (x, yb + 0.14, P + 2.38), (0.07, 0.03, 0.34))
    for x in (-5.5, -1.85, 1.85, 5.5):                                            # canopy posts over the platform: chamfered, with curved brackets (B1984)
        m.box("t_trim", (x, 1.6, P + 1.55), (0.16, 0.16, 3.1))
        m.box("t_trim", (x, 1.6, P + 0.16), (0.24, 0.24, 0.32))
        m.box("t_trim", (x, 1.6, P + 2.35), (0.21, 0.21, 0.06))
        for dx, dy in ((-1, 0), (1, 0), (0, 1)):
            arc = [(x + dx * 0.72 * (1 - math.cos(q)), 1.6 + dy * 0.72 * (1 - math.cos(q)), P + 2.38 + 0.66 * math.sin(q)) for q in (0.0, 0.4, 0.8, 1.2, math.pi / 2)]
            for a_, b_ in zip(arc, arc[1:]):
                m.beam("t_trim", a_, b_, 0.07, 0.07)
    m.box("t_trim", (0, 1.6, P + 3.14), (13.2, 0.16, 0.2))                        # the beam along them
    for k in range(23):                                                           # rafter tails under both eaves
        x = -6.6 + 0.6 * k
        m.beam("t_trim", (x, 1.25, 4.03), (x, 2.95, 4.03 + 1.7 * 2.0 / 4.8 - 0.16), 0.07, 0.11)
        m.beam("t_trim", (x, 10.75, 4.03), (x, 9.05, 4.03 + 1.7 * 2.0 / 4.8 - 0.16), 0.07, 0.11)
    for sy in (-1, 1):
        m.box("t_trim", (0, 6.0 + sy * 4.82, 4.02), (13.7, 0.05, 0.17))           # fascia and gutter
        _tube(m, "t_galv", [(-6.85, 6.0 + sy * 4.9, 4.03), (6.85, 6.0 + sy * 4.9, 4.0)], 0.06, sides=8)
    for sx in (-1, 1):
        for sy in (-1, 1):
            m.beam("t_trim", (sx * 6.83, 6.0 + sy * 4.85, 4.0), (sx * 6.83, 6.0, 6.03), 0.05, 0.2)        # bargeboards up the gables
            m.box("t_trim", (sx * 6.03, 6.0 + sy * 2.97, (P + 4.0) / 2), (0.14, 0.14, 4.0 - P))             # corner boards
        m.box("t_trim", (sx * 6.02, 6.0, P + 0.12), (0.06, 6.0, 0.24))
        m.box("t_trim", (sx * 6.02, 6.0, 3.9), (0.06, 6.0, 0.2))
        for y in (4.6, 7.4):                                                      # windows in the end walls, blind behind their panes
            m.box("t_glass", (sx * 6.02, y, 2.35), (0.05, 0.9, 1.3))
            for dy in (-0.5, 0.5):
                m.box("t_trim", (sx * 6.04, y + dy, 2.35), (0.08, 0.1, 1.5))
            for dz in (-0.7, 0.7):
                m.box("t_trim", (sx * 6.04, y, 2.35 + dz), (0.1, 1.16, 0.1))
            m.box("t_trim", (sx * 6.05, y, 2.35), (0.04, 0.9, 0.05))
            m.box("t_trim", (sx * 6.05, y, 2.35), (0.04, 0.04, 1.3))
    for sx in (-1, 1):
        m.box("t_trim", (sx * (W / 2 + DX + 0.15) / 2, 2.98, P + 0.12), (W / 2 - DX - 0.15, 0.06, 0.24))
    m.box("t_trim", (0, 9.02, P + 0.12), (W, 0.06, 0.24))
    for x in (-4, -2.2, 2.2, 4):                                                  # the front windows' frames, sashes and sills
        for dx in (-0.56, 0.56):
            m.box("t_trim", (x + dx, 2.93, 2.1), (0.12, 0.1, 1.42))
        m.box("t_trim", (x, 2.93, 2.78), (1.3, 0.1, 0.14))
        m.box("t_trim", (x, 2.89, 1.43), (1.34, 0.2, 0.08))
        m.box("t_trim", (x, 2.91, 2.1), (1.0, 0.06, 0.06))
        for dx in (-0.17, 0.17):
            m.box("t_trim", (x + dx, 2.915, 2.1), (0.03, 0.05, 1.2))
    m.box("t_brick", (4.6, 8.2, 6.0), (0.62, 0.62, 2.4))                          # the stove's chimney
    m.box("t_brick", (4.6, 8.2, 7.12), (0.74, 0.74, 0.14))
    _round(m, "g_clay", (4.6, 8.2, 7.19), [(0.15, 0.0), (0.12, 0.05), (0.11, 0.3), (0.13, 0.33)], 14, lid="g_black")
    m.box("t_trim", (0, 2.93, 3.6), (4.14, 0.06, 0.72))
    m.box("t_sign", (0, 2.89, 3.6), (4.0, 0.08, 0.6))
    for x in (-3.1, 3.1):                                                         # lanterns on brackets by the door
        m.beam("t_iron", (x, 2.96, 3.05), (x, 2.62, 3.1), 0.025)
        _lantern(m, (x, 2.62, 2.75), hung=True)
    # a baggage wagon at the far end of the platform, loaded; milk cans and a mail sack waiting by the wall
    bx, by = -8.9, 2.1
    m.box("t_wood_old", (bx, by, P + 0.62), (2.1, 0.95, 0.07))
    for k in range(7):
        m.box("t_wood_gray", (bx - 0.9 + 0.3 * k, by, P + 0.665), (0.27, 0.99, 0.025))
    for dx in (-0.72, 0.72):
        for sy in (-1, 1):
            r_ = 0.27 if dx < 0 else 0.22
            _tube(m, "t_rust", [(bx + dx + r_ * math.cos(math.tau * q / 20), by + sy * 0.5, P + 0.02 + r_ + r_ * math.sin(math.tau * q / 20)) for q in range(20)], 0.02, sides=6, closed=True)
            for q in range(8):
                m.beam("t_wood_old", (bx + dx, by + sy * 0.5, P + 0.02 + r_), (bx + dx + r_ * math.cos(math.tau * q / 8), by + sy * 0.5, P + 0.02 + r_ + r_ * math.sin(math.tau * q / 8)), 0.022)
        m.beam("t_iron", (bx + dx, by - 0.52, P + 0.02 + r_), (bx + dx, by + 0.52, P + 0.02 + r_), 0.035)
        for dy in (-0.4, 0.4):
            m.beam("t_wood_old", (bx + dx * 1.37, by + dy, P + 0.64), (bx + dx * 1.37, by + dy, P + 1.45), 0.05)
        m.box("t_wood_old", (bx + dx * 1.37, by, P + 1.42), (0.05, 0.9, 0.07))
    m.box("t_leather", (bx - 0.45, by, P + 0.9), (0.85, 0.5, 0.44))               # a trunk with its straps, a crate, two bags
    for dx in (-0.25, 0.25):
        m.box("t_wood_old", (bx - 0.45 + dx, by, P + 0.9), (0.05, 0.515, 0.455))
    for k in range(3):
        for sy in (-1, 1):
            m.box("t_wood", (bx + 0.42, by + sy * 0.26, P + 0.755 + 0.15 * k), (0.62, 0.02, 0.13))
        for sx in (-1, 1):
            m.box("t_wood", (bx + 0.42 + sx * 0.3, by, P + 0.755 + 0.15 * k), (0.02, 0.5, 0.13))
    m.box("t_wood", (bx + 0.42, by, P + 1.12), (0.64, 0.56, 0.02))
    m.box("g_leather", (bx - 0.35, by + 0.05, P + 1.25), (0.5, 0.2, 0.26), rot=(0, 0, 0.2))
    for k, (x, y) in enumerate(((7.2, 2.55), (7.56, 2.62), (7.36, 2.28))):
        _round(m, "t_galv", (x, y, P), [(0.155, 0.0), (0.165, 0.02), (0.165, 0.38), (0.15, 0.44), (0.09, 0.53), (0.09, 0.60), (0.125, 0.635), (0.12, 0.65), (0.05, 0.665)], 20, lid="t_galv", base="t_galv")
        for q in (-1, 1):
            _tube(m, "t_galv", [(x + q * 0.15, y, P + 0.46), (x + q * 0.20, y, P + 0.50), (x + q * 0.19, y, P + 0.56), (x + q * 0.10, y, P + 0.56)], 0.011, sides=5)
    m.box("t_iron", (-5.2, 2.93, P + 1.5), (0.24, 0.12, 0.34))                    # the track telephone's box
    # inside: benches along the walls, the ticket window at the back, a stove, a clock and a notice board
    for (ax, fixed, a0, a1) in (("x", Y0 - D / 2 + 0.215, -5.8, 5.8), ("x", Y0 + D / 2 - 0.215, -5.8, 5.8),
                                ("y", -5.785, Y0 - D / 2 + 0.2, Y0 + D / 2 - 0.2), ("y", 5.785, Y0 - D / 2 + 0.2, Y0 + D / 2 - 0.2)):
        runs = [(a0, -DX - 0.12), (DX + 0.12, a1)] if (ax == "x" and fixed < Y0) else [(a0, a1)]
        for r0, r1 in runs:                                                       # beadboard wainscot and its chair rail
            c_, L_ = (r0 + r1) / 2, r1 - r0
            if ax == "x":
                m.box("t_wood", (c_, fixed, P + 0.3), (L_, 0.03, 0.6))
                m.box("t_trim", (c_, fixed + (0.02 if fixed < Y0 else -0.02), P + 0.62), (L_, 0.05, 0.06))
                for k in range(int(L_ / 0.12)):
                    m.box("t_wood_old", (r0 + 0.06 + 0.12 * k, fixed + (0.016 if fixed < Y0 else -0.016), P + 0.3), (0.01, 0.005, 0.58))
            else:
                sgn = 1 if fixed < 0 else -1
                m.box("t_wood", (fixed, c_, P + 0.3), (0.03, L_, 0.6))
                m.box("t_trim", (fixed + 0.02 * sgn, c_, P + 0.62), (0.05, L_, 0.06))
    zlo, zhi = P + 0.65, H - 0.06                                                 # cream plaster over the wainscot: the outside boards were glaring
    m.box("t_plaster", (0, Y0 + D / 2 - 0.205, (zlo + zhi) / 2), (W - 0.4, 0.01, zhi - zlo))
    for sx in (-1, 1):
        m.box("t_plaster", (sx * (W / 2 - 0.205), Y0, (zlo + zhi) / 2), (0.01, D - 0.4, zhi - zlo))
        for x0_, x1_ in ((DX + 0.12, 1.7), (2.7, 3.5), (4.5, 5.8)):               # between the front windows and the door
            m.box("t_plaster", (sx * (x0_ + x1_) / 2, Y0 - D / 2 + 0.205, (zlo + 2.7) / 2), (x1_ - x0_, 0.01, 2.7 - zlo))
        m.box("t_plaster", (sx * (DX + 0.12 + 5.8) / 2, Y0 - D / 2 + 0.205, (2.7 + zhi) / 2), (5.8 - DX - 0.12, 0.01, zhi - 2.7))
    m.box("t_plaster", (0, Y0 - D / 2 + 0.205, (3.4 + zhi) / 2), (2 * DX + 0.24, 0.01, zhi - 3.4))
    for x in (-3.0, 0.0, 3.0):                                                    # ceiling beams
        m.box("t_wood_old", (x, Y0, H - 0.17), (0.2, D - 0.4, 0.22))
    def waiting(x, y, L, f):
        """A slatted waiting-room bench facing f (+1 or -1 along y): dished seat, leaning back, shaped ends with arms (B1984: plain planks)."""
        for v, dz in ((-0.165, 0.0), (-0.085, -0.008), (-0.005, -0.008), (0.075, 0.0), (0.155, 0.006)):
            m.box("t_wood", (x, y + f * v, P + 0.462 + dz), (L, 0.07, 0.026))
        for k in range(5):
            m.box("t_wood", (x, y - f * (0.196 + 0.008 * k), P + 0.565 + 0.098 * k), (L - 0.02, 0.022, 0.082), rot=(f * 0.1, 0, 0))
        m.box("t_wood_old", (x, y - f * 0.236, P + 1.05), (L + 0.04, 0.05, 0.05))
        for dx in ((-0.5, 0.5) if L < 2.0 else (-0.5, 0.0, 0.5)):
            xe, end = x + dx * (L - 0.05), dx != 0.0
            m.box("t_wood_old", (xe, y + f * 0.15, P + (0.33 if end else 0.22)), (0.055, 0.055, 0.66 if end else 0.44))
            m.box("t_wood_old", (xe, y - f * 0.19, P + 0.22), (0.055, 0.055, 0.44))
            m.beam("t_wood_old", (xe, y - f * 0.185, P + 0.43), (xe, y - f * 0.222, P + 1.03), 0.05, 0.03)
            m.box("t_wood_old", (xe, y - f * 0.02, P + 0.425), (0.045, 0.32, 0.05))
            m.box("t_wood_old", (xe, y - f * 0.02, P + 0.13), (0.035, 0.30, 0.04))
            if end:
                m.box("t_wood", (xe, y - f * 0.015, P + 0.675), (0.07, 0.42, 0.028))
    for x in (-3.4, 3.4):                                                         # back-to-back benches in the middle
        for sy in (-1, 1):
            waiting(x, Y0 + 0.1 + sy * 0.28, 2.4, sy)
            seats_along(x - 0.9, Y0 + 0.1 + sy * 0.28, x + 0.9, Y0 + 0.1 + sy * 0.28, P + 0.475, 0.0, sy, 0.42, 0.475)   # B1444
    m.box("t_leather", (-1.9, Y0 - 1.9, P + 0.25), (0.9, 0.5, 0.5))               # a trunk waiting by the door
    m.box("t_iron", (-1.9, Y0 - 1.9, P + 0.4), (0.92, 0.52, 0.04))
    m.box("g_leather", (-1.25, Y0 - 2.0, P + 0.18), (0.45, 0.22, 0.36))           # and a carpet bag
    m.box("g_black", (2.6, Y0 + 2.77, 2.5), (1.6, 0.03, 1.0))                     # the departures board
    m.box("t_wood", (2.6, Y0 + 2.78, 2.5), (1.75, 0.02, 1.15))
    _letters(m, "g_gold", "DEPARTURES", 2.13, Y0 + 2.753, 2.84, 0.09)
    for k, (town, at) in enumerate((("WILD OAKS", "8:15"), ("UNION STATION", "9:40"), ("GULL HARBOR", "12:05"), ("WESTPORT", "3:30"))):
        _letters(m, "t_white", town, 1.9, Y0 + 2.753, 2.655 - 0.155 * k, 0.07)
        _letters(m, "g_gold", at, 2.99, Y0 + 2.753, 2.655 - 0.155 * k, 0.07)
    for x in (-4.2, 3.6):
        waiting(x, Y0 - 2.35, 2.6, 1)                                             # a bench by the front windows
        seats_along(x - 1.0, Y0 - 2.35, x + 1.0, Y0 - 2.35, P + 0.48, 0.0, 1.0, 0.45, 0.48)   # B1444
    m.box("t_wood_old", (-1.5, Y0 + 2.24, P + 0.06), (3.16, 0.86, 0.12))          # ticket counter: plinth, body, framed panels, molded top
    m.box("t_wood_old", (-1.5, Y0 + 2.22, P + 0.60), (3.2, 0.88, 1.0))
    for z_, h_ in ((0.17, 0.11), (1.03, 0.10)):
        m.box("t_wood", (-1.5, Y0 + 1.765, P + z_), (3.22, 0.035, h_))
    for k in range(6):
        m.box("t_wood", (-3.06 + 0.624 * k, Y0 + 1.766, P + 0.60), (0.10, 0.033, 0.76))
    for k in range(5):
        x_ = -2.748 + 0.624 * k
        m.box("t_wood", (x_, Y0 + 1.772, P + 0.60), (0.38, 0.018, 0.62))
        for dx, dz, sx_, sz_ in ((-0.225, 0, 0.018, 0.74), (0.225, 0, 0.018, 0.74), (0, -0.342, 0.44, 0.018), (0, 0.342, 0.44, 0.018)):
            m.box("t_wood_old", (x_ + dx, Y0 + 1.762, P + 0.60 + dz), (sx_, 0.022, sz_))
    for sx in (-1, 1):                                                            # its two ends, framed the same way
        for dy in (-0.36, 0.36):
            m.box("t_wood", (-1.5 + sx * 1.612, Y0 + 2.22 + dy, P + 0.60), (0.03, 0.10, 0.98))
        for z_ in (0.17, 1.03):
            m.box("t_wood", (-1.5 + sx * 1.611, Y0 + 2.22, P + z_), (0.028, 0.62, 0.11))
    m.box("t_wood_old", (-1.5, Y0 + 2.18, P + 1.095), (3.34, 1.0, 0.03))
    for k in range(4):
        m.box("t_wood", (-1.5, Y0 + 1.765 + 0.265 * k, P + 1.13), (3.44, 0.262, 0.04))
    for x in (-4, -2.2, 2.2, 4):                                                  # window frames inside
        for dz in (-0.63, 0.63):
            m.box("t_trim", (x, Y0 - D / 2 + 0.26, 2.1 + dz), (1.16, 0.05, 0.08))
        for dx in (-0.55, 0.55):
            m.box("t_trim", (x + dx, Y0 - D / 2 + 0.256, 2.1), (0.08, 0.05, 1.18))
    for sx in (-1, 1):                                                            # barn lanterns on the side walls, clear of the notice board
        ly = 0.9 if sx > 0 else -1.1
        m.beam("t_iron", (sx * 5.79, Y0 + ly, 2.66), (sx * 5.58, Y0 + ly, 2.66), 0.018)
        m.beam("t_iron", (sx * 5.79, Y0 + ly, 2.48), (sx * 5.66, Y0 + ly, 2.655), 0.012)
        m.box("t_iron", (sx * 5.79, Y0 + ly, 2.57), (0.012, 0.05, 0.26))
        _lantern(m, (sx * 5.61, Y0 + ly, 2.32), hung=True)
    for k in range(21):                                                           # the brass grille over it, with the ticket window open in the middle
        x_ = -2.9 + 0.14 * k
        lo = P + (1.60 if abs(x_ + 1.5) < 0.26 else 1.15)
        _tube(m, "g_gold", [(x_, Y0 + 1.82, lo), (x_, Y0 + 1.82, P + 2.06)], 0.007, sides=6)
    for z_ in (1.60, 2.06):
        _tube(m, "g_gold", [(-2.93, Y0 + 1.82, P + z_), (-0.07, Y0 + 1.82, P + z_)], 0.012, sides=8)
    for x_ in (-2.93, -1.79, -1.21, -0.07):
        _tube(m, "g_gold", [(x_, Y0 + 1.82, P + 1.15), (x_, Y0 + 1.82, P + (2.10 if abs(x_ + 1.5) > 1 else 1.62))], 0.016, sides=8)
        _round(m, "g_gold", (x_, Y0 + 1.82, P + 1.15), [(0.034, 0.0), (0.034, 0.01), (0.02, 0.022)], 12, lid="g_gold")
    for x_ in (-2.93, -0.07):
        _round(m, "g_gold", (x_, Y0 + 1.82, P + 2.10), [(0.016, 0.0), (0.03, 0.02), (0.03, 0.035), (0.012, 0.055)], 12, lid="g_gold")
    _round(m, "t_iron", (-1.02, Y0 + 1.72, P + 1.15), [(0.045, 0.0), (0.045, 0.012)], 14, lid="t_iron")          # the desk bell
    _round(m, "g_gold", (-1.02, Y0 + 1.72, P + 1.162), [(0.042, 0.0), (0.038, 0.02), (0.022, 0.036), (0.006, 0.042), (0.006, 0.05)], 14, lid="g_gold")
    for k in range(5):                                                            # a pile of timetables
        m.box(("t_white", "g_cream")[k % 2], (-2.3, Y0 + 1.95, P + 1.154 + 0.006 * k), (0.2, 0.14, 0.005), rot=(0, 0, 0.06 * ((k * 3) % 4 - 1)))
    m.box("t_wood", (-1.5, Y0 + 2.62, P + 2.4), (3.2, 0.34, 0.05))                # a shelf of ledgers and parcels behind
    for sx in (-1.4, 0, 1.4):
        m.box("t_wood_old", (-1.5 + sx, Y0 + 2.68, P + 2.3), (0.05, 0.2, 0.16))   # its brackets
    x_ = -2.95
    for k in range(17):
        w_, h_ = 0.05 + 0.012 * (k * 7 % 4), 0.24 + 0.02 * (k * 5 % 4)
        m.box(("t_leather", "t_wood_old", "t_blue", "g_leather", "t_red")[k * 3 % 5], (x_ + w_ / 2, Y0 + 2.62, P + 2.425 + h_ / 2), (w_, 0.2, h_))
        x_ += w_ + 0.006
    for x_, w_, h_ in ((-1.35, 0.42, 0.26), (-0.85, 0.32, 0.2), (-0.4, 0.4, 0.3)):   # parcels tied with string
        m.box("t_canvas", (x_, Y0 + 2.62, P + 2.425 + h_ / 2), (w_, 0.24, h_))
        m.box("t_rope", (x_, Y0 + 2.62, P + 2.425 + h_ / 2), (0.014, 0.25, h_ + 0.01))
        m.box("t_rope", (x_, Y0 + 2.62, P + 2.425 + h_ / 2), (w_ + 0.01, 0.25, 0.014))
    m.box("t_wood_old", (-1.5, Y0 + 2.77, P + 1.76), (2.9, 0.05, 0.96))           # the ticket rack on the wall: pigeonholes with tickets
    for k in range(9):
        m.box("t_wood", (-2.95 + 0.3625 * k, Y0 + 2.7, P + 1.76), (0.025, 0.12, 0.96))
    for k in range(5):
        m.box("t_wood", (-1.5, Y0 + 2.7, P + 1.28 + 0.24 * k), (2.925, 0.12, 0.025))
    for i_ in range(8):
        for k in range(4):
            if (i_ * 3 + k * 5) % 7:
                h_ = 0.09 + 0.02 * ((i_ + k) % 4)
                m.box(("t_white", "g_cream", "t_canvas")[(i_ + 2 * k) % 3], (-2.77 + 0.3625 * i_, Y0 + 2.72, P + 1.2925 + 0.24 * k + h_ / 2), (0.2, 0.05, h_))
    for sy_ in (-1, 1):                                                           # a picture rail round the room
        m.box("t_wood_old", (0, Y0 + sy_ * (D / 2 - 0.22), H - 0.42), (W - 0.4, 0.03, 0.07))
    for sx in (-1, 1):
        m.box("t_wood_old", (sx * (W / 2 - 0.22), Y0, H - 0.42), (0.03, D - 0.4, 0.07))
    sv = (4.6, Y0 + 2.2, P)                                                       # pot-belly stove: it was a black box
    m.box("t_stone", (4.6, Y0 + 2.2, P + 0.05), (1.15, 1.05, 0.05))
    for a in (math.pi / 4, 3 * math.pi / 4, 5 * math.pi / 4, 7 * math.pi / 4):
        m.beam("t_iron", (4.6 + 0.27 * math.cos(a), Y0 + 2.2 + 0.27 * math.sin(a), P + 0.07), (4.6 + 0.2 * math.cos(a), Y0 + 2.2 + 0.2 * math.sin(a), P + 0.25), 0.04)
    _round(m, "t_iron", sv, [(0.25, 0.20), (0.27, 0.23), (0.27, 0.30), (0.22, 0.33), (0.24, 0.40), (0.295, 0.50), (0.31, 0.58), (0.295, 0.66), (0.235, 0.76), (0.215, 0.82), (0.215, 0.90), (0.27, 0.92), (0.27, 0.95)], 24, base="t_iron", lid="t_iron")
    m.box("t_iron", (4.6, Y0 + 1.895, P + 0.57), (0.22, 0.03, 0.2))               # its door, latch and damper
    for dx in (-0.06, 0.0, 0.06):
        m.box("lamp_bulb", (4.6 + dx, Y0 + 1.877, P + 0.55), (0.02, 0.004, 0.09))
    m.box("g_gold", (4.49, Y0 + 1.875, P + 0.63), (0.05, 0.02, 0.018))
    m.box("t_iron", (4.6, Y0 + 1.935, P + 0.27), (0.2, 0.03, 0.06))
    _tube(m, "g_gold", [(4.6 + 0.36 * math.cos(math.tau * q / 24), Y0 + 2.2 + 0.36 * math.sin(math.tau * q / 24), P + 0.42) for q in range(24)], 0.009, sides=6, closed=True)
    for q in range(4):
        a = math.tau * (q + 0.5) / 4
        m.beam("t_iron", (4.6 + 0.24 * math.cos(a), Y0 + 2.2 + 0.24 * math.sin(a), P + 0.42), (4.6 + 0.36 * math.cos(a), Y0 + 2.2 + 0.36 * math.sin(a), P + 0.42), 0.012)
    _round(m, "t_iron", (4.6, Y0 + 2.2, P + 0.95), [(0.085, 0.0), (0.085, H - P - 1.0)], 14)
    for z_ in (1.35, 2.0, H - 0.12 - P):
        _round(m, "t_iron", (4.6, Y0 + 2.2, P + z_), [(0.086, 0.0), (0.094, 0.006), (0.094, 0.024), (0.086, 0.03)], 14)
    _round(m, "t_galv_old", (5.25, Y0 + 2.25, P + 0.03), [(0.12, 0.0), (0.15, 0.3), (0.158, 0.31)], 16, base="t_galv_old", lid="c_dark")      # the coal bucket
    m.cyl("t_wood", (0.85, Y0 + 2.8, 3.1), 0.36, 0.05, sides=32, rot=Matrix.Rotation(math.radians(90), 4, 'X'))     # the clock: case, face, minute marks, hands
    m.cyl("t_wood_old", (0.85, Y0 + 2.765, 3.1), 0.335, 0.03, sides=32, rot=Matrix.Rotation(math.radians(90), 4, 'X'))
    m.cyl("t_white", (0.85, Y0 + 2.745, 3.1), 0.305, 0.02, sides=32, rot=Matrix.Rotation(math.radians(90), 4, 'X'))
    for k in range(12):
        a = math.tau * k / 12
        big = k % 3 == 0
        m.box("g_black", (0.85 + 0.262 * math.sin(a), Y0 + 2.722, 3.1 + 0.262 * math.cos(a)), (0.02 if big else 0.01, 0.004, 0.055 if big else 0.035), rot=(0, a, 0))
    for a, L_, w_ in ((math.radians(305), 0.15, 0.02), (math.radians(60), 0.225, 0.012)):
        m.box("g_black", (0.85 + (L_ / 2 - 0.02) * math.sin(a), Y0 + 2.719 - 0.003 * (w_ < 0.015), 3.1 + (L_ / 2 - 0.02) * math.cos(a)), (w_, 0.004, L_), rot=(0, a, 0))
    m.cyl("g_gold", (0.85, Y0 + 2.718, 3.1), 0.014, 0.012, sides=12, rot=Matrix.Rotation(math.radians(90), 4, 'X'))
    m.box("t_wood", (-5.75, Y0 + 0.5, 2.5), (0.04, 1.6, 1.1))                     # notice board on the side wall
    for dy, dz, sy_, sz_ in ((-0.8, 0, 0.05, 1.15), (0.8, 0, 0.05, 1.15), (0, -0.55, 1.55, 0.05), (0, 0.55, 1.55, 0.05)):   # its frame
        m.box("t_wood_old", (-5.735, Y0 + 0.5 + dy, 2.5 + dz), (0.05, sy_, sz_))
    for k, (y, z, w_, h_) in enumerate(((-0.05, 2.72, 0.34, 0.44), (0.5, 2.7, 0.42, 0.32), (1.0, 2.62, 0.3, 0.42), (0.1, 2.22, 0.3, 0.3), (0.72, 2.24, 0.38, 0.28))):
        tilt = 0.03 * ((k * 2) % 3 - 1)
        m.box(("t_white", "g_cream")[k % 2], (-5.724, Y0 + y, z), (0.006, w_, h_), rot=(tilt, 0, 0))
        m.box("c_dark", (-5.72, Y0 + y, z + h_ * 0.36), (0.003, w_ * 0.7, 0.03), rot=(tilt, 0, 0))
        for q in range(int(h_ * 0.6 / 0.035)):
            m.box("c_dark", (-5.72, Y0 + y - w_ * 0.04 * (q * 5 % 3), z + h_ * 0.2 - 0.035 * q), (0.003, w_ * (0.74 - 0.08 * (q * 5 % 3)), 0.006), rot=(tilt, 0, 0))
        _round(m, "g_gold", (-5.712, Y0 + y, z + h_ * 0.45), [(0.008, -0.006), (0.008, 0.004)], 8, base="g_gold", lid="g_gold")
    m.cyl("lamp_bulb", (0, Y0, H - 0.5), 0.14, 0.2, sides=10)                     # a pendant lamp, lit
    _round(m, "t_iron", (0, Y0, H - 0.42), [(0.25, 0.0), (0.235, 0.03), (0.17, 0.08), (0.07, 0.13), (0.045, 0.16)], 24, base="t_white", lid="t_iron")      # its enamel shade
    m.cyl("t_iron", (0, Y0, H - 0.3), 0.012, 0.27, sides=4)
    return m.finish()


def _rail(m, a, b, scale=1.0):
    """A rail from a to b (foot at the points): a foot, a web and a rounded head, rust all over but for the bright line the
    wheels keep clean (B1984: rails were square black bars)."""
    a, b = Vector(a), Vector(b)
    d = (b - a).normalized()
    side = Vector((-d.y, d.x, 0))
    sec = [(-0.065, 0), (-0.065, 0.014), (-0.014, 0.03), (-0.011, 0.10), (-0.034, 0.112), (-0.034, 0.142), (-0.024, 0.15), (0.024, 0.15), (0.034, 0.142), (0.034, 0.112), (0.011, 0.10), (0.014, 0.03), (0.065, 0.014), (0.065, 0)]
    sec = [(x * scale, z * scale) for x, z in sec]
    A, B = ([m.bm.verts.new(p + side * x + Vector((0, 0, z))) for x, z in sec] for p in (a, b))
    n = len(sec)
    for k in range(n):
        m._tag([m.bm.faces.new((A[k], A[(k + 1) % n], B[(k + 1) % n], B[k]))], "t_blade" if k == 6 else "t_rust")
    m._tag([m.bm.faces.new(A[::-1]), m.bm.faces.new(B)], "t_rust")


def c_railtrack():
    """12 m of railroad along y: rails on worn ties in a bed of broken stone with sloping shoulders (B1984: the bed was a flat
    slab of street cobbles)."""
    import random as _r
    rnd = _r.Random(6673)
    from mathutils import noise
    m = Mesh("RailTrack")
    nx, ny = 14, 24
    def bed(i, j):
        x = -1.85 + 3.7 * i / nx
        y = -6.0 + 12.0 * j / ny
        e = min(1.0, max(0.0, (1.85 - abs(x)) / 0.5))
        z = 0.115 * e ** 0.7 * (1 + (0.22 * noise.noise(Vector((x * 2.7, math.sin(math.tau * j / ny) * 2.2, math.cos(math.tau * j / ny) * 2.2)))))       # the same at both ends, so lengths join
        return (x + (0.13 * noise.noise(Vector((x, math.sin(math.tau * j / ny) * 3, math.cos(math.tau * j / ny) * 3))) if i in (0, nx) else 0), y, z - 0.02 * (i in (0, nx)))
    P = [[m.bm.verts.new(bed(i, j)) for j in range(ny + 1)] for i in range(nx + 1)]
    fs = []
    for i in range(nx):
        for j in range(ny):
            f = m.bm.faces.new((P[i][j], P[i + 1][j], P[i + 1][j + 1], P[i][j + 1]))
            f.smooth = True
            m.own_uv[f] = {v: (v.co.x / 2.0, v.co.y / 2.0) for v in f.verts}
            fs.append(f)
    m._tag(fs, "t_ballast")
    for k in range(20):
        x, yaw = rnd.uniform(-0.05, 0.05), rnd.uniform(-0.015, 0.015)
        m.box("t_timber", (x, -6.0 + 0.3 + 0.6 * k, 0.085), (2.5 + rnd.uniform(-0.06, 0.06), 0.22, 0.15), rot=(0, 0, yaw))
        for sx in (-0.72, 0.72):                                                  # a tie plate under each rail, two spikes in it
            m.box("t_rust", (sx, -5.7 + 0.6 * k, 0.166), (0.2, 0.16, 0.014))
            for q in (-1, 1):
                m.box("t_rust", (sx + q * 0.072, -5.7 + 0.6 * k + q * 0.04, 0.184), (0.03, 0.025, 0.03))
    for x in (-0.72, 0.72):
        _rail(m, (x, -6.0, 0.17), (x, 6.0, 0.17))
        m.box("t_rust", (x - 0.022, 0.15, 0.235), (0.016, 0.6, 0.07))             # a fishplate at the joint
        m.box("t_rust", (x + 0.022, 0.15, 0.235), (0.016, 0.6, 0.07))
    return m.finish()


def _hug(core, sheets, lift):
    """Cuts off every part of a scanned rock sheet that hangs in the air, and draws the edge that is left in to the rock.
    The sheets are square cuts of a scan: where one reached past the top or the end of a cliff its edge curled into the
    air like a card, with daylight under it (B1984, build 3748: dark flaps against the sky over the canyon camp)."""
    import bmesh
    from mathutils.bvhtree import BVHTree
    tree = BVHTree.FromPolygons([core.matrix_world @ v.co for v in core.data.vertices], [list(p.vertices) for p in core.data.polygons])
    for o in sheets:
        back = o.matrix_world.inverted()
        bm = bmesh.new()
        bm.from_mesh(o.data)
        off = {}
        for v in bm.verts:
            co = o.matrix_world @ v.co
            near, normal, _, dist = tree.find_nearest(co)
            off[v] = (dist if (co - near).dot(normal) > 0 else 0.0, near, co)
        loose = [f for f in bm.faces if min(off[v][0] for v in f.verts) > lift]
        bmesh.ops.delete(bm, geom=loose, context='FACES')
        for v in bm.verts:
            dist, near, co = off[v]
            if dist > lift or (v.is_boundary and dist > 0.1):             # the cut edge goes into the rock
                v.co = back @ (near + (co - near) * ((-0.05 if v.is_boundary else lift) / dist))
        bm.to_mesh(o.data)
        bm.free()


def _red_sheets(core, spots, lift=None, size=5.0):
    """Clads a red rock model with the shapes of scanned rock (Poly Haven rock_face_01, CC0), as cave_mouth() does (B1984).
    The sheets wear the model's own bedded rock picture, size meters to a repeat: thinned to a few hundred faces, the
    scan's own layout ran across the smears between its pieces and drew fans of stripes (build 3756, canyon camp).
    spots = [(loc, (rx, ry, rz) in degrees, (sx, sy, sz))]; rx about 45 stands a sheet upright facing -y, rz turns it."""
    from mathutils import Euler
    bpy.ops.import_scene.gltf(filepath=os.path.join(PH, "rock_face_01", "rock_face_01.gltf"))
    src = [o for o in bpy.context.selected_objects if o.type == 'MESH'][0]
    src.parent = None
    decimate(src, 0.04)
    bpy.ops.object.select_all(action='DESELECT')
    src.select_set(True)
    bpy.context.view_layer.objects.active = src
    bpy.ops.object.transform_apply(location=True, rotation=True, scale=True)
    bb = [Vector(v) for v in src.bound_box]
    ctr = sum(bb, Vector()) / 8
    for v in src.data.vertices:
        v.co -= ctr
    src.data.materials[0] = bpy.data.materials.get("t_redrock_bed") or bpy.data.materials.new("t_redrock_bed")
    sheets = []
    for k, (loc, rot, scale) in enumerate(spots):
        o = src.copy()
        o.data = src.data.copy()
        bpy.context.scene.collection.objects.link(o)
        o.matrix_world = Matrix.Translation(loc) @ Euler([math.radians(a) for a in rot]).to_matrix().to_4x4() @ Matrix.Diagonal((*scale, 1))
        o.name = "RedRock%d" % k
        sheets.append(o)
    bpy.data.objects.remove(src, do_unlink=True)
    bpy.context.view_layer.update()
    if lift is not None:
        _hug(core, sheets, lift)
    # One object for all the sheets (Android frame rate, Jan 1, 2027, B2069): 19 to 29 sheets were a draw call each on
    # every hoodoo, arch and canyon wall. The core stays its own object, first, and the cladding's name still starts
    # with RedRock: WorldTown.cs makes a canyon wall solid from the child that is neither *_Far nor RedRock*.
    if not sheets:
        return [core]
    clad = join_objects(sheets, "RedRock")
    bm = bmesh.new()                                                              # the thinned scan's rims end in needles that stick out of the rock: cut them off
    bm.from_mesh(clad.data)
    thin = [f for f in bm.faces if sum(len(e.link_faces) == 1 for e in f.edges) >= 2
            and f.calc_area() < 0.11 * max(e.calc_length() for e in f.edges) ** 2]
    bmesh.ops.delete(bm, geom=thin, context='FACES')
    bm.to_mesh(clad.data)
    bm.free()
    _box_uv(clad, size)
    return [core, clad]


def c_rockarch():
    """A natural red sandstone arch a rider passes under: 17 m between the feet, 10 m high. Spans along x. Finer rings
    and facets than the first one, bedding ledges up each leg, and fallen blocks at the feet (B1984)."""
    import random as _r
    rng = _r.Random(84)
    m = Mesh("RockArch")
    rings = []
    for k in range(33):
        a = math.pi * k / 32
        swell = 0.28 * math.sin(7.0 * a) + 0.18 * math.sin(13.0 * a + 1.0)
        rings.append(((-8.5 * math.cos(a), 0.4 * math.sin(3 * a), 10.4 * math.sin(a) - 0.8), 3.0 - 1.5 * math.sin(a) + swell))
    # a tube that follows the curve: on level rings the crown folded through itself and half its faces looked inward
    old = set(m.bm.verts)
    _tube(m, "t_redrock_bed", [c for c, _ in rings], [r for _, r in rings], sides=20)
    m.own_uv.clear()                                                              # laid out as one rock below
    from mathutils import noise
    for v in m.bm.verts:
        if v not in old:
            p = v.co.copy()
            v.co += Vector((0.5 * noise.noise(p * 0.55), 0.5 * noise.noise(p * 0.55 + Vector((9, 0, 0))), 0.35 * noise.noise(p * 0.55 + Vector((0, 9, 0)))))
    for sx, seed in ((-9.6, 3), (9.4, 5)):
        _blob(m, "t_redrock_bed", (sx, 0.6, 0.6), (3.6, 3.0, 2.2), seed, sub=4, rough=0.4, freq=1.6)
        for k in range(4):                                                        # bedding ledges standing out of the leg
            _blob(m, "t_redrock_bed", (sx * (0.99 - 0.035 * k), 0.3, 1.6 + 1.5 * k), (3.05 - 0.33 * k, 2.85 - 0.3 * k, 0.6), seed * 11 + k, sub=3, rough=0.42, freq=1.9)
        for k in range(5):                                                        # blocks that have come down
            a = rng.random() * math.tau
            _blob(m, "t_redrock_bed", (sx + 4.3 * math.cos(a), 3.6 * math.sin(a), -0.2), (0.6 + 0.7 * rng.random(), 0.5 + 0.5 * rng.random(), 0.4 + 0.3 * rng.random()),
                  seed * 17 + k, sub=2, rough=0.4, freq=2.3)
    _blob(m, "t_redrock_bed", (-6.8, -1.2, 9.0), (2.2, 1.8, 1.3), 7, sub=4, rough=0.36, freq=1.8)
    # Third pass (build 3748 read 82: square cuts of scan stood off it like cards, and bricks seemed to run up both legs):
    # all of it is now rock in beds. Broken slabs lie along the back of the span and under it, out of line with each other.
    for k in range(13):
        a = math.pi * (1.6 + 0.9 * k) / 14
        x, z = -8.5 * math.cos(a), 10.4 * math.sin(a) - 0.8
        r = 3.0 - 1.25 * math.sin(a)
        _blob(m, "t_redrock_bed", (x * 1.05 + rng.uniform(-0.2, 0.2), rng.uniform(-0.25, 0.25), z + r * 0.55), (1.5 + 0.5 * rng.random(), r * rng.uniform(0.82, 1.05), rng.uniform(0.55, 0.9)),
              120 + k, sub=3, rough=0.34, freq=1.8)
        _blob(m, "t_redrock_bed", (x * 0.97, rng.uniform(-0.3, 0.3), z - 0.1), (1.35, r * rng.uniform(0.95, 1.12), rng.uniform(0.6, 0.85)), 140 + k, sub=3, rough=0.32, freq=1.9)
    for sx in (-9.6, 9.4):                                                        # the legs' beds, hard ones proud of soft ones
        for k in range(6):
            lean = (-0.33 if sx > 0 else 0.33) * k
            _blob(m, "t_redrock_bed", (sx + lean + rng.uniform(-0.15, 0.15), 0.2 + rng.uniform(-0.2, 0.2), 1.0 + 1.05 * k), ((3.5 - 0.22 * k) * (1.05 if k % 2 == 0 else 0.9), (3.1 - 0.2 * k) * (1.05 if k % 2 == 0 else 0.9), 0.72),
                  160 + k + int(sx), sub=4, rough=0.32, freq=1.8)
    for k in range(10):                                                           # slabs of bedrock breaking the sand round its feet, so it
        a = 0.63 * k + 0.3                                                        # stands on rock and not on a bare sand floor (B1984)
        sx = -9.6 if k % 2 == 0 else 9.4
        d = 4.2 + 1.9 * ((k * 0.618) % 1.0)
        # they stay under the sand where the road goes through
        _blob(m, "t_redrock_bed", (sx + d * math.cos(a), d * 0.8 * math.sin(a), 0.2 if abs(sx + d * math.cos(a)) > 9.0 else -0.15), (1.3 + 0.35 * (k % 3), 1.0 + 0.2 * (k % 2), 0.34), 180 + k, sub=3, rough=0.36, freq=1.7)
    ob = m.finish()
    _box_uv(ob, 4.0)
    return ob

def c_hoodoo():
    """A red rock spire with a harder cap stone, 10 m tall. Beds of sandstone, hard over soft, broken into
    ledges and blocks by _ledges(), so it is weathered stone and never a chess piece off a lathe (B1984, builds 3729, 3770)."""
    m = Mesh("Hoodoo")
    # second pass (build 3738 read 80: a thin scaly post): a stouter shaft on a wide skirt of fallen rock, clad in bigger sheets
    # third pass (build 3748 read 81: square flaps of scan stood off a smooth post, and its cap was a box): the shaft is
    # its beds, hard ones that stand proud over soft ones worn back, each a little out of line, under a broad broken cap
    import random as _r
    rng = _r.Random(3762)
    m.lathe("t_redrock_bed", [((0, 0, -0.6), 2.7), ((0.1, 0, 1.6), 1.75), ((0.25, 0.1, 4.2), 1.1), ((0.3, 0.1, 6.6), 0.8), ((0.3, 0.1, 9.0), 0.8)],
            sides=11, jitter=0.15, tip=True)
    for k in range(11):
        z = 0.5 + 0.68 * k
        r = (2.75 - 0.27 * k if k < 5 else 1.55 - 0.085 * (k - 5)) * (1.06 if k % 2 == 0 else 0.84)
        _blob(m, "t_redrock_bed", (0.03 * k + rng.uniform(-0.14, 0.14), 0.1 + rng.uniform(-0.14, 0.14), z), (r, r * rng.uniform(0.86, 1.0), rng.uniform(0.46, 0.6)),
              30 + k, sub=6, rough=0.3, freq=1.9)
    for x, y, z, r, h, seed in ((0.35, 0.1, 8.25, 1.75, 0.55, 51), (0.5, 0.2, 8.95, 2.15, 0.62, 52), (0.15, 0.0, 9.55, 1.6, 0.5, 53)):
        _blob(m, "t_redrock_bed", (x, y, z), (r, r * 0.88, h), seed, sub=6, rough=0.34, freq=1.7)
    for q, (a_, d_, r_) in enumerate(((0.4, 3.0, 1.5), (1.7, 3.3, 1.2), (2.9, 2.9, 1.6), (4.1, 3.4, 1.1), (5.3, 3.1, 1.4), (0.0, 4.4, 0.7), (3.5, 4.5, 0.6))):
        _blob(m, "t_redrock_bed", (d_ * math.cos(a_), d_ * math.sin(a_), 0.1), (r_, r_ * 0.85, r_ * 0.55), 4 + q, sub=6, rough=0.45, freq=1.7)
    ob = m.finish()
    _ledges(ob, 3762, 0.62)
    decimate(ob, 18000.0 / len(ob.data.polygons))
    soften(ob, 55.0)
    _box_uv(ob, 3.5)
    return [ob]


def _box_uv(ob, size, only=None):
    """Lays the picture across a whole object from its three sides, size meters to a repeat, in place of face by face.
    only = the one material to do, for an object that has others (water, moss)."""
    uvl = ob.data.uv_layers.active.data
    for poly in ob.data.polygons:
        if only and ob.data.materials[poly.material_index].name != only:
            continue
        n = poly.normal
        ax = max(range(3), key=lambda a: abs(n[a]))
        for li in poly.loop_indices:
            co = ob.data.vertices[ob.data.loops[li].vertex_index].co
            u, v = (co.y, co.z) if ax == 0 else (co.x, co.z) if ax == 1 else (co.x, co.y)
            uvl[li].uv = (u / size, v / size)


def c_redboulders():
    """Blocks fallen from a red cliff: one the size of a table and five smaller ones around it, half sunk in the
    ground (B1984, build 3748: the ground under the canyon walls, the rock spires and the Stone Arch was swept bare)."""
    import random as _r
    rng = _r.Random(3761)
    m = Mesh("RedBoulders")
    _slab(m, "t_redrock_bed", (0, 0, 0.3), (1.0, 0.78, 0.6), 41, sub=5, rough=0.34, freq=1.4)
    for k in range(5):
        a = rng.uniform(0, 6.283)
        d = rng.uniform(1.2, 2.6)
        r = rng.uniform(0.28, 0.62)
        _slab(m, "t_redrock_bed", (d * math.cos(a), d * math.sin(a), r * 0.3), (r, r * rng.uniform(0.65, 0.95), r * rng.uniform(0.5, 0.75)),
              50 + k, sub=4, rough=0.38, freq=1.5)
    ob = m.finish()
    _ledges(ob, 41, 0.6, 0.4)
    decimate(ob, 1100.0 / len(ob.data.polygons))
    soften(ob, 45.0)
    _box_uv(ob, 3.0)
    return ob


def c_redslab():
    """One long block that came off a red cliff in a piece and lies tipped in the ground, with two chips beside it."""
    m = Mesh("RedSlab")
    _slab(m, "t_redrock_bed", (0, 0, 0.4), (1.6, 0.9, 0.68), 73, sub=5, rough=0.32, freq=1.3)
    _slab(m, "t_redrock_bed", (1.9, 0.7, 0.14), (0.5, 0.38, 0.3), 74, sub=4, rough=0.38, freq=1.5)
    _slab(m, "t_redrock_bed", (-1.5, -1.0, 0.1), (0.36, 0.3, 0.24), 75, sub=4, rough=0.38, freq=1.5)
    ob = m.finish()
    _ledges(ob, 73, 0.7, 0.45)
    decimate(ob, 800.0 / len(ob.data.polygons))
    soften(ob, 45.0)
    _box_uv(ob, 3.0)
    return ob


def _ledges(ob, seed=1984, size=1.0, deep=1.0):
    """Breaks the slabs of a close red rock wall into real sandstone (B1984, build 3770: the slabs over the canyon camp
    were broad smooth facets): thin beds with hard upper lips and worn undersides, upright joints that split a bed into
    blocks which stand a little proud of each other, and a rough broken face. Needs a fine mesh; thin it afterwards.
    size scales the whole pattern: under 1 for a boulder, whose beds are thinner; deep is how far the steps go in."""
    from mathutils import noise
    import random as _r
    dice = _r.Random(seed)
    beds, z = [], -6.0                                                                 # where each thin bed starts, how thick it is, how far it stands out
    while z < 18.0 / min(1.0, size):
        t = dice.choice((0.16, 0.22, 0.3, 0.42, 0.6))
        beds.append((z, t, dice.uniform(-0.15, 0.13)))
        z += t
    starts = [b[0] for b in beds]
    from bisect import bisect_right
    me = ob.data
    nor = [v.normal.copy() for v in me.vertices]
    for v, n in zip(me.vertices, nor):
        p = v.co / size
        side = max(0.0, 1.0 - n.z * n.z) ** 0.7
        h = p.z + 0.42 * noise.noise(p * 0.15) + 0.045 * p.x + 0.05 * noise.noise(p * 1.3)
        k = max(0, bisect_right(starts, h) - 1)
        z0, t, out = beds[k]
        f = (h - z0) / t                                                              # 0 at the bed's foot, 1 at its lip
        d = out * side
        d -= 0.11 * side * max(0.0, 1.0 - f / 0.35) ** 1.5 * min(1.0, t / 0.3)        # the foot is worn back under the lip
        # Blocks: along the face every bed is cut by joints of its own, and each block has its own small step.
        run = (p.x * 0.96 + p.y * 0.28) / (0.5 + 2.1 * t) + 7.31 * k + 0.35 * noise.noise(p * 0.7 + Vector((k * 3.1, 0, 0)))
        b = math.floor(run)
        step = noise.noise(Vector((b * 1.37 + 0.31, k * 2.71 + 0.17, 5.5)))
        edge = min(run - b, b + 1 - run)
        d += 0.2 * step * side
        d -= 0.13 * side * max(0.0, 1.0 - edge / 0.07)
        # Long upright cracks through many beds, rounded lumps, grit.
        crack = abs(noise.noise(Vector((p.x * 0.42 + 9.0, p.y * 0.42, p.z * 0.07))))
        d -= 0.3 * side * max(0.0, 1.0 - crack / 0.045)
        d += 0.13 * noise.noise(p * 0.8) + 0.05 * noise.noise(p * 2.6) + 0.028 * noise.noise(p * 6.5)
        v.co += n * (d * size * deep)
    me.update()


def c_canyonwall():
    """A stretch of red canyon wall, 26 m wide and 15 m high, to stand against the smooth slopes of the mesas: sandstone
    in beds, each bed a broken course of slabs that stand proud or sit back, with fallen blocks at
    its foot (B1984, build 3743: the cliffs were ramps with the rock picture stretched down them). It faces -y and its
    back is buried in the slope. A light stand-in of the beds alone (CanyonWall_Far) is drawn from far off.
    The rock is solid: WorldTown.cs gives each placed wall one mesh collider from this mesh's beds and blocks
    (build 3747 failed the sink check, B1758, on 86 walls placed without colliders).
    The beds have their own material, t_redrock_bed, light and red: in build 3748 they were chocolate brown,
    and a wall read as a stack of dark pancakes.
    All the steps are one wall, cut very fine, broken into ledges, joints and blocks by _ledges() and then thinned
    (build 3770: clad in sheets of scanned rock thinned to a few hundred faces, the walls over the canyon camp showed
    broad flat facets, straight-cut edges and needles): CanyonWall_Close for a wall that fills the screen, CanyonWall,
    which is also what makes it solid, and CanyonWall_Mid for one further off (B2042, 617 walls are placed)."""
    import random as _r
    out = []
    for kind in ("CanyonWall_Close", "CanyonWall_Far"):
        far, close = kind.endswith("_Far"), kind.endswith("_Close")
        rng = _r.Random(3747)
        m = Mesh(kind)
        # The core ends below the top bed (build 3748: seen from the overlook above it, a wall's top was one smooth
        # faceted dome), and the wall's top is capped with three more courses of slabs that step down into the slope.
        _blob(m, "t_redrock_bed", (0, 3.4, 5.0), (13.5, 4.2, 8.3), 61, sub=2 if far else 6, rough=0.25, freq=1.2)
        top = _r.Random(3760)                                                     # its own dice: the face keeps its layout
        for row in range(3):
            x = -13.0 + top.uniform(0, 2.5)
            while x < 12.0:
                w = min(top.uniform(4.5, 8.0), (13.2 - x) / 1.06)
                _blob(m, "t_redrock_bed", (x + w / 2, 2.6 + 2.3 * row + top.uniform(-0.4, 0.4), 13.3 - 0.75 * row + top.uniform(-0.25, 0.25)),
                      (w * 0.56, 1.9, top.uniform(0.8, 1.15)), 300 + 17 * row + int(x + 20), sub=1 if far else 5, rough=0.34, freq=1.8)
                x += w * top.uniform(0.86, 1.0)
        # The beds, bottom to top: middle height, half its thickness, how far it stands out. Thick hard beds make the
        # cliffs, thin soft ones between them are worn back. Seven alike read as a stack of pancakes from afar.
        for k, (z, thick, proud) in enumerate(((0.7, 1.15, 1.3), (3.5, 1.9, 1.9), (5.9, 0.75, 0.3), (8.3, 2.0, 1.5), (10.7, 0.7, 0.1), (12.1, 1.0, 1.2), (13.6, 0.8, 0.5))):
            x = -13.0 + rng.uniform(0, 2.0)
            while x < 12.0:
                w = min(rng.uniform(3.4, 7.5) if thick > 1.5 else rng.uniform(4.5, 8.5), (13.2 - x) / 1.06)    # a slab ends inside the wall's 26 m: one stood 7 m out of its end
                y = -proud - rng.uniform(0, 0.9) + 0.18 * k
                _slab(m, "t_redrock_bed", (x + w / 2, y + 1.6, z + rng.uniform(-0.15, 0.15)), (w * 0.54, 2.3, thick * rng.uniform(0.95, 1.2)), 70 + 10 * k + int(x + 20),
                      sub=2 if far and thick > 1.5 else 1 if far else 6)
                x += w * rng.uniform(0.86, 1.0)
        for k in range(7):                                                        # blocks fallen from the face
            x = rng.uniform(-12, 12)
            r = rng.uniform(0.6, 1.5)
            _blob(m, "t_redrock_bed", (x, -2.6 - rng.uniform(0, 2.4), r * 0.35), (r, r * 0.8, r * 0.6), 160 + k, sub=1 if far else 5, rough=0.45, freq=1.9)
        # The beds turn back into the slope at both ends: seen from the side a wall ended in the smooth ball of its core
        # (build 3748, overlook and canyon camp).
        side = _r.Random(3761)
        for sx in (-1, 1):
            for k, (z, thick) in enumerate(((0.7, 1.2), (3.5, 1.9), (5.9, 0.85), (8.3, 2.0), (10.7, 0.85), (12.1, 1.0))):
                _slab(m, "t_redrock_bed", (sx * (11.9 - side.uniform(0, 0.8) - (0.6 if thick < 0.9 else 0.0)), 4.1 + side.uniform(-0.5, 0.5), z + side.uniform(-0.15, 0.15)),
                      (side.uniform(1.3, 1.8), 4.1, thick * side.uniform(1.0, 1.15)), 500 + 40 * sx + k, sub=1 if far else 6)
        ob = m.finish()
        if close:
            _ledges(ob)
            decimate(ob, min(1.0, 92000.0 / len(ob.data.polygons)))
            near = far_join([ob], "CanyonWall", 27000.0 / len(ob.data.polygons))
            mid = far_join([near], "CanyonWall", 7000.0 / 27000.0)
            for o, name in ((near, "CanyonWall"), (mid, "CanyonWall_Mid")):
                o.name = o.data.name = name
        for o in ([near, mid, ob] if close else [ob]):
            soften(o, 62.0 if o is ob and close else 50.0)
            # The rock picture laid across the whole wall from three sides, 5 m to a repeat, so its grain runs on from slab
            # to slab. Laid face by face at 1 m it showed as fish scales on the wall's back and top (build 3748, overlook).
            _box_uv(o, 5.0)
            out.append(o)
    return out


def c_cairn():
    """A waymark of stacked stones, 1.6 m."""
    m = Mesh("Cairn")
    for k, (r, z) in enumerate(((0.62, 0.22), (0.5, 0.6), (0.4, 0.92), (0.3, 1.2), (0.2, 1.42))):
        _blob(m, "t_beachrock", (0.05 * (k % 2), 0.04 * k, z), (r, r * 0.9, 0.24), 11 + k, sub=3, rough=0.4, freq=1.9)
    return m.finish()


def c_waterfall():
    """The hidden waterfall: a red rock face 14 m high with water falling down a notch into the pool at its foot.
    The water faces -y; the model's origin is the pool's surface. The face is built in bedded ledges with boulders at
    its foot and moss where the spray wets it; the water is fall_water(), a piece of its own (B1984)."""
    import random as _r
    rng = _r.Random(1984)
    m = Mesh("Waterfall")
    _blob(m, "t_redrock_bed", (0, 4.2, 5.5), (11.0, 4.6, 9.5), 21, sub=5, rough=0.3, freq=1.3)
    _blob(m, "t_redrock_bed", (-8.5, 1.5, 3.0), (5.0, 4.0, 6.0), 22, sub=4, rough=0.36, freq=1.5)
    _blob(m, "t_redrock_bed", (8.8, 1.2, 3.4), (5.2, 4.2, 6.6), 23, sub=4, rough=0.36, freq=1.5)
    for k in range(9):                                                            # bedded ledges across the face, each a slab
        z = 1.2 + 1.45 * k
        for sx in (-1, 1):
            x = sx * (3.2 + 3.6 * rng.random())
            face = 4.2 - 4.6 * math.sqrt(max(0.05, 1.0 - ((z - 5.5) / 9.5) ** 2 - (x / 11.0) ** 2))      # the cliff's front at this spot
            _blob(m, "t_redrock_bed", (x, face + 0.75, z), (2.6 + 1.8 * rng.random(), 1.3, 0.55 + 0.3 * rng.random()),
                  40 + 2 * k + sx, sub=3, rough=0.3, freq=2.0)
    for k in range(7):                                                            # fallen blocks round the pool
        a = math.radians(200 + 23 * k)
        at, sz = (5.2 * math.cos(a) * (1.0 + 0.25 * rng.random()), -1.2 + 2.6 * math.sin(a), -0.1), (0.7 + 0.8 * rng.random(), 0.6 + 0.6 * rng.random(), 0.45 + 0.4 * rng.random())
        if abs(at[0]) > 2.9:                                                      # none where the water lands: they hid its foot
            _blob(m, "t_redrock_bed", at, sz, 60 + k, sub=2, rough=0.4, freq=2.2)
    spots = []                                                                    # scanned rock over the face, either side of the fall
    for row, (z, sc) in enumerate(((2.4, 2.0), (6.6, 2.1), (10.6, 1.9))):
        for sx in (-1, 1):
            for col, x in enumerate((3.9, 8.6, 12.6)):
                if row == 2 and col == 2:
                    continue
                face = 4.2 - 4.6 * math.sqrt(max(0.05, 1.0 - ((z - 5.5) / 9.5) ** 2 - (x / 11.5) ** 2))
                spots.append(((sx * x, face - 0.2 + (1.4 if col == 2 else 0.0), z), (44 - 6 * row, 0, sx * (8 + 24 * col)), (sc, 1.5, sc * 0.95)))
    for sx in (-1, 1):                                                            # and round the two buttresses beside it
        spots += [((sx * 8.7, -2.3, 2.4), (44, 0, sx * 6), (2.2, 1.5, 2.0)), ((sx * 8.7, -1.5, 6.4), (30, 0, sx * 10), (2.0, 1.5, 1.5)),
                  ((sx * 12.6, -0.6, 2.6), (44, 0, sx * 62), (2.0, 1.5, 2.0)), ((sx * 5.0, -1.6, 2.2), (44, 0, -sx * 48), (1.5, 1.4, 1.7))]
    spots += [((-6.5, 5.4, 12.4), (8, 0, -30), (2.2, 1.5, 1.2)), ((6.5, 5.4, 12.4), (8, 0, 30), (2.2, 1.5, 1.2))]
    # Build 3738: the ground behind the fall is only 3 m above the pool, so the 14 m face stood alone like a dropped
    # block. Shoulders of rock now step down from it on both sides and behind, to the ground: an outcrop, not a chunk.
    for sx in (-1, 1):
        for k in range(4):
            x, top = sx * (15.5 + 5.2 * k), 10.2 - 2.7 * k
            y = 2.5 + 1.2 * k
            _blob(m, "t_redrock_bed", (x, y, top * 0.35), (5.2, 5.4 - 0.4 * k, top * 0.72), 300 + 10 * k + sx, sub=4, rough=0.3, freq=1.5)
            spots.append(((x, y - 4.3 + 0.3 * k, top * 0.42), (42, 0, sx * (14 + 9 * k)), (1.9 - 0.2 * k, 1.5, max(0.8, top / 6.2))))
            spots.append(((x + sx * 2.0, y + 1.0, top * 0.98), (8, 0, sx * 25), (1.7, 1.4, 1.0)))
    for k in range(5):                                                            # and a broken back slope behind the lip
        x, y, top = -12.0 + 6.0 * k, 11.5 + 2.5 * (k % 2), 8.5 - 1.6 * abs(k - 2)
        _blob(m, "t_redrock_bed", (x, y, top * 0.3), (5.5, 5.0, top * 0.75), 340 + k, sub=4, rough=0.3, freq=1.5)
        spots.append(((x, y + 3.6, top * 0.4), (40, 0, 180 + 12 * (k - 2)), (1.9, 1.5, max(0.8, top / 6.0))))
    ob = m.finish()
    _box_uv(ob, 5.0, "t_redrock_bed")                                             # laid face by face the picture read as fish scales on every boulder
    rock = _red_sheets(ob, spots, lift=1.5)
    return rock + fall_water(rock)


def fall_water(rock):
    """The hidden waterfall's moss and water, fitted to the rock as built. FallWater is one see-through piece that the
    game's World/FallWater shader draws: a sheet that leaves the lip and hangs clear of the rock, loose threads that run
    down the rock beside it, mist, and foam on the pool. Its UV (4 * part + 2 + across, meters) is explained in the shader.
    Nothing here is solid (WorldTown.NotSolid): you swim through it. It was solid ropes, like hanging candles (build 3756)."""
    from mathutils.bvhtree import BVHTree
    import random as _r
    rng = _r.Random(3756)
    vs, tris = [], []
    for ob in rock:
        n0 = len(vs)
        vs += [ob.matrix_world @ v.co for v in ob.data.vertices]
        tris += [[n0 + i for i in p.vertices] for p in ob.data.polygons]
    tree = BVHTree.FromPolygons(vs, tris)

    def front(x, z):
        """How far forward the rock stands here (y), and which way its face looks."""
        hit = tree.ray_cast(Vector((x, -3.2, z)), Vector((0, 1, 0)), 12.0)
        return (hit[0].y, hit[1]) if hit[0] is not None else (4.0, Vector((0, -1, 0)))

    # Moss lies on the wet rock as thin mats that follow every ledge, and fern fronds hang from the seeps beside the water
    # (build 3770: clumps of round cushions read as cactus pads stuck on the cliff).
    from mathutils import noise
    import fern_art
    moss = Mesh("FallMoss")

    def wet(p):
        """How far the spray reaches here, over 0 where moss grows: near the fall, more toward its foot, in broken patches."""
        reach = 2.4 + 2.6 * max(0.0, 1.0 - p.z / 9.0)
        near = 1.0 - max(0.0, abs(p.x) - 1.0) / reach
        return near - 0.50 + 0.75 * noise.noise(p * 0.8 + Vector((3.1, 7.7, 1.9))) + 0.35 * noise.noise(p * 2.9) + 0.16 * noise.noise(p * 8.0)

    def lay(a, b, c, n, deep):
        if deep:
            ab, bc, ca = (a + b) / 2, (b + c) / 2, (c + a) / 2
            for t in ((a, ab, ca), (ab, b, bc), (ca, bc, c), (ab, bc, ca)):
                lay(*t, n, deep - 1)
            return
        if wet((a + b + c) / 3) < 0:
            return
        trio = [mat_at(p, n) for p in (a, b, c)]
        if len(set(trio)) < 3 or moss.bm.faces.get(trio):
            return
        f = moss.bm.faces.new(trio)
        if f.calc_area() > 0 and f.normal.dot(n) < 0:
            f.normal_flip()
        moss._tag({f}, "t_moss")

    made = {}

    def mat_at(p, n):
        key = (round(p.x, 3), round(p.y, 3), round(p.z, 3))
        if key not in made:
            thick = min(0.05, max(-0.02, 0.16 * wet(p)))                          # its edge goes down into the rock
            made[key] = moss.bm.verts.new(p + n * (thick + 0.012 * noise.noise(p * 14.0)))
        return made[key]

    for t in tris:
        q = [vs[i] for i in t]
        mid = sum(q, Vector()) / len(q)
        if abs(mid.x) > 6.5 or not 0.0 < mid.z < 13.0 or len(q) != 3:
            continue
        n = (q[1] - q[0]).cross(q[2] - q[0])
        if n.length < 1e-6:
            continue
        n.normalize()
        seen = front(mid.x, mid.z)[0]
        if mid.y > seen + 0.12:                                                   # behind the rock you see
            continue
        n = n if n.y < 0 else -n
        if n.z < -0.25:
            continue
        side_ = max((q[i] - q[i - 1]).length for i in range(3))
        lay(*q, n, 3 if side_ > 0.9 else 2 if side_ > 0.4 else 1)
    seeps = 0
    for _ in range(900):                                                          # ferns, rooted where the moss is thick
        x, z = rng.choice((-1, 1)) * rng.uniform(1.5, 4.4), rng.uniform(0.7, 12.4)
        y, n = front(x, z)
        if y > 3.5 or n.z < 0.05 or wet(Vector((x, y, z))) < 0.22:
            continue
        V, F, U, _n = fern_art.plant(rng, fronds=9, seg=4, size=rng.uniform(0.34, 0.62))
        root = Vector((x, y + 0.03, z))
        uvs = {}
        for face in F:
            pts = []
            for i in face:
                q = Vector(V[i])
                if q.y > 0:                                                       # no frond grows into the cliff
                    q.y *= -0.35
                q.z -= 0.5 * q.length ** 2 / 0.4                                  # they hang
                v = moss.bm.verts.new(root + q)
                pts.append(v)
                uvs[v] = U[i]
            f = moss.bm.faces.new(pts)
            moss._tag({f}, "t_woodfern")
            moss.own_uv[f] = {v: uvs[v] for v in pts}
        seeps += 1
        if seeps == 26:
            break
    moss = moss.finish()

    bm = bmesh.new()
    uvl = bm.loops.layers.uv.new("UVMap")

    def strip(part, rows):
        """rows = [(y of the uv, [(across, point), ...])]"""
        made = [[(bm.verts.new(p), (4 * part + 2 + 0.98 * a, t)) for a, p in row] for t, row in rows]
        for r0, r1 in zip(made, made[1:]):
            for q in range(len(r0) - 1):
                quad = [r0[q], r1[q], r1[q + 1], r0[q + 1]]
                f = bm.faces.new([c[0] for c in quad])
                for lp, c in zip(f.loops, quad):
                    lp[uvl].uv = c[1]

    def course(xs, top, clear, push):
        """The line water takes from the lip at height top: [(z, y)], never back toward the rock. push = how far it leaps."""
        out, y = [], front(xs[len(xs) // 2], top)[0] + 0.35                        # it comes out of the rock
        n = max(6, int(top / 0.6))
        for j in range(n + 1):
            z = top * (1 - j / n) - 0.08
            if j and z > 0.9:
                y = min(y - 0.02, min(front(x, z)[0] for x in xs) - clear)
            y -= push * 0.5 / n if j else 0.0
            out.append((z, y))
        return out

    # Build 3765: the sheet was a flat ribbon with two straight sides, and thin curls of water hung beside it like hair.
    # It now leaves the notch narrow, strikes a ledge a third of the way up, and spreads from there over the rock in a
    # wider, thinner apron; both its sides wander, and nothing runs beside it.
    LEDGE = 5.2
    main = course([-1.1, -0.55, 0.0, 0.55, 1.1], 13.3, 0.18, 0.7)
    main = [(z, y - 0.55 * max(0.0, min(1.0, (LEDGE - z) / 0.9))) for z, y in main]
    foot = main[-1][1]

    def side(s, z):
        t = 13.3 - z
        # narrow at the lip; a small ledge near the top and the big one below it each throw it wider, the two sides at their own heights
        out = 1.15 + 0.035 * t + 0.3 * max(0.0, min(1.0, 9.6 + 0.5 * s - z)) + 0.95 * max(0.0, min(1.0, (LEDGE + 0.5 + 0.6 * s - z) / 2.2)) ** 0.8
        return s * (out + 0.05 * math.sin(0.75 * z + 2.2 * s))

    for depth, part, wide in ((0.0, 0, 1.0), (0.3, 1, 1.25)):                      # the sheet, and a veil of loose threads before it
        rows = []
        for (z0, y0), (z1, y1) in zip(main, main[1:] + [main[-1]]):
            for z, y in ((z0, y0), ((z0 + z1) / 2, (y0 + y1) / 2))[:1 if z0 == z1 else 2]:
                l, r, t = side(-1, z) * wide, side(1, z) * wide, 13.3 - z
                rows.append((t, [((a / 6), (l + (r - l) * (a + 6) / 12, y - depth * min(1.0, t / 3) + 0.55 * (a / 6) ** 2 - 0.16 * math.sin(a * 1.9 + 0.5 + 0.25 * z), z)) for a in range(-6, 7)]))
        strip(part, rows)
    for off, half, high in ((0.25, 2.9, 2.6), (-0.7, 3.4, 3.2), (-1.5, 3.0, 1.9)):  # mist, standing behind and before the foot
        strip(2, [(j / 5, [(a / 6, (half * a / 6, foot + off + 0.5 * (a / 6) ** 2 - 0.25 * j / 5, 0.03 + high * j / 5)) for a in range(-6, 7)]) for j in range(6)])
    strip(3, [(j / 6, [(a / 16, (4.2 * j / 6 * math.cos(math.pi * a / 16), foot - 1.1 + 3.0 * j / 6 * math.sin(math.pi * a / 16), 0.06)) for a in range(-16, 17)]) for j in range(7)])
    me = bpy.data.meshes.new("FallWater")
    bm.to_mesh(me)
    bm.free()
    me.materials.append(bpy.data.materials.get("t_fallwater") or bpy.data.materials.new("t_fallwater"))
    water = bpy.data.objects.new("FallWater", me)
    bpy.context.scene.collection.objects.link(water)
    return [moss, water]


def _snow_block(m, at, nu, nv, seed, bevel=0.05, proud=0.045, mat="t_snow_pack"):
    """One cut block of a snow wall: at(u, v, out) gives the point u, v (0 to 1) across its face, out meters proud of the
    wall. Its edges lie back in the seam, its rim is worn soft, its face is uneven, and wind has packed some seams full."""
    from mathutils import noise
    import random as _r
    rng = _r.Random(seed)
    tilt, tip, lift = rng.uniform(-0.014, 0.014), rng.uniform(-0.014, 0.014), rng.uniform(-0.012, 0.016)
    full = [max(0.0, rng.uniform(-0.6, 1.0)) for _ in range(4)]                   # how far each edge's seam is packed with snow
    size_u = (at(1, 0.5, 0) - at(0, 0.5, 0)).length
    size_v = (at(0.5, 1, 0) - at(0.5, 0, 0)).length
    def steps(n, size):
        e = min(0.3, bevel / max(size, 1e-3))
        return [0.0] + [e + (1 - 2 * e) * k / (n - 1) for k in range(n)] + [1.0]
    us, vs = steps(nu, size_u), steps(nv, size_v)
    grid = []
    for j, v in enumerate(vs):
        row = []
        for i, u in enumerate(us):
            edge = 0.0
            for hit, q in ((i == 0, 0), (i == len(us) - 1, 1), (j == 0, 2), (j == len(vs) - 1, 3)):
                if hit:
                    edge = max(edge, 1.0 - 0.75 * full[q])
            p = at(u, v, 0.0)
            wear = 0.016 * noise.noise(p * 3.1) + 0.007 * noise.noise(p * 9.0)
            corner = min(u, 1 - u) * size_u < 2 * bevel and min(v, 1 - v) * size_v < 2 * bevel
            out = proud + lift + tilt * (u - 0.5) * 2 + tip * (v - 0.5) * 2 + wear
            out = out * (1 - edge) - 0.012 * edge - (0.014 if corner and not edge else 0.0)
            row.append(m.bm.verts.new(at(u, v, out)))
        grid.append(row)
    faces = [m.bm.faces.new((grid[j][i], grid[j][i + 1], grid[j + 1][i + 1], grid[j + 1][i])) for j in range(len(vs) - 1) for i in range(len(us) - 1)]
    rim = grid[0] + [r[-1] for r in grid[1:]] + grid[-1][-2::-1] + [r[0] for r in grid[-2:0:-1]]
    faces.append(m.bm.faces.new(rim[::-1]))                                       # closed behind, so its faces know which way is out
    m._tag(faces, mat)


def _loose_block(m, c, size, yaw, seed, mat="t_snow_pack"):
    """A cut snow block standing free, its edges rounded by the wind."""
    from mathutils import noise
    vs = bmesh.ops.create_icosphere(m.bm, subdivisions=3, radius=1.0)["verts"]
    half = Vector(size) / 2
    rad = 0.28 * min(half)
    turn = Matrix.Rotation(yaw, 3, 'Z')
    for v in vs:
        far = max(abs(c_) for c_ in v.co)                                         # out to the cube around the ball
        q = Vector([v.co[k] / far * half[k] for k in range(3)])
        core = Vector([max(-(half[k] - rad), min(half[k] - rad, q[k])) for k in range(3)])
        d = q - core
        q = core + (d.normalized() * rad if d.length > 1e-6 else d)
        n = noise.noise((q + Vector((seed * 3.7, 0, 0))) * 3.5)
        v.co = Vector(c) + turn @ (q * (1 + 0.05 * n))
    m._tag({f for v in vs for f in v.link_faces}, mat)


def c_igloo():
    """A snow house with its entry tunnel toward -y: cut blocks laid in one rising spiral and leaned in to a key block,
    their seams worn and half packed with snow, so the dome reads as one wall; a tunnel arched over with blocks that
    you can see into, snow banked against its foot, a windbreak of blocks by the door, a rack of drying fish and a
    sled (B1984; rebuilt after build 3748, where the blocks were straight boxes that stepped like roof shingles and
    the door was a flat black disc)."""
    m = Mesh("Igloo")
    _dome(m, "t_snow_pack", (0, 0, 0), 2.64, 2.24, segs=32, rings=10)             # the wall behind the seams
    R, H, RISE = 2.7, 2.3, 11.6                                                   # RISE: degrees up the dome for each turn of the spiral
    def dome_at(a, up, out):
        c, s_ = math.cos(math.radians(up)), math.sin(math.radians(up))
        return Vector(((R + out) * c * math.cos(a), (R + out) * c * math.sin(a), (H + out) * s_))
    turn, k = 0.35, 0
    while True:
        up = RISE * (turn - 0.5)
        if up > 79:
            break
        ring = 2 * math.pi * R * math.cos(math.radians(max(0.0, up)))
        wide = min(0.2, (0.84 + 0.12 * math.sin(k * 2.4)) / ring)                 # a turn's share of this block
        lo, hi = turn - 1.0, turn
        a0 = 2 * math.pi * turn
        mid = a0 + math.pi * wide
        if not (up < 24 and abs(math.atan2(math.sin(mid + math.pi / 2), math.cos(mid + math.pi / 2))) < 0.36):      # the doorway, toward -y
            def at(u, v, out, lo=lo, a0=a0, wide=wide):
                base = RISE * (lo + wide * u)
                return dome_at(a0 + 2 * math.pi * wide * u, max(-2.0, min(88.0, base + RISE * v)), out)
            _snow_block(m, at, 5, 4, 900 + k)
        turn += wide
        k += 1
    _blob(m, "t_snow_pack", (0, 0, H - 0.06), (0.62, 0.62, 0.17), 3, sub=3, rough=0.12, freq=2.0)     # the key block, snowed over
    IN, OUTER, Y0, Y1 = 0.74, 1.04, -2.1, -4.05                                   # the tunnel: its inside, its outside, its two ends
    def arch(r, q, y):
        return Vector((r * math.cos(q), y, 1.06 * r * math.sin(q)))
    for row in range(4):
        y0, y1 = Y0 + (Y1 - Y0) * row / 4, Y0 + (Y1 - Y0) * (row + 1) / 4
        for q in range(7):
            s0 = math.pi * max(0.0, min(7.0, q - 0.5 * (row % 2))) / 7
            s1 = math.pi * max(0.0, min(7.0, q + 1 - 0.5 * (row % 2))) / 7
            _snow_block(m, lambda u, v, out, s0=s0, s1=s1, y0=y0, y1=y1: arch(OUTER + out, s1 + (s0 - s1) * u, y0 + (y1 - y0) * (1 - v)), 4, 3, 1200 + 10 * row + q)
        if row % 2:
            _snow_block(m, lambda u, v, out, y0=y0, y1=y1: arch(OUTER + out, math.pi * (1 - u / 14), y0 + (y1 - y0) * (1 - v)), 2, 3, 1290 + row)
    for q in range(7):                                                            # the blocks of the mouth, seen from the front
        s0, s1 = math.pi * q / 7, math.pi * (q + 1) / 7
        _snow_block(m, lambda u, v, out, s0=s0, s1=s1: arch(IN + (OUTER + 0.03 - IN) * v, s1 + (s0 - s1) * u, Y1 - out), 4, 3, 1300 + q)
    SIDES, END = 16, -2.88                                                        # END: just in front of the dome's own wall
    for j in range(4):                                                            # the way in: its walls face you, and it darkens toward the room
        y0, y1 = Y1 + (END - Y1) * j / 4, Y1 + (END - Y1) * (j + 1) / 4
        for q in range(SIDES):
            s0, s1 = math.pi * q / SIDES, math.pi * (q + 1) / SIDES
            pts = [arch(IN, s0, y0), arch(IN, s1, y0), arch(IN, s1, y1), arch(IN, s0, y1)]
            pts += [p_ + Vector((math.cos((s0 + s1) / 2), 0, math.sin((s0 + s1) / 2))) * 0.12 for p_ in pts]
            vs_ = [m.bm.verts.new(p_) for p_ in pts]
            m._tag([m.bm.faces.new([vs_[i_] for i_ in f_]) for f_ in ((0, 1, 2, 3), (7, 6, 5, 4), (0, 4, 5, 1), (1, 5, 6, 2), (2, 6, 7, 3), (3, 7, 4, 0))],
                   "t_snow_pack" if j < 1 else "t_snow_shade")
    rx = Matrix.Rotation(math.radians(90), 4, 'X')
    m.cyl("c_dark", (0, END + 0.02, 0), IN + 0.05, 0.04, sides=16, rot=rx)         # the dark of the room at its far end
    for k in range(15):                                                           # snow banked up around the foot, higher on the windward side
        a = math.radians(-60 + 300 * k / 14)
        _blob(m, "t_snow_pack", (2.78 * math.cos(a), 2.78 * math.sin(a), -0.02), (0.85, 0.62, 0.26 + 0.12 * math.sin(a + 0.6)), 20 + k, sub=3, rough=0.22, freq=1.2)
    for sx in (-1, 1):
        for k in range(4):
            _blob(m, "t_snow_pack", (sx * (1.14 + 0.05 * (k % 2)), -2.5 - 0.45 * k, -0.02), (0.34, 0.42, 0.2 - 0.02 * k), 40 + k + 5 * sx, sub=2, rough=0.22, freq=1.5)
    for k in range(7):                                                            # a low windbreak of snow blocks curving out from the door
        a = math.radians(205 + 13 * k)
        for row in range(2 if k < 5 else 1):
            _loose_block(m, (3.55 + 2.1 * math.cos(a), -1.9 + 2.1 * math.sin(a), 0.18 + 0.38 * row), (0.5, 0.31, 0.4), a + math.pi / 2 + 0.07 * math.sin(3 * k + row), 50 + 9 * k + row)
    for x in (2.6, 4.4):                                                          # a drying rack: two crossed pairs of poles, a rail, fish hung on it
        for sy in (-1, 1):
            m.beam("t_wood_old", (x, 1.2 + sy * 0.45, 0.0), (x, 1.2 - sy * 0.12, 1.75), 0.05)
    m.beam("t_wood_old", (2.45, 1.2, 1.62), (4.55, 1.2, 1.62), 0.045)
    for k in range(6):
        fx = 2.8 + 0.29 * k
        m.beam("t_rope", (fx, 1.2, 1.6), (fx, 1.2, 1.45), 0.008)
        m.beam("t_galv" if k % 2 else "t_leather", (fx, 1.2, 1.45), (fx, 1.22, 1.05 + 0.04 * (k % 3)), 0.1, 0.03)
    m.cyl("c_dark", (0.72, 0.3, 2.2), 0.11, 0.1, sides=10)                        # the vent near the crown, dark with smoke
    for sx in (-0.25, 0.25):                                                      # a small sled: runners, slats, a tow rope
        m.beam("t_wood_old", (-1.7 + sx, -3.9, 0.06), (-1.7 + sx, -2.6, 0.06), 0.05, 0.1)
    for k in range(5):
        m.box("t_wood", (-1.7, -3.75 + 0.27 * k, 0.14), (0.62, 0.2, 0.03))
    m.beam("t_rope", (-1.7, -3.9, 0.12), (-1.2, -4.5, 0.03), 0.025)
    return m.finish()


def c_icehut():
    """An ice-fishing shack on skids with a stovepipe, its door toward -y, and a hole in the ice beside it: board walls
    with battens and corner posts, a plank door with a latch, a window with a frame, snow on the roof and banked at
    the walls, a tip-up line over the hole, a bucket, an ice auger and the day's catch on the ice (B1984)."""
    m = Mesh("IceHut")
    for x in (-0.9, 0.9):
        m.box("t_wood_old", (x, 0, 0.08), (0.14, 3.0, 0.16))
        m.beam("t_wood_old", (x, -1.5, 0.08), (x, -1.75, 0.26), 0.14, 0.12)       # the skids turn up at the front
    m.box("t_siding_red", (0, 0, 1.25), (2.2, 2.2, 2.2))
    for sx in (-1, 1):
        for sy in (-1, 1):
            m.box("t_wood_old", (sx * 1.1, sy * 1.1, 1.25), (0.1, 0.1, 2.24))     # corner posts
        for k in range(5):                                                        # battens over the board joints
            m.box("t_wood_old", (sx * 1.115, -0.8 + 0.4 * k, 1.25), (0.02, 0.05, 2.2))
            m.box("t_wood_old", (-0.8 + 0.4 * k, sx * 1.115, 1.25), (0.05, 0.02, 2.2))
    _prism(m, "t_corr", (0, 0, 2.35), 2.6, 2.6, 0.7)
    for sx in (-1, 1):                                                            # snow lying on the roof and sliding off its eaves
        def drift(u, v, sx=sx):
            x, y = -1.28 + 2.56 * u, sx * (0.02 + 1.36 * v)
            lip = min(1.0, 6 * min(u, 1 - u)) ** 0.5
            return (x, y + sx * 0.05 * v * math.sin(x * 4 + sx), 3.05 - 0.538 * abs(y) + 0.02 + lip * (0.085 + 0.035 * math.sin(x * 2.3 + y) + 0.03 * math.sin(x * 5.1 - y * 2)) * (1 - max(0.0, v - 0.9) * 8))
        _cloth(m, ["t_snow"], drift, 14, 10, thick=0.02)
    m.box("t_wood", (0, -1.12, 1.05), (0.8, 0.06, 1.7))                           # plank door, ledged and latched
    for z in (0.5, 1.6):
        m.box("t_wood_old", (0, -1.16, z), (0.78, 0.03, 0.1))
    m.box("t_iron", (0.3, -1.17, 1.05), (0.12, 0.03, 0.04))
    m.box("t_glass", (1.12, 0, 1.5), (0.05, 0.6, 0.5))
    for z in (1.22, 1.78):
        m.box("t_wood", (1.135, 0, z), (0.04, 0.7, 0.06))
    for y in (-0.33, 0.33):
        m.box("t_wood", (1.135, y, 1.5), (0.04, 0.06, 0.6))
    m.cyl("t_iron", (0.6, 0.6, 2.4), 0.09, 1.3, sides=8)
    m.cyl("t_iron", (0.6, 0.6, 3.7), 0.15, 0.06, sides=8)                         # a rain cap on the stovepipe
    for k in range(7):                                                            # snow drifted against the walls
        a = 0.9 * k
        _blob(m, "t_snow", (1.25 * math.cos(a), 1.25 * math.sin(a) + 0.2, 0.0), (0.7, 0.5, 0.22), 70 + k, sub=2, rough=0.3, freq=1.6)
    m.cyl("c_dark", (2.1, -0.6, 0.0), 0.42, 0.03, sides=14)                       # the hole, a rim of chipped ice round it
    for k in range(9):
        a = 0.7 * k
        _blob(m, "t_snow", (2.1 + 0.52 * math.cos(a), -0.6 + 0.52 * math.sin(a), 0.03), (0.16, 0.11, 0.06), 80 + k, sub=1, rough=0.3, freq=2.0)
    m.box("t_wood_old", (2.1, 0.1, 0.25), (0.5, 0.4, 0.5))                        # a crate to sit on
    m.beam("t_wood", (2.1, -0.95, 0.03), (2.1, -0.25, 0.03), 0.04)                # a tip-up across the hole, its flag up
    m.beam("t_wood", (2.1, -0.6, 0.03), (2.25, -0.6, 0.55), 0.02)
    m.box("t_red", (2.3, -0.6, 0.5), (0.14, 0.01, 0.1))
    m.cyl("t_galv", (2.75, -0.2, 0.0), 0.15, 0.3, sides=10, r1=0.18)              # a bucket
    m.beam("t_iron", (2.9, -1.1, 0.0), (2.75, -1.05, 1.25), 0.03)                 # an ice auger stood in the snow
    for k in range(3):
        m.beam("t_iron", (2.9 - 0.04 * k, -1.1 + 0.01 * k, 0.1 + 0.12 * k), (2.98 - 0.04 * k, -1.02, 0.16 + 0.12 * k), 0.09, 0.012)
    m.beam("t_iron", (2.75, -1.05, 1.25), (2.6, -1.0, 1.25), 0.03)
    for k in range(3):                                                            # three fish on the ice
        m.beam("t_galv", (1.6 + 0.12 * k, -1.2, 0.03), (1.7 + 0.12 * k, -0.85, 0.03), 0.09, 0.03)
    return m.finish()


LAKE_HUTS = ((40.0, -10.0), (12.0, 35.0), (-25.0, -20.0), (-48.0, 18.0))      # make_world.py's ice huts in the lake model's own x and y; make_lake_ice.py draws the trails to them


def c_frozenlake():
    """The ice of the frozen lake, 100 m in radius. Its top is one flat sheet that carries a picture of the whole lake
    (t_lake_ice, drawn by make_lake_ice.py, 200 m across): wind-packed snow in long drifts, frosted ice, windows of
    clear dark ice with their cracks, and the trails trodden out to the fishing huts. A picture has soft, feathered
    edges at any distance, where cut shapes showed ruler lines up close (B1984, build 3743: the lake read as a blank
    white sheet with one pale straight-edged panel in front). On the sheet lie what should stay crisp under the feet:
    hairline cracks in the clear ice, small wind ripples of snow, a fishing hole by each hut and a bank of snow along
    the shore. Nothing stands more than 4 cm over the sheet: its collider is one box."""
    m = Mesh("FrozenLake")
    R, TOP = 100.0, 0.06
    m.cyl("t_snow", (0, 0, 0), R, TOP, sides=64, cap=False)                       # the sheet's edge, under the shore's snow
    for k in range(64):                                                           # the top: its UVs are x and y over 200 m (UVS), so the picture lies once across it
        a0, a1 = math.tau * k / 64, math.tau * (k + 1) / 64
        m.poly("t_lake_ice", [(0, 0, TOP), (R * math.cos(a0), R * math.sin(a0), TOP), (R * math.cos(a1), R * math.sin(a1), TOP)])
    rng = __import__("random").Random(750)
    wind = 0.44                                                                   # the wind's line across the lake, as in make_lake_ice.py

    # Read the picture, to lay cracks on its clear ice and ripples on its bare ice.
    import numpy as np
    path = os.path.normpath(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "Assets", "World", "Art", "Textures", "Town", "lake_ice_diff.jpg"))
    px = None
    if os.path.exists(path):
        img = bpy.data.images.load(path)
        w, h = img.size
        px = np.empty(w * h * 4, dtype=np.float32)
        img.pixels.foreach_get(px)
        px = px.reshape(h, w, 4)
        bpy.data.images.remove(img)
    else:
        print("FrozenLake: no picture at %s (run make_lake_ice.py first); no cracks or ripples laid" % path)

    def tone(x, y):
        """How light the picture is at a spot: under 0.4 is clear ice, over 0.9 snow."""
        if px is None:
            return 1.0
        c = px[int((y / 200.0) % 1.0 * h) % h, int((x / 200.0) % 1.0 * w) % w]
        return float(c[0] + c[1] + c[2]) / 3.0

    def lens(mat, c, ln, wd, yaw, crown, k=10, tail=0.0):
        """A low mound lying on the ice, long in one line: a fan of k triangles with its rim on the sheet."""
        ca, sa = math.cos(yaw), math.sin(yaw)
        top = m.bm.verts.new((c[0], c[1], TOP + crown))
        rim = []
        for q in range(k):
            t = math.tau * q / k
            x, y = ln * math.cos(t), wd * math.sin(t) * (1 - tail * 0.5 * (1 - math.cos(t)))
            rim.append(m.bm.verts.new((c[0] + x * ca - y * sa, c[1] + x * sa + y * ca, TOP + 0.003)))
        m._tag([m.bm.faces.new((top, rim[q], rim[(q + 1) % k])) for q in range(k)], mat)

    done = 0
    for k in range(3000):                                                         # hairline cracks in the clear ice, crisp under the feet
        x, y = rng.uniform(-90, 90), rng.uniform(-90, 90)
        if math.hypot(x, y) > 88 or tone(x, y) > 0.38:
            continue
        p, a = Vector((x, y, TOP + 0.008)), rng.uniform(0, math.tau)
        for q in range(rng.randint(2, 3)):
            a += rng.uniform(-0.5, 0.5)
            e = p + Vector((math.cos(a), math.sin(a), 0)) * rng.uniform(1.4, 4.0)
            if tone(e.x, e.y) > 0.5:
                break
            m.beam("t_white", p, e, 0.035, 0.012)
            p = e
        done += 1
        if done == 90:
            break
    done = 0
    for k in range(4000):                                                         # small wind ripples of snow on the bare ice, tails down the wind
        x, y = rng.uniform(-92, 92), rng.uniform(-92, 92)
        if math.hypot(x, y) > 90 or not 0.5 < tone(x, y) < 0.86:
            continue
        ln = rng.uniform(0.4, 1.5)                                                # small, and many-sided: a big one showed its straight sides up close
        lens("t_snow", (x, y), ln, ln * rng.uniform(0.22, 0.38), wind + rng.uniform(-0.12, 0.12), 0.012 + 0.012 * ln, k=16, tail=0.8)
        done += 1
        if done == 150:
            break
    for hx, hy in LAKE_HUTS:                                                      # a fishing hole 2.6 m from each hut, toward the middle, in a ring of chipped ice
        d = math.hypot(hx, hy)
        c = (hx - 2.6 * hx / d, hy - 2.6 * hy / d, TOP + 0.002)
        m.cyl("t_white", c, 0.62, 0.016, sides=14)
        m.cyl("c_dark", (c[0], c[1], TOP + 0.01), 0.36, 0.014, sides=14)
    for k in range(48):                                                           # snow blown up along the shore, lying along it
        a = math.tau * k / 48 + rng.uniform(-0.03, 0.03)
        d = rng.uniform(95.5, 98.5)
        lens("t_snow", (d * math.cos(a), d * math.sin(a)), rng.uniform(5.0, 8.0), rng.uniform(1.4, 2.6), a + math.pi / 2 + rng.uniform(-0.15, 0.15), 0.036, k=22)
    return m.finish(recalc=False)                                                 # every face is wound to face up or out already


def c_palm(far=False):
    """A date palm for the oasis, 7.5 m: a leaning trunk scarred by old leaf bases, a crown of feathered fronds (a rib
    with rows of leaflets, not flat paddles), a skirt of dead fronds under it and bunches of dates (B1984, build 3729).
    The trunk is in bark: in sawn planks (build 3748, the desert village) it read as a stack of square wooden blocks."""
    m = Mesh("Palm_Far" if far else "Palm")
    top = None
    rings = []
    for k in range(9):
        t = k / 8
        c = (0.9 * t * t, 0.15 * t, 7.2 * t - 0.3)
        rings.append((c, 0.3 - 0.1 * t + (0.03 if k % 2 else 0)))
        top = c
    m.lathe("t_bark", rings, sides=6 if far else 9, jitter=0.05, tip=False)
    for k in range(0 if far else 72):                                                           # old leaf bases in a close spiral up the trunk
        t = 0.05 + 0.93 * k / 72
        c = Vector((0.9 * t * t, 0.15 * t, 7.2 * t - 0.3))
        a = 2.39996 * k
        r = 0.295 - 0.1 * t
        m.beam("t_bark", c + Vector((math.cos(a) * r, math.sin(a) * r, 0)), c + Vector((math.cos(a) * (r + 0.055), math.sin(a) * (r + 0.055), 0.13)), 0.12, 0.045)
    top = Vector(top)
    _blob(m, "t_bark", top + Vector((0, 0, 0.05)), (0.42, 0.42, 0.42), 31, sub=2, rough=0.2, freq=2.0)

    _palm_crown(m, top, 42, 3.7, 31, n=3 if far else 7, pairs=9 if far else 30, blade=3.0 if far else 1.0)
    for k in range(0 if far else 9):                                              # dead fronds folded down against the trunk
        _palm_frond(m, top + Vector((0, 0, -0.1)), 0.7 * k + 0.4, -0.5 - 0.16 * (k % 3), 2.1 + 0.3 * (k % 2), 1.0, "t_palmdry", n=5, pairs=16)
    for k in range(4):                                                            # bunches of dates on arching stalks
        a = 1.6 * k + 0.5
        d = Vector((math.cos(a), math.sin(a), 0))
        mid, end = top + d * 0.42 + Vector((0, 0, 0.12)), top + d * 0.6 + Vector((0, 0, -0.3))
        m.beam("g_orange", top + Vector((0, 0, 0.1)), mid, 0.03)
        m.beam("g_orange", mid, end, 0.025)
        _blob(m, "t_rust", end + Vector((0, 0, -0.22)), (0.12, 0.12, 0.26), 40 + k, sub=2, rough=0.4, freq=5.0)
    return m.finish() if far else [m.finish(), c_palm(far=True)]


def _palm_frond(m, root, a, up, reach, bend, mat, n=7, pairs=30, blade=1.0):
    """One feathered palm leaf: it leaves the crown at `up` radians above the level and bends down by `bend` radians on
    its way out. Its leaflets stand in a shallow V along the rib, long in the middle and short at both ends, each one
    a narrow blade folded once. The material shows both sides, so a blade is two triangles."""
    d, side = Vector((math.cos(a), math.sin(a), 0)), Vector((-math.sin(a), math.cos(a), 0))
    pts, dirs, p = [], [], Vector(root)
    for j in range(n + 1):
        u = j / n
        t = up - bend * u ** 1.5
        dirs.append(d * math.cos(t) + Vector((0, 0, math.sin(t))))
        pts.append(p.copy())
        p = p + dirs[-1] * (reach / n)
    for j in range(n):
        m.beam("t_palmdry" if mat == "t_palmdry" else "t_datepalm", pts[j], pts[j + 1], 0.055 * (1 - 0.8 * j / n), 0.03 * (1 - 0.6 * j / n))
    dry = mat == "t_palmdry"
    for h in range(pairs):
        w = 0.14 + 0.86 * (h + 0.5) / pairs
        j = min(n - 1, int(w * n))
        p0 = pts[j].lerp(pts[j + 1], w * n - j)
        t = dirs[j]
        nrm = side.cross(t).normalized()
        if nrm.z < 0:
            nrm = -nrm
        ln = reach * 0.155 * (0.25 + 1.0 * math.sin(math.pi * min(1.0, 0.16 + 0.80 * w)) ** 0.8) * (0.9 + 0.2 * ((h * 7 + int(a * 10)) % 5) / 5)
        for sgn in (-1, 1):
            out = (side * sgn * (1.0 - 0.45 * w) + t * (0.45 + 0.75 * w) + nrm * (-0.35 if dry else 0.32)).normalized()
            tip = p0 + out * ln + Vector((0, 0, -0.16 * ln if not dry else -0.4 * ln))
            mid = p0 + out * ln * 0.45
            wide = t * (0.031 if not dry else 0.016) * blade * (reach / 3.7)
            m.poly(mat, [p0, mid + wide, tip, mid - wide])


def _palm_crown(m, top, count, reach, seed, n=7, pairs=30, blade=1.0):
    """A full round head of leaves: young ones near upright in the middle, older ones lower and more bent, in the same
    golden-angle order a palm grows them."""
    import random
    rng = random.Random(seed)
    for k in range(count):
        t = k / (count - 1)                                                       # 0 the newest leaf, 1 the oldest
        _palm_frond(m, top + Vector((0, 0, 0.35 - 0.3 * t)), 2.39996 * k + rng.uniform(-0.12, 0.12), 1.38 - 1.62 * t + rng.uniform(-0.08, 0.08),
                    reach * (0.72 + 0.28 * math.sin(math.pi * min(1.0, 0.25 + t * 0.6))) * rng.uniform(0.93, 1.05), 0.66 + 0.62 * t, "t_datepalm", n=n, pairs=pairs, blade=blade)


def c_palmyoung():
    """A young date palm, 3 m: an offshoot at the foot of a grown one, all leaves from a stub of trunk (B1984)."""
    m = Mesh("PalmYoung")
    m.lathe("t_bark", [((0, 0, -0.3), 0.24), ((0, 0, 0.15), 0.27), ((0, 0, 0.5), 0.2)], sides=9, jitter=0.05, tip=False)
    _blob(m, "t_bark", Vector((0, 0, 0.5)), (0.24, 0.24, 0.26), 33, sub=2, rough=0.25, freq=2.5)
    _palm_crown(m, Vector((0, 0, 0.55)), 20, 2.5, 7)
    for k in range(4):
        _palm_frond(m, Vector((0, 0, 0.5)), 1.5 * k + 0.9, 0.1, 1.5, 0.6, "t_palmdry", n=5, pairs=14)
    return m.finish()


def c_stonewell():
    """An old stone well: a wall of rough stones laid in courses under a worn coping, a shingled roof on braced posts, a
    windlass with a crank and the rope wound on it, a hooped bucket on the wall, a stone trough and worn flags round
    it (B1984: it was one smooth ring with a plain pot for a bucket)."""
    m = Mesh("StoneWell")
    rz = lambda deg: (0, 0, math.radians(deg))
    ry = Matrix.Rotation(math.radians(90), 4, 'Y')
    m.cyl("t_stone", (0, 0, 0), 0.8, 1.0, sides=16)                               # the core behind the stones, so no gap shows through
    m.cyl("c_dark", (0, 0, 1.0), 0.62, 0.02, sides=16)                             # the dark of the shaft
    for course in range(4):                                                       # the wall, stone by stone
        n = 11
        for q in range(n):
            a = 360.0 * (q + 0.5 * (course % 2)) / n
            ar = math.radians(a)
            h = 0.24 + 0.03 * ((q * 3 + course) % 3)
            m.box("t_stone", (0.86 * math.cos(ar), 0.86 * math.sin(ar), 0.02 + course * 0.25 + h / 2),
                  (0.36 + 0.03 * ((q + course) % 2), 0.62 - 0.02 * (q % 3), h), rot=rz(a))
    for q in range(9):                                                            # the coping, a little proud and uneven
        a = 360.0 * q / 9 + 9
        ar = math.radians(a)
        m.box("t_stone", (0.9 * math.cos(ar), 0.9 * math.sin(ar), 1.07 + 0.012 * (q % 3)), (0.5, 0.66, 0.1), rot=rz(a))
    for q in range(13):                                                           # flags laid round it, worn and sunk
        a = 360.0 * q / 13
        ar = math.radians(a)
        d = 1.55 + 0.25 * (q % 2)
        m.box("t_stone", (d * math.cos(ar), d * math.sin(ar), 0.0), (0.62 + 0.1 * (q % 3), 0.56, 0.08), rot=rz(a + 12 * (q % 3)))
    for x in (-1.12, 1.12):                                                       # posts with braces to the roof plate
        m.box("t_timber", (x, 0, 1.45), (0.17, 0.17, 2.9))
        sgn = 1 if x > 0 else -1
        for y in (-0.5, 0.5):
            m.beam("t_timber", (x, 0, 2.2), (x, y, 2.78), 0.09)
        m.box("t_timber", (x, 0, 2.86), (0.14, 1.6, 0.12))
        m.beam("t_wood_old", (x, 0, 0.0), (x + sgn * 0.45, 0, 0.0), 0.2, 0.12)   # a foot block
    m.box("t_timber", (0, 0, 2.86), (2.4, 0.14, 0.12))
    for sy in (-1, 1):                                                            # the roof: boards, then rows of shingles
        for row in range(5):
            y = sy * (0.12 + 0.2 * row)
            z = 3.42 - 0.118 * row
            for q in range(9):
                m.box("t_wood_old" if (q + row) % 3 else "t_wood", (-1.2 + 0.3 * q + 0.07 * (row % 2), y, z), (0.29, 0.27, 0.035),
                      rot=(math.radians(-sy * 30), 0, 0))
    m.box("t_wood_old", (0, 0, 3.5), (2.8, 0.12, 0.08))                           # ridge board
    m.cyl("t_wood_old", (-1.05, 0, 2.05), 0.085, 2.1, sides=10, rot=ry)           # the windlass drum
    for k in range(9):                                                            # rope wound on it
        m.rope([(-0.25 + 0.05 * (k + q / 12), 0.1 * math.cos(q * math.pi / 6), 2.05 + 0.1 * math.sin(q * math.pi / 6)) for q in range(13)], 0.022, ends=k in (0, 8))
    m.beam("t_iron", (1.2, 0, 2.05), (1.42, 0, 2.05), 0.035)                      # the crank
    m.beam("t_iron", (1.42, 0, 2.05), (1.42, 0.3, 1.86), 0.035)
    m.beam("t_wood", (1.42, 0.3, 1.86), (1.62, 0.3, 1.86), 0.05)
    m.beam("t_rope", (0.15, 0, 1.96), (0.15, 0.1, 1.5), 0.025)                    # rope down to the bucket's handle
    bx, by, bz = 0.3, 0.82, 1.13                                                  # the bucket, standing on the coping
    m.cyl("t_wood", (bx, by, bz), 0.15, 0.3, sides=12, r1=0.18)
    for z in (0.05, 0.24):
        m.cyl("t_iron", (bx, by, bz + z), 0.165 + 0.02 * (z > 0.1), 0.025, sides=12)
    m.beam("t_iron", (bx - 0.17, by, bz + 0.3), (bx, by, bz + 0.47), 0.015)
    m.beam("t_iron", (bx, by, bz + 0.47), (bx + 0.17, by, bz + 0.3), 0.015)
    m.beam("t_rope", (0.15, 0.1, 1.5), (bx, by, bz + 0.47), 0.025)
    m.box("t_stone", (-0.4, -1.75, 0.22), (1.5, 0.6, 0.44))                       # a stone trough for the horses
    m.box("c_dark", (-0.4, -1.75, 0.4), (1.28, 0.4, 0.06))
    return m.finish()


def c_wagonwreck():
    """A sun-bleached wagon left by the road: a tilted bed of loose boards with one gone, spoked wheels with iron tires
    (one still on, one lying in the sand, one broken), bare hoops with rags of canvas, the seat box, a split barrel
    and boards thrown about (B1984)."""
    m = Mesh("WagonWreck")
    rx = Matrix.Rotation(math.radians(90), 4, 'X')

    def wheel(c, rot, r=0.62, broken=0):
        """Rim of wooden felloes, an iron tire, a hub and 12 spokes; broken leaves that many spokes and felloes out."""
        M = Matrix.Translation(Vector(c)) @ rot
        for k in range(12):
            if k < broken:
                continue
            a0, a1 = math.tau * k / 12, math.tau * (k + 1) / 12
            p0 = M @ Vector((r * 0.94 * math.cos(a0), r * 0.94 * math.sin(a0), 0))
            p1 = M @ Vector((r * 0.94 * math.cos(a1), r * 0.94 * math.sin(a1), 0))
            m.beam("t_wood_old", tuple(p0), tuple(p1), 0.07, 0.08)
            q0 = M @ Vector((r * math.cos(a0), r * math.sin(a0), 0))
            q1 = M @ Vector((r * math.cos(a1), r * math.sin(a1), 0))
            m.beam("t_rust", tuple(q0), tuple(q1), 0.02, 0.085)
            am = (a0 + a1) / 2
            m.beam("t_wood_old", tuple(M @ Vector((0.09 * math.cos(am), 0.09 * math.sin(am), 0))),
                   tuple(M @ Vector((r * 0.92 * math.cos(am), r * 0.92 * math.sin(am), 0))), 0.035)
        m.cyl("t_wood_old", tuple(M @ Vector((0, 0, -0.1))), 0.11, 0.2, sides=10, rot=rot)
        m.cyl("t_rust", tuple(M @ Vector((0, 0, 0.1))), 0.06, 0.04, sides=8, rot=rot)

    tilt = (0, 0.13, 0)
    for k, y in enumerate((-0.52, -0.26, 0.0, 0.26, 0.52)):                       # the bed's boards, one gone and one sprung
        if k == 3:
            continue
        m.box("t_wood_old", (0, y, 0.75 + (0.05 if k == 1 else 0)), (3.3, 0.24, 0.05), rot=(0.06 if k == 1 else 0, 0.13, 0.02 if k == 1 else 0))
    for x in (-1.3, 0.0, 1.3):                                                    # bolsters under them
        m.box("t_wood_old", (x, 0, 0.7 - 0.13 * x), (0.12, 1.3, 0.1), rot=tilt)
    for y in (-0.65, 0.65):                                                       # side boards: two planks a side, the top one broken off short
        m.box("t_wood_old", (0, y, 0.92), (3.3, 0.05, 0.26), rot=tilt)
        m.box("t_wood_old", (-0.5 if y < 0 else 0.4, y, 1.19 + (0.065 if y < 0 else -0.05)), (2.1 if y < 0 else 2.4, 0.05, 0.24), rot=tilt)
        for x in (-1.4, -0.2, 1.0):
            m.box("t_rust", (x, y * 1.05, 1.0 - 0.13 * x), (0.05, 0.02, 0.5), rot=tilt)        # iron straps
    m.box("t_wood_old", (-1.75, 0, 1.2), (0.3, 1.2, 0.05), rot=(0, 0.13, 0))      # the seat board on its box
    m.box("t_wood_old", (-1.7, 0, 1.08), (0.3, 1.0, 0.22), rot=tilt)
    m.box("t_wood_old", (-2.4, 0, 0.45), (1.8, 0.1, 0.1), rot=(0, 0.3, 0))        # the tongue, down in the sand
    m.cyl("t_rust", (1.0, -0.8, 0.62), 0.035, 1.6, sides=6, rot=Matrix.Rotation(math.radians(-90), 4, 'X'))   # the back axle
    wheel((1.0, 0.76, 0.62), rx)                                                  # one wheel still on
    wheel((1.4, -1.25, 0.06), Matrix.Rotation(0.08, 4, 'X'), broken=0)            # one lying in the sand
    wheel((-1.2, 0.95, 0.42), Matrix.Rotation(math.radians(70), 4, 'X') @ Matrix.Rotation(0.5, 4, 'Z'), r=0.5, broken=5)   # a front wheel, half of it gone
    for j, x in enumerate((-1.1, 0.0, 1.1)):
        hoop = [((x, 0.62 * math.cos(math.pi * k / 8), 1.2 - 0.13 * x + 0.95 * math.sin(math.pi * k / 8)), 0.025) for k in range(9)]
        m.lathe("t_wood_old", hoop, sides=5, jitter=0.0, tip=False)
        if j:                                                                     # rags of the cover still hanging
            for k in (1 + j, 5):
                a = math.pi * k / 8
                m.box("g_tan", (x, 0.64 * math.cos(a), 1.2 - 0.13 * x + 0.95 * math.sin(a) - 0.16 - 0.04 * j), (0.05, 0.2, 0.22 + 0.06 * j), rot=(0.12 * (k - 3), 0.2 * j, 0))
    m.cyl("t_wood_old", (0.4, 0.1, 0.8), 0.24, 0.6, sides=10, rot=Matrix.Rotation(1.35, 4, 'X'))      # a split barrel on its side in the bed
    for z in (0.12, 0.45):
        m.cyl("t_rust", (0.4, 0.1 - z * 0.97, 0.8 + z * 0.22), 0.25, 0.03, sides=10, rot=Matrix.Rotation(1.35, 4, 'X'))
    for j in range(6):                                                            # what is left of the cover, sagging between the back two hoops
        a0, a1 = math.pi * (0.4 + 0.75 * j) / 8, math.pi * (0.4 + 0.75 * (j + 1)) / 8
        for i in range(4):
            xa = 0.02 + 0.27 * i
            L = 0.27 if (i + j) % 5 else 0.14                                     # torn short here and there
            if j >= 4 and i < 2:
                continue                                                          # the near corner is gone
            sag = 0.09 * math.sin(math.pi * (i + 0.5) / 4)
            p0 = (xa + L / 2, 0.65 * math.cos(a0), 1.2 - 0.13 * (xa + L / 2) + 0.97 * math.sin(a0) - sag)
            p1 = (xa + L / 2, 0.65 * math.cos(a1), 1.2 - 0.13 * (xa + L / 2) + 0.97 * math.sin(a1) - sag)
            m.beam("t_canvas", p0, p1, L, 0.012)
    for x, y, sx_, sy_ in ((1.05, 1.0, 0.9, 0.5), (1.5, -1.3, 1.0, 0.9), (-2.9, 0.0, 0.8, 0.5), (-1.2, 1.2, 0.7, 0.5), (0.2, -0.75, 1.5, 0.35)):   # sand drifted against it
        _blob(m, "t_sawdust", (x, y, -0.04), (sx_, sy_, 0.16), int(40 + x * 7), sub=3, rough=0.25, freq=1.6)
    m.box("t_wood_old", (2.5, 0.9, 0.2), (0.75, 0.45, 0.4), rot=(0, 0, 0.5))      # a trunk thrown off the back, its lid sprung
    m.box("t_wood_old", (2.47, 0.96, 0.45), (0.78, 0.47, 0.05), rot=(0.35, 0, 0.5))
    for dx in (-0.25, 0.25):
        m.box("t_rust", (2.5 + dx * math.cos(0.5), 0.9 + dx * math.sin(0.5), 0.2), (0.04, 0.47, 0.42), rot=(0, 0, 0.5))
    m.beam("t_wood_old", (-3.2, -0.5, 0.1), (-3.2, 0.5, 0.14), 0.09, 0.09)        # the singletree still chained to the tongue
    for k in range(5):                                                            # dry grass grown up through the bed and the wheel
        gx, gy = (0.75 - 0.1 * k, 0.3 * (k - 2)) if k < 3 else (1.3 + 0.2 * (k - 3), -1.2 - 0.15 * (k - 3))
        for b in range(5):
            m.beam("t_dunegrass", (gx, gy, 0.0), (gx + 0.12 * math.cos(b * 1.3), gy + 0.12 * math.sin(b * 1.3), 0.5 + 0.08 * b), 0.012, 0.012)
    for x, y, r_, L_ in ((2.2, 0.3, 0.6, 1.1), (-0.6, -1.5, -0.3, 1.4), (2.0, -0.6, 1.2, 0.7)):      # boards in the sand
        m.box("t_wood_old", (x, y, 0.03), (L_, 0.22, 0.04), rot=(0, 0.03, r_))
    return m.finish()


COUNTRY_MODELS = [("DesertStreet", lambda: desert_street("DesertStreet")), ("DesertStreetX", lambda: desert_street("DesertStreetX", False)), ("DesertStreetEnd", lambda: desert_street_end()), ("Lighthouse", c_lighthouse),
                  ("CoveredBridge", c_coveredbridge), ("LogPile", c_logpile), ("Sawmill", c_sawmill),
                  ("MountainHut", c_mountainhut), ("HutSnow", c_hutsnow), ("ChimneySmoke", c_chimneysmoke), ("ChimneySmokeWinter", c_chimneysmokewinter), ("FairTent", c_fairtent), ("FairTentPlain", lambda: c_fairtent(True)), ("FairWagon", c_fairwagon), ("FairLights", c_fairlights), ("SnowWoodpile", c_snowwoodpile), ("SnowShed", c_snowshed), ("SnowFence", c_snowfence), ("Sleigh", c_sleigh), ("XcLog", c_xclog), ("XcBrush", c_xcbrush),
                  ("LookoutTower", c_lookout), ("RailStation", c_railstation), ("RailTrack", c_railtrack), ("RailTrackOld", c_railtrack_old), ("RailBuffer", c_railbuffer), ("Boxcar", c_boxcar), ("Stumps", c_stumps), ("SlashPile", c_slashpile),
                  # more for the mesa, tundra and desert (B750)
                  ("RockArch", c_rockarch), ("Hoodoo", c_hoodoo), ("CanyonWall", c_canyonwall), ("RedBoulders", c_redboulders), ("RedSlab", c_redslab), ("Cairn", c_cairn), ("Waterfall", c_waterfall), ("Igloo", c_igloo),
                  ("IceHut", c_icehut), ("FrozenLake", c_frozenlake), ("Palm", c_palm), ("PalmYoung", c_palmyoung), ("StoneWell", c_stonewell),
                  ("WagonWreck", c_wagonwreck)]


def export_country():
    want = [w for w in os.environ.get("COUNTRY_MODELS", "").split(",") if w]      # COUNTRY_MODELS=Palm,Hoodoo builds only those
    for name, fn in COUNTRY_MODELS:
        if want and name not in want:
            continue
        clear()
        made = fn()                                                      # one object, or a list (Campfire: logs + flames)
        if name == "Hoodoo":                                             # a light copy for far views (B2069); CanyonWall brings its own
            made = made + [far_join(made, name, 0.2)]
        export(made if isinstance(made, list) else [made], name, smooth=name in ("RockArch", "Hoodoo", "CanyonWall", "RedBoulders", "RedSlab", "Cairn", "Waterfall", "Igloo", "Palm", "PalmYoung", "BluffLedge", "BrookStones", "AdobeWall"))


# ------------------------------------------------------------------ the city canal (B1061)
# User, Dec 24: "Canal Bridge should go over a canal". The Canal Bridge block's canal runs on through the blocks
# either side, under the two cross streets, and ends in stone culverts that carry it on under the city. The pieces
# match LmCanal: canal along X, walls at y +-12.6, floor 3.2 m down; the water surface is the world's river ribbon
# (make_world.py), so these pieces carry no water of their own.
# B2243: cut gray stone, the pavers and railings of the city's own streets, and road bridges level with the street. They were field stone,
# the canal wall's coping lay 30 cm high across both ends of the roadway, and the roadway sat 8 cm under the street.
def _canal_walls(m, x0, x1, coping=True):
    L, cx = x1 - x0, (x0 + x1) / 2
    top = 0.0 if coping else -0.35                                                # under a road bridge the walls stop below its deck
    for sy in (-1, 1):
        m.box("c_stone", (cx, sy * 12.6, (top - 3.2) / 2), (L, 1.2, top + 3.2))   # walls
        if coping:
            m.box("c_stone", (cx, sy * 12.4, 0.13), (L, 1.6, 0.26))               # coping, its top edge cut back
            m.box("c_stone", (cx, sy * 12.4, 0.28), (L, 1.54, 0.04))
        m.box("c_dark", (cx, sy * 11.99, -1.05), (L, 0.02, 0.25))                 # the damp line at the water
    m.box("t_stone", (cx, 0, -3.2), (L, 24, 0.3))                                 # floor


def _canal_rail(m, x0, x1, sy, y=12.0, along="x"):
    """An iron railing like the Canal Bridge's (LmCanal): posts with ball tops every 3 m, two rails and bars between them, in
    the line of WorldTown.Canal.cs's solid boxes and no taller than they are."""
    at = (lambda u: (u, sy * y)) if along == "x" else (lambda u: (sy * y, u))
    size = (lambda l, w: (l, w)) if along == "x" else (lambda l, w: (w, l))
    n = max(1, int(round((x1 - x0) / 3.0)))
    for k in range(n + 1):
        u = x0 + (x1 - x0) * k / n
        u = min(max(u, x0 + 0.04), x1 - 0.04)
        m.box("t_iron", (*at(u), 0.80), (0.07, 0.07, 1.0))
        m.cyl("t_iron", (*at(u), 1.28), 0.035, 0.035, sides=8, r1=0.055)
        m.cyl("t_iron", (*at(u), 1.315), 0.055, 0.04, sides=8, r1=0.02)
    for z, t in ((0.42, 0.035), (1.22, 0.05)):
        m.box("t_iron", (*at((x0 + x1) / 2), z), (*size(x1 - x0, 0.045), t))
    q = int((x1 - x0) / 0.19)
    for k in range(1, q):
        m.cyl("t_iron", (*at(x0 + (x1 - x0) * k / q), 0.42), 0.011, 0.8, sides=4, cap=False)


def _canal_quay_sides(m, x0, x1, gap=None):
    L, cx = x1 - x0, (x0 + x1) / 2
    for sy in (-1, 1):
        m.box("c_pave", (cx, sy * 22.45, -0.1), (L, 15.1, 0.2))                   # the quays: the sidewalks' pavers
        m.box("c_setts", (cx, sy * 14.05, -0.1), (L, 1.7, 0.2))                   # and a strip of cut granite along the coping
        if gap and sy == gap[2]:
            _canal_rail(m, x0, gap[0], sy)
            _canal_rail(m, gap[1], x1, sy)
        else:
            _canal_rail(m, x0, x1, sy)
        for x in range(int(x0) + 6, int(x1) - 3, 12):                             # iron mooring rings lying on the coping
            ring = [(x + 0.11 * math.cos(math.pi * k / 4), sy * 12.72 + 0.11 * math.sin(math.pi * k / 4), 0.315) for k in range(9)]
            for p, q in zip(ring, ring[1:]):
                m.beam("t_iron", p, q, 0.022)
            m.box("t_iron", (x, sy * 12.61, 0.315), (0.07, 0.05, 0.05))


def _canal_steps(m, x0, sy):
    """Stone steps down the wall to the water, along the wall, from x0 toward +x."""
    for k in range(10):
        z = -0.25 - 0.3 * k
        m.box("c_stone", (x0 + 0.5 + 0.55 * k, sy * 11.4, z - 0.15), (0.55, 1.2, 0.3 + 0.3 * k))


def _sheet(m, mat, pts, out):
    """One face, turned so it shows from the side `out` points to."""
    n = (Vector(pts[1]) - Vector(pts[0])).cross(Vector(pts[2]) - Vector(pts[0]))
    m.poly(mat, pts if n.dot(Vector(out)) > 0 else pts[::-1])


def _slab_x(m, mat, pts, x0, x1):
    """prism() along x with its points put in the order that turns every face outward."""
    area = sum(p[0] * q[1] - q[0] * p[1] for p, q in zip(pts, pts[1:] + pts[:1]))
    m.prism(mat, pts[::-1] if area > 0 else pts, "x", min(x0, x1), max(x0, x1))


def _arch_face(m, x, sx, y0, y1, spring, rise, top, stones=11, deep=0.3, soffit=None):
    """An arch in a wall that faces sx along x: cut wedge stones with a tall keystone, the wall over them up to `top`, and with
    soffit = the far side's x, the vault through to it. The curve is flat, rising `rise` over `spring`."""
    mid, half = (y0 + y1) / 2, (y1 - y0) / 2
    def low(t):
        return spring + rise * (1 - t * t)
    def out_(t):                                                                  # the curve's outward direction in (y, z)
        d = Vector((half, -2 * rise * t)).normalized()
        return Vector((-d.y, d.x))
    N = stones * 2
    for k in range(N):
        t0, t1 = -1 + 2 * k / N, -1 + 2 * (k + 1) / N
        a, b = mid + half * t0, mid + half * t1
        _sheet(m, "c_stone", [(x, a, low(t0)), (x, b, low(t1)), (x, b, top), (x, a, top)], (sx, 0, 0))
        if soffit is not None:
            _sheet(m, "c_stone", [(x, a, low(t0)), (x, b, low(t1)), (soffit, b, low(t1)), (soffit, a, low(t0))], (0, 0, -1))
    for k in range(stones):                                                       # the wedge stones, a fine joint between them
        t0, t1 = -1 + 2 * k / stones + 0.0025, -1 + 2 * (k + 1) / stones - 0.0025
        key = k == stones // 2
        d = deep * (1.0 if not key else 1.25)
        p = []
        for t, e in ((t0, 0.0), (t1, 0.0), (t1, d), (t0, d)):
            o = out_(t)
            p.append((mid + half * t + o.x * e, min(low(t) + o.y * e, top)))
        f = 0.05 if not key else 0.09
        _slab_x(m, "c_stone", p, x - sx * 0.02, x + sx * f)


def c_canalend():
    """The last block of the canal: its west end (local -x) closes in a wall with an arched stone culvert that takes
    the water on under the city, behind an iron grille."""
    m = Mesh("CanalEnd")
    _canal_walls(m, -29.4, 30)
    m.box("t_water", (0.3, 0, -1.0), (59.4, 24, 0.05))                            # the water, level with the Canal Bridge's
    _canal_quay_sides(m, -30, 30, gap=(4.0, 10.0, 1))
    _canal_steps(m, 4.0, 1)
    m.box("c_stone", (-29.4, -8.4, -1.5), (1.2, 7.2, 3.6))                        # the end wall either side of the arch
    m.box("c_stone", (-29.4, 8.4, -1.5), (1.2, 7.2, 3.6))
    m.box("c_stone", (-29.4, 0, -0.1), (1.18, 9.6, 0.8))                          # above the arch
    _arch_face(m, -28.8, 1, -4.8, 4.8, -2.4, 1.85, 0.0, stones=13, deep=0.42, soffit=-29.9)      # the arch ring, stone by stone
    m.box("c_dark", (-30.6, 0, -1.9), (1.2, 9.6, 2.6))                            # the dark tunnel beyond
    for k in range(25):                                                           # the grille: upright bars and two flat ones across
        y = -4.56 + 0.38 * k
        m.cyl("t_iron", (-29.0, y, -3.05), 0.022, 0.65 + 1.85 * (1 - (y / 4.8) ** 2), sides=6, cap=False)
    for z in (-1.75, -0.95):
        w = 4.8 * math.sqrt(max(0.0, 1 - (z + 2.4) / 1.85))
        m.box("t_iron", (-29.0, 0, z), (0.03, 2 * w, 0.07))
    m.box("c_stone", (-29.4, 0, 0.13), (1.6, 26.4, 0.26))                         # coping over the end wall
    m.box("c_stone", (-29.4, 0, 0.28), (1.54, 26.3, 0.04))
    _canal_rail(m, -12.0, 12.0, -1, 29.6, "y")                                    # the railing across the end
    for x in (-18.0, 18.0):
        for sy in (-1, 1):                                                        # mooring posts with a turned cap
            m.cyl("t_iron", (x, sy * 14.0, 0.0), 0.17, 0.05, sides=14)
            m.cyl("t_iron", (x, sy * 14.0, 0.05), 0.12, 0.42, sides=14, r1=0.10)
            m.cyl("t_iron", (x, sy * 14.0, 0.47), 0.10, 0.05, sides=14, r1=0.155)
            m.cyl("t_iron", (x, sy * 14.0, 0.52), 0.155, 0.06, sides=14, r1=0.07)
    return m.finish(recalc=False)


def c_canalstreetbridge():
    """A cross street over the canal (B2243): a 14 m wide road bridge of cut stone on three low arches, its roadway level with
    the street at both ends (8 cm over this piece's origin), with the street's center line, granite-edged sidewalks that
    ramp down to the road, and paneled parapets between piers. The street runs along y."""
    m = Mesh("CanalStreetBridge")
    _canal_walls(m, -7, 7, coping=False)
    m.box("t_water", (0, 0, -0.76), (14, 24, 0.05))                               # the water under the arches (this piece sits 0.24 m lower)
    m.box("c_asphalt", (0, 0, -0.06), (11.0, 27.6, 0.28))                         # the roadway, level with the street
    for sx in (-1, 1):
        m.box("c_line", (sx * (37.0 - CENTER_LINE), 0, 0.083), (0.1, 41.4, 0.01))        # the line the streets leave off 20.7 m either side
        m.box("c_dark", (0, sx * 12.9, 0.079), (11.0, 0.05, 0.006))              # the steel joint at each end of the deck
        m.box("c_pave", (sx * 6.28, 0, 0.08), (1.26, 24.0, 0.30))                 # sidewalks, 15 cm over the road as on the streets
        m.box("c_setts", (sx * 5.58, 0, 0.083), (0.16, 24.0, 0.30))               # their granite curb
        for sy in (-1, 1):                                                        # which ramps down to the street's own surface
            _slab_x(m, "c_pave", [(sy * 12.0, -0.07), (sy * 13.8, -0.07), (sy * 13.8, 0.09), (sy * 12.0, 0.23)], sx * 5.5, sx * 6.9)
        # the face over the canal: three arches on two piers with pointed noses, a band at the road's level
        face = sx * 6.9
        for y0, y1 in ((-12.0, -4.5), (-3.6, 3.6), (4.5, 12.0)):
            _arch_face(m, face, sx, y0, y1, -1.0, 0.66, 0.06, stones=11, deep=0.24, soffit=0.0)
        for sy in (-1, 1):
            m.box("c_stone", (sx * 3.45, sy * 4.05, -1.57), (6.9, 0.9, 3.26))
            a, b, n = (face, sy * 4.05 - 0.45), (face, sy * 4.05 + 0.45), (face + sx * 0.75, sy * 4.05)
            for p, q in ((a, n), (n, b)):
                _sheet(m, "c_stone", [(*p, -3.2), (*q, -3.2), (*q, -0.52), (*p, -0.52)], (sx, p[1] + q[1] - 2 * sy * 4.05, 0))
                _sheet(m, "c_stone", [(*p, -0.52), (*q, -0.52), (face, sy * 4.05, -0.18)], (sx * 0.3, p[1] + q[1] - 2 * sy * 4.05, 1))
        m.box("c_stone", (sx * 6.90, 0, 0.11), (0.28, 26.0, 0.14))                # the band
        # the parapet: a base, panels set back between piers, and a coping
        m.box("c_stone", (sx * 6.80, 0, 0.32), (0.36, 26.0, 0.30))
        m.box("c_stone", (sx * 6.80, 0, 0.78), (0.24, 26.0, 0.66))
        m.box("c_stone", (sx * 6.80, 0, 1.15), (0.36, 26.0, 0.12))
        m.box("c_stone", (sx * 6.80, 0, 1.27), (0.50, 26.3, 0.12))
        m.box("c_stone", (sx * 6.80, 0, 1.345), (0.42, 26.2, 0.03))
        for y in (-8.25, -4.05, 0.0, 4.05, 8.25):
            m.box("c_stone", (sx * 6.80, y, 0.68), (0.40, 0.62, 1.06))
        for sy in (-1, 1):                                                        # the end piers, with a stepped cap
            m.box("c_stone", (sx * 6.80, sy * 13.25, 0.60), (0.74, 0.78, 1.46))
            m.box("c_stone", (sx * 6.80, sy * 13.25, 0.30), (0.84, 0.88, 0.36))
            m.box("c_stone", (sx * 6.80, sy * 13.25, 1.40), (0.90, 0.94, 0.14))
            m.cyl("c_stone", (sx * 6.80, sy * 13.25, 1.47), 0.58, 0.16, sides=4, r1=0.14, rot=Matrix.Rotation(math.pi / 4, 4, 'Z'))
    return m.finish(recalc=False)


COUNTRY_MODELS += [("CanalEnd", c_canalend), ("CanalStreetBridge", c_canalstreetbridge)]   # B1061

# ------------------------------------------------------------------ the west between the sea and the desert (B1010-B1019)
# Westport's harbor, the Heron Marsh boardwalk and the Old Mission ruins. Blender: z up, the front faces -y.
def c_netshed():
    """A fisherman's net shed: weathered boards on a stone sill, a slate roof, a plank door, nets and floats hung
    on the side, oars and a crate by the wall."""
    import random as _r
    rng = _r.Random(1011)
    m = Mesh("NetShed")
    W, Dp, H = 4.6, 3.6, 2.5
    m.box("t_stone", (0, 0, 0.12), (W + 0.3, Dp + 0.3, 0.3))
    x = -W / 2
    while x < W / 2 - 0.01:                                                       # vertical boards, uneven widths
        w = min(rng.uniform(0.18, 0.3), W / 2 - x)
        for y, wall in ((-Dp / 2, 0), (Dp / 2, 1)):
            m.box(rng.choice(("t_driftwood", "t_driftwood", "t_timber")), (x + w / 2, y, 0.27 + H / 2), (w - 0.012, 0.07, H + rng.uniform(-0.03, 0.03)))
        x += w
    y = -Dp / 2
    while y < Dp / 2 - 0.01:
        w = min(rng.uniform(0.18, 0.3), Dp / 2 - y)
        for xx in (-W / 2, W / 2):
            m.box(rng.choice(("t_driftwood", "t_driftwood", "t_timber")), (xx, y + w / 2, 0.27 + H / 2), (0.07, w - 0.012, H))
        y += w
    for xx in (-W / 2, W / 2):                                                    # gable ends, boarded to the roof's slope
        for k in range(16):
            y = -Dp / 2 + Dp * (k + 0.5) / 16
            h_ = 1.2 * (1 - abs(y) / (Dp / 2)) - 0.02
            m.box(rng.choice(("t_driftwood", "t_driftwood", "t_timber")), (xx, y, 0.25 + H + h_ / 2), (0.07, Dp / 16 - 0.01, h_ + 0.06))
    for xx in (-W / 2, W / 2):
        for yy in (-Dp / 2, Dp / 2):
            m.box("t_timber", (xx, yy, 0.27 + H / 2), (0.16, 0.16, H))           # corner posts
    hr, rr, ze = Dp / 2 + 0.4, 1.2 * (Dp / 2 + 0.4) / (Dp / 2), 0.27 + H - 1.2 * 0.4 / (Dp / 2)   # B1984: lapped shingle courses on rafters
    tl = math.atan2(rr, hr)
    for sy in (-1, 1):
        for k in range(9):
            f = (k + 0.5) / 9
            m.box("t_roof_slate", (0, sy * hr * (1 - f), ze + rr * f + 0.075), (W + 0.7, math.hypot(hr, rr) / 9 + 0.06, 0.03), rot=(-sy * (tl - 0.06), 0, 0))
        for k in range(7):
            x = -W / 2 - 0.25 + (W + 0.5) * k / 6
            m.beam("t_timber", (x, sy * (hr - 0.05), ze + 0.0), (x, 0, ze + rr - 0.03), 0.07, 0.1)
    m.box("t_timber", (0, 0, ze + rr + 0.09), (W + 0.72, 0.24, 0.04))
    yf = -Dp / 2
    for k in range(5):                                                            # a door of upright planks on two ledges and a brace
        m.box("t_timber", (0.16 + 0.22 * k, yf - 0.06, 1.3), (0.212, 0.05, 2.0))
    for z in (0.62, 1.95):
        m.box("t_wood_old", (0.6, yf - 0.1, z), (1.06, 0.035, 0.13))
        m.box("t_rust", (0.24, yf - 0.125, z), (0.42, 0.012, 0.05))               # strap hinges
    m.beam("t_wood_old", (0.12, yf - 0.1, 0.7), (1.06, yf - 0.1, 1.88), 0.03, 0.12)
    for xx in (0.0, 1.2):
        m.box("t_driftwood", (xx, yf - 0.06, 1.36), (0.11, 0.07, 2.16))
    m.box("t_driftwood", (0.6, yf - 0.06, 2.47), (1.34, 0.08, 0.13))
    m.box("t_iron", (1.02, yf - 0.12, 1.3), (0.05, 0.05, 0.18))
    m.box("t_glass", (-1.3, yf - 0.04, 1.75), (0.7, 0.05, 0.55))                  # a small window in a frame
    for xx in (-1.69, -0.91):
        m.box("t_driftwood", (xx, yf - 0.06, 1.75), (0.09, 0.08, 0.74))
    for z, d_ in ((1.44, 0.16), (2.07, 0.1)):
        m.box("t_driftwood", (-1.3, yf - 0.03 - d_ / 2, z), (0.96, d_, 0.08))
    m.box("t_driftwood", (-1.3, yf - 0.07, 1.75), (0.035, 0.03, 0.55))
    def net(u, v):                                                                # a net hung to dry, its mesh bagging between the pegs
        sag = 0.16 * abs(math.sin(math.pi * 5 * u)) * (1 - 0.5 * v)
        return (-W / 2 - 0.07 - 0.13 * v * (1 - v) * 2 - 0.03 * math.sin(u * 19), -1.45 + 2.8 * u + 0.05 * math.sin(v * 5), 2.5 - sag - 1.75 * v - 0.10 * math.sin(u * 7) * v)
    for s_ in (-1, 1):
        for k in range(-9, 19):
            line = [(k / 18 + 0.5 * v if s_ > 0 else k / 18 + 0.5 - 0.5 * v, v) for v in [q / 7 for q in range(8)]]
            line = [net(u, v) for u, v in line if 0 <= u <= 1]
            if len(line) > 1:
                _tube(m, "t_netcord", line, 0.007, sides=3)
    _tube(m, "t_rope", [net(q / 30, 0) for q in range(31)], 0.014, sides=5)
    _tube(m, "t_rope", [net(q / 20, 1) for q in range(21)], 0.012, sides=5)
    for k in range(5):                                                            # cork and painted floats
        m.cyl("t_red" if k % 2 else "t_white", (-W / 2 - 0.16, -1.2 + 0.55 * k, 2.25), 0.09, 0.14, sides=8,
              rot=Matrix.Rotation(math.radians(90), 4, 'Y'))
    for k, xx in enumerate((W / 2 + 0.12, W / 2 + 0.2)):                          # oars leaning on the wall
        m.beam("t_wood", (xx, -0.4 + 0.5 * k, 0.05), (xx - 0.05, -0.2 + 0.5 * k, 2.3), 0.06)
        m.box("t_wood", (xx, -0.4 + 0.5 * k, 0.4), (0.03, 0.16, 0.5))
    for z in (0.12, 0.27, 0.42):                                                  # a slatted fish crate
        for dy in (-0.24, 0.24):
            m.box("t_driftwood", (-1.6, -Dp / 2 - 0.55 + dy, z), (0.72, 0.025, 0.125))
        for dx in (-0.35, 0.35):
            m.box("t_driftwood", (-1.6 + dx, -Dp / 2 - 0.55, z), (0.025, 0.46, 0.125))
    m.box("t_timber", (-1.6, -Dp / 2 - 0.55, 0.08), (0.68, 0.46, 0.03))
    return m.finish()


def c_fishrack():
    """A drying rack on the shore: two A-frames carrying poles with a net and split fish hung to dry."""
    m = Mesh("FishRack")
    L = 4.0
    for x in (-L / 2, L / 2):
        for s_ in (-1, 1):
            m.beam("t_timber", (x, s_ * 0.55, 0.0), (x, 0.0, 2.0), 0.1)
    m.beam("t_timber", (-L / 2 - 0.2, 0, 1.95), (L / 2 + 0.2, 0, 1.95), 0.09)
    for s_ in (-1, 1):
        m.beam("t_timber", (-L / 2, s_ * 0.3, 1.2), (L / 2, s_ * 0.3, 1.2), 0.06)
    for k in range(10):                                                           # split fish, pairs over the pole
        x = -L / 2 + 0.3 + k * (L - 0.6) / 9
        for s_ in (-1, 1):
            m.box("t_driftwood", (x, s_ * 0.33, 0.95), (0.13, 0.03, 0.5), rot=(s_ * 0.12, 0, 0))
    for k in range(13):                                                           # a net over the top pole
        x = -L / 2 + 0.1 + k * (L - 0.2) / 12
        m.beam("t_rope", (x, -0.04, 1.95), (x + 0.05, -0.5, 0.5), 0.018)
        m.beam("t_rope", (x, 0.04, 1.95), (x - 0.05, 0.5, 0.6), 0.018)
    return m.finish()


def c_lobsterpots():
    """Lobster pots as they are stacked on a beach (B1984: the old ones were loose sticks hung in the air): two square lath
    pots, a third bow-topped one on them, a fourth on the sand, each with its laths nailed to frames, netting over the
    ends, a stone inside to sink it, and beside them a coil of rope and two painted buoys."""
    import random as _r
    rnd = _r.Random(1131)
    m = Mesh("LobsterPots")
    L, W, H = 0.84, 0.50, 0.34
    def pot(x, y, z, yaw, bow):
        T = Matrix.Translation((x, y, z)) @ Matrix.Rotation(yaw, 4, 'Z')
        P = lambda a, b, c_: T @ Vector((a, b, c_))
        lath = lambda a, b, w: m.beam("t_wood_gray", P(*a), P(*b), w, 0.011)
        edge = []                                                                 # the frame's outline across the pot, up one side and down the other
        if bow:
            edge = [(W / 2, 0.02), (W / 2, 0.11)] + [(W / 2 * math.cos(math.pi * k / 10), 0.13 + 0.25 * math.sin(math.pi * k / 10)) for k in range(11)] + [(-W / 2, 0.11), (-W / 2, 0.02)]
        else:
            edge = [(W / 2, 0.02), (W / 2, H), (-W / 2, H), (-W / 2, 0.02)]
        for a in (-L / 2 + 0.03, 0.0, L / 2 - 0.03):                              # three frames
            m.beam("t_wood_old", P(a, -W / 2, 0.02), P(a, W / 2, 0.02), 0.035)
            if bow:
                _tube(m, "t_wood_old", [P(a, q[0], q[1]) for q in edge], 0.013, sides=5)
            else:
                for q0, q1 in zip(edge, edge[1:]):
                    m.beam("t_wood_old", P(a, *q0), P(a, *q1), 0.03)
        for k in range(7):                                                        # floor laths, set apart so it drains
            b = -W / 2 + 0.03 + (W - 0.06) * k / 6
            lath((-L / 2, b, 0.044), (L / 2, b, 0.044), 0.042)
        out = 0.019
        if bow:
            for k in range(10):
                t = math.pi * (k + 0.5) / 10
                e = Vector((math.cos(t), math.sin(t)))
                mid = (W / 2 * e.x + out * e.x, 0.13 + 0.25 * e.y + out * e.y)
                c_ = P(rnd.uniform(-0.006, 0.006), *mid)
                m.box("t_wood_gray", c_, (L, 0.044, 0.011), rot=(t - math.pi / 2, 0, yaw))
            for sy in (-1, 1):
                m.box("t_wood_gray", P(0, sy * (W / 2 + out), 0.085), (L, 0.011, 0.044), rot=(0, 0, yaw))
        else:
            for k in range(7):
                b = -W / 2 + 0.03 + (W - 0.06) * k / 6
                if k != 3:                                                        # the gap is the door's, its lath hinged on leather
                    lath((-L / 2 + rnd.uniform(-0.008, 0.008), b, H + out), (L / 2, b, H + out), 0.042)
            m.box("t_wood_gray", P(0.02, 0, H + out + 0.012), (L * 0.7, 0.05, 0.011), rot=(0, 0.02, yaw))
            for sy in (-1, 1):
                for k in range(4):
                    m.box("t_wood_gray", P(rnd.uniform(-0.006, 0.006), sy * (W / 2 + out), 0.075 + 0.075 * k), (L, 0.011, 0.042), rot=(0, 0, yaw))
        roof = lambda b: 0.13 + 0.25 * math.sqrt(max(0.0, 1 - (b / (W / 2)) ** 2)) if bow else H
        for sx in (-1, 1):                                                        # tarred netting over each end, around its hoop
            a = sx * (L / 2 - 0.03)
            ring = [P(a, 0.075 * math.cos(math.tau * k / 10), 0.18 + 0.075 * math.sin(math.tau * k / 10)) for k in range(10)]
            _tube(m, "t_rope", ring, 0.006, sides=4, closed=True)
            for k in range(-7, 8):
                for way in (-1, 1):                                               # two sets of slanted cords make the mesh
                    pts = []
                    for n in range(25):
                        zz = 0.03 + 0.36 * n / 24
                        b = way * (zz - 0.2) + k * 0.078
                        if abs(b) < W / 2 - 0.005 and zz < roof(b) - 0.004 and math.hypot(b, zz - 0.18) > 0.075:
                            pts.append((b, zz))
                        elif pts:
                            break
                    if len(pts) > 2:
                        m.beam("t_netcord", P(a, *pts[0]), P(a, *pts[-1]), 0.005)
        m.cyl("t_menhir", P(0.16, 0.06, 0.05), 0.085, 0.05, sides=9)              # its ballast stone
    pot(-0.47, 0.0, 0.0, 0.03, False)
    pot(0.46, 0.04, 0.0, -0.05, False)
    pot(0.0, 0.03, 0.385, 0.10, True)
    pot(-0.25, -0.78, 0.0, 0.42, True)
    for k in range(4):                                                            # warp coiled down beside them
        q = 0.25 - 0.012 * k
        m.rope([(0.72 + 0.012 * math.sin(k * 2.1) + q * math.cos(math.tau * i / 16), -0.62 + 0.012 * math.cos(k * 1.7) + q * math.sin(math.tau * i / 16), 0.016 + 0.027 * k) for i in range(17)], 0.014, sides=6)
    m.rope([(0.72 + 0.16 * math.cos(math.tau * i / 14), -0.62 + 0.16 * math.sin(math.tau * i / 14), 0.016) for i in range(15)], 0.014, sides=6)
    for (x, y, yaw, mat) in ((1.02, -0.3, 0.5, "t_red"), (0.98, -0.02, 2.2, "t_white")):   # lobster buoys on their sides, a band and a spindle on each
        d = Vector((math.cos(yaw), math.sin(yaw), 0))
        c_ = Vector((x, y, 0.075))
        prof = ((-0.15, 0.02), (-0.14, 0.05), (-0.11, 0.07), (0.04, 0.074), (0.12, 0.055), (0.16, 0.022))
        _tube(m, mat, [c_ + d * t for t, _ in prof], [q for _, q in prof], sides=14)
        _tube(m, "t_white" if mat == "t_red" else "t_blue", [c_ + d * -0.06, c_ + d * -0.01], 0.0755, sides=14)
        m.beam("t_wood_old", c_ - d * 0.25, c_ + d * 0.24, 0.022)
    return m.finish()


def c_boardwalk():
    """6 m of plank boardwalk on posts (deck top at the origin, the walk runs along y), with a low rail each side."""
    import random as _r
    rng = _r.Random(1013)
    m = Mesh("Boardwalk")
    L, half = 6.0, 1.0
    n = int(L / 0.2)
    for i in range(n):
        y = -L / 2 + (i + 0.5) * L / n
        m.box("t_wood_gray", (rng.uniform(-0.02, 0.02), y, -0.03), (2 * half + rng.uniform(-0.04, 0.04), L / n - 0.015, 0.05))
    for x in (-half + 0.1, half - 0.1):
        m.box("t_timber", (x, 0, -0.14), (0.12, L, 0.16))                         # stringers
    for y in (-L / 2 + 0.2, L / 2 - 0.2):
        for x in (-half + 0.08, half - 0.08):
            m.cyl("t_timber", (x, y, -2.0), 0.08, 2.0 + 0.95, sides=7)            # posts, down into the mud, up as rail posts
        m.box("t_timber", (0, y, -0.28), (2 * half + 0.1, 0.12, 0.14))
    for x in (-half + 0.08, half - 0.08):
        m.box("t_wood_gray", (x, 0, 0.9), (0.08, L, 0.1))                              # rails
        m.box("t_wood_gray", (x, 0, 0.45), (0.05, L, 0.08))
    return m.finish()


def c_birdblind():
    """A bird blind on stilts at the end of the boardwalk: a hut of gray upright boards with a long viewing slot facing the
    pools (-y), the door at the back (+y), a bench inside, a shingle lean-to roof on rafters."""
    import random
    rnd = random.Random(1018)
    m = Mesh("BirdBlind")
    W, Dp, H = 4.4, 3.0, 2.3
    tilt = 0.12
    under = lambda y: H + 0.09 - math.tan(tilt) * (y - 0.1)                       # the roof's underside at y
    wood = lambda: "t_driftwood" if rnd.random() < 0.65 else "t_timber"
    for k in range(17):                                                           # floor boards, level with the walk
        y = -(Dp + 0.4) / 2 + (Dp + 0.4) * (k + 0.5) / 17
        m.box(wood(), (0, y, -0.03), (W + 0.4, 0.19, 0.06))
    for y in (-Dp / 2, 0, Dp / 2):
        m.box("t_timber", (0, y, -0.14), (W + 0.3, 0.12, 0.16))
    for x in (-W / 2 + 0.06, W / 2 - 0.06):
        for y in (-Dp / 2 + 0.06, Dp / 2 - 0.06):
            m.cyl("t_timber", (x, y, -2.0), 0.09, 2.0 + under(y) - 0.04, sides=8)
    def boards(a, b, z0, z1, side):                                               # upright boards from a to b on one wall
        n = max(1, round(abs(b - a) / 0.2))
        for k in range(n):
            c = a + (b - a) * (k + 0.5) / n
            o = rnd.uniform(-0.006, 0.006)
            x, y = (c, side + o) if abs(side) == Dp / 2 else (side + o, c)
            top = z1 if z1 is not None else under(y) - 0.02
            size = (abs(b - a) / n - 0.01, 0.035) if abs(side) == Dp / 2 else (0.035, abs(b - a) / n - 0.01)
            m.box(wood(), (x, y, (z0 + top) / 2), (size[0], size[1], top - z0))
    boards(-W / 2, W / 2, -0.12, 1.0, -Dp / 2)                                    # front, below the slot
    boards(-W / 2, W / 2, H - 0.9, None, -Dp / 2)                                 # and above it
    for x in (-W / 2, W / 2):
        boards(-Dp / 2, Dp / 2, -0.12, None, x)
    boards(-W / 2, -0.55, -0.12, None, Dp / 2)                                    # the back, either side of the doorway
    boards(0.55, W / 2, -0.12, None, Dp / 2)
    boards(-0.55, 0.55, H - 0.35, None, Dp / 2)
    m.box("t_timber", (0, -Dp / 2 - 0.08, 1.02), (W + 0.1, 0.26, 0.05))           # the sill to rest the field glasses on
    m.box("t_timber", (0, -Dp / 2 - 0.03, H - 0.92), (W + 0.06, 0.07, 0.09))
    for x in (-1.1, 1.1):
        m.box("t_timber", (x, -Dp / 2 + 0.05, 1.2), (0.08, 0.07, 0.4))            # posts in the slot
    for x in (-0.6, 0.6):
        m.box("t_timber", (x, Dp / 2 + 0.02, 0.98), (0.1, 0.07, 2.0))             # the door frame
    m.box("t_timber", (0, Dp / 2 + 0.02, 1.99), (1.3, 0.07, 0.1))
    for x in (-W / 2, W / 2):                                                     # corner boards
        for y in (-Dp / 2, Dp / 2):
            m.box("t_timber", (x, y, (under(y) - 0.16) / 2), (0.11, 0.11, under(y) + 0.06))
    m.box("t_wood_old", (0, -0.6, 0.45), (W - 0.4, 0.4, 0.06))                    # bench
    seats_along(-W / 2 + 0.5, -0.6, W / 2 - 0.5, -0.6, 0.48, 0.0, -1.0, 0.4, 0.48, back=False)   # B1444: looking out
    for x in (-1.6, 0, 1.6):
        m.box("t_timber", (x, -0.6, 0.22), (0.08, 0.3, 0.44))
    y0, y1 = 0.1 - (Dp + 0.9) / 2, 0.1 + (Dp + 0.9) / 2
    for k in range(6):                                                            # rafters, showing at both eaves
        x = -W / 2 - 0.1 + (W + 0.2) * k / 5
        m.beam("t_timber", (x, y0 + 0.06, under(y0) - 0.045), (x, y1 - 0.06, under(y1) - 0.045), 0.07, 0.09)
    for k in range(10):                                                           # shingle courses, the low edge laid first
        f = (k + 0.5) / 10
        y = y1 + (y0 - y1) * f
        m.box("t_roof_slate", (0, y, under(y) + 0.035), (W + 0.6, (y1 - y0) / 10 + 0.07, 0.03), rot=(-tilt + 0.05, 0, 0))
    return m.finish()


def c_missionfacade():
    """The front of an old adobe mission church: a thick lime-washed wall with a curved top, an arched doorway with
    old plank doors, a niche and a round window above, and a bell gable on top with two arches and one bell.
    Weathered: plaster fallen off in patches, showing the brown adobe."""
    import random as _r
    rng = _r.Random(1014)
    m = Mesh("MissionFacade")
    W, T, H = 11.0, 1.2, 7.0
    dw, dh = 2.4, 3.4                                                             # doorway
    for x0, x1 in ((-W / 2, -dw / 2), (dw / 2, W / 2)):
        m.box("t_plaster_ochre", ((x0 + x1) / 2, 0, H / 2), (x1 - x0, T, H))
    m.box("t_plaster_ochre", (0, 0, (dh + 1.2 + H) / 2), (dw, T, H - dh - 1.2))
    n_ = 16                                                                       # the round arch over the door: wall strips
    for k in range(n_):                                                           # down to a half circle
        x0, x1 = -dw / 2 + dw * k / n_, -dw / 2 + dw * (k + 1) / n_
        xm = (x0 + x1) / 2
        z0 = dh + math.sqrt(max(0.0, (dw / 2) ** 2 - xm * xm)) * 0.95
        m.box("t_plaster_ochre", (xm, 0, (z0 + dh + 1.2) / 2), (x1 - x0, T, dh + 1.2 - z0))
    for k in range(17):                                                           # a worn stone edge round the arch
        a0 = math.pi * k / 17
        m.box("t_stone", ((dw / 2 + 0.12) * math.cos(a0 + math.pi / 34), -T / 2 - 0.04, dh + (dw / 2 + 0.12) * math.sin(a0 + math.pi / 34) * 0.95),
              (0.3, 0.1, 0.24), rot=(0, -(a0 + math.pi / 34) + math.pi / 2, 0))
    for s_ in (-1, 1):
        m.box("t_stone", (s_ * (dw / 2 + 0.12), -T / 2 - 0.04, dh / 2), (0.24, 0.1, dh))
    m.box("c_dark", (0, 0.3, dh / 2 + 0.3), (dw - 0.04, 0.1, dh + 0.6))           # dark nave behind
    for s_ in (-1, 1):
        m.box("t_wood_old", (s_ * 0.6, -0.35, dh / 2), (1.05, 0.1, dh - 0.05), rot=(0, 0, s_ * 0.35))   # doors standing ajar
    for s_ in (-1, 1):                                                            # pilasters and a stepped cornice
        m.box("t_plaster_ochre", (s_ * 2.4, -0.7, 2.8), (0.6, 0.3, 5.6))
        m.box("t_plaster_ochre", (s_ * 2.4, -0.75, 5.75), (0.85, 0.4, 0.3))
    m.box("c_dark", (0, -0.62, 5.6), (0.8, 0.06, 1.1))                            # the statue niche
    m.cyl("c_dark", (0, -0.62, 4.75), 0.35, 0.06, sides=14, rot=Matrix.Rotation(math.radians(90), 4, 'X'))   # round window
    def slab(mat, x0, x1, zb, zt, th, n):                                         # one smooth solid along x between
        bm = m.bm                                                                 # a bottom and a top line
        ring = []
        for k in range(n + 1):
            x = x0 + (x1 - x0) * k / n
            ring.append([bm.verts.new(v) for v in ((x, -th / 2, zb(x)), (x, -th / 2, zt(x)), (x, th / 2, zt(x)), (x, th / 2, zb(x)))])
        fs = []
        for a_, b_ in zip(ring, ring[1:]):
            for j in range(4):
                fs.append(bm.faces.new((a_[j], b_[j], b_[(j + 1) % 4], a_[(j + 1) % 4])))
        fs.append(bm.faces.new(list(reversed(ring[0]))))
        fs.append(bm.faces.new(ring[-1]))
        m._tag(fs, mat)
    def crest(x):                                                                 # the curved parapet: a rising swell
        u = min(1.0, abs(x) / (W / 2))                                            # with a scroll at each shoulder
        return H + 1.25 * (1 - u * u) ** 0.65 + 0.28 * math.exp(-((abs(x) - 3.7) / 0.45) ** 2)
    slab("t_plaster_ochre", -W / 2, W / 2, lambda x: H, crest, T, 56)
    slab("t_plaster_ochre", -W / 2 - 0.05, W / 2 + 0.05, lambda x: crest(x) - 0.02, lambda x: crest(x) + 0.12, T + 0.14, 56)   # coping
    bz = H + 1.15                                                                 # the bell gable: two round-arched
    gw, oc, ow = 2.5, 1.15, 0.6                                                   # openings, a curved top and a cross
    gtop = lambda x: bz + 2.75 + 0.45 * (1 - (x / gw) ** 2)
    nst = 40
    for k in range(nst):
        x0, x1 = -gw + 2 * gw * k / nst, -gw + 2 * gw * (k + 1) / nst
        xm = (x0 + x1) / 2
        c_ = oc if xm > 0 else -oc
        if abs(xm - c_) < ow:
            slab("t_plaster_ochre", x0, x1, lambda x: bz - 0.2, lambda x: bz + 0.35, 0.7, 1)
            ar = lambda x, c_=c_: bz + 1.6 + math.sqrt(max(0.0, ow * ow - (x - c_) ** 2))
            slab("t_plaster_ochre", x0, x1, ar, gtop, 0.7, 2)
        else:
            slab("t_plaster_ochre", x0, x1, lambda x: bz - 0.2, gtop, 0.7, 1)
    slab("t_plaster", -gw - 0.05, gw + 0.05, lambda x: gtop(x) - 0.02, lambda x: gtop(x) + 0.1, 0.84, 30)   # its coping
    m.box("t_stone", (0, 0, bz + 0.38), (2 * gw + 0.2, 0.84, 0.08))               # the sill under the bells
    m.box("t_iron", (0, 0, bz + 3.55), (0.12, 0.12, 0.9))                         # a wrought-iron cross
    m.box("t_iron", (0, 0, bz + 3.75), (0.5, 0.12, 0.1))
    for c_ in (-oc, oc):                                                          # a bronze bell in each arch,
        m.cyl("t_iron", (c_, 0, bz + 1.05), 0.34, 0.62, sides=18, r1=0.2)          # hung from a timber beam
        m.cyl("t_iron", (c_, 0, bz + 1.0), 0.38, 0.06, sides=18)                  # with a lip at its mouth
        m.cyl("t_iron", (c_, 0, bz + 1.67), 0.2, 0.08, sides=14)
        m.box("t_timber", (c_, 0, bz + 1.85), (1.3, 0.16, 0.16))
    for k in range(11):                                                           # lime wash still left on the adobe:
        x, z = rng.uniform(-W / 2 + 0.8, W / 2 - 0.8), rng.uniform(0.3, H - 0.8)       # ragged patches of small pieces
        if abs(x) < dw / 2 + 0.6 and z < dh + 1.8:
            continue
        for j in range(5):
            m.box("t_plaster", (x + rng.uniform(-0.45, 0.45), -T / 2 - 0.006 - 0.004 * j, z + rng.uniform(-0.25, 0.25)),
                  (rng.uniform(0.25, 0.7), 0.012, rng.uniform(0.15, 0.4)))
    m.box("t_plaster", (0, -T / 2 - 0.006, 0.25), (W - 0.2, 0.012, 0.5))  # the splash line at the foot
    bm = m.bm                                                                     # tapered adobe buttresses at
    for s_ in (-1, 1):                                                            # the front corners, their tops
        x0 = s_ * (W / 2 - 0.05)                                                  # rounded by the rain
        x1 = s_ * (W / 2 + 1.0)
        def bv(x, y, z):
            return bm.verts.new((x, y, z))
        ring = []
        for zz, out_, dep in ((0.0, 1.0, 1.6), (2.5, 0.85, 1.35), (4.6, 0.6, 1.0), (5.6, 0.35, 0.6), (6.0, 0.06, 0.2)):
            xo = s_ * (W / 2 - 0.05 + out_)
            ring.append([bv(x0, -T / 2 - dep, zz), bv(xo, -T / 2 - dep, zz), bv(xo, T / 2, zz), bv(x0, T / 2, zz)])
        fs = []
        for r0, r1 in zip(ring, ring[1:]):
            for j in range(4):
                q = (r0[j], r0[(j + 1) % 4], r1[(j + 1) % 4], r1[j])
                fs.append(bm.faces.new(q if s_ > 0 else tuple(reversed(q))))
        fs.append(bm.faces.new(ring[-1] if s_ > 0 else list(reversed(ring[-1]))))
        fs.append(bm.faces.new(list(reversed(ring[0])) if s_ > 0 else ring[0]))
        m._tag(fs, "t_plaster_ochre")
    for x in (-3.6, 3.6):                                                         # wooden rain spouts (canales)
        m.box("t_timber", (x, -T / 2 - 0.45, H - 0.15), (0.26, 0.9, 0.2), rot=(math.radians(-8), 0, 0))
    m.box("t_timber", (0, -0.65, 6.2), (1.2, 0.2, 0.16))                          # a lintel over the niche
    for k in range(9):                                                            # roof beam ends (vigas) in a row across the
        x = -4.4 + 1.1 * k                                                        # front
        if abs(x) < 0.8:
            continue
        m.cyl("t_timber", (x, -T / 2 - 0.42, 5.35), 0.11, 0.5, sides=8, rot=Matrix.Rotation(math.radians(-90), 4, 'X'))
    for k in range(15):                                                           # the plaster is gone along the foot of the
        x0 = -W / 2 + 0.25 + (W - 0.5) * k / 15                                   # wall: a ragged band of bare adobe brick
        if abs(x0 + 0.33) < dw / 2 + 0.3:
            continue
        hh_ = rng.uniform(0.35, 1.05)
        m.box("t_adobe", (x0 + 0.35, -T / 2 - 0.012, hh_ / 2), (0.72, 0.03, hh_))
    for k in range(8):                                                            # fallen chunks at its foot
        m.box("t_plaster", (rng.uniform(-W / 2, W / 2), rng.uniform(-2.2, -0.9), 0.15),
              (rng.uniform(0.3, 0.7), rng.uniform(0.3, 0.6), rng.uniform(0.2, 0.4)), rot=(0, 0, rng.uniform(0, 3)))
    for w_, d_, h_ in ((6.4, 2.8, 0.36), (4.8, 1.6, 0.54)):                        # two broad worn stone steps at the door,
        m.box("t_stone", (0, -T / 2 - d_ / 2, h_ / 2), (w_, d_, h_))              # standing clear of the grass
    for xc_, zc_ in ((-3.9, 1.3), (3.2, 2.6), (-2.6, 4.9), (4.3, 5.2)):           # bare adobe brick where the lime wash fell
        for r_ in range(5):
            for c_ in range(5 - abs(r_ - 2)):
                m.box("t_adobe", (xc_ + (c_ - (4 - abs(r_ - 2)) / 2) * 0.44 + 0.11 * (r_ % 2), -T / 2 - 0.006, zc_ + r_ * 0.2),
                      (0.4, 0.03, 0.16))
    for s_ in (-1, 1):                                                            # the nave's side walls run back from it,
        for k in range(5):                                                        # melting lower as they go
            h_ = 5.6 - 0.95 * k + 0.3 * math.sin(k * 2.1 + s_)
            m.box("t_plaster_ochre", (s_ * (W / 2 - 0.5), T / 2 + 0.8 + 1.6 * k, h_ / 2), (0.95, 1.62, h_))
    m.box("t_timber", (-7.6, -5.0, 2.1), (0.2, 0.2, 4.2))                         # the mission cross on its stone base
    m.box("t_timber", (-7.6, -5.0, 3.2), (1.7, 0.18, 0.18))
    for k in range(3):
        m.box("t_stone", (-7.6, -5.0, 0.12 + 0.22 * k), (1.8 - 0.45 * k, 1.8 - 0.45 * k, 0.24))
    return m.finish()


def c_bluffledge():
    """A piece of the Red Bluffs' face (B1016): one solid of red sandstone, 26 m long and up to 10 m high, so neighbors overlap into unbroken bands, in
    flat-bedded layers about 1.6 m thick, each set back a little from the one below with a shadowed bedding line
    under it, split by a few vertical joints, its ends and top weathered round. No loose blocks: on the steep bank they would float. Set into the escarpment's slope
    along its line; both long faces are worked, so it reads the same from either side."""
    import random as _r
    from mathutils import noise
    rng = _r.Random(1016)
    m = Mesh("BluffLedge")
    L, nx, nz, LAY = 13.0, 65, 31, 1.6   # (lighter since the band of ledges became unbroken: about 7,700 triangles)
    def ztop(x):
        return 9.0 + 0.9 * noise.noise(Vector((x * 0.21, 3.1, 0.7))) - 1.2 * (x / L) ** 2
    bed = [0.0]                                                                   # uneven layer tops
    while bed[-1] < 12:
        bed.append(bed[-1] + rng.uniform(0.7, 2.3))
    back = [rng.uniform(0.0, 0.5) for _ in bed]                                   # how far each layer sits back
    cut = [rng.uniform(0.08, 0.42) for _ in bed]                                  # how deep its bedding line is
    joints = [[rng.uniform(-12.5, 12.5) for _ in range(rng.randint(2, 6))] for _ in bed]   # each bed cracks in its own places: joints through all of them read as masonry
    hard = [rng.random() for _ in bed]                                            # a hard bed stands out square, a soft one weathers to a slope
    def depth(x, z, side):
        zz = z + 0.3 * noise.noise(Vector((x * 0.13, side * 1.3, 4.4)))             # bedding lines wander a little
        i = max(0, min(len(bed) - 2, sum(1 for b_ in bed if b_ <= zz) - 1))
        f = (zz - bed[i]) / (bed[i + 1] - bed[i])
        d = 3.3 - sum(back[:i + 1])                                               # each layer set back a little
        d -= cut[i] * math.exp(-(f * (bed[i + 1] - bed[i]) / 0.24) ** 2) + 0.12 * math.exp(-((1 - f) * (bed[i + 1] - bed[i]) / 0.1) ** 2)
        d += (0.55 * hard[i] - 0.2) * (1 - 0.6 * f) + 0.5 * hard[i] * noise.noise(Vector((x * 0.35, i * 2.7, side * 3.0)))    # blocks fallen from a bed leave bays in it
        d += 0.9 * noise.noise(Vector((x * 0.16, 0.8, side * 2.2 + z * 0.05)))      # buttresses and hollows through the whole face
        for jx in joints[i]:                                                      # cracks across this bed
            d -= 0.4 * math.exp(-((x - jx - 0.15 * math.sin(z * 2.0)) / 0.28) ** 2)
        d += 0.16 * noise.noise(Vector((x * 0.9, z * 0.6, side * 5.0))) + 0.05 * noise.noise(Vector((x * 3.1, z * 3.3, side * 2.0)))
        u = min(1.0, abs(x) / L)
        v = min(1.0, z / ztop(x))
        return max(0.04, d * (1 - u ** 3) ** 0.5 * (1 - v ** 8) ** 0.5)
    bm = m.bm
    xs = [-L + 2 * L * k / (nx - 1) for k in range(nx)]
    rings = []
    for j in range(nz):
        ring = []
        for x in xs:
            z = ztop(x) * j / (nz - 1)
            ring.append(bm.verts.new((x, -depth(x, z, -1), z)))
        for x in reversed(xs):
            z = ztop(x) * j / (nz - 1)
            ring.append(bm.verts.new((x, depth(x, z, 1) * 0.85, z)))
        rings.append(ring)
    fs = []
    n = len(rings[0])
    for a_, b_ in zip(rings, rings[1:]):
        for i in range(n):
            fs.append(bm.faces.new((a_[i], a_[(i + 1) % n], b_[(i + 1) % n], b_[i])))
    fs.append(bm.faces.new(list(reversed(rings[-1]))))
    m._tag(fs, "t_redrock_bed")
    ob = m.finish()
    _box_uv(ob, 5.0)                                                              # laid face by face the picture read as courses of brick (build 3756)
    return ob


def c_windpump():
    """An American farm windpump for the western range: a four-legged galvanized steel lattice tower 10 m high with
    cross braces and a ladder, a small platform, an 18-blade steel wheel 3 m across facing -y, a tail vane behind,
    and the pump rod down to a pipe and spout at the foot (a trough is placed beside it). Thin parts are flat
    strips, so it stays light for the phone."""
    m = Mesh("WindPump")
    H, b0, b1 = 10.0, 1.6, 0.35                                                   # tower height, half-base, half-top
    def leg(sx, sy, z):
        k = z / H
        return (sx * (b0 + (b1 - b0) * k), sy * (b0 + (b1 - b0) * k), z)
    corners = ((-1, -1), (1, -1), (1, 1), (-1, 1))
    for sx, sy in corners:
        m.beam("t_galv", leg(sx, sy, 0.0), leg(sx, sy, H), 0.09)
        m.box("t_stone", (sx * b0, sy * b0, -0.1), (0.45, 0.45, 0.4))            # concrete footings
        m.beam("t_rust", leg(sx, sy, 0.0), leg(sx, sy, 0.45), 0.1)                # rusted leg feet
    lv = [0.0, 2.6, 4.9, 6.9, 8.6, H]
    for i, z in enumerate(lv[1:], 1):                                             # girts and X braces on each face
        for j in range(4):
            (ax, ay), (bx, by) = corners[j], corners[(j + 1) % 4]
            m.beam("t_galv", leg(ax, ay, z), leg(bx, by, z), 0.05)
            z0 = lv[i - 1]
            m.beam("t_galv", leg(ax, ay, z0), leg(bx, by, z), 0.03)
            m.beam("t_galv", leg(bx, by, z0), leg(ax, ay, z), 0.03)
    for z in [0.5 + 0.4 * i for i in range(24)]:                                  # a ladder up one leg face
        if z > H - 0.2:
            break
        k = z / H
        y_ = -(b0 + (b1 - b0) * k) - 0.06
        m.beam("t_galv", (-0.22, y_, z), (0.22, y_, z), 0.025)
    m.box("t_wood_old", (0, 0, H + 0.05), (1.5, 1.5, 0.08))                        # the platform
    m.cyl("t_galv", (0, 0, H + 0.1), 0.12, 0.9, sides=8)                          # the turntable post
    hz = H + 1.2                                                                  # the wheel, facing -y
    rx = Matrix.Rotation(math.radians(90), 4, 'X')
    m.cyl("t_galv", (0, -0.25, hz), 0.22, 0.9, sides=10, rot=rx)                 # hub and gearbox
    m.box("t_galv", (0, 0.35, hz - 0.1), (0.4, 0.8, 0.5))
    for r_ in (0.55, 1.5):                                                        # two rims
        n_ = 28
        for k in range(n_):
            a0, a1 = 2 * math.pi * k / n_, 2 * math.pi * (k + 1) / n_
            m.beam("t_galv", (r_ * math.cos(a0), -0.62, hz + r_ * math.sin(a0)), (r_ * math.cos(a1), -0.62, hz + r_ * math.sin(a1)), 0.035)
    for k in range(18):                                                           # the curved steel blades
        a = 2 * math.pi * k / 18
        c = Vector((1.02 * math.cos(a), -0.62, hz + 1.02 * math.sin(a)))
        m.box("t_corr", tuple(c), (1.0, 0.02, 0.34), rot=(math.radians(25), -a, 0))
    for k in range(6):
        a = 2 * math.pi * k / 6
        m.beam("t_galv", (0, -0.62, hz), (1.5 * math.cos(a), -0.62, hz + 1.5 * math.sin(a)), 0.03)
    m.beam("t_galv", (0, 0.4, hz), (0, 2.7, hz + 0.1), 0.06)                      # the tail boom and vane
    m.box("t_corr", (0, 3.0, hz + 0.15), (0.02, 1.3, 0.75))
    m.beam("t_galv", (0, 0, hz - 0.3), (0, 0, 0.6), 0.03)                         # pump rod to the pump at the foot
    m.cyl("t_rust", (0, 0, 0.0), 0.1, 0.9, sides=8)                               # the pump body, rusted by years of spray
    m.beam("t_rust", (0, 0, 0.75), (0, -1.3, 0.75), 0.07)                          # spout over the stock tank
    m.cyl("t_corr", (0, -2.3, 0.0), 1.25, 0.7, sides=24, cap=False)              # a round galvanized stock tank,
    m.cyl("t_galv", (0, -2.3, 0.66), 1.27, 0.06, sides=24, cap=False)            # its rolled rim
    m.cyl("t_stockwater", (0, -2.3, 0.52), 1.22, 0.02, sides=24)                       # and the water in it
    m.cyl("t_galv", (0, -2.3, 0.0), 1.24, 0.04, sides=24)                         # its floor
    m.cyl("t_rust", (0, -2.3, 0.0), 1.262, 0.12, sides=24, cap=False)             # a rust line where it sits wet
    m.cyl("t_rust", (0, -2.3, 0.5), 1.262, 0.04, sides=24, cap=False)             # and a water-line stain
    m.cyl("t_stone", (0, -2.3, -0.12), 1.55, 0.14, sides=24)                      # a worn concrete apron under the tank
    m.beam("t_galv", (0.9, -3.15, 0.55), (1.25, -3.6, 0.55), 0.05)               # an overflow pipe out of the far side
    m.beam("t_galv", (1.25, -3.6, 0.55), (1.3, -3.65, 0.1), 0.05)
    m.cyl("t_galv", (0.55, -1.7, 0.48), 0.11, 0.06, sides=10)                     # the float valve in the water
    m.beam("t_galv", (0.55, -1.7, 0.5), (0.95, -1.35, 0.68), 0.02)
    m.cyl("t_galv", (0, 0, -0.1), 0.16, 0.35, sides=10)                           # the well casing
    m.beam("t_galv", (0, 0.05, 0.85), (0.15, 0.95, 1.05), 0.035)                  # a pump handle for windless days
    for sx, sy in corners:                                                        # a rail round the platform
        m.beam("t_galv", (sx * 0.72, sy * 0.72, H + 0.1), (sx * 0.72, sy * 0.72, H + 0.85), 0.03)
    for j in range(4):
        (ax, ay), (bx, by) = corners[j], corners[(j + 1) % 4]
        m.beam("t_galv", (ax * 0.72, ay * 0.72, H + 0.85), (bx * 0.72, by * 0.72, H + 0.85), 0.03)
    m.beam("t_galv", (0.3, 0.6, hz - 0.2), (0.3, 0.4, 0.9), 0.012)               # the furl wire down to the brake lever
    m.beam("t_galv", (0.3, 0.4, 0.9), (0.5, 0.25, 1.1), 0.03)
    return m.finish()


def c_chuckwagon():
    """A cow-camp chuck wagon along x: a plank bed on four spoked wheels (big at the back), a canvas cover on bent
    bows, the chuck box at the back (+x) with its lid let down on a leg as a work table, a water barrel slung on
    the side and the tongue resting on the ground at the front."""
    m = Mesh("ChuckWagon")
    rx = Matrix.Rotation(math.radians(90), 4, 'X')
    m.box("t_wood", (0, 0, 1.0), (3.6, 1.35, 0.1))                                # the bed
    for y in (-0.68, 0.68):
        m.box("t_wood", (0, y, 1.3), (3.6, 0.07, 0.55))                           # its sides
    for x in (-1.78, 1.78):
        m.box("t_wood", (x, 0, 1.3), (0.07, 1.35, 0.55))
    for x in (-1.2, 1.25):
        m.box("t_iron", (x, 0, 0.75), (0.12, 1.75, 0.12))                         # the axles
    def wheel(x, y, r):
        for k in range(20):                                                       # the rim, upright
            a0, a1 = 2 * math.pi * k / 20, 2 * math.pi * (k + 1) / 20
            m.beam("t_wood_old", (x + (r - 0.04) * math.cos(a0), y, r + (r - 0.04) * math.sin(a0)),
                   (x + (r - 0.04) * math.cos(a1), y, r + (r - 0.04) * math.sin(a1)), 0.08)
        m.cyl("t_iron", (x, y - 0.12 * (1 if y > 0 else -1), r), 0.11, 0.24, sides=10, rot=rx)
        for k in range(12):
            a_ = 2 * math.pi * k / 12
            m.beam("t_wood_old", (x, y, r), (x + (r - 0.06) * math.cos(a_), y, r + (r - 0.06) * math.sin(a_)), 0.04)
    for y in (-0.88, 0.88):
        wheel(-1.2, y, 0.48)
        wheel(1.25, y, 0.62)
    n_, L_ = 12, 2.9                                                              # the canvas over bent bows
    bm = m.bm
    rows = []
    for i in range(n_ + 1):
        t = math.pi * i / n_
        y, z = 0.72 * math.cos(t), 1.55 + 0.95 * math.sin(t)
        rows.append((y, z))
    xs = [-1.75 + L_ * k / 8 for k in range(9)]
    fs, sk = [], []
    for sh in (0.0, -0.03):                                                       # outside, and a skin inside
        vs = [[bm.verts.new((x + 0.02 * math.sin(i * 1.7 + x), y * (1 + sh), 1.55 + (z - 1.55) * (1 + sh))) for (y, z) in rows]
              for i, x in enumerate(xs)]                                          # (it's open at the ends)
        sk.append(vs)
        for a_, b_ in zip(vs, vs[1:]):
            for j in range(n_):
                q = (a_[j], b_[j], b_[j + 1], a_[j + 1])
                fs.append(bm.faces.new(q if sh == 0.0 else tuple(reversed(q))))
    o_, i_ = sk                                                                   # close the cloth into one thin solid,
    for a_ in range(len(xs) - 1):                                                 # so its faces all turn outward
        for j in (0, n_):
            fs.append(bm.faces.new((o_[a_][j], i_[a_][j], i_[a_ + 1][j], o_[a_ + 1][j])))
    for a_ in (0, len(xs) - 1):
        for j in range(n_):
            fs.append(bm.faces.new((o_[a_][j], o_[a_][j + 1], i_[a_][j + 1], i_[a_][j])))
    m._tag(fs, "t_canvas")
    for x in (-1.75, -0.3, 1.15):
        hoop = [((x, 0.74 * math.cos(math.pi * k / 8), 1.55 + 0.97 * math.sin(math.pi * k / 8)), 0.03) for k in range(9)]
        m.lathe("t_wood_old", hoop, sides=5, jitter=0.0, tip=False)
    m.box("t_wood_old", (2.05, 0, 1.55), (0.55, 1.3, 1.1))                         # the chuck box at the back
    m.box("t_wood_old", (2.85, 0, 1.12), (1.05, 1.25, 0.05))                       # its lid let down as a table
    m.box("t_wood_old", (3.3, 0, 0.55), (0.06, 0.06, 1.1))                         # on a leg
    m.cyl("t_iron", (2.7, -0.3, 1.15), 0.16, 0.22, sides=10)                       # a coffee pot and a pan on it
    m.cyl("t_iron", (3.0, 0.25, 1.15), 0.22, 0.06, sides=12)
    m.cyl("t_wood", (0.3, -0.85, 1.05), 0.28, 0.75, sides=12, rot=rx)             # the water barrel on its side
    for yb in (-0.98, -0.72):
        m.cyl("t_iron", (0.3, yb, 1.05), 0.3, 0.04, sides=12, rot=rx)
    m.beam("t_wood_old", (-1.8, 0, 0.75), (-4.6, 0, 0.08), 0.09)                  # the tongue, down on the ground
    m.beam("t_wood_old", (-4.3, -0.5, 0.12), (-4.3, 0.5, 0.12), 0.07)             # a singletree
    return m.finish()


def _reed_blade(m, mat, x, y, ln, w, face, lean, droop, twist=0.0, segs=4, z=0.0):
    """One long leaf from the ground: a thin three-sided blade that narrows to a point, leans the way it faces and bows over
    toward its tip (B1984: straight boxes read as planks stuck in the mud)."""
    f = Vector((math.cos(face), math.sin(face), 0))
    rows = []
    p = Vector((x, y, z - 0.06))
    ang = lean
    for k in range(segs + 1):
        t = k / segs
        wd = w * (0.75 + 0.5 * t if t < 0.35 else 0.925 * (1 - ((t - 0.35) / 0.65) ** 1.7)) + 0.0015
        sd = face + math.pi / 2 + twist * t
        s_ = Vector((math.cos(sd), math.sin(sd), 0))
        d = f * math.sin(ang) + Vector((0, 0, math.cos(ang)))
        n = s_.cross(d).normalized()
        rows.append([m.bm.verts.new(q) for q in (p - s_ * wd / 2, p + s_ * wd / 2, p + n * wd * 0.22)])
        p = p + d * (ln / segs)
        ang += droop * (0.25 + 1.5 * t) / segs
    faces = set()
    for k in range(segs):
        for q in range(3):
            faces.add(m.bm.faces.new((rows[k][q], rows[k][(q + 1) % 3], rows[k + 1][(q + 1) % 3], rows[k + 1][q])))
    m._tag(faces, mat)


def _cattail(m, x, y, h_, lx, ly, stalk="g_leaf"):
    """A cattail's round stalk, its brown velvet head and the thin dry spike above it, all along the stalk's own lean (B1984:
    the heads were six-sided flat-shaded pencils standing straight up on leaning stalks). Its picture (make_seedhead_tex.py)
    runs once around and once from the head's foot to its top."""
    foot, top = Vector((x, y, -0.05)), Vector((x + lx, y + ly, h_))
    up = (top - foot).normalized()
    e0 = up.orthogonal().normalized(); e1 = up.cross(e0)
    size = 0.86 + 0.32 * abs(math.sin(x * 53.1 + y * 91.7 + h_ * 17.3))                          # no two heads alike
    def turned(mat, prof, n):
        rings = [[m.bm.verts.new(top + up * z + (e0 * math.cos(math.tau * k / n) + e1 * math.sin(math.tau * k / n)) * r) for k in range(n)] for z, r in prof]
        z0, z1, fs = prof[0][0], prof[-1][0], set()
        for (a, (za, _)), (b, (zb, _)) in zip(zip(rings, prof), zip(rings[1:], prof[1:])):
            va, vb = 0.01 + 0.98 * (za - z0) / (z1 - z0), 0.01 + 0.98 * (zb - z0) / (z1 - z0)
            for k in range(n):
                q = (k + 1) % n
                f = m.bm.faces.new((a[k], a[q], b[q], b[k]))
                f.smooth = True
                m.own_uv[f] = {a[k]: (k / n, va), a[q]: ((k + 1) / n, va), b[q]: ((k + 1) / n, vb), b[k]: (k / n, vb)}
                fs.add(f)
        m._tag(fs, mat)
    ln = h_ + 0.05
    turned(stalk, [(-ln, 0.0075), (-0.02, 0.0048)], 5)
    r_, l_ = 0.0165 * size, 0.19 * size
    turned("t_seedhead", [(-0.024, 0.004), (-0.018, r_ * 0.66), (-0.004, r_ * 0.95), (l_ * 0.45, r_), (l_ * 0.86, r_ * 0.94), (l_ * 0.97, r_ * 0.62), (l_ + 0.004, 0.003)], 10)
    turned("t_dunegrass", [(l_, 0.0036), (l_ + 0.05, 0.0042), (l_ + 0.14 * size, 0.0008)], 4)


def c_cattails():
    """A clump of cattails for a pond's edge: long green leaves that arch over, a few dry straw ones low down, and brown
    seed heads on round stalks."""
    import random as _r
    rng = _r.Random(1117)
    m = Mesh("Cattails")
    for k in range(46):
        a_, r_ = rng.uniform(0, 6.283), 0.42 * math.sqrt(rng.random())
        dry = k % 7 == 0
        out = a_ + rng.uniform(-0.9, 0.9)                                         # leaves lean out from the middle of the clump
        _reed_blade(m, "t_dunegrass" if dry else "t_reed", r_ * math.cos(a_), r_ * math.sin(a_),
                    rng.uniform(0.6, 1.0) if dry else rng.uniform(1.15, 1.95), rng.uniform(0.02, 0.032), out,
                    0.03 + 0.22 * r_ * rng.uniform(0.4, 1.6), rng.uniform(0.9, 1.7) if dry else rng.uniform(0.15, 0.85), rng.uniform(-0.8, 0.8))
    for k in range(7):
        a_, r_ = rng.uniform(0, 6.283), 0.38 * math.sqrt(rng.random())
        _cattail(m, r_ * math.cos(a_), r_ * math.sin(a_), rng.uniform(1.3, 1.95), rng.uniform(-0.1, 0.1), rng.uniform(-0.1, 0.1), stalk="t_reed")
    return m.finish()


def c_yucca():
    """A yucca of the dry range: a dense rosette of stiff sword leaves, each channeled and drawn to a spine, old straw
    leaves hanging in a skirt under it and last year's flower stalk with its split seed pods (B1984: the leaves were flat
    strips cut square, the pods little boxes)."""
    import random as _r
    rng = _r.Random(8516)
    m = Mesh("Yucca")
    _round(m, "t_bark", (0, 0, -0.03), [(0.10, 0.0), (0.085, 0.12), (0.075, 0.36)], 9, lid="t_bark")          # the short woody trunk
    def leaf(mat, a, lean, l, w, droop, z0):
        """One leaf from the crown: four lengths, a shallow channel down its middle, ending in a point."""
        out, side = Vector((math.cos(a), math.sin(a), 0)), Vector((-math.sin(a), math.cos(a), 0))
        p, t = out * 0.05 + Vector((0, 0, z0)), lean
        rows = []
        for k in range(3):
            u = k / 3
            ww = w * (0.75 + 1.0 * u) if u < 0.3 else w * 1.05 * (1 - (u - 0.3) / 0.7 * 0.78)
            d = out * math.sin(t) + Vector((0, 0, math.cos(t)))
            up = -out * math.cos(t) + Vector((0, 0, math.sin(t)))
            rows.append([m.bm.verts.new(p - side * ww), m.bm.verts.new(p - up * ww * 0.42), m.bm.verts.new(p + side * ww)])
            p = p + d * (l / 3)
            t += droop / 3
        tip, fs = m.bm.verts.new(p), []
        for a_, b_ in zip(rows, rows[1:]):
            fs += [m.bm.faces.new((a_[i], a_[i + 1], b_[i + 1], b_[i])) for i in (0, 1)]
        fs += [m.bm.faces.new((rows[-1][i], rows[-1][i + 1], tip)) for i in (0, 1)]
        for f in fs:
            f.smooth = True
        back = [m.bm.faces.new([m.bm.verts.new(v.co) for v in reversed(f.verts)]) for f in fs]                   # seen from below too
        for f in back:
            f.smooth = True
        for q in fs + back:
            m.bm.faces.ensure_lookup_table()
        m._tag(fs + back, mat)
    for k in range(52):                                                           # live leaves: a full ball of spines, upright in the middle
        q = (k + 0.5) / 52
        leaf("t_yucca" if k % 5 else "t_yucca_pale", 2.39996 * k, 0.10 + 1.40 * q ** 0.85 + rng.uniform(-0.07, 0.07), rng.uniform(0.58, 0.86) * (0.82 + 0.25 * math.sin(math.pi * q)),
             rng.uniform(0.014, 0.019), 0.20 * q + rng.uniform(-0.05, 0.10), 0.34 - 0.07 * q)
    for k in range(16):                                                           # dead leaves, a straw skirt around the trunk
        leaf("t_palmdry", rng.uniform(0, 6.283), rng.uniform(1.75, 2.35), rng.uniform(0.32, 0.5), 0.014, rng.uniform(0.25, 0.7), 0.24)
    stalk = [(0.0, 0.0, 0.3), (0.02, 0.0, 0.9), (0.05, 0.015, 1.5), (0.045, 0.03, 2.05)]
    _tube(m, "t_driftwood", stalk, [0.02, 0.017, 0.012, 0.006], sides=6)          # last year's dry flower stalk
    for k in range(13):                                                           # its pods on short stems, split open at the top
        t = 0.45 + 0.55 * k / 13
        a_, q = 2.39996 * k, t * 3
        i = min(2, int(q))
        b = Vector(stalk[i]).lerp(Vector(stalk[i + 1]), q - i)
        e = b + Vector((math.cos(a_), math.sin(a_), 0.5)) * 0.055 * (1.25 - 0.6 * t)
        m.beam("t_driftwood", b, e, 0.006)
        _tube(m, "t_wood_old" if k % 3 else "t_palmdry", [e, e + Vector((0.004, 0, 0.018)), e + Vector((0.006, 0.0, 0.045)), e + Vector((0.006, 0, 0.056))], [0.006, 0.016, 0.014, 0.006], sides=5)
    return m.finish(recalc=False)


def c_outhouse():
    """A cow camp's outhouse: a narrow weathered plank shed with a sloped tin roof, a plank door with a diamond vent
    cut in it and a wooden latch, on two skids."""
    m = Mesh("Outhouse")
    w, d, hf, hb = 1.3, 1.4, 2.35, 2.05
    for y in (-d / 2 + 0.1, d / 2 - 0.1):
        m.box("t_timber", (0, y, 0.08), (w + 0.3, 0.16, 0.16))                    # skids
    m.box("t_wood_old", (0, 0, 0.2), (w, d, 0.08))                                # floor
    n_ = 7
    for k in range(n_):                                                           # side planks, sloping front to back
        y = -d / 2 + d * (k + 0.5) / n_
        h_ = hf + (hb - hf) * (k + 0.5) / n_
        for x in (-w / 2, w / 2):
            m.box("t_wood_old", (x, y, 0.24 + h_ / 2), (0.04, d / n_ - 0.012, h_))
    for k in range(6):                                                            # back planks
        x = -w / 2 + w * (k + 0.5) / 6
        m.box("t_wood_old", (x, d / 2, 0.24 + hb / 2), (w / 6 - 0.012, 0.04, hb))
    for x in (-w / 2 + 0.09, w / 2 - 0.09):                                       # front corner boards
        m.box("t_wood_old", (x, -d / 2, 0.24 + hf / 2), (0.18, 0.04, hf))
    m.box("t_wood_old", (0, -d / 2 - 0.012, 0.24 + hf - 0.2), (w + 0.05, 0.04, 0.4))   # header over the door
    for k in range(4):                                                            # the plank door
        x = -0.4 + 0.2667 * k
        m.box("t_timber", (x, -d / 2 - 0.02, 0.26 + 0.95), (0.255, 0.04, 1.9))
    m.box("g_black", (0, -d / 2 - 0.035, 1.85), (0.17, 0.02, 0.17), rot=(0, math.radians(45), 0))   # a diamond vent cut in it
    for z in (0.6, 1.6):
        m.box("t_timber", (0, -d / 2 - 0.06, z), (0.98, 0.025, 0.1))              # door battens
    m.box("t_timber", (0.42, -d / 2 - 0.08, 1.15), (0.2, 0.03, 0.05))             # the latch
    m.box("t_roof_rust", (0, 0, 0.24 + (hf + hb) / 2 + 0.06), (w + 0.36, d + 0.5, 0.035), rot=(math.atan2(hb - hf, d), 0, 0))   # tin roof
    return m.finish()


def c_clothesline():
    """A camp clothesline: two cedar posts with cross arms, a sagging rope, and shirts, a union suit, a towel and socks
    pegged out to dry, hanging in folds and lifted a little by the wind (B1984: they were boards)."""
    from mathutils import noise
    m = Mesh("Clothesline")
    L_, H_ = 5.2, 1.95
    for k, x in enumerate((-L_ / 2, L_ / 2)):
        _log(m, (x, 0, -0.15), (x, 0, H_ + 0.1), 0.06, seed=k + 3, mat="t_bark", sides=10, taper=0.85, wander=0.02)
        m.box("t_wood_old", (x, 0, H_ - 0.05), (0.07, 0.7, 0.07))
        m.beam("t_wood_old", (x, 0, 0), (x * 0.8, 0, 1.0), 0.03)                  # a brace
    sag = lambda u: H_ - 0.22 * (1 - (2 * u - 1) ** 2)
    m.rope([(-L_ / 2 + L_ * k / 16, 0, sag(k / 16)) for k in range(17)], 0.007, sides=6)
    def cloth(mat, x0, x1, hh, seed, shape=None, cols=12, rows=8, peg=True):
        """A piece of washing between x0 and x1 along the line, hh long; shape(u, v) moves a point sideways as a share of its width."""
        wd = x1 - x0
        def at(u, v):
            q = u + (shape(u, v) if shape else 0)
            x = x0 + wd * q
            top = sag((x0 + wd * u + L_ / 2) / L_) - 0.035 * math.sin(math.pi * ((u * 2) % 1)) * (1 - v)         # it dips between its pegs
            fold = 0.030 * (0.25 + 0.75 * v) * math.sin(u * wd * 34 + seed + 1.5 * noise.noise(Vector((u * 3, v * 1.4, seed))))
            wind = 0.10 * v * v * (1 + 0.5 * math.sin(seed * 2 + u * 2)) * hh
            return (x, wind + fold + 0.03 * noise.noise(Vector((u * 2.5, v * 2.5, seed + 4))), top - hh * v * (1 - 0.02 * abs(fold) * 30))
        _cloth(m, [mat], at, cols, rows, thick=0.005)
        if peg:
            for u in (0.02, 0.5, 0.98):
                x = x0 + wd * u
                m.box("t_wood", (x, 0.0, sag((x + L_ / 2) / L_) - 0.012), (0.011, 0.02, 0.075))
    def shirt(mat, c, seed):
        """Hung by its hem's corners: the body, and two sleeves that hang from the shoulders."""
        cloth(mat, c - 0.27, c + 0.27, 0.70, seed, lambda u, v: (u - 0.5) * (-0.10 * math.sin(math.pi * v)))
        for sx in (-1, 1):
            x0 = c + sx * 0.33 - 0.065
            cloth(mat, x0, x0 + 0.13, 0.54, seed + 3 + sx, lambda u, v: sx * 0.35 * v, cols=5, rows=6, peg=False)
    X = lambda u: -L_ / 2 + L_ * u
    shirt("t_oldred_cloth", X(0.14), 1.0)
    cloth("t_canvas", X(0.31) - 0.34, X(0.31) + 0.34, 0.95, 2.3, lambda u, v: (u - 0.5) * (-0.22 * math.sin(math.pi * min(1.0, v * 1.2))))      # the union suit, and its legs
    for sx in (-1, 1):
        def leg(u, v, sx=sx):
            x = X(0.31) + sx * 0.175 + (u - 0.5) * 0.25 * (1 - 0.25 * v)
            top = sag((X(0.31) + L_ / 2) / L_)
            return (x, 0.085 + 0.10 * v + 0.018 * math.sin(u * 9 + sx), top - 0.93 - 0.56 * v)
        _cloth(m, ["t_canvas"], leg, 6, 5, thick=0.005)
    shirt("t_rug_blue", X(0.5), 3.9)
    cloth("t_canvas_old", X(0.67) - 0.25, X(0.67) + 0.25, 0.8, 5.2)
    for u in (0.80, 0.86):                                                        # a pair of gray socks by their toes
        cloth("t_weave_dark", X(u) - 0.055, X(u) + 0.055, 0.34, 6 + u * 9, lambda u_, v: 0.25 * max(0.0, 0.3 - v), cols=4, rows=5)
    return m.finish()


def c_campyardkit():
    """Working clutter for a cow camp's yard: a chopping block with an axe in it and split firewood, a washstand
    with a tin basin, a bucket and a towel, a rail with saddle blankets and a coiled lariat, and a wagon wheel leaning
    on a post with a lantern."""
    import random as _r
    rng = _r.Random(1218)
    m = Mesh("CampYardKit")
    rx_ = Matrix.Rotation(math.radians(90), 4, 'X')
    # chopping block, axe, split wood
    m.cyl("t_wood_old", (0, 0, 0), 0.3, 0.5, sides=12)
    m.beam("t_timber", (0.05, 0, 0.5), (0.4, 0.1, 1.05), 0.035)                   # axe helve
    m.box("t_iron", (0.07, 0.02, 0.56), (0.2, 0.035, 0.12), rot=(0, 0.6, 0.25))   # axe head sunk in the block
    for k in range(11):
        a_, r_ = rng.uniform(0, 6.283), rng.uniform(0.55, 1.5)
        m.box("t_timber", (r_ * math.cos(a_), r_ * math.sin(a_), 0.06), (0.42, 0.11, 0.1), rot=(0, 0, rng.uniform(0, 3.1)))
    # washstand
    wx, wy = 3.2, 0.4
    for sx in (-0.4, 0.4):
        for sy in (-0.25, 0.25):
            m.box("t_wood_old", (wx + sx, wy + sy, 0.4), (0.06, 0.06, 0.8))
    m.box("t_wood_old", (wx, wy, 0.82), (0.98, 0.64, 0.045))
    m.box("t_wood_old", (wx, wy, 0.3), (0.9, 0.56, 0.03))
    m.cyl("t_galv", (wx - 0.12, wy, 0.845), 0.2, 0.11, sides=14, r1=0.25)         # tin basin
    m.cyl("t_galv", (wx + 0.3, wy + 0.05, 0.315), 0.13, 0.26, sides=12, r1=0.15)  # bucket under it
    m.box("t_canvas", (wx + 0.5, wy, 0.6), (0.02, 0.34, 0.5))                     # towel over the end
    m.box("t_plaster", (wx + 0.28, wy - 0.15, 0.86), (0.1, 0.07, 0.04))           # soap
    # a rail on two crossed-leg trestles with saddle blankets aired over it
    ry0 = -2.6
    for x in (-1.2, 1.2):
        for sy in (-1, 1):
            m.beam("t_wood_old", (x, ry0 + sy * 0.45, 0), (x, ry0 - sy * 0.12, 1.12), 0.045)
    m.cyl("t_wood_old", (-1.45, ry0, 1.02), 0.06, 2.9, sides=8, rot=Matrix.Rotation(math.radians(90), 4, 'Y'))
    for x, col_ in ((-0.6, "t_red"), (0.6, "t_canvas")):
        for sy in (-1, 1):                                                        # blanket hanging down both sides
            m.box(col_, (x, ry0 + sy * 0.16, 0.82), (0.7, 0.03, 0.52), rot=(sy * 0.28, 0, 0))
        m.box(col_, (x, ry0, 1.09), (0.7, 0.3, 0.03))
    for k in range(3):                                                            # a coiled lariat hung over the rail's end
        for q in range(10):
            a0, a1 = 6.283 * q / 10, 6.283 * (q + 1) / 10
            rr_ = 0.2 - 0.012 * k
            m.beam("t_canvas", (1.32 + 0.02 * k, ry0 + rr_ * math.cos(a0), 0.8 + rr_ * math.sin(a0)),
                   (1.32 + 0.02 * k, ry0 + rr_ * math.cos(a1), 0.8 + rr_ * math.sin(a1)), 0.016)
    # a post with a lantern, and a wagon wheel leaning on it
    px, py = -2.8, 0.6
    m.cyl("t_wood_old", (px, py, 0), 0.07, 1.9, sides=8)
    m.box("t_iron", (px + 0.16, py, 1.78), (0.32, 0.02, 0.02))
    _lantern(m, (px + 0.3, py, 1.44), hung=True)
    lean = Matrix.Translation((px + 0.32, py - 0.1, 0.0)) @ Matrix.Rotation(math.radians(-14), 4, 'Y')
    R_ = 0.62
    for k in range(12):                                                           # rim in 12 felloes, 12 spokes, hub
        a0, a1 = 6.283 * k / 12, 6.283 * (k + 1) / 12
        p0 = lean @ Vector((0, R_ * math.cos(a0), R_ + R_ * math.sin(a0)))
        p1 = lean @ Vector((0, R_ * math.cos(a1), R_ + R_ * math.sin(a1)))
        m.beam("t_wood_old", tuple(p0), tuple(p1), 0.06)
        c_ = lean @ Vector((0, 0, R_))
        m.beam("t_wood_old", tuple(c_), tuple(p0), 0.03)
    hub = lean @ Vector((-0.08, 0, R_))
    hub2 = lean @ Vector((0.08, 0, R_))
    m.beam("t_iron", tuple(hub), tuple(hub2), 0.16)
    return m.finish()


def c_campkit():
    """A cow camp's gear round the fire (the fire itself is its own prop, at the middle): three bedrolls, a saddle
    for a pillow, a log to sit on, an iron tripod with a coffee pot over the fire, a dutch oven and tin plates."""
    m = Mesh("CampKit")
    ry_ = Matrix.Rotation(math.radians(90), 4, 'Y')
    from mathutils import noise
    for k, (a_, col_, lin_) in enumerate(((0.4, "t_weave_dark", "g_cream"), (2.3, "t_weave_red", "t_weave_dark"), (4.4, "t_weave_blue", "g_cream"))):   # bedrolls laid out round the fire
        o_, l_, w_ = Vector((2.6 * math.cos(a_), 2.6 * math.sin(a_), 0)), Vector((-math.sin(a_), math.cos(a_), 0)), Vector((math.cos(a_), math.sin(a_), 0))
        def sheet(u, v, k=k, o_=o_, l_=l_, w_=w_):                                # a canvas ground sheet, its edges curling
            x, y = (u - 0.5) * 2.05, (v - 0.5) * 0.92
            n_ = noise.noise(Vector((x * 2.3, y * 2.3, k * 4.1)))
            edge = max(0.0, abs(v - 0.5) * 2 - 0.8) / 0.2
            return o_ + l_ * (x + 0.02 * n_ * edge) + w_ * (y + 0.03 * n_) + Vector((0, 0, 0.016 + 0.012 * max(0, n_) + 0.03 * edge * abs(n_)))
        _cloth(m, ["t_canvas"], sheet, 18, 8, thick=0.005)
        _cushion(m, "t_canvas", tuple(o_ + Vector((0, 0, 0.065))), (1.86, 0.72, 0.11), rot=Matrix.Rotation(a_ + math.pi / 2, 4, 'Z'), nu=18, nv=6)     # a thin straw tick
        def wool(u, v, k=k, o_=o_, l_=l_, w_=w_):                                 # the wool blanket over it, one corner thrown back
            x, y = -0.96 + 1.42 * u, (v - 0.5) * 1.02
            n_ = noise.noise(Vector((x * 2.9, y * 3.3, 7 + k * 4.1)))
            r_ = abs(y) / 0.36
            z = 0.135 + 0.022 * n_ - 0.02 * min(1.0, r_) ** 4 if r_ < 1 else max(0.035, 0.115 - (abs(y) - 0.36) * 0.9 + 0.012 * n_)
            return o_ + l_ * (x + 0.03 * n_) + w_ * (y + 0.035 * n_) + Vector((0, 0, z))
        _cloth(m, [col_, lin_, col_, col_, col_, col_, lin_, col_], wool, 3, 14, thick=0.012)
        e_ = o_ + l_ * 0.84 + Vector((0, 0, 0.18))                                # the end left rolled, strapped, for a pillow
        roll = [(-0.36, 0.118), (-0.345, 0.135), (-0.2, 0.140), (-0.17, 0.132), (-0.14, 0.140), (0.0, 0.143), (0.14, 0.140), (0.17, 0.132), (0.2, 0.140), (0.345, 0.135), (0.36, 0.118)]
        _tube(m, col_, [e_ + w_ * t for t, r in roll], [r for t, r in roll], sides=16, flat=0.93)
        for t_ in (-0.17, 0.17):
            _tube(m, "g_leather", [e_ + w_ * t_ + l_ * 0.139 * math.sin(b) + Vector((0, 0, 0.131 * math.cos(b))) for b in [math.tau * q / 14 for q in range(14)]], 0.012, sides=6, flat=0.5, closed=True)
        for sd in (-1, 1):                                                        # the turns of wool seen at its ends
            for r0 in (0.095, 0.065, 0.035):
                _tube(m, lin_ if r0 == 0.065 else col_, [e_ + w_ * sd * 0.362 + l_ * r0 * math.sin(b) + Vector((0, 0, r0 * 0.93 * math.cos(b))) for b in [math.tau * q / 12 for q in range(12)]], 0.011, sides=5, closed=True)
    for s_ in range(3):                                                           # an iron tripod over the fire
        a_ = 2.094 * s_ + 0.5
        m.beam("t_iron", (0.75 * math.cos(a_), 0.75 * math.sin(a_), 0), (0, 0, 1.55), 0.03)
    m.beam("t_iron", (0, 0, 1.5), (0, 0, 0.85), 0.012)                            # the pot chain
    m.cyl("t_iron", (0, 0, 0.56), 0.135, 0.22, sides=20, r1=0.105)                # the coffee pot, its lid, handle and bail
    m.cyl("t_iron", (0, 0, 0.78), 0.108, 0.02, sides=20, r1=0.08); m.cyl("t_iron", (0, 0, 0.80), 0.018, 0.025, sides=10)
    _tube(m, "t_iron", [(0.10, 0, 0.66), (0.17, 0, 0.72), (0.20, 0, 0.79), (0.225, 0, 0.81)], (0.032, 0.022, 0.016, 0.015), sides=10)
    _tube(m, "t_iron", [(-0.11, 0, 0.74), (-0.18, 0, 0.75), (-0.20, 0, 0.68), (-0.17, 0, 0.62), (-0.125, 0, 0.61)], 0.009, sides=6, flat=0.7)
    _tube(m, "t_iron", [(0, 0.112 * math.cos(t), 0.75 + 0.13 * math.sin(t)) for t in [math.pi * q / 8 for q in range(9)]], 0.005, sides=5)
    for q in range(3):                                                            # a dutch oven by the coals: three feet, a flanged lid, a bail
        m.beam("t_iron", (1.05 + 0.14 * math.cos(2.1 * q), -0.6 + 0.14 * math.sin(2.1 * q), 0.0), (1.05 + 0.15 * math.cos(2.1 * q), -0.6 + 0.15 * math.sin(2.1 * q), 0.07), 0.025)
    m.cyl("t_iron", (1.05, -0.6, 0.05), 0.175, 0.16, sides=22, r1=0.205)
    m.cyl("t_iron", (1.05, -0.6, 0.21), 0.218, 0.025, sides=22); m.cyl("t_iron", (1.05, -0.6, 0.235), 0.20, 0.018, sides=22, r1=0.06)
    _tube(m, "t_iron", [(1.05 + 0.21 * math.cos(t), -0.6, 0.19 + 0.19 * math.sin(t) * 0.35 - 0.03) for t in [math.pi * q / 10 for q in range(11)]], 0.006, sides=5)
    lg = [(-2.9 + t * math.cos(1.35), -1.5 + t * math.sin(1.35), 0.2 + 0.012 * math.sin(t * 5)) for t in [2.0 * q / 8 for q in range(9)]]
    _tube(m, "t_bark", lg, [0.20 + 0.012 * math.sin(q * 2.3) for q in range(9)], sides=16)                                       # a log to sit on
    for (x, y, z), d in ((lg[0], -1), (lg[-1], 1)):                               # its sawn ends
        m.cyl("t_wood", (x + d * 0.002 * math.cos(1.35), y + d * 0.002 * math.sin(1.35), z), 0.175, 0.006, sides=16, rot=Matrix.Rotation(1.35, 4, 'Z') @ Matrix.Rotation(math.radians(90 * d), 4, 'Y'))
    for z in (0.07, 0.21, 0.35):                                                  # a slatted supply crate with plates and a cup on it
        for sy in (-1, 1):
            m.box("t_wood", (1.8, -2.0 + sy * 0.24, z), (0.9, 0.022, 0.12))
            m.box("t_wood", (1.8 + sy * 0.44, -2.0, z), (0.022, 0.46, 0.12))
    m.box("c_dark", (1.8, -2.0, 0.2), (0.84, 0.44, 0.36))
    for sx in (-1, 1):
        for sy in (-1, 1):
            m.box("t_wood_old", (1.8 + sx * 0.40, -2.0 + sy * 0.258, 0.21), (0.07, 0.02, 0.42))
    for q in range(4):
        m.box("t_wood", (1.8, -2.18 + 0.12 * q, 0.43), (0.94, 0.112, 0.022))
    for q in range(3):
        m.cyl("t_corr", (1.52 + 0.26 * q, -2.0 + 0.04 * (q % 2), 0.441), 0.085, 0.012, sides=22, r1=0.112)
    m.cyl("t_corr", (2.17, -1.85, 0.441), 0.04, 0.085, sides=16)
    _tube(m, "t_corr", [(2.21, -1.85, 0.51), (2.235, -1.85, 0.50), (2.235, -1.85, 0.47), (2.21, -1.85, 0.455)], 0.005, sides=5)
    return m.finish()


def c_saltlick():
    """A salt block for the herds on a low post, its top licked into hollows, with a second, nearly gone, on the ground."""
    m = Mesh("SaltLick")
    m.box("t_timber", (0, 0, 0.3), (0.16, 0.16, 0.6))
    for k in range(3):
        m.box("t_wood_old", (0, -0.125 + 0.125 * k, 0.62), (0.38, 0.118, 0.04))
    from mathutils import noise
    def block(c, size, yaw, worn, seed):
        r = bmesh.ops.create_cube(m.bm, size=1.0)
        fs = {f for v in r["verts"] for f in v.link_faces}
        g = bmesh.ops.subdivide_edges(m.bm, edges=list({e for f in fs for e in f.edges}), cuts=7, use_grid_fill=True)
        vs = {v for v in g["geom_inner"] if isinstance(v, bmesh.types.BMVert)} | {v for f in g["geom"] if isinstance(f, bmesh.types.BMFace) for v in f.verts}
        fs = {f for v in vs for f in v.link_faces}
        T = Matrix.Translation(c) @ Matrix.Rotation(yaw, 4, 'Z')
        for v in vs:
            p = v.co * 2
            d = Vector(p)
            k = (abs(d.x) ** 7 + abs(d.y) ** 7 + abs(d.z) ** 7) ** (1 / 7)             # a block with rounded edges
            p = d / max(k, 1e-6) * max(abs(d.x), abs(d.y), abs(d.z))
            dip = worn * max(0.0, p.z) * (0.30 + 0.9 * noise.noise(Vector((p.x * 1.1 + seed, p.y * 1.1, 0.3))) + 0.35 * math.cos(p.x * 1.2) * math.cos(p.y * 1.1))
            p.z -= max(0.0, dip)
            p += Vector((noise.noise(p * 2 + Vector((seed, 0, 0))), noise.noise(p * 2 + Vector((0, seed, 0))), 0)) * 0.05
            v.co = T @ Vector((p.x * size[0] / 2, p.y * size[1] / 2, p.z * size[2] / 2))
        for f in fs:
            f.smooth = True
        m._tag(fs, "t_salt")
    block((0, 0, 0.75), (0.27, 0.27, 0.23), 0.3, 0.9, 3.1)
    block((0.5, 0.25, 0.045), (0.26, 0.22, 0.14), 1.0, 1.5, 7.7)
    return m.finish()


def c_gravecross():
    """A weathered wooden grave cross for the old mission churchyard, leaning, with field stones heaped at its foot and a low
    mound of earth that has settled and been edged with stones (B1984: the mound was a sharp tan wedge)."""
    import random as _r
    rnd = _r.Random(8647)
    m = Mesh("WoodCross")
    m.box("t_wood_old", (0.04, 0, 0.6), (0.1, 0.07, 1.25), rot=(0, 0.07, 0))
    m.box("t_wood_old", (0.07, 0, 0.9), (0.62, 0.06, 0.09), rot=(0, 0.07, 0))
    m.beam("t_rope", (-0.01, -0.045, 0.84), (0.14, -0.045, 0.96), 0.016)           # lashed where the boards cross
    m.beam("t_rope", (0.13, -0.045, 0.83), (-0.0, -0.045, 0.97), 0.016)
    for k in range(9):
        a, r = 2.4 * k, 0.09 + 0.022 * k
        q = rnd.uniform(0.07, 0.13)
        _blob(m, "t_menhir", (r * math.cos(a), r * math.sin(a), 0.05 + 0.05 * (k < 4)), (q, q * 0.85, q * 0.65), 640 + k, sub=2, rough=0.35, freq=1.2)
    rings = []
    for i in range(7):                                                            # the mound: a long soft swelling in the ground
        t = i / 6
        rings.append([m.bm.verts.new((0.46 * t * math.cos(math.tau * k / 24) * (1 + 0.10 * math.sin(3 * math.tau * k / 24 + 1)),
                                      -1.15 + 0.98 * t * math.sin(math.tau * k / 24) * (1 + 0.05 * math.cos(2 * math.tau * k / 24)),
                                      0.17 * (1 - t * t) ** 1.3 * (1 + 0.16 * math.sin(k * 1.9 + i * 2.3)) - (0.03 if i == 6 else 0.0))) for k in range(24)] if i else [m.bm.verts.new((0, -1.15, 0.165))])
    fs = []
    for k in range(24):
        n = (k + 1) % 24
        fs.append(m.bm.faces.new((rings[0][0], rings[1][k], rings[1][n])))
        fs += [m.bm.faces.new((a_[k], b_[k], b_[n], a_[n])) for a_, b_ in zip(rings[1:], rings[2:])]
    for f in fs:
        f.smooth = True
        m.own_uv[f] = {v: (v.co.x / 1.5, v.co.y / 1.5) for v in f.verts}
    m._tag(fs, "t_gravel")
    for k in range(22):                                                           # stones set around it, a few gone
        if k in (4, 11, 17):
            continue
        a, q = math.tau * k / 22, rnd.uniform(0.055, 0.10)
        _blob(m, "t_menhir", (0.50 * math.cos(a), -1.15 + 1.03 * math.sin(a), 0.02), (q * 1.25, q, q * 0.75), 700 + k, sub=1, rough=0.35, freq=1.2)
    return m.finish()


def c_saddleshed():
    """A cow camp's open lean-to for tack, 4 m wide, open toward -y: four posts, a plank roof sloping to the back,
    a board back wall, and a pole rack with two western saddles, a saddle blanket and a coiled rope, a bucket below."""
    m = Mesh("SaddleShed")
    for x in (-1.95, 1.95):
        m.box("t_timber", (x, -1.2, 1.25), (0.16, 0.16, 2.5))
        m.box("t_timber", (x, 1.2, 1.0), (0.16, 0.16, 2.0))
    m.box("t_corr", (0, 0, 2.33), (4.6, 3.1, 0.05), rot=(-math.atan2(0.55, 2.4), 0, 0))       # a rusty tin roof, low at the back
    for y_ in (-0.7, 0.5):                                                        # purlins under it
        m.box("t_timber", (0, y_, 2.3 - 0.23 * y_ - 0.09), (4.2, 0.1, 0.1))
    for sx in (-1, 1):                                                            # half side walls of boards
        for k in range(5):
            m.box("t_wood_old", (sx * 1.99, 1.0 - k * 0.42, 0.7), (0.04, 0.4, 1.4))
    for k in range(9):                                                            # board back wall
        m.box("t_wood_old", (-1.85 + k * 0.46, 1.25, 0.95), (0.44, 0.04, 1.9))
    m.box("t_timber", (0, -1.2, 2.45), (4.1, 0.16, 0.18))                         # front beam
    m.box("t_timber", (0, 0.4, 1.05), (3.7, 0.12, 0.12))                          # the rack pole
    for x in (-1.75, 1.75):
        m.box("t_timber", (x, 0.4, 0.52), (0.1, 0.1, 1.05))
    for x in (-0.85, 0.75):                                                       # two saddles on the pole
        m.box("t_leather", (x, 0.4, 1.2), (0.62, 0.55, 0.16))                     # the seat
        m.box("t_leather", (x - 0.22, 0.4, 1.33), (0.16, 0.5, 0.2))               # the cantle
        m.cyl("t_leather", (x + 0.27, 0.4, 1.22), 0.06, 0.24, sides=8)            # the horn
        m.cyl("t_leather", (x + 0.27, 0.4, 1.45), 0.09, 0.04, sides=8)
        for sy in (-1, 1):
            m.box("t_leather", (x, 0.4 + sy * 0.34, 0.92), (0.4, 0.05, 0.6), rot=(sy * 0.12, 0, 0))   # fenders
            m.box("t_wood_old", (x, 0.4 + sy * 0.36, 0.56), (0.2, 0.08, 0.1))     # stirrups
    m.box("t_red", (0.0, 0.4, 1.12), (0.45, 0.2, 0.03))                           # a saddle blanket over the pole,
    for sy in (-1, 1):                                                            # hanging down both sides
        m.box("t_red", (0.0, 0.4 + sy * 0.12, 0.85), (0.45, 0.03, 0.55), rot=(sy * 0.15, 0, 0))
    for x in (-1.2, -0.4, 0.4, 1.2):                                              # pegs on the back wall, with bridles
        m.box("t_timber", (x, 1.15, 1.6), (0.05, 0.16, 0.05))
        if x != 0.4:
            m.box("t_leather", (x, 1.09, 1.3), (0.04, 0.02, 0.6))
            m.box("t_leather", (x, 1.09, 1.0), (0.18, 0.02, 0.04))
            m.box("t_iron", (x, 1.08, 0.98), (0.1, 0.03, 0.03))                   # the bit
    for k in range(3):                                                            # a stack of saddle pads
        m.box("t_canvas" if k % 2 else "t_red", (-1.4, 0.8, 0.06 + 0.07 * k), (0.6, 0.5, 0.06), rot=(0, 0, 0.08 * k))
    m.cyl("t_rope", (1.55, 0.55, 1.15), 0.2, 0.05, sides=12, rot=Matrix.Rotation(math.radians(90), 4, 'X'))   # a coiled rope
    m.cyl("t_iron", (-1.4, -0.3, 0.0), 0.16, 0.3, sides=10, r1=0.18)              # a bucket
    return m.finish()


def c_adobewall():
    """8 m of a ruined adobe wall along x: thick, its top melted by the rain into a rounded, uneven line, its faces
    hollowed and streaked, plaster clinging to it in ragged islands, bare bricks where the face has fallen, and the
    washed-down mud spreading from its foot. One skin of small faces, so nothing on it is a flat panel (B1984, build
    3748: in the desert village's yards it read as sheets of cut plywood with square patches stuck on)."""
    import random as _r
    from mathutils import noise
    rng = _r.Random(1015)
    m = Mesh("AdobeWall")
    L, NX = 8.0, 72
    ph = [rng.uniform(0, 6.3) for _ in range(3)]
    def top(x):
        return 2.45 + 1.05 * math.sin(x * 0.55 + ph[0]) + 0.28 * math.sin(x * 1.7 + ph[1]) + 0.34 * noise.noise(Vector((x * 1.3, 4.0, 0))) + 0.16 * noise.noise(Vector((x * 3.7, 9.0, 0)))
    def thick(h):
        return 0.95 - 0.12 * min(1.0, h / 4.0)
    def dent(x, z, s_):                                                          # how far the face is worn in there, 0 to about 0.16 m
        return 0.09 * max(0.0, noise.noise(Vector((x * 0.9, z * 1.1, 20.0 * s_)))) + 0.05 * abs(noise.noise(Vector((x * 2.6, z * 1.2, 31.0 * s_)))) \
            + 0.03 * noise.noise(Vector((x * 6.0, z * 6.0, 7.0 * s_)))
    rings, NZ = [], 15
    for k in range(NX + 1):
        x = -L / 2 + L * k / NX
        h = max(0.45, top(x))
        half = thick(h) / 2
        foot = 0.45 + 0.35 * noise.noise(Vector((x * 0.8, 50.0, 0)))              # how far the mud has spread
        side = []
        for q in range(NZ):                                                       # one face from the mud's edge to the crest
            u = q / (NZ - 1)
            if q < 4:                                                             # the apron, concave
                t = q / 4
                side.append((half + foot * (1 - t) ** 2 + 0.03, 0.55 * t * t * min(1.0, h / 1.2) - (0.12 if q == 0 else 0.0)))
            else:
                t = (q - 4) / (NZ - 5)
                z = 0.55 * min(1.0, h / 1.2) + (h - 0.55 * min(1.0, h / 1.2)) * t
                over = max(0.0, (z - (h - 0.42)) / 0.42)                          # the top 0.4 m turns over
                side.append((half * math.sqrt(max(0.0, 1.0 - 0.94 * over * over)), z))
        ring = []
        for s_ in (-1, 1):
            pts = [(x + 0.03 * noise.noise(Vector((x * 5, z * 5, s_))), s_ * max(0.06, y - (dent(x, z, s_) if z > 0.3 else 0.0)), z) for y, z in side]
            ring += pts if s_ < 0 else pts[::-1]
        rings.append([m.bm.verts.new(v) for v in ring])
    def left(v):                                                                  # over 0 where the plaster still holds: out of the splash and the rain
        n = noise.noise(Vector((v.x * 0.75, v.z * 0.9, 60.0 * (1 if v.y > 0 else -1)))) + 0.35 * noise.noise(Vector((v.x * 2.9, v.z * 2.9, 11.0)))
        return min(n - 0.17, (v.z - 0.45) * 0.8, (max(0.45, top(v.x)) - 0.5 - v.z) * 0.8)
    mud = []
    for a_, b_ in zip(rings, rings[1:]):
        n_ = len(a_)
        for j_ in range(n_):
            quad = [a_[j_], b_[j_], b_[(j_ + 1) % n_], a_[(j_ + 1) % n_]]
            mud.append(m.bm.faces.new(quad))
            if j_ >= n_ - 1:
                continue
            pts = []                                                              # the part of this face inside the plaster's edge, a thumb's width proud
            for e in range(4):
                p, q = quad[e].co, quad[(e + 1) % 4].co
                lp, lq = left(p), left(q)
                if lp > 0:
                    pts.append(p.copy())
                if (lp > 0) != (lq > 0):
                    pts.append(p + (q - p) * (lp / (lp - lq)))
            if len(pts) >= 3:
                out = Vector((0, 0.018 if pts[0].y > 0 else -0.018, 0))
                m.poly("t_plaster_ochre", [v + out for v in pts])
    mud.append(m.bm.faces.new(list(reversed(rings[0]))))
    mud.append(m.bm.faces.new(rings[-1]))
    m._tag(mud, "t_earth")
    for xc_, zc_, s_ in ((-2.2, 1.5, -1), (1.6, 1.3, 1), (3.0, 1.1, -1), (-0.6, 1.2, 1)):      # bare adobe bricks where the face has fallen
        for r_ in range(4):
            for c_ in range(4 - abs(r_ - 1)):
                bx_ = xc_ + (c_ - 1.5 + 0.5 * (r_ % 2)) * 0.42 + rng.uniform(-0.02, 0.02)
                bz_ = zc_ + r_ * 0.155
                h = max(0.45, top(bx_))
                if bz_ > h - 0.5:
                    continue
                y_ = thick(h) / 2 - dent(bx_, bz_, s_)
                m.box("t_earth", (bx_, s_ * (y_ - 0.05), bz_), (0.38, 0.15 + rng.uniform(0, 0.04), 0.125), rot=(0, 0, rng.uniform(-0.04, 0.04)))
    for k in range(10):                                                           # clods come down from the top
        _blob(m, "t_earth", (rng.uniform(-4, 4), rng.choice((-1, 1)) * rng.uniform(0.9, 1.7), 0.03),
              (rng.uniform(0.12, 0.3), rng.uniform(0.1, 0.22), rng.uniform(0.07, 0.15)), 70 + k, sub=2, rough=0.4, freq=2.0)
    ob = m.finish()
    _box_uv(ob, 3.0)
    return ob


def c_haywagon():
    """A farm's hay wagon along x (B1984): a plank bed on bolsters over two axles, four spoked wheels with iron tires, a slatted
    rack at each end, square bales stacked two high with three on the top, and the tongue resting on the ground at the front (-x)."""
    import random
    rnd = random.Random(1985)
    m = Mesh("HayWagon")
    rx = Matrix.Rotation(math.radians(90), 4, 'X')
    for k in range(7):                                                            # the bed's planks, with gaps
        m.box("t_wood_old", (rnd.uniform(-0.02, 0.02), -0.69 + k * 0.23, 0.93 + rnd.uniform(-0.003, 0.003)), (3.9, 0.218, 0.045))
    for x in (-1.75, -0.6, 0.6, 1.75):
        m.box("t_timber", (x, 0, 0.872), (0.09, 1.62, 0.07))
    for y in (-0.42, 0.42):
        m.box("t_timber", (0, y, 0.79), (3.8, 0.09, 0.1))
    for x, r in ((-1.25, 0.44), (1.25, 0.52)):
        m.box("t_timber", (x, 0, (0.74 + r) / 2 + 0.02), (0.15, 1.1, 0.74 - r + 0.02))     # the bolster on its axle
        m.box("t_iron", (x, 0, r), (0.07, 1.72, 0.07))
        for s_ in (-1, 1):
            y = s_ * 0.87
            n = 14
            for k in range(n):                                                     # felloes, then the tire in twice as many pieces
                q = math.tau * k / n
                m.box("t_wood_old", (x + (r - 0.045) * math.cos(q), y, r + (r - 0.045) * math.sin(q)), (0.068, 0.055, 2 * (r - 0.02) * math.tan(math.pi / n)), rot=(0, -q, 0))
            for k in range(2 * n):
                q = math.tau * (k + 0.5) / (2 * n)
                m.box("t_iron", (x + (r - 0.006) * math.cos(q), y, r + (r - 0.006) * math.sin(q)), (0.012, 0.062, 2 * r * math.tan(math.pi / n / 2) + 0.004), rot=(0, -q, 0))
            for k in range(6):
                m.box("t_wood_old", (x, y, r), (2 * r - 0.13, 0.032, 0.04), rot=(0, math.pi * k / 6 + 0.11, 0))
            m.cyl("t_wood_old", (x, y + 0.09, r), 0.075, 0.18, sides=12, rot=rx)
            m.cyl("t_iron", (x, y + s_ * 0.1 + 0.014, r), 0.045, 0.028, sides=10, rot=rx)
    m.beam("t_wood_old", (-1.2, 0, 0.5), (-3.45, 0, 0.07), 0.085)                  # the tongue, its iron eye on the ground
    for y in (-0.3, 0.3):
        m.beam("t_wood_old", (-1.25, y, 0.5), (-2.0, 0, 0.345), 0.06)
    m.beam("t_iron", (-3.3, 0, 0.1), (-3.5, 0, 0.06), 0.095)
    for s_ in (-1, 1):                                                            # the racks, leaning out a little
        for y in (-0.62, 0, 0.62):
            m.beam("t_timber", (s_ * 1.9, y, 0.9), (s_ * 2.02, y, 2.02), 0.065)
        for z in (1.18, 1.48, 1.78):
            m.box("t_wood_old", (s_ * (1.9 + (z - 0.9) * 0.107 - 0.045), 0, z), (0.028, 1.5, 0.11), rot=(0, s_ * 0.107, 0))
    k = 0
    for z, rows in ((0.955, (-0.49, 0.0, 0.49)), (1.33, (-0.47, 0.02, 0.5)), (1.705, (-0.02,))):
        for y in rows:
            for x in (-1.06, 0.0, 1.05):
                if z > 1.3 and y > 0.4 and x > 1:                                  # one already taken down
                    continue
                _bale(m, (x + rnd.uniform(-0.025, 0.025), y + rnd.uniform(-0.015, 0.015), z), (rnd.uniform(-0.035, 0.035) + (0.1 if z > 1.6 else 0), 0.0), 60 + k)
                k += 1
    return m.finish(recalc=False)


COUNTRY_MODELS += [("HayWagon", c_haywagon)]
COUNTRY_MODELS += [("NetShed", c_netshed), ("FishRack", c_fishrack), ("LobsterPots", c_lobsterpots), ("Boardwalk", c_boardwalk),
                   ("BirdBlind", c_birdblind), ("MissionFacade", c_missionfacade), ("AdobeWall", c_adobewall), ("BluffLedge", c_bluffledge), ("WindPump", c_windpump),
                   ("ChuckWagon", c_chuckwagon), ("SaddleShed", c_saddleshed),
                   ("Cattails", c_cattails), ("CampKit", c_campkit), ("SaltLick", c_saltlick), ("WoodCross", c_gravecross), ("Yucca", c_yucca), ("Outhouse", c_outhouse), ("Clothesline", c_clothesline), ("CampYardKit", c_campyardkit)]   # the west (B1010-B1019)



# ------------------------------------------------------------------ the old sea bed (B1113-B1119)
# User, Dec 24: the sea shrank to about 2 sq mi and its old bed holds new places ("new landmarks are good").
def _sunflower_rows(name, far):
    """Four drilled rows of sunflowers, six plants to a row (B1984: the field was 228 clumps four meters apart on bare
    ground, with heads 0.8 m across). Rows run along x, 0.8 m apart; every head faces -y, as a ripe field faces east.
    The stand is the same near and far; the far copy is a thin stem, five leaves and a star of petals, 34 triangles a plant.
    Leaves and petals are single sheets (WorldTown.cs draws them from both sides). Everything wears one picture, drawn by
    make_sunflower_sheet.py: a veined leaf, a strip of petals, a seed head of florets and a bristly stem."""
    import random
    rnd = random.Random(1113)
    m = Mesh(name)

    S = "t_sunflower"
    LEAF = lambda u, v: (0.25 + 0.245 * u, 0.006 + 0.988 * v)                            # across (-1 to 1) and along (0 to 1) a leaf
    DISC = lambda a, f_: (0.875 + 0.121 * f_ * math.cos(a), 0.75 + 0.242 * f_ * math.sin(a))
    STEM = lambda u, v: (0.752 + 0.246 * u, 0.006 + 0.488 * v)

    def put(vs, uvs):
        f = m.bm.faces.new(vs)
        m._tag([f], S)
        m.own_uv[f] = dict(zip(vs, uvs))
        return f

    def face(pts, uvs):
        return put([m.bm.verts.new(p) for p in pts], uvs)

    for row in range(4):
        for k in range(6):
            x0 = -1.875 + 0.75 * k + rnd.uniform(-0.12, 0.12)
            y0 = -1.2 + 0.8 * row + rnd.uniform(-0.07, 0.07)
            hh = rnd.uniform(1.55, 2.1) if rnd.random() < 0.88 else rnd.uniform(1.25, 1.5)
            lx, ly = rnd.uniform(-0.1, 0.1), rnd.uniform(-0.05, 0.05)
            nod, turn = math.radians(rnd.uniform(62, 104)), rnd.uniform(-0.6, 0.6)      # ripe heads hang, young ones look up
            a0, r = rnd.uniform(0, 6.28), rnd.uniform(0.08, 0.115)
            tone = [rnd.random() for _ in range(40)]                                    # the same draws near and far
            fw = Vector((math.sin(turn), -math.cos(turn), 0))
            at = lambda t: Vector((x0 + lx * t * t, y0 + ly * t * t, hh * t))
            line = [Vector((x0, y0, -0.3)), at(0.4), at(0.75), at(0.92)]
            line += [line[-1] + fw * 0.035 + Vector((0, 0, 0.1)), line[-1] + fw * 0.12 + Vector((0, 0, 0.13))]
            n = 3 if far else 6
            if far:
                line = [line[0], line[3], line[5]]
            rads = [0.019, 0.015, 0.012] if far else [0.02, 0.019, 0.016, 0.014, 0.013, 0.014]
            rings = []
            for c, rr in zip(line, rads):
                rings.append([m.bm.verts.new(c + Vector((rr * math.cos(math.tau * j / n), rr * math.sin(math.tau * j / n), 0))) for j in range(n)])
            hi = [min(1.0, max(0.0, (c.z - z0_) / 2.2)) for z0_ in (line[0].z,) for c in line]
            for q, (r0, r1) in enumerate(zip(rings, rings[1:])):
                for j in range(n):
                    put((r0[j], r0[(j + 1) % n], r1[(j + 1) % n], r1[j]), (STEM(j / n, hi[q]), STEM((j + 1) / n, hi[q]), STEM((j + 1) / n, hi[q + 1]), STEM(j / n, hi[q + 1]))).smooth = True
            for q in range(12):                                                          # up to just under the head: the top quarter of the stalks stood bare (build 3769)
                t = 0.15 + 0.064 * q
                an = a0 + 2.4 * q
                ln = (0.19 + 0.13 * math.sin(math.pi * min(1, t * 1.15)) + 0.06 * tone[q]) * hh / 1.9
                if far and q % 2:
                    continue
                c = at(t)
                out, side = Vector((math.cos(an), math.sin(an), 0)), Vector((-math.sin(an), math.cos(an), 0))
                dr = 0.35 + 0.75 * tone[q + 12] + (0.5 if t < 0.3 else 0)               # low leaves hang
                st = c + out * 0.085 + Vector((0, 0, 0.035))
                m1, tip = st + out * ln * 0.5 + Vector((0, 0, -ln * 0.16 * dr)), st + out * ln * 0.95 + Vector((0, 0, -ln * 0.72 * dr))
                w = side * ln * 0.43
                if far:
                    face([st, m1 - w, tip, m1 + w], [LEAF(0, 0), LEAF(-1, 0.45), LEAF(0, 1), LEAF(1, 0.45)])
                    continue
                face([c, st + side * 0.006, st - side * 0.006], [STEM(0.5, 0.1), STEM(0.6, 0.3), STEM(0.4, 0.3)])
                V = lambda p: m.bm.verts.new(p)
                v0, v1, v2, v3 = V(st), V(m1), V(m1.lerp(tip, 0.55) + Vector((0, 0, 0.012))), V(tip)
                wave = 0.012 * (tone[q + 20] - 0.5)
                for sg in (-1, 1):                                                       # two halves folded along the midrib, a heart at the stalk, round at the shoulder, drawn out to the tip
                    edge = [V(st + out * ln * f_ + w * sg * w_ + Vector((0, 0, z_ - ln * d_ * dr + wave * sg * (1 if i_ % 2 else -1)))) for i_, (f_, w_, z_, d_) in
                            enumerate(((-0.06, 0.55, 0.03, 0.0), (0.10, 0.93, 0.036, 0.02), (0.34, 1.0, 0.032, 0.09), (0.61, 0.74, 0.018, 0.27), (0.81, 0.36, 0.008, 0.49)))]
                    spot = {v0: LEAF(0, 0.05), v1: LEAF(0, 0.5), v2: LEAF(0, 0.77), v3: LEAF(0, 1)}
                    spot.update(zip(edge, (LEAF(0.55 * sg, 0.0), LEAF(0.93 * sg, 0.14), LEAF(sg, 0.36), LEAF(0.74 * sg, 0.63), LEAF(0.36 * sg, 0.84))))
                    for q_ in ((v0, edge[0], edge[1]), (v0, edge[1], edge[2], v1), (v1, edge[2], edge[3], v2), (v2, edge[3], edge[4], v3)):      # faces up: wound the other way the leaves were lit from below, near black (build 3766)
                        put(q_[::-sg], [spot[v_] for v_ in q_[::-sg]]).smooth = True
            head = Matrix.Translation(line[-1]) @ Matrix.Rotation(turn, 4, 'Z') @ Matrix.Rotation(nod, 4, 'X')
            H = lambda x, y, z: head @ Vector((x, y, z))
            ph = tone[30] * 6.28
            sides = 6 if far else 12
            rim = [H(r * math.cos(math.tau * j / sides), r * math.sin(math.tau * j / sides), 0.018) for j in range(sides)]
            if far:
                face(rim, [DISC(math.tau * j / sides, 0.97) for j in range(sides)])
                for q in range(8):
                    an = ph + math.tau * q / 8
                    L = r + 0.1 * (0.85 + 0.3 * tone[31])
                    face([H(r * 0.9 * math.cos(an - 0.36), r * 0.9 * math.sin(an - 0.36), 0.012), H(L * math.cos(an), L * math.sin(an), 0.0), H(r * 0.9 * math.cos(an + 0.36), r * 0.9 * math.sin(an + 0.36), 0.012)],
                         [(0.505, 0.02), (0.53, 0.98), (0.555, 0.02)])
                continue
            dome = [[m.bm.verts.new(H(f_ * r * math.cos(math.tau * j / 12), f_ * r * math.sin(math.tau * j / 12), z_)) for j in range(12)] for f_, z_ in ((1.0, 0.016), (0.74, 0.034), (0.44, 0.032))]
            mid_ = m.bm.verts.new(H(0, 0, 0.022))                                        # the disc: a raised brown ring around a paler hollow
            for (d0, f0), (d1, f1) in zip(zip(dome, (0.97, 0.72, 0.43)), zip(dome[1:], (0.72, 0.43))):
                for j in range(12):
                    a_, b_ = ph + math.tau * j / 12, ph + math.tau * (j + 1) / 12        # each head's florets start at their own turn
                    put((d0[j], d0[(j + 1) % 12], d1[(j + 1) % 12], d1[j]), (DISC(a_, f0), DISC(b_, f0), DISC(b_, f1), DISC(a_, f1))).smooth = True
            for j in range(12):
                a_, b_ = ph + math.tau * j / 12, ph + math.tau * (j + 1) / 12
                put((dome[2][j], dome[2][(j + 1) % 12], mid_), (DISC(a_, 0.43), DISC(b_, 0.43), DISC(0, 0))).smooth = True
            cup = H(0, 0, -0.035)
            for j in range(0, 12, 2):                                                    # the green cup, with its bracts
                an = math.tau * (j + 1) / 12
                face([rim[(j + 2) % 12], rim[j], cup], [LEAF(-0.5, 0.3), LEAF(0.5, 0.3), LEAF(0, 0.6)])
                face([rim[j], rim[(j + 2) % 12], H(r * 1.5 * math.cos(an), r * 1.5 * math.sin(an), -0.012)], [LEAF(-0.5, 0.5), LEAF(0.5, 0.5), LEAF(0, 0.97)])
            for q in range(21):                                                          # ray petals in two overlapping rows, each folded and pointed
                an = ph + math.tau * q / 21 + 0.16 * (tone[q + 12] - 0.5)
                L = r + 0.09 * (0.68 + 0.7 * tone[q + 18]) * (1.0 if q % 2 else 0.86)
                z, cu, hw = (0.004 if q % 2 else 0.013), 0.085 * (tone[q + 8] - 0.42), 0.019 + 0.07 * r
                c_, s_ = math.cos(an), math.sin(an)
                def at_(f_, side_, z_):
                    d_ = r * 0.9 + (L - r * 0.9) * f_
                    return m.bm.verts.new(H(d_ * c_ + side_ * hw * s_, d_ * s_ - side_ * hw * c_, z + z_))
                sp = [at_(0, 0, 0), at_(0.5, 0, 0.002 + cu * 0.3), at_(1, 0, cu)]
                u_ = 0.53125 + 0.0625 * (q * 3 % 4)                                      # one of the four strips
                for sg in (-1, 1):
                    e0, e1 = at_(0, sg * 0.62, 0.004), at_(0.5, sg, 0.009 + cu * 0.3)
                    spot = {sp[0]: (u_, 0.01), sp[1]: (u_, 0.5), sp[2]: (u_, 0.99), e0: (u_ + 0.019 * sg, 0.01), e1: (u_ + 0.029 * sg, 0.5)}
                    for q_ in ((sp[0], e0, e1, sp[1])[::sg], (sp[1], e1, sp[2])[::sg]):
                        put(q_, [spot[v_] for v_ in q_]).smooth = True
    return m.finish(recalc=False)


def c_sunflower():
    return [_sunflower_rows("Sunflower", False), _sunflower_rows("Sunflower_Far", True)]


def _old_stone(m, mat, pts, seed, worn=0.02, size=1.15):
    """One dressed stone from its eight corners (four near, four far, in the same order round), with its edges worn round and
    its faces out of true, and its own part of the rock's picture, so that two side by side never read as one slab."""
    from mathutils import noise
    vs = [m.bm.verts.new(p_) for p_ in pts]
    for q in ((3, 2, 1, 0), (4, 5, 6, 7), (0, 1, 5, 4), (1, 2, 6, 5), (2, 3, 7, 6), (3, 0, 4, 7)):
        m.bm.faces.new([vs[k] for k in q])
    mid = sum((v.co for v in vs), Vector()) / 8
    fs = list({f for v in vs for f in v.link_faces})
    bmesh.ops.recalc_face_normals(m.bm, faces=fs)
    r = bmesh.ops.bevel(m.bm, geom=list({e for f in fs for e in f.edges}), offset=worn, offset_type='OFFSET', segments=1, affect='EDGES', clamp_overlap=True)
    fs = list({f for v in r["verts"] for f in v.link_faces} | {f for f in fs if f.is_valid})
    for v in {v for f in fs for v in f.verts}:
        v.co += noise.noise_vector(v.co * 2.3 + Vector((seed * 3.7, seed, 0))) * worn * 0.9
    m._tag(fs, mat)
    du, dv = (seed * 0.377) % 1, (seed * 0.619) % 1
    for f in fs:
        f.normal_update()
        ax = max(range(3), key=lambda a: abs(f.normal[a]))
        m.own_uv[f] = {v: (((v.co.x if ax else v.co.y) - (mid.x if ax else mid.y)) / size + du, ((v.co.y if ax == 2 else v.co.z) - (mid.y if ax == 2 else mid.z)) / size + dv) for v in f.verts}


def c_stonebridge():
    """The Old Stone Bridge: a weathered fieldstone arch bridge over Pine Brook, 22 m long along y, that people and
    horses cross (user, Dec 26: "Old Stone Bridge cannot be accessed"; B1683: it was two broken halves with a deck at
    chest height). z = 0 is the brook's surface. The brook runs in a little valley, so the deck rises only gently, to
    2.55 m over the water in the middle, and both its ends run down into the banks: there is no step anywhere.
    B1984: each face is one wall from the water to the parapet's top under one picture, with moss climbing it in a ragged
    line; it was a row of boxes, mossy ones next to clean ones, under a ring of plain slate. The ring, the coping and the
    posts' caps are worn stones, each its own."""
    import random
    from mathutils import noise
    rnd = random.Random(1683)
    m = Mesh("StoneBridgeRuin")
    END, W, SPAN, SPRING, RISE, FOOT = 11.0, 2.05, 2.9, -0.35, 2.3, -1.1     # half length, half width, the arch, the footing
    RAIL, THICK, PAR = 0.77, 0.42, 8.6                                       # the parapet: height, thickness, half length

    def deck(t):
        return 2.55 - 0.0095 * t * t

    def under(t):
        return SPRING + RISE * math.sqrt(max(0.0, 1 - (t / SPAN) ** 2)) if abs(t) < SPAN else FOOT

    def moss(t, sx):                                               # how high the moss has climbed here
        n_ = noise.noise(Vector((t * 0.42, sx * 9.0, 1.7))) * 1.5 + noise.noise(Vector((t * 1.9, sx * 5.0, 4.2))) * 0.7
        return 0.45 + 0.10 * abs(t) + n_

    ts = sorted({round(-END + 0.5 * k, 3) for k in range(45)} | {round(SPAN * math.sin(math.radians(a)), 3) for a in range(-90, 91, 10)} | {-PAR, PAR})
    for t0, t1 in zip(ts, ts[1:]):
        arch = abs(t0 + t1) / 2 < SPAN
        u0, u1 = (under(t0), under(t1)) if arch else (FOOT, FOOT)
        if arch:                                                   # at the springing the arch starts on the pier's face
            u0, u1 = max(u0, SPRING), max(u1, SPRING)
        m.poly("t_cobble", [(-W, t0, deck(t0)), (W, t0, deck(t0)), (W, t1, deck(t1)), (-W, t1, deck(t1))])
        rail = abs(t0 + t1) / 2 < PAR
        for sx in (-1, 1):
            def side(mat, a0, b0, b1, a1, x_=W, out=1):            # bottom at t0, bottom at t1, top at t1, top at t0
                q = [(sx * x_, t0, a0), (sx * x_, t1, b0), (sx * x_, t1, b1), (sx * x_, t0, a1)]
                if b1 - b0 > 0.004 or a1 - a0 > 0.004:
                    m.poly(mat, q if sx * out > 0 else q[::-1])
            e0, e1 = (deck(t0) + RAIL, deck(t1) + RAIL) if rail else (deck(t0), deck(t1))
            g0, g1 = min(max(moss(t0, sx), u0), e0), min(max(moss(t1, sx), u1), e1)
            side("t_stone_moss", u0, u1, g1, g0)
            side("t_stone", g0, g1, e1, e0)
            if rail:
                side("t_stone", deck(t0), deck(t1), e1, e0, W - THICK, -1)
                q = [(sx * W, t0, e0), (sx * W, t1, e1), (sx * (W - THICK), t1, e1), (sx * (W - THICK), t0, e0)]
                m.poly("t_stone_moss", q if sx > 0 else q[::-1])
        if arch:
            m.poly("t_stone_stained", [(-W, t1, u1), (W, t1, u1), (W, t0, u0), (-W, t0, u0)])
    for sy in (-1, 1):                                             # the piers' faces under the arch, down to the bed
        q = [(-W, sy * SPAN, FOOT), (W, sy * SPAN, FOOT), (W, sy * SPAN, SPRING), (-W, sy * SPAN, SPRING)]
        m.poly("t_stone_moss", q[::-1] if sy < 0 else q)
        q = [(-W, sy * END, FOOT), (W, sy * END, FOOT), (W, sy * END, deck(END)), (-W, sy * END, deck(END))]
        m.poly("t_stone", q if sy < 0 else q[::-1])
    seed = 0
    for sx in (-1, 1):
        cuts = [0.0]                                               # the ring of wedge stones round the arch, no two the same width
        while len(cuts) < 18:
            cuts.append(cuts[-1] + rnd.uniform(0.8, 1.2))
        cuts = [math.pi * c_ / cuts[-1] for c_ in cuts]
        for k, (a0, a1) in enumerate(zip(cuts, cuts[1:])):
            big, proud = 0.60 if k == 8 else rnd.uniform(0.36, 0.50), rnd.uniform(0.025, 0.055)
            ring = []
            for a, out in ((a0 + 0.004, -0.012), (a1 - 0.004, -0.012), (a1 - 0.004, big), (a0 + 0.004, big * rnd.uniform(0.94, 1.04))):
                ny, nz = math.cos(a) / SPAN, math.sin(a) / RISE    # out from the arch
                n_ = math.hypot(ny, nz)
                ring.append((SPAN * math.cos(a) + out * ny / n_, SPRING + RISE * math.sin(a) + out * nz / n_))
            seed += 1
            _old_stone(m, "t_lichenrock", [(sx * (W + d_), y, z) for d_ in (proud, -0.16) for y, z in ring], seed)
        y = -PAR + 0.06                                            # the parapet's coping of rough stones, a few lost long ago
        while y < PAR - 0.3:
            ln = min(rnd.uniform(0.5, 1.05), PAR - 0.06 - y)
            if rnd.random() > 0.07:
                hi, o0, o1, lift = rnd.uniform(0.12, 0.17), rnd.uniform(0.04, 0.08), rnd.uniform(0.04, 0.08), rnd.uniform(-0.012, 0.012)
                lo = lambda y_: deck(y_) + RAIL - 0.02
                seed += 1
                _old_stone(m, "t_lichenrock", [(sx * x_, y_, z_) for y_, e_ in ((y + 0.006, lift), (y + ln - 0.006, -lift)) for x_, z_ in
                                               ((W + o0, lo(y_)), (W + o0 - 0.015, lo(y_) + hi + e_), (W - THICK - o1 + 0.015, lo(y_) + hi + e_), (W - THICK - o1, lo(y_)))], seed, worn=0.026)
            y += ln
        for sy in (-1, 1):                                         # a square post at each end of it
            x, y_, h_ = sx * (W - 0.17), sy * 8.75, 0.31
            m.box("t_stone", (x, y_, deck(8.75) + 0.3), (2 * h_, 2 * h_, 1.7))
            seed += 1
            _old_stone(m, "t_lichenrock", [(x + dx * 0.385, y_ + dy * 0.385, deck(8.75) + z_) for z_ in (1.13, 1.31) for dx, dy in ((-1, -1), (1, -1), (1, 1), (-1, 1))], seed, worn=0.03)
        for sy, r_ in ((-1, 0.55), (1, 0.42)):                     # stones that have rolled down to the brook's edge
            _blob(m, "t_lichenrock", (sx * (W + 0.8), sy * 2.6, 0.0), (r_, r_ * 0.8, r_ * 0.7), 40 + sx + sy, sub=3, rough=0.4, freq=1.6)
    ob = m.finish(recalc=False)
    for mat in ("t_stone", "t_stone_moss"):                        # one picture across the whole wall: its stones run on through the moss line
        _box_uv(ob, 3.0, only=mat)
    return ob


def _wet_foot(m, line, tilt, seed):
    """Cuts the stone made last (every face still in the dry picture and not cut yet) at its waterline, `line` above z = 0 and a
    little askew, and gives the part below the same picture wet: dark and shiny, the line the water leaves on any stone (B1984)."""
    import random
    rnd = random.Random(seed)
    no = Vector((rnd.uniform(-tilt, tilt), rnd.uniform(-tilt, tilt), 1)).normalized()
    fs = m.last_blob
    vs = {v for f in fs for v in f.verts}
    mid = sum((v.co for v in vs), Vector()) / len(vs)
    co = Vector((mid.x, mid.y, line))
    geom = list(fs) + list({e for f in fs for e in f.edges}) + list(vs)
    out = bmesh.ops.bisect_plane(m.bm, geom=geom, plane_co=co, plane_no=no, dist=0.002)
    m._tag({f for f in out["geom"] if isinstance(f, bmesh.types.BMFace) and (f.calc_center_median() - co).dot(no) < 0}, "t_lichenrock_wet")


def c_brookstones():
    """A run of stones at a brook's edge (B1686), 4.2 m along y and about a meter wide, z = 0 at the water: big ones half in
    the bank (+x is the bank's side), small ones trailing into the water. Worn round by the water, lichen on the dry ones
    and the wet ones dark (B1984: they wore the picture of a masonry wall)."""
    import random
    rnd = random.Random(1686)
    m = Mesh("BrookStones")
    for k in range(11):
        big = k in (1, 5, 8)
        r_ = rnd.uniform(0.34, 0.5) if big else rnd.uniform(0.12, 0.26)
        x = rnd.uniform(0.15, 0.55) if big else rnd.uniform(-0.7, 0.35)
        dry = big or k % 3 == 0
        _blob(m, "t_lichenrock" if dry else "t_lichenrock_wet", (x, -2.0 + 0.4 * k + rnd.uniform(-0.15, 0.15), 0.02 + (0.05 if big else -0.03)),
              (r_ * rnd.uniform(0.9, 1.3), r_, r_ * rnd.uniform(0.5, 0.7)), 60 + k, sub=3 if k == 5 else 2, rough=0.34 if big else 0.24, freq=1.25)
        if dry:
            _wet_foot(m, 0.085 if big else 0.05, 0.12, 300 + k)
    for k in range(9):                                                            # cobbles between them
        q = rnd.uniform(0.05, 0.10)
        _blob(m, "t_lichenrock_wet", (rnd.uniform(-0.75, 0.15), rnd.uniform(-2.0, 2.0), -0.01), (q * 1.3, q, q * 0.65), 90 + k, sub=1, rough=0.15, freq=1.2)
    ob = m.finish()
    for poly in ob.data.polygons:
        poly.use_smooth = True
    _box_uv(ob, 1.1)
    return ob


def c_fordstones():
    """Stones along the edge of a ford (B1984: a road ran into plain water and out again), 4.2 m along y and 2 m wide, z = 0 at
    the water. They stand on a bed up to 0.36 m down; some break the surface, most lie just under it."""
    import random
    rnd = random.Random(1122)
    m = Mesh("FordStones")
    for k in range(34):
        big = k < 7
        y = -1.9 + 3.8 * (k + 0.5) / 7 + rnd.uniform(-0.2, 0.2) if big else rnd.uniform(-2.1, 2.1)
        x = rnd.gauss(0.0, 0.25) if big else rnd.gauss(0.1, 0.5)
        top = rnd.uniform(0.03, 0.17) if big else rnd.uniform(-0.20, 0.03)
        hz = (top + 0.40) / 2
        q = hz * (rnd.uniform(1.0, 1.35) if big else rnd.uniform(0.75, 1.25))
        _blob(m, "t_lichenrock" if top > 0.05 else "t_lichenrock_wet", (x, y, top - hz), (q * rnd.uniform(0.95, 1.4), q * rnd.uniform(0.9, 1.25), hz), 500 + k, sub=3 if k < 3 else 2 if k < 16 else 1, rough=0.26, freq=1.3)
        if top > 0.05:
            _wet_foot(m, 0.05, 0.10, 520 + k)
    ob = m.finish()
    for poly in ob.data.polygons:
        poly.use_smooth = True
    _box_uv(ob, 0.9)
    return ob


def c_fordpost():
    """The depth post at a ford (B1984): a weathered post, leaning a little, 1.5 m out of the ground, with a white board on the
    two faces a rider comes toward (+x and -x), marked every 10 cm and with a longer mark every 50."""
    m = Mesh("FordPost")
    m.box("t_timber", (0, 0, 0.52), (0.13, 0.13, 1.96))
    m.box("t_timber", (0, 0, 1.52), (0.17, 0.17, 0.045))
    for sx in (-1, 1):
        m.box("t_white", (sx * 0.072, 0, 0.77), (0.016, 0.115, 1.36))
        for k in range(1, 13):
            long_ = k % 5 == 0
            m.box("g_black", (sx * 0.0815, 0.0 if long_ else -0.026, 0.10 + 0.1 * k), (0.004, 0.113 if long_ else 0.06, 0.022 if long_ else 0.014))
    return m.finish()


def c_lilypads():
    """A drift of water lilies (B1984: the ponds' open water was bare), 3.4 m across, z = 0 at the water. Notched pads lie flat
    on the surface, edge to edge in the middle and apart at the rim, young green ones, old bronze ones and a few yellowing,
    with three white flowers and two buds standing among them. Everything wears one picture (make_lily_tex.py)."""
    import random
    rnd = random.Random(27)
    m = Mesh("LilyPads")
    S = "t_lily"

    def put(pts, uvs):
        vs = [m.bm.verts.new(p_) for p_ in pts]
        f = m.bm.faces.new(vs)
        m._tag([f], S)
        m.own_uv[f] = dict(zip(vs, uvs))
        return f

    pads = []
    for k in range(260):
        if len(pads) >= 27:
            break
        a, d = rnd.uniform(0, math.tau), 1.72 * rnd.random() ** 0.62
        x, y, r = d * math.cos(a), 0.8 * d * math.sin(a), rnd.uniform(0.11, 0.24)
        if any(math.hypot(x - q[0], y - q[1]) < 0.90 * (r + q[2]) for q in pads):
            continue
        pads.append((x, y, r))
        cu, cv = rnd.choices(((0.25, 0.75), (0.75, 0.75), (0.25, 0.25)), (0.60, 0.30, 0.10))[0]
        turn, n, z = rnd.uniform(0, math.tau), 13, 0.004 + 0.0035 * (k % 3)
        lift = rnd.uniform(0.0, 0.02) if rnd.random() < 0.8 else rnd.uniform(0.03, 0.07)            # a few curl up at one side
        ring = lambda q, up: [(x + r * q * math.cos(turn + g) * (1 + 0.03 * math.sin(5 * g + k)), y + r * q * math.sin(turn + g), z + up * (0.35 + 0.65 * math.cos(g - 2.5) ** 2), g) for g in
                              [0.26 + (math.tau - 0.52) * i / n for i in range(n + 1)]]
        inner, outer = ring(0.72, 0.0), ring(1.0, lift)
        uv = lambda q, g: (cu + 0.243 * q * math.cos(g), cv + 0.243 * q * math.sin(g))
        mid = (x + 0.04 * r * math.cos(turn), y + 0.04 * r * math.sin(turn), z)
        for i in range(n):
            put([mid, inner[i][:3], inner[i + 1][:3]], [(cu, cv), uv(0.72, inner[i][3]), uv(0.72, inner[i + 1][3])])
            put([inner[i][:3], outer[i][:3], outer[i + 1][:3], inner[i + 1][:3]], [uv(0.72, inner[i][3]), uv(1, outer[i][3]), uv(1, outer[i + 1][3]), uv(0.72, inner[i + 1][3])])
    for k, open_ in enumerate((1.0, 1.0, 0.85, 0.25, 0.2)):                        # the flowers, then the buds
        a = 1.26 * k + 0.5
        x, y, z = 0.85 * math.cos(a), 0.66 * math.sin(a), 0.03 if open_ > 0.5 else 0.05
        for row, (n, ln, tip) in enumerate(((8, 0.085, 0.35), (7, 0.07, 0.85), (5, 0.05, 1.2)) if open_ > 0.5 else ((5, 0.06, 1.45),)):
            for i in range(n):
                g = math.tau * (i + 0.5 * row) / n + k
                up = tip + (1 - open_) * 0.5
                out, side = Vector((math.cos(g) * math.cos(up), math.sin(g) * math.cos(up), math.sin(up))), Vector((-math.sin(g), math.cos(g), 0))
                o = Vector((x, y, z + 0.004 * row))
                w = 0.30 * ln
                pts = [o + out * 0.008, o + out * ln * 0.55 - side * w, o + out * ln + Vector((0, 0, 0.012)), o + out * ln * 0.55 + side * w]
                put(pts, [(0.72, 0.01), (0.62, 0.26), (0.72, 0.49), (0.82, 0.26)])
        if open_ > 0.5:
            put([(x + 0.018 * math.cos(math.tau * i / 7), y + 0.018 * math.sin(math.tau * i / 7), z + 0.035) for i in range(7)],
                [(0.94 + 0.05 * math.cos(math.tau * i / 7), 0.06 + 0.05 * math.sin(math.tau * i / 7)) for i in range(7)])
    return m.finish()


def c_camptripod():
    """What a drover's fire is for (B1984: the camps' fires had nothing cooking on them): a forged iron tripod 1.55 m high over
    the fire ring, a lidded stew pot on its chain, and a coffee pot, two tin cups and a split-log block beside the stones."""
    m = Mesh("CampTripod")
    top = Vector((0, 0, 1.55))
    for k in range(3):
        a = math.tau * k / 3 + 0.5
        foot = Vector((0.92 * math.cos(a), 0.92 * math.sin(a), -0.04))
        m.beam("t_iron", foot, top + (top - foot).normalized() * 0.09, 0.013)
    m.cyl("t_iron", (0, 0, 1.50), 0.035, 0.05, sides=10)
    for k in range(9):                                                             # the chain, link by link
        z = 1.47 - 0.055 * k
        d = Vector((0.016, 0, 0)) if k % 2 else Vector((0, 0.016, 0))
        m.beam("t_iron", (d.x, d.y, z), (d.x, d.y, z - 0.06), 0.004)
        m.beam("t_iron", (-d.x, -d.y, z), (-d.x, -d.y, z - 0.06), 0.004)
    z0 = 0.72                                                                      # the pot: round belly, rolled lip, lid and bail
    m.lathe("t_iron", [(Vector((0, 0, z0)), 0.07), (Vector((0, 0, z0 + 0.02)), 0.12), (Vector((0, 0, z0 + 0.08)), 0.155), (Vector((0, 0, z0 + 0.14)), 0.16),
                       (Vector((0, 0, z0 + 0.19)), 0.145), (Vector((0, 0, z0 + 0.20)), 0.158), (Vector((0, 0, z0 + 0.215)), 0.15), (Vector((0, 0, z0 + 0.235)), 0.07), (Vector((0, 0, z0 + 0.24)), 0.02)], sides=20, jitter=0.0, tip=True)
    bail = [Vector((0.155 * math.cos(q), 0, z0 + 0.19 + 0.095 * math.sin(q))) for q in [math.pi * i / 8 for i in range(9)]]
    for p_, q_ in zip(bail, bail[1:]):
        m.beam("t_iron", p_, q_, 0.005)
    bx, by = 0.98, -0.62
    m.cyl("t_bark", (bx, by, -0.03), 0.17, 0.33, sides=14, r1=0.16)               # the block
    m.cyl("t_logend", (bx, by, 0.30), 0.157, 0.006, sides=14)
    m.lathe("t_iron", [(Vector((bx, by, 0.306)), 0.075), (Vector((bx, by, 0.33)), 0.078), (Vector((bx, by, 0.44)), 0.052), (Vector((bx, by, 0.465)), 0.054), (Vector((bx, by, 0.48)), 0.02)], sides=16, jitter=0.0, tip=True)
    m.beam("t_iron", (bx + 0.055, by, 0.37), (bx + 0.115, by, 0.45), 0.012)        # spout
    for p_, q_ in (((-0.055, 0.44), (-0.11, 0.43)), ((-0.11, 0.43), (-0.105, 0.35)), ((-0.105, 0.35), (-0.07, 0.34))):
        m.beam("t_iron", (bx + p_[0], by, p_[1]), (bx + q_[0], by, q_[1]), 0.006)
    for cx, cy in ((bx - 0.02, by + 0.115), (bx + 0.10, by - 0.09)):
        m.cyl("t_iron", (cx, cy, 0.306), 0.032, 0.065, sides=12, r1=0.036)
    return m.finish()


def c_pondlog():
    """An old tree that fell into a pond (B1984), 6 m along x, its root end up the bank at +x and its top under the water, z = 0
    at the waterline: bark gone in strips and the wood silver above the water, broken limbs, moss where it stays damp."""
    import random
    rnd = random.Random(61)
    m = Mesh("PondLog")
    a, b = Vector((1.9, 0, 0.40)), Vector((-4.1, 0.25, -0.38))
    _log(m, a, b, 0.24, seed=6, mat="t_driftwood", sides=13, taper=0.62, wander=0.12, ends=False, rough=0.09)
    d = (b - a).normalized()
    for t, az, ln, r in ((0.22, 0.6, 0.55, 0.055), (0.38, -0.9, 0.95, 0.06), (0.47, 0.35, 1.25, 0.065), (0.60, -0.3, 0.8, 0.05), (0.72, 0.9, 0.9, 0.045)):
        c = a.lerp(b, t)
        out = (d * 0.55 + Vector((0, math.sin(az), math.cos(az)))).normalized()
        mid = c + out * ln * 0.55
        tip = mid + (out + Vector((0.1, 0.25 * math.sin(7 * t), -0.15))).normalized() * ln * 0.45
        m.beam("t_driftwood", c, mid, r)
        m.beam("t_driftwood", mid, tip, r * 0.6)
    for k in range(9):                                                            # the torn root plate at the top of the bank
        g = math.tau * k / 9 + rnd.uniform(-0.2, 0.2)
        out = (-d * rnd.uniform(0.2, 0.7) + Vector((0, math.cos(g), math.sin(g)))).normalized()
        m.beam("t_driftwood", a + d * 0.1, a + out * rnd.uniform(0.35, 0.62), rnd.uniform(0.035, 0.07))
    for k in range(7):
        t = rnd.uniform(0.08, 0.55)
        c, r = a.lerp(b, t), 0.24 * (1 - 0.38 * t)
        g = math.pi / 2 + rnd.gauss(0, 0.5)
        _blob(m, "t_moss", c + Vector((0, math.cos(g) * r * 0.85, math.sin(g) * r * 0.85)), (rnd.uniform(0.15, 0.38), rnd.uniform(0.08, 0.13), 0.06), 90 + k, sub=2, rough=0.35, freq=2.6)
    return m.finish()


def c_bankgravel():
    """A gravel bar at a river's edge (B1984, build 3766: Fern River met its bank in one ruled line), 3.4 m along y, z = 0 at the
    water, on a bank that rises 28 cm a meter toward +x. Cobbles lie in drifts that thin out at both ends, big ones apart, small
    ones by the dozen, half sunk, wet up to a hand above the water, with a few sticks the river left along its high mark."""
    import random
    rnd = random.Random(1984)
    m = Mesh("BankGravel")
    for k in range(84):
        y = max(-1.8, min(1.8, rnd.gauss(-0.4 if k % 3 else 0.9, 0.8)))
        edge = 0.9 * math.sin(y * 1.5 + 0.6) * 0.35                                  # the drift's own line wanders
        x = edge + rnd.gauss(0.22, 0.44) * (1 - 0.14 * abs(y))
        q = rnd.uniform(0.13, 0.22) if k < 6 else rnd.uniform(0.07, 0.14) if k < 30 else rnd.uniform(0.035, 0.07)
        wet = x < 0.32 + rnd.uniform(-0.12, 0.1)
        _blob(m, "t_lichenrock_wet" if wet else "t_lichenrock", (x, y, 0.28 * x + q * 0.06), (q * rnd.uniform(1.0, 1.45), q * rnd.uniform(0.8, 1.2), q * rnd.uniform(0.5, 0.75)),
              200 + k, sub=3 if k < 6 else 2 if k < 30 else 1, rough=0.24, freq=1.2)
        if k < 6 and not wet:
            _wet_foot(m, 0.28 * x + q * 0.04, 0.2, 300 + k)                       # damp where it sits in the gravel
    for k in range(2):                                                            # drift sticks at the high mark, lying along the bank
        y, x = rnd.uniform(-1.3, 1.3), rnd.uniform(0.75, 1.15)
        a, ln, rr = rnd.uniform(-0.45, 0.45), rnd.uniform(0.35, 0.8), rnd.uniform(0.009, 0.017)
        d = Vector((math.sin(a), math.cos(a), 0.28 * math.sin(a)))
        c = Vector((x, y, 0.28 * x + rr))
        bend = Vector((0.05, 0, 0.03)) * ln
        rings = [[m.bm.verts.new(c + d * ln * t + bend * (1 - 4 * t * t) + Vector((w * math.cos(math.tau * j / 4), 0, w * math.sin(math.tau * j / 4)))) for j in range(4)]
                 for t, w in ((-0.5, rr), (0.0, rr * 0.85), (0.5, rr * 0.3))]
        m._tag([m.bm.faces.new((a_[j], a_[(j + 1) % 4], b_[(j + 1) % 4], b_[j])) for a_, b_ in zip(rings, rings[1:]) for j in range(4)], "c_driftwood")
    ob = m.finish()
    for poly in ob.data.polygons:
        poly.use_smooth = True
    _box_uv(ob, 0.8)
    return ob


def c_pologoal():
    """A polo goal post: a tall padded post in the club's colors, 3 m; place two, 7.3 m apart."""
    m = Mesh("PoloGoal")
    m.cyl("t_white", (0, 0, 0), 0.16, 3.0, sides=28)
    for k in range(3):
        m.cyl("t_red", (0, 0, 0.5 + 0.9 * k), 0.163, 0.35, sides=28)
    m.cyl("t_white", (0, 0, 3.0), 0.165, 0.07, sides=28, r1=0.11)
    # B1984: a weighted base the padded post stands in, a thin staff on top and a club pennant
    m.cyl("t_wood", (0, 0, 0), 0.3, 0.1, sides=24, r1=0.24)
    m.cyl("t_white", (0, 0, 3.08), 0.02, 0.75, sides=6)
    at = lambda u, v: (0.02 + 0.40 * u, 0.035 * math.sin(u * 7.0 + v * 1.2) * u ** 0.5, 3.79 - 0.26 * v - 0.11 * u * u - 0.025 * math.sin(u * 7.0))      # cloth, lifting and sagging in a light wind: a board stood there (build 3770)
    for a in range(8):
        for b in range(5):
            quad = [at(a / 8, b / 5), at((a + 1) / 8, b / 5), at((a + 1) / 8, (b + 1) / 5), at(a / 8, (b + 1) / 5)]
            m.poly("t_white" if b == 2 else "t_red", quad)
            m.poly("t_white" if b == 2 else "t_red", [(x, y + 0.003, z) for x, y, z in reversed(quad)])
    for k in range(9):                                                        # the pad's cover is laced up one side, with a strap above and below each band
        m.beam("t_rope", (-0.02, -0.166, 0.36 + 0.3 * k), (0.02, -0.166, 0.44 + 0.3 * k), 0.008)
    for z in (0.31, 1.40, 2.30, 2.96):
        m.cyl("t_wood", (0, 0, z), 0.166, 0.025, sides=28)
    return m.finish()


def c_pololines():
    """The polo field's chalk: back lines, the center line with its T, and the 30, 40 and 60 yard lines from each end,
    for a field 98 m wide with its goals 240 m apart (B1984: the field was an unmarked lawn; then the lines were hard white bars:
    chalk from a line marker runs uneven in width, thin here and there, scuffed out where the ponies cross). 3 cm over flat ground."""
    m = Mesh("PoloLines")
    import random
    rnd = random.Random(1118)

    def line(ax, ay, bx, by):
        n = max(2, int(math.hypot(bx - ax, by - ay) / 0.8))
        ux, uy = (bx - ax) / math.hypot(bx - ax, by - ay), (by - ay) / math.hypot(bx - ax, by - ay)
        w, rows = 0.085, []
        for k in range(n + 1):
            w = min(0.11, max(0.045, w + rnd.uniform(-0.022, 0.022)))
            e = rnd.uniform(-0.012, 0.012)
            x, y = ax + (bx - ax) * k / n, ay + (by - ay) * k / n
            rows.append(((x - uy * (w + e), y + ux * (w + e), 0.035), (x + uy * (w - e), y - ux * (w - e), 0.035)))
        for (a, b), (c, d) in zip(rows, rows[1:]):
            if rnd.random() > 0.05:
                m.poly("t_chalk", [b, d, c, a])
    for y in (0.0, 120.0, -120.0, 92.6, -92.6, 83.4, -83.4, 65.1, -65.1):
        line(-49.0, y, 49.0, y)
    line(0, -3.0, 0, 3.0)
    for sx in (-49.0, 49.0):
        line(sx, -120.1, sx, 120.1)
    return m.finish()


def c_poloscore():
    """The polo field's scoreboard: a green board on two posts, 4.2 m wide, with white frames for the two scores and the
    chukker, painted on both faces, and a rack of six mallets at its foot (B1984). Its faces look along x."""
    m = Mesh("PoloScore")
    for y in (-2.0, 2.0):
        m.box("t_wood", (0, y, 1.75), (0.16, 0.16, 3.5))
    m.box("t_green", (0, 0, 2.5), (0.08, 4.2, 1.6))
    m.box("t_wood", (0, 0, 3.36), (0.3, 4.5, 0.08))                      # a little roof
    for sx in (-1, 1):
        for y, w in ((-1.35, 0.9), (0.0, 0.5), (1.35, 0.9)):
            m.box("t_white", (sx * 0.045, y, 2.45), (0.02, w, 0.9))
            m.box("t_green", (sx * 0.05, y, 2.45), (0.02, w - 0.14, 0.76))
        m.box("t_white", (sx * 0.045, 0, 3.12), (0.02, 3.6, 0.1))
    # mallet rack: a low rail with six mallets leaning on it
    for y in (-1.2, 1.2):
        m.box("t_wood", (0.9, y, 0.45), (0.08, 0.08, 0.9))
    m.box("t_wood", (0.9, 0, 0.88), (0.08, 2.6, 0.06))
    for k in range(6):
        y = -1.0 + 0.4 * k
        m.cyl("t_wood", (1.18, y, 0.0), 0.014, 1.3, sides=6, rot=Matrix.Rotation(-0.3, 4, "Y"))
        m.box("t_wood", (1.18, y, 0.03), (0.05, 0.22, 0.05))
    return m.finish()


def c_reeds():
    """A bed of reeds and cattails for a pond's edge, about 1.6 m across: fifty long narrow blades in tufts, 1.0-2.0 m, arching out
    every way, and six cattails with brown velvet heads (Willowmere's mere, B1201; curved blades B1984)."""
    import random
    rnd = random.Random(1201)
    m = Mesh("Reeds")
    tufts = [(rnd.uniform(0, 2 * math.pi), 0.62 * math.sqrt(rnd.random())) for _ in range(8)]         # they come up in tufts, not evenly
    for k in range(50):
        ta, tr = tufts[k % 8]
        px, py = tr * math.cos(ta) + rnd.gauss(0, 0.07), tr * math.sin(ta) + rnd.gauss(0, 0.07)
        a, rr = math.atan2(py, px), math.hypot(px, py)
        dry = k % 11 == 5
        _reed_blade(m, "t_dunegrass" if dry else "t_reed", rr * math.cos(a), rr * math.sin(a),
                    rnd.uniform(0.6, 1.0) if dry else rnd.uniform(1.0, 2.0), rnd.uniform(0.018, 0.03), a + rnd.uniform(-1.2, 1.2),
                    0.03 + 0.16 * rr * rnd.uniform(0.3, 1.6), rnd.uniform(0.8, 1.6) if dry else rnd.uniform(0.1, 0.8), rnd.uniform(-0.8, 0.8))
    for k in range(6):
        a = rnd.uniform(0, 2 * math.pi); rr = rnd.uniform(0.1, 0.6)
        _cattail(m, rr * math.cos(a), rr * math.sin(a), rnd.uniform(1.25, 1.75), rnd.uniform(-0.1, 0.1), rnd.uniform(-0.1, 0.1), stalk="t_reed")
    return m.finish()


BANK_SLOPE = 0.25                                                             # how the river banks rise from the waterline (measured, all along Fern River)


def c_reedbed():
    """A stretch of river bank grown over with reeds, 7 m along x, z = 0 at the waterline and +y the bank's side (B1984):
    Fern River ran between bare lawns like a canal. Reeds stand in tufts out in the shallows, cattails among them, low
    sedge behind them on the bank."""
    import random
    rnd = random.Random(1985)
    m = Mesh("ReedBed")
    tufts = [(-3.3 + 6.6 * (k + rnd.uniform(0.1, 0.9)) / 15, rnd.uniform(-0.75, 0.3)) for k in range(15)]
    for k in range(160):
        tx, ty = tufts[k % 15]
        px, py = tx + rnd.gauss(0, 0.17), ty + rnd.gauss(0, 0.12)
        dry = k % 9 == 4
        end = 1.0 - 0.45 * (abs(px) / 3.5) ** 2                                   # lower toward both ends, so the bed tails off
        _reed_blade(m, "t_dunegrass" if dry else "t_reed", px, py, (rnd.uniform(0.6, 1.0) if dry else rnd.uniform(1.0, 2.0)) * end, rnd.uniform(0.028, 0.046),
                    rnd.uniform(0, 2 * math.pi), rnd.uniform(0.02, 0.2), rnd.uniform(0.8, 1.6) if dry else rnd.uniform(0.1, 0.8), rnd.uniform(-0.8, 0.8), segs=3, z=BANK_SLOPE * py)
    for k in range(9):
        tx, ty = tufts[(k * 4) % 15]
        _cattail(m, tx + rnd.gauss(0, 0.15), ty + rnd.gauss(0, 0.1), rnd.uniform(1.2, 1.8) + BANK_SLOPE * ty, rnd.uniform(-0.12, 0.12), rnd.uniform(-0.1, 0.1), stalk="t_reed")
    for k in range(60):                                                           # sedge on the bank: short, fine and well bent over
        px, py = -3.4 + 6.8 * rnd.random(), rnd.uniform(0.35, 1.25)
        _reed_blade(m, "t_dunegrass" if k % 6 == 0 else "t_reed", px, py, rnd.uniform(0.35, 0.7), rnd.uniform(0.012, 0.02), rnd.uniform(0, 2 * math.pi),
                    rnd.uniform(0.15, 0.5), rnd.uniform(0.7, 1.5), segs=2, z=BANK_SLOPE * py)
    return m.finish()


def c_bankwillowbare():
    """The same willow bush in snow country: no leaves, a haze of thin bare twigs (B1984: leafy green willows stood in deep snow)."""
    return c_bankwillow(bare=True)


def c_bankwillow(bare=False):
    """A willow bush for a river bank, about 2.9 m high and 3.8 m across: thin stems from one foot, arching out every way,
    with leafy twigs hanging and standing off them (B1984). The twigs are cut-out cards (t_willowleaf, make_willow_tex.py)
    that take the light of the whole bush, not of each flat card: single leaves cut from sheets read as a few big dark
    blades (build 3770), and took four times the triangles."""
    import random
    rnd = random.Random(1986)
    bm = bmesh.new()
    uv, soft = bm.loops.layers.uv.new("UVMap"), bm.verts.layers.float_vector.new("soft")
    mid = Vector((0, 0, 0.75))

    def light(p):
        """The bush's own round side at p, a little toward the sky."""
        n = Vector(((p.x - mid.x) / 1.9, (p.y - mid.y) / 1.9, (p.z - mid.z) / 1.7))
        return (n.normalized() + Vector((0, 0, 0.45))).normalized()

    def twig(p, d, ln, w, droop, mat=1):
        """A card hanging from p in the direction d, in two lengths, the second bent down; its picture starts at p."""
        if bare:                                                                  # a thin twig in place of the leaves
            o, e = d.orthogonal().normalized(), (d + Vector((0, 0, 0.35))).normalized()
            foot = [bm.verts.new(p + (Matrix.Rotation(h, 3, d) @ o) * 0.006) for h in (0, 2.0944, 4.18879)]
            top = bm.verts.new(p + e * ln * rnd.uniform(0.7, 1.1))
            for v in foot:
                v[soft] = (v.co - p).normalized()
            top[soft] = e
            for h in range(3):
                f = bm.faces.new((foot[h], foot[(h + 1) % 3], top))
                f.material_index, f.smooth = 0, True
                for l, c in zip(f.loops, ((h / 3, 0), ((h + 1) / 3, 0), (h / 3, 0.5))):
                    l[uv].uv = c
            return
        x = d.cross(Vector((rnd.uniform(-1, 1), rnd.uniform(-1, 1), rnd.uniform(-0.3, 1.0))))
        x = (x if x.length > 1e-3 else d.orthogonal()).normalized() * w * 0.5
        u0, flip = rnd.randrange(4) * 0.25, rnd.random() < 0.5
        ua, ub = (u0 + 0.246, u0 + 0.004) if flip else (u0 + 0.004, u0 + 0.246)
        rows, q, e = [], p, d
        for k in range(3):
            if q.z < 0.03:
                q = Vector((q.x, q.y, 0.03))
            rows.append([bm.verts.new(q - x), bm.verts.new(q + x)])
            for v in rows[-1]:
                v[soft] = light(v.co)
            q = q + e * ln * 0.5
            e = (e + Vector((0, 0, -droop))).normalized()
        for k in range(2):
            f = bm.faces.new((rows[k][0], rows[k][1], rows[k + 1][1], rows[k + 1][0]))
            f.material_index, f.smooth = mat, True
            for l, c in zip(f.loops, ((ua, 1 - k * 0.5), (ub, 1 - k * 0.5), (ub, 0.5 - k * 0.5), (ua, 0.5 - k * 0.5))):
                l[uv].uv = c

    stems = 30
    for k in range(stems):
        a = 2.39996 * k + rnd.uniform(-0.25, 0.25)
        t_ = ((k + 0.5) / stems) ** 0.75                                           # 0 upright in the middle, 1 low at the edge
        up, ln = 1.5 - 0.62 * t_, rnd.uniform(2.0, 2.7) * (1.0 - 0.18 * t_)
        d = Vector((math.cos(a), math.sin(a), 0))
        side = Vector((-math.sin(a), math.cos(a), 0))
        p = d * 0.22 * t_ + Vector((0, 0, -0.1))
        ring, n = None, 5
        for j in range(n + 1):
            u = j / n
            el = up - (0.3 + 0.75 * t_) * u ** 1.5
            dr = d * math.cos(el) + Vector((0, 0, math.sin(el)))
            o1 = dr.cross(side).normalized()
            r_ = 0.017 * (1 - 0.8 * u)
            now = [bm.verts.new(p + (side * math.cos(h) + o1 * math.sin(h)) * r_) for h in (0, 2.0944, 4.18879)]
            for v in now:
                v[soft] = (v.co - p).normalized()
            if ring:
                for h in range(3):
                    f = bm.faces.new((ring[h], ring[(h + 1) % 3], now[(h + 1) % 3], now[h]))
                    f.material_index, f.smooth = 0, True
                    for l, c in zip(f.loops, ((h / 3, u - 0.2), ((h + 1) / 3, u - 0.2), ((h + 1) / 3, u), (h / 3, u))):
                        l[uv].uv = c
            ring = now
            if j:
                for h in range(3 if u < 0.5 else 4):                               # twigs off both sides, more toward the tip
                    sgn = 1 if h % 2 else -1
                    out = (dr * rnd.uniform(0.5, 1.1) + side * sgn * rnd.uniform(0.25, 0.9) + Vector((0, 0, rnd.uniform(-0.5, 0.3)))).normalized()
                    twig(p - dr * rnd.uniform(0, ln / n), out, rnd.uniform(0.5, 0.84), rnd.uniform(0.21, 0.3), rnd.uniform(0.2, 0.7))
                if j == n:
                    twig(p - dr * 0.05, dr, rnd.uniform(0.45, 0.7), 0.23, 0.5)     # the stem runs out in leaves
            p = p + dr * (ln / n)
    order = [v[soft].copy() for v in bm.verts]
    bm.verts.layers.float_vector.remove(soft)
    name = "BankWillowBare" if bare else "BankWillow"
    me = bpy.data.meshes.new(name)
    bm.to_mesh(me)
    bm.free()
    for mat in ("t_bark",) if bare else ("t_bark", "t_willowleaf"):
        me.materials.append(bpy.data.materials.get(mat) or bpy.data.materials.new(mat))
    me.normals_split_custom_set([order[l.vertex_index] for l in me.loops])
    ob = bpy.data.objects.new(name, me)
    bpy.context.scene.collection.objects.link(ob)
    return ob


def c_reedswinter():
    """Last summer's reeds standing dead in a frozen shore, about 1.6 m across (B1984: the pond in the snow had green ones): straw
    blades, many snapped and hanging, and a few cattails gone to seed on dry stalks, with a collar of snow at their foot."""
    import random
    rnd = random.Random(1202)
    m = Mesh("ReedsWinter")
    tufts = [(rnd.uniform(0, 2 * math.pi), 0.62 * math.sqrt(rnd.random())) for _ in range(8)]
    for k in range(46):
        ta, tr = tufts[k % 8]
        px, py = tr * math.cos(ta) + rnd.gauss(0, 0.07), tr * math.sin(ta) + rnd.gauss(0, 0.07)
        broken = k % 3 == 0
        _reed_blade(m, "t_reed_dead", px, py, rnd.uniform(0.5, 0.95) if broken else rnd.uniform(0.8, 1.6), rnd.uniform(0.014, 0.024),
                    rnd.uniform(0, 2 * math.pi), rnd.uniform(0.05, 0.3), rnd.uniform(1.3, 2.3) if broken else rnd.uniform(0.1, 0.9), rnd.uniform(-0.8, 0.8))
    for k in range(5):
        a, rr = rnd.uniform(0, 2 * math.pi), rnd.uniform(0.1, 0.6)
        _cattail(m, rr * math.cos(a), rr * math.sin(a), rnd.uniform(1.1, 1.6), rnd.uniform(-0.2, 0.2), rnd.uniform(-0.2, 0.2), stalk="t_reed_dead")
    for k, (ta, tr) in enumerate(tufts):
        _blob(m, "t_snow", (tr * math.cos(ta), tr * math.sin(ta), 0.0), (0.24, 0.2, 0.07), 1202 + k, sub=2, rough=0.25, freq=2.0)
    return m.finish()


def c_snowmeltice():
    """The ice along Snowmelt Pond's shore (B1984: a blue summer pond lay in deep snow): a thin shelf that follows the water's
    own edge, 1 to 4 m wide and broken toward the open water, snow blown onto its back, and floes that have come loose.
    The origin is the middle of the pond at the water's surface. Cut from props.json and height.bin: rebuild it if that pond changes."""
    import json as _json
    from mathutils import noise
    import random
    rnd = random.Random(1203)
    import zlib
    import numpy as np
    data = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "Assets", "World", "Data")
    with open(os.path.join(data, "props.json"), encoding="utf-8") as fh:
        rivers = _json.load(fh)["rivers"]
    with open(os.path.join(data, "height.bin"), "rb") as fh:
        H = (np.cumsum(np.frombuffer(zlib.decompress(fh.read()), "<u2").reshape(3841, 3841).astype(np.int64), axis=1) & 0xFFFF) / 65535.0 * 700.0 - 60.0
    cx, cz = SNOWMELT
    water = next(r["flat"][1] for r in rivers if len(r["flat"]) < 240 and math.hypot(r["flat"][len(r["flat"]) // 8 * 4] - cx, r["flat"][len(r["flat"]) // 8 * 4 + 2] - cz) < 9)

    def ground(x, z):
        fx, fz = (x + 4500) / 2.34375, (z + 4500) / 2.34375
        i, j = int(fz), int(fx)
        u, v = fx - j, fz - i
        return float((H[i, j] * (1 - u) + H[i, j + 1] * u) * (1 - v) + (H[i + 1, j] * (1 - u) + H[i + 1, j + 1] * u) * v)

    def shore(a):
        """How far the water's edge is from the middle, in the direction a (Unity x and z): where the ground comes up through it."""
        r = 3.0
        while r < 45 and ground(cx + r * math.cos(a), cz + r * math.sin(a)) < water:
            r += 0.1
        return r

    m = Mesh("SnowmeltIce")
    N, TOP = 220, 0.035
    rows = []
    for i in range(N):
        a = math.tau * i / N
        u = Vector((math.cos(a), math.sin(a), 0))
        out = shore(a) + 1.2                                                      # its back is under the snow of the bank
        wide = 3.4 + 1.9 * noise.noise(u * 2.3 + Vector((5, 1, 0))) + 0.9 * noise.noise(u * 9.0) + 0.5 * noise.noise(u * 27.0)
        inner = out - 1.2 - max(0.6, wide)
        snow = inner + (out - inner) * (0.45 + 0.35 * noise.noise(u * 6.0 + Vector((0, 9, 3))))
        at = lambda r, z: m.bm.verts.new((-r * math.cos(a), -r * math.sin(a), z))      # Blender x = -Unity x, y = -z
        rows.append([at(inner + 0.02, -0.03), at(inner, TOP), at(snow, TOP), at(snow + 0.35, TOP + 0.03), at(out, TOP + 0.05)])
    for i in range(N):
        a, b = rows[i], rows[(i + 1) % N]
        for k in range(4):
            fc = m.bm.faces.new((a[k], a[k + 1], b[k + 1], b[k]))
            if k and fc.normal.z < 0 or not k:
                fc.normal_update()
            if k and fc.normal.z < 0:
                fc.normal_flip()
            m._tag([fc], "t_lake_ice" if k < 2 else "t_snow")
    for k in range(13):                                                           # floes
        a = rnd.uniform(0, math.tau)
        r = (shore(a) - 4.5) * rnd.uniform(0.45, 1.0)
        c, size, q = (-r * math.cos(a), -r * math.sin(a)), rnd.uniform(0.35, 1.3), rnd.randint(5, 8)
        ring = [(c[0] + size * rnd.uniform(0.7, 1.1) * math.cos(math.tau * j / q), c[1] + size * rnd.uniform(0.6, 1.0) * math.sin(math.tau * j / q)) for j in range(q)]
        top = [m.bm.verts.new((x, y, TOP - 0.008)) for x, y in ring]
        low = [m.bm.verts.new((x, y, -0.05)) for x, y in ring]
        m._tag([m.bm.faces.new(top)] + [m.bm.faces.new((low[j], low[(j + 1) % q], top[(j + 1) % q], top[j])) for j in range(q)], "t_lake_ice")
    return m.finish()


SNOWMELT = (2573.0, -3386.0)


def c_reedbelt():
    """A stretch of reed bed for a marsh shore (B1984: the marshes' pools were cut out of plain lawn): about 4.4 m along the
    waterline and 1.8 m deep, green blades in tufts with dry straw among them and a few cattails, and a light copy for
    farther off. Laid along the shore by reed_shores.py."""
    import random
    out = []
    for name, tufts_n, per, segs, wide, heads in (("ReedBelt", 20, 11, 2, 1.3, 7), ("ReedBelt_Far", 20, 4, 1, 3.6, 0)):
        rnd = random.Random(1984)
        m = Mesh(name)
        for k in range(tufts_n):
            tx, ty = 2.0 * (2 * (k + rnd.random()) / tufts_n - 1), 0.72 * rnd.uniform(-1, 1) * (1 - 0.35 * abs(2 * k / tufts_n - 1))
            tall = rnd.uniform(0.78, 1.12)
            tone = rnd.random()
            for q in range(per):
                px, py = tx + rnd.gauss(0, 0.17), ty + rnd.gauss(0, 0.15)
                dry = tone > 0.66 or q % 4 == 3
                _reed_blade(m, "t_dunegrass" if dry else "t_reed", px, py, tall * (rnd.uniform(0.9, 1.5) if dry else rnd.uniform(1.15, 2.0)),
                            rnd.uniform(0.02, 0.032) * wide, rnd.uniform(0, 2 * math.pi), rnd.uniform(0.02, 0.2), rnd.uniform(0.15, 0.95), rnd.uniform(-0.8, 0.8), segs=segs)
        for k in range(heads):
            _cattail(m, rnd.uniform(-1.8, 1.8), rnd.uniform(-0.5, 0.5), rnd.uniform(1.3, 1.9), rnd.uniform(-0.12, 0.12), rnd.uniform(-0.12, 0.12))
        out.append(m.finish())
    return out


def c_picnictable():
    """A long trestle table in weathered boards with a bench down each side (B1984: Picnic Meadow had no table). The benches
    are objects of their own, named as benches, so each gets its own collider and the Sit button."""
    import random
    rnd = random.Random(700)
    m = Mesh("PicnicTable")
    for k in range(5):                                                            # the top: five boards, ends not quite in line
        m.box("t_wood_old", (rnd.uniform(-0.015, 0.015), -0.31 + 0.155 * k, 0.735), (1.9, 0.145, 0.036), rot=(0, 0, rnd.uniform(-0.004, 0.004)))
    for x in (-0.66, 0.66):
        m.box("t_timber", (x, 0, 0.69), (0.08, 0.72, 0.055))                      # a cleat under the boards
        for sy in (-1, 1):                                                        # crossed legs
            m.beam("t_timber", (x + 0.035 * sy, -0.3 * sy, 0.0), (x + 0.035 * sy, 0.3 * sy, 0.68), 0.07, 0.07)
    m.beam("t_timber", (-0.66, 0, 0.34), (0.66, 0, 0.34), 0.06, 0.08)             # the stretcher where the legs cross
    out = [m.finish()]
    for name, sy in (("PicnicBenchA", -1), ("PicnicBenchB", 1)):
        b = Mesh(name)
        for k in range(2):
            b.box("t_wood_old", (rnd.uniform(-0.01, 0.01), sy * (0.66 + 0.145 * k), 0.435), (1.8, 0.135, 0.036))
        for x in (-0.62, 0.62):
            b.box("t_timber", (x, sy * 0.732, 0.39), (0.07, 0.27, 0.05))
            for q in (-1, 1):
                b.beam("t_timber", (x, sy * 0.732 + q * 0.12, 0.0), (x, sy * 0.732 + q * 0.07, 0.38), 0.055, 0.055)
        b.beam("t_timber", (-0.62, sy * 0.732, 0.18), (0.62, sy * 0.732, 0.18), 0.045, 0.05)
        out.append(b.finish())
    return out


def c_picnicspread():
    """A picnic laid out on the grass: a checked blanket lying in soft folds, a wicker basket
    with its lid open, a loaf, plates, apples, a jug and two cups (B1984)."""
    import random
    from mathutils import noise
    rnd = random.Random(935)
    m = Mesh("PicnicSpread")
    nx, ny, w, h = 24, 20, 2.1, 1.75

    def at(i, j):
        x, y = -w / 2 + w * i / nx, -h / 2 + h * j / ny
        e = min(1.0, min(w / 2 - abs(x), h / 2 - abs(y)) / 0.22)                  # the cloth lies down to the ground at its edges
        z = 0.01 + e * (0.026 + 0.022 * noise.noise(Vector((x * 2.3, y * 2.3, 4.0))) + 0.012 * noise.noise(Vector((x * 6.0, y * 6.0, 9.0))))
        return Vector((x + 0.02 * noise.noise(Vector((y * 3, 1.0, 0))), y + 0.02 * noise.noise(Vector((x * 3, 7.0, 0))), max(0.008, z)))

    grid = [[m.bm.verts.new(at(i, j)) for j in range(ny + 1)] for i in range(nx + 1)]
    for i in range(nx):
        for j in range(ny):
            a, b = i % 2, j % 2
            m._tag([m.bm.faces.new((grid[i][j], grid[i + 1][j], grid[i + 1][j + 1], grid[i][j + 1]))], "t_red" if a and b else "t_canvas" if not a and not b else "t_gingham")
    for i in range(nx):                                                           # the edge, turned down into the grass
        for j, o in ((0, -1), (ny, 1)):
            p, q = grid[i][j].co, grid[i + 1][j].co
            m.poly("t_red", [p, q, Vector((q.x, q.y + 0.01 * o, -0.02)), Vector((p.x, p.y + 0.01 * o, -0.02))][::o])
    for j in range(ny):
        for i, o in ((0, -1), (nx, 1)):
            p, q = grid[i][j].co, grid[i][j + 1].co
            m.poly("t_red", [p, q, Vector((q.x + 0.01 * o, q.y, -0.02)), Vector((p.x + 0.01 * o, p.y, -0.02))][::-o])
    bx, by, bz = -0.55, 0.38, 0.05                                                # the basket: rings of cane round upright stakes
    for k in range(9):
        r = 1.0 + 0.012 * k + (0.012 if k % 2 else 0)
        for a in range(20):
            p0, p1 = (Vector((bx + 0.25 * r * math.cos(t), by + 0.17 * r * math.sin(t), bz + 0.012 + 0.022 * k)) for t in (math.tau * a / 20, math.tau * (a + 1) / 20))
            m.beam("g_tan" if (a + k) % 2 else "t_rope", p0, p1, 0.016, 0.021)
    m.cyl("g_tan", (bx, by, bz), 0.165, 0.02, sides=16)
    for k in range(9):                                                            # the lid, leaning open on the back rim
        m.beam("g_tan" if k % 2 else "t_rope", (bx - 0.24 + 0.06 * k, by + 0.19, bz + 0.2), (bx - 0.24 + 0.06 * k, by + 0.3, bz + 0.46), 0.056, 0.016)
    for k in range(12):                                                           # the handle
        a0, a1 = math.pi * k / 12, math.pi * (k + 1) / 12
        m.beam("t_rope", (bx + 0.27 * math.cos(a0), by, bz + 0.2 + 0.2 * math.sin(a0)), (bx + 0.27 * math.cos(a1), by, bz + 0.2 + 0.2 * math.sin(a1)), 0.018, 0.026)
    _blob(m, "t_canvas", (bx + 0.05, by - 0.02, bz + 0.2), (0.17, 0.11, 0.05), 11, sub=3, rough=0.3, freq=3.0)      # a napkin over what is left in it
    _blob(m, "t_crust", (0.1, 0.42, 0.11), (0.17, 0.075, 0.062), 5, sub=3, rough=0.07, freq=2.0)                    # a loaf on a board
    m.box("t_wood", (0.1, 0.42, 0.055), (0.46, 0.24, 0.02), rot=(0, 0, 0.2))
    for x, y in ((-0.35, -0.42), (0.45, -0.38), (0.62, 0.3)):                      # plates
        m.cyl("t_white", (x, y, 0.045), 0.085, 0.012, sides=20, r1=0.125)
    for k, (x, y) in enumerate(((-0.02, -0.05), (0.08, -0.11), (0.03, 0.05), (0.46, -0.37))):                        # apples
        _blob(m, "t_red" if k % 3 else "t_green", (x, y, 0.085 if k < 3 else 0.1), (0.04, 0.04, 0.036), 20 + k, sub=2, rough=0.06, freq=3.0)
    m.cyl("g_clay", (0.32, 0.12, 0.04), 0.06, 0.12, sides=14, r1=0.075)            # a stone jug
    m.cyl("g_clay", (0.32, 0.12, 0.16), 0.075, 0.07, sides=14, r1=0.035)
    m.cyl("g_clay", (0.32, 0.12, 0.23), 0.035, 0.05, sides=12, r1=0.042)
    for x, y in ((0.5, 0.02), (-0.15, -0.5)):
        m.cyl("t_white", (x, y, 0.04), 0.032, 0.085, sides=12, r1=0.038)
    return m.finish(recalc=False)


def c_canyongrass():
    """A tuft of dry bunch grass for the red rock country, about 0.6 m: fine blades that arch out from one crown, straw
    with a little gray-green at the heart, and a few thin seed stalks (B1984; laid by canyon_plants.py)."""
    import random
    rnd = random.Random(3763)
    m = Mesh("CanyonGrass")
    for k in range(46):
        a = rnd.uniform(0, 2 * math.pi)
        r = 0.11 * math.sqrt(rnd.random())
        green = r < 0.055 or k % 5 == 0
        _reed_blade(m, "t_dunegrass" if green else "t_bunchgrass", r * math.cos(a), r * math.sin(a), rnd.uniform(0.38, 0.72), rnd.uniform(0.008, 0.014),
                    a + rnd.uniform(-0.6, 0.6), 0.10 + 2.2 * r, rnd.uniform(0.5, 1.5), rnd.uniform(-0.6, 0.6), segs=2)
    for k in range(6):
        a = rnd.uniform(0, 2 * math.pi)
        _reed_blade(m, "t_bunchgrass", 0.04 * math.cos(a), 0.04 * math.sin(a), rnd.uniform(0.75, 1.0), 0.007, a, 0.12, 0.35, 0.0, segs=2)
    return m.finish()


def _bale(m, c, rot, seed, L=1.0, W=0.47, H=0.37):
    """One small square bale: a packed block with soft corners, its long sides swelling between two sunk twines, and
    stalks standing out of it, most at the cut ends. `c` is the middle of its underside, `rot` its turn and its tilt."""
    import random
    from mathutils import noise, Matrix
    rnd = random.Random(seed)
    M = Matrix.Translation(Vector(c)) @ Matrix.Rotation(rot[0], 4, 'Z') @ Matrix.Rotation(rot[1], 4, 'Y')
    hx, hy, hz, r = L / 2, W / 2, H / 2, 0.05
    nx, ny, nz = 10, 4, 3
    cache = {}

    def vert(i, j, k):
        if (i, j, k) not in cache:
            p = Vector((-hx + L * i / nx, -hy + W * j / ny, -hz + H * k / nz))
            q = Vector((max(-hx + r, min(hx - r, p.x)), max(-hy + r, min(hy - r, p.y)), max(-hz + r, min(hz - r, p.z))))
            d = p - q
            d = q + (d.normalized() * r if d.length > 1e-6 else d)
            t = min(abs(d.x - 0.22 * L), abs(d.x + 0.22 * L))                       # how far from a twine
            sw = 0.018 * min(1.0, t / 0.09) - 0.008 if abs(d.x) < hx - 0.02 else -0.012
            n = noise.noise(Vector((d.x * 7 + seed, d.y * 7, d.z * 7))) * 0.02 + noise.noise(Vector((d.x * 19, d.y * 19 + seed, d.z * 19))) * 0.009
            d.y += math.copysign(1, d.y) * (sw + n) if abs(d.y) > 1e-4 else 0
            d.z += math.copysign(1, d.z) * (sw * 0.6 + n * 0.7) if k in (0, nz) else 0
            if i in (0, nx):
                d.x += math.copysign(1, d.x) * 1.6 * n
            cache[(i, j, k)] = m.bm.verts.new(M @ (d + Vector((0, 0, hz))))
        return cache[(i, j, k)]

    fs = []
    for i in range(nx):
        for j in range(ny):
            fs += [m.bm.faces.new((vert(i, j, nz), vert(i + 1, j, nz), vert(i + 1, j + 1, nz), vert(i, j + 1, nz))),
                   m.bm.faces.new((vert(i, j, 0), vert(i, j + 1, 0), vert(i + 1, j + 1, 0), vert(i + 1, j, 0)))]
        for k in range(nz):
            fs += [m.bm.faces.new((vert(i, 0, k), vert(i + 1, 0, k), vert(i + 1, 0, k + 1), vert(i, 0, k + 1))),
                   m.bm.faces.new((vert(i, ny, k), vert(i, ny, k + 1), vert(i + 1, ny, k + 1), vert(i + 1, ny, k)))]
    for j in range(ny):
        for k in range(nz):
            fs += [m.bm.faces.new((vert(0, j, k), vert(0, j, k + 1), vert(0, j + 1, k + 1), vert(0, j + 1, k))),
                   m.bm.faces.new((vert(nx, j, k), vert(nx, j + 1, k), vert(nx, j + 1, k + 1), vert(nx, j, k + 1)))]
    m._tag(fs, "t_bale")
    for f in fs:
        f.smooth = True
    for x in (-0.22 * L, 0.22 * L):                                                 # the twines, just proud of the grooves
        ring = [(hy + 0.001, 0.035), (hy + 0.001, H - 0.035), (hy - 0.04, H + 0.001), (-hy + 0.04, H + 0.001), (-hy - 0.001, H - 0.035), (-hy - 0.001, 0.035)]
        for (y0, z0), (y1, z1) in zip(ring, ring[1:]):
            m.beam("t_rope", M @ Vector((x, y0, z0)), M @ Vector((x, y1, z1)), 0.009, 0.009)
    R = M.to_3x3()
    for q in range(40):                                                            # loose stalks
        if q < 22:                                                                 # out of the cut ends
            s_ = rnd.choice((-1, 1))
            p, d = Vector((s_ * (hx - 0.02), rnd.uniform(-hy, hy) * 0.95, rnd.uniform(0.02, H - 0.01))), Vector((s_, rnd.uniform(-0.9, 0.9), rnd.uniform(-0.7, 0.7)))
        else:                                                                      # lying along the top and its edges
            s_ = rnd.choice((-1, 1))
            p, d = Vector((rnd.uniform(-hx, hx) * 0.9, s_ * (hy - 0.01), H - rnd.uniform(0.0, 0.05))), Vector((rnd.uniform(-1, 1), s_ * 0.8, rnd.uniform(-0.3, 0.6)))
        p, d = M @ p, (R @ d).normalized()
        if p.z < 0.02:
            continue
        L_ = rnd.uniform(0.04, 0.12)
        a = d.cross(Vector((rnd.uniform(-1, 1), rnd.uniform(-1, 1), 1))).normalized() * 0.0028
        e = p + d * L_ + Vector((0, 0, -0.25 * L_))
        m.poly("t_stalk", [p - a, p + a, e])
        m.poly("t_stalk", [p + a, p - a, e])


def c_logbench():
    """A log seat for a campfire (B1984: the cattle camp had a city park bench): half a log, flat side up and worn pale, on
    two short rounds. 1.7 m along x, its seat 0.44 m high. Named a bench, so it can be sat on."""
    from mathutils import noise
    m = Mesh("LogBench")
    n, seg, R = 9, 10, 0.19
    rows = []
    for i in range(n + 1):
        x = -0.85 + 1.7 * i / n
        dy = 0.02 * math.sin(x * 2.1)
        row = []
        for k in range(seg + 1):
            a = math.pi + math.pi * k / seg
            q = R * (1 + 0.10 * noise.noise(Vector((x * 2.3, math.cos(a) * 1.7, math.sin(a) * 1.7))))
            row.append(m.bm.verts.new((x, dy + q * math.cos(a), 0.44 + q * math.sin(a) * 0.95)))
        rows.append(row)
    bark = set()
    for a, b in zip(rows, rows[1:]):
        for k in range(seg):
            f = m.bm.faces.new((a[k], a[k + 1], b[k + 1], b[k]))
            f.smooth = True
            bark.add(f)
    m._tag(bark, "t_bark")
    top = set()
    for a, b in zip(rows, rows[1:]):                                                # the hewn top, its edges its own so they stay crisp
        v = [m.bm.verts.new(q.co + Vector((0, 0, 0.004 * math.sin(q.co.x * 9)))) for q in (a[0], a[seg], b[seg], b[0])]
        top.add(m.bm.faces.new(v[::-1] if (v[1].co - v[0].co).cross(v[2].co - v[1].co).z < 0 else v))
    m._tag(top, "t_wood_old")
    ends = set()
    for row, out in ((rows[0], -1), (rows[-1], 1)):
        v = [m.bm.verts.new(q.co) for q in row]
        f = m.bm.faces.new(v)
        f.normal_update()
        if f.normal.x * out < 0:
            f.normal_flip()
        ends.add(f)
    m._tag(ends, "t_wood_old")
    for x in (-0.52, 0.52):
        _log(m, (x, -0.24, 0.125), (x + 0.02, 0.24, 0.125), 0.135, seed=int(x * 10) + 31, wander=0.0, taper=0.98, sides=10)
    return m.finish()


def c_haystack():
    """A stack of small square bales: six on the ground, four on them, one on the top and one pulled off and leaning on the
    end, with loose hay trodden around the foot (B1984: the old stack was plain boxes, which read as orange planks from 20 m).
    It is 3.9 by 1.1 m; the old one was 4.7 by 0.6 m."""
    import random
    from mathutils import noise
    rnd = random.Random(56)
    m = Mesh("HayStack")
    k = 0
    for z, xs in ((0.0, (-1.24, -0.2, 0.84)), (0.375, (-0.95, 0.1))):
        for x in xs:
            for y in (-0.245, 0.245):
                _bale(m, (x + rnd.uniform(-0.03, 0.03), y + rnd.uniform(-0.012, 0.012), z), (rnd.uniform(-0.03, 0.03), 0.0), 10 + k)
                k += 1
    _bale(m, (-0.55, 0.0, 0.75), (0.12, 0.0), 30)                                   # one alone on the top
    _bale(m, (1.5, -0.06, 0.29), (0.06, 0.6), 31)                                # and one pulled off, leaning on the end
    # loose hay: a low ragged mat, highest against the bales
    n, ring0 = 30, None
    c = m.bm.verts.new((0, 0, 0.05))
    for t, h in ((0.6, 0.045), (0.8, 0.025), (0.92, -0.08)):
        ring = []
        for k in range(n):
            a = math.tau * k / n
            w = t * (1 + 0.16 * noise.noise(Vector((math.cos(a) * 3, math.sin(a) * 3, t))))
            ring.append(m.bm.verts.new((1.9 * w * math.cos(a) + 0.15, 0.68 * w * math.sin(a), h)))
        m._tag([m.bm.faces.new((ring[k], ring[(k + 1) % n], c)) if ring0 is None else m.bm.faces.new((ring0[k], ring[k], ring[(k + 1) % n], ring0[(k + 1) % n])) for k in range(n)], "t_bale")
        ring0 = ring
    for k in range(130):
        a, t = rnd.uniform(0, math.tau), rnd.uniform(0.75, 1.15)
        p = Vector((2.0 * t * math.cos(a) + 0.1, 0.8 * t * math.sin(a), 0.03 if t < 0.95 else 0.008))
        b, L_ = rnd.uniform(0, math.tau), rnd.uniform(0.08, 0.2)
        e = p + Vector((math.cos(b) * L_, math.sin(b) * L_, rnd.uniform(0.0, 0.05)))
        w = Vector((-math.sin(b), math.cos(b), 0)) * 0.003
        m.poly("t_stalk", [p - w, p + w, e])
    return m.finish(recalc=False)


def c_laundryline():
    """Wash day at a homestead: two wooden T posts 6 m apart with two lines between them, and sheets, a patched quilt, shirts,
    trousers and towels pegged out, each swung a little by the same breeze (B1984). Cloth is two-sided."""
    import random
    rnd = random.Random(1907)
    m = Mesh("LaundryLine")
    X = 3.0
    for s_ in (-1, 1):
        m.beam("t_timber", (s_ * X, 0, -0.3), (s_ * (X + 0.05), 0, 2.02), 0.1, 0.1)
        m.beam("t_timber", (s_ * (X + 0.05), -0.62, 1.95), (s_ * (X + 0.05), 0.62, 1.95), 0.08, 0.08)
        for q in (-1, 1):
            m.beam("t_timber", (s_ * (X + 0.05), 0, 1.5), (s_ * (X + 0.05), q * 0.42, 1.93), 0.05, 0.05)

    def line(x, y):                                                                # the rope sags under the wash
        return Vector((x, y, 1.97 - 0.13 * (1 - (x / X) ** 2)))

    for y in (-0.52, 0.52):
        for k in range(12):
            m.beam("t_rope", line(-X + 2 * X * k / 12, y), line(-X + 2 * X * (k + 1) / 12, y), 0.012)

    def cloth(y, x0, w, h, mat, nx, nz, swing, shape=None):
        """A piece pegged along its top edge from x0, w wide and h long; shape(u, v) says if a cell is there, mat may be a function."""
        ph = rnd.uniform(0, 6)
        def at(i, j):
            u, v = i / nx, j / nz
            t = line(x0 + w * u, y)
            pin = 0.03 * math.sin(math.pi * u * max(1, round(w / 0.45))) ** 2      # the edge dips between the pegs
            fold = 0.05 * math.sin(2 * math.pi * u * w / 0.5 + ph + 1.3 * v) * (0.25 + v)
            return Vector((t.x + 0.015 * math.sin(5 * v + ph), y + fold + swing * v ** 1.5 * h, t.z - pin * (1 - v) - h * v * (1 - 0.18 * swing * v)))
        for side in (0, 1):
            g = [[m.bm.verts.new(at(i, j) + Vector((0, 0.004 * (1 if side else -1), 0))) for j in range(nz + 1)] for i in range(nx + 1)]
            for i in range(nx):
                for j in range(nz):
                    if shape and not shape((i + 0.5) / nx, (j + 0.5) / nz):
                        continue
                    q = (g[i][j], g[i][j + 1], g[i + 1][j + 1], g[i + 1][j])
                    f = m.bm.faces.new(q if not side else q[::-1])
                    f.smooth = True
                    m._tag([f], mat(i, j) if callable(mat) else mat)
        for k in range(max(2, round(w / 0.45) + 1)):                               # pegs
            p = line(x0 + w * min(0.97, max(0.03, k / max(1, round(w / 0.45)))), y)
            m.box("t_wood", (p.x, y, p.z + 0.005), (0.018, 0.026, 0.085))

    quilt = ("t_red", "g_cream", "t_laundryblue", "g_cream", "t_green", "g_cream")
    shirt = lambda u, v: (0.24 < u < 0.76) or v < 0.3                              # sleeves hang from the line with the yoke
    pants = lambda u, v: v < 0.28 or abs(u - 0.5) > 0.1
    cloth(-0.52, -2.75, 1.9, 1.35, "t_white", 20, 10, 0.16)
    cloth(-0.52, -0.6, 1.5, 1.25, lambda i, j: quilt[(i // 2 + 2 * (j // 2)) % 6], 14, 12, 0.10)
    cloth(-0.52, 1.1, 1.65, 1.3, "g_cream", 18, 10, 0.2)
    cloth(0.52, -2.6, 0.95, 0.72, "t_laundryblue", 14, 10, 0.22, shirt)
    cloth(0.52, -1.45, 0.95, 0.72, "t_gingham", 14, 10, 0.18, shirt)
    cloth(0.52, -0.25, 0.46, 1.0, "t_laundryblue", 11, 10, 0.12, pants)
    cloth(0.52, 0.5, 0.5, 0.75, "t_white", 8, 8, 0.25)
    cloth(0.52, 1.15, 0.5, 0.75, "g_cream", 8, 8, 0.2)
    cloth(0.52, 1.85, 0.46, 0.95, "g_tan", 11, 10, 0.12, pants)
    k = 9                                                                          # the basket, empty on the grass
    for j in range(k):
        r = 1.0 + 0.03 * j
        for a in range(18):
            p0, p1 = (Vector((0.4 + 0.27 * r * math.cos(t), -1.15 + 0.2 * r * math.sin(t), 0.02 + 0.026 * j)) for t in (math.tau * a / 18, math.tau * (a + 1) / 18))
            m.beam("g_tan" if (a + j) % 2 else "t_rope", p0, p1, 0.018, 0.026)
    m.cyl("g_tan", (0.4, -1.15, 0.0), 0.19, 0.025, sides=16)
    return m.finish(recalc=False)


def c_bramble():
    """A wild blackberry thicket about 2.8 m across and 1.2 m high, for which the homestead is named (B1984): canes that
    climb out of one crown and arch down to the ground every way, each with leaves in threes and clusters of berries,
    red and black together."""
    import random
    rnd = random.Random(33)
    m = Mesh("Bramble")

    def leaf(p, d, L_):
        side = d.cross(Vector((rnd.uniform(-0.5, 0.5), rnd.uniform(-0.5, 0.5), 1))).normalized()
        up = side.cross(d).normalized()
        for s_, t in ((0, 1.0), (-1, 0.8), (1, 0.8)):                              # three leaflets, the middle one longest
            dr = (d + side * s_ * 1.1).normalized()
            w = (side * (1 - abs(s_) * 0.3) - d * s_ * 0.75).normalized() * L_ * 0.3 * t
            b0 = p + dr * 0.01
            mid = b0 + dr * L_ * 0.45 * t
            tip = b0 + dr * L_ * t - up * L_ * 0.2
            m.poly("t_brambleleaf", [b0, mid - w + up * 0.18 * L_, tip])           # folded along the midrib
            m.poly("t_brambleleaf", [b0, tip, mid + w + up * 0.18 * L_])

    for k in range(46):
        a = 2.39996 * k + rnd.uniform(-0.2, 0.2)
        t_ = math.sqrt((k + 0.5) / 46)
        d = Vector((math.cos(a), 0.78 * math.sin(a), 0))
        p = d * 0.55 * t_ * rnd.uniform(0.6, 1.1)
        ln, hi = 0.35 + 0.75 * t_ * rnd.uniform(0.8, 1.25), rnd.uniform(0.95, 1.3) * (1.05 - 0.35 * t_)
        prev, n = p, 6
        for j in range(1, n + 1):
            u = j / n
            q = p + d * ln * u ** 1.25 + Vector((0, 0, hi * (math.sin(math.pi * min(1.0, 0.12 + 0.80 * u)) ** 0.8 - 0.25 * (1 - u))))
            m.beam("t_cane", prev, q, 0.013 * (1.2 - 0.6 * u), 0.013 * (1.2 - 0.6 * u))
            dr = (q - prev).normalized()
            for h in range(3):
                c = prev.lerp(q, (h + rnd.random()) / 3)
                v = Vector((rnd.uniform(-1, 1), rnd.uniform(-1, 1), rnd.uniform(-0.1, 0.9)))
                leaf(c, (v + dr * 0.4).normalized(), rnd.uniform(0.11, 0.17))
            if j > 3 and rnd.random() < 0.34:                                      # berries hang in the outer half
                for h in range(4):
                    c = q + Vector((rnd.uniform(-0.05, 0.05), rnd.uniform(-0.05, 0.05), rnd.uniform(-0.09, -0.02)))
                    r = bmesh.ops.create_icosphere(m.bm, subdivisions=1, radius=0.013)
                    for v_ in r["verts"]:
                        v_.co += c
                    m._tag(list({f for v_ in r["verts"] for f in v_.link_faces}), "t_red" if rnd.random() < 0.4 else "t_berry")
            prev = q
    return m.finish(recalc=False)


def _flat_blade(m, mat, x, y, ln, w, face, lean, droop, twist=0.0, segs=3, z=-0.05):
    """One grass blade as a single bent sheet, narrowing to a point; its material is drawn from both sides."""
    f, p, ang, rows = Vector((math.cos(face), math.sin(face), 0)), Vector((x, y, z)), lean, []
    for k in range(segs):
        t = k / segs
        sd = face + math.pi / 2 + twist * t
        s_ = Vector((math.cos(sd), math.sin(sd), 0)) * (w * (1 - 0.75 * t * t) / 2)
        rows.append((m.bm.verts.new(p - s_), m.bm.verts.new(p + s_)))
        p = p + (f * math.sin(ang) + Vector((0, 0, math.cos(ang)))) * (ln / segs)
        ang += droop * (0.25 + 1.5 * t) / segs
    tip = m.bm.verts.new(p)
    m._tag({m.bm.faces.new((a_[0], a_[1], b_[1], b_[0])) for a_, b_ in zip(rows, rows[1:])} | {m.bm.faces.new((rows[-1][0], rows[-1][1], tip))}, mat)


def _sky_lit(ob, up=1.0):
    """Turns a plant's normals toward the sky, so thin blades take the light of the ground they stand on: lit by their own
    faces, half of them drew as black dashes (B1984, build 3766, Westport Harbor)."""
    me, out = ob.data, []
    for poly in me.polygons:
        n = poly.normal if poly.normal.z >= 0 else -poly.normal
        for _ in poly.loop_indices:
            v = Vector((n.x * 0.45, n.y * 0.45, n.z * 0.45 + up)).normalized()
            out.append((v.x, v.y, v.z))
    me.normals_split_custom_set(out)
    return ob


def c_marram():
    """A clump of marram on a beach, about 2 m across: tufts of thin arching blades leaning with the sea wind, gray green with
    last year's straw between, and small runners around them (B1984; laid by shore_life.py), with a light copy of fewer,
    broader blades for farther off."""
    import random
    out = []
    for name, full in (("MarramClump", True), ("MarramClump_Far", False)):
        rnd = random.Random(3766)
        m = Mesh(name)
        tufts = [(0.0, 0.0, 1.0)] + [(rnd.gauss(0, 0.5), rnd.gauss(0, 0.4), rnd.uniform(0.6, 0.95)) for _ in range(6)] + [(rnd.uniform(-1.1, 1.1), rnd.uniform(-0.9, 0.9), rnd.uniform(0.32, 0.5)) for _ in range(6)]
        for tx, ty, big in tufts:
            for k in range(int(10 + 30 * big) if full else int(3 + 5 * big)):
                a = rnd.uniform(0, 2 * math.pi)
                r = 0.16 * big * math.sqrt(rnd.random())
                lean = 0.10 + 1.9 * r
                _flat_blade(m, "t_bunchgrass" if rnd.random() < 0.34 else "t_dunegrass", tx + r * math.cos(a), ty + r * math.sin(a), big * rnd.uniform(0.5, 1.0),
                            rnd.uniform(0.011, 0.019) if full else rnd.uniform(0.05, 0.075), a * 0.75 + rnd.uniform(-0.8, 0.8), lean, rnd.uniform(0.6, 1.7), rnd.uniform(-0.7, 0.7), segs=3 if full else 2)
        out.append(_sky_lit(m.finish(recalc=False)))
    return out


def _sprig(m, mats, a, b, r0, r1):
    """A thin three-sided stalk from a to b without ends, one length for each material in mats."""
    a, b = Vector(a), Vector(b)
    d = (b - a).normalized()
    u = d.cross(Vector((1, 0, 0) if abs(d.x) < 0.8 else (0, 1, 0))).normalized()
    v, n, rows = d.cross(u), len(mats), []
    for k in range(n + 1):
        r, c = r0 + (r1 - r0) * k / n, a.lerp(b, k / n)
        rows.append([m.bm.verts.new(c + (u * math.cos(t) + v * math.sin(t)) * r) for t in (0.0, 2.094, 4.189)])
    for k, mat in enumerate(mats):
        m._tag({m.bm.faces.new((rows[k][q], rows[k][(q + 1) % 3], rows[k + 1][(q + 1) % 3], rows[k + 1][q])) for q in range(3)}, mat)


def c_saltpatch():
    """A patch of salt marsh, 3 m across (B1984: behind its reeds the Saltmarsh was one plain lawn): glasswort in fleshy
    candles, green below and red at the tips, sea lavender with its dusty violet sprays over flat rosettes, and low
    cordgrass leaning with the wind, with a light copy for farther off. Laid in drifts by reed_shores.py."""
    import random
    out = []
    for name, full in (("SaltPatch", True), ("SaltPatch_Far", False)):
        rnd = random.Random(2880)
        m = Mesh(name)

        def spot(r):
            a, q = rnd.uniform(0, 2 * math.pi), r * math.sqrt(rnd.random())
            return q * math.cos(a), q * math.sin(a)

        for _ in range(9):                                                        # glasswort, in little crowded clumps
            cx, cy = spot(1.35)
            for k in range(7):
                x, y = cx + rnd.gauss(0, 0.10), cy + rnd.gauss(0, 0.10)
                ln, lx, ly, a, red = rnd.uniform(0.13, 0.24), rnd.gauss(0, 0.12), rnd.gauss(0, 0.12), rnd.uniform(0, math.pi), rnd.random() < 0.55
                tip = "t_glasswort_red" if red else "t_glasswort"
                if not full:
                    if k < 3:
                        _sprig(m, [tip], (x, y, -0.03), (x + lx * ln, y + ly * ln, ln), 0.05, 0.012)
                    continue
                _sprig(m, ["t_glasswort", tip], (x, y, -0.03), (x + lx * ln, y + ly * ln, ln), 0.012, 0.007)
                for s_ in (-1, 1):
                    q = s_ * ln * 0.28
                    _sprig(m, [tip], (x, y, ln * 0.22), (x + q * math.cos(a), y + q * math.sin(a), ln * 0.78), 0.009, 0.006)
        for _ in range(4):                                                        # sea lavender
            cx, cy = spot(1.1)
            for k in range(6):
                a = math.pi * k / 3 + rnd.uniform(-0.3, 0.3)
                if full:
                    _reed_blade(m, "t_reed", cx, cy, rnd.uniform(0.12, 0.18), 0.045, a, 0.85, 0.5, segs=2)
            for _ in range(4):
                a, hi = rnd.uniform(0, 2 * math.pi), rnd.uniform(0.24, 0.36)
                fx, fy = cx + 0.08 * math.cos(a), cy + 0.08 * math.sin(a)
                _sprig(m, ["t_reed"], (cx, cy, 0), (fx, fy, hi * 0.6), 0.004, 0.003)
                for k in range(4):                                                # the flat-topped spray: twigs with florets along them
                    b = a + rnd.uniform(-1.5, 1.5)
                    tw = Vector((fx + 0.11 * math.cos(b), fy + 0.11 * math.sin(b), hi + rnd.uniform(-0.03, 0.03)))
                    root = Vector((fx, fy, hi * 0.6))
                    if full:
                        _sprig(m, ["t_reed"], root, tw, 0.002, 0.002)
                        for q in (0.5, 0.68, 0.85, 1.0):                        # many small florets: two big ones a twig read as white squares (build 3766)
                            c = root.lerp(tw, q) + Vector((rnd.gauss(0, 0.008), rnd.gauss(0, 0.008), 0))
                            _sprig(m, ["t_sealavender"], c - Vector((0, 0, 0.009)), c + Vector((0, 0, 0.009)), 0.0085, 0.004)
                    elif k < 2:
                        _sprig(m, ["t_sealavender"], root.lerp(tw, 0.6), tw, 0.016, 0.01)
        for _ in range(12):                                                       # cordgrass
            cx, cy = spot(1.5)
            for k in range(9):
                a, mat = rnd.uniform(0, 2 * math.pi), "t_bunchgrass" if rnd.random() < 0.3 else "t_dunegrass" if rnd.random() < 0.5 else "t_reed"
                px, py, ln, w = cx + rnd.gauss(0, 0.05), cy + rnd.gauss(0, 0.05), rnd.uniform(0.28, 0.55), rnd.uniform(0.008, 0.013)
                face, lean, bow = 0.5 + rnd.gauss(0, 0.9), rnd.uniform(0.05, 0.35), rnd.uniform(0.3, 1.1)
                if full or k < 3:
                    _reed_blade(m, mat, px, py, ln, w if full else w * 3.2, face, lean, bow, segs=2 if full else 1)
        out.append(m.finish())
    return out


def c_fernpatch():
    """A drift of sword ferns for the forest floor, 3 m across: five plants of real fronds (fern_art.py, make_ferns.py), the
    same as WorldGrass.cs grows over the rest of the woods (B1984)."""
    import random
    import fern_art
    rnd = random.Random(3767)
    m = Mesh("FernPatch")
    for cx, cy, size in ((0.0, 0.0, 1.0), (0.95, 0.35, 0.85), (-0.75, 0.7, 0.95), (-0.5, -0.85, 0.75), (0.7, -0.75, 0.6)):
        V, F, U, _ = fern_art.plant(rnd, size=size)
        vs = [m.bm.verts.new(v + Vector((cx, cy, 0))) for v in V]
        fs = []
        for f in F:
            face = m.bm.faces.new([vs[k] for k in f])
            face.smooth = True
            if face.normal.length == 0:
                face.normal_update()
            if face.normal.z < 0:                                                # lit from above, whichever way it was laid
                face.normal_flip()
            m.own_uv[face] = {vs[k]: U[k] for k in f}
            fs.append(face)
        m._tag(fs, "t_woodfern")
    return m.finish(recalc=False)


def c_deadfall():
    """A pine that fell years ago (B1984): 7 m of trunk settling into the ground, the bark split, broken stubs of boughs, one
    end torn to splinters, moss and a few shelf mushrooms along its top."""
    import random
    from mathutils import noise
    rnd = random.Random(3768)
    m = Mesh("DeadFall")
    sides, rows = 14, []
    spine = lambda t: Vector((-3.5 + 7.0 * t, 0.22 * math.sin(2.1 * t + 0.4), 0.20 - 0.05 * t))
    radius = lambda t: 0.33 - 0.15 * t
    for k in range(23):
        t = k / 22
        c, r = spine(t), radius(t)
        row = []
        for j in range(sides):
            a = 2 * math.pi * j / sides
            b = r * (1 + 0.16 * noise.noise(Vector((3.0 * t * 7, math.cos(a) * 1.7, math.sin(a) * 1.7))) + (0.05 if j % 2 else -0.03))
            end = rnd.uniform(-0.28, 0.10) if k in (0, 22) else 0.0                 # torn ends
            row.append(m.bm.verts.new(c + Vector((end * (1 if k == 0 else -1), math.cos(a) * b, math.sin(a) * b))))
        rows.append(row)
    faces = [m.bm.faces.new((rows[k][j], rows[k + 1][j], rows[k + 1][(j + 1) % sides], rows[k][(j + 1) % sides])) for k in range(22) for j in range(sides)]
    m._tag(faces, "t_bark")
    for row, t, sx in ((rows[0], 0.0, 1), (rows[-1], 1.0, -1)):
        mid = m.bm.verts.new(spine(t) + Vector((sx * 0.25, 0, 0)))
        m._tag([m.bm.faces.new((row[j], row[(j + 1) % sides], mid) if sx > 0 else (row[(j + 1) % sides], row[j], mid)) for j in range(sides)], "t_wood_old")
    for k in range(9):                                                        # stubs of boughs
        t, a = rnd.uniform(0.12, 0.95), rnd.uniform(-0.2, math.pi + 0.2)
        c, r = spine(t), radius(t)
        d = Vector((0.35, math.cos(a), math.sin(a))).normalized()
        ln = rnd.uniform(0.15, 0.7)
        m.beam("t_bark", c + d * r * 0.7, c + d * (r + ln), 0.035 + 0.03 * (1 - t))
    for k in range(13):                                                       # moss cushions along the top
        t = rnd.uniform(0.04, 0.9)
        a = math.pi / 2 + rnd.gauss(0, 0.45)
        c, r = spine(t), radius(t)
        _blob(m, "t_moss", c + Vector((0, math.cos(a) * r * 0.86, math.sin(a) * r * 0.86)), (rnd.uniform(0.18, 0.5), rnd.uniform(0.10, 0.17), 0.075), 60 + k, sub=2, rough=0.35, freq=2.6)
    for k in range(5):                                                        # shelf mushrooms on one flank
        t = 0.30 + 0.035 * k + rnd.uniform(-0.01, 0.01)
        c, r = spine(t), radius(t)
        a = rnd.uniform(0.35, 0.9)
        m.cyl("t_dunegrass", (c.x, c.y + math.cos(a) * r, c.z + math.sin(a) * r), rnd.uniform(0.05, 0.09), 0.02, sides=9, r1=0.03)
    return m.finish()


def c_fishingsloop():
    """A small wooden fishing sloop at her mooring (B1984: the harbors had rowboats and no working boat): 7.4 m long, lapped
    planks, a cuddy forward, an open well aft, mast with stays, the tan sail stowed along the boom. Bow toward -y; z = 0 is
    the water."""
    m = Mesh("FishingSloop")
    bm = m.bm
    NS, NJ, L = 22, 7, 3.7

    def half(t):                                                                       # half the beam, t = 0 stern to 1 bow
        return max(0.03, 1.22 * (1 - max(0.0, (t - 0.4) / 0.6) ** 2.4) * (0.72 + 0.28 * min(1.0, t / 0.4)))

    sheer = lambda t: 0.62 + 0.34 * (t - 0.28) ** 2 * (1.9 if t > 0.28 else 0.8)
    keel = lambda t: -0.52 + 0.62 * max(0.0, (t - 0.68) / 0.32) ** 2.4 + 0.25 * max(0.0, (0.2 - t) / 0.2) ** 1.5
    lie = lambda t: L - 2 * L * t

    def at(t, a, out=0.0):                                                             # a = 0 keel to 1 rail
        w, lo, hi = half(t), keel(t), sheer(t)
        g = a * math.pi / 2
        return Vector(((w + out) * math.sin(g) ** 0.7, lie(t) - (0.16 * a * t if t > 0.9 else 0), lo + (hi - lo) * (1 - math.cos(g)) ** 1.05 - out * 0.3))

    faces = []
    for side in (-1, 1):
        for k in range(NJ):
            a1, a0 = 1 - k / NJ, 1 - (k + 1) / NJ
            run = 0.0
            row = (k + (2 if side > 0 else 0)) % 4
            v1, v0 = 1 - row / 4, 1 - (row + 1) / 4
            for i in range(NS):
                t0, t1 = i / NS, (i + 1) / NS
                q = [at(t0, a1, 0.002), at(t0, a0, 0.016), at(t1, a0, 0.016), at(t1, a1, 0.002)]
                step = (q[2] - q[1]).length / 1.8
                lap = [at(t0, a0, 0.016), at(t0, a0), at(t1, a0), at(t1, a0, 0.016)]
                for quad, vv in ((q, (v1, v0, v0, v1)), (lap, (v0 + 0.01, v0 + 0.004, v0 + 0.004, v0 + 0.01))):
                    vs = [bm.verts.new((c.x * side, c.y, c.z)) for c in quad]
                    f = bm.faces.new(vs if side < 0 else vs[::-1])
                    m.own_uv[f] = {v: (u + k * 0.31, w) for v, u, w in zip(vs, (run, run, run + step, run + step), vv)}
                    faces.append(f)
                run += step
    stern = [at(0, k / NJ) for k in range(NJ + 1)]
    f = bm.faces.new([bm.verts.new(c) for c in stern] + [bm.verts.new((-c.x, c.y, c.z)) for c in stern[:0:-1]])
    faces.append(f)
    bm.normal_update()
    for f in faces:
        c = f.calc_center_median()
        if f.normal.dot(Vector((c.x, max(0.0, c.y - L + 0.05) * 30, c.z - 0.35))) < 0:
            f.normal_flip()
    m._tag(faces, "t_boatpaint")

    def sheet(mat, pts, up=True):
        f = bm.faces.new([bm.verts.new(c) for c in pts])
        f.normal_update()
        if (f.normal.z > 0) != up:
            f.normal_flip()
        m._tag([f], mat)
    wellf, wella = 0.47, 0.06                                                          # the open well, from the cuddy back to the stern deck
    for i in range(NS):                                                                # fore deck and stern deck, side decks along the well
        t0, t1 = i / NS, (i + 1) / NS
        z0, z1 = sheer(t0) - 0.05, sheer(t1) - 0.05
        for side in (-1, 1):
            w0, w1 = half(t0) - 0.01, half(t1) - 0.01
            i0 = i1 = 0.0
            if t1 <= wellf + 0.02 and t0 >= wella - 0.03:
                i0, i1 = w0 - 0.26, w1 - 0.26
                sheet("t_wood_gray", [(side * i0, lie(t0), 0.02), (0, lie(t0), 0.02), (0, lie(t1), 0.02), (side * i1, lie(t1), 0.02)])        # floor boards
                f = bm.faces.new([bm.verts.new(c) for c in ((side * i0, lie(t0), 0.02), (side * i1, lie(t1), 0.02), (side * i1, lie(t1), z1), (side * i0, lie(t0), z0))])
                f.normal_update()
                if f.normal.x * side > 0:
                    f.normal_flip()
                m._tag([f], "t_wood_gray")
            sheet("t_wood_gray", [(side * i0, lie(t0), z0), (side * w0, lie(t0), z0), (side * w1, lie(t1), z1), (side * i1, lie(t1), z1)])
            a, b = Vector((side * half(t0), lie(t0), sheer(t0) + 0.02)), Vector((side * half(t1), lie(t1), sheer(t1) + 0.02))
            m.beam("t_wood_old", a, b, 0.07, 0.05)                                     # the rail
    za = sheer(wella)
    first = [i / NS for i in range(NS) if (i + 1) / NS <= wellf + 0.02 and i / NS >= wella - 0.03]
    ta, tb = first[0], first[-1] + 1 / NS
    for t, face in ((ta, -1), (tb, 1)):                                                # the well's two ends
        w = half(t) - 0.27
        f = bm.faces.new([bm.verts.new(c) for c in ((-w, lie(t), 0.02), (w, lie(t), 0.02), (w, lie(t), sheer(t) - 0.05), (-w, lie(t), sheer(t) - 0.05))])
        f.normal_update()
        if f.normal.y * face < 0:
            f.normal_flip()
        m._tag([f], "t_wood_gray")
    m.box("t_wood_gray", (0, lie(0.2), 0.34), (half(0.2) * 2 - 0.54, 0.3, 0.04))         # a plank across
    y0, y1 = lie(tb) - 0.03, lie(0.74)                                                  # the cuddy: low cabin with a slid-back hatch and small ports
    wb, wf, zb = half(tb) - 0.34, half(0.74) - 0.24, sheer(0.6) - 0.06
    top = zb + 0.52
    c8 = [(-wb, y0), (wb, y0), (wf, y1), (-wf, y1)]
    for (xa, ya), (xb, yb) in zip(c8, c8[1:] + c8[:1]):
        f = bm.faces.new([bm.verts.new(c) for c in ((xa, ya, zb - 0.05), (xb, yb, zb - 0.05), (xb * 0.94, yb, top), (xa * 0.94, ya, top))])
        f.normal_update()
        if f.normal.dot(Vector(((xa + xb) / 2, (ya + yb) / 2 - (y0 + y1) / 2, 0))) < 0:
            f.normal_flip()
        m._tag([f], "t_white")
    for side in (-1, 1):
        sheet("t_wood_gray", [(0, y0 + 0.05, top + 0.07), (side * (wb + 0.02), y0 + 0.05, top), (side * (wf + 0.02), y1 - 0.05, top), (0, y1 - 0.05, top + 0.07)])
        for k in (0.3, 0.7):
            x, y = wb + (wf - wb) * k, y0 + (y1 - y0) * k
            m.box("t_iron", (side * x * 0.972, y, zb + 0.25), (0.03, 0.2, 0.14))
    m.box("t_wood_old", (0, y0 - 0.28, top + 0.08), (0.62, 0.6, 0.05))                   # hatch
    m.box("t_wood_old", (0, y0 + 0.012, zb + 0.2), (0.5, 0.02, 0.42))
    my = lie(0.645)
    zt = 7.3
    m.beam("t_wood", (0, my, zb), (0, my + 0.12, zt), 0.13)                              # mast, raked a little
    m.beam("t_wood", (0, my + 0.02, 1.62), (0, L - 0.15, 1.78), 0.085)                   # boom
    rnd = __import__("random").Random(1561)
    lump = [0.1 + 0.05 * rnd.random() for _ in range(13)]                                # the sail, rolled on it and lashed
    ring = lambda k: [(math.cos(a * math.tau / 8) * lump[k] * (1 - 0.35 * k / 12), my + 0.1 + (L - 0.45 - my) * k / 12, 1.74 + 0.16 * k / 12 + math.sin(a * math.tau / 8) * lump[k] * 1.15 * (1 - 0.35 * k / 12)) for a in range(8)]
    for k in range(12):
        ra, rb = ring(k), ring(k + 1)
        for a in range(8):
            f = bm.faces.new([bm.verts.new(c) for c in (ra[a], ra[(a + 1) % 8], rb[(a + 1) % 8], rb[a])])
            f.normal_update()
            mid = Vector((0, f.calc_center_median().y, 1.82))
            if f.normal.dot(f.calc_center_median() - mid) < 0:
                f.normal_flip()
            m._tag([f], "t_canvas_old")
    for k in range(1, 12, 2):
        y = my + 0.1 + (L - 0.45 - my) * k / 12
        m.box("t_rope", (0, y, 1.74 + 0.16 * k / 12), (0.3 * (1 - 0.35 * k / 12), 0.03, 0.34 * (1 - 0.3 * k / 12)))
    for a, b in (((0, my + 0.11, zt - 0.1), (0, -L + 0.1, sheer(1) + 0.03)), ((0, my + 0.11, zt - 0.1), (0, L - 0.05, sheer(0) + 0.03)),
                 ((0, my + 0.1, zt - 0.9), (half(0.6) - 0.02, my + 0.35, sheer(0.6) + 0.03)), ((0, my + 0.1, zt - 0.9), (-half(0.6) + 0.02, my + 0.35, sheer(0.6) + 0.03)),
                 ((0, my + 0.11, zt - 0.1), (0, L - 0.2, 1.8))):
        m.beam("t_iron", a, b, 0.014)
    m.beam("t_wood_old", (0, L + 0.05, sheer(0) + 0.1), (0, L - 0.9, sheer(0) + 0.28), 0.05)   # tiller
    m.box("t_wood_old", (0, L + 0.07, 0.1), (0.05, 0.16, 1.15))                          # rudder
    for x, y, z in ((0.34, lie(0.12), 0.13), (-0.3, lie(0.3), 0.13), (-0.28, lie(0.3), 0.37)):     # fish boxes in the well
        for q in range(2):
            m.box("t_wood_gray", (x, y - 0.17 + 0.34 * q, z), (0.55, 0.02, 0.22))
            m.box("t_wood_gray", (x - 0.27 + 0.54 * q, y, z), (0.02, 0.34, 0.22))
        m.box("t_wood_gray", (x, y, z - 0.09), (0.54, 0.34, 0.02))
    return m.finish(recalc=False)


def c_harborgear():
    """What lies about on a working harbor's shore (B1984): a heap of net with its floats, coils of rope, stacked fish boxes,
    oars on a trestle, buoys and a small anchor. About 4 m by 2.5 m, z = 0 is the ground."""
    import random
    rnd = random.Random(1984)
    m = Mesh("HarborGear")
    bm = m.bm
    rows, sides = 6, 18                                                                  # the net: a slumped heap in folds
    grid = []
    for r in range(rows + 1):
        q = r / rows
        ring = []
        for a in range(sides):
            g = a * math.tau / sides
            wob = 1 + 0.16 * math.sin(3 * g + 1.0) + 0.1 * math.sin(7 * g + r)
            rad = 0.95 * (1 - q ** 1.6) * wob + 0.02
            ring.append(bm.verts.new((-1.0 + rad * math.cos(g) * 1.15, 0.1 + rad * math.sin(g) * 0.85, -0.04 + 0.5 * q ** 0.8 + (0.05 * math.sin(5 * g + 2 * r) if 0 < r < rows else 0))))
        grid.append(ring)
    fs = []
    for r in range(rows):
        for a in range(sides):
            fs.append(bm.faces.new((grid[r][a], grid[r][(a + 1) % sides], grid[r + 1][(a + 1) % sides], grid[r + 1][a])))
    fs.append(bm.faces.new(grid[rows]))
    bm.normal_update()
    for f in fs:
        f.smooth = True
        if f.normal.dot(f.calc_center_median() - Vector((-1.0, 0.1, -0.4))) < 0:
            f.normal_flip()
    m._tag(fs, "t_net_heap")
    for k in range(9):                                                                   # a line of cork floats over it
        g = k / 8
        m.cyl("t_cork", (-1.85 + 1.7 * g, 0.1 + 0.35 * math.sin(g * 7), 0.03 + 0.44 * math.sin(g * math.pi) ** 0.8), 0.045, 0.09, sides=8, rot=Matrix.Rotation(1.2 * g, 4, "Z") @ Matrix.Rotation(1.57, 4, "X"))
    for cx, cy, rad, n in ((0.35, -0.75, 0.3, 4), (1.15, 0.85, 0.24, 3)):                 # coils of rope
        pts = [Vector((cx + (rad - 0.012 * k / 10) * math.cos(k * math.tau / 12), cy + (rad - 0.012 * k / 10) * math.sin(k * math.tau / 12), 0.02 + 0.042 * k / 12)) for k in range(12 * n + 4)]
        m.rope(pts, 0.026, sides=6)
    for q, (x, y, z, r) in enumerate(((0.75, 0.1, 0.0, 0.05), (0.78, 0.12, 0.24, -0.08), (0.74, 0.08, 0.48, 0.1), (1.5, -0.05, 0.0, -0.25))):       # fish boxes
        c, s_ = math.cos(r), math.sin(r)
        for dx, dy, sx, sy in ((0, -0.2, 0.66, 0.02), (0, 0.2, 0.66, 0.02), (-0.33, 0, 0.02, 0.42), (0.33, 0, 0.02, 0.42)):
            m.box("t_wood_gray", (x + dx * c - dy * s_, y + dx * s_ + dy * c, z + 0.12), (sx, sy, 0.23), rot=(0, 0, r))
        m.box("t_wood_gray", (x, y, z + 0.02), (0.66, 0.4, 0.02), rot=(0, 0, r))
    for x in (-0.55, 0.85):                                                               # oars across two trestles
        for sgn in (-1, 1):
            m.beam("t_wood_old", (x, -1.35 + sgn * 0.26, -0.05), (x, -1.35, 0.72), 0.05)
        m.beam("t_wood_old", (x, -1.6, 0.68), (x, -1.1, 0.68), 0.05)
    for y, t in ((-1.48, 0.0), (-1.34, 0.1), (-1.2, -0.06)):
        m.beam("t_wood", (-1.3 + t, y, 0.735), (1.0 + t, y + 0.02, 0.735), 0.045)
        m.box("t_wood", (1.3 + t, y + 0.02, 0.735), (0.66, 0.12, 0.022))
    for x, y, r, mat in ((-0.15, 0.95, 0.19, "t_red"), (0.25, 1.1, 0.16, "t_white"), (-0.55, 1.15, 0.17, "t_red")):                   # buoys
        b = bmesh.ops.create_uvsphere(bm, u_segments=12, v_segments=8, radius=r)
        for v in b["verts"]:
            v.co = Vector((v.co.x + x, v.co.y + y, v.co.z * 1.15 + r * 1.1))
        m._tag({f for v in b["verts"] for f in v.link_faces}, mat)
        for f in {f for v in b["verts"] for f in v.link_faces}:
            f.smooth = True
        m.beam("t_wood_old", (x, y, r * 2.1), (x + 0.04, y, r * 2.1 + 0.22), 0.025)
    m.beam("t_iron", (1.75, -0.95, 0.06), (1.05, -0.55, 0.1), 0.05)                       # the anchor
    m.beam("t_iron", (1.1, -0.85, 0.1), (1.0, -0.3, 0.1), 0.045)
    for a in range(5):
        g0, g1 = -1.1 + 0.44 * a, -1.1 + 0.44 * (a + 1)
        p = lambda g: (1.75 + (0.36 * math.cos(g) - 0.36) * 0.868 - 0.36 * math.sin(g) * 0.496, -0.95 - (0.36 * math.cos(g) - 0.36) * 0.496 - 0.36 * math.sin(g) * 0.868, 0.06)
        m.beam("t_iron", p(g0), p(g1), 0.055)
    return m.finish(recalc=False)


SEABED_MODELS = [("BankWillowBare", c_bankwillowbare), ("ReedsWinter", c_reedswinter), ("SnowmeltIce", c_snowmeltice), ("CampTripod", c_camptripod), ("LilyPads", c_lilypads), ("PondLog", c_pondlog), ("FishingSloop", c_fishingsloop), ("HarborGear", c_harborgear), ("SaltPatch", c_saltpatch), ("Sunflower", c_sunflower), ("StoneBridgeRuin", c_stonebridge), ("BrookStones", c_brookstones), ("BankGravel", c_bankgravel), ("FordStones", c_fordstones), ("FordPost", c_fordpost), ("QuarryBlocks", c_quarryblocks), *[("QuarryBench%d" % (q + 1), lambda q=q: _quarrybench(q)) for q in range(4)], ("QuarryDerrick", c_quarryderrick), ("QuarryRubble", c_quarryrubble), ("PoloGoal", c_pologoal), ("PoloLines", c_pololines), ("PoloScore", c_poloscore), ("Reeds", c_reeds), ("ReedBelt", c_reedbelt), ("ReedBed", c_reedbed), ("BankWillow", c_bankwillow), ("CanyonGrass", c_canyongrass), ("MarramClump", c_marram), ("FernPatch", c_fernpatch), ("DeadFall", c_deadfall), ("PicnicTable", c_picnictable), ("PicnicSpread", c_picnicspread), ("HayStack", c_haystack), ("LogBench", c_logbench), ("LaundryLine", c_laundryline), ("Bramble", c_bramble)]
COUNTRY_MODELS += SEABED_MODELS

# ------------------------------------------------------------------ the hidden mer-city (sea floor, reached by the cave)
def _dome(m, mat, c, r, h, segs=32, rings=10, r_in=0.0):
    """Half-ellipsoid shell of quads (outside faces), base radius r, height h, optional open top of radius r_in."""
    bm = m.bm
    rows = []
    t_end = math.acos(min(1.0, r_in / r)) if r_in > 0 else math.pi / 2
    for j in range(rings + 1):
        t = t_end * j / rings
        rr, zz = r * math.cos(t), h * math.sin(t)
        if rr < 1e-4:
            rows.append([bm.verts.new((c[0], c[1], c[2] + zz))])
        else:
            rows.append([bm.verts.new((c[0] + rr * math.cos(2 * math.pi * i / segs), c[1] + rr * math.sin(2 * math.pi * i / segs), c[2] + zz))
                         for i in range(segs)])
    faces = []
    for j in range(rings):
        a, b = rows[j], rows[j + 1]
        for i in range(segs):
            k = (i + 1) % segs
            faces.append(bm.faces.new((a[i], a[k], b[0]) if len(b) == 1 else (a[i], a[k], b[k], b[i])))
    m._tag(faces, mat)


def _ring(m, mat, c, r_in, r_out, z0, z1, gap=None, segs=36, r_in1=None, r_out1=None, cols=None, col_z=None, mat_in=None):
    """A closed thick ring (a round wall), optionally tapering (r_in1/r_out1 at the top) and open over the angle
    gap = (center, half-angle) for a doorway. With cols, add an axis-aligned collider box per segment."""
    bm = m.bm
    r_in1 = r_in if r_in1 is None else r_in1
    r_out1 = r_out if r_out1 is None else r_out1
    if gap:
        a0, a1 = gap[0] + gap[1], gap[0] + 2 * math.pi - gap[1]
        angs = [a0 + (a1 - a0) * i / segs for i in range(segs + 1)]
    else:
        angs = [2 * math.pi * i / segs for i in range(segs)]
    def V(r, a, z):
        return bm.verts.new((c[0] + r * math.cos(a), c[1] + r * math.sin(a), c[2] + z))
    q = [(V(r_out, a, z0), V(r_out1, a, z1), V(r_in1, a, z1), V(r_in, a, z0)) for a in angs]
    faces, inner = [], []
    n = len(q) - (1 if gap else 0)
    for i in range(n):
        A, B = q[i], q[(i + 1) % len(q)]
        for k in range(4):
            (inner if k == 2 and mat_in else faces).append(bm.faces.new([A[k], B[k], B[(k + 1) % 4], A[(k + 1) % 4]]))
        if cols is not None:
            pts = [(r * math.cos(a), r * math.sin(a)) for r in (min(r_in, r_in1), max(r_out, r_out1))
                   for a in (angs[i], angs[(i + 1) % len(angs)], (angs[i] + angs[(i + 1) % len(angs)]) / 2)]
            xs, ys = [p[0] for p in pts], [p[1] for p in pts]
            zb, zt = col_z if col_z else (z0, z1)
            cols.append(((min(xs) + max(xs)) / 2 + c[0], (min(ys) + max(ys)) / 2 + c[1], (zb + zt) / 2 + c[2],
                         max(xs) - min(xs), max(ys) - min(ys), zt - zb))
    if gap:
        faces.append(bm.faces.new(list(q[0])[::-1]))
        faces.append(bm.faces.new(list(q[-1])))
    m._tag(faces, mat)
    if inner:
        m._tag(inner, mat_in)


def _shell_dome(m, mat, c, r, h, t, segs=32, rings=10, mat_in=None):
    """A dome with thickness t, closed at its base, so it looks right from outside and from the room under it."""
    bm = m.bm
    def rows(rr, hh):
        out = []
        for j in range(rings + 1):
            a = (math.pi / 2) * j / rings
            ra, za = rr * math.cos(a), hh * math.sin(a)
            if j == rings:
                out.append([bm.verts.new((c[0], c[1], c[2] + za))])
            else:
                out.append([bm.verts.new((c[0] + ra * math.cos(2 * math.pi * i / segs), c[1] + ra * math.sin(2 * math.pi * i / segs), c[2] + za))
                            for i in range(segs)])
        return out
    o, n = rows(r, h), rows(r - t, h - t)
    faces, inner = [], []
    for R in (o, n):
        faces = inner if (R is n and mat_in) else faces
        for j in range(rings):
            a, b = R[j], R[j + 1]
            for i in range(segs):
                k = (i + 1) % segs
                faces.append(bm.faces.new([a[i], a[k], b[0]] if len(b) == 1 else [a[i], a[k], b[k], b[i]]))
    for i in range(segs):
        k = (i + 1) % segs
        faces.append(bm.faces.new([o[0][i], n[0][i], n[0][k], o[0][k]]))
    m._tag(faces, mat)
    if mat_in:
        m._tag(inner, mat_in)


def _ball(m, mat, c, r, seg=12):
    bm = m.bm
    s = bmesh.ops.create_uvsphere(bm, u_segments=seg, v_segments=max(6, seg * 2 // 3), radius=r)
    bmesh.ops.translate(bm, vec=c, verts=s["verts"])
    m._tag({f for v in s["verts"] for f in v.link_faces}, mat)


def _bar(m, mat, pts, r, sides=6, closed=False):
    """A round bar bent along pts, r thick all along or per point; closed joins the last point to the first."""
    n, rings = len(pts), []
    P = [Vector(p) for p in pts]
    R = r if isinstance(r, (list, tuple)) else [r] * n
    side = None
    for i in range(n):
        d = (P[(i + 1) % n] - P[i - 1]) if closed else P[min(n - 1, i + 1)] - P[max(0, i - 1)]
        d.normalize()
        if side is None:
            side = d.orthogonal()
        side = (side - d * side.dot(d)).normalized()
        up = d.cross(side)
        rings.append([m.bm.verts.new(P[i] + (side * math.cos(TAU_ * k / sides) + up * math.sin(TAU_ * k / sides)) * R[i]) for k in range(sides)])
    faces = set()
    for i in range(n if closed else n - 1):
        a, b = rings[i], rings[(i + 1) % n]
        turn = 0                                                  # a closed ring's last joint lines up with the first
        if closed and i == n - 1:
            turn = min(range(sides), key=lambda t: (a[0].co - b[t].co).length)
        for k in range(sides):
            faces.add(m.bm.faces.new((a[k], a[(k + 1) % sides], b[(k + 1 + turn) % sides], b[(k + turn) % sides])))
    if not closed:
        faces.add(m.bm.faces.new(rings[0][::-1]))
        faces.add(m.bm.faces.new(rings[-1]))
    m._tag(faces, mat)


TAU_ = 2 * math.pi


def _porthole(m, a, z, r, d_out, d_in=None, lean=0.0):
    """A round window of glowing pearl in a round wall, at the angle a: a pane that swells out of a thick shell frame, with
    scallop ribs fanning up from its foot (B1569). d_out and d_in are the wall's faces from the middle, d_in only where
    the room behind shows; lean tips it back with a wall that narrows upward (outward run for each meter up)."""
    out, across = Vector((math.cos(a), math.sin(a), 0)), Vector((-math.sin(a), math.cos(a), 0))
    up = Vector((out.x * lean, out.y * lean, 1.0)).normalized()
    face = across.cross(up)
    for d, s in ((d_out, 1), (d_in, -1)):
        if d is None:
            continue
        c = out * d + Vector((0, 0, z))
        n = 24
        # a flat wall face round a curved room: the pane starts a little inside it, the frame covers the joint
        P = lambda q, u, h: c + across * (u * math.cos(q)) + up * (u * math.sin(q)) + face * (s * h)
        rings = [[m.bm.verts.new(P(TAU_ * k / n, r * u, h)) for k in range(n)] for u, h in ((1.0, -0.12), (1.0, 0.03), (0.86, 0.08), (0.62, 0.115), (0.32, 0.135))]
        tip, back = m.bm.verts.new(P(0, 0, 0.14)), m.bm.verts.new(P(0, 0, -0.12))
        F = set()
        for i in range(4):
            for k in range(n):
                F.add(m.bm.faces.new((rings[i][k], rings[i][(k + 1) % n], rings[i + 1][(k + 1) % n], rings[i + 1][k])))
        for k in range(n):
            F.add(m.bm.faces.new((rings[4][k], rings[4][(k + 1) % n], tip)))
            F.add(m.bm.faces.new((rings[0][(k + 1) % n], rings[0][k], back)))
        m._tag(F, "m_glow")
        _bar(m, "m_shell", [P(TAU_ * k / n, r * 1.10, 0.03) for k in range(n)], r * 0.19, 8, closed=True)
        for k in range(5):                                        # ribs, following the pane's swell
            q = math.radians(30 + 30 * k)
            foot, end = Vector((0, -0.93)), Vector((math.cos(q), math.sin(q)))
            if k in (0, 4):
                end = Vector((math.cos(q) * 1.0, 0.18))
                end.normalize()
            pts = []
            for i in range(7):
                v = foot.lerp(end, i / 6)
                w = min(1.0, v.length)
                h = 0.03 + 0.11 * (1 - w ** 2.2) + 0.012
                pts.append(c + across * (r * v.x) + up * (r * v.y) + face * (s * h))
            _bar(m, "m_shell", pts, [r * (0.030 + 0.022 * i / 6) for i in range(7)], 6)
        _ball(m, "m_shell", tuple(P(math.radians(270), r * 0.98, 0.10)), r * 0.17, seg=10)


def _pearl_lantern(m, z, r, arms=4):
    """A pearl held in a lantern of shell: a scalloped cup under it, bars bowed round it and a turned cap (B1569)."""
    _turned(m, "m_shell", [(z - r * 1.45, r * 0.26), (z - r * 1.30, r * 0.34), (z - r * 1.12, r * 0.52), (z - r * 0.86, r * 0.80), (z - r * 0.62, r * 0.98),
                           (z - r * 0.66, r * 0.86), (z - r * 0.95, r * 0.30)], sides=30, flutes=10, depth=0.10)
    _ball(m, "m_glow", (0, 0, z), r * 0.86, seg=20)
    for k in range(arms):
        a = TAU_ * (k + 0.5) / arms
        pts = [(r * w * math.cos(a), r * w * math.sin(a), z + r * h) for w, h in ((0.78, -0.74), (1.02, -0.35), (1.10, 0.05), (1.00, 0.48), (0.74, 0.86), (0.40, 1.10))]
        _bar(m, "m_shell", pts, r * 0.075, 6)
    _turned(m, "m_shell", [(z + r * 0.98, r * 0.20), (z + r * 1.00, r * 0.62), (z + r * 1.08, r * 0.64), (z + r * 1.20, r * 0.44), (z + r * 1.42, r * 0.22), (z + r * 1.50, r * 0.24),
                           (z + r * 1.62, r * 0.10), (z + r * 1.95, r * 0.02)], sides=24)


MER_FLOOR = 0.15          # room floor of the mer buildings, above their footing (B528)
MER_ROOMS = ["Home", "Pearl", "Library", "Tea", "Shrine", "Loom"]


def _mer_room(m, kind, cols):
    """Furniture of one dome room (B528). Door at -y; the way from the door to the middle stays clear for a horse."""
    import random
    import mer_room_art as soft
    rnd = random.Random("mer room " + kind)
    F = MER_FLOOR
    RX = Matrix.Rotation(math.radians(90), 4, 'X')
    def hit(x, y, z0, sx, sy, h):
        cols.append((x, y, z0 + h / 2, sx, sy, h))
    def table(x, y, r, h=0.72, mat="m_shell"):
        m.cyl("m_stone", (x, y, F), r * 0.45, 0.08, sides=14, r1=r * 0.3)                    # foot, stem, top with a rim
        m.cyl(mat, (x, y, F + 0.08), r * 0.16, h - 0.16, sides=10)
        m.cyl(mat, (x, y, F + h - 0.1), r * 0.5, 0.05, sides=16, r1=r)
        m.cyl("m_mosaic", (x, y, F + h - 0.05), r, 0.05, sides=20)
        hit(x, y, F, 1.6 * r, 1.6 * r, h)
    def stool(x, y, mat="m_shell"):
        m.cyl("m_stone", (x, y, F), 0.2, 0.3, sides=10, r1=0.13)
        m.cyl(mat, (x, y, F + 0.3), 0.15, 0.14, sides=14, r1=0.27)                           # a cupped shell seat
        soft.cushion(m, "m_silk", (x, y, F + 0.405), (0.50, 0.50, 0.085), square=False, sag=0.12, nu=18, nv=6)
        seat_at(x, y, F + 0.44, 0.0, -1.0, 0.4, 0.4, 0.44, back=False)
        hit(x, y, F, 0.45, 0.45, 0.45)
    def bench(x, y, length, along_x=True, mat="m_shell"):
        sx, sy = (length, 0.42) if along_x else (0.42, length)
        m.box(mat, (x, y, F + 0.4), (sx, sy, 0.09))
        if along_x:
            seats_along(x - length / 2 + 0.2, y, x + length / 2 - 0.2, y, F + 0.445, 0.0, -1.0, 0.42, 0.445, back=False)
        else:
            seats_along(x, y - length / 2 + 0.2, x, y + length / 2 - 0.2, F + 0.445, -1.0, 0.0, 0.42, 0.445, back=False)
        for e in (-1, 1):
            ex, ey = (x + e * (length / 2 - 0.2), y) if along_x else (x, y + e * (length / 2 - 0.2))
            m.box("m_stone", (ex, ey, F + 0.18), (0.14, 0.36, 0.36) if along_x else (0.36, 0.14, 0.36))
        hit(x, y, F, sx, sy, 0.45)
    def shelves(x, y, w, along_x=True, face=-1, h=2.1, fill="jars"):
        """Open shelf unit: two sides, a back and four boards, standing against the wall; face = side it opens to."""
        d = 0.42
        size = lambda a, b, c: (a, b, c) if along_x else (b, a, c)
        off = lambda u, v: (x + u, y + v) if along_x else (x + v, y + u)
        for e in (-1, 1):
            m.box("m_shell", (*off(e * (w / 2 - 0.04), 0), F + h / 2), size(0.08, d, h))
        m.box("m_stone", (*off(0, -face * (d / 2 - 0.03)), F + h / 2), size(w, 0.06, h))
        soft.scallop(m, "m_shell", (*off(0, -face * 0.14), F + h - 0.02), (0, face, 0) if along_x else (face, 0, 0), w * 0.42, 0.14, squash=0.62)   # scallop crest on top
        for j in range(4):
            z = F + 0.12 + j * (h - 0.25) / 3
            m.box("m_shell", (*off(0, 0), z), size(w - 0.1, d - 0.04, 0.05))
            if j == 3:
                continue
            n = int((w - 0.3) / 0.24)
            for k in range(n):
                u = -w / 2 + 0.22 + k * (w - 0.44) / max(1, n - 1)
                px, py = off(u, face * 0.04)
                if fill == "scrolls":
                    rot = RX if along_x else Matrix.Rotation(math.radians(90), 4, 'Y')
                    m.cyl("m_shell" if (k + j) % 3 else "m_kelp", (px, py, z + 0.1), 0.065, 0.3, sides=8,
                          rot=rot @ Matrix.Translation((0, 0, -0.15)))
                    m.cyl("m_coral", (px, py, z + 0.1), 0.07, 0.05, sides=8, rot=rot @ Matrix.Translation((0, 0, -0.025)))
                elif (k + j) % 4 == 0:
                    _ball(m, "m_glow", (px, py, z + 0.14), 0.09, seg=10)
                    m.cyl("m_shell", (px, py, z + 0.025), 0.1, 0.05, sides=10, r1=0.06)
                else:
                    c = ("m_coral", "m_mosaic", "m_stone")[(k + 2 * j) % 3]
                    hh = 0.16 + 0.06 * ((k + j) % 3)
                    m.cyl(c, (px, py, z + 0.025), 0.07, hh, sides=10, r1=0.09)
                    m.cyl(c, (px, py, z + 0.025 + hh), 0.09, 0.05, sides=10, r1=0.05)
        hit(*off(0, 0), F, *size(w, d, h)[:2], h)
    def pearl_lamp(x, y, h=1.5):
        m.cyl("m_stone", (x, y, F), 0.2, 0.1, sides=12, r1=0.12)
        m.cyl("m_shell", (x, y, F + 0.1), 0.05, h - 0.2, sides=8)
        m.cyl("m_shell", (x, y, F + h - 0.12), 0.05, 0.1, sides=12, r1=0.17)
        _ball(m, "m_glow", (x, y, F + h + 0.1), 0.17)
        hit(x, y, F, 0.3, 0.3, h)
    # all rooms: pearl sconces in shell cups on the wall, a tiled rug, kelp hanging by the door
    for a_deg in (15, 165):
        a = math.radians(a_deg)
        x, y = 4.2 * math.cos(a), 4.2 * math.sin(a)
        m.cyl("m_shell", (x * 0.985, y * 0.985, F + 1.95), 0.08, 0.14, sides=12, r1=0.2)
        _ball(m, "m_glow", (x * 0.985, y * 0.985, F + 2.2), 0.15)
    m.cyl("m_mosaic", (0, 0.2, F), 1.7, 0.015, sides=28)
    m.cyl("m_shell", (0, 0.2, F), 1.2, 0.022, sides=28)
    m.cyl("m_mosaic", (0, 0.2, F), 0.7, 0.03, sides=28)
    soft.inlay(m, ("m_mosaic",), (0, 0.2), 0.76, 1.14, 32, F + 0.024)                     # a border of leaf-shaped tiles
    for sx in (-1, 1):
        for k in range(3):
            a = math.radians(270 + sx * (26 + 5 * k))
            soft.strand(m, (4.27 * math.cos(a), 4.27 * math.sin(a), F + 3.08), (-math.cos(a), -math.sin(a), 0), 1.55 - 0.3 * k, rnd, blades=12 - 2 * k, size=1.15)
    if kind == "Home":
        bx, by = 2.3, 1.7                                                                    # shell bed with a scallop headboard
        m.box("m_stone", (bx, by, F + 0.16), (1.3, 2.15, 0.32))
        m.box("m_shell", (bx, by, F + 0.36), (1.4, 2.25, 0.1))
        soft.cushion(m, "m_silk_pale", (bx, by, F + 0.40), (1.34, 2.16, 0.20), nu=36, nv=8)        # a filled mattress
        soft.blanket(m, "m_silk", (bx, by + 0.36, F + 0.60), 0.755, 1.54, 0.25, rnd)
        soft.cushion(m, "m_silk_pale", (bx, by + 0.38, F + 0.575), (1.46, 0.24, 0.10), nu=28, nv=6)   # the sheet turned down over its edge
        for sx in (-1, 1):
            soft.cushion(m, "m_silk_pale", (bx + sx * 0.325, by + 0.76, F + 0.58), (0.62, 0.42, 0.17), turn=sx * 0.07, sag=0.2)
        soft.scallop(m, "m_shell", (bx, by + 1.17, F + 0.34), (0, -1, 0), 0.92, 0.09, ribs=13)
        hit(bx, by, F, 1.4, 2.25, 0.6)
        table(-2.2, 1.4, 0.65)
        m.cyl("m_coral", (-2.2, 1.4, F + 0.72), 0.1, 0.22, sides=10, r1=0.14)                 # a vase of sea grass
        soft.grass(m, "m_kelpleaf", (-2.2, 1.4, F + 0.88), rnd, n=18, h=0.5, spread=0.09)
        stool(-3.1, 1.7)
        stool(-1.5, 0.7)
        shelves(0, 3.8, 1.9, face=-1)
        pearl_lamp(3.3, 0.2, 1.3)
        m.cyl("m_stone", (-3.0, 2.9, F), 0.42, 0.5, sides=14, r1=0.5)                         # a clam chest
        m.cyl("m_shell", (-3.0, 2.9, F + 0.5), 0.5, 0.22, sides=14, r1=0.2)
        hit(-3.0, 2.9, F, 0.9, 0.9, 0.7)
    elif kind == "Pearl":
        m.box("m_shell", (0, 2.2, F + 0.48), (3.4, 0.7, 0.96))                                # counter: paneled front, tiled band, stone top
        m.box("m_mosaic", (0, 1.84, F + 0.62), (3.3, 0.03, 0.22))
        for k in range(5):
            m.box("m_stone", (-1.5 + k * 0.75, 1.83, F + 0.48), (0.08, 0.05, 0.96))
        m.box("m_stone", (0, 2.2, F + 0.99), (3.6, 0.86, 0.07))
        hit(0, 2.2, F, 3.6, 0.86, 1.03)
        for k in range(5):
            x = -1.4 + k * 0.7
            m.cyl("m_shell", (x, 2.15, F + 1.025), 0.05, 0.05, sides=10, r1=0.15)             # pearls on shell dishes
            _ball(m, "m_glow", (x, 2.15, F + 1.14 + 0.03 * (k % 3)), 0.08 + 0.03 * (k % 3))
        m.cyl("m_coral", (1.55, 2.4, F + 1.025), 0.07, 0.3, sides=8, r1=0.02)                 # a necklace stand
        m.cyl("m_shell", (1.55, 2.4, F + 1.25), 0.13, 0.02, sides=12)
        for sx in (-1, 1):                                                                 # giant clams showing a pearl
            x = sx * 3.0
            m.cyl("m_stone", (x, 0.3, F), 0.4, 0.55, sides=14, r1=0.3)
            m.cyl("m_shell", (x, 0.3, F + 0.55), 0.25, 0.22, sides=18, r1=0.55)
            _ball(m, "m_glow", (x, 0.3, F + 0.86), 0.16)
            soft.scallop(m, "m_shell", (x + sx * 0.44, 0.3, F + 0.68), (-sx, 0, 0), 0.58, 0.09, ribs=9)
            hit(x, 0.3, F, 1.0, 1.0, 1.0)
        shelves(-1.15, 3.85, 1.9, face=-1)
        shelves(1.15, 3.85, 1.9, face=-1)
    elif kind == "Library":
        shelves(-1.05, 3.9, 1.9, face=-1, h=2.4, fill="scrolls")
        shelves(1.05, 3.9, 1.9, face=-1, h=2.4, fill="scrolls")
        shelves(-3.75, 1.5, 1.8, along_x=False, face=1, h=2.4, fill="scrolls")
        shelves(3.75, 1.5, 1.8, along_x=False, face=-1, h=2.4, fill="scrolls")
        m.box("m_stone", (0, 1.5, F + 0.36), (0.3, 0.5, 0.72))                                # reading table on a stone leg
        m.box("m_shell", (0, 1.5, F + 0.74), (1.9, 0.85, 0.07))
        hit(0, 1.5, F, 1.9, 0.85, 0.78)
        m.cyl("m_shell", (-0.4, 1.5, F + 0.81), 0.06, 0.5, sides=8, rot=Matrix.Rotation(math.radians(90), 4, 'Y') @ Matrix.Translation((0, 0, -0.25)))
        m.box("m_shell", (0.35, 1.45, F + 0.785), (0.5, 0.36, 0.01))                           # an open scroll
        _ball(m, "m_glow", (0.8, 1.7, F + 0.9), 0.1)
        bench(0, 0.75, 1.6)
        bench(0, 2.3, 1.6)
    elif kind == "Tea":
        for x, y in ((-2.3, 1.0), (2.3, 1.0), (0, 2.7)):                                    # low tables with a pot and cups, cushions round them
            table(x, y, 0.6, h=0.42)
            m.cyl("m_coral", (x, y, F + 0.42), 0.1, 0.05, sides=10, r1=0.13)
            _ball(m, "m_coral", (x, y, F + 0.56), 0.13, seg=10)
            m.beam("m_coral", (x + 0.1, y, F + 0.55), (x + 0.26, y, F + 0.66), 0.035)
            for k in range(3):
                a = math.radians(120 * k + 40)
                m.cyl("m_shell", (x + 0.35 * math.cos(a), y + 0.35 * math.sin(a), F + 0.42), 0.035, 0.06, sides=8, r1=0.05)
                cx, cy = x + 0.95 * math.cos(a), y + 0.95 * math.sin(a)
                soft.cushion(m, ("m_silk", "m_silk_pale")[k % 2], (cx, cy, F), (0.68, 0.68, 0.19), square=False, sag=0.14)
        m.lathe("m_stone", [(Vector((-2.6, 3.0, F)), 0.3), (Vector((-2.6, 3.0, F + 0.4)), 0.5),
                            (Vector((-2.6, 3.0, F + 0.9)), 0.38), (Vector((-2.6, 3.0, F + 1.15)), 0.2)], sides=14, tip=False)
        m.cyl("m_shell", (-2.6, 3.0, F + 1.15), 0.2, 0.08, sides=14, r1=0.26)
        hit(-2.6, 3.0, F, 1.0, 1.0, 1.2)
        shelves(2.3, 3.45, 1.5, face=-1, h=1.7)
        pearl_lamp(-3.6, 0.0)
        pearl_lamp(3.6, 0.0)
    elif kind == "Shrine":
        m.cyl("m_stone", (0, 2.6, F), 1.5, 0.16, sides=24)                                    # stepped dais and pedestal with the great pearl
        m.cyl("m_shell", (0, 2.6, F + 0.16), 1.1, 0.16, sides=24)
        m.cyl("m_stone", (0, 2.6, F + 0.32), 0.5, 0.75, sides=16, r1=0.36)
        m.cyl("m_shell", (0, 2.6, F + 1.07), 0.3, 0.2, sides=18, r1=0.62)
        soft.scallop(m, "m_shell", (0, 2.98, F + 1.1), (0, 1, 0.0), 0.92, thick=0.24, ribs=13)     # the open shell it lies in
        _ball(m, "m_glow", (0, 2.56, F + 1.55), 0.36, seg=24)
        hit(0, 2.6, F, 2.2, 2.2, 1.9)
        for sx in (-1, 1):
            bench(sx * 2.3, 0.4, 1.8, along_x=False)
            m.cyl("m_stone", (sx * 1.9, 3.3, F), 0.3, 0.12, sides=12)                        # shell pillars with pearls
            m.cyl("m_shell", (sx * 1.9, 3.3, F + 0.12), 0.17, 2.4, sides=12, r1=0.14)
            m.cyl("m_shell", (sx * 1.9, 3.3, F + 2.52), 0.14, 0.12, sides=12, r1=0.26)
            _ball(m, "m_glow", (sx * 1.9, 3.3, F + 2.8), 0.18)
            hit(sx * 1.9, 3.3, F, 0.5, 0.5, 2.6)
            for k in range(3):                                                             # offerings: small shells and coral
                q = (sx * (0.72 + 0.24 * k), 1.72 + 0.17 * k, F + (0.32 if k == 0 else 0.16))
                if k % 2:
                    _ball(m, "m_shell", (q[0], q[1], q[2] + 0.05), 0.055, seg=12)
                else:
                    soft.scallop(m, "m_shell", q, (sx * 0.3, -1, 0), 0.11, thick=0.035, ribs=7)
    elif kind == "Loom":
        for sx in (-1, 1):                                                                 # the loom frame on the back wall
            m.cyl("m_shell", (sx * 1.25, 3.4, F), 0.09, 2.35, sides=10)
            m.box("m_stone", (sx * 1.25, 3.4, F + 0.05), (0.3, 0.5, 0.1))
        m.cyl("m_shell", (0, 3.4, F + 2.25), 0.08, 2.8, sides=10, rot=Matrix.Rotation(math.radians(90), 4, 'Y') @ Matrix.Translation((0, 0, -1.4)))
        m.cyl("m_shell", (0, 3.4, F + 0.5), 0.07, 2.8, sides=10, rot=Matrix.Rotation(math.radians(90), 4, 'Y') @ Matrix.Translation((0, 0, -1.4)))
        m.box("m_silk", (0, 3.42, F + 0.95), (2.2, 0.035, 0.9))                               # woven cloth below, warp threads above
        m.box("m_mosaic", (0, 3.41, F + 1.38), (2.2, 0.04, 0.08))
        for k in range(15):
            x = -1.05 + k * 0.15
            m.beam("m_silk" if k % 2 else "m_silk_pale", (x, 3.42, F + 1.4), (x, 3.42, F + 2.25), 0.014)
        hit(0, 3.4, F, 2.8, 0.5, 2.4)
        stool(0, 2.6)
        for x, y in ((-2.9, 1.2), (2.9, 1.6), (-2.5, 2.6)):                                 # baskets of kelp thread
            coil = [(Vector((x, y, F + 0.45 * i / 28)), 0.34 + 0.10 * (i / 28) ** 0.8 + (0.014 if i % 4 in (1, 2) else -0.004)) for i in range(29)]
            m.lathe("t_rope", coil + [(Vector((x, y, F + 0.44)), 0.40), (Vector((x, y, F + 0.40)), 0.39)], sides=20, jitter=0.006, tip=False)   # coiled rope
            for k in range(4):
                _ball(m, ("m_silk", "m_silk_rose", "m_silk_pale", "m_silk")[k], (x + 0.16 * math.cos(k * 1.7), y + 0.16 * math.sin(k * 1.7), F + 0.47), 0.15, seg=8)
            hit(x, y, F, 0.85, 0.85, 0.6)
        bench(2.5, 0.0, 1.5, along_x=False)
        for k in range(3):                                                                 # finished cloth over a rail on the wall
            a = math.radians(145 + 9 * k)
            o, t = Vector((math.cos(a), math.sin(a), 0)), Vector((-math.sin(a), math.cos(a), 0))
            _bar(m, "m_shell", [o * 4.1 + t * u + Vector((0, 0, 1)) * (F + 1.48) for u in (-0.33, -0.15, 0.15, 0.33)], 0.03, 8)
            for u in (-0.3, 0.3):
                m.beam("m_shell", o * 4.1 + t * u + Vector((0, 0, 1)) * (F + 1.48), o * 4.36 + t * u + Vector((0, 0, 1)) * (F + 1.48), 0.035)
            soft.hanging(m, ("m_silk", "m_silk_pale", "m_silk_rose")[k], (4.1 * math.cos(a), 4.1 * math.sin(a), F + 1.5), (-math.sin(a), math.cos(a), 0), 0.5, 1.02 - 0.1 * k, rnd,
                         (-math.cos(a), -math.sin(a), 0), back=0.12)
        pearl_lamp(-3.5, -0.3)


def _footing(m, mat, seed, door):
    """The footing round a mer house: single worn slabs of uneven reach, height and tilt, a few of them gone under the sand,
    where one smooth ring looked poured. Level with the sill in front of the door."""
    import random
    rnd = random.Random("mer footing " + str(seed))
    a = door + 0.34
    while a < door + math.tau - 0.34:
        wide = min(rnd.uniform(0.13, 0.27), door + math.tau - 0.34 - a)
        if wide < 0.06:
            break
        b = a + wide - 0.012
        out, top = 5.3 + rnd.uniform(-0.12, 0.2), MER_FLOOR - rnd.uniform(0.01, 0.10)
        if rnd.random() < 0.14:
            top -= 0.10
        lean = rnd.uniform(0.02, 0.10)
        q = lambda r_, t, z: m.bm.verts.new((r_ * math.cos(t), r_ * math.sin(t), z))
        u = [q(4.9, a, top), q(4.9, b, top), q(out, b - 0.015, top - lean), q(out + rnd.uniform(-0.06, 0.06), a + 0.015, top - lean)]
        w = [q(4.9, a, -0.4), q(4.9, b, -0.4), q(out + 0.08, b, -0.4), q(out + 0.08, a, -0.4)]
        faces = [u] + [(u[i], w[i], w[(i + 1) % 4], u[(i + 1) % 4]) for i in range(4)]
        made = [m.bm.faces.new(f_) for f_ in faces]
        bmesh.ops.recalc_face_normals(m.bm, faces=made)
        if made[0].normal.z < 0:
            bmesh.ops.reverse_faces(m.bm, faces=made)
        m._tag(made, mat)
        a += wide
    sill = [(-1.7, -5.02), (1.7, -5.02), (1.62, -5.42), (-1.62, -5.42)]                         # one broad step at the door
    u, w = [m.bm.verts.new((x, y, MER_FLOOR)) for x, y in sill], [m.bm.verts.new((x, y, -0.4)) for x, y in sill]
    made = [m.bm.faces.new(f_) for f_ in [u[::-1]] + [(u[i], u[(i + 1) % 4], w[(i + 1) % 4], w[i]) for i in range(4)]]
    bmesh.ops.recalc_face_normals(m.bm, faces=made)
    if made[0].normal.z < 0:
        bmesh.ops.reverse_faces(m.bm, faces=made)
    m._tag(made, mat)


def mer_dome(kind="Home"):
    """A walk-in mer house (B528): stone wall with a real doorway at the front (-y), a dome over the room."""
    m = Mesh("MerDome" + kind)
    cols = []
    gap = (math.radians(270), math.asin(1.25 / 4.8))
    _ring(m, "m_stone", (0, 0, 0), 4.3, 5.02, -0.5, MER_FLOOR, segs=32, r_out1=4.98)             # footing (and threshold)
    _footing(m, "m_stone", kind, math.radians(270))
    m.cyl("m_mosaic", (0, 0, -0.2), 4.4, 0.2 + MER_FLOOR, sides=32)                             # tiled floor
    _ring(m, "m_stone", (0, 0, 0), 4.35, 4.8, MER_FLOOR, 3.3, gap=gap, segs=36, cols=cols, col_z=(MER_FLOOR, 3.65), mat_in="m_shell")
    _ring(m, "m_mosaic", (0, 0, 0), 4.31, 4.36, MER_FLOOR + 1.05, MER_FLOOR + 1.3, gap=gap, segs=36)       # tiled band round the room
    _ring(m, "m_stone", (0, 0, 0), 4.29, 4.36, MER_FLOOR, MER_FLOOR + 0.18, gap=gap, segs=36)             # stone skirting
    # The cornice, also the lintel over the door. B1984: a moulded profile with a row of dentils under its top
    # slab, in place of one plain band, so the dome sits on carved stone and its underside catches shadow.
    _ring(m, "m_growth", (0, 0, 0), 4.35, 4.96, 3.3, 3.41, segs=32)
    _ring(m, "m_growth", (0, 0, 0), 4.35, 4.88, 3.41, 3.54, segs=32)
    _ring(m, "m_growth", (0, 0, 0), 4.35, 5.2, 3.54, 3.65, segs=32, r_out1=5.12)
    for k in range(56):
        a = 2 * math.pi * (k + 0.5) / 56
        m.box("m_shell", (4.97 * math.cos(a), 4.97 * math.sin(a), 3.475), (0.2, 0.2, 0.11), rot=(0, 0, a))
    _shell_dome(m, "m_mosaic", (0, 0, 3.65), 4.9, 4.2, 0.35, mat_in="m_shell")              # tiled like fish scales
    m.cyl("m_shell", (0, 0, 5.1), 0.03, 2.4, sides=6)                                        # a ring of pearls hanging from the dome
    _ring(m, "m_shell", (0, 0, 0), 0.72, 0.8, 5.0, 5.1, segs=20)
    for k in range(6):
        a = math.radians(60 * k)
        m.beam("m_shell", (0, 0, 5.9), (0.76 * math.cos(a), 0.76 * math.sin(a), 5.08), 0.02)
        _ball(m, "m_glow", (0.76 * math.cos(a), 0.76 * math.sin(a), 4.9), 0.13, seg=10)
    m.cyl("m_glow", (0, 0, 7.75), 0.45, 0.5, sides=28, r1=0.3)                               # pearl finial
    m.cyl("m_growth", (0, 0, 8.2), 0.5, 0.6, sides=28, r1=0.05)
    for sx in (-1, 1):                                                                       # shell door posts
        m.cyl("m_column", (sx * 1.42, -4.92, MER_FLOOR), 0.2, 3.01, sides=16)
    for k in range(8):                                                                       # round windows that glow, through the wall
        a = math.radians(45 * k + 22.5)
        if abs(a - math.radians(270)) < 0.5:
            continue
        _porthole(m, a, 2.2, 0.42, 4.80, 4.35)
    _mer_room(m, kind, cols)
    # what the sea grows on the outside (B1984): barnacles low on the wall, sea grass round the footing, kelp under the cornice
    import random
    import mer_growth
    import mer_room_art as soft
    from mathutils import noise
    wild, door = random.Random("mer dome outside " + kind), (math.radians(270), 0.42)
    mer_growth.barnacles(m, wild, (0, 0, 0), lambda z: 4.8, 1.7, clumps=34, each=8, skip=door, spread=0.03)
    for k in range(40):
        a = math.tau * (k + wild.uniform(0.0, 0.9)) / 40
        if abs((a - door[0] + math.pi) % math.tau - math.pi) < door[1] or wild.random() < 0.35:
            continue
        soft.grass(m, "m_seagrass", (5.42 * math.cos(a), 5.42 * math.sin(a), 0.0), wild, n=9, h=wild.uniform(0.3, 0.6), spread=0.12)
    for k in range(1, 8):
        a = math.radians(45 * k + 270) + wild.uniform(-0.12, 0.12)
        for j in range(wild.choice((1, 2, 3))):
            b = a + 0.045 * j
            soft.strand(m, (4.92 * math.cos(b), 4.92 * math.sin(b), 3.34), (math.cos(b), math.sin(b), 0), wild.uniform(0.6, 1.5), wild, blades=8)
    # weed rooted along the top of the cornice, and short fringes of it over the edge: a clean carved ring read as new
    for k in range(46):
        a = wild.uniform(0, math.tau)
        if noise.noise(Vector((math.cos(a) * 1.7, math.sin(a) * 1.7, 3.1 * MER_ROOMS.index(kind)))) < -0.06:
            continue
        soft.grass(m, "m_seagrass", (5.06 * math.cos(a), 5.06 * math.sin(a), 3.64), wild, n=7, h=wild.uniform(0.14, 0.34), spread=0.16)
        if k % 3 == 0:
            soft.strand(m, (5.2 * math.cos(a), 5.2 * math.sin(a), 3.66), (math.cos(a), math.sin(a), 0), wild.uniform(0.3, 0.75), wild, blades=5)
    # lived-in touches every dome shares (B1984): strings of small pearls looped under the cornice, kelp garlands
    # hanging beside the windows, and a coral in a stone urn each side of the door
    import random
    import mer_room_art as soft
    rnd = random.Random("mer dome " + kind)
    for k in range(16):
        a0, a1 = math.radians(22.5 * k), math.radians(22.5 * (k + 1))
        if min(abs(a0 - math.radians(270)), abs(a1 - math.radians(270))) < 0.2:
            continue
        for j in range(1, 8):
            a = a0 + (a1 - a0) * j / 8
            z = 3.22 - 0.26 * math.sin(math.pi * j / 8)
            _ball(m, "m_glow" if j == 4 else "m_shell", (4.22 * math.cos(a), 4.22 * math.sin(a), z), 0.045 if j != 4 else 0.07, seg=6)
    for k in range(8):
        a = math.radians(45 * k)
        if abs(a - math.radians(270)) < 0.6:
            continue
        x, y = 4.2 * math.cos(a), 4.2 * math.sin(a)
        soft.garland(m, (4.33 * math.cos(a), 4.33 * math.sin(a), 3.27), (-math.cos(a), -math.sin(a), 0), rnd, (0.75, 1.05, 0.85))   # three strands of kelp
    for sgn, mats in ((-1, ("t_coral_pink", "t_coral_red")), (1, ("t_coral_purple", "t_coral_yellow"))):
        a = math.radians(270 + sgn * 27)
        ux, uy = 3.75 * math.cos(a), 3.75 * math.sin(a)
        m.cyl("m_stone", (ux, uy, MER_FLOOR), 0.16, 0.12, sides=12, r1=0.26)
        m.cyl("m_stone", (ux, uy, MER_FLOOR + 0.12), 0.26, 0.34, sides=12, r1=0.3)
        m.cyl("m_shell", (ux, uy, MER_FLOOR + 0.46), 0.32, 0.05, sides=12, r1=0.27)
        for j in range(9):                                                                    # a branching coral
            b = 2.4 * j
            lean = 0.1 + 0.035 * j
            top = (ux + lean * math.cos(b), uy + lean * math.sin(b), MER_FLOOR + 0.95 + 0.07 * (j % 4))
            mid = (ux + 0.5 * lean * math.cos(b), uy + 0.5 * lean * math.sin(b), MER_FLOOR + 0.72)
            m.beam(mats[j % 2], (ux, uy, MER_FLOOR + 0.48), mid, 0.045)
            m.beam(mats[j % 2], mid, top, 0.032)
            m.beam(mats[j % 2], mid, (top[0] + 0.1 * math.sin(b), top[1] - 0.1 * math.cos(b), top[2] - 0.12), 0.024)
        cols.append((ux, uy, MER_FLOOR + 0.3, 0.6, 0.6, 0.6))
    cols.append((0, 0, MER_FLOOR - 0.1, 8.6, 8.6, 0.2))                                         # floor
    return m.finish(), cols


def mer_spire():
    """A walk-in mer tower (B528): a round room with a doorway, solid shell stairs winding up the wall, and a small
    lookout room on the floor above that you can climb to on foot."""
    import random
    import mer_room_art as soft
    rnd = random.Random("mer spire")
    m = Mesh("MerSpire")
    cols = []
    UP = 4.0                                                                                  # upper floor level
    _ring(m, "m_stone", (0, 0, 0), 2.5, 3.6, -0.5, MER_FLOOR, segs=24, r_out1=3.3)
    m.cyl("m_mosaic", (0, 0, -0.2), 2.6, 0.2 + MER_FLOOR, sides=24)
    h0 = 3.9 - MER_FLOOR
    _ring(m, "m_stone", (0, 0, 0), 2.6, 3.0, MER_FLOOR, 3.9, gap=(math.radians(270), math.asin(1.3 / 3.0)), segs=28,
          r_in1=2.4, r_out1=2.6, cols=cols, mat_in="m_shell")
    _ring(m, "m_shell", (0, 0, 0), 2.35, 2.75, 3.8, 4.1, segs=24)                             # cornice outside, lintel over the door
    # the upper floor: a slab with an opening over the top of the stairs
    well = (math.radians(128), math.radians(76))
    m.cyl("m_mosaic", (0, 0, UP - 0.2), 1.22, 0.2, sides=24)
    _ring(m, "m_mosaic", (0, 0, 0), 1.2, 2.42, UP - 0.2, UP, gap=well, segs=22, cols=cols)
    cols.append((0, 0, UP - 0.1, 1.7, 1.7, 0.2))
    # second tier: the lookout room
    r, h = 2.52, 3.15
    _ring(m, "m_growth", (0, 0, 0), r - 0.34, r, UP - 0.1, 3.9 + h, segs=24, r_in1=2.0, r_out1=r * 0.84,
          cols=cols, mat_in="m_shell")
    m.cyl("m_growth", (0, 0, 3.9 + h - 0.1), r * 0.9, 0.3, sides=36)
    for q in range(4):                                                                        # round windows of glowing pearl, through the wall
        a = math.radians(90 * q + 25)
        _porthole(m, a, 3.9 + h * 0.5, 0.3, r * 0.92, (r - 0.34 + 2.0) / 2, lean=-r * 0.16 / h)
    z, r = 3.9 + h, r * 0.84
    for k in range(2, 6):                                                                    # stacked tapering tiers, like a turret shell
        h = 3.4 - k * 0.25
        m.cyl("m_stone" if k % 2 == 0 else "m_growth", (0, 0, z), r, h, sides=36, r1=r * 0.84)
        m.cyl("m_growth", (0, 0, z + h - 0.1), r * 0.9, 0.3, sides=36)
        for q in range(4):
            a = math.radians(90 * q + 25 * k)
            _porthole(m, a, z + h * 0.5, 0.3 - 0.02 * k, r * 0.905, lean=-r * 0.16 / h)
        z += h
        r *= 0.84
    m.cyl("m_growth", (0, 0, z), r, 3.2, sides=36, r1=0.05)
    m.cyl("m_glow", (0, 0, z + 3.1), 0.35, 0.5, sides=10, r1=0.2)
    for sx in (-1, 1):
        m.cyl("m_column", (sx * 1.45, -3.0, MER_FLOOR), 0.17, h0, sides=16)
        m.cyl("m_stone", (sx * 1.45, -3.0, -0.1), 0.3, 0.24 + MER_FLOOR, sides=16, r1=0.24)
    # B1984: the door posts carry something: a stone lintel out from the wall with a scallop standing on its front
    m.box("m_stone", (0, -2.78, 3.96), (3.5, 0.86, 0.22))
    soft.scallop(m, "m_shell", (0, -3.14, 4.02), (0, -1, 0), 1.15, 0.14, ribs=11, squash=0.72)
    import mer_growth
    wild = random.Random("mer spire outside")
    mer_growth.barnacles(m, wild, (0, 0, 0), lambda z: 3.0 - 0.4 * (z - MER_FLOOR) / h0, 2.4, clumps=26, each=8, skip=(math.radians(270), 0.55), spread=0.04)
    for k in range(26):
        a = math.tau * (k + wild.uniform(0.0, 0.9)) / 26
        if abs((a - math.radians(270) + math.pi) % math.tau - math.pi) > 0.6 and wild.random() < 0.7:
            soft.grass(m, "m_seagrass", (3.62 * math.cos(a), 3.62 * math.sin(a), 0.0), wild, n=9, h=wild.uniform(0.3, 0.6), spread=0.12)
    # solid shell stairs up the wall, from the right of the door round the back to the upper floor (rise 0.275)
    steps = 14
    for k in range(steps):
        a = math.radians(-40 + 17.6 * k)
        top = MER_FLOOR + (UP - MER_FLOOR) * (k + 1) / steps
        x, y = 1.65 * math.cos(a), 1.65 * math.sin(a)
        w = math.radians(8.8)
        soft.wedge(m, "m_stone", 1.28, 2.06, a - w, a + w, MER_FLOOR, top - 0.07)
        soft.wedge(m, "m_shell", 1.22, 2.1, a - w - 0.035, a + w + 0.005, top - 0.075, top, nose=0.03)   # a rounded tread that stands over the step below
        ex, ey = 0.4 * abs(math.cos(a)) + 0.33 * abs(math.sin(a)), 0.4 * abs(math.sin(a)) + 0.33 * abs(math.cos(a))
        cols.append((x, y, (MER_FLOOR + top) / 2, 2 * ex, 2 * ey, top - MER_FLOOR))
    for a_deg in (0, 180):
        a = math.radians(a_deg)
        m.cyl("m_shell", (2.3 * math.cos(a), 2.3 * math.sin(a) - 0.9, MER_FLOOR + 2.05), 0.07, 0.12, sides=10, r1=0.17)
        _ball(m, "m_glow", (2.3 * math.cos(a), 2.3 * math.sin(a) - 0.9, MER_FLOOR + 2.3), 0.14)
    # lookout furniture: a cushion seat, a pearl on a stand, a small chest; a rail round the stair well
    m.cyl("m_stone", (1.3, -1.3, UP), 0.14, 0.9, sides=10, r1=0.08)
    m.cyl("m_shell", (1.3, -1.3, UP + 0.9), 0.06, 0.08, sides=12, r1=0.16)
    _ball(m, "m_glow", (1.3, -1.3, UP + 1.12), 0.15)
    cols.append((1.3, -1.3, UP + 0.5, 0.3, 0.3, 1.0))
    soft.cushion(m, "m_silk", (-0.7, -1.2, UP), (0.76, 0.76, 0.17), square=False, sag=0.16)   # B1444: in from the wall, room to sit up
    seat_at(-0.7, -1.2, UP + 0.14, 0.7, 1.2, 0.6, 0.6, 0.14, back=False)                     # B1444: the cushion seat
    m.box("m_stone", (1.75, -0.2, UP + 0.2), (0.45, 0.8, 0.4))
    _bar(m, "m_shell", [(1.75, -0.2 + 0.41 * t, UP + 0.40) for t in (-1, -0.95, 0.95, 1)], [0.19, 0.225, 0.225, 0.19], 14)   # a chest with a rounded shell lid and two bands
    for t in (-0.24, 0.24):
        _bar(m, "m_coral", [(1.75 + 0.235 * math.cos(q), -0.2 + t, UP + 0.40 + 0.235 * math.sin(q)) for q in (math.pi * k / 10 for k in range(11))], 0.02, 6)
    cols.append((1.75, -0.2, UP + 0.3, 0.45, 0.8, 0.6))
    span = [well[0] - well[1] + 2 * well[1] * k / 24 for k in range(25)]                       # a curved handrail on turned posts along the inner edge of the well
    _bar(m, "m_shell", [(1.16 * math.cos(a), 1.16 * math.sin(a), UP + 0.87) for a in span], 0.036, 8)
    _bar(m, "m_shell", [(1.16 * math.cos(a), 1.16 * math.sin(a), UP + 0.10) for a in span], 0.02, 6)
    for k, a in enumerate(span[::2]):
        x, y = 1.16 * math.cos(a), 1.16 * math.sin(a)
        big = k % 6 == 0
        r = 0.045 if big else 0.02
        m.lathe("m_shell", [(Vector((x, y, UP + z)), r * q) for z, q in ((0, 1.5), (0.06, 1.5), (0.12, 0.8), (0.3, 1.5), (0.42, 1.0), (0.7, 0.75), (0.85, 1.1))], sides=10, tip=False)
        if big:
            _ball(m, "m_glow" if k == 6 else "m_shell", (x, y, UP + 0.97), 0.075)
    for a_deg, z, L in ((60, 3.7, 0.9), (95, 3.7, 0.7), (200, UP + 2.9, 0.9), (245, UP + 2.9, 1.1), (300, UP + 2.9, 0.9), (350, UP + 2.9, 1.0)):    # kelp on the walls of both rooms
        a = math.radians(a_deg)
        r = 2.40 if z < UP else 1.98
        soft.garland(m, (r * math.cos(a), r * math.sin(a), z), (-math.cos(a), -math.sin(a), 0), rnd, (L * 0.8, L), size=0.9)
    soft.inlay(m, ("m_shell",), (0, 0), 0.62, 0.95, 20, UP + 0.004)                           # a wreath of shell let into the lookout's floor
    soft.inlay(m, ("m_shell",), (0, -0.2), 0.55, 0.95, 18, MER_FLOOR + 0.004)
    cols.append((0, 0, MER_FLOOR - 0.1, 5.2, 5.2, 0.2))
    return m.finish(), cols


def mer_stable():
    """Kelp Stables (B529): four open stalls under a shell vault, kelp in the troughs. Open at the front (-y)."""
    import random
    import mer_room_art as soft
    rnd = random.Random("mer stable")
    m = Mesh("MerStable")
    m.box("m_mosaic_old", (0, 0.3, 0.07), (13.4, 6.0, 0.14))
    m.box("m_stone", (0, 3.1, 1.85), (13.4, 0.45, 3.7))                                       # back wall
    for x in (-6.6, -3.3, 0.0, 3.3, 6.6):
        m.prism("m_stone", [(2.9, 0.1), (2.9, 1.48), (0.4, 1.46), (-0.3, 1.38), (-0.72, 1.18), (-0.88, 0.95), (-0.88, 0.1)], 'x', x - 0.12, x + 0.12)   # stall partitions, each with a rounded coping and a post
        _bar(m, "m_shell", [(x, 2.9, 1.52), (x, 0.4, 1.50), (x, -0.3, 1.42), (x, -0.72, 1.24), (x, -0.9, 0.98)], 0.17, 8)
        m.cyl("m_column", (x, -0.95, 0.1), 0.17, 1.0, sides=14, r1=0.14)
        _ball(m, "m_shell", (x, -0.95, 1.18), 0.19)
        m.cyl("m_column", (x, -2.4, 0.1), 0.26, 3.5, sides=14)                               # front columns
        _grown(m, 40 + int(x), (x, -2.4, 0), 0.26, 2.4, None, clumps=4)
        m.cyl("m_shell", (x, -2.4, 3.55), 0.36, 0.25, sides=14, r1=0.26)
        m.cyl("m_stone", (x, -2.4, 0.14), 0.42, 0.16, sides=14)                               # B1984: each column on a base of two drums,
        m.cyl("m_shell", (x, -2.4, 0.30), 0.34, 0.12, sides=14, r1=0.27)                      # with a band under its capital
        m.cyl("m_mosaic_old", (x, -2.4, 3.36), 0.285, 0.08, sides=14)
    m.box("m_stone", (0, 0.3, 0.03), (14.0, 6.6, 0.06))                                       # a stone plinth a step wider than the floor
    m.box("m_stone", (0, -2.4, 3.9), (13.6, 0.5, 0.2))                                        # the lintel the vault springs from
    for x in (-4.95, -1.65, 1.65, 4.95):                                                      # troughs of kelp, one per stall
        m.box("m_stone", (x, 2.45, 0.4), (1.8, 0.6, 0.55))
        m.box("m_kelp", (x, 2.45, 0.66), (1.6, 0.42, 0.06))
        for k in range(5):
            soft.grass(m, "m_kelpleaf", (x - 0.6 + k * 0.3, 2.45, 0.66), rnd, n=7, h=0.55, spread=0.08)
        _ball(m, "m_glow", (x, 2.9, 2.4), 0.14)
    # What a stable that is lived in holds (B1984: the stalls stood bare and dim): weed bedding, a rope net of kelp on the back
    # wall, bridles on pegs, and a lantern over each stall's front.
    lived = random.Random("mer stable stalls")
    for x in (-4.95, -1.65, 1.65, 4.95):
        for _ in range(230):                                                                  # cut weed strewn over the tiles, deeper at the back
            px, py = x + lived.uniform(-1.42, 1.42), 2.1 - 2.6 * lived.random() ** 1.7
            a, ln, w = lived.uniform(0, math.tau), lived.uniform(0.14, 0.34), lived.uniform(0.016, 0.032)
            f, t = Vector((math.cos(a), math.sin(a), 0)), Vector((-math.sin(a), math.cos(a), 0))
            z0 = 0.146 + 0.05 * lived.random() * max(0.1, (py + 0.6) / 2.7)
            p, mid, q = Vector((px, py, z0)) - f * ln / 2, Vector((px, py, z0 + 0.018)) + t * 0.02, Vector((px, py, z0)) + f * ln / 2
            m.poly(("m_kelp", "m_seagrass", "m_kelpleaf")[lived.randrange(3)], [p - t * w * 0.5, mid - t * w, q, mid + t * w])
        nx, ny, nz, r = x + 1.05, 2.66, 1.72, 0.25                                             # the kelp net
        _ball(m, "m_kelp", (nx, ny, nz), r * 0.92)
        for k in range(9):
            soft.strand(m, (nx + r * 0.8 * math.cos(k * 0.7), ny - 0.12 - 0.08 * math.sin(k * 0.35), nz + r * 0.5 * math.cos(k * 1.9)), (0, -1, 0), lived.uniform(0.18, 0.4), lived, blades=3)
        pt = lambda u, v: Vector((nx + r * math.sin(v) * math.cos(u), ny + 0.8 * r * math.sin(v) * math.sin(u), nz + r * math.cos(v)))
        for k in range(9):                                                                     # its cords, slanting both ways into a mesh
            for way in (-1, 1):
                for j in range(5):
                    u = math.tau * k / 9
                    m.beam("t_rope", pt(u + way * 0.35 * j, 0.25 + 0.53 * j), pt(u + way * 0.35 * (j + 1), 0.25 + 0.53 * (j + 1)), 0.012)
        m.beam("t_rope", (nx, ny, nz + r * 0.95), (nx, 2.87, 2.28), 0.018)
        _ball(m, "m_shell", (nx, 2.86, 2.28), 0.055)
        hx = x - 1.05                                                                          # a bridle of cord on a shell peg
        _ball(m, "m_shell", (hx, 2.83, 1.95), 0.06)
        loop = [Vector((hx + 0.15 * math.sin(b), 2.84 + 0.01 * k, 1.66 + 0.27 * math.cos(b))) for k, b in enumerate(math.tau * q / 14 for q in range(15))]
        for a, b in zip(loop, loop[1:]):
            m.beam("t_rope", a, b, 0.02)
        m.beam("t_bronze", (hx - 0.13, 2.83, 1.58), (hx + 0.13, 2.83, 1.58), 0.022)
        m.beam("t_rope", (x, -2.4, 3.8), (x, -2.4, 3.52), 0.02)                                # the lantern: a pearl in a shell cap
        m.cyl("t_bronze", (x, -2.4, 3.42), 0.20, 0.11, sides=14, r1=0.05)
        _ball(m, "m_glow", (x, -2.4, 3.33), 0.135)
        m.cyl("t_bronze", (x, -2.4, 3.17), 0.05, 0.05, sides=10, r1=0.10)
    # the shell vault: wedge-cut stones from the column line over to the top of the back wall
    n = 20
    for k in range(n):
        a0, a1 = math.pi * k / n, math.pi * (k + 1) / n
        P = lambda r, h, a: (0.35 - r * math.cos(a), 3.6 + h * math.sin(a))
        m.prism("m_shell", [P(2.9, 1.5, a0), P(3.2, 1.71, a0), P(3.2, 1.71, a1), P(2.9, 1.5, a1)], 'x', -6.9, 6.9)
        m.poly("m_scale", [(6.94, *P(3.25, 1.76, a0)), (6.94, *P(3.25, 1.76, a1)), (-6.94, *P(3.25, 1.76, a1)), (-6.94, *P(3.25, 1.76, a0))])   # roof of scale tiles
    for x in (-6.9, -3.3, 0.0, 3.3, 6.9):                                                     # a rounded rib over each row of columns
        _bar(m, "m_shell", [(x, 0.35 - 3.27 * math.cos(math.pi * k / 20), 3.6 + 1.78 * math.sin(math.pi * k / 20)) for k in range(21)], 0.11, 8)
    for sx in (-1, 1):
        soft.scallop(m, "m_shell", (sx * 6.62, 0.35, 3.62), (sx, 0, 0), 2.95, 0.20, ribs=15, squash=0.50)         # a scallop fills each end of the vault
    soft.scallop(m, "m_shell", (0, -2.66, 4.0), (0, -1, 0), 1.05, 0.14, ribs=11)                # and one stands over the middle
    wild = random.Random("mer stable outside")                                                 # B1984, build 3770: the roof and the walls stood clean, as if built today
    for k in range(70):                                                                       # weed rooted between the roof tiles, thick near the ribs
        x = wild.choice((-6.9, -3.3, 0.0, 3.3, 6.9)) + wild.gauss(0, 0.5) if k % 3 else wild.uniform(-6.7, 6.7)
        x, a = max(-6.8, min(6.8, x)), math.pi * min(0.97, max(0.04, wild.gauss(0.34, 0.2)))
        soft.grass(m, "m_seagrass", (x, 0.35 - 3.24 * math.cos(a), 3.59 + 1.75 * math.sin(a)), wild, n=12, h=wild.uniform(0.1, 0.34), spread=wild.uniform(0.06, 0.16), wide=0.014)
    for k in range(60):                                                                       # and along the plinth, all around
        x, y = (wild.uniform(-7.0, 7.0), wild.choice((-3.05, 3.65, 3.5))) if k % 4 else (wild.choice((-7.05, 7.05)), wild.uniform(-3.0, 3.5))
        soft.grass(m, "m_seagrass", (x, y, 0.0), wild, n=14, h=wild.uniform(0.16, 0.6), spread=wild.uniform(0.08, 0.2), wide=0.016)
    for k in range(12):                                                                       # stones fallen from it
        x, y, r = wild.uniform(-7.4, 7.4), wild.choice((-3.4, 4.0)) + wild.uniform(-0.3, 0.3), wild.uniform(0.09, 0.26)
        if y > 0 or abs(abs(x) % 3.3) < 0.75 or abs(abs(x) % 3.3) > 2.55:                      # never in a stall's way in
            _slab(m, "m_reefrock", (x, y, r * 0.3), (r * 1.3, r, r * 0.7), 760 + k, sub=3, rough=0.26, freq=1.3)
    for x in (-5.9, -4.0, -2.6, -0.7, 0.7, 2.6, 4.0, 5.9):                                    # kelp hung from the lintel
        soft.strand(m, (x, -2.66, 3.82), (0, -1, 0), 0.55 + 0.25 * rnd.random(), rnd, blades=6)
    ob = m.finish()
    uv, slot = ob.data.uv_layers.active.data, [q.name.split(".")[0] for q in ob.data.materials].index("m_scale")
    for f in ob.data.polygons:                                                                # the tiles run on over the whole roof
        if f.material_index == slot:
            for li, vi in zip(f.loop_indices, f.vertices):
                c = ob.data.vertices[vi].co
                uv[li].uv = (c.x / 3.0, math.atan2((c.z - 3.6) / 1.76, -(c.y - 0.35) / 3.25) * 2.6 / 3.0 * (1 if c.y < 0.35 else 1))
    return ob


def mer_theater():
    """Shell Theater (B529): four curved tiers of seats round a tiled stage, a fan of tall shells behind it."""
    m = Mesh("MerTheater")
    m.cyl("m_mosaic_old", (0, 0, 0), 4.2, 0.5, sides=40)                                         # the stage
    m.cyl("m_growth", (0, 0, 0), 4.45, 0.36, sides=40)
    m.cyl("m_stone", (0, 0, 0), 4.75, 0.2, sides=40)                                         # B1984: a lower step around the stage
    half = (math.radians(270), math.radians(70))                                               # seats round the back (+y)
    for k in range(4):
        _ring(m, "m_stone" if k % 2 == 0 else "m_shell", (0, 0, 0), 6.0 + 1.3 * k, 7.3 + 1.3 * k, 0.0, 0.45 * (k + 1),
              gap=half, segs=28)
        _ring(m, "m_mosaic_old", (0, 0, 0), 5.97 + 1.3 * k, 6.12 + 1.3 * k, 0.45 * (k + 1) - 0.09, 0.45 * (k + 1) + 0.015,   # B1984: a tiled nosing along
              gap=half, segs=28)                                                               # each tier's front edge
        r_ = 6.35 + 1.3 * k                                                                    # B1444: places along each tier
        n_ = int((2 * math.pi - 2 * half[1]) * r_ / 1.1)
        for i in range(n_):
            a = half[0] + half[1] + (2 * math.pi - 2 * half[1]) * (i + 0.5) / n_
            seat_at(r_ * math.cos(a), r_ * math.sin(a), 0.45 * (k + 1), -math.cos(a), -math.sin(a), 0.6, 0.6, 0.45, back=False)
    import mer_room_art as soft
    rim = soft.shell_wall(m, ("m_growth",) * 3, 3.75, math.radians(192), math.radians(348), 0.48, 5.3, 1.7, ribs=17, deep=0.30)   # one great scallop behind the stage
    for k in range(7):                                                                         # pearls along its rim
        p = rim((k + 0.5) / 7)
        m.cyl("m_shell", (p.x, p.y, p.z - 0.12), 0.07, 0.16, sides=10, r1=0.15)
        _ball(m, "m_glow", (p.x, p.y, p.z + 0.17), 0.17)
    for sgn in (-1, 1):                                                                        # an end wall with a scroll closes the tiers on each side
        a = half[0] + sgn * half[1]
        _bar(m, "m_shell", soft.wing(m, a, -sgn, 5.75, 11.25, 0.62, 2.05), 0.13, 8)
    import random                                                                              # B1984: what the sea grows round it
    import mer_growth
    wild = random.Random("mer theater outside")
    mer_growth.barnacles(m, wild, (0, 0, 0.0), lambda z: 3.66 if z > 0.6 else 4.43, 2.2, clumps=30, each=8, skip=(math.radians(90), 2.0), spread=0.03)
    for k in range(46):
        a = half[0] + half[1] + 0.1 + (2 * math.pi - 2 * half[1] - 0.2) * (k + wild.uniform(0, 0.9)) / 46
        if wild.random() < 0.75:
            soft.grass(m, "m_seagrass", (11.4 * math.cos(a), 11.4 * math.sin(a), 0.0), wild, n=10, h=wild.uniform(0.35, 0.75), spread=0.16)
    for sgn in (-1, 1):                                                                        # weed and fallen stones along the foot of the end walls
        a = half[0] + sgn * half[1]
        t, n = Vector((math.cos(a), math.sin(a), 0)), Vector((math.sin(a), -math.cos(a), 0)) * sgn * -1
        for k in range(26):
            p = t * wild.uniform(5.7, 11.3) - n * wild.choice((0.24, 0.3, 0.42))
            soft.grass(m, "m_seagrass", (p.x, p.y, 0.0), wild, n=13, h=wild.uniform(0.2, 0.62), spread=wild.uniform(0.08, 0.2), wide=0.016)
        for k in range(7):
            p, r = t * wild.uniform(6.0, 11.2) - n * wild.uniform(0.35, 0.95), wild.uniform(0.1, 0.27)
            _slab(m, "m_reefrock", (p.x, p.y, r * 0.3), (r * 1.3, r, r * 0.7), 700 + k + 20 * sgn, sub=3, rough=0.26, freq=1.3)
    for k in range(20):
        a = math.radians(200 + 140 * (k + wild.uniform(0, 0.9)) / 20)
        soft.grass(m, "m_seagrass", (4.95 * math.cos(a), 4.95 * math.sin(a), 0.0), wild, n=9, h=wild.uniform(0.25, 0.5), spread=0.12)
    for sx in (-1, 1):
        m.cyl("m_stone", (sx * 2.6, -1.0, 0.5), 0.3, 0.9, sides=12, r1=0.2)                   # pearl lamps on the stage
        _ball(m, "m_glow", (sx * 2.6, -1.0, 1.55), 0.22)
    return m.finish()


def mer_wreck():
    """Sunken Ship (B529): the broken ribs and planks of an old wooden ship, rolled on its side in the sand, with a
    gap amidships to walk in through, its mast snapped off."""
    import random as _r
    rnd = _r.Random(11)
    m = Mesh("MerWreck")
    L, B, D = 8.2, 2.4, 2.7
    def half_beam(x):
        return B * max(0.08, 1 - (x / (L + 0.4)) ** 2) ** 0.6
    def pt(x, phi):
        b = half_beam(x)
        d = D * (0.75 + 0.25 * (1 - abs(x) / L))
        return Vector((x, b * math.sin(phi), d * (1 - math.cos(phi)) * (1 - 0.3 * (abs(x) / L) ** 2)))
    phis = [math.radians(-90 + 22.5 * k) for k in range(9)]
    xs = [-L + 1.025 * i for i in range(17)]
    for i, x in enumerate(xs):                                                                # ribs
        if i % 2:
            continue
        for k in range(8):
            if 6 <= i <= 10 and k in (1, 2) or rnd.random() < 0.08:
                continue
            m.beam("t_wood_old", pt(x, phis[k]), pt(x, phis[k + 1]), 0.18, 0.2)
    for k in range(9):                                                                        # hull planks
        for i in range(16):
            if (5 <= i <= 10 and k in (1, 2, 3)) or rnd.random() < 0.12:                      # the break amidships, and lost planks
                continue
            a, b = pt(xs[i], phis[k]), pt(xs[i + 1], phis[k])
            m.beam("t_wood_old" if (i + k) % 3 else "t_wood", a, b, 0.42, 0.07)
    m.beam("t_wood_old", (-L - 0.3, 0, 0.1), (L + 0.3, 0, 0.1), 0.3, 0.35)                   # keel
    m.beam("t_wood_old", (L - 0.2, 0, 0.2), (L + 1.4, 0, 2.9), 0.25, 0.25)                   # stem post
    for i in range(10, 16):                                                                   # what is left of the deck at the stern
        if rnd.random() < 0.25:
            continue
        x = -L + 0.6 + 0.48 * (i - 10)
        b = half_beam(x) * 0.95
        m.beam("t_wood", (x, -b, D * 0.8), (x, b, D * 0.8), 0.42, 0.06)
    m.cyl("t_wood_old", (0.6, 0, 0.2), 0.24, 4.2, sides=10, r1=0.2)                           # snapped mast
    # rolled 16 degrees onto its port side (where the break is) and settled into the sand
    bmesh.ops.transform(m.bm, matrix=Matrix.Translation((0, 0, -0.55)) @ Matrix.Rotation(math.radians(16), 4, 'X'),
                        verts=list(m.bm.verts))
    m.cyl("t_wood_old", (1.4, 3.4, 0.2), 0.2, 6.5, sides=10, r1=0.15,                        # the top of the mast, on the sand
          rot=Matrix.Rotation(math.radians(-88), 4, 'X') @ Matrix.Rotation(math.radians(10), 4, 'Y'))
    for k in range(3):                                                                        # barrels spilled from the hold
        x, y = -3.4 + k * 1.2, -3.3 - 0.5 * k
        m.cyl("t_wood_old", (x, y, 0.32), 0.32, 0.8, sides=12, rot=Matrix.Rotation(math.radians(90), 4, 'Y') @ Matrix.Rotation(math.radians(30 * k), 4, 'X'))
        m.cyl("t_iron", (x, y, 0.32), 0.335, 0.06, sides=12, rot=Matrix.Rotation(math.radians(90), 4, 'Y') @ Matrix.Translation((0, 0, 0.2)))
    _ball(m, "m_glow", (-2.0, -0.6, 0.12), 0.12)
    return m.finish()


def _turned(m, mat, rings, sides=28, flutes=0, depth=0.0):
    """A turned stone piece through rings [(z, radius)], round like a lathe cut, closed at both ends. With flutes,
    the shaft carries that many shallow vertical grooves (every other vertex pulled in by depth)."""
    loops = []
    for z, r in rings:
        loop = []
        for i in range(sides):
            a = 2 * math.pi * i / sides
            rr = r * (1 - depth * (i % 2)) if flutes else r
            loop.append(m.bm.verts.new((rr * math.cos(a), rr * math.sin(a), z)))
        loops.append(loop)
    faces = [m.bm.faces.new(loops[0][::-1])]
    for a_, b_ in zip(loops, loops[1:]):
        for i in range(sides):
            k = (i + 1) % sides
            faces.append(m.bm.faces.new([a_[i], a_[k], b_[k], b_[i]]))
    faces.append(m.bm.faces.new(loops[-1]))
    m._tag(faces, mat)


def _column(m, h, r=0.5, top=True):
    """A classical column at the origin (callers move it): a round moulded base, a fluted shaft that narrows a little toward the top
    with a slight swell (entasis), and a flared capital under a thin square slab. All curves, no blocks."""
    m.box("m_stone", (0, 0, -0.12), (r * 3.0, r * 3.0, 0.24))                     # plinth, low and thin
    _turned(m, "m_column", [(0.0, r * 1.55), (0.10, r * 1.55), (0.16, r * 1.48), (0.24, r * 1.32), (0.30, r * 1.30),
                           (0.36, r * 1.16), (0.42, r * 1.02)], sides=32)            # base mouldings (torus and scotia)
    shaft = [(0.40, r)]
    for k in range(1, 9):
        t = k / 8
        swell = 0.03 * math.sin(math.pi * min(1.0, t * 1.3))
        shaft.append((0.40 + (h - 0.4) * t, r * (1 - 0.14 * t + swell)))
    _turned(m, "m_column", shaft, sides=40, flutes=20, depth=0.045)
    if top:
        rt = r * 0.86
        _turned(m, "m_column", [(h - 0.02, rt), (h + 0.06, rt * 1.08), (h + 0.12, rt * 1.02), (h + 0.30, rt * 1.22),
                               (h + 0.46, rt * 1.55), (h + 0.52, rt * 1.62)], sides=32)    # necking and flared capital
        m.box("m_stone", (0, 0, h + 0.60), (rt * 3.5, rt * 3.5, 0.16))                    # abacus
    else:
        # a broken top: a rough, slanted stump
        rt = r * 0.9
        _turned(m, "m_column", [(h - 0.05, rt), (h + 0.18, rt * 0.94), (h + 0.30, rt * 0.6), (h + 0.34, rt * 0.2)], sides=18)


def _grown(m, seed, at, r, top, cap=None, clumps=9):
    """What lives on a sea city column (B1984): barnacles on the lower shaft, sea grass round the foot, kelp from the capital."""
    import random
    import mer_growth
    rnd = random.Random(seed)
    mer_growth.barnacles(m, rnd, at, lambda z: r, top, clumps=clumps)
    mer_growth.weed(m, rnd, (at[0], at[1], 0.0), r * 2.15, n=5, top=cap)


def mer_column(broken=False):
    m = Mesh("MerColumnBroken" if broken else "MerColumn")
    m.bm.verts.ensure_lookup_table()
    _column(m, 2.6 if broken else 5.6, top=not broken)
    _grown(m, 11 if broken else 7, (0, 0, 0), 0.5, 2.4 if broken else 3.2, None if broken else (5.95, 0.60))
    if broken:
        first = len(m.bm.verts)
        _turned(m, "m_column", [(0.0, 0.47), (2.3, 0.44)], sides=40, flutes=20, depth=0.045)   # fallen drum
        m.bm.verts.ensure_lookup_table()
        vs = [m.bm.verts[i] for i in range(first, len(m.bm.verts))]
        bmesh.ops.transform(m.bm, matrix=Matrix.Translation((1.6, 0.5, 0.45)) @ Matrix.Rotation(math.radians(86), 4, 'Y'), verts=vs)
    return m.finish()


def mer_arch():
    m = Mesh("MerArch")
    for sx in (-1, 1):
        first = len(m.bm.verts)
        _column(m, 4.2, r=0.55)
        m.bm.verts.ensure_lookup_table()
        vs = [m.bm.verts[i] for i in range(first, len(m.bm.verts))]
        bmesh.ops.transform(m.bm, matrix=Matrix.Translation((sx * 3.0, 0, 0)), verts=vs)
        _grown(m, 20 + sx, (sx * 3.0, 0, 0), 0.55, 2.8, (4.55, 0.66))
    # the arch: one smooth curved band of fitted stones (no gaps), a moulded edge on both faces and a keystone
    base, n = 4.95, 24
    for k in range(n):
        a0, a1 = math.pi * k / n, math.pi * (k + 1) / n
        ring = [(2.45 * math.cos(a0), base + 2.45 * math.sin(a0)), (3.45 * math.cos(a0), base + 3.45 * math.sin(a0)),
                (3.45 * math.cos(a1), base + 3.45 * math.sin(a1)), (2.45 * math.cos(a1), base + 2.45 * math.sin(a1))]
        m.prism("m_shell" if k in (11, 12) else "m_stone", ring, 'y', -0.55, 0.55)
        edge = [(3.40 * math.cos(a0), base + 3.40 * math.sin(a0)), (3.68 * math.cos(a0), base + 3.68 * math.sin(a0)),
                (3.68 * math.cos(a1), base + 3.68 * math.sin(a1)), (3.40 * math.cos(a1), base + 3.40 * math.sin(a1))]
        m.prism("m_stone", edge, 'y', -0.42, 0.42)                                   # outer moulding, set back
    m.prism("m_shell", [(-0.34, base + 3.3), (0.34, base + 3.3), (0.26, base + 2.35), (-0.26, base + 2.35)], 'y', -0.62, 0.62)   # keystone
    _bar(m, "m_shell", [(0, 0, base + 2.40), (0, 0, base + 2.20), (0, 0, base + 2.02)], 0.035, 8)       # the lantern hangs from the keystone
    _pearl_lantern(m, base + 1.60, 0.27)
    return m.finish()


def giant_clam(m, z_lip, r=2.0, gape=56, folds=6):
    """An open giant clam, hinge toward +y: two thick valves with deep rounded folds that end in a wavy lip and mate when
    shut, growth ridges across them, and the soft frilled mantle along the lower lip."""
    bm, across, along = m.bm, 96, 21
    hinge = Vector((0, r * 0.78, z_lip))
    lift = Matrix.Translation(hinge) @ Matrix.Rotation(math.radians(-gape), 4, 'X') @ Matrix.Translation(-hinge)

    def point(t, k, up, inner=0.0):
        """t runs round the fan (-1..1), k from the hinge (0) to the lip (1); up is 1 for the upper valve, -1 for the lower."""
        a = t * math.radians(84)
        reach = r * (1.72 - 0.42 * abs(t) ** 2.2) * k
        x, y = math.sin(a) * reach * 0.92, r * 0.78 - math.cos(a) * reach
        bowl = r * 0.46 * math.sin(math.pi * k ** 0.62) ** 0.75 * (1 - t ** 6) ** 0.5 if 0 < k < 1 else 0.0
        fold = r * 0.115 * k ** 0.85 * math.cos(math.pi * folds * t) * (1 - abs(t) ** 4)
        ridge = 0.022 * r * abs(math.sin(k * math.pi * 7)) * k * (0 if inner else 1)
        z = up * max(0.0, bowl + ridge * (1 - t ** 6) - inner) + fold * (1 - (0.45 if inner else 0))
        return Vector((x * (1 - inner * 0.12), y, z_lip + z))

    def sheet(P, mat, flip):
        V = [[bm.verts.new(q) for q in row] for row in P]
        faces = []
        for a in range(len(V) - 1):
            for b in range(len(V[0]) - 1):
                q = (V[a][b], V[a + 1][b], V[a + 1][b + 1], V[a][b + 1])
                faces.append(bm.faces.new(q[::-1] if flip else q))
        m._tag(faces, mat)

    ks = [0.02 + 0.98 * k / along for k in range(along + 1)]
    ts = [-1 + 2 * i / across for i in range(across + 1)]
    for up in (-1, 1):
        put = (lambda q: lift @ q) if up > 0 else (lambda q: q)
        outer = [[put(point(t, k, up)) for k in ks] for t in ts]
        inner = [[put(point(t, k, up, 0.09)) for k in ks[::3]] for t in ts]
        sheet(outer, "m_growth", up < 0)                                                # crusted on the outside, clean within (B1984)
        sheet(inner, "m_shell", up > 0)
        sheet([[a[-1], b[-1]] for a, b in zip(outer, inner)], "m_shell", up < 0)            # the thick lip
    for up in (-1, 1):                                                                  # and the beak, where the valve's two sides come round to the hinge
        put = (lambda q: lift @ q) if up > 0 else (lambda q: q)
        beak = [[put(point(-0.96, k, up)), put((point(-0.96, k, up) + point(0.96, k, up)) / 2 + Vector((0, 0.05, 0))), put(point(0.96, k, up))] for k in ks[:9]]
        sheet(beak, "m_growth", False)
        sheet(beak, "m_growth", True)
    _ball(m, "m_growth", tuple(hinge + Vector((0, -0.02, -0.12))), 0.27, seg=14)                # the worn knob both valves grew from
    for side in (-1, 1):                                                                # the hinge's dark ligament closes the back between the valves (B1984)
        band = [[point(side, k, -1), lift @ point(side, k, 1)] for k in ks]
        sheet(band, "m_kelpstem", False)
        sheet(band, "m_kelpstem", True)
    rows = []
    for t in [0.9 * t for t in ts]:                                                     # the mantle, in close frills
        frill = 0.035 * r * math.sin(t * 60)
        rows.append([point(t, k, -1, 0.09) + Vector((0, 0, h * r + f * frill)) for k, h, f in ((0.62, 0.02, 0), (0.78, 0.09, 0.5), (0.92, 0.09, 1), (0.99, 0.0, 0.3))])
    sheet(rows, "m_reef_rose", False)
    sheet(rows, "m_reef_rose", True)


def mer_paving():
    """The processional way to the plaza (B1984, build 3769: the arches and columns stood on bare sand): worn slabs laid in courses
    between low curbs, some sunk or tipped, and sand drifted over a good part of them. 60 m long, along x; z = 0 is the sand."""
    import random
    import mer_growth
    import mer_room_art as soft
    rnd = random.Random("mer paving")
    m = Mesh("MerPaving")
    long, wide = 60.0, 3.72

    def drift(x, y):                                                     # 0 clear of sand, 1 deep under it
        a = math.sin(x * 0.31 + 1.2 * math.sin(y * 0.7)) + 0.8 * math.sin(x * 0.13 + y * 0.55 + 2.0) + 0.45 * math.sin(x * 0.9 - y * 1.1)
        return max(0.0, min(1.0, 0.34 + 0.30 * a + 0.16 * (abs(y) / wide) ** 2))

    def slab(x0, x1, y0, y1, top, tip, mat):
        bm = m.bm
        g = 0.012
        xs, ys = (x0 + g, x1 - g), (y0 + g, y1 - g)
        n = [Vector((xs[a] + rnd.uniform(-0.02, 0.02), ys[b] + rnd.uniform(-0.02, 0.02), 0)) for a, b in ((0, 0), (1, 0), (1, 1), (0, 1))]
        mid = Vector(((x0 + x1) / 2, (y0 + y1) / 2, 0))
        ring = []                                                        # the corners worn round and the edges worn down
        for k in range(4):
            a, b, c = n[k - 1], n[k], n[(k + 1) % 4]
            r = rnd.uniform(0.03, 0.11)
            ring += [b + (a - b).normalized() * r, b + (c - b).normalized() * r]
        z = lambda q, d=0.0: top + tip[0] * (q.x - mid.x) + tip[1] * (q.y - mid.y) - d
        low = [bm.verts.new((q.x, q.y, -0.16)) for q in ring]
        rim = [bm.verts.new((q.x, q.y, z(q, 0.022))) for q in ring]
        face = []
        for q in ring:
            w = q + (mid - q).normalized() * 0.035
            face.append(bm.verts.new((w.x, w.y, z(w))))
        fs = [bm.faces.new(face)]
        for k in range(8):
            j = (k + 1) % 8
            fs += [bm.faces.new((low[k], low[j], rim[j], rim[k])), bm.faces.new((rim[k], rim[j], face[j], face[k]))]
        m._tag(fs, mat)

    piers = [(-46 + d, s * 3.0) for d in (22, 44, 66) for s in (-1, 1)]
    weeds = []
    x = -long / 2
    while x < long / 2 - 0.5:
        x1 = min(long / 2, x + rnd.uniform(0.62, 1.12))
        y = -wide
        while y < wide - 0.05:
            y1 = y + rnd.uniform(0.75, 1.75)
            if wide - y1 < 0.6:
                y1 = wide
            cx, cy = (x + x1) / 2, (y + y1) / 2
            d = drift(cx, cy)
            top = 0.075 - 0.13 * d + rnd.uniform(-0.012, 0.012)
            if rnd.random() < 0.06:                                     # one gone, its bed full of sand
                top = -1
            if top > -0.02 and not any(math.hypot(cx - a, cy - b) < 0.95 for a, b in piers):
                tip = (rnd.gauss(0, 0.008), rnd.gauss(0, 0.008)) if rnd.random() < 0.85 else (rnd.uniform(-0.05, 0.05), rnd.uniform(-0.05, 0.05))
                slab(x, x1, y, y1, top, tip, "m_paving_old" if rnd.random() < 0.3 else "m_paving")
                if top > 0.02 and rnd.random() < 0.13:
                    weeds.append((x if rnd.random() < 0.5 else cx, y))
            y = y1
        x = x1
    for side in (-1, 1):                                                 # the curbs, in longer blocks, some pushed out of line
        x = -long / 2
        while x < long / 2 - 0.4:
            x1 = min(long / 2, x + rnd.uniform(1.1, 2.3))
            d = drift((x + x1) / 2, side * 4.0)
            if rnd.random() > 0.13:
                off = side * (3.76 + (rnd.uniform(0.03, 0.14) if rnd.random() < 0.2 else 0.0))
                slab(x, x1, min(off, off + side * 0.36), max(off, off + side * 0.36), 0.19 - 0.12 * d + rnd.uniform(-0.02, 0.02), (rnd.gauss(0, 0.012), rnd.gauss(0, 0.03)), "m_paving_old" if rnd.random() < 0.5 else "m_paving")
                if rnd.random() < 0.6:
                    weeds.append((rnd.uniform(x, x1), side * 4.18))
            x = x1
    for a, b in weeds:
        soft.grass(m, "m_seagrass", (a, b, 0.0), rnd, n=7, h=rnd.uniform(0.14, 0.34), spread=0.10)
    return m.finish()


def mer_fallen():
    """A column that came down long ago (B1984): three drums and its capital in a broken line, half sunk, with wall stones about."""
    import random
    import mer_growth
    import mer_room_art as soft
    rnd = random.Random("mer fallen")
    m = Mesh("MerFallen")

    def put(build, at, rot):
        first = len(m.bm.verts)
        build()
        m.bm.verts.ensure_lookup_table()
        bmesh.ops.transform(m.bm, matrix=Matrix.Translation(at) @ Matrix.Rotation(rot[1], 4, 'Z') @ Matrix.Rotation(rot[0], 4, 'Y'),
                            verts=[m.bm.verts[i] for i in range(first, len(m.bm.verts))])
    for at, long, turn, lean, r in (((-2.6, 0.1, 0.20), 1.9, 0.06, 88, 0.48), ((-0.35, 0.28, 0.16), 1.5, -0.20, 93, 0.46), ((1.65, -0.35, 0.10), 1.15, 0.62, 84, 0.45)):
        put(lambda: _turned(m, "m_column", [(0.0, r * 0.5), (0.02, r * 0.95), (0.06, r), (long - 0.05, r * 0.97), (long, r * 0.9), (long + 0.02, r * 0.4)], sides=40, flutes=20, depth=0.045), at, (math.radians(lean), turn))

    def capital():
        rt = 0.43
        _turned(m, "m_column", [(-0.25, rt * 0.3), (-0.22, rt), (0.06, rt * 1.08), (0.12, rt * 1.02), (0.30, rt * 1.22), (0.46, rt * 1.55), (0.52, rt * 1.62)], sides=32)
        m.box("m_paving", (0, 0, 0.60), (rt * 3.5, rt * 3.5, 0.16))
    put(capital, (3.55, 0.35, 0.34), (math.radians(112), 0.5))
    for k in range(7):
        a, d, q = rnd.uniform(0, math.tau), rnd.uniform(1.0, 2.0), rnd.uniform(0.28, 0.6)
        m.box("m_paving_old" if k % 2 else "m_paving", (1.5 * d * math.cos(a), d * math.sin(a) + 0.4, q * 0.12), (q * rnd.uniform(1.1, 1.8), q, q * 0.7),
              rot=(rnd.uniform(-0.3, 0.3), rnd.uniform(-0.3, 0.3), rnd.uniform(0, 3)))
    mer_growth.barnacles(m, rnd, (-1.9, 0.1, -0.2), lambda z: 0.46, 0.6, clumps=5)
    for k in range(16):
        a = math.tau * (k + rnd.random()) / 16
        soft.grass(m, "m_seagrass", (2.9 * math.cos(a), 0.95 * math.sin(a), 0.0), rnd, n=8, h=rnd.uniform(0.16, 0.42), spread=0.12)
    return m.finish()


def mer_plaza():
    """Mosaic disc with an open giant clam holding a glowing pearl."""
    m = Mesh("MerPlaza")
    m.cyl("m_mosaic", (0, 0, -0.3), 15.0, 0.42, sides=48)
    m.cyl("m_shell", (0, 0, -0.3), 15.6, 0.34, sides=48)
    m.cyl("m_stone", (0, 0, 0.1), 2.6, 0.7, sides=20, r1=2.2)
    # B1984: the mosaic is laid out in bands: pale shell rings at 5, 10 and 14.4 m, twelve spokes between the inner two
    # and twenty-four short ones in the outer field, a finger proud of the tiles.
    for r0, r1, mat in ((4.9, 5.2, "m_shell"), (9.7, 10.0, "m_shell"), (14.25, 14.6, "m_stone")):
        _ring(m, mat, (0, 0, 0), r0, r1, 0.10, 0.135, segs=48)
    for k in range(12):
        a = 2 * math.pi * k / 12
        m.box("m_shell", (7.45 * math.cos(a), 7.45 * math.sin(a), 0.1175), (4.5, 0.16, 0.035), rot=(0, 0, a))
    for k in range(24):
        a = 2 * math.pi * (k + 0.5) / 24
        m.box("m_stone", (12.1 * math.cos(a), 12.1 * math.sin(a), 0.1175), (4.2, 0.12, 0.035), rot=(0, 0, a))
    giant_clam(m, 1.55)
    import random
    import mer_growth
    import mer_room_art as soft
    wild = random.Random("mer plaza")
    mer_growth.barnacles(m, wild, (0, 0, 0.1), lambda z: 2.6 - 0.57 * z, 0.66, clumps=16, each=8, spread=0.05)
    for k in range(13):                                                                     # weed in the joint round the clam's foot, and along the paving's rim
        a = math.tau * (k + wild.uniform(0, 0.9)) / 13
        soft.grass(m, "m_seagrass", (2.66 * math.cos(a), 2.66 * math.sin(a), 0.1), wild, n=8, h=wild.uniform(0.18, 0.36), spread=0.09)
    for k in range(70):
        a = math.tau * (k + wild.uniform(0, 0.9)) / 70
        if wild.random() < 0.7:
            soft.grass(m, "m_seagrass", (15.72 * math.cos(a), 15.72 * math.sin(a), 0.0), wild, n=8, h=wild.uniform(0.22, 0.5), spread=0.14)
    bm = m.bm
    r = bmesh.ops.create_uvsphere(bm, u_segments=24, v_segments=16, radius=0.62)
    bmesh.ops.translate(bm, vec=(0, 0.1, 1.5), verts=r["verts"])
    m._tag({f for v in r["verts"] for f in v.link_faces}, "m_glow")
    return m.finish()


def mer_lamp():
    """A street lamp of the sea city: a turned stone foot, a slim fluted post and a pearl in a shell lantern (B1569)."""
    m = Mesh("MerLamp")
    _turned(m, "m_column", [(-0.2, 0.36), (0.04, 0.36), (0.10, 0.33), (0.14, 0.26), (0.24, 0.24), (0.32, 0.16), (0.36, 0.17)], sides=24)
    _turned(m, "m_column", [(0.30, 0.105), (0.40, 0.125), (0.48, 0.095), (1.10, 0.078), (1.70, 0.066), (1.88, 0.064), (1.93, 0.10), (1.97, 0.10), (2.03, 0.07)], sides=30, flutes=10, depth=0.05)
    _pearl_lantern(m, 2.42, 0.27)
    return m.finish()


# ------------------------------------------------------------------ main
# ------------------------------------------------------------------ the beach (B342)
def pier():
    """Plank pier. Origin at the shoreline on the water surface; it runs 30 m out along -Y (the model front).
    Deck top 0.85 m above the water; a ramp at the landward end comes down onto the sand."""
    import random
    rnd = random.Random(11)
    m = Mesh("Pier")
    top, half, L = 0.85, 1.3, 30.0
    n = int(L / 0.24)
    for i in range(n):
        y = 2.0 - (i + 0.5) * (L + 2.0) / n
        new = rnd.random() < 0.07                                                # a board replaced now and then is still brown
        m.box("t_wood_old" if new else "t_wood_gray", (rnd.uniform(-0.03, 0.03), y, top - 0.03 + rnd.uniform(-0.004, 0.004)),
              (2 * half + rnd.uniform(0.0, 0.12), (L + 2.0) / n - rnd.uniform(0.010, 0.022), 0.06), rot=(0, rnd.uniform(-0.002, 0.002), rnd.uniform(-0.003, 0.003)))
    for x in (-half + 0.12, 0.0, half - 0.12):
        m.box("t_timber", (x, -L / 2 + 1.0, top - 0.16), (0.14, L + 2.0, 0.2))
    for i in range(8):
        y = 1.2 - i * (L + 0.6) / 7
        for x in (-half + 0.05, half - 0.05):
            tall = 1.45 if i in (0, 7) or i % 2 == 0 else 0.25
            m.cyl("t_timber", (x, y, -4.5), 0.13, 4.5 + top + tall - 0.02, sides=20, r1=0.122, smooth=True)     # round piles, their tops worn round (build 3765: nine-sided)
            m.cyl("t_timber", (x, y, top + tall - 0.02), 0.122, 0.025, sides=20, r1=0.095, smooth=True)
        m.box("t_timber", (0, y, top - 0.36), (2 * half + 0.2, 0.12, 0.18))
    # landward ramp: 6.5 m long, from the deck down into the sand
    for i in range(24):
        t = (i + 0.5) / 24
        m.box("t_wood_gray", (0, 2.0 + t * 6.5, top - 0.03 - t * 0.95), (2 * half, 6.5 / 24 + 0.02, 0.06), rot=(-math.atan2(0.95, 6.5), 0, 0))
    for x in (-half + 0.12, half - 0.12):
        m.beam("t_timber", (x, 2.0, top - 0.17), (x, 8.5, top - 1.12), 0.14, 0.2)
    # Rope rails between the tall posts, a hand rope and a knee rope on both sides (B1677, user: "Westport Harbor, you can
    # just fall in the water from the dock"). The far end stays open to dive from, with PierLadder to climb back up.
    for x in (-half + 0.05, half - 0.05):
        ys = [1.2 - i * (L + 0.6) / 7 for i in range(8) if i in (0, 7) or i % 2 == 0]
        for hz, sag in ((1.12, 0.14), (0.62, 0.12)):
            line = []
            for a, b in zip(ys, ys[1:]):
                line += [(x, a + (b - a) * j / 8, top + hz - sag * 4 * (j / 8) * (1 - j / 8)) for j in range(8)]
            m.rope(line + [(x, ys[-1], top + hz)], 0.024, sides=10)
            for y in ys:                                                         # two turns around each post, one on the other
                m.rope([(x + 0.147 * math.cos(q * math.pi / 6), y + 0.147 * math.sin(q * math.pi / 6), top + hz - 0.026 + 0.05 * q / 24) for q in range(25)], 0.024, sides=6)
    m.box("t_timber", (0, -L + 0.02, top - 0.1), (2 * half + 0.1, 0.1, 0.24))    # a stout beam along the diving edge
    return m.finish()


def pier_ladder():
    """The ladder at the head of a pier (B1677): origin on the deck's edge at deck height, the water toward -Y (Unity +Z).
    Rungs run from 0.3 m above the deck to 1.4 m under the surface; the rails bend over onto the deck as handholds."""
    m = Mesh("PierLadder")
    deck = 0.85
    for x in (-0.26, 0.26):
        m.beam("t_iron", (x, -0.14, -deck - 1.5), (x, -0.14, 0.86), 0.05, 0.05)
        m.beam("t_iron", (x, -0.14, 0.86), (x, 0.0, 1.0), 0.05, 0.05)
        m.beam("t_iron", (x, 0.0, 1.0), (x, 0.42, 1.0), 0.05, 0.05)
        m.beam("t_iron", (x, 0.42, 1.0), (x, 0.42, 0.0), 0.05, 0.05)
        m.box("t_iron", (x, 0.42, 0.012), (0.14, 0.14, 0.024))
        for z in (-0.12, -deck + 0.1):
            m.box("t_iron", (x, -0.06, z), (0.05, 0.16, 0.05))
    n = 9
    for k in range(n):
        m.box("t_timber", (0, -0.14, 0.3 - k * (0.3 + deck + 1.4) / (n - 1)), (0.5, 0.1, 0.035))
    return m.finish()


def rowboat():
    """Wooden rowing boat pulled up on the sand, 3.7 m long. Bow toward -Y."""
    m = Mesh("Rowboat")
    bm = m.bm
    NS, NJ, Lh, H = 18, 6, 1.85, 0.58
    def station(t, inset):
        w = 0.72 * (1 - max(0.0, (t - 0.42) / 0.58) ** 2.3) * (0.74 + 0.26 * min(1.0, t / 0.42))
        w = max(w - inset, 0.015)
        keel = 0.04 + 0.30 * max(0.0, (t - 0.55) / 0.45) ** 2 + inset * 0.8
        sheer = H + 0.10 * (2 * t - 1) ** 2
        y = Lh - t * 2 * Lh
        y = y - inset * (1 if t < 0.02 else 0) * 0.9 + (inset * 0.9 if t > 0.98 else 0)
        pts = []
        for j in range(-NJ, NJ + 1):
            a = abs(j) / NJ * math.pi / 2
            x = math.copysign(w * math.sin(a) ** 0.75, j) if j else 0.0
            z = keel + (sheer - keel) * (1 - math.cos(a)) ** 1.15
            pts.append(bm.verts.new((x, y, z)))
        return pts
    def shell(inset, mat, outward):
        rows = [station(i / NS, inset) for i in range(NS + 1)]
        faces = []
        for i in range(NS):
            for j in range(2 * NJ):
                faces.append(bm.faces.new((rows[i][j], rows[i][j + 1], rows[i + 1][j + 1], rows[i + 1][j])))
        faces.append(bm.faces.new(rows[0]))                       # the transom (stern, +Y)
        bm.normal_update()
        for f in faces:
            c = f.calc_center_median()
            out = c - Vector((0, c.y * 0.9, 0.42))
            if (f.normal.dot(out) > 0) != outward:
                f.normal_flip()
        m._tag(faces, mat)
        return rows
    o = [station(i / NS, 0.0) for i in range(NS + 1)]             # the hull's outline; lapped planks are laid on it (B1984)
    back = bm.faces.new(o[0])
    back.normal_update()
    if back.normal.y < 0:
        back.normal_flip()
    m._tag([back], "t_boatpaint")
    hull = []
    def proud(row, j, by):                                        # a point of the outline, moved straight out of the hull
        q = row[j].co
        d = Vector((q.x, 0, (q.z - 0.5) * 0.9 - 0.02)).normalized()
        return q + d * by
    for side in (-1, 1):
        for s_ in range(NJ):                                      # planks from the gunwale down, each lapping over the next one below
            hi, lo = NJ + side * (NJ - s_), NJ + side * (NJ - s_ - 1)
            up = [bm.verts.new(proud(r_, hi, 0.001)) for r_ in o]
            dn = [bm.verts.new(proud(r_, lo, 0.015)) for r_ in o]
            dn2 = [bm.verts.new(v.co) for v in dn]                # the lower edge again, so the lap has a crisp corner
            un = [bm.verts.new(proud(r_, lo, 0.0)) for r_ in o]
            run = [0.0]
            for a, b in zip(dn, dn[1:]):
                run.append(run[-1] + (b.co - a.co).length / 1.6)
            row, shift = (s_ + (2 if side > 0 else 0)) % 4, 0.37 * s_ + (0.5 if side > 0 else 0.0)
            v1, v0 = 1 - row / 4, 1 - (row + 1) / 4
            for i in range(NS):
                for quad, vv in (((up[i], dn[i], dn[i + 1], up[i + 1]), (v1, v0, v0, v1)), ((dn2[i], un[i], un[i + 1], dn2[i + 1]), (v0 + 0.01, v0 + 0.004, v0 + 0.004, v0 + 0.01))):
                    f = bm.faces.new(quad if side < 0 else quad[::-1])
                    f.smooth = vv[0] == v1
                    uv = dict(zip(quad, zip((run[i], run[i], run[i + 1], run[i + 1]), vv)))
                    m.own_uv[f] = {k_: (w_[0] + shift, w_[1]) for k_, w_ in uv.items()}
                    hull.append(f)
    bm.normal_update()
    for f in hull:                                                # every plank faces out of the hull, every lap faces down
        c = f.calc_center_median()
        if f.normal.dot(Vector((c.x, 0, c.z - 0.5)) if f.smooth else Vector((0, 0, -1))) < 0:
            f.normal_flip()
    m._tag(hull, "t_boatpaint")
    i_ = shell(0.045, "t_wood_gray", False)
    rim = []
    for i in range(NS):
        for j in (0, 2 * NJ):
            rim.append(bm.faces.new((o[i][j], o[i + 1][j], i_[i + 1][j], i_[i][j])))
    for j in range(2 * NJ):
        f = bm.faces.new((o[0][j], o[0][j + 1], i_[0][j + 1], i_[0][j]))
        rim.append(f)
    bm.normal_update()
    for f in rim[:2 * NS]:
        if f.normal.z < 0:
            f.normal_flip()
    for f in rim[2 * NS:]:
        bm.faces.remove(f)                                        # the transom ring is covered by the cap board below
    m._tag(rim[:2 * NS], "t_wood_gray")
    for side in (0, 2 * NJ):                                      # a rubbing strake along each gunwale
        m.bm.verts.ensure_lookup_table()
        sx = -1 if side == 0 else 1
        for a, b in zip(o, o[1:]):
            m.beam("t_wood_old", a[side].co + Vector((sx * 0.012, 0, -0.012)), b[side].co + Vector((sx * 0.012, 0, -0.012)), 0.035)
    for k in range(3, NS - 1, 2):                                 # ribs inside, bent against the planks
        w = station(k / NS, 0.052)
        for a, b in zip(w, w[1:]):
            m.beam("t_wood_gray", a.co, b.co, 0.03, 0.018)
        for v in w:
            bm.verts.remove(v)
    m.box("t_wood_gray", (0, Lh - 0.02, 0.50), (1.12, 0.07, 0.42))     # transom board
    for y, w in ((0.95, 1.16), (0.0, 1.34), (-0.95, 0.98)):       # thwarts
        m.box("t_wood_gray", (0, y, 0.40), (w, 0.24, 0.035))
    for sx in (-1, 1):                                            # oars laid across the thwarts: a round loom and a thin blade
        _tube(m, "t_wood", [(sx * 0.20, 1.45, 0.455), (sx * 0.24, -0.55, 0.455), (sx * 0.245, -0.72, 0.452)], [0.022, 0.024, 0.02], sides=8)
        m.box("t_wood", (sx * 0.245, -0.85, 0.45), (0.13, 0.5, 0.016))
        m.box("t_iron", (sx * 0.705, 0.28, 0.63), (0.05, 0.09, 0.05))  # a rowlock on the gunwale
    m.box("t_wood_gray", (0, 0.15, 0.02), (0.05, 3.3, 0.09))      # keel, and the stem it runs up into
    _tube(m, "t_wood_old", [(0, -Lh + 0.5, 0.06), (0, -Lh + 0.22, 0.16), (0, -Lh + 0.04, 0.33), (0, -Lh - 0.012, 0.5), (0, -Lh - 0.03, H + 0.16)], 0.032, sides=6)
    m.rope([(0.0, -1.62, 0.55), (0.10, -1.45, 0.36), (0.16, -1.25, 0.30), (0.02, -1.15, 0.28), (-0.12, -1.28, 0.29), (0.0, -1.4, 0.30), (0.14, -1.3, 0.31)], 0.011, sides=6)   # the painter, dropped in the bow
    ob = m.finish(recalc=False)
    ob.data.transform(Matrix.Rotation(math.radians(11), 4, 'Y'))  # heeled over on the sand
    return ob


def beach_umbrella(name, col):
    """A beach umbrella: eight ribs bowed under the cloth, the panels drawn in between them, a short scalloped valance, a turned
    pole with its tilt joint, pushed into the sand at a lean (B1984: a flat-sided cone)."""
    m = Mesh(name)
    _tube(m, "t_wood", [(0, 0, -0.5), (0, 0, 1.25)], 0.021, sides=10)
    _tube(m, "t_white", [(0, 0, 1.25), (0, 0, 2.40)], 0.016, sides=10)
    _round(m, "t_steel", (0, 0, 1.20), [(0.026, 0.0), (0.030, 0.01), (0.030, 0.09), (0.026, 0.10)], 10)
    _round(m, "t_steel", (0, 0, 1.86), [(0.02, 0.0), (0.036, 0.01), (0.036, 0.04), (0.02, 0.05)], 10)
    ribs, R, zt, zr = 8, 1.45, 2.34, 1.93
    drop = lambda t: zt - (zt - zr) * (0.55 * t + 0.45 * t ** 2.2)                   # the bow of a rib under load
    for k in range(ribs):
        mat = col if k % 2 == 0 else "t_canvas"
        def at(u, v, k=k):
            a = math.tau * (k + u) / ribs
            t = 0.02 + 0.98 * min(1.0, v / 0.88)
            pull = math.sin(math.pi * u)
            q = R * t * (1 - 0.055 * pull * t)                                    # the hem curves in between ribs, the cloth lies a little hollow
            z = drop(t) - 0.055 * pull * t * (1.25 - t) + 0.004 * math.sin(u * 19 + k) * t
            if v > 0.88:                                                          # the valance, hanging in two scallops a panel
                w = (v - 0.88) / 0.12
                z -= w * (0.09 + 0.045 * abs(math.sin(math.tau * u)))
                q += 0.012 * w * math.sin(u * 15 + k * 2)
            return (q * math.cos(a), q * math.sin(a), z)
        _cloth(m, [mat], at, 9, 10, thick=0.005)
        a = math.tau * k / ribs
        pts = [(R * t * math.cos(a), R * t * math.sin(a), drop(t) - 0.016) for t in (0.03, 0.35, 0.68, 1.0)]
        _tube(m, "t_white", pts, 0.0065, sides=5)
        m.beam("t_white", (0.03 * math.cos(a), 0.03 * math.sin(a), 1.89), (0.62 * R * math.cos(a), 0.62 * R * math.sin(a), drop(0.62) - 0.02), 0.009)       # its stretcher
        _ball(m, "t_white", (R * 1.004 * math.cos(a), R * 1.004 * math.sin(a), zr - 0.016), 0.014, seg=8)
    _round(m, "t_white", (0, 0, zt - 0.01), [(0.05, 0.0), (0.045, 0.02), (0.018, 0.045), (0.016, 0.09), (0.004, 0.10)], 12)
    ob = m.finish(recalc=False)
    ob.data.transform(Matrix.Rotation(math.radians(7), 4, 'X'))
    return ob


def beach_chair():
    """Wooden sun lounger with a canvas sling, head end toward +Y (it faces the water at -Y)."""
    m = Mesh("BeachChair")
    for x in (-0.3, 0.3):
        m.box("t_wood", (x, -0.25, 0.26), (0.05, 1.45, 0.05))
        m.beam("t_wood", (x, 0.45, 0.27), (x, 0.98, 0.78), 0.05)
        m.beam("t_wood", (x, 0.92, 0.72), (x, 1.12, 0.0), 0.04)
        for y in (-0.9, 0.3):
            m.box("t_wood", (x, y, 0.12), (0.05, 0.05, 0.27))
    for y in (-0.95, 0.45):
        m.box("t_wood", (0, y, 0.26), (0.6, 0.05, 0.04))
    m.box("t_wood", (0, 0.98, 0.78), (0.66, 0.04, 0.04))
    m.box("t_canvas", (0, -0.25, 0.292), (0.54, 1.38, 0.016))
    m.beam("t_canvas", (0, 0.45, 0.30), (0, 0.97, 0.80), 0.54, 0.016)
    return m.finish()


def _heap(m, mat, c, rx, ry, h, seed, rings=9, seg=32, ragged=1.0):
    """A heap poured out of a chute: a soft peak, straight sides, a ragged foot that thins out to nothing (B1984)."""
    from mathutils import noise
    c = Vector(c)
    sc = UVS.get(mat, 1.0)
    lean = Vector((0.12 * rx, -0.06 * ry))
    at = lambda x, y, s: noise.noise(Vector((x * s + seed * 3.7, y * s - seed * 1.3, seed * 0.9)))
    top = m.bm.verts.new(c + Vector((lean.x, lean.y, h * 0.93)))
    loops = []
    for i in range(1, rings + 1):
        t = i / rings
        loop = []
        for k in range(seg):
            a = math.tau * k / seg
            foot = 1 + ragged * 0.16 * at(math.cos(a) * 1.3, math.sin(a) * 1.3, 1.0) * 2
            x, y = rx * t * foot * math.cos(a), ry * t * foot * math.sin(a)
            z = h * (math.sqrt((1 - t) ** 2 + 0.05) - 0.2236) / 0.8011 * (1 - 0.25 * t * (1 - t) * 4 * 0.5)
            z += h * 0.10 * at(x, y, 2.6) * min(1.0, 3 * (1 - t))
            loop.append(m.bm.verts.new(c + Vector((x + lean.x * (1 - t), y + lean.y * (1 - t), max(z, 0.004) if i < rings else -0.01))))
        loops.append(loop)
    fs = []
    for k in range(seg):
        q = (k + 1) % seg
        fs.append(m.bm.faces.new((top, loops[0][k], loops[0][q])))
        for a_, b_ in zip(loops, loops[1:]):
            fs.append(m.bm.faces.new((a_[k], b_[k], b_[q], a_[q])))
    for f in fs:
        f.smooth = True
        m.own_uv[f] = {v: (v.co.x / sc, v.co.y / sc) for v in f.verts}
    m._tag(fs, mat)


def _slab(m, mat, c, sz, seed, sub=3, rough=0.24, freq=1.7):
    """A block of bedded rock: _blob() with upright faces and flat beds instead of a lens that tapers to an edge."""
    from mathutils import noise
    r = bmesh.ops.create_icosphere(m.bm, subdivisions=sub, radius=1.0)
    for v in r["verts"]:
        d = v.co.normalized()
        e = d * (abs(d.x) ** 4 + abs(d.y) ** 4 + abs(d.z) ** 4) ** -0.25
        k = 0.94 + rough * noise.noise(d * freq + Vector((seed * 7.3, seed * 1.9, seed * 4.1))) + rough * 0.45 * noise.noise(d * freq * 3.1 + Vector((seed, 0, 0)))
        v.co = Vector((c[0] + e.x * k * sz[0], c[1] + e.y * k * sz[1], c[2] + e.z * k * sz[2]))
    m._tag({f for v in r["verts"] for f in v.link_faces}, mat)


def _blob(m, mat, c, sz, seed, sub=3, rough=0.22, freq=1.1):
    from mathutils import noise
    r = bmesh.ops.create_icosphere(m.bm, subdivisions=sub, radius=1.0)
    for v in r["verts"]:
        d = v.co.normalized()
        k = 1 + rough * noise.noise(d * freq + Vector((seed * 7.3, seed * 1.9, seed * 4.1))) \
            + rough * 0.4 * noise.noise(d * freq * 3.1 + Vector((seed, 0, 0)))
        v.co = Vector((c[0] + d.x * k * sz[0], c[1] + d.y * k * sz[1], c[2] + d.z * k * sz[2]))
    m.last_blob = {f for v in r["verts"] for f in v.link_faces}
    m._tag(m.last_blob, mat)


def beach_rock():
    m = Mesh("BeachRock")
    _blob(m, "t_beachrock", (0, 0, 0.2), (0.95, 0.72, 0.56), 1, sub=4, rough=0.5, freq=1.7)
    _blob(m, "t_beachrock", (0.85, 0.35, 0.05), (0.45, 0.38, 0.3), 2, sub=3, rough=0.5, freq=1.9)
    _blob(m, "t_beachrock", (-0.7, -0.5, 0.02), (0.3, 0.36, 0.24), 3, sub=3, rough=0.5, freq=1.9)
    return m.finish()


def hay_stack():
    """Square hay bales stacked by a farm shed (B406 haystacks): five on the ground, three on top, two strings each."""
    m = Mesh("HayStack")
    import random as _r
    rnd = _r.Random(9)
    for layer, n in ((0, 5), (1, 3)):
        for k in range(n):
            x = (k - (n - 1) / 2) * 0.95
            y = rnd.uniform(-0.04, 0.04)
            z = 0.21 + layer * 0.42
            a = rnd.uniform(-0.06, 0.06)
            m.box("t_hay", (x, y, z), (0.9, 0.46, 0.42), rot=(0, 0, a))
            for sx in (-0.22, 0.22):
                m.box("t_rope", (x + sx, y, z), (0.02, 0.475, 0.43), rot=(0, 0, a))
    return m.finish()


def town_street(name, road_half, walk):
    """A 10 m piece of paved town street (B520): asphalt between concrete curbs, a concrete sidewalk each side.
    Runs along x; the road top is 5 cm and the walks 15 cm above the model's origin."""
    m = Mesh(name)
    L = 10.0
    m.box("c_asphalt", (0, 0, -0.2), (L, road_half * 2, 0.5))
    for sgn in (-1, 1):
        m.box("c_concrete", (0, sgn * (road_half + 0.075), -0.08), (L, 0.15, 0.5))       # curb, 2 cm proud of the walk
        m.box("c_pave", (0, sgn * (road_half + 0.15 + walk / 2), -0.1), (L, walk, 0.5))
    return m.finish()


def town_street_end(road_half, walk):
    """Where the paved town street meets the dirt road: the asphalt breaks off in a ragged edge with crumbs and a few
    loose lumps before it, and the sidewalks slope down to the ground, so there is no hard edge. Runs along -x, which is
    +x in the game: it ran the other way until build 3765 (B1984), so every one lay hidden under its own street and the
    paving stopped dead in a straight line across the dirt."""
    m = Mesh("TownStreetEnd" if road_half > 3.2 else "TownStreetEndB")
    import random
    rng = random.Random(41 if road_half > 3.2 else 42)
    bm = m.bm

    def strip(mat, rows, z0):
        """Rows of points across the piece, joined to one top, with a skirt down to z0 all round."""
        vs = [[bm.verts.new((-x, y, z)) for x, y, z in r] for r in rows]
        faces, n = [], len(vs[0])
        for a, b in zip(vs[:-1], vs[1:]):
            for k in range(n - 1):
                faces.append(bm.faces.new((a[k], a[k + 1], b[k + 1], b[k])))
        rim = vs[0] + [r[-1] for r in vs[1:]] + vs[-1][-2::-1] + [r[0] for r in vs[-2:0:-1]]
        low = [bm.verts.new((v.co.x, v.co.y, z0)) for v in rim]
        for k in range(len(rim)):
            q = (k + 1) % len(rim)
            faces.append(bm.faces.new((rim[q], rim[k], low[k], low[q])))
        if sum(f.calc_area() * (f.normal_update() or f.normal.z) for f in faces[:(len(vs) - 1) * (n - 1)]) < 0:
            for f in faces:
                f.normal_flip()
        m._tag(faces, mat)

    # The paving keeps its width and breaks off along a line with big bites, small bites and crumbs in it (B2283): it narrowed
    # to a point like a spearhead, with edges a meter long and dead straight (build 3766, style-streets-pine).
    waves = [(rng.uniform(0, math.tau), f * rng.uniform(0.85, 1.15), h) for f, h in ((0.9, 0.34), (1.7, 0.20), (3.6, 0.10), (7.5, 0.055), (15.0, 0.03), (29.0, 0.016))]
    L, across, rows = 6.4, 72, []
    edge, side = [], []
    for k in range(across + 1):
        a = k / (across / 2) - 1
        y = a * road_half
        bite = sum(h * math.sin(f * y + p) for p, f, h in waves) + rng.uniform(-0.02, 0.02)
        edge.append(L + bite - 1.1 * max(0.0, abs(a) - 0.72) ** 1.5 / 0.28 ** 1.5)        # the corners went first, under the wheels that cut them
    for i, t in enumerate((0.0, 0.45, 0.8, 0.95, 1.0)):
        row = []
        for k in range(across + 1):
            a = k / (across / 2) - 1
            worn = 0.05 * max(0.0, t - 0.45) / 0.55 * (1 + math.sin(7.0 * edge[k] + k)) * (abs(a) == 1)        # the sides crumble a little too
            row.append((edge[k] * t, a * (road_half - worn), 0.05 - (0.0, 0.0, 0.004, 0.012, 0.028)[i]))
        rows.append(row)
    strip("c_asphalt", rows, -0.45)
    for q in range(46):                                                # crumbs and a few lumps broken off the edge, pressed into the dirt
        k = rng.randrange(2, across - 1)
        r = rng.uniform(0.09, 0.15) if q < 5 else rng.uniform(0.018, 0.06)
        x, y = edge[k] + r + rng.expovariate(1 / (0.5 if q < 5 else 0.28)), (k / (across / 2) - 1) * road_half + rng.uniform(-0.1, 0.1)
        turn, n = rng.uniform(0, math.tau), 8 if q < 5 else 6
        ring = [(x + math.cos(b) * r * u, y + math.sin(b) * r * u * 0.8) for b, u in [(turn + c * math.tau / n, rng.uniform(0.75, 1.12)) for c in range(n)]]
        top = 0.012 + 0.22 * r
        vs = [bm.verts.new((-px, py, top * rng.uniform(0.35, 0.6))) for px, py in ring]
        mid = [bm.verts.new((-(x + (px - x) * 0.6), y + (py - y) * 0.6, top * rng.uniform(0.9, 1.1))) for px, py in ring]
        low = [bm.verts.new((v.co.x, v.co.y, -0.06)) for v in vs]
        fs = [bm.faces.new(mid[::-1])]
        for c in range(n):
            e = (c + 1) % n
            fs += [bm.faces.new((vs[c], mid[c], mid[e], vs[e])), bm.faces.new((low[c], vs[c], vs[e], low[e]))]
        bm.normal_update()
        if fs[0].normal.z < 0:
            for f in fs:
                f.normal_flip()
        m._tag(fs, "c_asphalt")
    for sgn in (-1, 1):
        out = []
        for i, x in enumerate((0.0, 1.2, 2.4, 3.4)):
            out.append([(x + (rng.uniform(-0.3, 0.3) if i == 3 else 0), sgn * (road_half + (0.15 + walk) * f), 0.15 - 0.12 * min(1, x / 2.8)) for f in (0, 0.34, 0.67, 1)])
        strip("c_pave", out, -0.4)
    return m.finish()


def hitch_rail():
    """A hitching rail for tying horses outside a shop (B520): two peeled posts set in the ground and a round rail let into
    them, rubbed smooth by lead ropes, with two tie rings; 2.6 m (B1984: eight-sided rods)."""
    m = Mesh("HitchRail")
    for k, x in enumerate((-1.2, 1.2)):
        _log(m, (x, 0, -0.1), (x, 0, 1.10), 0.078, seed=k + 1, mat="t_wood_old", sides=12, taper=0.94, wander=0.006, rough=0.03)
        _round(m, "t_rust", (x, 0, 1.02), [(0.079, 0.0), (0.082, 0.003), (0.082, 0.03), (0.079, 0.033)], 14)       # an iron hoop keeps the top from splitting
    _log(m, (-1.34, 0, 0.96), (1.34, 0, 0.965), 0.049, seed=5, mat="t_wood_old", sides=12, taper=0.95, wander=0.012, rough=0.03)
    for x in (-0.7, 0.4):
        m.cyl("t_iron", (x, -0.062, 0.955), 0.012, 0.02, sides=8, rot=Matrix.Rotation(math.radians(90), 4, 'X'))
        _tube(m, "t_iron", [(x + 0.036 * math.cos(math.tau * q / 12), -0.066, 0.918 + 0.036 * math.sin(math.tau * q / 12)) for q in range(12)], 0.005, sides=5, closed=True)
    return m.finish()


def corrugated(m, mat, x0, x1, L, dz, M, lift=0.0, period=0.13, amp=0.022, t=0.004, n=5):
    """A corrugated tin sheet from x0 to x1 (along its waves) and L long (along y, centred), as a thin closed
    solid: a sine wave top, the same wave t below, and closed ends, so it reads from above, below and at the
    eaves. dz raises it (for lapped sheets); lift bends its -y (lower) end up by that much. M places it."""
    bm = m.bm
    cols = max(2, int(round((x1 - x0) / period * n)))
    def z_at(x, y):
        return dz + amp * 0.5 * (1 - math.cos(2 * math.pi * (x - x0) / period)) + lift * max(0.0, (-y / (L / 2))) ** 2
    rows = (-L / 2, -L / 4, L / 2)
    top, bot = [], []
    for i in range(cols + 1):
        x = x0 + (x1 - x0) * i / cols
        top.append([bm.verts.new(M @ Vector((x, y, z_at(x, y)))) for y in rows])
        bot.append([bm.verts.new(M @ Vector((x, y, z_at(x, y) - t))) for y in rows])
    faces = []
    R = len(rows)
    for i in range(cols):
        for j in range(R - 1):
            faces.append(bm.faces.new((top[i][j], top[i + 1][j], top[i + 1][j + 1], top[i][j + 1])))
            faces.append(bm.faces.new((bot[i][j + 1], bot[i + 1][j + 1], bot[i + 1][j], bot[i][j])))
        faces.append(bm.faces.new((bot[i][0], bot[i + 1][0], top[i + 1][0], top[i][0])))
        faces.append(bm.faces.new((top[i][R - 1], top[i + 1][R - 1], bot[i + 1][R - 1], bot[i][R - 1])))
    for i, sgn in ((0, 1), (cols, -1)):
        for j in range(R - 1):
            q = (top[i][j], top[i][j + 1], bot[i][j + 1], bot[i][j])
            faces.append(bm.faces.new(q if sgn > 0 else q[::-1]))
    m._tag(faces, mat)


def lodging_stall():
    """A single box stall beside a place you can stay the night (B1412): for 10-20 coins your horse sleeps in it,
    fed, watered and brushed. Timber posts with knee braces under the plates, walls of weathered gray boards
    (t_stallboard, the boards in its texture) with battens and a kick board, rafter tails under a rusty tin roof
    that falls to the back, a front of boards with iron bars above and boards over the gate, and an opening for the
    hinged gate (LodgingStallGate, hung on the post at Blender x = +0.62). Inside: straw bedding, a corner hay rack
    and a water bucket. 3.8 m wide, 3.8 m deep; the front faces -y (Unity +z). WorldLodging gives it its colliders."""
    import random as _r
    rnd = _r.Random(1412)
    m = Mesh("LodgingStall")
    W, D, HF, HB = 3.8, 3.8, 2.95, 2.55
    hw, hd = W / 2, D / 2
    def h_at(y):                                                                              # roof plate height along y
        return HF - (HF - HB) * (y + hd) / D
    for x, y, h in ((-hw, -hd, HF), (hw, -hd, HF), (-hw, hd, HB), (hw, hd, HB), (-0.68, -hd, HF), (0.68, -hd, HF)):
        m.box("t_stallframe", (x, y, h / 2 - 0.05), (0.16, 0.16, h + 0.1))                      # posts, set a little in the ground
    m.box("t_stallframe", (0, -hd, HF - 0.12), (W + 0.16, 0.18, 0.2))                           # front plate
    m.box("t_stallframe", (0, hd, HB - 0.12), (W + 0.16, 0.18, 0.2))                            # back plate
    for sx in (-1, 1):
        m.box("t_stallframe", (sx * hw, 0, (HF + HB) / 2 - 0.12), (0.18, D, 0.18), rot=(-math.atan2(HF - HB, D), 0, 0))   # falls to the back with the roof
    # knee braces from the corner posts to the front plate
    for x0, sgn in ((-hw, 1), (hw, -1)):
        m.beam("t_stallframe", (x0 + sgn * 0.06, -hd - 0.02, HF - 0.75), (x0 + sgn * 0.62, -hd - 0.02, HF - 0.2), 0.09)
    # walls: single gray boards 0.2 m wide with a thin gap between them, laid on the texture's own board seams
    # (planar UVs repeat every 1 m with five boards, so a board from 0.2k to 0.2k + 0.2 shows one whole board),
    # each a few mm in or out and a little skewed, so light shows through the gaps and the skin is not a sheet.
    # A few boards were replaced over the years: newer tan or darker ones, a little proud, some shorter.
    GAP = 0.014
    def boards(a0, a1, top, place, odd=0.0, short=True, pick=None):
        k0, k1 = math.floor(a0 / 0.2 + 1e-6), math.ceil(a1 / 0.2 - 1e-6)
        for k in range(k0, k1):
            b0, b1 = max(a0, k * 0.2 + GAP / 2), min(a1, k * 0.2 + 0.2 - GAP / 2)
            if b1 - b0 < 0.04:
                continue
            a = (b0 + b1) / 2
            h = top(a) - rnd.uniform(0.0, 0.03)
            mat, out = "t_stallboard", rnd.uniform(-0.004, 0.004)
            if (rnd.random() < odd) if pick is None else (k - k0) in pick:
                mat, out = rnd.choice(("t_stallframe", "t_stallboard_new", "t_stallboard_new")), 0.012
                mat = "t_stallboard_new" if pick is not None else mat
                h -= rnd.choice((0.0, 0.0, rnd.uniform(0.1, 0.5))) if short else 0.0
            place(mat, a, b1 - b0, h, out, rnd.uniform(-0.012, 0.012))
    boards(-hw + 0.08, hw - 0.08, lambda a: HB - 0.2,
           lambda mat, a, w, h, out, sk: m.box(mat, (a, hd - 0.05 + out, 0.02 + h / 2), (w, 0.03, h), rot=(0, 0, sk)), odd=0.2)
    for sx in (-1, 1):
        x = sx * (hw - 0.05)
        boards(-hd + 0.08, hd - 0.08, lambda a: h_at(a) - 0.2,
               lambda mat, a, w, h, out, sk, x=x, sx=sx: m.box(mat, (x + sx * out, a, 0.02 + h / 2), (0.03, w, h), rot=(0, 0, sk)), odd=0.18)
        for k in range(1, 9):
            y = -hd + k * D / 9
            m.box("t_stallframe", (sx * (hw - 0.02), y, (h_at(y) - 0.2) / 2 + 0.02), (0.025, 0.05, h_at(y) - 0.24))
        m.box("t_stallframe", (sx * (hw - 0.03), 0, 0.15), (0.035, D - 0.2, 0.26))
    for k in range(1, 9):
        m.box("t_stallframe", (-hw + k * W / 9, hd - 0.02, HB / 2 - 0.08), (0.05, 0.025, HB - 0.24))
    m.box("t_stallframe", (0, hd - 0.03, 0.15), (W - 0.2, 0.035, 0.26))
    for sx in (-1, 1):                                                                        # rails the boards are nailed to
        for z in (0.45, 1.6):
            m.box("t_stallframe", (sx * (hw - 0.12), 0, z), (0.07, D - 0.2, 0.12))
    for z in (0.45, 1.6):
        m.box("t_stallframe", (0, hd - 0.12, z), (W - 0.2, 0.07, 0.12))
    # front panels either side of the gate: boards to 1.3 m, a rail, iron bars to 2.2 m, a top rail
    for x0, x1 in ((-hw + 0.08, -0.76), (0.76, hw - 0.08)):
        cx, w = (x0 + x1) / 2, x1 - x0
        boards(x0, x1, lambda a: 1.3,
               lambda mat, a, bw, h, out, sk: m.box(mat, (a, -hd + 0.02 - out, 0.04 + h / 2), (bw, 0.03, h), rot=(0, 0, sk)), short=False, pick=(1, 3) if cx < 0 else (2,))   # set boards: always shows; full height, no holes
        m.box("t_stallframe", (cx, -hd - 0.01, 0.15), (w, 0.035, 0.26))
        m.box("t_stallframe", (cx, -hd + 0.02, 1.36), (w, 0.1, 0.1))
        m.box("t_stallframe", (cx, -hd + 0.02, 2.22), (w, 0.1, 0.1))
        bars = int(w / 0.11)
        for k in range(bars):
            m.cyl("t_iron", (x0 + w * (k + 0.5) / bars, -hd + 0.02, 1.41), 0.014, 0.76, sides=6)
    m.box("t_stallframe", (0, -hd, 2.3), (1.36, 0.14, 0.14))                                    # header over the gate
    m.box("t_stallboard", (0, -hd + 0.03, (2.37 + HF - 0.22) / 2), (W - 0.16, 0.04, HF - 0.22 - 2.37))   # boards over the front
    # rafters with their tails out under the eaves, and the rusty tin on top
    pitch = math.atan2(HF - HB, D)
    for k in range(6):
        x = -hw + 0.1 + k * (W - 0.2) / 5
        m.beam("t_stallframe", (x, -hd - 0.38, h_at(-hd - 0.38) + 0.02), (x, hd + 0.3, h_at(hd + 0.3) + 0.02), 0.07, 0.12)
    for y in (-0.9, 0.9):
        m.box("t_stallframe", (0, y, h_at(y) + 0.1), (W + 0.4, 0.1, 0.07))
    # the tin: three corrugated sheets (a real wave you see at the eaves and against the sky), lapped one wave
    # over the next, the middle one lifted a little at its lower end where a nail has pulled
    L = D / math.cos(pitch) + 0.8
    for k, (x0, x1) in enumerate(((-hw - 0.35, -hw + 1.25), (-hw + 1.12, -hw + 2.72), (-hw + 2.59, hw + 0.35))):
        lift = 0.035 if k == 1 else 0.0
        corrugated(m, "t_roof_rust", x0, x1, L, 0.0035 * k,
                   Matrix.Translation(Vector((0, -0.04, (HF + HB) / 2 + 0.15))) @ Matrix.Rotation(-pitch, 4, 'X'), lift)
    m.box("t_stallframe", (0, -hd - 0.43, h_at(-hd - 0.43) + 0.05), (W + 0.7, 0.04, 0.16))       # fascia board
    # where it meets the ground: a fieldstone under each post and a low bank of trodden dirt against the walls,
    # ragged in plan and falling away outward, so the walls do not end in a ruled line on the grass. Both go
    # 0.35 m into the ground, so on a slope (up to 0.5 m across the stall) no gap opens under them.
    for x, y in ((-hw, -hd), (hw, -hd), (-hw, hd), (hw, hd), (-0.68, -hd), (0.68, -hd)):
        m.box("t_stone", (x + rnd.uniform(-0.02, 0.02), y + rnd.uniform(-0.02, 0.02), -0.13), (rnd.uniform(0.34, 0.42), rnd.uniform(0.34, 0.42), 0.44), rot=(0, 0, rnd.uniform(-0.3, 0.3)))
    def bank(p0, p1, nrm, wide=(0.3, 0.55), high=(0.05, 0.11), step=0.45):
        (ax, ay), (bx, by) = p0, p1
        n = max(1, int(round(math.hypot(bx - ax, by - ay) / step)))
        pts = []
        for i in range(n + 1):
            t = i / n
            pts.append((ax + (bx - ax) * t, ay + (by - ay) * t, rnd.uniform(*wide), rnd.uniform(*high)))
        bm, faces = m.bm, []
        ring = []
        for x, y, w, h in pts:                                                                # wall foot, crest, toe
            ring.append((bm.verts.new((x - nrm[0] * 0.06, y - nrm[1] * 0.06, h)),
                         bm.verts.new((x + nrm[0] * w * 0.35, y + nrm[1] * w * 0.35, h * 0.8)),
                         bm.verts.new((x + nrm[0] * w, y + nrm[1] * w, -0.35))))
        for i in range(n):
            a, b = ring[i], ring[i + 1]
            for j in range(2):
                faces.append(bm.faces.new((a[j], a[j + 1], b[j + 1], b[j])))
        for a, flip in ((ring[0], False), (ring[-1], True)):                                   # close the two ends
            low = bm.verts.new((a[0].co.x, a[0].co.y, -0.35))
            q = (a[0], low, a[2], a[1])
            faces.append(bm.faces.new(q[::-1] if flip else q))
        m._tag(faces, "t_yard")
    bank((-hw - 0.1, hd), (hw + 0.1, hd), (0, 1))
    bank((-hw, -hd - 0.1), (-hw, hd + 0.1), (-1, 0))
    bank((hw, -hd - 0.1), (hw, hd + 0.1), (1, 0))
    bank((-hw - 0.1, -hd), (-0.7, -hd), (0, -1))
    bank((0.7, -hd), (hw + 0.1, -hd), (0, -1))
    bank((-0.7, -hd), (0.7, -hd), (0, -1), wide=(0.9, 1.3), high=(0.03, 0.05), step=0.35)      # trodden bare in front of the gate
    # straw bedding: a low, uneven layer, a little thicker by the walls
    m.box("t_bale", (0, 0, 0.03), (W - 0.2, D - 0.2, 0.06))
    for k in range(10):
        x = rnd.uniform(-hw + 0.4, hw - 0.4)
        y = rnd.uniform(-hd + 0.4, hd - 0.4)
        m.box("t_bale", (x, y, 0.06), (rnd.uniform(0.5, 1.0), rnd.uniform(0.4, 0.9), 0.05), rot=(0, 0, rnd.uniform(0, 3.1)))
    for sx in (-1, 1):
        m.box("t_bale", (sx * (hw - 0.3), 0, 0.08), (0.35, D - 0.5, 0.1))
    # corner hay rack (back left, as you look in) with hay in it, and a water bucket on a hook (back right)
    rx, ry = hw - 0.42, hd - 0.42
    m.box("t_iron", (rx, ry, 1.25), (0.62, 0.62, 0.04), rot=(0, 0, math.radians(45)))
    for k in range(7):
        a = -0.3 + k * 0.1
        m.beam("t_iron", (rx + a * 0.7 - 0.2, ry - a * 0.7 - 0.2, 1.25), (rx + a * 0.7 + 0.05, ry - a * 0.7 + 0.05, 1.75), 0.02)
    _blob(m, "t_bale", (rx + 0.02, ry + 0.02, 1.49), (0.27, 0.27, 0.23), 5, sub=3, rough=0.5, freq=2.6)
    m.cyl("t_iron", (-hw + 0.3, hd - 0.28, 0.72), 0.17, 0.32, sides=12, r1=0.2)
    m.cyl("t_water", (-hw + 0.3, hd - 0.28, 0.99), 0.18, 0.02, sides=12)
    m.box("t_iron", (-hw + 0.3, hd - 0.1, 1.08), (0.05, 0.05, 0.12))
    # a bale of hay and a pitchfork against the outside of the right wall (Unity -x side)
    bc = (hw + 0.46, -0.6, 0.0)
    _bale(m, (bc[0], bc[1], 0.0), (math.pi / 2 + 0.05, 0.0), 90)                             # B1984: three overlapping boxes read as a yellow crate
    for k in range(6):                                                                       # loose straw at its foot
        m.box("t_bale", (bc[0] + rnd.uniform(-0.35, 0.35), bc[1] + rnd.uniform(-0.6, 0.6), 0.004), (rnd.uniform(0.15, 0.3), rnd.uniform(0.05, 0.12), 0.008), rot=(0, 0, rnd.uniform(0, 3.1)))
    m.beam("t_stallframe", (hw + 0.2, 0.6, 0.0), (hw + 0.12, 0.75, 1.45), 0.035)
    m.box("t_iron", (hw + 0.2, 0.6, 0.12), (0.03, 0.22, 0.22))
    return m.finish()


def lodging_stall_gate():
    """The stall's gate (B1412), hung on its post: the origin is the hinge line, the leaf runs to Blender -x
    (Unity +x) for 1.22 m. Boards to 1.3 m with a Z brace, iron bars above to 2.18 m, strap hinges and a latch.
    WorldLodging swings it outward when your horse comes out."""
    m = Mesh("LodgingStallGate")
    L = 1.22
    m.box("t_stallframe", (-L / 2, 0, 0.12), (L, 0.07, 0.1))
    m.box("t_stallframe", (-L / 2, 0, 1.33), (L, 0.07, 0.1))
    m.box("t_stallframe", (-L / 2, 0, 2.15), (L, 0.07, 0.08))
    for x in (-0.04, -L + 0.04):
        m.box("t_stallframe", (x, 0, 1.14), (0.08, 0.07, 2.08))
    m.box("t_stallboard", (-L / 2, 0.0, 0.72), (L - 0.12, 0.04, 1.12))                      # gray boards
    m.beam("t_stallframe", (-0.08, -0.04, 0.2), (-L + 0.08, -0.04, 1.26), 0.07, 0.03)               # the Z brace
    for k in range(10):
        m.cyl("t_iron", (-0.1 - k * (L - 0.2) / 9, 0, 1.38), 0.013, 0.74, sides=6)
    for z in (0.3, 1.8):                                                                       # strap hinges
        m.box("t_iron", (-0.2, -0.04, z), (0.42, 0.012, 0.05))
        m.cyl("t_iron", (0.02, 0, z - 0.06), 0.022, 0.12, sides=8)
    m.box("t_iron", (-L + 0.06, -0.05, 1.2), (0.16, 0.02, 0.04))                               # latch
    return m.finish()


LODGING_MODELS = [("LodgingStall", lodging_stall), ("LodgingStallGate", lodging_stall_gate)]
COUNTRY_MODELS += LODGING_MODELS             # a full or --country-only build makes them too


def water_trough():
    """A plank horse trough on legs with water in it (B520), 2.0 x 0.6 m.
    (B1984, build 3766: solid slabs with iron bars through them read as a planter box.) Three boards to a side with a
    dark seam between them, the sides leaning out a little, a cap board round the rim, iron straps wrapped round the
    outside only, corner posts standing proud, and the water a hand's width below the rim."""
    m = Mesh("WaterTrough")
    L, W, H = 2.0, 0.62, 0.62
    m.box("t_wood_old", (0, 0, 0.16), (L - 0.04, W - 0.06, 0.05))                          # the floor
    lean = math.radians(4)
    for sgn in (-1, 1):
        for k in range(3):                                                                # side boards, a seam between each
            z = 0.185 + 0.071 + k * 0.142
            m.box("t_wood_old" if k != 1 else "t_wood", (0, sgn * (W / 2 - 0.05 + (z - 0.185) * math.tan(lean)), z),
                  (L - 0.1, 0.045, 0.138), rot=(sgn * lean, 0, 0))
        for k in range(3):                                                                # end boards
            z = 0.185 + 0.071 + k * 0.142
            m.box("t_wood_old" if k != 1 else "t_wood", (sgn * (L / 2 - 0.07), 0, z), (0.045, W - 0.08, 0.138))
        m.box("t_wood", (0, sgn * (W / 2 - 0.02), H + 0.0), (L + 0.04, 0.09, 0.035))   # cap boards
        m.box("t_wood", (sgn * (L / 2 - 0.04), 0, H + 0.0), (0.09, W + 0.08, 0.035))
        for y in (-1, 1):                                                                  # corner posts down to the ground
            m.box("t_wood_old", (sgn * (L / 2 - 0.05), y * (W / 2 - 0.02), H / 2), (0.08, 0.08, H))
    for x in (-0.55, 0.55):                                                               # iron straps round the outside
        for sgn in (-1, 1):
            m.box("t_iron", (x, sgn * (W / 2 - 0.006), 0.4), (0.05, 0.008, 0.42), rot=(sgn * lean, 0, 0))
        m.box("t_iron", (x, 0, 0.131), (0.05, W - 0.02, 0.008))
    m.box("t_water", (0, 0, H - 0.1), (L - 0.16, W - 0.08, 0.02))
    for sgn in (-1, 1):                                                                   # a green line where the water sits
        m.box("t_moss", (0, sgn * (W / 2 - 0.051), H - 0.085), (L - 0.16, 0.004, 0.03))
        m.box("t_moss", (sgn * (L / 2 - 0.096), 0, H - 0.085), (0.004, W - 0.16, 0.03))
    m.cyl("t_wood", (L / 2 - 0.02, 0, 0.27), 0.025, 0.05, sides=10, rot=Matrix.Rotation(math.radians(90), 4, 'Y'))   # the drain bung in one end
    return m.finish()


def bench():
    """A park bench: rounded wood slats on curved cast iron ends with scrolled arms (B520, B2225), 1.8 m. Sitters face -y."""
    m = Mesh("Bench")

    def bend(pts, n=4):
        """The line through pts (y, z), rounded (Catmull-Rom), n steps between each two."""
        q = [Vector(p) for p in pts]; q = [q[0] * 2 - q[1]] + q + [q[-1] * 2 - q[-2]]; out = []
        for k in range(1, len(q) - 2):
            a, b, c, d = q[k - 1:k + 3]
            out += [0.5 * (2 * b + (c - a) * t + (2 * a - 5 * b + 4 * c - d) * t * t + (3 * b - a - 3 * c + d) * t ** 3) for t in (v / n for v in range(n))]
        return out + [q[-2]]

    def bar(x, line, wide, thick, taper=1.0, sec=((-1, -.45), (-.6, -1), (.6, -1), (1, -.45), (1, .45), (.6, 1), (-.6, 1), (-1, .45))):
        """Cast iron along a line (y, z) beside x: wide across the bench, thick in the line's own plane, its edges eased."""
        loops = []; last = len(line) - 1
        for k, p in enumerate(line):
            t = (line[min(k + 1, last)] - line[max(k - 1, 0)]).normalized(); n = Vector((-t.y, t.x)); f = 1 + (taper - 1) * k / last; w, h = wide * f / 2, thick * f / 2
            loops.append([m.bm.verts.new((x + sx * w, p.x + n.x * sn * h, p.y + n.y * sn * h)) for sx, sn in sec])
        faces = [m.bm.faces.new((a[q], a[(q + 1) % len(sec)], b[(q + 1) % len(sec)], b[q])) for a, b in zip(loops, loops[1:]) for q in range(len(sec))]
        for f in faces: f.smooth = len(sec) > 4
        m._tag(faces + [m.bm.faces.new(loops[0][::-1]), m.bm.faces.new(loops[-1])], "t_iron")

    def slat(y, z, deep, thick, lean):
        """A board 1.8 m long with rounded edges, leaned back by an angle."""
        c, s_ = math.cos(lean), math.sin(lean); a, b, e = deep / 2, thick / 2, thick * 0.32
        pr = [(y + u * c - v * s_, z + u * s_ + v * c) for u, v in ((-a + e, -b), (a - e, -b), (a, -b + e), (a, b - e), (a - e, b), (-a + e, b), (-a, b - e), (-a, -b + e))]
        L = [m.bm.verts.new((-0.9, *p)) for p in pr]; R = [m.bm.verts.new((0.9, *p)) for p in pr]
        m._tag([m.bm.faces.new((L[k], L[(k + 1) % 8], R[(k + 1) % 8], R[k])) for k in range(8)] + [m.bm.faces.new(L[::-1]), m.bm.faces.new(R)], "t_wood")

    flat = ((-1, -1), (1, -1), (1, 1), (-1, 1))
    for x in (-0.75, 0.75):
        bar(x, bend([(0.25, 0.006), (0.215, 0.10), (0.165, 0.27), (0.165, 0.42), (0.205, 0.60), (0.245, 0.80), (0.268, 0.865)], 2), 0.045, 0.034, 0.8)         # back leg and back
        bar(x, bend([(-0.245, 0.006), (-0.215, 0.10), (-0.185, 0.25), (-0.205, 0.42), (-0.215, 0.53), (-0.195, 0.625)], 2), 0.045, 0.034, 0.8)                 # front leg and arm post
        bar(x, bend([(-0.205, 0.437), (-0.08, 0.428), (0.06, 0.424), (0.17, 0.434)], 1), 0.045, 0.03, 1.0, flat)                                                        # under the slats
        bar(x, bend([(0.212, 0.625), (0.08, 0.648), (-0.10, 0.650), (-0.205, 0.632), (-0.233, 0.595), (-0.214, 0.568), (-0.192, 0.583)], 2), 0.05, 0.022, 0.85)     # the arm, scrolled at its front
        bar(x, bend([(-0.19, 0.25), (-0.13, 0.33), (-0.02, 0.365), (0.09, 0.335), (0.165, 0.25)], 2), 0.03, 0.018, 1.0, flat)                                                       # the brace between the legs
        bar(x, [Vector((-0.02 + 0.03 * math.cos(a), 0.3935 + 0.0285 * math.sin(a))) for a in (k * math.pi / 4 for k in range(9))], 0.022, 0.012, 1.0, flat)                 # and a ring above it
        for y in (-0.245, 0.25):
            m.box("t_iron", (x, y, 0.006), (0.07, 0.07, 0.012))
    for k, (y, z, lean) in enumerate([(-0.214, 0.4575, 0.10), (-0.143, 0.4595, 0.02), (-0.072, 0.4590, -0.01), (-0.001, 0.4580, -0.01), (0.070, 0.4585, 0.02), (0.139, 0.4620, 0.07)]):
        slat(y, z - 0.002, 0.061, 0.030, -lean if k == 0 else lean)
        for x in (-0.75, 0.75): m.cyl("t_iron", (x, y, z + 0.0115), 0.008, 0.004, sides=6)
    for y, z in ((0.172, 0.545), (0.188, 0.622), (0.204, 0.699), (0.220, 0.776), (0.236, 0.853)):
        slat(y, z, 0.066, 0.026, math.radians(90 - 11))
    return m.finish()


_garden_sheet = None


def garden_plants(name, seed, places, detail=0.5):
    """Real garden plants (Tools/blender/plant_kit.py, the ones the player grows) as one mesh: places is a list of
    (plant, (x, y, z), size). They took the place of the green cones in beds and pots (B1675)."""
    global _garden_sheet
    sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "blender"))
    import plant_kit, plant_paint
    if _garden_sheet is None:
        _garden_sheet = plant_paint.Sheet(os.environ.get("GARDEN_SHEET"))
    p = plant_kit.Plants(_garden_sheet, seed, detail)
    for pid, at, size in places:
        p.M = Matrix.Translation(Vector(at)) @ Matrix.Rotation(p.u(0, 6.28), 4, 'Z') @ Matrix.Scale(size * p.u(0.92, 1.08), 4)
        plant_kit.PLANTS[pid][2](p)
    print("garden plants", name, p.tris(), "tris")
    return p.finish(name + "_Plants", joined=True)


def planter(seed, w=1.4):
    """A painted wooden planter box spilling with flowers (B520; real flowers since B1675): boards between corner posts under a
    mitered cap, on short feet (B1984: one plain white block)."""
    m = Mesh("Planter")
    d, h = 0.55, 0.5
    m.box("g_soil", (0, 0, h / 2 + 0.02), (w - 0.10, d - 0.10, h - 0.06))
    for sx in (-1, 1):
        for sy in (-1, 1):
            m.box("t_trim", (sx * (w / 2 - 0.02), sy * (d / 2 - 0.02), h / 2), (0.075, 0.075, h))           # posts, their ends the feet
    for k in range(4):
        z, t = 0.055 + 0.112 * (k + 0.5), 0.106
        for sg in (-1, 1):
            m.box("t_trim", (0, sg * (d / 2 - 0.03 + 0.002 * (k % 2)), z), (w - 0.10, 0.025, t))
            m.box("t_trim", (sg * (w / 2 - 0.03 + 0.002 * (k % 2)), 0, z), (0.025, d - 0.10, t))
    for sgn in (-1, 1):
        m.box("t_wood", (0, sgn * (d / 2), h + 0.012), (w + 0.07, 0.085, 0.028))
        m.box("t_wood", (sgn * (w / 2), 0, h + 0.012), (0.085, d - 0.085, 0.028))
    kinds = ["petunia", "marigold", "zinnia", "petunia", "daisy", "marigold"]
    places = [(kinds[(k + r * 2) % 6], (-w / 2 + 0.18 + k * (w - 0.36) / 3 + 0.1 * r, -0.11 + r * 0.22, h + 0.0), 0.85) for r in (0, 1) for k in range(4)]
    return [m.finish()] + garden_plants("Planter", seed, places)


def flower_pot(seed):
    """A clay pot of flowers for a porch step (B520; real flowers since B1675; round, with a thrown rim and lime bloom, B1984)."""
    m = Mesh("FlowerPot")
    _round(m, "g_clay", (0, 0, 0), [(0.150, 0.0), (0.158, 0.012), (0.176, 0.13), (0.196, 0.265), (0.199, 0.283), (0.222, 0.287), (0.228, 0.300), (0.229, 0.332),
                                    (0.222, 0.344), (0.208, 0.344), (0.203, 0.336), (0.200, 0.318)], 28, base="g_clay", turns=2)
    _heap(m, "g_soil", (0, 0, 0.318), 0.198, 0.198, 0.025, seed, rings=4, seg=18, ragged=0.0)
    places = [("zinnia", (0.09 * math.cos(a), 0.09 * math.sin(a), 0.34), 0.8) for a in (0.4, 2.5, 4.6)]
    return [m.finish()] + garden_plants("FlowerPot", seed, places)


def mailbox():
    """A rural mailbox on a post (B520): a round-topped box with its red flag up."""
    m = Mesh("Mailbox")
    m.box("t_wood", (0, 0, 0.55), (0.1, 0.1, 1.1))
    m.box("t_wood", (0, -0.1, 1.08), (0.14, 0.45, 0.05))
    m.box("t_iron", (0, -0.1, 1.2), (0.2, 0.46, 0.18))
    m.cyl("t_iron", (0, 0.13, 1.29), 0.1, 0.46, sides=12, rot=Matrix.Rotation(math.radians(90), 4, 'X'))
    m.box("t_red", (0.11, -0.05, 1.36), (0.012, 0.05, 0.22))
    m.box("t_red", (0.11, -0.1, 1.45), (0.012, 0.14, 0.06))
    return m.finish()


def street_blade(name="StreetBlade", z=2.62, post=False):
    """A green street name blade (B521), 0.95 x 0.24 m, lettered on both faces from its atlas cell; with post=True
    it stands on a galvanized post. The text runs along x (Unity -x), so turn the blade parallel to its street."""
    m = Mesh(name)
    if post:
        m.cyl("t_galv", (0, 0, 0), 0.035, 2.95, sides=16, smooth=True)
        m.cyl("t_galv", (0, 0, 2.93), 0.041, 0.05, sides=16, r1=0.036, smooth=True)          # the cap that holds the blade
    t = 0.02
    m.box("t_galv", (0, 0, z), (0.97, t, 0.26))
    for y in (-t / 2 - 0.003, t / 2 + 0.003):
        q = [(0.465, y, z - 0.115), (-0.465, y, z - 0.115), (-0.465, y, z + 0.115), (0.465, y, z + 0.115)]
        m.poly("t_sign", q if y > 0 else q[::-1])
    ob = m.finish()
    set_uv_rect(ob, "t_sign", 0, 0, 1, 1, 0, 2)
    return ob


def fire_hydrant():
    """A red fire hydrant at the curb (B521), 0.8 m: barrel, bonnet, cap and two side nozzles."""
    m = Mesh("FireHydrant")
    m.cyl("t_iron", (0, 0, 0), 0.17, 0.06, sides=14)
    m.cyl("t_red", (0, 0, 0.06), 0.13, 0.5, sides=14, r1=0.12)
    m.cyl("t_red", (0, 0, 0.56), 0.16, 0.05, sides=14)
    m.cyl("t_red", (0, 0, 0.61), 0.12, 0.12, sides=14, r1=0.06)
    m.cyl("t_red", (0, 0, 0.73), 0.035, 0.05, sides=6)
    for sgn in (-1, 1):
        m.cyl("t_red", (sgn * 0.12, 0, 0.42), 0.05, 0.1, sides=10, rot=Matrix.Rotation(math.radians(90 * sgn), 4, 'Y'))
        m.cyl("t_red", (sgn * 0.22, 0, 0.42), 0.04, 0.02, sides=6, rot=Matrix.Rotation(math.radians(90 * sgn), 4, 'Y'))
    m.cyl("t_red", (0, -0.12, 0.38), 0.065, 0.1, sides=10, rot=Matrix.Rotation(math.radians(90), 4, 'X'))
    return m.finish()


def trash_can():
    """A dark green slatted trash can (B521), 0.95 m: rounded slats on two steel hoops, a liner inside, a spun lid on
    three stays with the opening under it (B1984)."""
    m = Mesh("TrashCan")
    _round(m, "t_iron", (0, 0, 0), [(0.255, 0.0), (0.29, 0.015), (0.29, 0.05), (0.25, 0.06)], 28, lid="t_iron", base="t_iron")
    _round(m, "t_iron", (0, 0, 0.05), [(0.235, 0.0), (0.245, 0.74), (0.262, 0.76), (0.262, 0.77), (0.225, 0.77), (0.215, 0.06)], 24, lid="g_black")
    for k in range(20):
        a = math.tau * k / 20
        for z0, z1, q0, q1 in ((0.045, 0.30, 0.262, 0.278), (0.30, 0.845, 0.278, 0.287)):                     # a slat, bowed out a little below the middle
            q, t = (q0 + q1) / 2, math.atan2(q1 - q0, z1 - z0)
            m.box("t_green", (q * math.cos(a), q * math.sin(a), (z0 + z1) / 2), (0.016, 0.062, z1 - z0 + 0.002), rot=(0, t, a))
    for zz, q in ((0.16, 0.285), (0.74, 0.299)):
        _round(m, "t_iron", (0, 0, zz), [(q - 0.012, 0.0), (q + 0.004, 0.003), (q + 0.004, 0.037), (q - 0.012, 0.04)], 28)
    for k in range(3):
        a = math.tau * k / 3 + 0.5
        m.box("t_iron", (0.262 * math.cos(a), 0.262 * math.sin(a), 0.89), (0.02, 0.03, 0.13), rot=(0, 0, a))
    _round(m, "t_green", (0, 0, 0.93), [(0.30, 0.0), (0.312, 0.008), (0.305, 0.022), (0.24, 0.058), (0.13, 0.088), (0.03, 0.098)], 28, lid="t_green", base="t_iron")
    _round(m, "t_iron", (0, 0, 1.026), [(0.02, 0.0), (0.03, 0.012), (0.02, 0.026)], 10, lid="t_iron")
    return m.finish()


def utility_pole():
    """A creosoted wooden utility pole (B521), 9 m, with a crossarm, braces and glass insulators for three wires
    at 8.6 m; the wires run along x."""
    m = Mesh("UtilityPole")
    m.cyl("t_wood_old", (0, 0, -0.5), 0.15, 9.6, sides=10, r1=0.11)
    m.box("t_wood_old", (0, 0, 8.45), (0.11, 1.9, 0.1))
    for sgn in (-1, 1):
        m.box("t_iron", (0, sgn * 0.33, 8.18), (0.03, 0.03, 0.75), rot=(sgn * math.radians(-50), 0, 0))
    for y in (-0.85, 0.0, 0.85):
        yy = y if y else 0.42
        m.cyl("t_glass", (0, yy, 8.5), 0.045, 0.12, sides=8, r1=0.03)
    m.cyl("t_iron", (0, -0.25, 6.9), 0.16, 0.55, sides=10)            # a transformer can
    m.box("t_iron", (0, -0.12, 7.15), (0.06, 0.12, 0.3))
    return m.finish()


def power_line(span=30.0):
    """Three sagging wires between two utility poles (B521), one span along x from 0 to `span` at the
    insulators (8.62 m), sagging 0.5 m mid-span. Scale x to fit a shorter span."""
    m = Mesh("PowerLine")
    n = 12
    for y in (-0.85, 0.42, 0.85):
        for k in range(n):
            x0, x1 = span * k / n, span * (k + 1) / n
            def hgt(x):
                u = x / span
                return 8.62 - 0.5 * 4 * u * (1 - u)
            z0, z1 = hgt(x0), hgt(x1)
            L = math.hypot(x1 - x0, z1 - z0)
            m.box("g_black", ((x0 + x1) / 2, y, (z0 + z1) / 2), (L + 0.02, 0.018, 0.018), rot=(0, -math.atan2(z1 - z0, x1 - x0), 0))
    return m.finish()


def traffic_light():
    """A city traffic signal (B521): a steel pole with a mast arm reaching 4.5 m over the road (along -y, the
    model's front) and a three-lens head facing the oncoming lane, plus a pedestrian head on the pole."""
    m = Mesh("TrafficLight")
    m.cyl("t_iron", (0, 0, 0), 0.22, 0.25, sides=12)
    m.cyl("t_iron", (0, 0, 0.25), 0.12, 6.2, sides=12, r1=0.09)
    m.box("t_iron", (0, -2.3, 5.9), (0.1, 4.6, 0.12))
    m.box("t_iron", (0, -0.6, 5.55), (0.06, 1.2, 0.06), rot=(math.radians(-28), 0, 0))
    for yy in (-2.6, -4.4):
        m.box("g_black", (0, yy, 5.35), (0.34, 0.26, 0.95))
        for k, mat in enumerate(("t_red", "g_gold", "t_green")):
            zc = 5.65 - k * 0.3
            m.cyl(mat, (0, yy - 0.13, zc), 0.1, 0.02, sides=12, rot=Matrix.Rotation(math.radians(90), 4, 'X'))
            m.box("g_black", (0, yy - 0.18, zc + 0.08), (0.24, 0.1, 0.02))
    m.box("g_black", (0.18, 0, 2.7), (0.3, 0.3, 0.32))
    m.box("g_gold", (0.18, -0.152, 2.7), (0.22, 0.01, 0.22))
    return m.finish()


def manhole_cover():
    """A cast iron manhole cover set in the road (B521), 0.7 m across, 1 cm proud."""
    m = Mesh("ManholeCover")
    m.cyl("t_iron", (0, 0, -0.02), 0.36, 0.03, sides=20)
    for k in range(-2, 3):
        m.box("g_black", (k * 0.12, 0, 0.012), (0.03, 0.56 - abs(k) * 0.1, 0.004))
    return m.finish()


def storm_drain():
    """A curbside storm drain grate (B521), 0.9 x 0.45 m."""
    m = Mesh("StormDrain")
    m.box("c_concrete", (0, 0, -0.01), (1.05, 0.6, 0.03))
    m.box("g_black", (0, 0, 0.002), (0.9, 0.45, 0.02))
    for k in range(-4, 5):
        m.box("t_iron", (k * 0.1, 0, 0.012), (0.03, 0.45, 0.012))
    return m.finish()


def asphalt_patch(seed):
    """Darker patched asphalt where the road was dug up and filled (B521): an irregular slab 2 mm proud."""
    import random as _r
    rnd = _r.Random(seed)
    m = Mesh("AsphaltPatch")
    for k in range(3):
        w, d = rnd.uniform(1.2, 2.6), rnd.uniform(0.8, 1.6)
        m.box("c_patch", (rnd.uniform(-0.8, 0.8), rnd.uniform(-0.5, 0.5), 0.0), (w, d, 0.004), rot=(0, 0, rnd.uniform(-0.3, 0.3)))
    return m.finish()


def tree_grate():
    """A square iron grate round a street tree's trunk in the sidewalk (B520), 1.4 m."""
    m = Mesh("TreeGrate")
    m.box("g_soil", (0, 0, 0.0), (1.3, 1.3, 0.04))
    for k in range(-3, 4):
        m.box("t_iron", (k * 0.19, 0, 0.03), (0.03, 1.4, 0.02))
    for sgn in (-1, 1):
        m.box("t_iron", (0, sgn * 0.69, 0.03), (1.4, 0.04, 0.03))
        m.box("t_iron", (sgn * 0.69, 0, 0.03), (0.04, 1.4, 0.03))
    return m.finish()


def crosswalk():
    """Zebra stripes across a 14 m city street (B520): ten 0.6 m bars, 3 m long, along local x."""
    m = Mesh("Crosswalk")
    for k in range(10):
        m.box("t_white", (-6.3 + k * 1.4, 0, 0.0), (0.6, 3.0, 0.012))
    return m.finish()


def picket_fence():
    """2.4 m of white picket fence for town yards (B520): two posts, two rails, 14 pickets with cut points."""
    m = Mesh("PicketFence")
    L, H = 2.4, 0.95
    for x in (-L / 2 + 0.05, L / 2 - 0.05):
        m.box("t_trim", (x, 0, H / 2 + 0.03), (0.09, 0.09, H + 0.06))
    for z in (0.25, 0.72):
        m.box("t_trim", (0, 0.06, z), (L, 0.035, 0.07))
    n = 14
    for k in range(n):
        x = -L / 2 + 0.17 + k * (L - 0.34) / (n - 1)
        m.box("t_trim", (x, 0.1, H / 2 - 0.04), (0.075, 0.02, H - 0.08))
        m.box("t_trim", (x, 0.1, H - 0.05), (0.053, 0.02, 0.053), rot=(0, math.radians(45), 0))
    return m.finish()


def garden_bed(name="GardenBed", seed=6, rows=(("tomato", 3), ("pepper", 4), ("lettuce", 5))):
    """A raised vegetable bed (B520), 2.6 x 1.3 m: a plank frame on corner posts, dark soil and rows of real vegetables
    (B1675, user: "weirdly random garden boxes?"; the plants were green cones). rows = (plant, how many), back to front."""
    m = Mesh(name)
    Lx, Ly = 2.6, 1.3
    m.box("g_soil", (0, 0, 0.13), (Lx - 0.08, Ly - 0.08, 0.26))
    for z in (0.075, 0.225):                                                     # two boards high
        for sgn in (-1, 1):
            m.box("t_wood", (0, sgn * (Ly / 2 - 0.02), z), (Lx, 0.04, 0.143))
            m.box("t_wood", (sgn * (Lx / 2 - 0.02), 0, z), (0.04, Ly - 0.08, 0.143))
    for sx in (-1, 1):
        for sy in (-1, 1):
            m.box("t_timber", (sx * (Lx / 2 - 0.075), sy * (Ly / 2 - 0.075), 0.165), (0.07, 0.07, 0.33))
    places = []
    for r, (pid, n) in enumerate(rows):
        y = 0.4 - r * 0.8 / max(1, len(rows) - 1)
        for k in range(n):
            places.append((pid, (-Lx / 2 + 0.28 + k * (Lx - 0.56) / (n - 1), y, 0.26), 1.0))
    return [m.finish()] + garden_plants(name, seed, places)


def berry_row(seed=33):
    """3 m of blackberries on a trellis (B1675): two posts with a cross arm, wires at three heights, canes trained along
    them and a mulched strip underneath. Runs along x."""
    m = Mesh("BerryRow")
    L = 3.0
    m.box("g_soil", (0, 0, 0.02), (L, 0.62, 0.08))
    for x in (-L / 2 + 0.06, L / 2 - 0.06):
        m.box("t_timber", (x, 0, 0.65), (0.09, 0.09, 1.9))
        m.box("t_timber", (x, 0, 1.42), (0.06, 0.5, 0.06))
    for z, ys in ((0.55, (0.0,)), (1.0, (0.0,)), (1.45, (-0.21, 0.21))):
        for y in ys:
            m.beam("t_iron", (-L / 2 + 0.06, y, z), (L / 2 - 0.06, y, z), 0.012)
    places = []
    for k in range(7):
        x = -L / 2 + 0.3 + k * (L - 0.6) / 6
        places.append(("blackberry", (x, 0.07 if k % 2 else -0.07, 0.05), 1.95))
        if k % 2 == 0 and k < 6:
            places.append(("blackberry", (x + 0.2, -0.1 if k % 2 else 0.1, 0.05), 1.35))
    return [m.finish()] + garden_plants("BerryRow", seed, places)


def picket_gate():
    """A 1.3 m garden gate in the picket fence's own style, standing open on its hinges between two posts (B1675)."""
    m = Mesh("PicketGate")
    W, H = 1.3, 0.95
    for x in (-W / 2, W / 2):
        m.box("t_trim", (x, 0, 0.58), (0.12, 0.12, 1.16))
        m.box("t_trim", (x, 0, 1.18), (0.16, 0.16, 0.04))
    a = math.radians(68)                                                         # swung open into the garden
    ux, uy = math.cos(a), math.sin(a)
    def at(t, off=0.0):
        return -W / 2 + 0.08 + ux * t - uy * off, uy * t + ux * off
    w = W - 0.2
    for z in (0.27, 0.74):
        m.box("t_trim", (*at(w / 2), z), (w, 0.035, 0.07), rot=(0, 0, a))
        m.box("t_iron", (-W / 2 + 0.09, 0.03, z), (0.1, 0.05, 0.05))             # hinges
    m.beam("t_trim", (*at(0.05, 0.028), 0.3), (*at(w - 0.05, 0.028), 0.71), 0.05, 0.02)
    for k in range(7):
        m.box("t_trim", (*at(0.06 + k * (w - 0.12) / 6, -0.03), H / 2), (0.075, 0.02, H - 0.1), rot=(0, 0, a))
    return m.finish()


def camp_tent():
    """A small A-frame canvas tent (B514): two sloped sheets on a ridge pole, closed ends with a door flap,
    guy ropes to stakes. Door end faces -y (the model is built along x and turned at the end). The canvas sags between its pegs and is weathered in bands, the hem is
    pegged down along both sides with side guys, the door flaps are tied back, and a bedroll, a lantern and a pair
    of boots show a camper lives here (B1984: it read as a plain gray wedge)."""
    m = Mesh("CampTent")
    L, W, H = 2.2, 1.8, 1.3
    n = 5
    for s_ in (-1, 1):                                                            # each side in five panels that sag between the ridge and the hem
        for k in range(n):
            x0 = -L / 2 + L * k / n
            sag = 0.035 + 0.02 * ((k * 7 + (3 if s_ > 0 else 0)) % 3)
            pts = ((0.0, H), (s_ * W * 0.27, H * 0.5 - sag), (s_ * W / 2, 0.0))
            mat = "t_canvas" if (k + (s_ > 0)) % 3 else "t_canvas_old"
            for (y0, z0), (y1, z1) in zip(pts, pts[1:]):
                mid = ((x0 + L / n / 2), (y0 + y1) / 2, (z0 + z1) / 2)
                m.box(mat, mid, (L / n - 0.004, 0.025, math.hypot(y1 - y0, z1 - z0) + 0.02), rot=(-math.atan2(y1 - y0, z1 - z0), 0, 0))
        for k in range(n + 1):                                                    # seams, hem pegs and short side guys
            x = -L / 2 + L * k / n
            m.beam("t_canvas_old", (x, 0, H + 0.005), (x, s_ * W / 2, 0.01), 0.03, 0.035)
            m.beam("t_rope", (x, s_ * W * 0.27, H * 0.5), (x, s_ * (W / 2 + 0.55), 0.03), 0.01)
            m.beam("t_wood", (x, s_ * (W / 2 + 0.6), -0.04), (x, s_ * (W / 2 + 0.5), 0.14), 0.028)
        m.box("t_canvas_old", (0, s_ * (W / 2 + 0.05), 0.02), (L, 0.16, 0.03))    # the sod cloth turned out along the hem
    m.prism("t_canvas", [(-W / 2 + 0.02, 0.0), (W / 2 - 0.02, 0.0), (0.0, H - 0.02)], 'x', L / 2 - 0.015, L / 2 + 0.015)
    m.prism("c_dark", [(-0.5, 0.0), (0.5, 0.0), (0.0, 1.05)], 'x', -L / 2 + 0.1, -L / 2 + 0.115)       # the dark inside, set back
    for s_ in (-1, 1):                                                            # the door end: a panel each side and a flap tied back
        m.prism("t_canvas", [(s_ * (W / 2 - 0.02), 0.0), (s_ * 0.5, 0.0), (s_ * 0.24, 0.62), (0.0, H - 0.02)], 'x', -L / 2 - 0.015, -L / 2 + 0.015)
        m.beam("t_canvas_old", (-L / 2 - 0.03, s_ * 0.5, 0.02), (-L / 2 - 0.05, s_ * 0.26, 0.66), 0.16, 0.05)
        m.beam("t_rope", (-L / 2 - 0.05, s_ * 0.4, 0.4), (-L / 2 - 0.03, s_ * 0.62, 0.45), 0.012)
    m.beam("t_wood", (-L / 2 - 0.15, 0, H + 0.02), (L / 2 + 0.15, 0, H + 0.02), 0.04)
    for x_ in (-L / 2 - 0.12, L / 2 + 0.12):
        m.beam("t_wood", (x_, 0, 0), (x_, 0, H + 0.08), 0.035)
        m.beam("t_rope", (x_, 0, H + 0.04), (x_ + math.copysign(0.9, x_), 0, 0.02), 0.012)
        m.beam("t_wood", (x_ + math.copysign(0.9, x_), 0, -0.05), (x_ + math.copysign(0.9, x_), 0, 0.12), 0.03)
    m.box("t_wood_old", (0.2, -0.0, 0.03), (1.6, 0.7, 0.06))                    # bedroll inside
    m.box("t_red", (-0.55, 0.0, 0.085), (0.9, 0.62, 0.05))                        # its blanket, showing at the door
    _lantern(m, (-L / 2 - 0.3, 0.55, 0.0))                                        # a lantern by the door
    for k in (0, 1):                                                              # a pair of boots
        m.box("t_leather", (-L / 2 - 0.25, -0.5 - 0.14 * k, 0.13), (0.11, 0.1, 0.26), rot=(0, 0.1 * k, 0))
        m.box("t_leather", (-L / 2 - 0.33, -0.5 - 0.14 * k, 0.045), (0.26, 0.1, 0.09))
    # second pass (build 3738: "flat gray sheets"): the camper's gear in front of the door, so each tent is lived in
    rz_ = Matrix.Rotation(math.radians(90), 4, 'Y')
    m.cyl("t_wood_old", (-L / 2 - 1.55, -0.95, 0.17), 0.17, 0.95, sides=10, rot=Matrix.Rotation(0.5, 4, 'Z') @ rz_)       # a log to sit on
    m.box("t_red", (-L / 2 - 1.1, -0.72, 0.35), (0.5, 0.42, 0.03), rot=(0, 0, 0.5))                                       # a saddle blanket folded on it
    m.box("t_wood", (-L / 2 - 0.95, 0.95, 0.16), (0.5, 0.38, 0.32), rot=(0, 0, -0.3))                                     # a grub box
    for k in range(3):
        m.box("t_wood_old", (-L / 2 - 0.95, 0.95, 0.06 + 0.11 * k), (0.52, 0.4, 0.015), rot=(0, 0, -0.3))
    m.cyl("t_iron", (-L / 2 - 0.9, 0.9, 0.32), 0.1, 0.13, sides=10)                                                       # a coffee pot on the box
    m.beam("t_iron", (-L / 2 - 0.8, 0.9, 0.42), (-L / 2 - 0.7, 0.9, 0.36), 0.02)
    m.cyl("t_galv", (-L / 2 - 1.12, 1.02, 0.32), 0.04, 0.07, sides=8)                                                     # a tin cup
    for k in range(5):                                                                                                    # a coiled rope on the ground
        m.cyl("t_rope", (-L / 2 - 1.75, 0.35, 0.0 + 0.025 * k), 0.2 - 0.008 * k, 0.025, sides=12)
    m.beam("t_leather", (-L / 2 - 0.12, 0.0, H - 0.1), (-L / 2 - 0.16, 0.12, H - 0.42), 0.02)                             # a canteen hung on the door pole
    m.cyl("t_canvas_old", (-L / 2 - 0.17, 0.13, H - 0.55), 0.1, 0.05, sides=10, rot=rz_)
    ob = m.finish()
    ob.data.transform(Matrix.Rotation(math.radians(90), 4, 'Z'))                  # the door to -y, as every placement expects: side-on, the tents read as flat sheets (build 3738)
    return ob


def _fire_stone(m, mat, c, s, rnd, sub=2):
    """One fieldstone of a fire ring: a squashed, lumpy round rock, flatter on the bottom, never a cube."""
    from mathutils import noise
    r = bmesh.ops.create_icosphere(m.bm, subdivisions=sub, radius=1.0)
    vs = r["verts"]
    off = Vector((rnd.uniform(0, 50), rnd.uniform(0, 50), rnd.uniform(0, 50)))
    for v in vs:
        d = v.co.normalized()
        k = 1.0 + 0.22 * noise.noise(d * 1.6 + off) + 0.08 * noise.noise(d * 4.0 + off)
        z = d.z * s[2] * k
        if z < 0:
            z *= 0.35                                                             # sits on the ground
        v.co = Vector((c[0] + d.x * s[0] * k, c[1] + d.y * s[1] * k, c[2] + z))
    m._tag({f for v in vs for f in v.link_faces}, mat)


def campfire():
    """A ring of rounded fieldstones round crossed, charred logs, a bed of glowing embers and low flames (B514;
    travelers thread, Dec 24: the stones read as cubes and there was no flame)."""
    import random as _r
    rnd = _r.Random(5)
    m = Mesh("Campfire")
    n = 11
    for k in range(n):
        a = 2 * math.pi * k / n + rnd.uniform(-0.1, 0.1)
        rr = 0.56 + rnd.uniform(-0.04, 0.05)
        sz = rnd.uniform(0.85, 1.2)
        _fire_stone(m, "t_beachrock", (math.cos(a) * rr, math.sin(a) * rr, 0.03),
                    (0.13 * sz, 0.10 * sz, 0.09 * sz), rnd, sub=3)                # finer, so the outline is round
    for k in range(4):                         # the burnt log ends in the fire glow like charcoal, not flat black
        a = math.pi * k / 4 + rnd.uniform(-0.15, 0.15)
        m.cyl("t_driftwood", (0, 0, 0.1), 0.05, 0.75, sides=8, rot=Matrix.Rotation(a, 4, 'Z') @ Matrix.Rotation(math.radians(80), 4, 'Y') @ Matrix.Translation((0, 0, -0.37)))
        for sx in (-1, 1):                                                         # the burnt ends in the middle
            m.cyl("g_embers", (sx * 0.12 * math.cos(a), sx * 0.12 * math.sin(a), 0.13), 0.053, 0.14, sides=8,
                  rot=Matrix.Rotation(a, 4, 'Z') @ Matrix.Rotation(math.radians(80), 4, 'Y') @ Matrix.Translation((0, 0, -0.07)))
    m.cyl("c_dark", (0, 0, 0.005), 0.36, 0.03, sides=12, r1=0.32)                  # ash under the fire
    m.cyl("g_embers", (0, 0, 0.02), 0.28, 0.07, sides=12, r1=0.2)                  # the bed of coals, glowing in its cracks
    for k in range(7):                                                            # glowing coals
        a = rnd.uniform(0, 2 * math.pi)
        rr = rnd.uniform(0.05, 0.24)
        _fire_stone(m, "g_embers", (math.cos(a) * rr, math.sin(a) * rr, 0.08), (0.04, 0.035, 0.03), rnd)
    # the flames: five small see-through tongues (WorldTown makes g_flame / g_flamecore glowing and see-through),
    # each its own object with its pivot at its root, so World.CampfireFlames can make each one waver on its own.
    # A tongue is three teardrop sheets crossed at 60 degrees, faced both ways, with a smooth 16-step outline:
    # an orange outer tongue round a smaller yellow core.
    def tongue(fm, mat, h, w, yaw):
        # three crossed soft cards (60 degrees apart, both faces) that carry the painted flame (flame_card_diff.png),
        # so the tongue has a soft, ragged glowing edge from every side instead of a hard cone
        cw = w * 1.4
        for k in range(3):
            ang = yaw + k * math.pi / 3
            ca, sa = math.cos(ang), math.sin(ang)
            pts = [(-cw / 2 * ca, -cw / 2 * sa, 0), (cw / 2 * ca, cw / 2 * sa, 0),
                   (cw / 2 * ca, cw / 2 * sa, h), (-cw / 2 * ca, -cw / 2 * sa, h)]
            fm.poly(mat, pts)
            fm.poly(mat, pts[::-1])

    def card_uvs(ob):
        # each card face gets the whole picture: u across the card (0..1), v from the root (0) to the tip (1)
        me = ob.data
        uvl = me.uv_layers[0].data
        for poly in me.polygons:
            nx, ny = poly.normal.x, poly.normal.y
            ln = math.hypot(nx, ny) or 1.0
            hx, hy = -ny / ln, nx / ln
            cos_ = [me.vertices[me.loops[li].vertex_index].co for li in poly.loop_indices]
            ds = [c.x * hx + c.y * hy for c in cos_]
            zs = [c.z for c in cos_]
            d0, d1, z0, z1 = min(ds), max(ds), min(zs), max(zs)
            for li, c, d in zip(poly.loop_indices, cos_, ds):
                uvl[li].uv = ((d - d0) / max(d1 - d0, 1e-6), (c.z - z0) / max(z1 - z0, 1e-6))

    flames = []
    for k in range(5):
        a = 2 * math.pi * k / 5 + rnd.uniform(-0.3, 0.3)
        rr = 0.0 if k == 0 else rnd.uniform(0.04, 0.1)
        h = 0.46 if k == 0 else rnd.uniform(0.27, 0.38)                         # big enough for the logs
        yaw = rnd.uniform(0, math.pi / 3)
        fm = Mesh("Flame%d" % k)
        tongue(fm, "g_flame", h, h * 0.55, yaw)
        tongue(fm, "g_flamecore", h * 0.55, h * 0.3, yaw + 0.5)
        tongue(fm, "g_flamehot", h * 0.3, h * 0.2, yaw + 1.0)                   # the white-hot heart at the root
        ob = fm.finish_raw()
        card_uvs(ob)
        ob.location = (math.cos(a) * rr, math.sin(a) * rr, 0.08)
        flames.append(ob)
    # a wisp of smoke: six flat 1 m cards with a soft, fuzzy puff texture (t_smokepuff, faded to nothing at the edge)
    # that World.CampfireFlames turns to face the camera, lifts, swells and lets go in turn, so a soft trail rises.
    # The puff is painted around the texture's corner: the planar UVs of a card centered on its origin run -0.5..0.5.
    smoke = []
    for k in range(6):
        sm = Mesh("Smoke%d" % k)
        sm.poly("t_smokepuff", [(-0.5, 0, -0.5), (0.5, 0, -0.5), (0.5, 0, 0.5), (-0.5, 0, 0.5)])   # the card that faces you
        sm.poly("t_smokepuff", [(0, -0.5, -0.5), (0, 0.5, -0.5), (0, 0.5, 0.5), (0, -0.5, 0.5)])   # a crossed one, so a still
        ob = sm.finish_raw()
        ob.location = (0.015 * k, -0.012 * k, 0.45 + 0.17 * k)                  # a still shows a rising trail
        ob.scale = (0.45 * (1 + 0.3 * k),) * 3
        smoke.append(ob)
    # sparks: tiny glowing specks that CampfireFlames flings up out of the fire and lets fade at the top
    sparks = []
    for k in range(8):
        sp = Mesh("Spark%d" % k)
        g = bmesh.ops.create_icosphere(sp.bm, subdivisions=1, radius=0.016)
        sp._tag({f for v in g["verts"] for f in v.link_faces}, "g_spark")
        ob = sp.finish()
        ob.location = (rnd.uniform(-0.08, 0.08), rnd.uniform(-0.08, 0.08), 0.3 + 0.12 * k)
        sparks.append(ob)
    base = m.finish()
    # round stones and round logs: shade the stones and the logs' sides smooth, so they read as rounded rock and
    # wood instead of flat facets (the log ends and the ash stay flat)
    names = [ms.name for ms in base.data.materials]
    for poly in base.data.polygons:
        mat = names[poly.material_index] if poly.material_index < len(names) else ""
        if mat in ("t_beachrock", "g_embers") or (mat in ("t_driftwood", "c_dark") and abs(poly.normal.z) < 0.6):
            poly.use_smooth = True
    # the stones take one continuous slanted projection instead of a plane per face, so the rock grain runs
    # unbroken over each stone and no face shows as a flat facet of its own; 0.45 m of rock per tile, so the
    # grain is seen at this small size
    uvl = base.data.uv_layers[0].data
    for poly in base.data.polygons:
        if (names[poly.material_index] if poly.material_index < len(names) else "") != "t_beachrock":
            continue
        for li in poly.loop_indices:
            co = base.data.vertices[base.data.loops[li].vertex_index].co
            uvl[li].uv = ((co.x + 0.6 * co.z) / 0.45, (co.y - 0.6 * co.z) / 0.45)
    return [base] + flames + smoke + sparks


def desert_street_end():
    """Where the village's packed earth street gives out (B1984: it was cut off square, like a mat): a tongue 8 m long that narrows,
    wanders and goes under the sand. Starts at x = 0 with the street's own edge and runs toward +x."""
    from mathutils import noise
    m = Mesh("DesertStreetEnd")
    L, n, q = 8.0, 34, 2 * math.pi / 10.0
    wide = lambda s_: 3.6 + 0.16 * math.sin(q * 10 + s_) + 0.11 * math.sin(q * 25 + 2.1 * s_)
    rows = []
    for a in range(n + 1):
        x, f = L * a / n, a / n
        row = []
        for b in range(25):
            v = -1 + b / 12.0
            w = wide(-1 if v < 0 else 1) * (1 - 0.55 * f ** 1.6) + 0.5 * f * noise.noise(Vector((x * 0.5, 3.0 if v < 0 else 9.0, 0)))
            y = v * (w + 0.5)
            rim = max(0.0, abs(y) - (w - 0.6)) / 1.1
            z = 0.031 - 0.115 * rim ** 1.4 - 0.11 * max(0.0, math.hypot(f, 0.55 * y / w) - 0.35) ** 1.5 - 0.10 * max(0.0, f - 0.8) + 0.05 * f * noise.noise(Vector((x * 0.9, y * 0.9, 5.0))) + 0.016 * f * noise.noise(Vector((x * 2.6, y * 2.6, 1.0)))
            row.append(m.bm.verts.new((x, y, z)))
        rows.append(row)
    def uv(v):
        x, y = v.co.x + 5.0, v.co.y
        return ((x + 0.35 * math.sin(q * x + 1.3 * y) + 0.16 * math.sin(q * 3 * x - 2.1 * y)) / 2.5, (y + 0.30 * math.sin(q * 2 * x + 0.9 * y)) / 2.5)
    fs = []
    for a, b in zip(rows, rows[1:]):
        for k in range(24):
            f = m.bm.faces.new((a[k], b[k], b[k + 1], a[k + 1]))
            f.smooth = True
            m.own_uv[f] = {v: uv(v) for v in f.verts}
            fs.append(f)
    m._tag(fs, "t_street_dirt")
    return m.finish(recalc=False)


def desert_street(name, edged=True):
    """A 10 m piece of the desert village's packed earth street (B1479): about 7 m of earth a shade darker than the sand with
    edges that thin out over the sand, and a broken row of field stones each side (left off on the crossing piece). Runs along x; the top
    is 3 cm above the origin, laid on the flat village ground. Wheel tracks and hoof prints lie over it (street_wear.py)."""
    import random as _r
    rng = _r.Random(1479 + (0 if edged else 7))
    m = Mesh(name)
    L, half, n = 10.0, 3.6, 50
    q = 2 * math.pi / L                                                # everything along x repeats every piece, so one runs on into the next
    def edge(x, sgn):                                                  # the earth wanders out over the sand and back
        mouth = 0.0 if edged else 0.75 * max(0.0, min(1.0, (4.6 - abs(x)) / 1.1))      # the crossing runs on under the side streets' ends
        return half + mouth + 0.16 * math.sin(q * 2 * x + sgn) + 0.11 * math.sin(q * 5 * x + 2.1 * sgn) + 0.06 * math.sin(q * 11 * x + 0.7 * sgn) + 0.035 * math.sin(q * 23 * x + sgn)
    def lift(x, sgn, k):                                               # crumbs of it lie higher and lower where it thins out
        return 0.007 * math.sin(q * 17 * x + 1.9 * k + sgn) + 0.006 * math.sin(q * 9 * x + 3.1 * k - sgn)
    # It goes under the sand along one smooth wandering line: with crumbs of its own height at every corner there, the sand
    # cut it into loose square plates (build 3766).
    across = [(-1, 0.50, -0.085, 0), (-1, 0.20, -0.020, 0), (-1, -0.10, 0.016, 3), (-1, -0.60, 0.030, 0)]
    rows = []
    for a in range(n + 1):
        x = -L / 2 + L * a / n
        ys = [(-(edge(x, -1) + d), z + (lift(x, -1, k) if k else 0)) for _, d, z, k in across] + [(-1.5, 0.030), (0.0, 0.032), (1.5, 0.030)]
        ys += [(edge(x, 1) + d, z + (lift(x, 1, k) if k else 0)) for _, d, z, k in reversed(across)]
        rows.append([m.bm.verts.new((x, y, z)) for y, z in ys])
    def uv(v):                                                         # the dirt's picture, bent so its grain never runs in rows
        x, y = v.co.x, v.co.y
        return ((x + 0.35 * math.sin(q * x + 1.3 * y) + 0.16 * math.sin(q * 3 * x - 2.1 * y)) / 2.5, (y + 0.30 * math.sin(q * 2 * x + 0.9 * y)) / 2.5)
    fs = set()
    for a, b in zip(rows, rows[1:]):
        for k in range(len(a) - 1):
            f = m.bm.faces.new((a[k], b[k], b[k + 1], a[k + 1]))
            f.smooth = True
            m.own_uv[f] = {v: uv(v) for v in f.verts}
            fs.add(f)
    for row, turn in ((rows[0], 1), (rows[-1], -1)):                   # the cut ends, down into the sand
        low = [m.bm.verts.new((v.co.x, v.co.y, -0.1)) for v in row]
        for k in range(len(row) - 1):
            c = (row[k], row[k + 1], low[k + 1], low[k])
            fs.add(m.bm.faces.new(c if turn > 0 else c[::-1]))
    m._tag(fs, "t_street_dirt")
    if edged:                                                          # field stones set along both sides, a gap here and there
        from mathutils import noise
        for sgn in (-1, 1):
            x = -L / 2 + 0.15
            while x < L / 2 - 0.2:
                w = rng.uniform(0.24, 0.52)
                if rng.random() > 0.2:
                    at, big = Vector((x + w / 2, sgn * (edge(x + w / 2, sgn) * 0.35 + half * 0.65 - 0.02 + rng.uniform(-0.06, 0.06)), 0.035)), (w * 0.52, rng.uniform(0.11, 0.17), rng.uniform(0.075, 0.13))
                    R, seed = Matrix.Rotation(rng.uniform(-0.35, 0.35), 4, 'Z') @ Matrix.Rotation(rng.uniform(-0.12, 0.12), 4, 'X'), rng.uniform(0, 90)
                    r = bmesh.ops.create_icosphere(m.bm, subdivisions=2, radius=1.0)
                    for v in r["verts"]:
                        d = v.co.copy()
                        c = Vector([math.copysign(abs(t) ** 0.62, t) for t in d])      # squared off a little, then chipped
                        c *= 1 + 0.20 * noise.noise(d * 1.3 + Vector((seed, 0, 0))) + 0.07 * noise.noise(d * 3.4 + Vector((0, seed, 0)))
                        v.co = at + R @ Vector((c.x * big[0], c.y * big[1], c.z * big[2]))
                    st = {f for v in r["verts"] for f in v.link_faces}
                    for f in st:
                        f.smooth = True
                    m._tag(st, "t_redrock_bed" if rng.random() < 0.18 else "t_menhir")
                x += w + rng.uniform(0.02, 0.14)
    return m.finish(recalc=False)


def dune_grass():
    """A clump of marram grass: narrow arching blades up to 0.9 m (its material is drawn two-sided)."""
    import random
    rnd = random.Random(5)
    m = Mesh("DuneGrass")
    bm = m.bm
    faces = []
    for b in range(26):
        a = rnd.uniform(0, 6.283)
        x0, y0 = rnd.gauss(0, 0.13), rnd.gauss(0, 0.13)
        Hh, lean, w0 = rnd.uniform(0.45, 0.95), rnd.uniform(0.15, 0.6), rnd.uniform(0.012, 0.02)
        dx, dy = math.cos(a), math.sin(a)
        px, py = -dy, dx
        prev = None
        for k in range(5):
            t = k / 4
            cx, cy = x0 + dx * lean * t * t, y0 + dy * lean * t * t
            z = Hh * (t - 0.28 * t * t) - 0.04
            w = w0 * (1 - t) + 0.002
            cur = (bm.verts.new((cx - px * w, cy - py * w, z)), bm.verts.new((cx + px * w, cy + py * w, z)))
            if prev:
                faces.append(bm.faces.new((prev[0], prev[1], cur[1], cur[0])))
            prev = cur
    m._tag(faces, "t_dunegrass")
    return m.finish(recalc=False)


def shop_parts(ob):
    """The shop shell plus its goods (one more mesh with the shared pg_goods material), for export."""
    return [ob] + ([LAST_GOODS] if LAST_GOODS is not None else []) + LAST_STOCK


def export_caves():
    quarry_wall_texture()
    cave_rock_texture()
    clear()
    export(cave_mouth(open_back=True), "CaveMouthOpen", smooth=True)
    clear()
    export(cave_mouth(open_back=True, rock="desert_wall"), "CaveMouthOpenPale", smooth=True)      # Canyon Cave, in the desert hills
    for k in range(1, 9):                                 # 7 is the Gem Mine (cave_layout.MINE, B1454), 8 the Old Quarry's gallery (B1679)
        clear()
        export(cave_system(k), "CaveSystem%d" % k, smooth=True)


def export_ridge():
    import ridge_art                             # Hillside Chapel, Ridge Vineyard, Standing Stones (B1020-B1029)
    ridge_art.export_ridge(globals())


def export_ruins():
    import ruins_art                             # Castle Ruins (B1551)
    for name, fn in ruins_art.models(globals()):
        clear()
        export([soften(fn(), angle=42.0)], name, smooth=True)


def main():
    global GOODS, shop_goods
    if RUINS_ONLY:
        bpy.ops.wm.read_factory_settings(use_empty=True)
        export_ruins()
        return
    if RIDGE_ONLY:
        sign_atlas(json.load(open(os.path.join(DATA, "props.json")))["signs"])
        bpy.ops.wm.read_factory_settings(use_empty=True)
        export_ridge()
        return
    if CAVES_ONLY:
        bpy.ops.wm.read_factory_settings(use_empty=True)
        export_caves()
        return
    if LODGING_ONLY:                        # only the lodging stall and its gate (B1412); no textures or props needed
        bpy.ops.wm.read_factory_settings(use_empty=True)
        for name, fn in LODGING_MODELS:
            clear()
            export([fn()], name, smooth=False)
        return
    if CITY_ONLY:                           # no textures or props needed
        bpy.ops.wm.read_factory_settings(use_empty=True)
        clear()
        for name, fn in [("CityBlock", city_block)] + list(CITY_EDGES.items()):
            clear()
            export(block_set(name, fn), name)
        if BLOCKS_ONLY:
            return
        for name, tiers, fac, crown in CITY_MODELS:
            clear()
            export(city_models(name, tiers, fac, crown), name)
        return
    if TOWER_ONLY:
        clear()
        export(clock_tower(), "ClockTower")
        return
    if BENCH_ONLY:
        clear()
        export([bench()], "Bench")
        return
    if LOOKOUT_ONLY:                        # no textures or props needed
        bpy.ops.wm.read_factory_settings(use_empty=True)
        clear()
        export([c_lookout()], "LookoutTower", smooth=False)
        return
    if QUARRY_ONLY:                         # no textures or props needed
        bpy.ops.wm.read_factory_settings(use_empty=True)
        for q in range(4):
            clear()
            export([_quarrybench(q)], "QuarryBench%d" % (q + 1), smooth=False)
        return
    if SEABED_ONLY:                         # only the old sea bed's new models (B1113-B1119) and the sign sheet
        sign_atlas(json.load(open(os.path.join(DATA, "props.json")))["signs"])
        bpy.ops.wm.read_factory_settings(use_empty=True)
        for name, fn in SEABED_MODELS:
            clear()
            ob = fn()
            export(ob if isinstance(ob, list) else [ob], name, smooth=False)
        return
    if SIGNS_ONLY:
        sign_atlas(json.load(open(os.path.join(DATA, "props.json")))["signs"])
        return
    if COUNTRY_ONLY:
        sign_atlas(json.load(open(os.path.join(DATA, "props.json")))["signs"])     # new places bring new name boards
        bpy.ops.wm.read_factory_settings(use_empty=True)
        export_country()
        export_ruins()
        return
    if LANDMARKS_ONLY:
        sign_atlas(json.load(open(os.path.join(DATA, "props.json")))["signs"])
        bpy.ops.wm.read_factory_settings(use_empty=True)
        export_landmarks()
        export_country()
        return
    if MER_ONLY:
        bpy.ops.wm.read_factory_settings(use_empty=True)
        if GOODS_SRC:
            import shop_goods
            GOODS = shop_goods.Library(GOODS_SRC, os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(ART))), "Ranch", "Art"), TEX)
        export_mer()
        return
    if not SHOPS_ONLY:
        copy_textures()
        siding_textures()
        props = json.load(open(os.path.join(DATA, "props.json")))
        sign_atlas(props["signs"])
        road_sign_atlas()
        clock_face()
    bpy.ops.wm.read_factory_settings(use_empty=True)
    if GOODS_SRC:
        import shop_goods
        GOODS = shop_goods.Library(GOODS_SRC, os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(ART))), "Ranch", "Art"), TEX)
        GOODS.atlas.save(TEX)

    clear()
    if not SHOPS_ONLY:
        pieces = fort_pieces(os.path.join(PH, "modular_fort_01", "modular_fort_01.gltf"))
        for name, o in pieces.items():
            export([o], name)

    specs = [("House1", 8.0, 9.0, 5.7, "t_siding", "t_roof_slate", False, "t_green"),
             ("House2", 8.6, 9.6, 6.0, "t_siding_cream", "t_roof_brown", False, None),
             ("House3", 7.6, 9.0, 5.6, "t_siding_sage", "t_roof_slate", False, "t_white"),
             ("House4", 9.0, 9.8, 6.1, "t_siding_blue", "t_roof_brown", False, "t_white"),
             # more paint for a less repetitive street (world thread, Dec 23): butter yellow, gray-blue, barn red, sage
             ("House5", 8.4, 9.4, 5.8, "t_siding_yellow", "t_roof_brown", False, "t_green"),
             ("House6", 8.8, 9.6, 6.0, "t_siding_gray", "t_roof_slate", False, "t_white"),
             ("House7", 8.2, 9.2, 5.7, "t_siding_red", "t_roof_slate", False, "t_white"),
             ("House8", 8.6, 9.8, 6.2, "t_siding_sage", "t_roof_red", False, "t_red"),
             ]
    boxes = []
    for k, (name, w, d, e, wall, roof, shop, sh) in enumerate(specs):
        # Homes are enterable too (B212): the shop shell (9 x 10 m) with a furnished room instead of a shop floor.
        clear()
        ob, cols = house(name, 9.0, 10.0, e, wall, roof, True, sh, seed=k, theme="home")
        # Android frame rate (Jan 1, 2027): 113 homes in the villages, each 20 draw calls with its furniture drawn from
        # any distance. The room's furniture goes to <name>_Inside and a light copy to <name>_Far (WorldTown's LOD).
        ins = split_room(ob, (-4.5 + WT, 4.5 - WT, -5.0 + WT, 5.0 - WT, FLOOR - 0.015, CEIL))
        far = far_copy(ob)
        export([ob] + ([ins] if ins else []) + [far], name)
        boxes.append({"m": name, "b": [round(v, 3) for c in cols for v in (-c[0], c[2], -c[1], c[3], c[5], c[4])]})
    # The seven shops are enterable (B172): one model each, stocked by trade, with collider boxes for WorldTown.
    looks = [(6.0, "t_siding", "t_roof_green", "t_green"), (6.2, "t_siding_red", "t_roof_slate", None),
             (5.9, "t_siding_cream", "t_roof_brown", "t_blue")]
    # B511 themes say what each shop sells (shop_goods.THEMES); house() falls back to the old stock for others.
    shops = [("Frank", "garden"), ("Rosa", "sales"), ("Juan", "breeding"), ("Mary", "treats"), ("Gary", "tack"),
             ("Ray", "clothing"), ("Mark", "equipment")]
    for k, (first, theme) in enumerate(shops):
        e, wall, roof, sh = looks[k % 3]
        clear()
        ob, cols = house("Shop_" + first, shop_goods.shop_width(k, theme), shop_goods.shop_depth(k, theme, first), e, wall, roof, True, sh, seed=k, theme=theme, layout=k)
        export(shop_parts(ob), "Shop_" + first)
        # Blender (x, y, z) -> Unity local (-x, z, -y); sizes swap y and z
        boxes.append({"m": "Shop_" + first, "b": [round(v, 3) for c in cols for v in (-c[0], c[2], -c[1], c[3], c[5], c[4])]})
    # Village homes (B407, B408): snow-roofed board houses for the winter village, plastered clay-roofed ones for
    # the desert village; and the new stores: two village general stores, the city's brick market stores (B409).
    for k, (name, e, wall, roof, sh) in enumerate([("WinterHouse1", 5.8, "t_siding_red", "t_snow", "t_white"),
                                                   ("WinterHouse2", 6.1, "t_wood_old", "t_snow", "t_green"),
                                                   ("DesertHouse1", 3.75, "t_earth", "t_roof_clay", "t_blue"),
                                                   ("DesertHouse2", 3.6, "t_adobe_rose", "t_roof_clay", "t_green")]):
        clear()
        ob, cols = house(name, 9.0, 10.0, e, wall, roof, True, sh, seed=20 + k, theme="home",
                         adobe={"DesertHouse1": "upper", "DesertHouse2": "flat"}.get(name))   # B1658
        ins = split_room(ob, (-4.5 + WT, 4.5 - WT, -5.0 + WT, 5.0 - WT, FLOOR - 0.015, CEIL))      # as the village homes
        export([ob] + ([ins] if ins else []) + [far_copy(ob)], name)
        boxes.append({"m": name, "b": [round(v, 3) for c in cols for v in (-c[0], c[2], -c[1], c[3], c[5], c[4])]})
    for k, (first, theme, e, wall, roof, sh) in enumerate([("Greta", "general", 6.0, "t_wood_old", "t_snow", "t_red"),
                                                           ("Diego", "general", 5.8, "t_plaster_ochre", "t_roof_clay", "t_blue"),
                                                           ("Nora", "clothing", 6.4, "t_brick", "t_roof_slate", "t_blue"),
                                                           ("Owen", "tack", 6.4, "t_brick", "t_roof_slate", "t_green"),
                                                           ("Ida", "feed", 6.2, "t_brick", "t_roof_brown", None),
                                                           ("Leo", "diner", 6.2, "t_brick", "t_roof_slate", "t_red"),
                                                           ("Horse", "sales", 6.4, "t_brick", "t_roof_brown", "t_green")]):
        if first in CITY_SHOPS:
            continue          # B1090: built as a city building by build_city_shops.py
        clear()
        ob, cols = house("Shop_" + first, shop_goods.shop_width(7 + k, theme), shop_goods.shop_depth(7 + k, theme, first), e, wall, roof, True, sh, seed=30 + k, theme=theme, layout=7 + k)
        export(shop_parts(ob), "Shop_" + first)
        boxes.append({"m": "Shop_" + first, "b": [round(v, 3) for c in cols for v in (-c[0], c[2], -c[1], c[3], c[5], c[4])]})
    # More city places (B510): bakery, café, grocery, vet, farrier, jeweler, books, gifts, and the hotel.
    for k, (first, theme, e, wall, roof, sh) in enumerate([("Bea", "bakery", 6.2, "t_brick", "t_roof_brown", "t_red"),
                                                           ("Cal", "cafe", 6.0, "t_siding_cream", "t_roof_slate", "t_green"),
                                                           ("Gus", "grocery", 6.3, "t_brick", "t_roof_slate", "t_green"),
                                                           ("Vera", "vet", 6.2, "t_siding_blue", "t_roof_slate", "t_white"),
                                                           ("Finn", "farrier", 6.0, "t_brick", "t_roof_brown", None),
                                                           ("Jade", "jewelry", 6.4, "t_plaster", "t_roof_slate", "t_blue"),
                                                           ("Ben", "books", 6.2, "t_siding_sage", "t_roof_brown", "t_red"),
                                                           ("Gwen", "gifts", 6.1, "t_siding_red", "t_roof_slate", "t_white"),
                                                           ("Hotel", "hotel", 6.6, "t_brick", "t_roof_slate", "t_green")]):
        if first in CITY_SHOPS:
            continue          # B1090: built as a city building by build_city_shops.py
        clear()
        ob, cols = house("Shop_" + first, shop_goods.shop_width(14 + k, theme), shop_goods.shop_depth(14 + k, theme, first), e, wall, roof, True, sh, seed=40 + k, theme=theme, layout=14 + k)
        export(shop_parts(ob), "Shop_" + first)
        boxes.append({"m": "Shop_" + first, "b": [round(v, 3) for c in cols for v in (-c[0], c[2], -c[1], c[3], c[5], c[4])]})
    # The small towns' stores (B523, B602): a model of their own each, so no two general stores are laid out alike.
    for k, (first, theme, e, wall, roof, sh) in enumerate([("Hank", "general", 6.0, "t_siding_sage", "t_roof_brown", "t_white"),
                                                           ("Hazel", "bakery", 5.9, "t_siding_cream", "t_roof_red", "t_red"),
                                                           ("Walt", "general", 6.1, "t_siding_red", "t_roof_slate", "t_white"),
                                                           ("Dot", "diner", 6.0, "t_siding_blue", "t_roof_slate", "t_white"),
                                                           ("Ruth", "general", 6.2, "t_siding_yellow", "t_roof_brown", "t_green"),
                                                           ("Amos", "tack", 6.0, "t_wood_old", "t_roof_green", "t_red"),
                                                           ("Earl", "general", 5.8, "t_plaster_ochre", "t_roof_clay", "t_blue"),
                                                           ("Lou", "general", 6.1, "t_siding_gray", "t_roof_red", "t_white"),
                                                           ("Pearl", "cafe", 6.0, "t_siding", "t_roof_green", "t_green")]):
        clear()
        ob, cols = house("Shop_" + first, shop_goods.shop_width(23 + k, theme), shop_goods.shop_depth(23 + k, theme, first), e, wall, roof, True, sh, seed=60 + k, theme=theme, layout=23 + k)
        export(shop_parts(ob), "Shop_" + first)
        boxes.append({"m": "Shop_" + first, "b": [round(v, 3) for c in cols for v in (-c[0], c[2], -c[1], c[3], c[5], c[4])]})
    # The bigger world's towns (world thread B681/B683): Gull Harbor's fish market, Eastfield's general store and feed
    # store, Juniper Junction's general store and diner, Fernhill's bakery and tack shop, each with a model of its own
    # (not a copy of another town's).
    for k, (first, theme, e, wall, roof, sh) in enumerate([("Marge", "fish", 5.9, "t_siding_blue", "t_roof_slate", "t_white"),
                                                           ("Nell", "general", 6.1, "t_siding_cream", "t_roof_green", "t_red"),
                                                           ("Otis", "feed", 6.3, "t_siding_red", "t_roof_brown", "t_white"),
                                                           ("Clem", "general", 6.0, "t_wood_old", "t_roof_clay", "t_green"),
                                                           ("Rhea", "diner", 6.0, "t_siding_yellow", "t_roof_red", "t_red"),
                                                           # Fernhill on the north road (world thread PR 443)
                                                           ("Ada", "bakery", 6.0, "t_siding_gray", "t_roof_brown", "t_white"),
                                                           ("Wes", "tack", 6.2, "t_brick", "t_roof_slate", "t_green"),
                                                           # Sagebrush on the mesa road (world thread)
                                                           ("Tess", "general", 5.9, "t_plaster_ochre", "t_roof_clay", "t_white"),
                                                           ("Milo", "cafe", 6.0, "t_plaster_rose", "t_roof_clay", "t_green")]):
        clear()
        ob, cols = house("Shop_" + first, shop_goods.shop_width(32 + k, theme), shop_goods.shop_depth(32 + k, theme, first), e, wall, roof, True, sh, seed=70 + k, theme=theme, layout=32 + k)
        export(shop_parts(ob), "Shop_" + first)
        boxes.append({"m": "Shop_" + first, "b": [round(v, 3) for c in cols for v in (-c[0], c[2], -c[1], c[3], c[5], c[4])]})
    # Westport on the west coast road (B1011): Hal's fish market and Opal's general store.
    for k, (first, theme, e, wall, roof, sh) in enumerate([("Hal", "fish", 6.0, "t_siding_gray", "t_roof_slate", "t_blue"),
                                                           ("Opal", "general", 6.1, "t_siding_sage", "t_roof_red", "t_white")]):
        clear()
        ob, cols = house("Shop_" + first, shop_goods.shop_width(41 + k, theme), shop_goods.shop_depth(41 + k, theme, first), e, wall, roof, True, sh, seed=80 + k, theme=theme, layout=41 + k)
        export(shop_parts(ob), "Shop_" + first)
        boxes.append({"m": "Shop_" + first, "b": [round(v, 3) for c in cols for v in (-c[0], c[2], -c[1], c[3], c[5], c[4])]})
    # Willowmere on the old sea bed (B1114): Faye's general store and Lottie's tea room by the green.
    for k, (first, theme, e, wall, roof, sh) in enumerate([("Faye", "general", 5.9, "t_siding_cream", "t_roof_slate", "t_green"),
                                                           ("Lottie", "cafe", 6.0, "t_siding_blue", "t_roof_brown", "t_white")]):
        clear()
        ob, cols = house("Shop_" + first, shop_goods.shop_width(43 + k, theme), shop_goods.shop_depth(43 + k, theme, first), e, wall, roof, True, sh, seed=90 + k, theme=theme, layout=43 + k)
        export(shop_parts(ob), "Shop_" + first)
        boxes.append({"m": "Shop_" + first, "b": [round(v, 3) for c in cols for v in (-c[0], c[2], -c[1], c[3], c[5], c[4])]})
    # Wild Oaks, two more on Main Street (B1920, B1921): Ethan's farrier shop beside Mark's, Elise's bakery beside Ray's.
    for k, (first, theme, e, wall, roof, sh) in enumerate([("Ethan", "farrier", 6.0, "t_siding_red", "t_roof_brown", "t_white"),
                                                           ("Elise", "bakery", 6.1, "t_siding_blue", "t_roof_slate", "t_red")]):
        clear()
        ob, cols = house("Shop_" + first, shop_goods.shop_width(47 + k, theme), shop_goods.shop_depth(47 + k, theme, first), e, wall, roof, True, sh, seed=100 + k, theme=theme, layout=47 + k)
        export(shop_parts(ob), "Shop_" + first)
        boxes.append({"m": "Shop_" + first, "b": [round(v, 3) for c in cols for v in (-c[0], c[2], -c[1], c[3], c[5], c[4])]})
    # keep the entries of models this run did not build (the sea city's, from --mer-only), so a shop rebuild never
    # drops them
    cpath = os.path.join(DATA, "colliders.json")
    built = {e["m"] for e in boxes}
    if os.path.exists(cpath):
        boxes += [e for e in json.load(open(cpath)).get("models", []) if e["m"] not in built]
    json.dump({"models": boxes}, open(cpath, "w"))
    rpath = os.path.join(DATA, "shop_rooms.json")
    built = {e["m"] for e in SHOP_ROOMS}
    if os.path.exists(rpath):     # keep the rooms of shops built elsewhere (the city's, build_city_shops.py)
        SHOP_ROOMS.extend(e for e in json.load(open(rpath)).get("shops", []) if e["m"] not in built)
    json.dump({"shops": SHOP_ROOMS}, open(rpath, "w"), indent=0)
    if SHOPS_ONLY:
        return
    for old in ("Shop1", "Shop2", "Shop3"):
        for ext in (".fbx", ".fbx.meta"):
            pth = os.path.join(MODELS, old + ext)
            if os.path.exists(pth):
                os.remove(pth)

    builders = [("ClockTower", clock_tower), ("PlazaCobble", plaza), ("Silo", silo), ("FenceRail", fence_rail), ("FenceRailPost", fence_rail_post),
                ("ArenaBoard", arena_board), ("TrackRail", track_rail), ("TrackGate", track_gate), ("TrackPole", track_pole), ("TrackDrag", track_drag), ("ArenaLetter", arena_letter),
                ("JudgeBox", judge_box), ("JumpVertical", lambda: jump("JumpVertical", False)),
                ("JumpOxer", lambda: jump("JumpOxer", True)), ("Barrel", barrel), ("Grandstand", grandstand),
                ("Signpost", signpost), ("HomesteadShed", lambda: (lambda o: [o, far_copy(o)])(homestead_shed())), ("SignBoard", sign_board),
                ("ShopSign", lambda: flat_sign("ShopSign", 2.6, 0.62, False)),
                ("ShopSignBig", lambda: flat_sign("ShopSignBig", 6.4, 1.6, False)),
                ("FarmSign", lambda: flat_sign("FarmSign", 2.3, 0.56, True))]
    for name, fn in builders:
        clear()
        ob = fn()
        export(ob if isinstance(ob, list) else [ob], name)
    clear()
    export(windmill(), "Windmill")
    clear()
    export(fountain(os.path.join(PH, "horse_statue_01", "horse_statue_01.gltf")), "Fountain")
    clear()
    export(lamp(os.path.join(PH, "street_lamp_01", "street_lamp_01.gltf")), "StreetLamp")

    # pass 3 landmarks
    facade_textures()
    for name, fn in [("MineHeadframe", mine_headframe), ("MineShed", mine_shed), ("OreCart", ore_cart),
                     ("MineTrack", mine_track), ("CityBlock", city_block)] + list(CITY_EDGES.items()):
        clear()
        export(block_set(name, fn), name)
    for name, tiers, fac, crown in CITY_MODELS:
        clear()
        export(city_models(name, tiers, fac, crown), name)
    clear()
    export(cave_mouth(), "CaveMouth", smooth=True)
    export_caves()

    # the beach (B342)
    for name, fn, round_ in [("Pier", pier, False), ("PierLadder", pier_ladder, False), ("Rowboat", rowboat, True),
                             ("BeachUmbrellaRed", lambda: beach_umbrella("BeachUmbrellaRed", "t_red"), False),
                             ("BeachUmbrellaBlue", lambda: beach_umbrella("BeachUmbrellaBlue", "t_blue"), False),
                             ("BeachChair", beach_chair, False),                       # Driftwood is build_driftwood.py's
                             ("BeachRock", beach_rock, True), ("DuneGrass", dune_grass, False),
                             ("TownStreet", lambda: town_street("TownStreet", 3.5, 2.35), False), ("TownStreetEnd", lambda: town_street_end(3.5, 2.35), False), ("TownStreetEndB", lambda: town_street_end(3.0, 1.85), False), ("HitchRail", hitch_rail, False), ("WaterTrough", water_trough, False), ("Bench", bench, False), ("Planter", lambda: planter(3), False), ("FlowerPot", lambda: flower_pot(4), False), ("Mailbox", mailbox, False), ("TreeGrate", tree_grate, False), ("StreetSign", lambda: street_blade("StreetSign", 2.62, True), False), ("StreetBlade", lambda: street_blade("StreetBlade", 2.9), False), ("FireHydrant", fire_hydrant, False), ("TrashCan", trash_can, False), ("UtilityPole", utility_pole, False), ("PowerLine", power_line, False), ("TrafficLight", traffic_light, False), ("RoadSignHorse", lambda: road_sign("horse", "RoadSignHorse", 0.95), False), ("RoadSignStop", lambda: road_sign("stop", "RoadSignStop", 0.76), False), ("RoadSignSpeed", lambda: road_sign("speed", "RoadSignSpeed", 0.6), False), ("RoadSignParking", lambda: road_sign("parking", "RoadSignParking", 0.45), False), ("RoadSignYield", lambda: road_sign("yield", "RoadSignYield", 0.9), False), ("ManholeCover", manhole_cover, False), ("StormDrain", storm_drain, False), ("AsphaltPatch", lambda: asphalt_patch(7), False), ("Crosswalk", crosswalk, False), ("TownStreetB", lambda: town_street("TownStreetB", 3.0, 1.85), False), ("PicketFence", picket_fence, False), ("GardenBed", garden_bed, False), ("GardenBedRoots", lambda: garden_bed("GardenBedRoots", 7, (("beans", 5), ("carrot", 6), ("beet", 6))), False),
                             ("GardenBedGreens", lambda: garden_bed("GardenBedGreens", 8, (("cabbage", 3), ("chard", 5), ("strawberry", 5))), False), ("BerryRow", berry_row, False), ("PicketGate", picket_gate, False), ("CampTent", camp_tent, False), ("Campfire", campfire, False), ("HayStack", hay_stack, False)]:
        clear()
        ob = fn()
        if round_:
            soften(ob, angle=50.0)
        if name == "Campfire":                                           # a light copy for far views (B2069)
            ob = ob + [campfire_far(ob[0])]
        export(ob if isinstance(ob, list) else [ob], name, smooth=round_)

    export_mer()
    export_landmarks()
    export_country()
    export_ruins()
    export_ridge()


def kept_goods(name):
    """The goods of a mer room as they are in the model now, for a run without the goods downloads, so rebuilding a
    dome never empties its shelves."""
    path = os.path.join(MODELS, name + ".fbx")
    if not os.path.exists(path):
        return None
    before = set(bpy.data.objects)
    bpy.ops.import_scene.fbx(filepath=path)
    new = [o for o in bpy.data.objects if o not in before]
    goods = next((o for o in new if o.type == "MESH" and o.name.split(".")[0].endswith("_Goods")), None)
    if goods is not None:
        goods.data.transform(goods.matrix_world)
        goods.parent = None
        goods.matrix_world = Matrix.Identity(4)
    for o in new:
        if o is not goods:
            bpy.data.objects.remove(o)
    if goods is None:
        return None
    goods.name = goods.data.name = name + "_Goods"
    for k, mt in enumerate(goods.data.materials):                     # an import renames a material that is there already
        plain = mt.name.split(".")[0]
        goods.data.materials[k] = bpy.data.materials.get(plain) or mt
    return goods


def export_mer():
    """The hidden mer-city (B151); domes and spires are walk-in rooms (B528) whose boxes go into colliders.json.
    Its coral and kelp are build_mer_life.py's (B1569)."""
    import mer_growth
    import mer_tiles
    mer_boxes = []
    for name, fn in [("MerSpire", mer_spire), ("MerColumn", mer_column),
                     ("MerColumnBroken", lambda: mer_column(True)), ("MerArch", mer_arch), ("MerPlaza", mer_plaza),
                     ("MerLamp", mer_lamp), ("MerPaving", mer_paving), ("MerFallen", mer_fallen), ("MerStable", mer_stable),
                     ("MerTheater", mer_theater), ("MerWreck", mer_wreck)] + \
                    [("MerDome" + k, (lambda k=k: mer_dome(k))) for k in MER_ROOMS]:
        clear()
        ob = fn()
        goods = None
        if isinstance(ob, tuple):
            ob, cols = ob
            kind = name[len("MerDome"):] if name.startswith("MerDome") else None
            if GOODS is not None and kind in ("Pearl", "Tea", "Home"):          # real goods on shelves and counters (shop thread)
                import shop_goods
                g = shop_goods.Goods(GOODS, 70 + MER_ROOMS.index(kind))
                shop_goods.mer_goods(g, kind, F=MER_FLOOR)
                goods = g.finish(name + "_Goods")
            elif kind in ("Pearl", "Tea", "Home"):
                goods = kept_goods(name)
            mer_boxes.append({"m": name, "b": [round(v, 3) for c in cols for v in (-c[0], c[2], -c[1], c[3], c[5], c[4])]})
        if name.startswith(mer_tiles.ROUND):
            mer_tiles.wrap(ob)
        if name.startswith("MerDome"):
            mer_tiles.lay(ob)
        mer_growth.stain(ob)
        soften(ob, recalc=name in ("MerArch", "MerStable"))
        export([ob] + ([goods] if goods is not None else []), name, smooth=True)
    path = os.path.join(DATA, "colliders.json")
    old = json.load(open(path))["models"] if os.path.exists(path) else []
    keep = [e for e in old if not (e["m"].startswith("MerDome") or e["m"] == "MerSpire")]
    json.dump({"models": keep + mer_boxes}, open(path, "w"))

main()
