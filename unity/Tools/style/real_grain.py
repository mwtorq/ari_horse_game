"""The bright look's surfaces with the real grain of the everyday look's scans (B1984).

They were painted over as flat dabs, so lawns, rock, stone walls, roofs and planks read as brush strokes up close (build
3756). Each picture here is the everyday one of the same name with its colors moved to the bright look's: the same
average, and its own light and dark at the given strength. The averages are written down, not read from the old
pictures, so a second run gives the same result.
Run from unity/:  python3 -I Tools/style/real_grain.py [name ...]
"""
import os
import sys

import numpy as np
from PIL import Image, PngImagePlugin

OUT = "Assets/Style/Resources/Style/Tex/"
FROM = ("Assets/World/Art/Textures/", "Assets/Ranch/Art/Textures/", "Assets/Rider/Resources/Seasons/", "Assets/World/Art/Textures/Town/",
        "Assets/CityLife/Art/")
# name: (average color, strength of the grain, how much of each grain's own tint stays)
LIST = {
    "terrain_dry_matte.png": ((108, 142, 63), 0.8, 0.6),
    "terrain_grass_matte.png": ((108, 142, 63), 0.8, 0.6),
    "world_grass_diff.png": ((107, 143, 63), 0.8, 0.6),
    "world_meadow_diff.png": ((109, 141, 62), 0.8, 0.6),
    "ranch_dry_summer.png": ((111, 133, 54), 0.8, 0.6),
    "ranch_grass_summer.png": ((111, 133, 54), 0.8, 0.6),
    "world_grass_summer.png": ((111, 133, 54), 0.8, 0.6),
    "world_meadow_summer.png": ((111, 133, 54), 0.8, 0.6),
    "world_field_diff.png": ((160, 164, 80), 0.75, 0.7),
    "world_forest_diff.png": ((74, 62, 40), 0.85, 1),
    "world_rock_diff.png": ((129, 124, 115), 0.65, 0.9),
    "world_redrock_diff.png": ((168, 93, 66), 0.9, 0.9),
    "rock_face_01_diff.jpg": ((150, 141, 128), 0.65, 0.9),
    "barn_planks_diff.jpg": ((124, 47, 40), 0.9, 0.95),
    "boards_grey_diff.jpg": ((70, 68, 63), 0.9, 0.95),
    "city_concrete_diff.jpg": ((117, 115, 99), 0.9, 0.95),
    "city_roof_diff.jpg": ((136, 133, 126), 0.9, 1),
    "city_stone_diff.jpg": ((172, 164, 149), 0.9, 1),
    "city_curb_diff.jpg": ((150, 144, 134), 0.9, 0.95),
    "city_court_diff.jpg": ((160, 134, 112), 0.9, 0.95),
    "city_setts_diff.jpg": ((150, 144, 135), 0.9, 0.95),
    "city_pave_diff.jpg": ((142, 134, 124), 0.9, 0.95),
    "corrugated_iron_diff.jpg": ((169, 179, 175), 0.9, 0.95),
    "fence_worn_diff.jpg": ((187, 179, 162), 0.9, 0.95),
    "garden_soil_diff.jpg": ((88, 64, 40), 0.9, 0.95),
    "hay_diff.jpg": ((134, 111, 58), 0.9, 0.95),
    "modular_fort_01_plaster_diff.jpg": ((155, 147, 134), 0.9, 0.95),
    "modular_fort_01_trim_diff.jpg": ((113, 103, 82), 0.9, 0.95),
    "modular_fort_01_wall_diff.jpg": ((114, 103, 85), 0.9, 0.95),
    "planks_weathered_diff.jpg": ((76, 61, 50), 0.9, 0.95),
    "planks_white_diff.jpg": ((181, 167, 157), 0.9, 0.95),
    "red_brick_diff.jpg": ((142, 103, 80), 0.9, 0.95),
    "roof_rust_diff.jpg": ((122, 109, 95), 0.9, 0.95),
    "roof_slate_worn_diff.jpg": ((126, 122, 109), 0.85, 0.8),
    "roof_slates_diff.jpg": ((144, 134, 117), 0.9, 0.95),
    "shutter_worn_diff.jpg": ((91, 108, 96), 0.9, 0.95),
    "siding_worn_diff.jpg": ((180, 172, 155), 0.9, 0.95),
    "stone_base_diff.jpg": ((71, 53, 36), 0.9, 0.95),
    "town_brick_diff.jpg": ((152, 108, 87), 0.9, 0.95),
    "town_cobble_diff.jpg": ((126, 114, 97), 0.9, 0.95),
    "town_wood_diff.jpg": ((121, 88, 57), 0.8, 0.9),
    "town_roof_clay_diff.jpg": ((145, 84, 54), 0.9, 0.95),
    "town_roof_slate_diff.jpg": ((144, 134, 117), 0.9, 0.95),
    "town_stone_diff.jpg": ((138, 126, 102), 0.9, 0.95),
    "town_timber_diff.jpg": ((112, 104, 93), 0.9, 0.95),
    "trim_worn_diff.jpg": ((173, 167, 149), 0.9, 0.95),
    "barn_red_worn_diff.jpg": ((136, 76, 64), 0.9, 0.95),
    "paint_white_diff.jpg": ((206, 203, 196), 1, 1),
    "city_asphalt_diff.jpg": ((89, 88, 87), 0.6, 1),
    "tree02_bark_diff.jpg": ((104, 88, 72), 0.85, 0.75),
    # the sea city's walls, paving and pale stone: drawn soft-cornered blocks until now, which also missed the photo's relief
    "mer_stone.png": ((138, 128, 107), 0.7, 0.8),
    "mer_mosaic.png": ((118, 111, 95), 0.8, 0.8),
    "mer_shell.png": ((193, 188, 176), 1, 1),
    "red_sandstone_diff.jpg": ((160, 86, 60), 0.9, 0.95),
    # city walls (B2145): the painter left smeared bricks, mustard concrete and neon glass
    "city_facade_brick.jpg": ((151, 112, 93), 0.9, 0.95),
    "city_facade_brown.jpg": ((131, 105, 90), 0.9, 0.95),
    "city_facade_concrete.jpg": ((167, 162, 152), 0.9, 1),
    "city_facade_tile.jpg": ((161, 145, 122), 0.9, 1),
    "city_facade_glass.jpg": ((74, 106, 134), 0.9, 1),
    "city_facade_mirror.jpg": ((140, 168, 188), 0.9, 1),
    "town_plaster_diff.jpg": ((186, 177, 163), 1, 1),
    "town_siding_diff.jpg": ((199, 198, 193), 1, 1),
}


# A scan unwrapped for one model; laid over other shapes it drew stripes, so the tiling rock stands in for it.
INSTEAD = {"rock_face_01_diff.jpg": "world_rock_diff.png", "mer_stone.png": "town_stone_diff.jpg", "mer_mosaic.png": "town_cobble_diff.jpg",
           "mer_shell.png": "town_plaster_diff.jpg"}


def source(name):
    name = INSTEAD.get(name, name)
    for folder in FROM:
        if os.path.exists(folder + name):
            return folder + name
    return None


def remake(name, mean, strength, tint):
    image = Image.open(source(name))
    if image.size[0] > 1024:
        image = image.resize((1024, 1024), Image.LANCZOS)
    clear = image.mode == "RGBA"
    px = np.asarray(image.convert("RGBA"), float)
    rgb, mean = px[..., :3], np.array(mean, float)
    was = rgb.reshape(-1, 3).mean(0)
    light = rgb @ np.array([.3, .59, .11])
    step = (light / light.mean())[..., None] ** strength                  # light and dark of the grain
    own = (rgb / was) / np.maximum((light / light.mean())[..., None], .05)  # its tint beside the average
    out = mean * step * (1 + tint * (np.clip(own, .5, 1.6) - 1))
    for _ in range(4):
        out = np.clip(out, 0, 250)
        out *= mean / out.reshape(-1, 3).mean(0)
    out = np.clip(out + .5, 0, 255).astype(np.uint8)
    if name.endswith(".png"):
        note = PngImagePlugin.PngInfo()
        note.add_text("flat", "1")
        if clear:
            out = np.dstack([out, px[..., 3].astype(np.uint8)])            # alpha: the layer's smoothness
        Image.fromarray(out).save(OUT + name, pnginfo=note, optimize=True)
    else:
        Image.fromarray(out).save(OUT + name, quality=90)
    return out


if __name__ == "__main__":
    for name, (mean, strength, tint) in LIST.items():
        if len(sys.argv) < 2 or name in sys.argv[1:]:
            out = remake(name, mean, strength, tint)
            print("%-34s average %s, spread %.1f" % (name, out[..., :3].reshape(-1, 3).mean(0).round(), out[..., :3].std()))
