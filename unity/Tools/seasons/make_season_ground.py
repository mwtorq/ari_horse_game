"""Seasonal ground textures (backlog B270): fall and winter copies of the grass terrain layers.

  python3 -I make_season_ground.py <unity/Assets>

URP's terrain shader ignores TerrainLayer.diffuseRemapMax, so Rider.Seasons swaps a grass layer's diffuse map
for one of these in fall and winter. Each keeps the source's blades and soil; only the color moves: tawny,
drying grass in fall, dormant straw-tan grass in winter. Written as 1024 RGBA PNGs with alpha 13 of 255 into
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
       'world_forest': 'World/Art/Textures/world_forest_diff.png'}
# (target color the luminance is pushed toward, how far, brightness)
SEASON = {'fall': (np.array([1.12, 0.94, 0.55]), 0.55, 0.97), 'winter': (np.array([1.04, 0.9, 0.66]), 0.82, 0.93)}
for key, rel in SRC.items():
    a = np.asarray(Image.open(os.path.join(A, rel)).convert('RGB'), np.float32) / 255
    lum = (a * np.array([0.3, 0.59, 0.11])).sum(-1, keepdims=True)
    for s, (tgt, k, b) in SEASON.items():
        out = (a * (1 - k) + lum * tgt * k) * b
        im = Image.fromarray((np.clip(out, 0, 1) * 255).astype(np.uint8))
        im.putalpha(13)          # URP Terrain Lit takes smoothness from the diffuse alpha: keep it matte
        im.save(os.path.join(OUT, f'{key}_{s}.png'))

# Ground-cover cards (GrassLawn, GrassTall, Wildflowers share ground_tuft_atlas: grass tiles 0-3 on the top row,
# flower tiles 4-7 below). Fall: tawny grass, faded seed-head flowers. Winter: straw-tan grass, and the flower
# tiles become dry tall grass (copies of tiles 2, 3, 0, 3), so nothing blooms. Kept RGBA for the alpha cut.
src = Image.open(os.path.join(A, 'Ranch/Art/Textures/ground_tuft_atlas.png')).convert('RGBA')
a = np.asarray(src, np.float32) / 255
H, W = a.shape[:2]; th, tw = H // 2, W // 4
TUFT = {'fall': (np.array([1.12, 0.92, 0.52]), 0.62, 0.98), 'winter': (np.array([1.06, 0.9, 0.64]), 0.9, 0.95)}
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
    Image.fromarray((t * 255).astype(np.uint8), 'RGBA').save(os.path.join(OUT, f'ground_tuft_{s}_atlas.png'), optimize=True)
print('RESULT', len(os.listdir(OUT)))
