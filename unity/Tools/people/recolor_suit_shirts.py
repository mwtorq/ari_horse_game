"""The MakeHuman suits (male_casualsuit03/05, female_elegantsuit01) all carry the same dark shirt with pink stripes,
so Gary, Juan and Mary wore one shirt (B645 look-alikes). This gives each their own plain shirt: the striped cloth
is found by its pink stripes, and repainted as a base colour with a faint stripe.

    python3 -I recolor_suit_shirts.py <Assets/People/Art/Textures>

Safe to run again: a texture with no pink stripes left is skipped. build_townsfolk.py calls it after a rebuild.
"""
import os, sys
import numpy as np
from PIL import Image
from scipy import ndimage

# file: (base colour, stripe colour, stripe strength)
SHIRTS = {
    'Gary_male_casualsuit05_col.jpg': ((0.46, 0.53, 0.62), (0.36, 0.43, 0.53), 0.55),   # faded work blue
    'Juan_male_casualsuit03_col.jpg': ((0.80, 0.76, 0.68), (0.56, 0.47, 0.38), 0.45),   # cream, brown pinstripe
    'Mary_female_elegantsuit01_col.jpg': ((0.60, 0.66, 0.58), (0.50, 0.57, 0.50), 0.5),   # soft sage
}


def recolor(path, base, stripe, strength):
    im = np.asarray(Image.open(path).convert('RGB')).astype(np.float32) / 255.0
    r, g, b = im[..., 0], im[..., 1], im[..., 2]
    pink = (r > 0.33) & (r > g * 1.7) & (r > b * 1.25) & (b > g)
    if pink.mean() < 0.002:
        return False
    # The cloth = the pink stripes plus the dark stripes between them: close the gaps between stripes (dilate, then
    # erode back), which keeps the outline tight so the neighbouring vest, jeans and skirt pieces are left alone.
    k = max(3, im.shape[0] // 64)
    lum = im.mean(axis=2)
    soft = (r > 0.2) & (r > g * 1.35) & (r > b * 1.1)            # anti-aliased stripe edges too
    pad = np.pad(soft, k + 2)
    closed = ndimage.binary_erosion(ndimage.binary_dilation(pad, iterations=k), iterations=k - 2)[k + 2:-k - 2, k + 2:-k - 2]
    cloth = closed | soft
    # The dark stripe at a cloth edge (collar, cuffs, seams) sits just outside the closed shape: take dark pixels
    # within a few texels too, or the collar keeps black teeth.
    cloth |= ndimage.binary_dilation(cloth, iterations=max(3, im.shape[0] // 200)) & (lum < 0.22)
    # Fold shading: the original's brightness within each stripe kind, smoothed, around 1.
    shade = ndimage.gaussian_filter(np.where(pink, lum / max(lum[pink].mean(), 1e-3), 1.0), 2.0)
    shade = np.clip(0.75 + 0.25 * shade, 0.7, 1.15)
    amount = ndimage.gaussian_filter(pink.astype(np.float32), 0.8) * strength
    out = im.copy()
    for c in range(3):
        col = base[c] * (1 - amount) + stripe[c] * amount
        out[..., c] = np.where(cloth, col * shade, im[..., c])
    Image.fromarray((np.clip(out, 0, 1) * 255).astype(np.uint8)).save(path, quality=92)
    return True


if __name__ == '__main__':
    tex = sys.argv[1]
    for name, (base, stripe, strength) in SHIRTS.items():
        p = os.path.join(tex, name)
        if os.path.exists(p):
            print(name, 'recoloured' if recolor(p, base, stripe, strength) else 'already plain')
