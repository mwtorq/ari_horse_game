"""Copies/derives textures for Unity and writes materials.json (the material contract).

URP Lit wants metallic in R and smoothness in A of _MetallicGlossMap and AO in G of _OcclusionMap,
so packed ORM/ARM maps are split here.

Run: python3 prep_textures.py <polyhaven_dir> <horse_textures_dir> <unity_art_dir>
"""
import json, os, shutil, sys
from PIL import Image, ImageEnhance

PH, HORSE_TEX, ART = sys.argv[1:4]
TEX = os.path.join(ART, "Textures")
os.makedirs(TEX, exist_ok=True)


def copy(src, name, size=None):
    dst = os.path.join(TEX, name)
    im = Image.open(src)
    if size and im.size[0] > size:
        im = im.resize((size, size), Image.LANCZOS)
    if name.endswith(".png"):
        im.save(dst, optimize=True)
    else:
        im.convert("RGB").save(dst, quality=88)
    return "Textures/" + name


def ms_from_orm(src, name, metal_ch, rough_ch, size=None):
    im = Image.open(src).convert("RGB")
    if size and im.size[0] > size:
        im = im.resize((size, size), Image.LANCZOS)
    ch = im.split()
    metal = ch[metal_ch]
    smooth = ch[rough_ch].point(lambda v: 255 - v)
    zero = Image.new("L", im.size, 0)
    Image.merge("RGBA", (metal, zero, zero, smooth)).save(os.path.join(TEX, name), optimize=True)
    return "Textures/" + name


def ao_from_orm(src, name):
    """URP samples occlusion from G; ORM keeps AO in R."""
    r = Image.open(src).convert("RGB").split()[0]
    Image.merge("RGB", (r, r, r)).save(os.path.join(TEX, name), quality=90)
    return "Textures/" + name


def tint(src, name, sat=1.0, bright=1.0, rgb_mul=(1, 1, 1), size=None):
    im = Image.open(src).convert("RGB")
    if size and im.size[0] > size:
        im = im.resize((size, size), Image.LANCZOS)
    im = ImageEnhance.Color(im).enhance(sat)
    im = ImageEnhance.Brightness(im).enhance(bright)
    r, g, b = im.split()
    r = r.point(lambda v: min(255, int(v * rgb_mul[0])))
    g = g.point(lambda v: min(255, int(v * rgb_mul[1])))
    b = b.point(lambda v: min(255, int(v * rgb_mul[2])))
    Image.merge("RGB", (r, g, b)).save(os.path.join(TEX, name), quality=88)
    return "Textures/" + name


t = os.path.join(PH, "tex")
M = {}


def mat(name, **kw):
    spec = {"name": name, "base": "", "normal": "", "metallicGloss": "", "occlusion": "", "color": [1, 1, 1],
            "smoothness": 0.25, "metallic": 0.0, "cull": "back", "alphaClip": 0.0, "instancing": False}
    spec.update({k: v for k, v in kw.items() if v is not None})
    M[name] = spec


planks_d = copy(f"{t}/white_planks_clean_diff.jpg", "planks_white_diff.jpg")
planks_n = copy(f"{t}/white_planks_clean_nor.jpg", "planks_white_nor.jpg")
mat("barn_red", base=planks_d, normal=planks_n, color=[0.62, 0.13, 0.10], smoothness=0.2)
mat("trim_white", base=planks_d, normal=planks_n, color=[1.0, 0.98, 0.95], smoothness=0.3)
mat("house_siding", base=planks_d, normal=planks_n, color=[0.97, 0.96, 0.92], smoothness=0.3)
mat("fence_white", base=planks_d, normal=planks_n, color=[0.98, 0.97, 0.94], smoothness=0.3)
mat("porch_wood", base=copy(f"{t}/weathered_plank_siding_diff.jpg", "planks_weathered_diff.jpg"),
    normal=copy(f"{t}/weathered_plank_siding_nor.jpg", "planks_weathered_nor.jpg"), color=[0.85, 0.82, 0.78])
mat("roof_metal", base=copy(f"{t}/corrugated_iron_diff.jpg", "corrugated_iron_diff.jpg"),
    normal=copy(f"{t}/corrugated_iron_nor.jpg", "corrugated_iron_nor.jpg"),
    metallicGloss=ms_from_orm(f"{t}/corrugated_iron_arm.jpg", "corrugated_iron_ms.png", 2, 1),
    color=[0.82, 0.84, 0.86], smoothness=0.5, metallic=1.0)
mat("roof_slate", base=copy(f"{t}/roof_slates_02_diff.jpg", "roof_slates_diff.jpg"),
    normal=copy(f"{t}/roof_slates_02_nor.jpg", "roof_slates_nor.jpg"), color=[0.62, 0.64, 0.68], smoothness=0.2)
mat("brick", base=copy(f"{t}/red_brick_diff.jpg", "red_brick_diff.jpg"),
    normal=copy(f"{t}/red_brick_nor.jpg", "red_brick_nor.jpg"), color=[0.9, 0.75, 0.7])
mat("foundation", base=copy(f"{t}/stony_dirt_path_diff.jpg", "stone_base_diff.jpg", 1024), color=[0.75, 0.73, 0.7])
mat("glass", color=[0.12, 0.16, 0.2], smoothness=0.9)
mat("shutter_green", base=planks_d, normal=planks_n, color=[0.13, 0.28, 0.17], smoothness=0.35)
mat("door_dark", color=[0.08, 0.06, 0.05], smoothness=0.1)
mat("metal_dark", color=[0.1, 0.1, 0.1], smoothness=0.5, metallic=0.8)

# grass blade atlas: 4 blade gradients + 4 flower colors, 8 columns x 64 rows
W, H = 128, 64
atlas = Image.new("RGB", (W, H))
px = atlas.load()
blade = [((0.10, 0.20, 0.05), (0.52, 0.66, 0.24)), ((0.12, 0.24, 0.06), (0.60, 0.72, 0.30)),
         ((0.09, 0.18, 0.05), (0.44, 0.60, 0.20)), ((0.14, 0.22, 0.07), (0.68, 0.70, 0.36))]
flowers = [(0.95, 0.55, 0.75), (0.97, 0.96, 0.92), (0.98, 0.85, 0.3), (0.75, 0.6, 0.9)]
for x in range(W):
    col = x // 16
    for y in range(H):
        v = 1 - y / (H - 1)
        if col < 4:
            a, b = blade[col]
            c = [a[i] + (b[i] - a[i]) * (v ** 0.8) for i in range(3)]
        else:
            c = flowers[col - 4]
        px[x, y] = tuple(int(255 * k) for k in c)
atlas.save(os.path.join(TEX, "grass_blade_atlas.png"))
mat("grass_blades", base="Textures/grass_blade_atlas.png", smoothness=0.15, cull="off", instancing=True)

for tree in ("island_tree_02", "island_tree_01"):
    short = "tree02" if tree.endswith("02") else "tree01"
    td = os.path.join(PH, "models", tree, "textures")
    bark = dict(base=copy(f"{td}/{tree}_diff_1k.jpg", f"{short}_bark_diff.jpg"),
                normal=copy(f"{td}/{tree}_nor_gl_1k.jpg", f"{short}_bark_nor.jpg"), smoothness=0.1, instancing=True)
    leaves = dict(base=tint(f"{td}/{tree}_leaves_diff_1k.jpg", f"{short}_leaves_diff.jpg", sat=1.15, bright=1.05),
                  normal=copy(f"{td}/{tree}_leaves_nor_gl_1k.jpg", f"{short}_leaves_nor.jpg"),
                  smoothness=0.2, cull="off", instancing=True)
    branches = dict(base=copy(f"{td}/{tree}_branches_diff_1k.jpg", f"{short}_branches_diff.jpg"),
                    normal=copy(f"{td}/{tree}_branches_nor_gl_1k.jpg", f"{short}_branches_nor.jpg"), smoothness=0.1, instancing=True)
    for variant in (short, short + "far"):
        mat(f"{variant}_bark", **bark)
        mat(f"{variant}_leaves", **leaves)
        mat(f"{variant}_branches", **branches)

sd = os.path.join(PH, "models", "shrub_04", "textures")
shrub_d = [f for f in os.listdir(sd) if "diff" in f.lower()][0]
shrub_n = [f for f in os.listdir(sd) if "nor_gl" in f.lower()]
mat("shrub", base=tint(os.path.join(sd, shrub_d), "shrub_diff.jpg", sat=1.1),
    normal=copy(os.path.join(sd, shrub_n[0]), "shrub_nor.jpg") if shrub_n else None, smoothness=0.2, cull="off", instancing=True)

# terrain layers
TERRAIN = {
    "grass": {"base": tint(f"{t}/leafy_grass_diff.jpg", "terrain_grass_diff.jpg", sat=1.5, bright=1.0, rgb_mul=(0.78, 1.08, 0.62), size=1024),
              "normal": copy(f"{t}/leafy_grass_nor.jpg", "terrain_grass_nor.jpg", 1024), "tile": 3.0},
    "path": {"base": copy(f"{t}/grass_path_2_diff.jpg", "terrain_path_diff.jpg"),
             "normal": copy(f"{t}/grass_path_2_nor.jpg", "terrain_path_nor.jpg"), "tile": 3.0},
    "dry": {"base": tint(f"{t}/leafy_grass_diff.jpg", "terrain_dry_diff.jpg", sat=1.2, bright=1.05, rgb_mul=(0.92, 1.05, 0.65), size=1024),
            "normal": "Textures/terrain_grass_nor.jpg", "tile": 4.0},
}

# horse (Sleipner Free Library Licence - bundled only, see unity/THIRD_PARTY_NOTICES.md)
mat("coat_B", base=copy(f"{HORSE_TEX}/B_base_r2.jpg", "sleipner_coat_diff.jpg"),
    normal=copy(f"{HORSE_TEX}/B_normal_r2.jpg", "sleipner_coat_nor.jpg"),
    metallicGloss=ms_from_orm(f"{HORSE_TEX}/B_orm_r2.jpg", "sleipner_coat_ms.png", 2, 1),
    occlusion=ao_from_orm(f"{HORSE_TEX}/B_orm_r2.jpg", "sleipner_coat_ao.jpg"), smoothness=0.45)
mat("tail_hair", base=copy(f"{HORSE_TEX}/hair_v3.png", "sleipner_hair.png"), cull="off", alphaClip=0.4, smoothness=0.35)
mat("tack_leather", color=[0.16, 0.075, 0.03], smoothness=0.45)
mat("tack_pad", color=[0.05, 0.07, 0.16], smoothness=0.15)
mat("tack_metal", color=[0.75, 0.75, 0.73], smoothness=0.65, metallic=0.9)

os.makedirs(os.path.join(ART, "Sky"), exist_ok=True)
shutil.copy(os.path.join(PH, "sky", "kloofendal_48d_partly_cloudy_puresky_2k.hdr"), os.path.join(ART, "Sky", "sky_partly_cloudy_2k.hdr"))
out = {"materials": list(M.values()), "terrain": [dict(key=k, **v) for k, v in TERRAIN.items()]}
with open(os.path.join(ART, "materials.json"), "w") as f:
    json.dump(out, f, indent=1)
print("RESULT materials", len(M), "textures", len(os.listdir(TEX)))
