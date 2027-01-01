"""The bright look's winter ground (B1984): real snow grain with fine dry stems, and under the trees brown leaves and twigs.

The painted ones it replaces were lavender, (192,195,227), with straw tufts drawn as little V marks that read as bird tracks
(build 3756, style-winter-cave). The snow's grain comes from world_snow_diff.png in the same folder and the leaves from the
seasons' fallen_leaves_atlas.png. Everything on the snow is small and evenly spread, so nothing repeats in a grid.
The snow's color has to stay pale and bluer than it is red: StyleTerrainPasses tells snow from stone by that.
The everyday look's own winter ground (Rider/Resources/Seasons) had olive patches as wide as a bucket, the same few in every
3 m tile (season-yard-winter and season-overlook-winter), so it is made here too, in its own whiter snow.
Run from unity/:  python3 -I Tools/style/real_snow.py Assets/Style/Resources/Style/Tex"""
import os, sys
import numpy as np
from PIL import Image, ImageDraw, ImageFilter, PngImagePlugin

OUT = sys.argv[1]
SEASONS = os.path.join(OUT, "..", "..", "..", "..", "Rider", "Resources", "Seasons")
LOOKS = ((OUT, (193, 197, 206), 0.9), (SEASONS, (225, 230, 238), 1.1))      # folder, snow, strength of its grain
# name: meters across a tile, stems per square meter, leaves per square meter, twigs per square meter
GROUND = {"ranch_grass_winter": (3.0, 26, 0, 0), "ranch_dry_winter": (3.0, 34, 0, 0), "world_grass_winter": (3.4, 24, 0, 0),
          "world_meadow_winter": (4.5, 32, 0, 0), "world_forest_winter": (4.0, 3, 7, 2.5)}
atlas = Image.open(os.path.join(SEASONS, "fallen_leaves_atlas.png")).convert("RGBA")
CELL = atlas.width // 8
LEAVES = [atlas.crop((c * CELL, r * CELL, (c + 1) * CELL, (r + 1) * CELL)) for r in range(4) for c in range(8)]


def wave(n, seed, low, high):
    """Soft noise that repeats cleanly at the tile's edge; 0 to 1, evenly spread."""
    rng = np.random.default_rng(seed)
    f = np.fft.fftfreq(n) * n
    r = np.hypot(*np.meshgrid(f, f))
    v = np.real(np.fft.ifft2(np.fft.fft2(rng.standard_normal((n, n))) * ((r >= low) & (r <= high))))
    return np.argsort(np.argsort(v.ravel())).reshape(n, n) / (n * n - 1.0)


def wrapped(size, n, x, y, draw):
    """Calls draw(dx, dy) for every copy of something at x, y that shows in the tile."""
    for dx in (-n, 0, n):
        for dy in (-n, 0, n):
            if -size < x + dx < n + size and -size < y + dy < n + size:
                draw(x + dx, y + dy)


def stems(layer, n, px, count, rng, length, width, colors):
    """Dry stems lying on the snow: thin, a little bent, each its own straw brown."""
    d = ImageDraw.Draw(layer)
    for _ in range(count):
        x, y, a = rng.uniform(0, n), rng.uniform(0, n), rng.uniform(0, 2 * np.pi)
        l, bend = rng.uniform(*length) * px, rng.uniform(-0.5, 0.5)
        c = np.array(colors[rng.integers(len(colors))]) * rng.uniform(0.8, 1.1)
        t = np.linspace(0, 1, 6)
        ang = a + bend * t
        xs, ys = np.cumsum(np.cos(ang)) * l / 6, np.cumsum(np.sin(ang)) * l / 6
        ink = tuple(int(v) for v in np.clip(c, 0, 255)) + (int(rng.uniform(120, 235)),)
        w = max(1, int(round(rng.uniform(*width) * px)))
        wrapped(l, n, x, y, lambda u, v: d.line([(u + p, v + q) for p, q in zip(xs, ys)], fill=ink, width=w))


grain = np.asarray(Image.open(os.path.join(OUT, "world_snow_diff.png")).convert("L"), np.float64)
grain = grain / grain.mean()
for i, (name, (meters, straw, leaves, twigs)) in enumerate(GROUND.items()):
    n, k = grain.shape[0], 2                                          # drawn twice as large, then made smaller
    px, rng = n * k / meters, np.random.default_rng(500 + i)
    g = np.roll(np.rot90(grain, i % 4), (137 * i, 211 * i), (0, 1))
    soft = (1 + 0.02 * (wave(n, 40 + i, 2, 6) - 0.5))[..., None]
    layer = Image.new("RGBA", (n * k, n * k), (120, 104, 72, 0))
    area = meters * meters
    stems(layer, n * k, px, int(straw * area), rng, (0.02, 0.07), (0.0015, 0.003), [(158, 136, 88), (138, 116, 74), (172, 152, 106)])
    stems(layer, n * k, px, int(twigs * area), rng, (0.06, 0.20), (0.003, 0.006), [(84, 66, 50), (102, 84, 66)])
    for _ in range(int(leaves * area)):
        im = LEAVES[rng.integers(len(LEAVES))]
        s = int(rng.uniform(0.06, 0.10) * px / 0.8)
        im = im.resize((s, max(4, int(s * rng.uniform(0.6, 1)))), Image.LANCZOS).rotate(rng.uniform(0, 360), Image.BICUBIC, expand=True)
        a = np.asarray(im, np.float32).copy()
        lum = a[..., :3].mean(2, keepdims=True)
        a[..., :3] = np.clip(a[..., :3] * 0.25 + lum * np.array([1.02, 0.78, 0.54]) * 0.75, 0, 255) * rng.uniform(0.75, 1.05)
        a[..., 3] *= rng.uniform(0.55, 1.0)                           # some lie under a skin of snow
        im = Image.fromarray(a.astype(np.uint8), "RGBA")
        wrapped(s * 2, n * k, int(rng.integers(n * k)), int(rng.integers(n * k)), lambda u, v: layer.paste(im, (u, v), im.getchannel("A")))
    lay = np.asarray(layer.resize((n, n), Image.LANCZOS), np.float64)
    al = lay[..., 3:] / 255
    near = np.asarray(Image.fromarray(np.tile(lay[..., 3], (3, 3)).astype(np.uint8)).filter(ImageFilter.GaussianBlur(3)), np.float64)[n:2 * n, n:2 * n]
    shade = 1 - 0.22 * np.clip(np.roll(near, (2, 2), (0, 1)) / 255, 0, 1)[..., None]                # the soft dent each one lies in
    for folder, color, strength in LOOKS:
        path = os.path.join(folder, name + ".png")
        was = Image.open(path)
        snow = np.array(color, np.float64) * (1 + (g - 1) * strength)[..., None] * soft
        out = snow * shade * (1 - al) + lay[..., :3] * al
        im = Image.fromarray(np.round(np.clip(out, 0, 255)).astype(np.uint8), "RGB")
        if was.mode == "RGBA":
            im.putalpha(was.getchannel("A").resize(im.size))
        info = PngImagePlugin.PngInfo()
        info.add_text("flat", "1")
        im.save(path, pnginfo=info, optimize=True)
        print(name, out.reshape(-1, 3).mean(0).round(), "covered", round(float(al.mean()), 3))
