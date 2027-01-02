"""Makes rich, clean copies of the scenery's photo textures for the bright style prototype (B441).

Since B449 step 5 every copy is first repainted as flat, crisp-edged dabs (see painted()), after the user found
that the style "just changes colors". The notes below are the earlier history and still hold for sharpness.

History, from the user's judgments: brushed copies were "too blurry" (twice), and ground drawn fresh from flat
color and sharp strokes was "too basic/bland". So this version keeps every bit of the photo's detail and sharpness
and changes only what makes it look gritty and dull:

  speckle   single-pixel noise is removed with the smallest median (3 x 3); blades, pebbles, plank gaps and
            brick joints all stay;
  edges     sharpened, so the detail reads crisper than the source, never softer;
  color     richer (more saturation) with a little more local contrast.

Every copy keeps its layout and tiling, and (except grass, path and sand ground, see the TONE values) its average color, so it
drops onto the same models and ground. Alpha is
copied untouched: the ground textures carry their smoothness there and it must stay low (see B189).

Copies go to Assets/Style/Resources/Style/Tex/ under the same file name; Style.StyleLook swaps them in by name
while the style is on. Sources are the project's own textures (licenses as listed in THIRD_PARTY_NOTICES.md).

Run from unity/:  python3 -I Tools/style/paint_textures.py Assets Assets/Style/Resources/Style/Tex
"""
import math
import os
import sys
import numpy as np
from PIL import Image, ImageFilter

SIZE = 1024

# Grass ground is also made lighter and greener: bare ground past the reach of the grass blades (far hills) was a
# dull dark olive next to the bright blades near the camera.
# Lifted (second pass): bare ground past the reach of the drawn blades was much darker than the blades.
GRASS_TONE = (1.04, 1.29, 1.20)
# Paths and sand are made lighter and warmer: a clean sandy track instead of dark brown dirt.
# Measured Dec 24 (new-style stills): path texture (225,175,107) rendered orange (181,152,68); beach (209,180,121)
# rendered pale lemon (213,214,172). These aim at a warm tan path (about 176,136,92 rendered) and a warm beige beach
# (about 226,206,160 rendered), from the texture-to-render ratio.
PATH_TONE = (0.96, 0.825, 0.86)     # texture mean about (212,160,128)
SAND_TONE = (0.96, 0.86, 0.72)      # desert sand, texture mean about (213,164,96)
BEACH_TONE = (0.90, 0.74, 0.62)     # beach, texture mean about (195,148,99): brighter clipped to pale lemon
# Rock leans a warm lilac, like the painted cliffs of the reference games, instead of gray-olive.
ROCK_TONE = (1.10, 0.98, 1.10)

# file (under Assets/), median radius (0 = none), sharpen percent, saturation gain, local contrast gain
JOBS = [
    ("Ranch/Art/Textures/terrain_grass_matte.png", 1, 120, 0.85, 1.10),
    ("Ranch/Art/Textures/terrain_dry_matte.png", 1, 120, 0.85, 1.10),
    # the two dirt pictures (terrain_path_matte, world_path_diff) are made by packed_dirt.py (B2094), not painted here
    ("World/Art/Textures/world_grass_diff.png", 1, 120, 0.85, 1.10),
    ("World/Art/Textures/world_meadow_diff.png", 1, 120, 0.85, 1.10),
    ("World/Art/Textures/world_forest_diff.png", 1, 120, 1.25, 1.10),
    ("World/Art/Textures/world_field_diff.png", 1, 120, 1.20, 1.10),
    ("World/Art/Textures/world_sand_diff.png", 1, 120, 1.18, 1.10),
    ("World/Art/Textures/world_beach_diff.png", 1, 120, 1.18, 1.10),
    ("World/Art/Textures/world_rock_diff.png", 1, 130, 1.10, 1.10),
    ("World/Art/Textures/world_redrock_diff.png", 1, 130, 1.05, 1.10),   # Red Rock Canyon (world thread, Dec 23)
    ("Ranch/Art/Textures/barn_planks_diff.jpg", 1, 140, 1.25, 1.12),
    ("Ranch/Art/Textures/paint_white_diff.jpg", 1, 130, 1.0, 1.10),
    ("Ranch/Art/Textures/planks_white_diff.jpg", 1, 130, 1.05, 1.10),
    ("Ranch/Art/Textures/planks_weathered_diff.jpg", 1, 140, 1.18, 1.12),
    ("Ranch/Art/Textures/roof_slates_diff.jpg", 1, 140, 1.18, 1.12),
    ("Ranch/Art/Textures/corrugated_iron_diff.jpg", 1, 130, 1.12, 1.10),
    ("Ranch/Art/Textures/red_brick_diff.jpg", 1, 140, 1.20, 1.12),
    ("Ranch/Art/Textures/stone_base_diff.jpg", 1, 130, 1.10, 1.10),
    ("Ranch/Art/Textures/hay_diff.jpg", 1, 130, 1.18, 1.10),
    ("World/Art/Textures/Town/town_siding_diff.jpg", 1, 130, 1.10, 1.10),
    ("World/Art/Textures/Town/town_brick_diff.jpg", 1, 140, 1.06, 1.08),   # B2054: 1.20 read toy orange
    ("World/Art/Textures/Town/town_cobble_diff.jpg", 1, 130, 1.10, 1.10),
    ("World/Art/Textures/Town/town_roof_slate_diff.jpg", 1, 140, 1.18, 1.12),
    ("World/Art/Textures/Town/town_stone_diff.jpg", 1, 130, 1.00, 1.08),
    ("World/Art/Textures/Town/town_plaster_diff.jpg", 1, 130, 1.06, 1.10),
    # B449 second pass: the surfaces that still looked photographic (worn barn and house, bark, city)
    ("Ranch/Art/Textures/barn_red_worn_diff.jpg", 1, 130, 1.25, 1.10),
    ("Ranch/Art/Textures/boards_grey_diff.jpg", 1, 130, 1.10, 1.10),
    ("Ranch/Art/Textures/fence_worn_diff.jpg", 1, 130, 1.05, 1.10),
    ("Ranch/Art/Textures/roof_rust_diff.jpg", 1, 130, 1.15, 1.10),
    ("Ranch/Art/Textures/roof_slate_worn_diff.jpg", 1, 130, 1.15, 1.10),
    ("Ranch/Art/Textures/shutter_worn_diff.jpg", 1, 130, 1.15, 1.10),
    ("Ranch/Art/Textures/siding_worn_diff.jpg", 1, 130, 1.05, 1.10),
    ("Ranch/Art/Textures/trim_worn_diff.jpg", 1, 130, 1.05, 1.10),
    ("Ranch/Art/Textures/tree02_bark_diff.jpg", 1, 130, 1.20, 1.10),
    ("Ranch/Art/Textures/garden_soil_diff.jpg", 1, 130, 1.15, 1.10),
    ("World/Art/Textures/world_snow_diff.png", 1, 130, 1.00, 1.10),
    ("World/Art/Textures/Town/town_roof_clay_diff.jpg", 1, 130, 1.20, 1.10),
    ("World/Art/Textures/Town/town_timber_diff.jpg", 1, 130, 1.15, 1.10),
    ("World/Art/Textures/Town/town_wood_diff.jpg", 1, 130, 1.15, 1.10),
    ("World/Art/Textures/Town/city_asphalt_diff.jpg", 1, 130, 1.00, 1.10),
    ("World/Art/Textures/Town/city_concrete_diff.jpg", 1, 130, 1.00, 1.10),
    ("World/Art/Textures/Town/city_pave_diff.jpg", 1, 130, 1.05, 1.10),
    ("World/Art/Textures/Town/red_sandstone_diff.jpg", 1, 130, 1.08, 1.10),   # red cliffs, arch, spires, bluffs (B1984)
    ("World/Art/Textures/Town/modular_fort_01_plaster_diff.jpg", 1, 130, 1.06, 1.10),
    ("World/Art/Textures/Town/modular_fort_01_trim_diff.jpg", 1, 130, 1.10, 1.10),
    ("World/Art/Textures/Town/modular_fort_01_wall_diff.jpg", 1, 130, 1.10, 1.10),
]


def load(path):
    im = Image.open(path)
    alpha = im.getchannel("A") if im.mode == "RGBA" else None
    rgb = im.convert("RGB")
    if rgb.size != (SIZE, SIZE):
        rgb = rgb.resize((SIZE, SIZE), Image.LANCZOS)
        if alpha is not None:
            alpha = alpha.resize((SIZE, SIZE), Image.LANCZOS)
    return rgb, alpha


def wrapped(im, pad, fn):
    """Runs a filter on a tileable picture: wrap a border around it, filter, cut the border off again."""
    a = np.pad(np.asarray(im), ((pad, pad), (pad, pad), (0, 0)), mode="wrap")
    out = fn(Image.fromarray(a, "RGB"))
    return out.crop((pad, pad, pad + im.size[0], pad + im.size[1]))


def saturate(a, gain):
    g = a @ np.array([0.299, 0.587, 0.114], np.float32)
    return g[..., None] + (a - g[..., None]) * gain


def keep_off_white(a):
    """Keeps a bright copy clear of white (a, 0..255 floats, RGB): phones with HDR off (3 GB tier) clip anything
    near white, which turned white walls into flat white and the grass ground into flat lime. First the whole
    picture is scaled down, hue and contrast kept, until no channel's average is over OFF_WHITE_MEAN; then
    highlights above OFF_WHITE_KNEE roll off smoothly toward OFF_WHITE_TOP (scaled on the brightest channel, so
    the hue of a highlight stays)."""
    a = np.asarray(a, np.float32)
    top = a.reshape(-1, 3).mean(0).max()
    if top > OFF_WHITE_MEAN:
        a = a * (OFF_WHITE_MEAN / top)
    m = np.maximum(a.max(axis=-1, keepdims=True), 1e-3)
    k, span = OFF_WHITE_KNEE, OFF_WHITE_TOP - OFF_WHITE_KNEE
    rolled = np.where(m > k, k + span * (1 - np.exp(-(m - k) / span)), m)
    return np.clip(a * (rolled / m), 0, 255)


# Copies that came out near white (measured Dec 24, 2026) and go through keep_off_white() where they are written.
OFF_WHITE = {"town_siding_diff.jpg", "paint_white_diff.jpg", "city_facade_tile.jpg", "city_facade_concrete.jpg",
             "world_grass_diff.png", "terrain_grass_matte.png", "world_meadow_diff.png", "terrain_dry_matte.png"}
OFF_WHITE_MEAN, OFF_WHITE_KNEE, OFF_WHITE_TOP = 208.0, 200.0, 236.0

# Summer grass ground, set to the color of the grass tufts that grow on it. Builds 3729 and 3743 (style-lane,
# style-hills): the ground drew pale mint (165,207,133) and the tufts (116,174,78), so a mint ribbon ran along every
# lane edge and every field past the tufts' reach was mint beside dark green. The ground draws about 1.18 times its
# picture, so the picture averages the tufts' color divided by that.
TUFT_TONE = {"terrain_grass_matte.png": (102, 152, 68), "terrain_dry_matte.png": (104, 152, 68),
             "world_grass_diff.png": (102, 152, 68), "world_meadow_diff.png": (104, 151, 66)}


# Summer: the seasons tint the tufts drier (Rider/Scripts/Seasons.cs, 1.1, 0.98, 0.68 against spring's 1.02, 1.12,
# 0.84), so the summer grass ground is the everyday copy times the same change. StyleLook.Painted loads these by the
# season picture's own name (ranch_grass_summer and so on).
SUMMER_TUFTS = (1.1 / 1.02, 0.98 / 1.12, 0.68 / 0.84)
SUMMER_COPY = {"ranch_grass_summer.png": "terrain_grass_matte.png", "ranch_dry_summer.png": "terrain_dry_matte.png",
               "world_grass_summer.png": "world_grass_diff.png", "world_meadow_summer.png": "world_meadow_diff.png"}


def summer_ground(out_dir):
    made = []
    for dst, src in SUMMER_COPY.items():
        im = Image.open(os.path.join(out_dir, src))
        alpha = im.getchannel("A") if im.mode == "RGBA" else None
        a = np.asarray(im.convert("RGB"), np.float32) * np.array(SUMMER_TUFTS, np.float32)
        res = Image.fromarray(np.clip(a + 0.5, 0, 255).astype(np.uint8), "RGB")
        if alpha is not None:
            res.putalpha(alpha)
        res.save(os.path.join(out_dir, dst))
        made.append(dst)
    return made


def to_tuft_tone(a, name):
    """a: 0..1 floats, RGB. Scales each channel so the picture's average is the tuft tone; the painting is kept."""
    if name not in TUFT_TONE:
        return a
    return np.clip(a * (np.array(TUFT_TONE[name], np.float32) / 255 / np.maximum(a.reshape(-1, 3).mean(0), 1e-4)), 0, 1)


def finish(a, mean_before, alpha, dst):
    """Puts the average color back where the source had it (seasons and far-ground colors are tuned to it)."""
    a = np.clip(a, 0, 1)
    a = np.clip(a * (mean_before / np.maximum(a.reshape(-1, 3).mean(0), 1e-4)), 0, 1)
    name = os.path.basename(dst)
    if name in OFF_WHITE and name not in FACADES:          # city fronts are lifted after this; see city_facades()
        a = keep_off_white(a * 255) / 255
    a = to_tuft_tone(a, name)
    res = Image.fromarray((a * 255 + 0.5).astype(np.uint8), "RGB")
    os.makedirs(os.path.dirname(dst), exist_ok=True)
    if alpha is not None:
        res.putalpha(alpha)
        res.save(dst)
    else:
        res.save(dst, quality=92)
    return dst


def painted(rgb, r, keep):
    """Repaints a tileable photo as flat, crisp-edged dabs of color (B449 step 5), the way the two reference
    games paint their surfaces: each pixel takes the average of whichever neighboring square (of four) is the
    most even, so areas go flat while the borders between them stay sharp. Nothing is blurred across an edge.
    `keep` is how much of the photo's fine detail is laid back over the dabs."""
    def box(x, n):
        """Average over an n x n square around each pixel, wrapping at the borders (the pictures tile)."""
        for axis in (0, 1):
            pad = [(0, 0)] * x.ndim
            pad[axis] = (n // 2 + 1, n - n // 2 - 1)
            c = np.cumsum(np.pad(x, pad, mode="wrap"), axis=axis, dtype=np.float64)
            x = ((np.take(c, range(n, c.shape[axis]), axis=axis) - np.take(c, range(0, c.shape[axis] - n), axis=axis)) / n).astype(np.float32)
        return x

    a = np.asarray(rgb, np.float32) / 255.0
    lum = a @ np.array([0.299, 0.587, 0.114], np.float32)
    n = r + 1
    mean = box(a, n)
    m1 = box(lum, n)
    var = box(lum * lum, n) - m1 * m1
    h = r // 2
    best, out = None, None
    for dy, dx in ((-h, -h), (-h, h), (h, -h), (h, h)):
        v = np.roll(var, (dy, dx), (0, 1))
        m = np.roll(mean, (dy, dx), (0, 1))
        if best is None:
            best, out = v, m.copy()
        else:
            pick = v < best
            out[pick] = m[pick]
            best = np.minimum(best, v)
    out = out + (a - mean) * keep
    return Image.fromarray((np.clip(out, 0, 1) * 255 + 0.5).astype(np.uint8), "RGB")


def rich(path, out_dir, r, sharpen, sat, contrast):
    rgb, alpha = load(path)
    src = np.asarray(rgb, np.float32) / 255.0
    mean_before = src.reshape(-1, 3).mean(0)

    def clean(im):
        if r > 0:
            im = im.filter(ImageFilter.MedianFilter(2 * r + 1))
        return im.filter(ImageFilter.UnsharpMask(radius=1.6, percent=sharpen, threshold=1))

    name = os.path.basename(path)
    ground = name.startswith(("terrain_", "world_"))
    # Ground is painted in broad dabs; walls, roofs and planks in finer ones so boards and bricks stay readable.
    masonry = any(k in name for k in ("brick", "cobble", "stone"))
    # bricks, cobbles and stone in bigger, flatter dabs, so each brick and stone reads as one painted shape
    rgb = painted(painted(rgb, 14 if ground or "bark" in name else 11 if masonry else 8, 0.0), 5 if ground or masonry else 3, 0.0)
    rgb = Image.blend(rgb, load(path)[0], 0.16 if ground else 0.12 if masonry else 0.22)
    if "worn" in name or "rust" in name or "bark" in name:
        # Weathered surfaces: take out most of the big dark stains, so the wall reads as painted boards with a
        # little wear instead of a grimy photo.
        w = np.asarray(rgb, np.float32)
        low = np.asarray(wrapped(rgb, 96, lambda im: im.filter(ImageFilter.GaussianBlur(40))), np.float32)
        w = w - (low - low.reshape(-1, 3).mean(0)) * 0.65
        if "bark" in name:
            # Bark: big simple strokes in one warm brown, as the reference games draw trunks
            paint = np.array([112, 80, 54], np.float32)          # warm mid brown
            w = paint + (w - np.median(w.reshape(-1, 3), axis=0)) * 0.42
        else:
            # and pull the peeled patches halfway back to the paint color: wear stays readable, grime goes
            paint = np.median(w.reshape(-1, 3), axis=0)
            w = paint + (w - paint) * (0.32 if "barn_red" in name else 0.28 if any(k in name for k in ("siding", "fence", "trim", "shutter")) else 0.5)
        rgb = Image.fromarray(np.clip(w, 0, 255).astype(np.uint8), "RGB")
    if "bark" in name:
        # Bark drawn from scratch, as the reference games draw trunks: a smooth warm brown with long upright
        # strokes in a darker and a lighter brown. Drawn at twice the size and scaled down so stroke edges are
        # soft (drawn at size, the hard-edged slabs read as blocky up close), with many thinner, tapered strokes
        # over a soft upright grain. Tiles in both directions.
        import random
        rnd = random.Random(7)
        n = rgb.size[0]
        S = 2
        N = n * S
        base = np.full((N, N, 3), (112, 80, 54), np.float32)
        grain = np.asarray(wrapped(Image.fromarray((np.random.RandomState(8).rand(N // 64, N // 8) * 255).astype(np.uint8), "L")
                                   .resize((N, N), Image.BICUBIC).convert("RGB"), 32, lambda im: im.filter(ImageFilter.GaussianBlur(6))),
                           np.float32)[..., 0] / 255.0 - 0.5
        base += grain[..., None] * np.array([12, 9, 6], np.float32)
        im3 = Image.fromarray(np.clip(np.tile(base, (3, 3, 1)), 0, 255).astype(np.uint8), "RGB")
        from PIL import ImageDraw
        dr = ImageDraw.Draw(im3)
        for _ in range(210):
            x, y = rnd.uniform(0, N), rnd.uniform(0, N)
            ln, wd = N * rnd.uniform(0.10, 0.32), N * rnd.uniform(0.005, 0.012)
            col = rnd.choice([(84, 58, 40), (92, 64, 44), (98, 70, 48), (134, 100, 68), (126, 92, 62)])
            lean = N * rnd.uniform(-0.010, 0.010)
            for ox in (0, N, 2 * N):
                for oy in (0, N, 2 * N):
                    # a long lens: pointed at both ends, widest a third of the way down
                    dr.polygon([(x + ox, y + oy), (x + ox + wd, y + oy + ln * 0.33), (x + ox + lean + wd * 0.4, y + oy + ln * 0.8),
                                (x + ox + lean, y + oy + ln), (x + ox + lean - wd * 0.4, y + oy + ln * 0.8),
                                (x + ox - wd, y + oy + ln * 0.33)], fill=col)
        im3 = im3.filter(ImageFilter.GaussianBlur(0.5 * S))
        rgb = im3.resize((n * 3, n * 3), Image.LANCZOS).crop((n, n, 2 * n, 2 * n))
    if "slate_worn" in name:
        # the old roof: moss and dark stains out, an even warm gray, each slate still readable
        w = np.asarray(rgb, np.float32)
        g = w @ np.array([0.299, 0.587, 0.114], np.float32)
        w = g[..., None] + (w - g[..., None]) * 0.25
        w = w * np.array([1.06, 1.0, 0.96], np.float32)
        rgb = Image.fromarray(np.clip(w, 0, 255).astype(np.uint8), "RGB")
    if "asphalt" in name or "city_concrete" in name or "city_pave" in name:
        # city ground: an even painted surface, cracks and stains kept only as a hint
        w = np.asarray(rgb, np.float32)
        paint = np.median(w.reshape(-1, 3), axis=0)
        # B2054: the city paving keeps most of its slab joints and slab-to-slab shade (at 0.45 it read as one flat sheet)
        rgb = Image.fromarray(np.clip(paint + (w - paint) * (0.8 if "city_pave" in name else 0.45), 0, 255).astype(np.uint8), "RGB")
    if "rock" in name:
        # Rocks as the reference games paint them: a few broad flat planes in soft pink-lilac stone colors with
        # crisp borders, light planes and shade planes, and only a hint of the photo's cracks.
        g = np.asarray(rgb.convert("L").convert("RGB"), np.float32)[..., 0]
        broad = np.asarray(wrapped(rgb.convert("L").convert("RGB"), 96, lambda im: im.filter(ImageFilter.GaussianBlur(26))), np.float32)[..., 0]
        mid = np.asarray(wrapped(rgb.convert("L").convert("RGB"), 32, lambda im: im.filter(ImageFilter.GaussianBlur(7))), np.float32)[..., 0]
        v = (broad - broad.mean()) / (broad.std() + 1e-3) * 0.8 + (mid - mid.mean()) / (mid.std() + 1e-3) * 0.2
        lo, hi = np.percentile(v, 4), np.percentile(v, 96)
        v = np.clip((v - lo) / (hi - lo + 1e-4), 0, 0.999)
        tones = np.array([(132, 112, 118), (160, 138, 142), (186, 166, 164), (206, 190, 184)], np.float32)
        if "redrock" in name:                                      # Red Rock Canyon keeps its warm terracotta
            tones = np.array([(150, 70, 47), (174, 90, 60), (190, 106, 72), (202, 122, 85)], np.float32)
        flat = tones[(v * 4).astype(int)]
        smooth = tones[0] + (tones[3] - tones[0]) * v[..., None]
        w = flat * 0.7 + smooth * 0.3
        crack = (g - mid) / 255.0
        w = w * (1.0 + np.clip(crack, -0.3, 0.2)[..., None] * 0.6)
        rgb = Image.fromarray(np.clip(w, 0, 255).astype(np.uint8), "RGB")
    if "plaster" in name:
        # B2054: plaster walls read as flat toy color: fine painted trowel grain (a few pixels, never tile-sized
        # patches, which show as a checker from the air) and faint upright weather streaks. Tiles both ways.
        rs = np.random.RandomState(54)
        n = rgb.size[0]
        def soft(cells_x, cells_y, blur):
            im = Image.fromarray((rs.rand(cells_y, cells_x) * 255).astype(np.uint8), "L").resize((n, n), Image.BICUBIC)
            return np.asarray(wrapped(im.convert("RGB"), 32, lambda q: q.filter(ImageFilter.GaussianBlur(blur))), np.float32)[..., 0] / 255.0 - 0.5
        grain = soft(n // 3, n // 3, 1.2) * 0.7 + soft(n // 12, n // 12, 3) * 0.3
        streak = soft(n // 10, 6, 2)
        w = np.asarray(rgb, np.float32) * (1.0 + grain[..., None] * 0.10 - np.clip(streak, 0, 1)[..., None] * 0.05)
        rgb = Image.fromarray(np.clip(w, 0, 255).astype(np.uint8), "RGB")
    out = wrapped(rgb, 16, clean)
    a = np.asarray(out, np.float32) / 255.0
    a = mean_before + (a - mean_before) * contrast
    a = saturate(a, sat)
    grass = any(k in name for k in ("terrain_grass", "terrain_dry", "world_grass", "world_meadow"))
    tone = (1.04, 0.98, 0.94) if "redrock" in name else ROCK_TONE if "_rock" in name else GRASS_TONE if grass else PATH_TONE if "_path" in name else BEACH_TONE if "beach" in name else SAND_TONE if "sand" in name else (1, 1, 1)
    target = np.clip(mean_before * np.array(tone, np.float32), 0, 1)
    if "bark" in name:
        target = np.array([100, 76, 56], np.float32) / 255.0      # trunks a warm mid brown, not gray-olive
    if "asphalt" in name:
        target = np.array([86, 87, 92], np.float32) / 255.0       # a mid gray street (112,116,126 rendered pale lilac in the town)
    if "slate_worn" in name:
        target = np.array([132, 124, 118], np.float32) / 255.0    # a lighter warm gray roof
    if "barn_red" in name:
        target = np.array([138, 50, 42], np.float32) / 255.0      # a clean, bright barn red, as the drawn games paint barns
    if "cobble" in name:
        target = target * 0.88                                     # the square's cobbles a little less glaring
    if "redrock" in name:
        target = np.array([178, 96, 66], np.float32) / 255.0      # warm terracotta canyon rock
    elif "rock" in name:
        target = np.array([168, 148, 150], np.float32) / 255.0    # soft pink-beige stone
    if "world_rock" in name:
        target = np.array([130, 118, 118], np.float32) / 255.0    # cliffs: at the boulders' tone they burned out to white in the sun
    if "world_redrock" in name or "world_rock" in name:
        mid_tone = a.mean((0, 1))                                  # quiet planes: strong ones covered tall cliffs in blotches
        a = mid_tone + (a - mid_tone) * (0.65 if "redrock" in name else 0.25)
    return finish(a, target, alpha, os.path.join(out_dir, name))


# Fall and winter ground (the seasons swap these in): painted the same way, in golden and straw tones, and saved
# as RGBA with a low alpha. The terrain shader reads a ground texture's alpha as shine, and a JPG has none of its
# own, which on a device left the fall and winter ground mirroring the sky to white.
SEASON_GROUND = {
    # Build 3743 (style-fall-lane): the bare fall ground drew (208,194,102) beside grass tufts at (163,147,81), a pale
    # lemon ribbon along both lane edges and on the far hills past the tufts. The ground is now the tufts' tone once
    # lit (about 1.2 times the picture), and the world's mustard ground comes down with it.
    "ranch_grass_fall": (142, 127, 70), "ranch_dry_fall": (145, 127, 73), "world_grass_fall": (150, 120, 58),
    "world_meadow_fall": (146, 118, 60),   # world ground is lit brighter than the ranch: (190,180,96) drew pale lemon
    "world_forest_fall": (104, 84, 50),
    "ranch_grass_winter": (188, 170, 116), "ranch_dry_winter": (190, 170, 118), "world_grass_winter": (192, 174, 120),
    "world_meadow_winter": (186, 170, 116), "world_forest_winter": (98, 82, 58),
}
SEASON_SHINE = 13          # the same low alpha as the summer ground


def litter(im, stem):
    """Fallen leaves drawn on the fall and winter ground: rust, orange and gold in fall (thick under the forest),
    a few dry brown ones in winter. Each leaf is drawn on every wrapped copy, so the tile still repeats cleanly."""
    import random
    from PIL import ImageDraw
    fall = stem.endswith("_fall")
    count = (520 if "forest" in stem else 240) if fall else (220 if "forest" in stem else 70)
    tones = [(170, 72, 26), (198, 110, 30), (200, 146, 44), (204, 168, 70), (132, 52, 24)] if fall else \
            [(128, 92, 58), (150, 112, 70), (108, 76, 50)]
    if fall and "forest" not in stem:
        # Open pasture has no trees over it (build 3748, style-fall-lane: the bare strip beside the lane, where no
        # tufts grow, showed as a bright ribbon of red and gold leaves against plain straw grass). A few leaves
        # blown in, each most of the way to the ground's own tone.
        count = 60
        g = SEASON_GROUND[stem]
        tones = [tuple(int(c * 0.4 + gc * 0.6) for c, gc in zip(t, g)) for t in tones]
    rng = random.Random(sum(map(ord, stem)))
    w, h = im.size
    d = ImageDraw.Draw(im)
    for _ in range(count):
        x, y = rng.uniform(0, w), rng.uniform(0, h)
        ln, wd, ang = rng.uniform(9, 17), rng.uniform(4.5, 8), rng.uniform(0, math.pi)
        col = rng.choice(tones)
        ca, sa = math.cos(ang), math.sin(ang)
        pts = [(ln, 0), (ln * 0.3, wd), (-ln * 0.7, wd * 0.6), (-ln, 0), (-ln * 0.7, -wd * 0.6), (ln * 0.3, -wd)]
        for ox in (-w, 0, w):
            for oy in (-h, 0, h):
                if not (-20 < x + ox < w + 20 and -20 < y + oy < h + 20):
                    continue
                d.polygon([(x + ox + px * ca - py * sa, y + oy + px * sa + py * ca) for px, py in pts], fill=col)
    return im


def soft_noise(size, cells, seed, blur):
    """Tileable soft noise in 0..1: random cells, enlarged and blurred with wrapped edges."""
    rng = np.random.default_rng(seed)
    small = (rng.random((cells, cells)) * 255).astype(np.uint8)
    big = Image.fromarray(small, "L").resize((size, size), Image.NEAREST).convert("RGB")
    out = np.asarray(wrapped(big, blur * 3, lambda im: im.filter(ImageFilter.GaussianBlur(blur))), np.float32)[..., 0]
    lo, hi = np.percentile(out, [2, 98])
    return np.clip((out - lo) / max(hi - lo, 1.0), 0, 1)


def snow(a, stem):
    """Winter ground under snow (user, Dec 23: white ground is fine if it clearly reads as snow): soft drifts in
    white with blue shade between them, the dry grass or forest floor showing through in patches, and straw
    tufts poking out of the snow on grass. Kept a little under pure white so it never burns out on a device."""
    import random
    from PIL import ImageDraw
    size = a.shape[0]
    forest = "forest" in stem
    seed = sum(map(ord, stem))
    drift = soft_noise(size, 5, seed, 70)                          # broad drifts: light crests, blue hollows
    fine = soft_noise(size, 24, seed + 1, 14)
    light, shade = np.array([228, 237, 250], np.float32), np.array([172, 198, 240], np.float32)   # bluer than they should read: the style's warm light and grade pull them back to white
    t = np.clip(drift * 0.85 + fine * 0.15, 0, 1)
    # two flat tones with a short soft edge between them, as the rest of the style is painted
    step = np.clip((t - 0.42) / 0.05, 0, 1)[..., None]
    white = shade + (light - shade) * step
    bare = soft_noise(size, 9, seed + 2, 30) * 0.75 + soft_noise(size, 40, seed + 3, 7) * 0.25
    cut = 0.24 if forest else 0.045                                # how much ground shows through
    show = np.clip((cut - bare) / 0.03, 0, 1)[..., None]
    out = white * (1 - show) + a.astype(np.float32) * 0.92 * show
    im = Image.fromarray(np.clip(out, 0, 255).astype(np.uint8), "RGB")
    if not forest:
        rng = random.Random(seed)
        d = ImageDraw.Draw(im)
        for _ in range(150):                                       # straw tufts standing out of the snow
            x, y = rng.uniform(0, size), rng.uniform(0, size)
            col = rng.choice([(176, 150, 96), (156, 130, 84), (196, 172, 116)])
            for _ in range(rng.randrange(3, 6)):
                dx, ln = rng.uniform(-7, 7), rng.uniform(8, 18)
                for ox in (-size, 0, size):
                    for oy in (-size, 0, size):
                        d.line((x + ox, y + oy, x + ox + dx, y + oy - ln), fill=col, width=2)
    return np.asarray(im, np.uint8)


def season_ground(assets, out_dir):
    made = []
    for stem, tone in SEASON_GROUND.items():
        if stem.endswith("_fall"):
            continue       # the fall ground lies under real leaves now: Tools/seasons/make_fall_ground.py writes both looks (B1984)
        src = os.path.join(assets, "Rider/Resources/Seasons", stem + ".png")
        if not os.path.exists(src):
            src = src[:-4] + ".jpg"
        if not os.path.exists(src):
            print("missing", src)
            continue
        rgb = Image.open(src).convert("RGB")
        rgb = rgb.filter(ImageFilter.MedianFilter(3)).filter(ImageFilter.UnsharpMask(radius=1.6, percent=120, threshold=1))
        a = np.asarray(wrapped(rgb, 48, lambda im: painted(im, 14, 0.30)), np.float32)
        mean = a.reshape(-1, 3).mean(0)
        a = mean + (a - mean) * 0.7 + (np.array(tone, np.float32) - mean)
        if stem.endswith("_fall"):
            # Build 3743 (style-fall-forest, style-fall-lane, 78%): the fall ground was one olive tone from edge to edge.
            # Now it has drifts: darker, browner ground where the grass has died back, patches that are still a
            # tired green, and paler straw, each fading softly into the next (hard patches read as camouflage and showed the tile repeating). The small painted strokes stay on top.
            seed = sum(map(ord, stem))
            t_ = np.array(tone, np.float32)
            # Small patches only (30 and more across the tile): five or eleven big drifts across it showed as a grid of
            # the same blobs when the tile repeats over a field (checked tiled 3 x 3).
            big, mid, fine = soft_noise(a.shape[0], 30, seed, 14), soft_noise(a.shape[0], 38, seed + 1, 12), soft_noise(a.shape[0], 72, seed + 2, 3)
            edge = (fine - 0.5) * 0.14                                      # ragged borders, not airbrushed blobs
            brown = np.clip((big + edge - 0.52) / 0.34, 0, 1)[..., None]
            green = np.clip((mid + edge - 0.58) / 0.30, 0, 1)[..., None] * (1 - brown)
            straw = np.clip((0.36 - mid - edge) / 0.30, 0, 1)[..., None] * (1 - brown)
            forest = "forest" in stem
            a = a + brown * (t_ * (0.74 if forest else 0.70) + np.array([10, -2, -6], np.float32) - t_) * 0.55 \
                  + green * ((np.array([96, 104, 52], np.float32) if forest else t_ * np.array([0.9, 1.0, 0.86], np.float32)) - t_) * 0.42 \
                  + straw * (t_ * 1.10 + np.array([8, 8, 14], np.float32) - t_) * 0.5
        a = np.clip(a, 0, 255).astype(np.uint8)
        a = np.asarray(litter(Image.fromarray(a, "RGB"), stem), np.uint8)
        if stem.endswith("_winter"):
            a = snow(a, stem)
        out = np.dstack([a, np.full(a.shape[:2], SEASON_SHINE, np.uint8)])
        dst = os.path.join(out_dir, stem + ".png")
        Image.fromarray(out, "RGBA").save(dst)
        made.append(dst)
    return made


def tundra_snow(out_dir):
    """The tundra's year-round snow (world_snow_diff): one even, cool white with the fine grain of settled snow and
    faint wind crust (B2092). It used to have hollows of a second, bluer tone; each was a yard or two wide and came back
    with every 6 m tile, so from above the snowfields read as a grid of camouflage blobs. The broad drifts are
    drawn by the terrain shader over tens of meters, which never repeats. Nothing in here is wider than a hand, and
    the tone stays where the builds have shown it reads white and does not burn out (sRGB about 182, 187, 197)."""
    dst = os.path.join(out_dir, "world_snow_diff.png")
    if not os.path.exists(dst):
        return []
    old = Image.open(dst)
    alpha = old.getchannel("A") if old.mode == "RGBA" else None
    size = old.size[0]
    fy, fx = np.fft.fftfreq(size)[:, None] * size, np.fft.fftfreq(size)[None, :] * size        # waves per tile

    def band(seed, low, high, stretch=1.0):
        """Tileable noise, mean 0 and spread 1, of `low` to `high` waves across the tile; stretch > 1 draws it out along x."""
        f = np.hypot(fx * stretch, fy)
        gain = np.exp(-(f / high) ** 2) * (1 - np.exp(-(f / low) ** 4))
        a = np.fft.ifft2(np.fft.fft2(np.random.default_rng(seed).standard_normal((size, size))) * gain).real
        return a / a.std()

    grain = band(921, 90, 300)                                      # crystals, 2 to 6 cm
    crust = band(922, 26, 70, 1.8)                                  # wind crust, a hand wide, drawn out a little
    lump = np.clip(0.55 * grain + 0.75 * crust, -2.4, 2.4)
    spark = np.clip(band(923, 200, 420) - 2.5, 0, 1) * 9            # a few crystals that catch the sun
    tone = np.array([182, 187, 197], np.float32)
    lift = np.array([3.4, 3.1, 2.4], np.float32)                    # hollows go a little blue, crests a little warm
    out = tone + lump[..., None] * lift + spark[..., None]
    im = Image.fromarray(np.clip(np.round(out), 0, 255).astype(np.uint8), "RGB")
    if alpha is not None:
        im.putalpha(alpha)
    im.save(dst, optimize=True)
    return [dst]


# City building fronts (wall with windows in one picture): painted like the rest, then lifted to the lighter,
# friendlier wall colors and clear blue glass of a drawn city. (gain, saturation) per front.
FACADES = {
    "city_facade_brick.jpg": ((1.10, 1.04, 1.00), 1.10),
    "city_facade_concrete.jpg": ((1.36, 1.30, 1.16), 1.25),      # warm cream
    "city_facade_tile.jpg": ((1.42, 1.32, 1.18), 1.30),          # soft sand
    "city_facade_glass.jpg": ((1.30, 1.62, 1.86), 1.15),         # clear sky-blue glass
}


def city_facades(assets, out_dir):
    made = []
    for name, (gain, sat) in FACADES.items():
        src = os.path.join(assets, "World/Art/Textures/Town", name)
        if not os.path.exists(src):
            print("missing", src)
            continue
        dst = rich(src, out_dir, 1, 130, 1.15, 1.10)
        a = np.asarray(Image.open(dst).convert("RGB"), np.float32) * np.array(gain, np.float32)
        gray = a.mean(axis=2, keepdims=True)
        a = gray + (a - gray) * sat
        if name in OFF_WHITE:
            a = keep_off_white(np.clip(a, 0, 255))
        Image.fromarray(np.clip(a, 0, 255).astype(np.uint8), "RGB").save(dst, quality=92)
        made.append(dst)
    return made


if __name__ == "__main__":
    assets, out_dir = sys.argv[-2], sys.argv[-1]
    for rel, r, sharpen, sat, contrast in JOBS:
        src = os.path.join(assets, rel)
        print("made ->", rich(src, out_dir, r, sharpen, sat, contrast) if os.path.exists(src) else "missing " + src)
    print("made ->", season_ground(assets, out_dir))
    print("made ->", summer_ground(out_dir))
    print("made ->", city_facades(assets, out_dir))
    print("made ->", tundra_snow(out_dir))
