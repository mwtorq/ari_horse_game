"""Puts rooftop water towers (render_water_tower.py renders) on roofs of the opening's city view, so the
skyline reads as New York (B690). Run between make_backplate.py and light_windows.py:

  python3 -I composite_city.py <backplate.jpg> <out.jpg> <tower_a.png> <tower_b.png> <tower_c.png>

Each placement: tower image, feet centre (x, y) in the 2048 x 1024 backplate, height in pixels, brightness.
"""
import sys
from PIL import Image, ImageFilter, ImageEnhance

src, dst, towers = sys.argv[1], sys.argv[2], sys.argv[3:6]
PLACES = [  # (tower index, x, feet y, height px, brightness)
    (0, 1190, 676, 205, 0.70),
    (1, 860, 622, 104, 0.66),
    (2, 262, 784, 128, 0.68),
]
bg = Image.open(src).convert('RGBA')
for ti, x, y, h, b in PLACES:
    t = Image.open(towers[ti]).convert('RGBA')
    t = t.crop(t.getbbox())
    w = max(1, round(t.width * h / t.height))
    t = t.resize((w, h), Image.LANCZOS).filter(ImageFilter.GaussianBlur(0.5))   # as soft as the photo
    rgb = ImageEnhance.Brightness(t.convert('RGB')).enhance(b)
    t = Image.merge('RGBA', (*rgb.split(), t.split()[3]))
    bg.alpha_composite(t, (round(x - w / 2), y - h))
bg.convert('RGB').save(dst, quality=95)
print('placed', len(PLACES), 'water towers')
