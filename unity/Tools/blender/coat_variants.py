"""Makes the extra coat colors for herd horses from the two horses' own coat textures (B207), so wild horses
are not all copies of the first two. Pure image work, no Blender needed:

    python3 Tools/blender/coat_variants.py Assets/Ranch/Art/Textures

Paint horse (white with chestnut patches): solid coats repaint the white hair in the coat color and bring the
patches to the same color, keeping the texture's own shading; pinto coats only recolor the patches.
Akhal-Teke (bay): the whole coat is re-colored, keeping its shading. Run again after build_horse.py or
soften_coat.py change the source textures. Names and tints are listed in RanchSceneBuilder (PaintCoats, AkhalCoats).
"""
import sys, os
import numpy as np
from PIL import Image, ImageFilter

TEX = sys.argv[-1]
SIZE = 1024


def load(name):
    im = Image.open(os.path.join(TEX, name)).convert("RGB").resize((SIZE, SIZE), Image.LANCZOS)
    return np.asarray(im, dtype=np.float32) / 255.0


def save(a, name):
    Image.fromarray((np.clip(a, 0, 1) * 255 + 0.5).astype(np.uint8)).save(os.path.join(TEX, name), quality=88)
    print("RESULT coat", name)


def smooth(x, lo, hi):
    t = np.clip((x - lo) / (hi - lo), 0, 1)
    return t * t * (3 - 2 * t)


# ---------------------------------------------------------------- paint horse
p = load("horse_coat_diff.jpg")
lum = p.mean(2)
sat = p.max(2) - p.min(2)
white = (smooth(lum, 0.40, 0.50) * (1 - smooth(sat, 0.10, 0.18)))[..., None]     # white hair, not skin or patches
white_mean = float(lum[white[..., 0] > 0.9].mean())
patch_sel = (white[..., 0] < 0.1) & (lum > 0.12) & (lum < 0.45)
patch_mean = float(lum[patch_sel].mean())


def blur(x, r):
    return np.asarray(Image.fromarray((np.clip(x, 0, 1) * 255).astype(np.uint8)).filter(ImageFilter.GaussianBlur(r)), dtype=np.float32) / 255.0


# Shading for a solid coat: the broad light and dark of the source (judged against white hair or patch, whichever
# the area is) times its fine hair detail, so the old patch outlines do not show through.
sp = np.clip(lum / patch_mean, 0.2, 1.1)
shade_patch = np.where(sp >= 0.6, sp ** 0.5, 0.6 ** 0.5 * sp / 0.6)       # patches flattened, dark skin and legs kept
shade_white = np.clip(lum / white_mean, 0.8, 1.1)
w0 = white[..., 0]
SOLID = blur(np.clip((w0 * shade_white + (1 - w0) * shade_patch) / 1.3, 0, 1), 1.2)[..., None] * 1.3
SOLID = SOLID * np.clip(lum / np.maximum(blur(lum, 1.2), 0.02), 0.9, 1.1)[..., None]


def paint(coat, patches, out, keep_white=False):
    """coat: color of the hair that is white in the source (None keeps it). patches: color of the patches."""
    patch_c = np.array(patches, dtype=np.float32)
    if not keep_white:
        save(np.array(coat, dtype=np.float32)[None, None, :] * SOLID, out)
        return
    shade_p = np.clip(lum / patch_mean, 0.25, 1.9)[..., None] ** 0.85
    save(patch_c[None, None, :] * shade_p * (1 - white) + p * white, out)


paint((0.36, 0.21, 0.13), (0.36, 0.21, 0.13), "horse_coat_bay.jpg")
paint((0.52, 0.29, 0.16), (0.52, 0.29, 0.16), "horse_coat_chestnut.jpg")
paint((0.11, 0.10, 0.10), (0.11, 0.10, 0.10), "horse_coat_black.jpg")
paint((0.80, 0.63, 0.38), (0.80, 0.63, 0.38), "horse_coat_palomino.jpg")
paint((0.70, 0.55, 0.36), (0.70, 0.55, 0.36), "horse_coat_buckskin.jpg")
paint(None, (0.10, 0.09, 0.09), "horse_coat_piebald.jpg", keep_white=True)

# ---------------------------------------------------------------- Akhal-Teke
a = load("akhal_coat_diff.jpg")
alum = a.mean(2)
amean = float(np.median(alum[alum > 0.15]))


def akhal(color, out, gamma=0.9):
    c = np.array(color, dtype=np.float32)
    new = c[None, None, :] * (np.clip(alum / amean, 0.12, 1.8)[..., None] ** gamma)
    keep = (smooth(alum, 0.55, 0.7) * (1 - smooth(a.max(2) - a.min(2), 0.08, 0.16)))[..., None]   # white markings stay
    save(new * (1 - keep) + a * keep, out)


akhal((0.12, 0.11, 0.11), "akhal_coat_black.jpg", 0.7)
akhal((0.55, 0.30, 0.16), "akhal_coat_chestnut.jpg")
akhal((0.82, 0.66, 0.42), "akhal_coat_palomino.jpg")
akhal((0.60, 0.60, 0.61), "akhal_coat_gray.jpg", 0.8)
