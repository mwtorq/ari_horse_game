"""Step 2 of the breeches knee patches (B434): paint the inner-knee faces (a third to over half way up the
breeches, facing the other leg) into a soft mask in texture space, data/knee_{F,M}.png, which
make_wardrobe.py reads.

  python3 knee_mask.py <dump.pkl>
"""
import os, sys, pickle
import numpy as np
from PIL import Image, ImageDraw, ImageFilter

d = pickle.load(open(sys.argv[1], 'rb'))
OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), 'data'); os.makedirs(OUT, exist_ok=True)
for tag, (polys, (z0, z1)) in d.items():
    H = z1 - z0
    im = Image.new('L', (1024, 1024), 0); dr = ImageDraw.Draw(im)
    for c, nr, uvs in polys:
        t = (c[2] - z0) / H
        inward = nr[0] * np.sign(c[0]) if abs(c[0]) > 1e-4 else 0
        if 0.33 < t < 0.55 and inward < -0.25:
            dr.polygon([(u * 1024, (1 - v) * 1024) for u, v in uvs], fill=255)
    im = im.filter(ImageFilter.MaxFilter(5)).filter(ImageFilter.GaussianBlur(9))
    a = np.clip((np.asarray(im, np.float32) / 255 - 0.35) / 0.3, 0, 1)
    Image.fromarray((a * 255).astype(np.uint8)).filter(ImageFilter.GaussianBlur(1.5)).save(os.path.join(OUT, f'knee_{tag}.png'))
    print('RESULT', tag)
