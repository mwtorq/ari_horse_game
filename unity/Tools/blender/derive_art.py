"""Derives the foliage atlases and recolored terrain/barn textures from the CC0 textures already
committed under Assets/Ranch/Art/Textures, and updates materials.json to match.

Everything here is generated from Poly Haven (CC0) leaf/plank/ground photos plus procedural drawing,
so no new third-party asset enters the repo.

Run: python3 derive_art.py <unity_art_dir>
Outputs (Textures/): foliage_leaf_atlas.png, foliage_bloom_atlas.png, ground_tuft_atlas.png,
terrain_grass_diff.jpg (recolored in place from terrain_grass_src.jpg), terrain_lawn2_diff.jpg,
terrain_path_diff.jpg (recolored from terrain_path_src.jpg), barn_planks_diff.jpg.
"""
import json, math, os, random, shutil, sys
import numpy as np
from PIL import Image, ImageDraw, ImageFilter
from scipy import ndimage

ART = sys.argv[1]
TEX = os.path.join(ART, "Textures")
rng = random.Random(21)


def load(name):
    return Image.open(os.path.join(TEX, name)).convert("RGB")


def keep_source(name):
    """First run keeps the untouched Poly Haven file as *_src so the recolor is repeatable."""
    src = name.replace("_diff", "_src")
    if not os.path.exists(os.path.join(TEX, src)):
        shutil.copy(os.path.join(TEX, name), os.path.join(TEX, src))
    return load(src)


def recolor(im, target_rgb, sat=1.0, contrast=1.0):
    """Shift the image mean to target_rgb (sRGB) while keeping its detail."""
    a = np.asarray(im).astype(np.float32) / 255.0
    lum = a.mean(-1, keepdims=True)
    a = lum + (a - lum) * sat
    mean = a.reshape(-1, 3).mean(0)
    a = (a - mean) * contrast + mean
    a = a * (np.array(target_rgb, np.float32) / 255.0 / mean)
    return Image.fromarray((np.clip(a, 0, 1) * 255).astype(np.uint8))


def bleed(rgba, iters=24):
    """Push leaf color into transparent texels so mips and alpha-test edges do not fringe dark."""
    a = np.asarray(rgba).astype(np.float32)
    rgb, al = a[..., :3].copy(), a[..., 3] > 8
    known = al.copy()
    for _ in range(iters):
        w = ndimage.uniform_filter(known.astype(np.float32), 5)
        acc = np.stack([ndimage.uniform_filter(rgb[..., c] * known, 5) for c in range(3)], -1)
        fill = (~known) & (w > 0)
        rgb[fill] = acc[fill] / w[fill][:, None]
        known |= fill
    rgb[~known] = rgb[known].mean(0)
    out = np.concatenate([rgb, a[..., 3:4]], -1)
    return Image.fromarray(np.clip(out, 0, 255).astype(np.uint8), "RGBA")


# ---------------------------------------------------------------- leaves cut out of the Poly Haven sheet
def cut_leaves():
    sheet = np.asarray(load("tree01_leaves_diff.jpg")).astype(np.float32)
    mask = sheet.max(-1) > 26
    mask = ndimage.binary_opening(mask, iterations=2)
    lab, n = ndimage.label(mask)
    leaves = []
    for sl in ndimage.find_objects(lab):
        h, w = sl[0].stop - sl[0].start, sl[1].stop - sl[1].start
        if h < 120 or w < 40:
            continue
        m = (lab[sl] > 0)
        m = ndimage.binary_fill_holes(m)
        rgb = sheet[sl]
        al = (ndimage.gaussian_filter(m.astype(np.float32), 1.2) * 255)
        leaves.append(Image.fromarray(np.concatenate([rgb, al[..., None]], -1).astype(np.uint8), "RGBA"))
    return leaves


LEAVES = cut_leaves()
print("leaf cut-outs", len(LEAVES))


def tinted_leaf(target, jitter=0.16):
    lf = rng.choice(LEAVES)
    a = np.asarray(lf).astype(np.float32)
    rgb = a[..., :3] / 255.0
    m = a[..., 3] > 128
    mean = rgb[m].mean(0)
    k = 1.0 + rng.uniform(-jitter, jitter)
    t = np.array(target, np.float32) / 255.0 * k
    t[0] *= 1.0 + rng.uniform(-0.12, 0.2)   # some leaves lean yellow, some blue-green
    rgb = np.clip(rgb * (t / mean), 0, 1)
    out = np.concatenate([rgb * 255, a[..., 3:4]], -1).astype(np.uint8)
    return Image.fromarray(out, "RGBA")


def cluster(size, n_leaves, leaf_len, target, bloom=None):
    """One branch tip seen face on: twigs fanning from the tile center with leaves along them."""
    im = Image.new("RGBA", (size, size), (0, 0, 0, 0))
    d = ImageDraw.Draw(im)
    c = size / 2
    tips = []
    for t in range(9):
        ang = t / 9 * math.tau + rng.uniform(-0.25, 0.25)
        length = size * rng.uniform(0.26, 0.4)
        px, py = c, c
        for s in range(6):
            ang += rng.uniform(-0.22, 0.22)
            nx, ny = px + math.cos(ang) * length / 6, py + math.sin(ang) * length / 6
            d.line((px, py, nx, ny), fill=(74, 58, 40, 255), width=max(1, int(size / 170 * (1 - s / 7))) + 1)
            px, py = nx, ny
            tips.append((px, py, ang, s / 5))
    order = sorted(range(n_leaves), key=lambda _: rng.random())
    for i in order:
        px, py, ang, t = rng.choice(tips)
        depth = rng.random()
        shade = 0.62 + 0.5 * depth                      # leaves drawn later sit on top and are lighter
        lf = tinted_leaf([v * shade for v in target])
        L = leaf_len * rng.uniform(0.75, 1.2)
        lf = lf.resize((max(4, int(lf.width * L / lf.height)), int(L)), Image.LANCZOS)
        rot = -math.degrees(ang) - 90 + rng.uniform(-70, 70)
        lf = lf.rotate(rot, expand=True, resample=Image.BICUBIC)
        ox = px + math.cos(ang) * L * 0.35 + rng.uniform(-L, L) * 0.25
        oy = py + math.sin(ang) * L * 0.35 + rng.uniform(-L, L) * 0.25
        im.alpha_composite(lf, (int(np.clip(ox - lf.width / 2, 0, size - lf.width)), int(np.clip(oy - lf.height / 2, 0, size - lf.height))))
    if bloom:
        for _ in range(bloom["count"]):
            r_ = size * rng.uniform(0.0, 0.36)
            a_ = rng.uniform(0, math.tau)
            bx, by = c + r_ * math.cos(a_), c + r_ * math.sin(a_)
            br = size * rng.uniform(0.05, 0.085)
            col = rng.choice(bloom["colors"])
            for k in range(14):                          # a head made of many small florets
                fx, fy = bx + rng.gauss(0, br * 0.45), by + rng.gauss(0, br * 0.45)
                fr = br * rng.uniform(0.22, 0.4)
                j = rng.uniform(0.82, 1.08)
                d.ellipse((fx - fr, fy - fr, fx + fr, fy + fr), fill=tuple(int(min(255, v * j)) for v in col) + (255,))
    # round silhouette: fade out leaves that poke past the card
    yy, xx = np.mgrid[0:size, 0:size]
    edge = np.clip((size * 0.49 - np.hypot(xx - c, yy - c)) / (size * 0.03), 0, 1)
    a = np.asarray(im).astype(np.float32)
    a[..., 3] *= edge
    return Image.fromarray(a.astype(np.uint8), "RGBA")


def atlas(name, tiles, tile=512):
    n = int(math.ceil(math.sqrt(len(tiles))))
    sheet = Image.new("RGBA", (n * tile, n * tile), (0, 0, 0, 0))
    for i, t in enumerate(tiles):
        sheet.paste(t, ((i % n) * tile, (i // n) * tile))
    bleed(sheet).save(os.path.join(TEX, name), optimize=True)
    print("wrote", name, sheet.size)


LEAF_GREEN = (86, 132, 48)
atlas("foliage_leaf_atlas.png", [cluster(512, 190, 62, LEAF_GREEN), cluster(512, 210, 56, (74, 122, 44)),
                                  cluster(512, 170, 66, (100, 142, 52)), cluster(512, 220, 54, (68, 112, 46))])
PINK = [(226, 122, 150), (240, 160, 180), (206, 96, 128)]
WHITE = [(244, 240, 228), (250, 232, 236)]
atlas("foliage_bloom_atlas.png", [cluster(512, 200, 52, (62, 110, 46), {"count": 12, "colors": PINK}),
                                   cluster(512, 200, 52, (70, 116, 48), {"count": 9, "colors": PINK + WHITE}),
                                   cluster(512, 210, 50, (58, 104, 44)),
                                   cluster(512, 200, 52, (66, 112, 46), {"count": 10, "colors": WHITE})])


# ---------------------------------------------------------------- terrain recolor
GRASS_RGB = (112, 132, 68)
grass = recolor(keep_source("terrain_grass_diff.jpg"), GRASS_RGB, sat=0.9, contrast=0.85)
grass.save(os.path.join(TEX, "terrain_grass_diff.jpg"), quality=90)
# second lawn layer: same turf, slightly lighter and warmer, tiled at another size to break the repeat
lawn2 = recolor(keep_source("terrain_dry_diff.jpg"), (128, 146, 72), sat=0.8, contrast=0.8)
lawn2.save(os.path.join(TEX, "terrain_dry_diff.jpg"), quality=90)
path = recolor(keep_source("terrain_path_diff.jpg"), (228, 196, 150), sat=0.8, contrast=0.8)
path.save(os.path.join(TEX, "terrain_path_diff.jpg"), quality=90)
# The terrain shader reads smoothness from the diffuse alpha, and on iOS a texture without alpha is
# compressed with alpha 1, which turns the ground into a gray mirror of the sky at low angles (B189).
# So the terrain layers use RGBA copies with a low, matte smoothness in the alpha.
# Without the false sheen the bare ground read as a dark olive band beyond the grass blades, so the two grass
# layers are also lifted most of the way to the blade color.
BLADE_RGB = (0.64, 0.76, 0.38)
for _key, _alpha in (("grass", 13), ("path", 20), ("dry", 13)):
    _im = Image.open(os.path.join(TEX, f"terrain_{_key}_diff.jpg")).convert("RGB")
    if _key != "path":
        _a = np.asarray(_im, dtype=np.float32) / 255.0
        _gain = 1.0 + 0.65 * (np.array(BLADE_RGB) / _a.reshape(-1, 3).mean(0) - 1.0)
        _im = Image.fromarray((np.clip(_a * _gain, 0, 1) * 255 + 0.5).astype(np.uint8))
    _im.putalpha(_alpha)
    _im.save(os.path.join(TEX, f"terrain_{_key}_matte.png"), optimize=True)


# ---------------------------------------------------------------- ground tufts (lawn, tall grass, wildflowers)
def tuft(size, n, hmin, hmax, spread, flowers=None, base=GRASS_RGB):
    s4 = size * 4
    im = Image.new("RGBA", (s4, s4), (0, 0, 0, 0))
    d = ImageDraw.Draw(im)
    heads = []
    blades = []
    for _ in range(n):
        x0 = s4 / 2 + rng.gauss(0, spread * s4 * 0.5)
        x0 = min(max(x0, s4 * 0.06), s4 * 0.94)
        blades.append((rng.random(), x0))
    for depth, x0 in sorted(blades):
        h = rng.uniform(hmin, hmax) * s4
        lean = rng.gauss(0, 0.2) * h
        w0 = s4 * rng.uniform(0.007, 0.013)
        k = 0.84 + 0.3 * depth
        segs = 10
        pl, pr = [], []
        for s in range(segs + 1):
            t = s / segs
            x = x0 + lean * t * t
            y = s4 - h * t
            w = w0 * (1 - t) ** 0.8 + 1
            pl.append((x - w, y)); pr.append((x + w, y))
        tipc = [min(255, int(v * k * 1.1 + 6)) for v in base]
        rootc = [int(v * k * 0.82) for v in base]     # roots stay close to the turf color so tufts melt into the lawn
        for s in range(segs):
            t = (s + 0.5) / segs
            col = tuple(int(rootc[c] + (tipc[c] - rootc[c]) * t) for c in range(3)) + (255,)
            d.polygon([pl[s], pr[s], pr[s + 1], pl[s + 1]], fill=col)
        heads.append((x0 + lean, s4 - h))
    if flowers:
        for hx, hy in rng.sample(heads, min(len(heads), flowers["count"])):
            r = s4 * rng.uniform(*flowers["size"])
            col = rng.choice(flowers["colors"])
            for p in range(5):
                a = p / 5 * math.tau + rng.uniform(0, 1)
                px, py = hx + math.cos(a) * r * 0.6, hy + math.sin(a) * r * 0.6
                d.ellipse((px - r * 0.55, py - r * 0.55, px + r * 0.55, py + r * 0.55), fill=col + (255,))
            d.ellipse((hx - r * 0.3, hy - r * 0.3, hx + r * 0.3, hy + r * 0.3), fill=(238, 200, 70, 255))
    return im.resize((size, size), Image.LANCZOS)


tiles = [tuft(256, 150, 0.3, 0.95, 0.46), tuft(256, 130, 0.3, 0.9, 0.48, base=(114, 140, 64)),
         tuft(256, 110, 0.4, 0.98, 0.4, base=(94, 126, 56)), tuft(256, 100, 0.4, 0.98, 0.42, base=(126, 140, 70)),
         tuft(256, 80, 0.4, 0.9, 0.36, {"count": 9, "size": (0.03, 0.045), "colors": [(232, 120, 160), (244, 170, 190)]}),
         tuft(256, 80, 0.4, 0.9, 0.36, {"count": 9, "size": (0.028, 0.04), "colors": [(250, 246, 236), (246, 238, 214)]}),
         tuft(256, 80, 0.4, 0.92, 0.36, {"count": 7, "size": (0.028, 0.04), "colors": [(240, 206, 74), (250, 246, 236)]}),
         tuft(256, 80, 0.4, 0.92, 0.36, {"count": 8, "size": (0.03, 0.045), "colors": [(214, 104, 150), (250, 246, 236)]})]
sheet = Image.new("RGBA", (1024, 512), (0, 0, 0, 0))
for i, t in enumerate(tiles):
    sheet.paste(t, ((i % 4) * 256, (i // 4) * 256))
bleed(sheet).save(os.path.join(TEX, "ground_tuft_atlas.png"), optimize=True)

# ---------------------------------------------------------------- white paint (fences, trim, clapboard)
load("planks_white_diff.jpg")
recolor(load("planks_white_diff.jpg"), (236, 232, 224), sat=0.45, contrast=0.6).save(os.path.join(TEX, "paint_white_diff.jpg"), quality=90)

# ---------------------------------------------------------------- barn boards: deep weathered red
planks = np.asarray(load("planks_white_diff.jpg")).astype(np.float32) / 255.0
lum = planks.mean(-1, keepdims=True)
lum = (lum - lum.mean()) * 1.5 + 0.56
red = np.clip(lum * np.array([1.0, 0.38, 0.32], np.float32) * 0.9, 0, 1)
yy, xx = np.mgrid[0:red.shape[0], 0:red.shape[1]]
streak = ndimage.gaussian_filter(np.random.default_rng(4).random(red.shape[:2]), (60, 3))
streak = (streak - streak.min()) / (streak.max() - streak.min())
red *= (0.8 + 0.34 * streak)[..., None]                 # sun-faded vertical streaks
Image.fromarray((np.clip(red, 0, 1) * 255).astype(np.uint8)).save(os.path.join(TEX, "barn_planks_diff.jpg"), quality=90)

# ---------------------------------------------------------------- materials.json
mj_path = os.path.join(ART, "materials.json")
mj = json.load(open(mj_path))
drop = ("coat_B", "tail_hair", "tack_leather", "tack_pad", "tack_metal", "grass_blades", "shrub")
M = {m["name"]: m for m in mj["materials"] if m["name"] not in drop and not m["name"].startswith(("tree01", "tree02"))}


def mat(name, **kw):
    spec = {"name": name, "base": "", "normal": "", "metallicGloss": "", "occlusion": "", "color": [1, 1, 1],
            "smoothness": 0.1, "metallic": 0.0, "cull": "back", "alphaClip": 0.0, "instancing": False}
    spec.update(kw)
    M[name] = spec


mat("barn_red", base="Textures/barn_planks_diff.jpg", normal="Textures/planks_white_nor.jpg", color=[1, 1, 1], smoothness=0.12)
for nm, col in (("trim_white", [1.0, 1.0, 0.99]), ("fence_white", [1.0, 0.995, 0.98]), ("house_siding", [1.0, 0.995, 0.975])):
    mat(nm, base="Textures/paint_white_diff.jpg", normal="Textures/planks_white_nor.jpg", color=col, smoothness=0.22)
mat("roof_metal", base="Textures/corrugated_iron_diff.jpg", normal="Textures/corrugated_iron_nor.jpg",
    color=[1.0, 0.99, 0.97], smoothness=0.22, metallic=0.05)   # painted tin: a mirror-metal roof reflected near-black in Unity
mat("shutter_green", base="Textures/planks_white_diff.jpg", normal="Textures/planks_white_nor.jpg", color=[0.24, 0.44, 0.29], smoothness=0.3)
mat("glass", color=[0.22, 0.30, 0.38], smoothness=0.85)
mat("door_dark", color=[0.17, 0.13, 0.10], smoothness=0.1)
mat("leaf_cards", base="Textures/foliage_leaf_atlas.png", cull="off", alphaClip=0.38, instancing=True, smoothness=0.12)
mat("bloom_cards", base="Textures/foliage_bloom_atlas.png", cull="off", alphaClip=0.38, instancing=True, smoothness=0.1)
mat("canopy_core", color=[0.06, 0.11, 0.035], smoothness=0.0, instancing=True)
mat("bark", base="Textures/tree02_bark_diff.jpg", normal="Textures/tree02_bark_nor.jpg", color=[1.0, 0.9, 0.78], instancing=True)
mat("ground_tufts", base="Textures/ground_tuft_atlas.png", cull="off", alphaClip=0.3, instancing=True, smoothness=0.0)
mj["materials"] = list(M.values())
mj["terrain"] = [
    {"key": "grass", "base": "Textures/terrain_grass_matte.png", "normal": "Textures/terrain_grass_nor.jpg", "tile": 3.4},
    {"key": "path", "base": "Textures/terrain_path_matte.png", "normal": "Textures/terrain_path_nor.jpg", "tile": 3.0},
    {"key": "dry", "base": "Textures/terrain_dry_matte.png", "normal": "Textures/terrain_grass_nor.jpg", "tile": 5.3},
]
json.dump(mj, open(mj_path, "w"), indent=1)
print("materials", len(mj["materials"]))
