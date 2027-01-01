"""Rust, chipped drum paint and galvanized steel for what used to be one flat color each (B1984): Textures/Town/town_rust_diff.jpg,
town_drum_diff.jpg and town_galv_diff.jpg, one meter to a tile. Each keeps the average color its material had, except that the
drums' blue is duller than the toy blue it was.

Rust and chips come from Poly Haven's rust_coarse_01 and rusty_metal_04 (CC0); the zinc's crystals are drawn here.

Run from unity/: python3 -I Tools/world/make_metals.py [folder for downloads]
"""
import os, sys, urllib.request
import numpy as np
from PIL import Image
from scipy.ndimage import gaussian_filter
from scipy.spatial import cKDTree

OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "Assets", "World", "Art", "Textures", "Town")
CACHE = sys.argv[1] if len(sys.argv) > 1 else "/tmp/ph"
N = 512


def get(name):
    path = os.path.join(CACHE, "%s_diff_1k.jpg" % name)
    if not os.path.exists(path):
        os.makedirs(CACHE, exist_ok=True)
        req = urllib.request.Request("https://dl.polyhaven.org/file/ph-assets/Textures/jpg/1k/%s/%s_diff_1k.jpg" % (name, name), headers={"User-Agent": "asset-fetch"})
        open(path, "wb").write(urllib.request.urlopen(req, timeout=60).read())
    return np.asarray(Image.open(path).convert("RGB").resize((N, N), Image.LANCZOS), float)


def even(a, far=70):
    """The same picture without its big light and dark patches, which would repeat; mean 1."""
    light = np.maximum(a @ (.3, .59, .11), 5.0)
    flat = a / gaussian_filter(light, far, mode="wrap")[..., None]
    return flat / flat.reshape(-1, 3).mean(0)


def save(name, a):
    Image.fromarray(np.clip(a + .5, 0, 255).astype(np.uint8)).save(os.path.join(OUT, name), quality=90)
    print(name, a.reshape(-1, 3).mean(0).round())


rng = np.random.default_rng(1984)
noise = lambda s: (lambda g: g / g.std())(gaussian_filter(rng.standard_normal((N, N)), s, mode="wrap"))
coat = even(get("rust_coarse_01"))
rust = np.array((102.0, 56.0, 31.0)) * coat ** 1.25
save("town_rust_diff.jpg", rust)

metal = get("rusty_metal_04")
bare = gaussian_filter((metal[..., 0] - metal[..., 2]) / (metal.sum(-1) + 20), 0.7, mode="wrap")      # how rusty each spot is
bare = bare - gaussian_filter(bare, 60, mode="wrap") + 0.012 * noise(40)
edge = np.quantile(bare, 0.86)
chip = np.clip((bare - edge) / 0.03, 0, 1)[..., None]
stain = np.clip(gaussian_filter(chip[..., 0], (14, 3), mode="wrap") * 1.3, 0, 0.55)[..., None]         # rust runs down from a chip
paint = np.array((47.0, 76.0, 108.0)) * (1 + 0.05 * noise(30) + 0.03 * noise(5) + 0.02 * noise(1))[..., None]
save("town_drum_diff.jpg", (paint * (1 - stain) + rust * 1.1 * stain) * (1 - chip) + rust * chip)

pts = rng.random((900, 2)) * N                                                                         # zinc crystals, 3 cm across
tone = rng.normal(0, 1, 900)
tree = cKDTree(np.concatenate([pts + (i * N, j * N) for i in (-1, 0, 1) for j in (-1, 0, 1)]))
yy, xx = np.mgrid[:N, :N]
near = tree.query(np.stack([yy.ravel(), xx.ravel()], 1))[1] % 900
g = 0.66 * (1 + 0.055 * gaussian_filter(tone[near].reshape(N, N), 0.8, mode="wrap") + 0.05 * noise(45) + 0.02 * noise(2))
save("town_galv_diff.jpg", g[..., None] * np.array((0.985, 1.0, 1.015)) * 255)
