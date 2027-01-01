"""Seasonal ground textures (backlog B270): fall and winter copies of the grass terrain layers.

  python3 -I make_season_ground.py <unity/Assets>

URP's terrain shader ignores TerrainLayer.diffuseRemapMax, so Rider.Seasons swaps a grass layer's diffuse map
for one of these in fall and winter. Each keeps the source's blades and soil; only the color moves: tawny,
drying grass in fall, snow over straw-tan grass in winter. Written as 1024 RGBA PNGs with alpha 13 of 255 into
Rider/Resources/Seasons, loaded only in those seasons: URP Terrain Lit reads a layer's smoothness from the diffuse
alpha, and an RGB JPEG imports with alpha 1 on iOS, which made the ground shine white like a mirror.
"""
import os, sys
import numpy as np
from PIL import Image

A = sys.argv[1]
OUT = os.path.join(A, 'Rider', 'Resources', 'Seasons'); os.makedirs(OUT, exist_ok=True)
SRC = {'ranch_grass': 'Ranch/Art/Textures/terrain_grass_matte.png', 'ranch_dry': 'Ranch/Art/Textures/terrain_dry_matte.png',
       'world_grass': 'World/Art/Textures/world_grass_diff.png', 'world_meadow': 'World/Art/Textures/world_meadow_diff.png',
       'world_forest': 'World/Art/Textures/world_forest_diff.png',
       'world_field': 'World/Art/Textures/world_field_diff.png'}       # the world's farm fields (B436: they stayed bare in winter)
# (target color the luminance is pushed toward, how far, brightness)
SEASON = {'summer': (np.array([1.06, 1.0, 0.62]), 0.36, 1.0),     # sun-dried, a touch golden (B270 polish)
          'fall': (np.array([1.16, 0.92, 0.5]), 0.68, 0.97), 'winter': (np.array([1.04, 0.9, 0.66]), 0.82, 0.93)}
SNOW = np.array([233, 238, 245]) / 255           # a little under white: devices without HDR burn white out
# Grass ground set to the grass that grows on it. Build 3729 (season-overlook, style-fall-lane-before): the bare summer
# and fall ground drew 15 to 25% lighter than the tufted grass, so a straight line showed where the tufts stop and the
# far fields were paler than the near ones. Measured tuft over ground, by channel; grass layers only (the forest
# floor and the crop fields carry few tufts). The frosty-morning copies follow (make_season_frost.py reads fall).
# The everyday (spring) pictures this script reads were darkened to their tufts the same way afterward (build 3743,
# world-ridge-lane and farm-over: bare world lawn drew 179,190,112 beside tufts at 126,152,76; ranch times 0.85, 0.87,
# 0.82, world times 0.75, 0.81, 0.74), so the figures here are what is left to do on top of them.
TO_TUFTS = {('summer', 'ranch_grass'): np.array([0.94, 0.97, 0.91]), ('fall', 'ranch_grass'): np.array([1.04, 0.98, 0.93]),
            ('summer', 'ranch_dry'): np.array([0.94, 0.97, 0.91]), ('fall', 'ranch_dry'): np.array([1.04, 0.98, 0.93]),
            ('summer', 'world_grass'): np.array([0.96, 0.96, 0.91]), ('fall', 'world_grass'): np.array([1.05, 0.98, 0.92]),
            ('summer', 'world_meadow'): np.array([1.07, 1.04, 1.01]), ('fall', 'world_meadow'): np.array([1.17, 1.05, 1.03])}


def tiling_noise(n, scale, seed):
    """Smooth noise that tiles (made in frequency space), 0..1."""
    r = np.random.default_rng(seed)
    f = np.fft.fftfreq(n)[:, None] ** 2 + np.fft.fftfreq(n)[None, :] ** 2
    spec = (r.normal(size=(n, n)) + 1j * r.normal(size=(n, n))) * np.exp(-f * (n / scale) ** 2)
    x = np.real(np.fft.ifft2(spec))
    return (x - x.min()) / (np.ptp(x) or 1)


for key, rel in SRC.items():
    a = np.asarray(Image.open(os.path.join(A, rel)).convert('RGB'), np.float32) / 255
    lum = (a * np.array([0.3, 0.59, 0.11])).sum(-1, keepdims=True)
    for s, (tgt, k, b) in SEASON.items():
        out = (a * (1 - k) + lum * tgt * k) * b
        if s == 'fall' and key != 'world_field':       # no fallen leaves out in the open crop fields
            # Fallen leaves (B270 polish): scattered gold, rust and brown leaves lying in the grass.
            n = a.shape[0]
            r = np.random.default_rng(sum(map(ord, key)) + 90)
            where = tiling_noise(n, 9, sum(map(ord, key)) + 91)
            blob = tiling_noise(n, 45, sum(map(ord, key)) + 92)          # leaf-sized soft blobs
            spots = (blob > 0.64 - 0.16 * where)[..., None]
            hue = (tiling_noise(n, 40, sum(map(ord, key)) + 93) * 2.99).astype(int)
            pal = np.array([[0.78, 0.5, 0.16], [0.62, 0.27, 0.12], [0.45, 0.3, 0.17]])
            leaf = pal[hue] * (0.75 + 0.5 * lum)
            out = np.where(spots, out * 0.3 + leaf * 0.7, out)
        if (s, key) in TO_TUFTS:
            out = out * TO_TUFTS[(s, key)]
        if s == 'winter':
            # Snow (B436): drifts over most of the ground, the ground's own relief showing as soft blue-gray
            # hollows, and dry straw breaking through in patches.
            n = a.shape[0]
            big = tiling_noise(n, 6, sum(map(ord, key)))
            fine = tiling_noise(n, 40, sum(map(ord, key)) + 7)
            m = np.clip((big * 0.75 + fine * 0.25 - 0.3) / 0.12, 0, 1)[..., None]
            relief = lum / max(1e-3, float(lum.mean()))
            snow = SNOW * (0.93 + 0.07 * np.clip(relief, 0, 1.6) / 1.6)   # little relief shading: fields stay bright
            snow = snow * (1 - 0.06 * (1 - m)) - np.array([0.03, 0.015, -0.01]) * (1 - np.clip(relief, 0, 1))
            out = out * (1 - m) + snow * m
        if s == 'fall' and key != 'world_field':
            continue             # written by make_fall_ground.py now, with real leaves (B1984)
        im = Image.fromarray((np.clip(out, 0, 1) * 255).astype(np.uint8))
        im.putalpha(13)          # URP Terrain Lit takes smoothness from the diffuse alpha: keep it matte
        im.save(os.path.join(OUT, f'{key}_{s}.png'))

# The ranch's dirt paths in winter (B436): mostly bare, trodden dirt, with old snow lying in patches and along
# the edges, so the snowy grass beside a path doesn't end in a hard white line. Winter only (no fall copy).
a = np.asarray(Image.open(os.path.join(A, 'Ranch/Art/Textures/terrain_path_matte.png')).convert('RGB'), np.float32) / 255
n = a.shape[0]
# B1984: the patches were smooth white blobs with a hard rim (build 3708). A wider fade, a ragged fine edge, and
# snow that never quite covers the dirt: trodden slush, not paint.
# Build 3748: the patches came back in rows with every tile, like stepping stones up the lane. The snow is now a fine
# dusting in the hollows, the same all over, with only a hint of broader drifts.
cov = tiling_noise(n, 44, 401) * 0.42 + tiling_noise(n, 110, 404) * 0.46 + tiling_noise(n, 9, 402) * 0.12
cov = (cov - cov.mean()) / cov.std() * 0.15 + 0.50
m = (np.clip((cov - 0.45) / 0.36, 0, 1) ** 1.3 * 0.64)[..., None]
grain = tiling_noise(n, 160, 403)[..., None]                       # crusty grain, so the patches don't read as flat stone
lum = (a * np.array([0.3, 0.59, 0.11])).sum(-1, keepdims=True)
dirt = (a * 0.55 + lum * np.array([1.0, 0.92, 0.8]) * 0.45) * 0.86 * (1 - 0.2 * m)   # dull, dry weeds, damp dirt by the snow
old = SNOW * (0.9 + 0.06 * np.clip(lum / max(1e-3, float(lum.mean())), 0, 1.5) / 1.5 + 0.06 * grain)   # packed old snow, barely grayer than the fields
# The ranch tints its path layer to a dry tan (diffuseRemapMax in RanchSceneBuilder, B789). That tint would turn
# the snow patches tan too, so Seasons sets it to white in winter and the tint is baked into the dirt here instead.
RANCH_PATH_REMAP = np.array([0.56, 0.46, 0.36])
dirt = dirt * RANCH_PATH_REMAP / 0.86
dirt = dirt * 0.62 + dirt.mean(-1, keepdims=True) * 0.38 * np.array([1.06, 1.0, 0.93])   # frozen dirt is grayer than dry dirt
im = Image.fromarray((np.clip(dirt * (1 - m) + old * m, 0, 1) * 255).astype(np.uint8))
im.putalpha(13)
im.save(os.path.join(OUT, 'ranch_path_winter.png'))

# Roofs in winter (B436): snow lying over most of each roof, the slates or tin showing through in thinner, wind-
# scoured patches. Loaded only in winter by Rider.Seasons, by material name (roof_slate, roof_metal, ...).
ROOFS = {'roof_slate': 'roof_slates_diff.jpg', 'roof_metal': 'corrugated_iron_diff.jpg',
         'roof_rust': 'roof_rust_diff.jpg', 'roof_slate_worn': 'roof_slate_worn_diff.jpg'}
for i, (key, f) in enumerate(ROOFS.items()):
    a = np.asarray(Image.open(os.path.join(A, 'Ranch/Art/Textures', f)).convert('RGB').resize((1024, 1024)), np.float32) / 255
    n = a.shape[0]
    cover = tiling_noise(n, 5, 500 + i) * 0.65 + tiling_noise(n, 30, 510 + i) * 0.35
    m = np.clip((cover - 0.3) / 0.1, 0, 1)[..., None]
    lum = (a * np.array([0.3, 0.59, 0.11])).sum(-1, keepdims=True)
    relief = np.clip(lum / max(1e-3, float(lum.mean())), 0, 1.6) / 1.6
    snow = SNOW * (0.88 + 0.12 * relief)                         # the roof's own ridges shade the snow a little
    out = a * (1 - m) * 0.85 + snow * m
    Image.fromarray((np.clip(out, 0, 1) * 255).astype(np.uint8)).save(os.path.join(OUT, f'{key}_winter.png'))

# Ground-cover cards (GrassLawn, GrassTall, Wildflowers share ground_tuft_atlas: grass tiles 0-3 on the top row,
# flower tiles 4-7 below). Fall: tawny grass, faded seed-head flowers. Winter: straw-tan grass, and the flower
# tiles become dry tall grass (copies of tiles 2, 3, 0, 3), so nothing blooms. Kept RGBA for the alpha cut.
src = Image.open(os.path.join(A, 'Ranch/Art/Textures/ground_tuft_atlas.png')).convert('RGBA')
a = np.asarray(src, np.float32) / 255
H, W = a.shape[:2]; th, tw = H // 2, W // 4
TUFT = {'fall': (np.array([1.18, 0.9, 0.48]), 0.74, 0.98), 'winter': (np.array([1.06, 0.9, 0.64]), 0.9, 0.95)}
for s, (tgt, k, b) in TUFT.items():
    t = a.copy()
    if s == 'winter':
        for i, j in enumerate((2, 3, 0, 3)):
            t[th:, i * tw:(i + 1) * tw] = a[:th, j * tw:(j + 1) * tw]
    rgb = t[..., :3]
    lum = (rgb * np.array([0.3, 0.59, 0.11])).sum(-1, keepdims=True)
    if s == 'fall':
        # Petals go papery: pull their brightness down toward the stalks.
        lum = np.minimum(lum, 0.55)
    t[..., :3] = np.clip((rgb * (1 - k) + lum * tgt * k) * b, 0, 1)
    if s == 'winter':
        # Snow (B436): the grass stands half as tall, only dry stalk tips coming up out of the drifts (the top
        # of each tile is cut away), and the snow banks white around the base of each tuft.
        v = (np.arange(H) % th / th)[:, None]                      # 0 at a tile's top, 1 at its ground line
        t[..., 3] *= np.clip((v - 0.42) / 0.08, 0, 1)
        edge = 0.62 + 0.07 * np.sin(np.arange(W) / W * 2 * np.pi * 36)[None, :] + 0.04 * np.sin(np.arange(W) / W * 2 * np.pi * 91)[None, :]
        w = np.clip((v - edge) / 0.06, 0, 1)[..., None]            # snow sits most of the way up each clump
        # The base of each clump breaks up into holes toward the ground line, so where clumps overhang a path the
        # ground shows through instead of a solid white wall (the step-shaped snow edge, B436).
        depth = np.clip((v - edge) / (1 - edge), 0, 1)
        holes = tiling_noise(max(H, W), max(H, W) / 10, 436)[:H, :W] < depth * 1.15   # soft blobs, big enough to survive the mips
        t[..., 3] = np.where(holes, 0, t[..., 3])
        # (Tried snow at 65% strength to soften the white strip where tufts meet a dirt path: the fields then
        # read as tan grass again, run 51432126909. Full snow reads as a snowfield; the strip stays.)
        t[..., :3] = t[..., :3] * (1 - w) + SNOW * w
        clear = t[..., 3] < 0.5
        t[clear, :3] = t[~clear, :3].mean(0)
    Image.fromarray((t * 255).astype(np.uint8), 'RGBA').save(os.path.join(OUT, f'ground_tuft_{s}_atlas.png'), optimize=True)

# Winter leaves (B436): the world's autumn leaf atlas, thinned (more than half the leaves gone), dead brown, with
# snow lying on what is left.
src = Image.open(os.path.join(A, 'World/Art/Textures/world_leaf_autumn_atlas.png')).convert('RGBA')
a = np.asarray(src, np.float32) / 255
n = a.shape[0]
lum = (a[..., :3] * np.array([0.3, 0.59, 0.11])).sum(-1, keepdims=True)
brown = np.clip(lum * np.array([0.7, 0.53, 0.4]) * 0.72, 0, 1)   # dark: sunlit leaf cards read much lighter
gone = tiling_noise(n, 48, 11) > 0.47
dust = np.clip((tiling_noise(n, 70, 23) * 0.6 + lum[..., 0] * 0.55 - 0.72) / 0.03, 0, 1)[..., None]
a[..., :3] = brown * (1 - dust) + SNOW * dust
a[..., 3] = np.where(gone, 0, a[..., 3])
# Clear pixels take the leaves' mean brown: far trees are drawn from small mips, where clear pixels' color
# blends in (the source's clear pixels are pale, which made far trees look white, like blossom).
solid = a[..., 3] > 0.5
a[~solid, :3] = brown[solid].mean(0)
# After this, run bare_trees.py and ../style/real_snow.py: they replace the winter leaves, tufts and lawns written here (B1984).
Image.fromarray((a * 255).astype(np.uint8), 'RGBA').save(os.path.join(OUT, 'leaf_winter_atlas.png'))

# Spring leaves (B437): the green leaf atlas with blossom, so spring reads from the normal camera. Clusters of small
# white and pale pink flowers over about a sixth of the leaves, in clumps (some boughs flower, most don't).
src = Image.open(os.path.join(A, 'Ranch/Art/Textures/foliage_leaf_atlas.png')).convert('RGBA')
a = np.asarray(src, np.float32) / 255
n = max(a.shape[:2])
H, W = a.shape[:2]
bough = tiling_noise(n, 5, 31)[:H, :W]                          # which boughs flower
petal = tiling_noise(n, 90, 32)[:H, :W]                         # petal-sized dots
pink = tiling_noise(n, 20, 33)[:H, :W, None]
bloom = np.clip((petal - (1.02 - 0.5 * np.clip((bough - 0.45) / 0.2, 0, 1))) / 0.03, 0, 1)[..., None]
flower = np.array([0.97, 0.95, 0.93]) * (1 - pink) + np.array([0.97, 0.8, 0.86]) * pink
solid = a[..., 3] > 0.5
green = a[solid, :3].mean(0)
a[..., :3] = a[..., :3] * (1 - bloom) + flower * bloom
a[~solid, :3] = green                                            # clear pixels stay leaf green (far mips)
Image.fromarray((a * 255).astype(np.uint8), 'RGBA').save(os.path.join(OUT, 'leaf_spring_atlas.png'))
print('bloom share', float(bloom[solid].mean()))
print('RESULT', len(os.listdir(OUT)))

# Bare rock in winter (B687: the tundra's far hills read flat gray, because their steep slopes kept the summer
# rock while everything round them turned white). Snow lies in the rock's hollows and on its ledges and the
# stone shows through on the knobs, a little darker and bluer for the wet. Winter only; other seasons keep the rock.
a = np.asarray(Image.open(os.path.join(A, 'World/Art/Textures/world_rock_diff.png')).convert('RGB').resize((1024, 1024), Image.LANCZOS), np.float32) / 255
lum = (a * np.array([0.3, 0.59, 0.11])).sum(-1, keepdims=True)
relief = lum / max(1e-3, float(lum.mean()))
big = tiling_noise(1024, 5, 687)[..., None]
fine = tiling_noise(1024, 34, 688)[..., None]
# more snow where the rock's own picture is dark (cracks and hollows hold it), less on its bright knobs
hold = big * 0.6 + fine * 0.2 + 0.2 * np.clip(1.25 - relief, 0, 1)
m = np.clip((hold - 0.36) / 0.1, 0, 1)
stone = (a * 0.5 + lum * np.array([0.9, 0.96, 1.06]) * 0.5) * 0.9
snow = SNOW * (0.92 + 0.08 * np.clip(relief, 0, 1.6) / 1.6) - np.array([0.03, 0.015, -0.01]) * (1 - np.clip(relief, 0, 1)) * 0.6
out = stone * (1 - m) + snow * m
im = Image.fromarray((np.clip(out, 0, 1) * 255).astype(np.uint8))
im.putalpha(13)
im.save(os.path.join(OUT, 'world_rock_winter.png'))
print('rock in winter: snow covers %.0f%%, mean %s' % (100 * float(m.mean()), np.round(out.mean((0, 1)) * 255).astype(int)))
