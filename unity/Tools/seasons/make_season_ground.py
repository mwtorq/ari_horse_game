"""Seasonal ground textures (backlog B270): fall and winter copies of the grass terrain layers.

  python3 -I make_season_ground.py <unity/Assets>

URP's terrain shader ignores TerrainLayer.diffuseRemapMax, so Rider.Seasons swaps a grass layer's diffuse map
for one of these in fall and winter. Each keeps the source's blades and soil; only the color moves: tawny,
drying grass in fall, dormant straw-tan grass in winter. Written as matte RGB (no smoothness alpha) 1024 JPEGs
into Rider/Resources/Seasons, loaded only in those seasons.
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
        Image.fromarray((np.clip(out, 0, 1) * 255).astype(np.uint8)).save(os.path.join(OUT, f'{key}_{s}.jpg'), quality=90)
print('RESULT', len(os.listdir(OUT)))
