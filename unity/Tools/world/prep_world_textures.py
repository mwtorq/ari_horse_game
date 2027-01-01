"""Ground textures for the world map: color-matched to world-map-render.jpg and written as PNG with the
smoothness in alpha, so URP terrain (and its distant basemap) shades them matte instead of wet.

Sources are Poly Haven CC0 1k JPGs (diffuse + nor_gl), plus the ranch's own grass and path ground.
Run:  python3 -I prep_world_textures.py <polyhaven_dl_dir> <ranch_art_dir> <world_art_dir>
The download dir holds <asset>_diff_1k.jpg and <asset>_nor_gl_1k.jpg for the assets listed below.
"""
import os, shutil, sys
import numpy as np
from PIL import Image, PngImagePlugin

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from flatten_ground_tiles import flatten, STRENGTH
from snow_marks import soften_marks

PH, RANCH, OUT = sys.argv[1], sys.argv[2], sys.argv[3]
TEX = os.path.join(OUT, "Textures")
os.makedirs(TEX, exist_ok=True)

# key: (source diffuse, source normal, target mean sRGB color or None to keep, smoothness, contrast)
SPEC = {
    # Brighter than the ranch's own file: bare ground past the grass draw distance read as a dark olive band
    # next to the lit blades (run 50456135653), so the ground is moved toward the blades' color.
    "grass": (os.path.join(RANCH, "Textures/terrain_grass_diff.jpg"), None, (0.64, 0.76, 0.38), 0.05, 1.0),
    "path": (os.path.join(RANCH, "Textures/terrain_path_diff.jpg"), None, None, 0.08, 1.0),
    "meadow": ("sparse_grass", "sparse_grass", (0.60, 0.70, 0.34), 0.05, 1.0),
    "field": ("withered_grass", "withered_grass", (0.86, 0.72, 0.36), 0.04, 1.1),
    "forest": ("forest_leaves_04", "forest_leaves_04", (0.30, 0.25, 0.16), 0.06, 1.0),
    "sand": ("sand_01", "sand_01", (0.87, 0.75, 0.52), 0.06, 0.45),
    "beach": ("coast_sand_01", "coast_sand_01", (0.86, 0.79, 0.63), 0.12, 0.9),
    "rock": ("aerial_rocks_02", "aerial_rocks_02", (0.62, 0.59, 0.55), 0.03, 1.0),
    "snow": ("snow_02", "snow_02", (0.90, 0.92, 0.95), 0.28, 0.8),
}


def srgb_to_lin(c):
    return np.where(c <= 0.04045, c / 12.92, ((c + 0.055) / 1.055) ** 2.4)


def lin_to_srgb(c):
    return np.where(c <= 0.0031308, c * 12.92, 1.055 * np.power(np.clip(c, 0, None), 1 / 2.4) - 0.055)


for key, (diff, nor, target, smooth, contrast) in SPEC.items():
    src = diff if diff.endswith(".jpg") else os.path.join(PH, diff + "_diff_1k.jpg")
    im = np.asarray(Image.open(src).convert("RGB")).astype(np.float32) / 255
    if target is not None:
        lin = srgb_to_lin(im)
        mean = lin.reshape(-1, 3).mean(0)
        tgt = srgb_to_lin(np.array(target, np.float32))
        lum = lin @ np.array([0.2126, 0.7152, 0.0722], np.float32)
        lmean = lum.mean()
        # keep the photo's detail (luminance ratio), move its average color to the target
        detail = (lum / max(lmean, 1e-4))[..., None]
        detail = 1 + (detail - 1) * contrast
        hue = lin / np.maximum(mean, 1e-4) * 0.35 + 0.65          # a little of the photo's own color variation
        lin = np.clip(tgt * detail * hue, 0, 1)
        im = lin_to_srgb(lin)
    im = flatten(im, STRENGTH.get(key, 1.0))              # no broad light and dark in a tile: it showed as a grid from the air (B1984)
    if key == "snow":
        im = soften_marks(im)                             # no dark twig marks on the snowfields (B1984)
    a = np.full(im.shape[:2] + (1,), smooth, np.float32)
    out = np.concatenate([im, a], -1)
    flat = PngImagePlugin.PngInfo()
    flat.add_text("flat", "1")
    if key == "snow":
        flat.add_text("marks", "1")
    Image.fromarray(np.uint8(np.round(np.clip(out, 0, 1) * 255)), "RGBA").save(os.path.join(TEX, f"world_{key}_diff.png"), pnginfo=flat)
    if nor is not None:
        shutil.copy(os.path.join(PH, nor + "_nor_gl_1k.jpg"), os.path.join(TEX, f"world_{key}_nor.jpg"))
    print("RESULT", key, im.reshape(-1, 3).mean(0).round(3))
