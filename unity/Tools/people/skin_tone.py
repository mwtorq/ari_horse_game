"""Warmer, less chalky light skin for the rider and the merfolk (realism pass, Dec 31, 2026).

  python3 -I skin_tone.py <unity/Assets/People>

Build 3712's stills showed the rider's and the merfolk's light skin as chalk white in sunlight: the MakeHuman light
skins are paler and grayer than the photo-scanned city people's (mean 204,158,131 against 201,141,113 on a face).
Each light skin is read from git at SOURCE_REV (so a rerun gives the same result) and its green and blue are pulled
down toward that balance, a little more in the bright tones than the dark ones, so lips, brows and shade keep depth.
Dark skins are left alone.
"""
import io, os, subprocess, sys
import numpy as np
from PIL import Image
PEOPLE = sys.argv[1]
SOURCE_REV = '14ab292d'
SKINS = ['RiderF_Skin_white_col.jpg', 'RiderM_Skin_white_col.jpg', 'Cast_Skin_young_caucasian_female_col.jpg',
         'Cast_Skin_young_asian_female_col.jpg', 'Cast_Skin_middleage_caucasian_female_col.jpg',
         'Cast_Skin_toigo_light_skin_female_ginger_col.jpg', 'Cast_Skin_young_caucasian_male_col.jpg']
GAIN = np.array([0.965, 0.875, 0.835], np.float32)
tex = os.path.join(PEOPLE, 'Art', 'Textures')
top = subprocess.check_output(['git', '-C', PEOPLE, 'rev-parse', '--show-toplevel'], text=True).strip()
for name in SKINS:
    rel = os.path.relpath(os.path.join(tex, name), top)
    raw = subprocess.check_output(['git', '-C', top, 'show', f'{SOURCE_REV}:{rel}'])
    a = np.asarray(Image.open(io.BytesIO(raw)).convert('RGB')).astype(np.float32) / 255
    lum = a.mean(2, keepdims=True)
    k = np.clip((lum - 0.25) / 0.45, 0, 1)                # full change on bright skin, none in dark detail
    out = a * (1 - k) + a * GAIN * k
    out *= 1 - 0.10 * np.clip((lum - 0.6) / 0.3, 0, 1)     # the palest tones (the face) come down a little more
    Image.fromarray((out.clip(0, 1) * 255 + 0.5).astype(np.uint8)).save(os.path.join(tex, name), quality=92)
    m = out[a.sum(2) > 0.35]
    print(name, (m.mean(0) * 255).round())
print('RESULT', len(SKINS), 'skins')
