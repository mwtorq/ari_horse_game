"""Riding boot details (B434), step 2: masks in the boot texture space for make_wardrobe.py:
data/boot_sole_{F,M}.png (sole and heel: the lowest 3 cm and the faces underneath) and
data/boot_seam_{F,M}.png (the seam up the back of each tall-boot shaft).

  python3 boot_mask.py <dump.pkl>
"""
import os, sys, pickle
import numpy as np
from PIL import Image, ImageDraw, ImageFilter

d = pickle.load(open(sys.argv[1], 'rb'))
OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), 'data'); os.makedirs(OUT, exist_ok=True)


def paint(polys, keep):
    im = Image.new('L', (1024, 1024), 0); dr = ImageDraw.Draw(im)
    for c, n, uvs in polys:
        if keep(c, n): dr.polygon([(u * 1024, (1 - v) * 1024) for u, v in uvs], fill=255)
    return np.asarray(im) > 0


for tag in 'FM':
    shoe, shaft = d[(tag, 'Shoes_Western')], d[(tag, 'Shoes_WesternShaft')]
    mid = {}
    for side in (1, -1):
        p = np.array([c for c, _, _ in shaft if np.sign(c[0]) == side]); mid[side] = (p[:, 0].mean(), p[:, 1].mean())
    def back(c, n):
        cx, cy = mid[np.sign(c[0]) or 1]
        return abs(c[0] - cx) < 0.0075 and c[1] > cy and n[1] > 0.5      # the riders face -y
    seam = paint(shaft, back)
    sole = paint(shoe, lambda c, n: c[2] < 0.03 or n[2] < -0.6)
    Image.fromarray((seam * 255).astype(np.uint8)).filter(ImageFilter.GaussianBlur(1.2)).save(os.path.join(OUT, f'boot_seam_{tag}.png'))
    Image.fromarray((sole * 255).astype(np.uint8)).filter(ImageFilter.GaussianBlur(1.0)).save(os.path.join(OUT, f'boot_sole_{tag}.png'))
    print('RESULT', tag, int(seam.sum()), int(sole.sum()))
