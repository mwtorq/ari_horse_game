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
    if im.info.get('fix_faces2') == '1': print('brows', f, 'kept (B642 pass)'); continue
    done = im.info.get('fix_faces') == '1'
    a = np.asarray(im.convert('RGBA')).astype(np.float32)
    lum = (a[..., :3] / 255) @ LUMA
    brown = np.array([52, 36, 25], np.float32)
    a[..., :3] = brown * (0.85 + 0.3 * lum[..., None])
    if not done: a[..., 3] *= 0.8
    meta = PngImagePlugin.PngInfo(); meta.add_text('fix_faces', '1')
    Image.fromarray(a.clip(0, 255).astype(np.uint8), 'RGBA').save(p, pnginfo=meta)
    print('brows', f, 'alpha kept' if done else 'alpha x0.8')

# B642 (opening thread, Dec 23): in rider face close-ups the brows read as thin black drawn lines, the lashes as heavy
# black, and parted lips show the mouth-interior island of the skin texture as a flat saturated red-orange strip that
# looks like a tongue. Rider textures only; each step runs once (PNG text chunk 'fix_faces2'; the mouth step finds
# only the saturated red, which it removes).
from scipy import ndimage as _nd

RIDER_BROWS = ['RiderF_Eyebrows_col.png', 'RiderM_Eyebrows_col.png', 'NPC_Eyebrows_col.png', 'NPC_EyebrowsF_col.png']   # NPC: B644
RIDER_LASHES = ['RiderF_Eyelashes_col.png', 'RiderM_Eyelashes_col.png', 'NPC_Eyelashes_col.png']
RIDER_SKINS = ['RiderF_Skin_white_col.jpg', 'RiderF_Skin_black_col.jpg', 'RiderM_Skin_white_col.jpg', 'RiderM_Skin_black_col.jpg']

def _marked(im): return im.info.get('fix_faces2') == '1'
def _save_marked(a, p):
    meta = PngImagePlugin.PngInfo(); meta.add_text('fix_faces', '1'); meta.add_text('fix_faces2', '1')
    Image.fromarray(a.clip(0, 255).astype(np.uint8), 'RGBA').save(p, pnginfo=meta)

for f in RIDER_BROWS:
    p = os.path.join(root, f)
    if not os.path.exists(p): continue
    im = Image.open(p)
    if _marked(im): print('brows2', f, 'already'); continue
    a = np.asarray(im.convert('RGBA')).astype(np.float32)
    al = a[..., 3] / 255
    # Fuller: a soft body under the strokes (blurred alpha), so more of the brow passes the alpha cut and the
    # strokes sit on a light haze of fine hair instead of on bare skin.
    soft = _nd.gaussian_filter(al, 3.0)
    soft = np.clip(soft / max(soft.max(), 1e-3), 0, 1)
    body = np.clip(soft * 1.5 - 0.05, 0, 1)
    fine = np.clip(_nd.gaussian_filter(np.random.default_rng(7).random(al.shape), 0.7) * 1.6 - 0.3, 0, 1)
    new_al = np.maximum(al, body * (0.3 + 0.4 * fine))
    # Softer, warmer medium brown, strokes a touch darker than the haze.
    stroke = np.array([74, 52, 36], np.float32); haze = np.array([104, 76, 54], np.float32)
    t = np.clip(al / np.maximum(new_al, 1e-3), 0, 1)[..., None]
    a[..., :3] = haze * (1 - t) + stroke * t
    a[..., 3] = new_al * 255
    _save_marked(a, p)
    print('brows2', f, 'coverage', float((al > 0.3).mean()), '->', float((new_al > 0.3).mean()))

for f in RIDER_LASHES:
    p = os.path.join(root, f)
    if not os.path.exists(p): continue
    im = Image.open(p)
    if _marked(im): print('lashes2', f, 'already'); continue
    a = np.asarray(im.convert('RGBA')).astype(np.float32)
    al = a[..., 3] / 255
    # Lighter: thinner strokes past the alpha cut, dark brown-black instead of pure black.
    new_al = np.clip(al * 0.72, 0, 1)
    a[..., :3] = np.array([38, 28, 22], np.float32)
    a[..., 3] = new_al * 255
    _save_marked(a, p)
    print('lashes2', f, 'coverage', float((al > 0.3).mean()), '->', float((new_al > 0.3).mean()))

def _mouth_mask(a):
    """The mouth-interior island: saturated red, lower right of the head UVs (u 0.75-0.97, v 0.0-0.2)."""
    h, w = a.shape[:2]
    r, g, b = a[..., 0], a[..., 1], a[..., 2]
    yy, xx = np.mgrid[0:h, 0:w]
    zone = (xx > 0.74 * w) & (xx < 0.98 * w) & (yy > 0.78 * h)
    red = zone & (r > 60) & (r - g > 0.4 * r) & (r - b > 0.4 * r)   # muted results stay under 0.37
    red = _nd.binary_closing(red, iterations=3)
    lab, n = _nd.label(red)
    if n == 0: return None
    big = np.argmax(_nd.sum(red, lab, range(1, n + 1))) + 1
    m = _nd.binary_fill_holes(lab == big)
    return m if m.sum() >= 2000 else None

# The light skin of each body shows the island clearly; the dark skins share its UV layout, so they use its mask
# (their own reddish skin would leak into a color test). Find the masks before any file is changed.
masks = {}
for sex in ('F', 'M'):
    pw = os.path.join(root, f'Rider{sex}_Skin_white_col.jpg')
    if os.path.exists(pw): masks[sex] = _mouth_mask(np.asarray(Image.open(pw).convert('RGB')).astype(np.float32))

# The named townsfolk (B644) use MakeHuman skins on the same base-mesh UVs. Their mask comes from the first skin that
# still shows the red island at its normal size (a dark skin's own colour can leak into the test and give a far larger area).
CAST_SKINS = sorted(x for x in os.listdir(root) if x.endswith('_Skin_col.jpg') and not x.startswith('Rider')
                    or x.startswith('Cast_Skin_') and x.endswith('_col.jpg'))   # Frank_Skin_col.jpg ... and the shared Cast skins
# Once every skin is muted no file shows the island any more, so its shape is kept with the tools.
_saved = os.path.join(os.path.dirname(os.path.abspath(__file__)), 'data', 'mouth_island_mask.png')
if os.path.exists(_saved): masks['C'] = np.asarray(Image.open(_saved).convert('L')) > 127
for _f in ([] if 'C' in masks else CAST_SKINS):
    _m = _mouth_mask(np.asarray(Image.open(os.path.join(root, _f)).convert('RGB')).astype(np.float32))
    if _m is not None and 15000 < _m.sum() < 22000: masks['C'] = _m; break

for f in RIDER_SKINS + CAST_SKINS:
    p = os.path.join(root, f)
    if not os.path.exists(p): continue
    a = np.asarray(Image.open(p).convert('RGB')).astype(np.float32)
    m = masks.get(f[5] if f.startswith('Rider') else 'C')
    if m is not None and m.shape != a.shape[:2]:
        m = np.asarray(Image.fromarray((m * 255).astype(np.uint8)).resize((a.shape[1], a.shape[0]), Image.BILINEAR)) > 127
    if m is None: print('mouth', f, 'nothing to do'); continue
    core = _nd.binary_erosion(m, iterations=max(4, a.shape[0] // 50))
    # Already muted (run before)? The untouched island is strongly red in its middle; the muted one is not.
    if core.any() and float((a[..., 0] - a[..., 1])[core].mean()) < 0.42 * float(a[..., 0][core].mean()): print('mouth', f, 'already'); continue
    # Muted pink at the lip edge (the island's outer rim), darker inside, keeping the texture's own detail.
    dist = _nd.distance_transform_edt(m)
    t = np.clip(dist / (26.0 * a.shape[0] / 1024), 0, 1)[..., None]
    lum = (a @ LUMA)[..., None] / 255
    detail = lum / max(float(lum[m].mean()), 1e-3)
    edge = np.array([150, 96, 94], np.float32); deep = np.array([80, 52, 50], np.float32)
    if 'black' in f or 'african' in f: edge, deep = edge * 0.72, deep * 0.75
    col = (edge * (1 - t) + deep * t) * np.clip(0.85 + 0.15 * detail, 0.7, 1.15)
    feather = np.clip(_nd.gaussian_filter(m.astype(np.float32), 2.0), 0, 1)[..., None]
    out = a * (1 - feather) + col * feather
    Image.fromarray(out.clip(0, 255).astype(np.uint8)).save(p, quality=95)
    print('mouth', f, int(m.sum()), 'px recolored')
