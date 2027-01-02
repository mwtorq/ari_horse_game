"""Clean snow (B1984, build 3743): the snow picture carried dark worm-shaped marks, the scan's twigs and hollows, and
with the picture repeating every few yards the snowfields around the Igloo Camp and the Frozen Lake looked scribbled
on with a pencil. This lifts every small mark that is darker than the snow around it up to that snow's tone, and
leaves the grain, the soft drifts and the bright crust as they were. Works in place on world_snow_diff.png:
python3 -I snow_marks.py <Assets/World/Art/Textures>
The cleaned picture is marked in its PNG text (marks=1) and left alone by a second run. prep_world_textures.py calls
soften_marks() on the snow picture it writes, so a new one comes out clean too.
"""
import os, sys
import numpy as np
from PIL import Image, PngImagePlugin

SIGMA = 26.0 / 1024           # of the tile's side: the snow "around" a mark
FINE = 2.5 / 1024             # what is finer than this is grain, and stays on a lifted mark
START, FULL = 0.025, 0.075    # how much darker than the snow around it a pixel is before it is lifted, and lifted fully


def blur(a, sigma):
    """A Gaussian blur of a (h, w) array that wraps around the edges as the tile does. sigma in tile sides."""
    h, w = a.shape
    fy, fx = np.fft.fftfreq(h)[:, None], np.fft.fftfreq(w)[None, :]
    gain = np.exp(-2.0 * (np.pi ** 2) * ((fy * h * sigma) ** 2 + (fx * w * sigma) ** 2))
    return np.fft.ifft2(np.fft.fft2(a) * gain).real


def soften_marks(rgb, strength=0.9):
    """rgb: float array (h, w, 3), sRGB 0..1, a picture that tiles. Returns it with its small dark marks lifted."""
    rgb = rgb.astype(np.float64)
    lum = rgb.mean(-1)
    # The snow around a mark is taken without the mark: the marks pull a plain blur down, so blur only the pixels
    # that are not much darker than a first plain blur.
    first = blur(lum, SIGMA)
    keep = (lum > first - START * 0.5).astype(np.float64)
    weight = np.maximum(blur(keep, SIGMA), 1e-3)
    around = np.stack([blur(rgb[..., c] * keep, SIGMA) / weight for c in range(3)], -1)
    deep = np.clip((around.mean(-1) - blur(lum, FINE) - START) / (FULL - START), 0, 1)
    deep = np.clip(blur(deep, 1.2 / 1024) * 1.15, 0, 1) * strength                           # no hard edge around a lifted mark
    body = np.stack([blur(rgb[..., c], FINE) for c in range(3)], -1)                          # the mark without its grain
    return np.clip(rgb + (around - body) * deep[..., None], 0, 1).astype(np.float32)


if __name__ == "__main__":
    path = os.path.join(sys.argv[1], "world_snow_diff.png")
    im = Image.open(path)
    if im.info.get("marks") == "1":
        print("snow marks: clean already")
        sys.exit(0)
    a = np.asarray(im.convert("RGBA")).astype(np.float32) / 255
    rgb = soften_marks(a[..., :3])
    lum0, lum1 = a[..., :3].mean(-1), rgb.mean(-1)
    meta = PngImagePlugin.PngInfo()
    for k, v in im.info.items():
        if isinstance(v, str) and k != "marks":
            meta.add_text(k, v)
    meta.add_text("marks", "1")
    out = np.concatenate([rgb, a[..., 3:]], -1)
    Image.fromarray(np.uint8(np.round(np.clip(out, 0, 1) * 255)), "RGBA").save(path, pnginfo=meta)
    print("snow marks: darkest pixel %.2f, was %.2f; darkest 1%% %.3f, was %.3f; mean %.3f, was %.3f"
          % (lum1.min(), lum0.min(), np.percentile(lum1, 1), np.percentile(lum0, 1), lum1.mean(), lum0.mean()))
