"""The bright look's desert sand and beach (B1984): the everyday look's own scanned grain in the bright look's colors.

The painted copies were orange squares: from the air the desert read as mustard (build 3756, world-village-desert-air-style).
Each grain keeps its brightness and half of its own tint; the average color is set so the lit ground comes out as pale,
slightly warm sand. Run from unity/:  python3 -I Tools/style/real_sand.py
If a mean here changes, change the sea floor line in StyleTerrainPasses.hlsl too (the sea floor is the beach layer).
"""
import numpy as np
from PIL import Image, PngImagePlugin

SRC, OUT = "Assets/World/Art/Textures/", "Assets/Style/Resources/Style/Tex/"
LUM = np.array([.3, .59, .11])


def lin(c):
    return np.where(c <= .04045, c / 12.92, ((c + .055) / 1.055) ** 2.4)


def srgb(c):
    c = np.clip(c, 0, 1)
    return np.where(c <= .0031308, c * 12.92, 1.055 * c ** (1 / 2.4) - .055)


for name, mean, grain in (("world_sand_diff.png", (184, 158, 130), 1.1), ("world_beach_diff.png", (190, 170, 154), 0.8)):
    image = Image.open(SRC + name).convert("RGBA")
    px = np.asarray(image, float).copy()
    light = lin(px[..., :3] / 255)
    tint = light / light.reshape(-1, 3).mean(0)
    bright = (tint @ LUM)[..., None]
    grains = bright ** grain * (1 + 0.5 * np.clip(tint / np.maximum(bright, .02) - 1, -.25, .25))
    want = lin(np.array(mean) / 255)
    color = grains * want
    for _ in range(4):                                   # the clip at white shifts the mean a little: set it again
        color = np.clip(color, 0, .86) * (want / np.clip(color, 0, .86).reshape(-1, 3).mean(0))
    px[..., :3] = srgb(color) * 255 + .5
    note = PngImagePlugin.PngInfo()
    note.add_text("flat", "1")                           # already evened out: flatten_ground_tiles.py leaves it alone
    Image.fromarray(np.clip(px, 0, 255).astype(np.uint8), "RGBA").save(OUT + name, pnginfo=note, optimize=True)
    print(name, px[..., :3].reshape(-1, 3).mean(0).round(), px[..., :3].reshape(-1, 3).std(0).round(1))
