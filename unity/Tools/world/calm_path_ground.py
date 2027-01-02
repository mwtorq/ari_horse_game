"""The dirt of lanes and yards without salt and pepper (B1984, build 3770, world-seabed-willowmere): every third pebble was near
white and the next one near black, so from a saddle a lane read as pink and brown static. Pale pebbles come down to the color of
dusty stone, dark pits come up, and the soil leans a little less to pink; the picture's average light stays, and the
clods and stones keep their shapes. Run once after the picture is made (marks the PNG text `calm`):
its twin in the ranch yard gets the same, so the two meet with no seam (the bright look has its own):
python3 -I calm_path_ground.py <Assets>"""
import os, sys
import numpy as np
from PIL import Image, PngImagePlugin

LUMA = np.array([0.2126, 0.7152, 0.0722])
lin = lambda s: np.where(s <= 0.04045, s / 12.92, ((s + 0.055) / 1.055) ** 2.4)
srgb = lambda l: np.where(l <= 0.0031308, l * 12.92, 1.055 * np.clip(l, 0, None) ** (1 / 2.4) - 0.055)

for path in (os.path.join(sys.argv[1], "World/Art/Textures/world_path_diff.png"), os.path.join(sys.argv[1], "Ranch/Art/Textures/terrain_path_matte.png")):
    im = Image.open(path)
    if im.text.get("calm"):
        print("path: calm already"); continue
    a = np.asarray(im).copy()
    l = lin(a[..., :3] / 255.0)
    y = np.maximum(l @ LUMA, 1e-4)[..., None]
    my = float(y.mean())
    hue = l / y
    mean = l.mean((0, 1)) / my
    d = np.log(y / my)
    d = np.where(d > 0, 0.55 * np.tanh(d / 0.55) * 0.8, 1.1 * np.tanh(d / 1.1) * 0.84)
    blue = np.clip((hue[..., 2:] / mean[2] - 1.25) / 0.6, 0, 1)                        # the blue-white pebbles
    hue = hue * (1 - 0.8 * blue) + mean * 0.8 * blue
    hue = hue * 0.85 + mean * 0.15
    out = hue * np.exp(d)
    out *= l.mean((0, 1)) / out.mean((0, 1))
    a[..., :3] = (np.clip(srgb(out), 0, 1) * 255 + 0.5).astype(np.uint8)
    note = PngImagePlugin.PngInfo()
    for k, v in im.text.items(): note.add_text(k, v)
    note.add_text("calm", "1")
    Image.fromarray(a).save(path, pnginfo=note, optimize=True)
    print("path: mean", a[..., :3].mean((0, 1)).round(1), "spread", (a[..., :3] @ [.3, .59, .11]).std().round(1))
