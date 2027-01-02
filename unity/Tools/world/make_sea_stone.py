"""The sea city's masonry and tiles as stone that has stood under water for ages (B1984, build 3770: the walls were the town's
gray stone and cobbles behind a strong teal tint, clean and all one color). Pale lime stone, an olive film that starts in
the joints and spreads over the faces, mauve coralline crusts, a few rusty sponges and pale old scars.
python3 -I make_sea_stone.py <Assets/World/Art/Textures/Town>     writes mer_stone_diff.jpg and mer_mosaic_diff.jpg
From town_stone_diff.jpg and town_cobble_diff.jpg (their licenses stand in THIRD_PARTY_NOTICES.md); the growth is original."""
import os, sys
import numpy as np
from PIL import Image, ImageFilter

T = sys.argv[1]
N = 1024


def wavy(cells, seed):                                      # soft noise that repeats at the edges
    a = np.random.default_rng(seed).random((cells, cells), dtype=np.float32)
    t = np.pad(a, 3, mode="wrap")
    k = N // cells
    im = Image.fromarray(t).resize(((cells + 6) * k,) * 2, Image.BICUBIC)
    return np.asarray(im)[3 * k:3 * k + N, 3 * k:3 * k + N]


def fractal(seed, cells=(8, 16, 32, 64, 128)):
    f = sum(wavy(c, seed + c) * 0.62 ** k for k, c in enumerate(cells))
    f = f - f.min()
    r = np.argsort(np.argsort(f.ravel()))                   # as ranks: a cut at q covers exactly that share of the wall
    return (r / r.max()).reshape(f.shape).astype(np.float32)


def blurred(g, s):
    t = np.tile(g, (3, 3))
    im = Image.fromarray((np.clip(t, 0, 1) * 255).astype(np.uint8)).filter(ImageFilter.GaussianBlur(s))
    return np.asarray(im)[N:2 * N, N:2 * N] / 255.0


step = lambda a, b, x: np.clip((x - a) / (b - a), 0, 1) ** 2 * (3 - 2 * np.clip((x - a) / (b - a), 0, 1))
for src, out, seed, pale, film in (("town_stone_diff.jpg", "mer_stone_diff.jpg", 11, (0.70, 0.71, 0.64), 0.40), ("town_cobble_diff.jpg", "mer_mosaic_diff.jpg", 29, (0.64, 0.70, 0.65), 0.34)):
    a = np.asarray(Image.open(os.path.join(T, src)).convert("RGB").resize((N, N), Image.LANCZOS), np.float32) / 255
    g = a.mean(-1)
    wide = blurred(g, 60)
    g = np.clip(0.5 + (g - wide) * 1.15, 0, 1)
    g = np.where(g > 0.56, 0.56 + (g - 0.56) * 0.3, g)              # its light evened out: only stones and joints are left
    low = step(0.02, 0.2, blurred(g, 7) - g + 0.05)           # the joints
    hue = (a / a.mean(-1, keepdims=True) - 1) * 0.55 + 1
    stone = np.array(pale) * (0.35 + 1.3 * g[..., None]) * hue * (0.9 + 0.2 * wavy(8, seed)[..., None])
    f1, f2, f3 = fractal(seed + 1), fractal(seed + 2, (16, 32, 64, 128)), fractal(seed + 3, (16, 32, 64, 128))
    speck = np.random.default_rng(seed).random((N, N)).astype(np.float32)
    speck = blurred(speck, 1.2)
    speck = (speck - speck.mean()) / speck.std()
    m = np.clip(step(1 - film - 0.35, 1 - film + 0.35, f1 + 0.16 * low + 0.05 * speck) * 0.66 + 0.35 * low, 0, 0.9)[..., None]
    green = np.array([0.33, 0.38, 0.24]) * (0.55 + 0.9 * g[..., None]) * (1 + 0.14 * speck[..., None]) * (0.8 + 0.4 * f2[..., None])
    rgb = stone * (1 - m) + green * m
    c = (step(0.90, 1.0, f2 + 0.02 * speck) * 0.7)[..., None]                       # coralline crusts
    rgb = rgb * (1 - c) + np.array([0.46, 0.33, 0.37]) * (0.6 + 0.8 * g[..., None]) * (1 + 0.1 * speck[..., None]) * c
    c = (step(0.965, 1.0, f3 + 0.01 * speck) * 0.7)[..., None]                       # rusty sponges
    rgb = rgb * (1 - c) + np.array([0.50, 0.35, 0.20]) * (0.6 + 0.8 * g[..., None]) * c
    c = (step(0.90, 1.0, 1 - f3 + 0.02 * speck) * 0.4)[..., None]                       # pale scars
    rgb = rgb * (1 - c) + np.array([0.74, 0.74, 0.68]) * (0.5 + g[..., None]) * c
    Image.fromarray((np.clip(rgb, 0, 1) * 255).astype(np.uint8)).save(os.path.join(T, out), quality=90)
    print(out, (rgb.mean((0, 1)) * 255).round())
