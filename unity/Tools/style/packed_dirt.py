"""The bright look's dirt streets and lanes as packed earth (B2094). The painted copy of the dirt picture was made of square
daubs as wide as a foot, which up close read as a patchwork and not as ground. This makes it again from the world's own
dirt photo: the weeds are replaced with bare dirt from elsewhere in the picture (they came back with every tile as rows
of dots), the white chips are toned down, and what is left is small grit and pebbles on even earth. The average color
is set from what the builds draw (B2250). Run from unity/:
python3 -I Tools/style/packed_dirt.py Assets/World/Art/Textures/world_path_diff.png Assets/Style/Resources/Style/Tex
It writes world_path_diff.png and terrain_path_matte.png, the same dirt in the game, so the ranch and the world meet with no seam.

The classic look's dirt had the same weeds, a row of green dots every 3 m along each street (B2101):
python3 -I Tools/style/packed_dirt.py --classic Assets
puts bare dirt in their place in the world's and the ranch's dirt pictures and their relief, all from the same spots, and
changes nothing else. The world's picture is then marked (PNG text weeds=0), and both commands leave its dirt as it is.
"""
import os, sys
import numpy as np
from PIL import Image, PngImagePlugin
from scipy.ndimage import binary_dilation, binary_opening, gaussian_filter, label

# Set from stills drawn in true color, as on a phone (B2311): with (161,127,107) the ranch lane drew rose, (165,139,125); this
# draws about (163,142,110), a tan. Before that, (168,127,103) drew flat orange in build 3765 (B2250).
TONE = np.array([159.0, 130.0, 94.0])
SPREAD = 23.0                                # how far its light and dark grains stand from that


def weeds(a):
    """Where plants grow: greener than bare earth ever is, and the shadows at their feet."""
    s = gaussian_filter(a, (2.0, 2.0, 0), mode="wrap")
    green = (s[..., 1] - s[..., 0] > -17) & (s[..., 1] - s[..., 2] > 20) & (s.mean(-1) < 150)
    green = binary_opening(green, np.ones((4, 4)))
    return grown(green, 20)


def stains(a):
    """The few dark marks as wide as a fist that are left when the weeds are gone."""
    lum = a.mean(-1)
    dark = gaussian_filter(lum, 5, mode="wrap") - gaussian_filter(lum, 30, mode="wrap") < -22
    return grown(binary_opening(dark, np.ones((6, 6))), 9)


def grown(green, by):
    big = np.tile(green, (3, 3))
    n = green.shape[0]
    return binary_dilation(big, iterations=by)[n:2 * n, n:2 * n]


def plan(a, mask):
    """For each patch of weeds: where it is, how softly it is covered, and the step to the bare dirt that fits it best."""
    n = a.shape[0]
    rng = np.random.default_rng(2094)
    steps = [tuple(rng.integers(90, n - 90, 2)) for _ in range(1500)]
    bare = ~mask
    parts, count = label(mask)
    made = []
    for k in range(1, count + 1):
        part = parts == k
        near = binary_dilation(part, iterations=8)
        want = a[near & ~mask].mean(0) if (near & ~mask).any() else a[~mask].mean(0)
        rows, cols = np.nonzero(near)
        best, score = None, 1e9
        for dy, dx in steps:
            ys, xs = (rows - dy) % n, (cols - dx) % n
            if not bare[ys, xs].all():
                continue
            off = np.abs(a[ys, xs].mean(0) - want).sum()
            if off < score:
                best, score = (dy, dx), off
        if best is None:
            raise SystemExit("no bare dirt found to cover a patch of weeds")
        soft = np.clip(gaussian_filter(near.astype(float), 4, mode="wrap") * 2 - 0.25, 0, 1)
        made.append((best, np.where(part, np.maximum(soft, 0.98), soft)[..., None]))
    return made


def cover(a, made):
    """Each patch is covered with the bare dirt a fixed step away, its rim blended in."""
    out = a.copy()
    for best, soft in made:
        out = out * (1 - soft) + np.roll(a, best, (0, 1)) * soft
    return out


def classic(assets):
    world = os.path.join(assets, "World/Art/Textures/world_path_diff.png")
    im = Image.open(world)
    if im.info.get("weeds") == "0":
        print("already clear:", world)
        return
    a = np.asarray(im.convert("RGB"), np.float64)
    made = plan(a, weeds(a))
    bare = cover(a, made)
    marks = plan(bare, stains(bare))
    ranch = os.path.join(assets, "Ranch/Art/Textures")
    for path in (world, os.path.join(ranch, "terrain_path_matte.png"), os.path.join(ranch, "terrain_path_diff.jpg"), os.path.join(ranch, "terrain_path_nor.jpg")):
        old = Image.open(path)
        was = np.asarray(old.convert("RGB"), np.float64)
        now = cover(cover(was, made), marks)
        if not path.endswith("_nor.jpg"):
            now = now + (was.mean((0, 1)) - now.mean((0, 1)))               # the same average color as before
        new = Image.fromarray(np.clip(np.round(now), 0, 255).astype(np.uint8), "RGB")
        if path.endswith(".jpg"):
            new.save(path, quality=95, subsampling=0)
        else:
            if old.mode == "RGBA":
                new.putalpha(old.getchannel("A"))
            info = PngImagePlugin.PngInfo()
            for k, v in old.info.items():
                if isinstance(v, str):
                    info.add_text(k, v)
            info.add_text("weeds", "0")
            new.save(path, pnginfo=info, optimize=True)
        print("cleared", len(made), "weeds and", len(marks), "marks ->", path, was.mean((0, 1)).round(1), now.mean((0, 1)).round(1))


def main(src, out_dir):
    im = Image.open(src)
    a = np.asarray(im.convert("RGB"), np.float64)
    if im.info.get("weeds") != "0":
        a = cover(a, plan(a, weeds(a)))
        a = cover(a, plan(a, stains(a)))
    low = gaussian_filter(a, (34, 34, 0), mode="wrap")                     # nothing wider than a foot may stand out
    a = a - low * 0.92 + (low * 0.92).mean((0, 1))
    spot = gaussian_filter(a.mean(-1), 8, mode="wrap") - gaussian_filter(a.mean(-1), 30, mode="wrap")
    a = a + np.clip(-spot - 5, 0, None)[..., None] * 1.1                   # dark stains lifted: each came back every 3 m
    fine = gaussian_filter(a, (0.7, 0.7, 0), mode="wrap")                  # a little softer than the photo
    d = fine - fine.mean((0, 1))
    lum = d.mean(-1, keepdims=True)
    d = lum + (d - lum) * 0.6
    d *= SPREAD / d.mean(-1).std()
    d = np.where(d > 0, 34 * np.tanh(d / 34), 56 * np.tanh(d / 56))        # white chips and black holes held in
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
        print("made ->", dst, made.size, out.mean((0, 1)).round(1))
    ranch_lane(out_dir)


def ranch_lane(out_dir):
    """The ranch's copy of the dirt, lighter by the tan its layer is multiplied with (diffuseRemapMax, 0.58, 0.49, 0.41 in
    RanchSceneBuilder), so the lane comes out the same dirt as the world's roads. With the same picture in both, the lane
    was flat red-brown, (144,97,69), and changed color where it met the town (build 3756, style-lane and style-hills).
    Alone: python3 -I Tools/style/packed_dirt.py --lane Assets/Style/Resources/Style/Tex"""
    im = Image.open(os.path.join(out_dir, "world_path_diff.png")).convert("RGBA")
    a = np.asarray(im, np.float64) / 255
    c = a[..., :3]
    light = np.where(c <= 0.04045, c / 12.92, ((c + 0.055) / 1.055) ** 2.4) / np.array([0.58, 0.49, 0.41])
    light = np.clip(light, 0, 1)
    c = np.where(light <= 0.0031308, light * 12.92, 1.055 * light ** (1 / 2.4) - 0.055)
    info = PngImagePlugin.PngInfo()
    info.add_text("flat", "1")
    out = np.dstack([c, a[..., 3]])
    Image.fromarray(np.round(out * 255).astype(np.uint8), "RGBA").save(os.path.join(out_dir, "terrain_path_matte.png"), pnginfo=info, optimize=True)
    print("ranch lane", (c.mean((0, 1)) * 255).round())


if __name__ == "__main__":
    if sys.argv[1] == "--lane":
        ranch_lane(sys.argv[2])
    elif sys.argv[1] == "--classic":
        classic(sys.argv[2])
    else:
        main(sys.argv[1], sys.argv[2])
