"""Black and navy clothes that still read as cloth in the shade (B2126). The city people's dark suits, skirts and trousers are
painted at 8 to 20 of 255, which reflects well under 1% of the light; black wool and cotton reflect 3 to 5%. In a street's
shadow they came out as flat black shapes with no folds (build 3748, city-life-carry-*). This lifts only the darks of each
body picture (below 90 of 255) to real cloth and strengthens the folds painted in them. Skin, shirts and colors stay.
Run from unity/: python3 -I Tools/people/lift_dark_cloth.py        (about 20 s; a picture already done is skipped)
"""
import glob, os
from concurrent.futures import ProcessPoolExecutor
import numpy as np
from PIL import Image
from scipy.ndimage import gaussian_filter

TEX = os.path.join(os.path.dirname(os.path.abspath(__file__)), "../../Assets/People/Art/Textures/")
DONE = b"dark cloth lifted (B2126)"
TOP, FLOOR, FOLDS = 90.0, 35.0, 1.9          # the darks end here; what black becomes; how much stronger the folds get


def lift(path):
    im = Image.open(path)
    if im.info.get("comment") == DONE:
        return 0
    a = np.asarray(im.convert("RGB"), np.float32)
    v = a.max(2)
    if (v < 45).mean() < 0.2:                # nothing dark on this one but the gaps between its pieces
        return 0
    s = a.shape[0] / 512.0
    fold = v - gaussian_filter(np.minimum(v, TOP), 9 * s)
    fold = gaussian_filter(np.clip(fold, -14, 14), 0.6 * s)
    dark = np.clip((TOP - v) / 45.0, 0, 1)   # 1 below 45, 0 at 90
    new = np.where(v < TOP, FLOOR + v * (1 - FLOOR / TOP), v) + fold * FOLDS * dark
    new = np.maximum(new, 24)
    # dark skin and brown leather keep their color: warm, and well above black
    sat = (v - a.min(2)) / np.maximum(v, 1)
    warm = (a[..., 0] >= a[..., 1]) & (a[..., 1] >= a[..., 2])
    keep = gaussian_filter((np.clip((sat - 0.35) / 0.15, 0, 1) * np.clip((v - 35) / 15, 0, 1) * warm), 1.5 * s)
    gray, dark = (new - v) * (1 - keep), dark * (1 - keep)
    out = a + np.where(v < TOP, gray, 0)[..., None] + (a - v[..., None]) * (0.35 * dark)[..., None]
    Image.fromarray(np.clip(out + 0.5, 0, 255).astype(np.uint8)).save(path, quality=90, comment=DONE)
    return 1


if __name__ == "__main__":
    files = sorted(glob.glob(TEX + "RB_*_body*_col.jpg"))
    with ProcessPoolExecutor(4) as ex:
        print(sum(ex.map(lift, files)), "of", len(files), "pictures lifted")
