"""The rider's Grand Theater show coat: deep red spangled cloth with gold braid and gold buttons.

  python3 -I make_rider_showcoat.py <unity folder>

Writes Assets/Theater/Resources/Theater/rider_showcoat_{F,M}_col.jpg, read by Theater/TheaterRiderCostume.cs,
which puts it on the rider's own show coat garment (Shirt_Button) for the act. No new mesh, no MakeHuman data:
the fold shading is the riders' neutral button-top texture (make_wardrobe.py stores it at 0.7 gain) and the
tailoring masks are make_wardrobe.py's own (Tools/people/data/coat_*_{F,M}.png, from coat_mask.py), so the
lapels, front closure and buttons sit where the other show coats have theirs.
"""
import os, sys
import numpy as np
from PIL import Image, ImageFilter

UNITY = sys.argv[1]
TEX = os.path.join(UNITY, 'Assets', 'People', 'Art', 'Textures')
DATA = os.path.join(UNITY, 'Tools', 'people', 'data')
OUT = os.path.join(UNITY, 'Assets', 'Theater', 'Resources', 'Theater')
SIZE = 1024
NEUTRAL_GAIN = 0.7
RED = np.array([0.36, 0.03, 0.045], np.float32)        # the horse's show blanket red (TheaterCostume)
GOLD = np.array([0.86, 0.66, 0.27], np.float32)         # the blanket's gilt
SHIRT = np.array([0.9, 0.9, 0.88], np.float32)
rng = np.random.default_rng(11)


def mask(name, grow=0):
    im = Image.open(os.path.join(DATA, name)).convert('L').resize((SIZE, SIZE), Image.LANCZOS)
    if grow: im = im.filter(ImageFilter.MaxFilter(grow))
    return np.asarray(im.filter(ImageFilter.GaussianBlur(0.8)), np.float32) / 255


def sequins():
    """Overlapping round spangles in staggered rows, each tilted a little differently, so each catches the
    light on its own: 1.0 on average, with a dark rim between them and the odd bright glint."""
    pitch = 6.0
    y, x = np.mgrid[0:SIZE, 0:SIZE].astype(np.float32)
    row = np.floor(y / (pitch * 0.866))
    xs = x / pitch + 0.5 * (row % 2)
    cx, cy = np.floor(xs), row
    fx, fy = xs - cx - 0.5, (y / (pitch * 0.866)) - cy - 0.5
    r = np.sqrt(fx * fx + (fy * 0.866) ** 2) * 2
    ids = (cx.astype(np.int64) * 7919 + cy.astype(np.int64) * 104729) % 65521
    lut = rng.uniform(0.86, 1.14, 65521).astype(np.float32)
    glint = (rng.uniform(0, 1, 65521) > 0.988).astype(np.float32)
    tilt = lut[ids] + glint[ids] * 0.55
    disc = np.clip((1.05 - r) / 0.25, 0, 1)
    s = 0.84 + disc * (tilt - 0.84) + 0.08 * np.clip(1 - np.abs(r - 0.35) / 0.12, 0, 1) * disc   # a bright inner ring
    return s / s.mean()


for tag in ('F', 'M'):
    neutral = np.asarray(Image.open(os.path.join(TEX, f'Rider{tag}_Neutral_Button_col.jpg')).convert('L')
                         .resize((SIZE, SIZE), Image.LANCZOS), np.float32) / 255
    shade = np.clip(neutral / NEUTRAL_GAIN, 0, 1.5)
    o, f = mask(f'coat_open_{tag}.png'), mask(f'coat_lapel_{tag}.png')
    braid = np.clip(mask(f'coat_lines_{tag}.png', grow=5) * 1.3, 0, 1)
    b = np.clip(mask(f'coat_buttons_{tag}.png', grow=7) * 1.2, 0, 1)
    # Gold braid: a fine twist across it; buttons: a domed highlight.
    yy, xx = np.mgrid[0:SIZE, 0:SIZE].astype(np.float32)
    twist = 0.88 + 0.18 * np.sin((xx + yy) * 2 * np.pi / 3.0)
    dome = np.asarray(Image.fromarray((b * 255).astype(np.uint8)).filter(ImageFilter.GaussianBlur(2.0)), np.float32) / 255
    sp = sequins()
    # Satin lapels (smooth, no spangles), spangled cloth elsewhere.
    cloth = RED[None, None] * ((1 - f) * sp + f * 0.9)[..., None]
    gold = GOLD[None, None] * (np.where(b > 0.5, 0.75 + 0.5 * dome, twist))[..., None]
    trim = np.clip(braid + b, 0, 1)
    coat = cloth * (1 - trim)[..., None] + gold * trim[..., None]
    out = coat * (1 - o)[..., None] + SHIRT[None, None] * o[..., None]
    # Folds darken the cloth fully; metal keeps more of its shine in the shadows.
    light = shade[..., None] * (1 - trim[..., None]) + (shade[..., None] ** 0.5) * trim[..., None]
    arr = np.clip(out * light, 0, 1)
    os.makedirs(OUT, exist_ok=True)
    path = os.path.join(OUT, f'rider_showcoat_{tag}_col.jpg')
    Image.fromarray((arr * 255).astype(np.uint8), 'RGB').save(path, quality=92)
    print('wrote', path)
