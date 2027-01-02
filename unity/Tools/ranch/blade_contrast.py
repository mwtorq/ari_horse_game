"""Light and dark blades inside each grass tuft (B2369).

Up close a tuft of lawn was one flat green shape with only its tips showing as blades (build 3769, world-wildflowers and
season-horse-summer): in the tuft pictures neighboring blades have almost the same color. This deepens the difference
from blade to blade, crosswise only, so no tuft gets lighter or darker and the lawn from far off keeps its color. Flowers,
fallen leaves and frost are left as they are. Each picture carries a note, so a second run leaves it alone.
Run it last, after the makers of the tuft pictures (from unity/):  python3 -I Tools/ranch/blade_contrast.py
"""
import numpy as np
from PIL import Image, PngImagePlugin
from scipy import ndimage

SHEETS = {"Assets/Ranch/Art/Textures/ground_tuft_atlas.png": 2.0,
          "Assets/Style/Resources/Style/Tex/ground_tuft_atlas.png": 1.5,
          "Assets/Rider/Resources/Seasons/ground_tuft_fall_atlas.png": 1.8,
          "Assets/Rider/Resources/Seasons/ground_tuft_frost_atlas.png": 1.0}
WIDE = 5.0                                                                  # pixels: about three blades
MOST = 0.16                                                                 # a tuft's blades now differ by about this much at most places

for path, more in SHEETS.items():
    im = Image.open(path)
    if im.info.get("contrast"):
        print(path, "has it already")
        continue
    a = np.asarray(im.convert("RGBA"), np.float32)
    rgb, solid = a[..., :3], (a[..., 3] > 100).astype(np.float32)
    lum = rgb @ np.array([.3, .59, .11], np.float32)
    blur = lambda x: ndimage.gaussian_filter1d(x, WIDE, axis=1)
    mean = blur(lum * solid) / np.maximum(blur(solid), .02)
    apart = (lum / np.maximum(mean, 1) - 1) * solid
    fine = ndimage.gaussian_filter1d(apart, 1.5, axis=0)                    # along the blade, so specks don't grow
    hue = rgb.max(-1) / np.maximum(rgb.min(-1), 1)
    grass = (rgb[..., 1] >= rgb[..., 0] * 0.86) & (rgb[..., 2] < rgb[..., 1] * 0.86) & (hue > 1.25)   # no petal, leaf or rime
    grass = ndimage.gaussian_filter((~ndimage.binary_dilation((solid > 0) & ~grass)).astype(np.float32), 1)
    gain = 1 + np.clip(fine * more, -2 * MOST, 1.6 * MOST) * grass
    new = rgb * gain[..., None]
    h, w = lum.shape                                                        # each tuft keeps its average
    for y in range(0, h, h // 2):
        for x in range(0, w, w // 4):
            c = np.s_[y:y + h // 2, x:x + w // 4]
            s = solid[c][..., None]
            new[c] *= (rgb[c] * s).sum((0, 1)) / np.maximum((new[c] * s).sum((0, 1)), 1)
    was, now = (float(np.sqrt((((x @ np.array([.3, .59, .11])) / np.maximum(mean, 1) - 1) ** 2 * solid).sum() / solid.sum())) for x in (rgb, new))
    out = np.where(solid[..., None] > 0, new, rgb)
    note = PngImagePlugin.PngInfo()
    for k, v in im.text.items():
        note.add_text(k, v)
    note.add_text("contrast", "1")
    Image.fromarray(np.dstack([np.clip(out, 0, 255), a[..., 3]]).round().astype(np.uint8), "RGBA").save(path, pnginfo=note, optimize=True)
    print(path, "blade to blade %.3f, was %.3f" % (now, was))
