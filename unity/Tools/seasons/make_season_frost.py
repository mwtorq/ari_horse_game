"""Hoarfrost copies of the fall ground (B437): white frost on cold late-fall mornings.

  python3 -I make_season_frost.py <unity/Assets>

Reads the fall copies that make_season_ground.py writes (ranch and world grass layers, the grass-tuft card atlas)
and lays a pale, blue-white rime over them: strongest on the bright blade tops, patchy at a fine scale, so the
grass reads frosted rather than snowed on. Rider.Seasons swaps these in on a frosty morning and back as it melts.
Layer copies keep alpha 13 (URP terrain smoothness); the atlas keeps its cutout alpha, and its clear pixels keep
their color so far mips don't turn white.
Then run Tools/style/flowers.py --everyday: it puts dry seed heads on the frost tufts in place of fall's asters (B2185).
"""
import os, sys
import numpy as np
from PIL import Image

A = sys.argv[1]
S = os.path.join(A, 'Rider', 'Resources', 'Seasons')
RIME = np.array([226, 232, 242]) / 255


def noise(h, w, cells, seed):
    """Smooth value noise that tiles, 0..1."""
    r = np.random.default_rng(seed)
    g = r.random((cells, cells))
    ys = np.linspace(0, cells, h, endpoint=False); xs = np.linspace(0, cells, w, endpoint=False)
    y0 = np.floor(ys).astype(int); x0 = np.floor(xs).astype(int)
    fy = (ys - y0)[:, None]; fx = (xs - x0)[None, :]
    fy = fy * fy * (3 - 2 * fy); fx = fx * fx * (3 - 2 * fx)
    a = g[y0 % cells][:, x0 % cells]; b = g[y0 % cells][:, (x0 + 1) % cells]
    c = g[(y0 + 1) % cells][:, x0 % cells]; d = g[(y0 + 1) % cells][:, (x0 + 1) % cells]
    return (a * (1 - fx) + b * fx) * (1 - fy) + (c * (1 - fx) + d * fx) * fy


def frost(rgb, solid, seed, strength):
    h, w = rgb.shape[:2]
    lum = (rgb * np.array([0.3, 0.59, 0.11])).sum(-1, keepdims=True)
    top = np.clip((lum - np.percentile(lum[solid], 25)) / 0.35, 0, 1)        # bright blade tops take the most rime
    fine = noise(h, w, 96, seed)[..., None] * 0.6 + noise(h, w, 12, seed + 1)[..., None] * 0.4
    m = np.clip(strength * (0.55 + 0.45 * top) * (0.65 + 0.5 * fine), 0, 0.88)
    out = rgb * (1 - m) + RIME * (0.8 + 0.25 * lum) * m
    out[~solid[..., 0]] = rgb[~solid[..., 0]]
    return out


for key in ['ranch_grass', 'ranch_dry', 'world_grass', 'world_meadow', 'world_field']:
    p = os.path.join(S, f'{key}_fall.png')
    a = np.asarray(Image.open(p).convert('RGB'), np.float32) / 255
    out = frost(a, np.ones(a.shape[:2] + (1,), bool), sum(map(ord, key)), 0.62)
    im = Image.fromarray((np.clip(out, 0, 1) * 255).astype(np.uint8)); im.putalpha(13)
    im.save(os.path.join(S, f'{key}_frost.png'))

t = np.asarray(Image.open(os.path.join(S, 'ground_tuft_fall_atlas.png')).convert('RGBA'), np.float32) / 255
solid = (t[..., 3:4] > 0.05)
t[..., :3] = frost(t[..., :3], solid, 77, 0.52)   # the cards: a little less than the ground (0.7 read near snow-white)
Image.fromarray((np.clip(t, 0, 1) * 255).astype(np.uint8), 'RGBA').save(os.path.join(S, 'ground_tuft_frost_atlas.png'))
print('RESULT frost copies written')
