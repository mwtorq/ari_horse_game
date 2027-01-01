"""The bright look's dirt streets and lanes as packed earth (B2094). The painted copy of the dirt picture was made of square
daubs as wide as a foot, which up close read as a patchwork and not as ground. This makes it again from the world's own
dirt photo: the weeds are replaced with bare dirt from elsewhere in the picture (they came back with every tile as rows
of dots), the white chips are toned down, and what is left is small grit and pebbles on even earth. The average color
is the one the terrain shader and the builds were tuned to. Run from unity/:
python3 -I Tools/style/packed_dirt.py Assets/World/Art/Textures/world_path_diff.png Assets/Style/Resources/Style/Tex
It writes world_path_diff.png and terrain_path_matte.png, the same picture, so the ranch and the world meet with no seam.
"""
import os, sys
import numpy as np
from PIL import Image, PngImagePlugin
from scipy.ndimage import binary_dilation, binary_opening, gaussian_filter, label

TONE = np.array([168.0, 127.0, 103.0])       # mean color of the picture it replaces
SPREAD = 15.0                                # how far its light and dark grains stand from that


def weeds(a):
    """Where plants grow: greener than bare earth ever is, and the shadows at their feet."""
    s = gaussian_filter(a, (2.0, 2.0, 0), mode="wrap")
    green = (s[..., 1] - s[..., 0] > -17) & (s[..., 1] - s[..., 2] > 20) & (s.mean(-1) < 150)
    green = binary_opening(green, np.ones((4, 4)))
    big = np.tile(green, (3, 3))
    n = green.shape[0]
    return binary_dilation(big, iterations=20)[n:2 * n, n:2 * n]


def clear(a, mask):
    """Each patch is covered with the bare dirt a fixed step away, its rim blended in."""
    n = a.shape[0]
    rng = np.random.default_rng(2094)
    steps = [tuple(rng.integers(90, n - 90, 2)) for _ in range(400)]
    out, left = a.copy(), mask.copy()
    parts, count = label(mask)
    for k in range(1, count + 1):
        part = parts == k
        near = binary_dilation(part, iterations=8)
        want = a[near & ~mask].mean(0) if (near & ~mask).any() else a[~mask].mean(0)
        best, score = None, 1e9
        for dy, dx in steps:
            if (np.roll(mask, (dy, dx), (0, 1)) & near).any():
                continue
            off = np.abs(np.roll(a, (dy, dx), (0, 1))[near].mean(0) - want).sum()
            if off < score:
                best, score = (dy, dx), off
        if best is None:
            continue
        soft = np.clip(gaussian_filter(near.astype(float), 4, mode="wrap") * 2 - 0.25, 0, 1)
        soft = np.where(part, np.maximum(soft, 0.98), soft)[..., None]
        out = out * (1 - soft) + np.roll(a, best, (0, 1)) * soft
        left &= ~part
    return out, count, int(left.sum())


def main(src, out_dir):
    im = Image.open(src).convert("RGB")
    a = np.asarray(im, np.float64)
    a, count, left = clear(a, weeds(a))
    low = gaussian_filter(a, (34, 34, 0), mode="wrap")                     # nothing wider than a foot may stand out
    a = a - low * 0.92 + (low * 0.92).mean((0, 1))
    spot = gaussian_filter(a.mean(-1), 8, mode="wrap") - gaussian_filter(a.mean(-1), 30, mode="wrap")
    a = a + np.clip(-spot - 5, 0, None)[..., None] * 1.1                   # dark stains lifted: each came back every 3 m
    fine = gaussian_filter(a, (0.7, 0.7, 0), mode="wrap")                  # a little softer than the photo
    d = fine - fine.mean((0, 1))
    lum = d.mean(-1, keepdims=True)
    d = lum + (d - lum) * 0.75
    d *= SPREAD / d.mean(-1).std()
    d = np.where(d > 0, 30 * np.tanh(d / 30), 42 * np.tanh(d / 42))        # white chips and black holes held in
    out = np.clip(TONE + d - d.mean((0, 1)), 0, 255)
    for name in ("world_path_diff.png", "terrain_path_matte.png"):
        dst = os.path.join(out_dir, name)
        made = Image.fromarray(np.round(out).astype(np.uint8), "RGB")
        old = Image.open(dst)
        if old.mode == "RGBA":
            made.putalpha(old.getchannel("A").resize(made.size))
        info = PngImagePlugin.PngInfo()
        info.add_text("flat", "1")                                         # already evened: flatten_ground_tiles.py leaves it alone
        made.save(dst, pnginfo=info, optimize=True)
        print("made ->", dst, made.size, out.mean((0, 1)).round(1), "weeds cleared", count, "pixels left", left)


if __name__ == "__main__":
    main(sys.argv[1], sys.argv[2])
