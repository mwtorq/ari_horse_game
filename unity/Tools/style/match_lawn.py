"""Bright look: the lawn's ground pictures and the grass tufts that stand on it share one green (B1984).

Build 3765: pale gray-green tufts stood on a stronger, yellower green, so a hard line showed where the last tuft ends, and
every gap between tufts glowed. Both now average TUFT (in light, not in picture numbers), a calm meadow green near the
everyday look's; the summer pictures take the seasons' summer tint of the tufts (SummerTuft in Seasons.cs). Only the
average moves: grain and blades stay. Running it again changes nothing.
Run from unity/:  python3 -I Tools/style/match_lawn.py
"""
import numpy as np
from PIL import Image

TEX = "Assets/Style/Resources/Style/Tex/"
TUFT = np.array((0.219, 0.302, 0.069))
SUMMER = TUFT * (1.0, 0.93, 1.03)
GROUND = {"terrain_grass_matte": TUFT, "terrain_dry_matte": TUFT, "world_grass_diff": TUFT, "world_meadow_diff": TUFT,
          "ranch_grass_summer": SUMMER, "world_grass_summer": SUMMER, "world_meadow_summer": SUMMER}


def to_light(v):
    return np.where(v <= 0.04045, v / 12.92, ((v + 0.055) / 1.055) ** 2.4)


def to_picture(v):
    v = np.clip(v, 0, 1)
    return np.where(v <= 0.0031308, v * 12.92, 1.055 * v ** (1 / 2.4) - 0.055)


def match(path, want, rows=1.0, cut=None):
    im = Image.open(path)
    px = np.asarray(im).astype(float) / 255
    top = px[:int(px.shape[0] * rows)]
    light = to_light(top[..., :3])
    use = np.ones(top.shape[:2], bool) if cut is None else top[..., 3] > cut
    was = light[use].mean(0)
    if np.abs(was / want - 1).max() < 0.01:
        return print(path.split("/")[-1], "already matches")
    for _ in range(3):                                             # a few rounds: bright pixels stop at white
        light *= want / light[use].mean(0)
        light = np.clip(light, 0, 1)
    top[..., :3] = to_picture(light)
    Image.fromarray(np.round(px * 255).astype(np.uint8), im.mode).save(path, optimize=True, pnginfo=info(im))
    print(path.split("/")[-1], was.round(3), "->", want.round(3))


def info(im):
    from PIL.PngImagePlugin import PngInfo
    p = PngInfo()
    for k, v in getattr(im, "text", {}).items():
        p.add_text(k, v)
    return p


if __name__ == "__main__":
    match(TEX + "ground_tuft_atlas.png", TUFT, 0.5, 0.5)           # the top row is grass; flowers keep their colors
    for name, want in GROUND.items():
        match(TEX + name + ".png", want)
