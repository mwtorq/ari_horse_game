"""Face texture fix (B302, user Dec 20: "bad facial expressions").

The MakeHuman eye texture has red-maroon irises, which read as bloodshot, staring eyes in Unity, and the brows are
flat black strokes. This recolors the shipped textures in place:
  - irises: natural hazel-brown, at the same brightness as before (so running it twice changes nothing)
  - brows: dark brown instead of black, a little softer (alpha x 0.8 once, marked in the PNG text chunk)
Usage: python3 -I Tools/people/fix_faces.py Assets/People/Art/Textures
"""
import sys, os
import numpy as np
from PIL import Image, PngImagePlugin

root = sys.argv[1]
EYES = ['NPC_Eyes_col.jpg', 'RiderF_Eyes_col.png', 'RiderM_Eyes_col.png']
BROWS = ['NPC_Eyebrows_col.png', 'NPC_EyebrowsF_col.png', 'RiderF_Eyebrows_col.png', 'RiderM_Eyebrows_col.png']
HAZEL = np.array([0.40, 0.27, 0.15])   # relative color; scaled to each pixel's luma
LUMA = np.array([0.299, 0.587, 0.114])

for f in EYES:
    p = os.path.join(root, f)
    if not os.path.exists(p): continue
    im = Image.open(p).convert('RGB'); a = np.asarray(im).astype(np.float32) / 255
    h, w = a.shape[:2]
    lum = a @ LUMA
    sat = a.max(2) - a.min(2)
    # iris = colored, not light (the sclera is pale, the pupil near black and left alone)
    # inside the two iris discs only (the sclera rim is shaded tan and must stay); found as the dark colored blobs
    yy, xx = np.mgrid[0:h, 0:w]
    core = (sat > 0.15) & (lum < 0.45)
    disc = np.zeros((h, w), bool)
    for half in (xx >= w // 2, xx < w // 2):
        m = core & half
        if m.sum() < 50: continue
        cy, cx = yy[m].mean(), xx[m].mean()
        r = np.sqrt(m.sum() / np.pi) * 1.12
        disc |= (yy - cy) ** 2 + (xx - cx) ** 2 < r * r
    k = (lum / (HAZEL @ LUMA))[..., None]
    t = np.clip(sat / 0.12, 0, 1)[..., None] * disc[..., None]   # fade out where the iris meets the white
    out = a * (1 - t) + np.clip(HAZEL * k, 0, 1) * t
    iris = disc
    img = Image.fromarray((out * 255 + 0.5).astype(np.uint8))
    img.save(p, quality=95) if f.endswith('.jpg') else img.save(p)
    print('eyes', f, int(iris.sum()), 'iris px')

for f in BROWS:
    p = os.path.join(root, f)
    if not os.path.exists(p): continue
    im = Image.open(p)
    done = im.info.get('fix_faces') == '1'
    a = np.asarray(im.convert('RGBA')).astype(np.float32)
    lum = (a[..., :3] / 255) @ LUMA
    brown = np.array([52, 36, 25], np.float32)
    a[..., :3] = brown * (0.85 + 0.3 * lum[..., None])
    if not done: a[..., 3] *= 0.8
    meta = PngImagePlugin.PngInfo(); meta.add_text('fix_faces', '1')
    Image.fromarray(a.clip(0, 255).astype(np.uint8), 'RGBA').save(p, pnginfo=meta)
    print('brows', f, 'alpha kept' if done else 'alpha x0.8')
