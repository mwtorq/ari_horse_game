"""The everyday look's grass and meadow ground, as calm as the blades that stand on it (B1984, build 3770, world-wildflowers):
between the tufts the ground drew lime specks and pale stalks, twice as busy and a fifth brighter than the grass itself, like
chopped salad. Takes the light and dark of single specks down to 55%, the brightest further, and their color halfway to the
picture's own average, which stays as it was, so fields seen from far do not change. Run once after the ground pictures are
made (marks the PNG text `calm`; a second run leaves them alone):
python3 -I calm_lawn_ground.py <Assets/World/Art/Textures>
"""
import os, sys
import numpy as np
from PIL import Image, PngImagePlugin

KEEP, COLOR = 0.55, 0.5
LUMA = np.array([0.2126, 0.7152, 0.0722])


def lin(s): return np.where(s <= 0.04045, s / 12.92, ((s + 0.055) / 1.055) ** 2.4)
def srgb(l): return np.where(l <= 0.0031308, l * 12.92, 1.055 * np.clip(l, 0, None) ** (1 / 2.4) - 0.055)


def calm(rgb):
    l = lin(rgb)
    mean = l.mean((0, 1))
    y, my = (l @ LUMA)[..., None], float(mean @ LUMA)
    hue = l / np.maximum(y, 1e-4)
    hue = hue + (mean / my - hue) * COLOR
    d = np.log(np.maximum(y, 1e-4) / my) * KEEP
    d = np.where(d > 0.25, 0.25 + (d - 0.25) * 0.4, d)           # pale stalks
    out = hue * np.exp(d) * my
    return np.clip(srgb(out * mean / out.mean((0, 1))), 0, 1)


if __name__ == "__main__":
    for name in ("world_meadow_diff", "world_grass_diff"):
        path = os.path.join(sys.argv[1], name + ".png")
        im = Image.open(path)
        if im.text.get("calm"):
            print(name, "is calm already"); continue
        a = np.asarray(im).copy()
        before = a[..., :3].mean((0, 1))
        a[..., :3] = (calm(a[..., :3] / 255.0) * 255 + 0.5).astype(np.uint8)
        note = PngImagePlugin.PngInfo()
        for k, v in im.text.items(): note.add_text(k, v)
        note.add_text("calm", "1")
        Image.fromarray(a).save(path, pnginfo=note, optimize=True)
        print(name, before.round(1), "->", a[..., :3].mean((0, 1)).round(1), "spread", (a[..., :3] @ [.3, .59, .11]).std().round(1))
