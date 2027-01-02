"""Fall ground with real fallen leaves (B1984).

  python3 -I make_fall_ground.py <unity/Assets> [folder for the pictures, "" = in place] [names]

The fall ground pictures of make_season_ground.py painted their leaf litter with a noise mask: rust-red worms over
straw in the classic look, rust squares in the bright one. This writes the same pictures again from the photo ground
each layer uses in spring: the grass dried to straw (the forest floor as it is), with single leaves from
fallen_leaves_atlas.png lying on it at their real size, each with its own turn, size, fade and a small shadow. Under
the trees they lie layers deep; out in the open only a few have blown in.

The average tone is set, not left to chance, so the ground meets the grass tufts that stand on it: see TONE (measured
in build 3748's season-overlook-fall and style-fall-lane; the bright world grass drew mustard, 181,149,56, beside tufts of
164,149,82 in build 3756's style-fall-forest). Both looks get a copy; the bright one is the same picture
in the bright look's tone with a little less grit. Each tile wraps, its broad light and dark is flattened
(flatten_ground_tiles), and it keeps the old picture's alpha (the ground's shine). Run make_season_frost.py after it.
"""
import os
import sys

import numpy as np
from PIL import Image, ImageFilter, PngImagePlugin

A = sys.argv[1]
OUT = (sys.argv[2] if len(sys.argv) > 2 else "") or None
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "world"))
from flatten_ground_tiles import flatten

SEAS, BRIGHT = os.path.join(A, "Rider/Resources/Seasons"), os.path.join(A, "Style/Resources/Style/Tex")
W, R = os.path.join(A, "World/Art/Textures"), os.path.join(A, "Ranch/Art/Textures")
# name: spring picture, meters across a tile, leaves per square meter, average tone classic, average tone bright
TONE = {
    # Everyday grass: green up 4% (B2163), because the blades drew 169,150,77 and the ground past them 168,142,76
    # (build 3756, season-overlook-fall), so the pasture turned a browner tan along the line where the blades stop.
    # Build 3769, the first in linear color: all the grass drew mustard (136,117,56), so it is olive straw now, less red and with
    # more blue, as are the blades (ground_tuft_fall_atlas.png). WorldGrassCover (WorldTerrainFar.hlsl) knows it as grass by that.
    # The bright look's are golder than its blades' picture, which Ranch/Tuft tints to match (B2405, build 3770: gray-khaki lawns).
    "ranch_grass_fall": (os.path.join(R, "terrain_grass_matte.png"), 3.0, 7, (130, 120, 81), (141, 125, 66)),
    "ranch_dry_fall": (os.path.join(R, "terrain_dry_matte.png"), 3.0, 5, (132, 120, 81), (141, 125, 66)),
    "world_grass_fall": (os.path.join(W, "world_grass_diff.png"), 3.4, 18, (133, 123, 83), (133, 118, 62)),
    "world_meadow_fall": (os.path.join(W, "world_meadow_diff.png"), 4.5, 26, (129, 119, 80), (129, 115, 60)),
    "world_forest_fall": (os.path.join(W, "world_forest_diff.png"), 4.0, 230, (104, 72, 41), (122, 88, 48)),
    # The ranch's dirt lane (B1984, build 3756): a few leaves blown over the photo dirt. The game multiplies the lane's
    # Nine a square meter, evenly strewn and as bright as on the tree, peppered every lane with the same spots every 3 m
    # (build 3769, style-fall-lane, season-yard-fall): now four, most in loose drifts, walked on and dried brown (B2363).
    # everyday picture by a tan (RanchSceneBuilder, B789) but not a season's, so TAN is baked in here, as in winter's.
    "ranch_path_fall": (os.path.join(R, "terrain_path_matte.png"), 3.0, 4, (143, 119, 86), (141, 117, 87)),
}
TAN = np.array([0.58, 0.49, 0.41], np.float32) ** (1 / 2.2)
LW = np.array([0.3, 0.59, 0.11], np.float32)
atlas = Image.open(os.path.join(SEAS, "fallen_leaves_atlas.png")).convert("RGBA")
CELL = atlas.width // 8
LEAVES = [atlas.crop((c * CELL, r * CELL, (c + 1) * CELL, (r + 1) * CELL)) for r in range(4) for c in range(8)]


def litter(rgb, meters, per_m2, seed, worn=False):
    """Lays leaves over rgb (h, w, 3 in 0..1). Deep litter goes down in layers, the lower ones darker and browner."""
    rng = np.random.default_rng(seed)
    n = rgb.shape[0]
    px = n / meters
    canvas = np.tile(rgb, (1, 1, 1)).copy()
    total = int(per_m2 * meters * meters)
    drifts = rng.uniform(0, n, (5, 2))                               # worn: a lane's leaves gather in hollows and ruts
    for i in range(total):
        depth = i / max(total - 1, 1)                                # 0 the first down, 1 the last
        size = rng.uniform(0.075, 0.13) * px / 0.8                   # the leaf fills about 0.8 of its cell
        s = max(6, int(round(size)))
        im = LEAVES[rng.integers(len(LEAVES))].resize((s, s), Image.LANCZOS).rotate(rng.uniform(0, 360), Image.BICUBIC, expand=True)
        squash = rng.uniform(0.62, 1.0)                              # many lie curled or tipped, not flat to the eye
        im = im.resize((im.width, max(4, int(im.height * squash))), Image.LANCZOS).rotate(rng.uniform(0, 360), Image.BICUBIC, expand=True)
        a = np.asarray(im, np.float32) / 255
        col, al = a[..., :3], a[..., 3:4]
        old = rng.uniform(0, 0.55) if per_m2 < 50 else rng.uniform(0.0, 0.35) + 0.45 * (1 - depth)    # dried toward brown
        if worn:
            old = rng.uniform(0.45, 0.95) if rng.random() < 0.85 else 0.25
        brown = (col * LW).sum(-1, keepdims=True) * np.array([1.30, 0.95, 0.60], np.float32)
        col = (col * (1 - old) + brown * old) * (rng.uniform(0.55, 0.85) if worn else rng.uniform(0.8, 1.1) if per_m2 < 50 else 0.62 + 0.42 * depth)
        x, y = rng.integers(n), rng.integers(n)
        if worn and rng.random() < 0.7:
            x, y = (drifts[rng.integers(len(drifts))] + rng.normal(0, 0.16 * px, 2)).astype(int)
        ys, xs = (np.arange(a.shape[0]) + y) % n, (np.arange(a.shape[1]) + x) % n
        # its shadow first, a centimeter down and to the right
        o = max(1, int(round(0.010 * px)))
        yy, xx = np.ix_((ys + o) % n, (xs + o) % n)
        canvas[yy, xx] *= 1 - 0.45 * al
        yy, xx = np.ix_(ys, xs)
        canvas[yy, xx] = canvas[yy, xx] * (1 - al) + col * al
    return canvas


def straw(rgb, seed):
    """Spring grass dried out: its own light and shade on straw colors, a little green left low down."""
    lum = (rgb * LW).sum(-1, keepdims=True)
    rel = lum / lum.mean()
    dry, old = np.array([0.60, 0.50, 0.27], np.float32), np.array([0.47, 0.44, 0.22], np.float32)
    k = np.clip((rel - 0.55) / 0.9, 0, 1)
    return np.clip((old * (1 - k) + dry * k) * (0.35 + 0.65 * rel), 0, 1)


def toned(rgb, tone):
    """The picture with its mean at `tone`, scaled so dark stays dark."""
    for _ in range(3):
        rgb = np.clip(rgb * (np.array(tone, np.float32) / 255 / rgb.reshape(-1, 3).mean(0)), 0, 1)
    return rgb


def save(rgb, name, folder):
    path = os.path.join(folder, name + ".png")
    was = Image.open(path if os.path.exists(path) else TONE[name][0])
    alpha = was.getchannel("A") if was.mode == "RGBA" else None
    im = Image.fromarray((rgb * 255 + 0.5).astype(np.uint8), "RGB")
    if alpha is not None:
        im.putalpha(alpha.resize(im.size))
    meta = PngImagePlugin.PngInfo()
    meta.add_text("flat", "1")
    dst = path if OUT is None else os.path.join(OUT, ("bright_" if folder == BRIGHT else "") + name + ".png")
    im.save(dst, pnginfo=meta)
    print(name, "bright" if folder == BRIGHT else "classic", np.round(rgb.reshape(-1, 3).mean(0) * 255))


ONLY = sys.argv[3:]                                                  # names to write; all when empty
for name, (src, meters, per_m2, classic, bright) in TONE.items():
    if ONLY and name not in ONLY:
        continue
    seed = sum(map(ord, name))
    base = np.asarray(Image.open(src).convert("RGB").resize((1024, 1024), Image.LANCZOS), np.float32) / 255
    ground = base * TAN if "path" in name else base if "forest" in name else straw(base, seed)
    ground = flatten(toned(ground, classic))
    out = litter(ground, meters, per_m2, seed, "path" in name)
    save(toned(flatten(out, 0.8), classic), name, SEAS)
    b = os.path.join(BRIGHT, name + ".png")
    if os.path.exists(b) or "path" in name:
        if bright is None:
            bright = tuple(np.asarray(Image.open(b).convert("RGB"), np.float32).reshape(-1, 3).mean(0))
        im = Image.fromarray((np.clip(out, 0, 1) * 255).astype(np.uint8)).filter(ImageFilter.MedianFilter(3))
        a = np.asarray(im, np.float32) / 255
        mean = a.reshape(-1, 3).mean(0)
        a = np.clip(mean + (a - mean) * (0.9 if "forest" in name or "path" in name else 0.72), 0, 1)
        save(toned(flatten(a, 0.9), bright), name, BRIGHT)
