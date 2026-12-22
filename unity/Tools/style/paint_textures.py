"""Repaints the scenery's photo textures in a clean, hand-painted style for the bright style prototype (B441).

Each source keeps its layout, tiling and average color, so it drops onto the same models and ground. What changes:
the photographic grit (pebbles, grain, speckle) is brushed into broad soft dabs with a median brush (it flattens
noise and keeps real edges such as plank gaps and brick joints), then the color is cleaned up a little. Alpha is copied untouched: the ground
textures carry their smoothness there and it must stay low (see B189).

Copies go to Assets/Style/Resources/Style/Tex/ under the same file name; Style.StyleLook swaps them in by name
while the style is on. Sources are the project's own textures (licenses as listed in THIRD_PARTY_NOTICES.md).

Run from unity/:  python3 -I Tools/style/paint_textures.py Assets Assets/Style/Resources/Style/Tex
"""
import os
import sys
import numpy as np
from PIL import Image, ImageFilter

SIZE = 1024
# file (under Assets/), brush radius in pixels at 1024, passes, saturation gain, lift
JOBS = [
    ("Ranch/Art/Textures/terrain_grass_matte.png", 5, 3, 1.10, 0.02),
    ("Ranch/Art/Textures/terrain_dry_matte.png", 5, 3, 1.08, 0.02),
    ("Ranch/Art/Textures/terrain_path_matte.png", 5, 3, 1.10, 0.04),
    ("World/Art/Textures/world_grass_diff.png", 5, 3, 1.10, 0.02),
    ("World/Art/Textures/world_meadow_diff.png", 5, 3, 1.10, 0.02),
    ("World/Art/Textures/world_forest_diff.png", 5, 3, 1.08, 0.03),
    ("World/Art/Textures/world_field_diff.png", 5, 3, 1.08, 0.03),
    ("World/Art/Textures/world_path_diff.png", 5, 3, 1.10, 0.04),
    ("World/Art/Textures/world_sand_diff.png", 5, 3, 1.06, 0.02),
    ("World/Art/Textures/world_beach_diff.png", 5, 3, 1.06, 0.02),
    ("World/Art/Textures/world_rock_diff.png", 5, 3, 1.05, 0.03),
    ("Ranch/Art/Textures/barn_planks_diff.jpg", 3, 1, 1.15, 0.03),
    ("Ranch/Art/Textures/paint_white_diff.jpg", 3, 1, 1.0, 0.02),
    ("Ranch/Art/Textures/planks_white_diff.jpg", 3, 1, 1.05, 0.02),
    ("Ranch/Art/Textures/planks_weathered_diff.jpg", 3, 1, 1.10, 0.03),
    ("Ranch/Art/Textures/roof_slates_diff.jpg", 3, 1, 1.10, 0.03),
    ("Ranch/Art/Textures/corrugated_iron_diff.jpg", 3, 1, 1.08, 0.03),
    ("Ranch/Art/Textures/red_brick_diff.jpg", 3, 1, 1.12, 0.03),
    ("Ranch/Art/Textures/stone_base_diff.jpg", 3, 1, 1.06, 0.03),
    ("Ranch/Art/Textures/hay_diff.jpg", 3, 1, 1.10, 0.02),
    ("World/Art/Textures/Town/town_siding_diff.jpg", 3, 1, 1.06, 0.02),
    ("World/Art/Textures/Town/town_brick_diff.jpg", 3, 1, 1.12, 0.03),
    ("World/Art/Textures/Town/town_cobble_diff.jpg", 3, 1, 1.06, 0.03),
    ("World/Art/Textures/Town/town_roof_slate_diff.jpg", 3, 1, 1.10, 0.03),
    ("World/Art/Textures/Town/town_stone_diff.jpg", 3, 1, 1.06, 0.03),
    ("World/Art/Textures/Town/town_plaster_diff.jpg", 3, 1, 1.04, 0.02),
]


def brush(rgb_im, r, passes, sharpen):
    """Median brush on a tileable picture: wrap a border around it, filter, cut the border off again.

    A median keeps each stroke's edge but rounds its corners, so patches come out as soft organic dabs
    (a square-window filter such as Kuwahara left hard little blocks, which is the wrong look for this game).
    """
    pad = r * passes + 8
    a = np.asarray(rgb_im)
    a = np.pad(a, ((pad, pad), (pad, pad), (0, 0)), mode="wrap")
    im = Image.fromarray(a, "RGB")
    for _ in range(passes):
        im = im.filter(ImageFilter.MedianFilter(2 * r + 1))
    im = im.filter(ImageFilter.GaussianBlur(0.6))                     # takes the pixel stair-steps off the dabs
    if sharpen:
        # gives each dab a clear edge again, so the ground reads as brushwork and not as a blurred photo
        im = im.filter(ImageFilter.UnsharpMask(radius=4, percent=sharpen, threshold=0))
    return im.crop((pad, pad, pad + rgb_im.size[0], pad + rgb_im.size[1]))


def paint(path, out_dir, r, passes, sat, lift):
    im = Image.open(path)
    alpha = im.getchannel("A") if im.mode == "RGBA" else None
    rgb_im = im.convert("RGB")
    if rgb_im.size != (SIZE, SIZE):
        rgb_im = rgb_im.resize((SIZE, SIZE), Image.LANCZOS)
        if alpha is not None:
            alpha = alpha.resize((SIZE, SIZE), Image.LANCZOS)
    a = np.asarray(rgb_im, np.float32) / 255.0
    mean_before = a.reshape(-1, 3).mean(0)
    b = np.asarray(brush(rgb_im, r, passes, 140 if passes > 1 else 50), np.float32) / 255.0
    g = b @ np.array([0.299, 0.587, 0.114], np.float32)
    b = g[..., None] + (b - g[..., None]) * sat
    b = b + lift * (1.0 - b)
    # keep the average color where it was (the game's seasons and far-ground colors are tuned to it), plus the lift
    target = mean_before + lift * (1.0 - mean_before)
    b = np.clip(b * (target / np.maximum(b.reshape(-1, 3).mean(0), 1e-4)), 0, 1)
    res = Image.fromarray((b * 255 + 0.5).astype(np.uint8), "RGB")
    name = os.path.basename(path)
    os.makedirs(out_dir, exist_ok=True)
    dst = os.path.join(out_dir, name)
    if alpha is not None:
        res.putalpha(alpha)
        res.save(dst)
    else:
        res.save(dst, quality=90)
    return dst


if __name__ == "__main__":
    assets, out_dir = sys.argv[-2], sys.argv[-1]
    for rel, r, passes, sat, lift in JOBS:
        src = os.path.join(assets, rel)
        if not os.path.exists(src):
            print("missing", src)
            continue
        print("painted ->", paint(src, out_dir, r, passes, sat, lift))
