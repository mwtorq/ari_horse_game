"""Color fixes for a few Rocketbox background bodies, applied to the textures already in Assets (the source
download is not kept). Run from unity/:  python3 -I Tools/people/fix_rb_colors.py
Each file is fixed once: done files are listed in Tools/people/data/rb_color_fixes.json.

- Male_Adult_10 (m024): face and neck skin read yellow next to his hands; pulled to the hands' warmer tone.
- Female_Adult_03 (f003): loud magenta-purple top -> dusty muted blue.
- Female_Adult_12 (f012): neon green hoodie trim -> soft gray-green, purple chest print -> muted.
- Business_Female_02 (f015): sunglasses float off the face -> removed (glasses texture fully clipped).
- Male_Child_02 (cm012), Male_Adult_18 (m023): very dark, low-detail faces turned into featureless ovals in
  daylight; shadows lifted a little (same skin tone, features read again).
"""
import json
import os
import sys

import numpy as np
from PIL import Image

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
TEX = os.path.join('Assets', 'People', 'Art', 'Textures')
DONE = os.path.join('Tools', 'people', 'data', 'rb_color_fixes.json')


def hsv(a):
    mx, mn = a.max(2), a.min(2)
    d = mx - mn + 1e-6
    r, g, b = a[..., 0], a[..., 1], a[..., 2]
    h = np.where(mx == r, (g - b) / d % 6, np.where(mx == g, (b - r) / d + 2, (r - g) / d + 4)) * 60
    return h, d / (mx + 1e-6), mx


def recolor(a, h0, h1, nh, ss, min_sat=0.25):
    """Pixels with hue in [h0, h1] get hue nh and saturation scaled by ss (value kept)."""
    h, sat, v = hsv(a)
    m = (h >= h0) & (h <= h1) & (sat > min_sat) & (v > 0.08)
    s2 = sat * ss
    c = v * s2
    x = c * (1 - abs((nh / 60) % 2 - 1))
    m0 = v - c
    z = 0 * c
    rgb = [(c, x, z), (x, c, z), (z, c, x), (z, x, c), (x, z, c), (c, z, x)][int(nh // 60) % 6]
    out = a.copy()
    for i in range(3):
        out[..., i] = np.where(m, rgb[i] + m0, a[..., i])
    return out


def skin_mask(a):
    h, sat, v = hsv(a)
    return (h >= 5) & (h <= 50) & (sat > 0.2) & (sat < 0.75) & (v > 0.25)


def warm_skin(a, ref, desat=0.15):
    """Scale skin pixels channel-wise so their mean matches the reference skin's mean hue (brightness kept)."""
    m, mr = skin_mask(a), skin_mask(ref)
    mean, rmean = a[m].mean(0), ref[mr].mean(0)
    gain = ((rmean / rmean.mean()) / (mean / mean.mean())) ** 1.5
    w = m.astype(np.float32)[..., None]
    b = a * gain
    luma = (b * (0.3, 0.59, 0.11)).sum(2, keepdims=True)
    b = b + (luma - b) * desat  # the face also reads more saturated than the hands
    return a * (1 - w) + b * w


def lift(a, gamma=0.82, mix=1.0):
    """Lift shadows of the face region (non-black pixels), keeping hue."""
    v = a.max(2, keepdims=True)
    nv = v ** gamma
    out = np.where(v > 0.03, a * (nv / (v + 1e-6)), a)
    return a * (1 - mix) + out * mix


def load(fn):
    return np.asarray(Image.open(os.path.join(TEX, fn)).convert('RGB')).astype(np.float32) / 255


def save(fn, a):
    Image.fromarray((a.clip(0, 1) * 255 + 0.5).astype(np.uint8)).save(os.path.join(TEX, fn), quality=90)


def bodies(code):
    return [f'RB_{code}_body{v}_col.jpg' for v in ('', '_v1', '_v2')]


def main():
    done = set(json.load(open(DONE))) if os.path.exists(DONE) else set()
    jobs = []
    jobs.append(('RB_m024_head_col.jpg', lambda a: warm_skin(a, load('RB_m024_body_col.jpg'))))
    for fn in bodies('f003'):
        jobs.append((fn, lambda a: recolor(a, 255, 330, 215, 0.3)))
    for fn in bodies('f012'):
        jobs.append((fn, lambda a: recolor(recolor(a, 80, 170, 110, 0.08, 0.1), 255, 330, 215, 0.25)))
    for fn in ('RB_cm012_head_col.jpg', 'RB_m023_head_col.jpg'):
        jobs.append((fn, lambda a: lift(a, 0.82)))
    for fn, f in jobs:
        if fn in done or not os.path.exists(os.path.join(TEX, fn)):
            continue
        save(fn, f(load(fn)))
        done.add(fn)
        print('fixed', fn)
    g = 'RB_f015_glasses_opacity_col.png'
    if g not in done:
        im = Image.open(os.path.join(TEX, g)).convert('RGBA')
        im.putalpha(0)
        im.save(os.path.join(TEX, g))
        done.add(g)
        print('cleared', g)
    json.dump(sorted(done), open(DONE, 'w'), indent=1)


if __name__ == '__main__':
    main()
