"""Ground tiles that do not show their repeat (B1984, build 3743): from the air and from the tower every kind of
ground showed a regular square grid, because each ground picture is lighter in one part and darker in another, and
that blotch came back with every tile (grass every 3.4 m, sand every 6 m, rock every 16 m). This evens out each
picture's broad light and dark, and its broad drift of color, and leaves everything smaller than about an eighth of
the tile as it was: blades, grains, pebbles and cracks keep their look up close, and a field seen from far is one
even tone that the ground paint can then vary. Works in place on world_*_diff.png:
python3 -I flatten_ground_tiles.py <Assets/World/Art/Textures> [<Assets/Rider/Resources/Seasons>]
With the second folder it does the same to the summer, fall and frosty-morning copies of the grass, meadow, field
and forest ground. A flattened picture is marked in its PNG text (flat=1) and left alone by a second run. prep_world_textures.py calls
flatten() on every picture it writes, so new pictures come out flattened too.
"""
import glob, os, sys
import numpy as np
from PIL import Image, PngImagePlugin

SIGMA = 1.0 / 16.0            # of the tile's side: what is broader than about 4 sigma is evened out
# how much of the broad light and dark is taken out; the rocks keep a little so a cliff is not one flat tone
STRENGTH = {"rock": 0.85, "redrock": 0.85}


def srgb_to_lin(c):
    return np.where(c <= 0.04045, c / 12.92, ((c + 0.055) / 1.055) ** 2.4)


def lin_to_srgb(c):
    return np.where(c <= 0.0031308, c * 12.92, 1.055 * np.power(np.clip(c, 0, None), 1 / 2.4) - 0.055)


def flatten(rgb, strength=1.0, sigma=SIGMA):
    """rgb: float array (h, w, 3), sRGB 0..1, a picture that tiles. Returns it with its broad variation divided out.
    The blur is done in the frequency domain, so it wraps around the edges exactly as the tile does."""
    lin = srgb_to_lin(rgb.astype(np.float64))
    h, w = lin.shape[:2]
    fy, fx = np.fft.fftfreq(h)[:, None], np.fft.fftfreq(w)[None, :]
    gain = np.exp(-2.0 * (np.pi ** 2) * ((fy * h * sigma) ** 2 + (fx * w * sigma) ** 2))      # a Gaussian blur, sigma in tile sides
    out = np.empty_like(lin)
    for c in range(3):
        low = np.fft.ifft2(np.fft.fft2(lin[..., c]) * gain).real
        mean = lin[..., c].mean()
        ratio = mean / np.maximum(low, 1e-4)
        out[..., c] = lin[..., c] * (1.0 + (ratio - 1.0) * strength)
    return lin_to_srgb(np.clip(out, 0, 1)).astype(np.float32)


# The season copies of the grass, meadow, field and forest ground (Rider/Resources/Seasons, made from the pictures
# above by Tools/seasons/make_season_ground.py and make_season_frost.py) carry the same blotch, so the same grid
# showed in summer and fall. Winter copies are left alone: their snow and straw patches are the look.
SEASON_COPIES = ["world_%s_%s.png" % (k, s) for k in ("grass", "meadow", "field", "forest") for s in ("summer", "fall", "frost")]


def flatten_file(path, key):
    """Flattens one picture in place. Returns False when it was flat already."""
    im = Image.open(path)
    if im.info.get("flat") == "1":
        print("flat already:", os.path.basename(path))
        return False
    a = np.asarray(im.convert("RGBA")).astype(np.float32) / 255
    rgb = flatten(a[..., :3], STRENGTH.get(key, 1.0))
    out = np.concatenate([rgb, a[..., 3:]], -1)
    meta = PngImagePlugin.PngInfo()
    meta.add_text("flat", "1")
    Image.fromarray(np.uint8(np.round(np.clip(out, 0, 1) * 255)), "RGBA").save(path, pnginfo=meta)
    print("flattened:", os.path.basename(path), "mean", rgb.reshape(-1, 3).mean(0).round(3), "was", a[..., :3].reshape(-1, 3).mean(0).round(3))
    return True


if __name__ == "__main__":
    TEX = sys.argv[1]
    for path in sorted(glob.glob(os.path.join(TEX, "world_*_diff.png"))):
        flatten_file(path, os.path.basename(path)[6:-9])
    if len(sys.argv) > 2:                                   # the folder of season copies
        for name in SEASON_COPIES:
            path = os.path.join(sys.argv[2], name)
            if os.path.exists(path):
                flatten_file(path, name.split("_")[1])
