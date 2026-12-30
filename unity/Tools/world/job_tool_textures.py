"""Textures of the city jobs' hand tools (B1810; models: build_job_tools.py).

Run:  python3 -I job_tool_textures.py <dir with the Poly Haven downloads> <out dir>
  e.g. python3 -I Tools/world/job_tool_textures.py /tmp/jt/tex Assets/Jobs/Resources/JobTools/Tex

Five come from Poly Haven textures (CC0, polyhaven.com), 1k Diffuse JPGs fetched by id from api.polyhaven.com/files/<id>:
  ash_veneer -> wood_handle (turned so the grain runs up the picture), rough_wood -> wood_crate and wood_dark (warmed),
  brown_leather -> leather, rough_linen -> cloth (its blue dye taken out), thatch_roof_angled -> hay (its gray straw
  turned to hay gold), rusty_metal_02 -> the wear pattern of steel and galv.
The rest are drawn here: bristle (fine dark hairs), paper (creased kraft) and twine (twisted orange baling twine).
All 512 px, grain running up the picture (v), which is how build_job_tools.py lays its texture coordinates.
"""
import os
import sys

import numpy as np
from PIL import Image, ImageFilter

SRC, OUT = sys.argv[1], sys.argv[2]
os.makedirs(OUT, exist_ok=True)
N = 512
rng = np.random.default_rng(11)


def load(name, turn=False):
    im = Image.open(os.path.join(SRC, name + ".jpg")).convert("RGB").resize((N, N), Image.LANCZOS)
    if turn:
        im = im.rotate(90)
    return np.asarray(im).astype(np.float32) / 255.0


def lum(a):
    return a[..., 0] * 0.3 + a[..., 1] * 0.59 + a[..., 2] * 0.11


def save(name, a):
    Image.fromarray((np.clip(a, 0, 1) * 255).astype(np.uint8)).save(os.path.join(OUT, name + ".jpg"), quality=88)
    print("RESULT", name, tuple(round(float(x), 2) for x in a.reshape(-1, 3).mean(0)))


def tint(l, dark, light, contrast=1.0):
    """A gray picture between two colors, around its own middle."""
    l = np.clip((l - l.mean()) * contrast + 0.5, 0, 1)[..., None]
    return np.array(dark)[None, None] * (1 - l) + np.array(light)[None, None] * l


def blur_noise(scale, octaves=3):
    out = np.zeros((N, N), np.float32)
    for o in range(octaves):
        s = max(2, int(scale / 2 ** o))
        small = rng.random((N // s + 2, N // s + 2)).astype(np.float32)
        im = Image.fromarray((small * 255).astype(np.uint8)).resize((N, N), Image.BICUBIC)
        out += np.asarray(im).astype(np.float32) / 255.0 / 2 ** o
    # Made to repeat without a seam (it is laid along handles several times over): faded into a half-shifted copy of
    # itself toward the edges.
    t = 1 - np.abs(np.linspace(-1, 1, N, dtype=np.float32))
    w = np.clip(np.minimum(t[:, None], t[None, :]) * 2.5, 0, 1)
    out = out * w + np.roll(out, (N // 2, N // 2), (0, 1)) * (1 - w)
    return (out - out.min()) / (out.max() - out.min())


# Ash for the handles: pale, with darker grime where hands have been.
ash = load("ash_veneer", turn=True)
grime = blur_noise(160)[..., None]
save("wood_handle", tint(lum(ash), (0.42, 0.29, 0.16), (0.74, 0.58, 0.38), 3.2) * (0.86 + 0.14 * grime))

# Rough sawn boards for the crate, warmed from weathered gray; the posts a shade darker.
rough = lum(load("rough_wood"))
save("wood_crate", tint(rough, (0.34, 0.23, 0.13), (0.9, 0.72, 0.5), 1.7))      # lighter: it read near black in Unity shade
save("wood_dark", tint(rough, (0.24, 0.16, 0.09), (0.7, 0.54, 0.35), 1.7))

save("leather", load("brown_leather") * np.array((0.82, 0.78, 0.75))[None, None] * (0.8 + 0.2 * blur_noise(90)[..., None]))

# Cotton bandage: the linen's weave without its dye.
lin = lum(load("rough_linen"))
# Its threads are drawn over it too (a crepe bandage's ribs run along the strip), or it reads as plain white.
ribs = (np.sin(np.arange(N) / N * 2 * np.pi * 42)[None, :] * 0.5 + 0.5) * (np.sin(np.arange(N) / N * 2 * np.pi * 64)[:, None] * 0.25 + 0.75)
cloth = tint(lin, (0.6, 0.58, 0.52), (0.97, 0.96, 0.92), 3.4) * (0.89 + 0.11 * ribs[..., None]) * (0.93 + 0.07 * blur_noise(140)[..., None])
save("cloth", cloth)

# Hay: the straw's strands, gold with greener and browner stalks among them.
th = lum(load("thatch_roof_angled"))
hay = tint(th, (0.3, 0.24, 0.09), (0.93, 0.8, 0.46), 1.5)
green = blur_noise(40)[..., None]
hay = hay * (1 - 0.22 * green) + hay * np.array((0.8, 0.95, 0.6))[None, None] * (0.22 * green)
save("hay", hay)

# Steel: dark forged metal, rubbed bright along its length, with a little rust in the pits.
rust = load("rusty_metal_02")
pits = np.clip((rust[..., 0] - rust[..., 2]) * 2.2, 0, 1)[..., None]
streak = np.repeat(rng.random((1, N)).astype(np.float32), N, 0)
streak = np.asarray(Image.fromarray((streak * 255).astype(np.uint8)).filter(ImageFilter.GaussianBlur(0.8))).astype(np.float32) / 255.0
wear = blur_noise(120)[..., None]
steel = np.array((0.4, 0.4, 0.42))[None, None] * (0.85 + 0.3 * wear) + (streak[..., None] - 0.5) * 0.05
steel = steel * (1 - 0.18 * pits) + np.array((0.36, 0.24, 0.15))[None, None] * (0.18 * pits)
save("steel", steel)

# Galvanized: light gray with the zinc's soft crystal patches, dulled and water-stained low down.
span = np.asarray(Image.fromarray((rng.random((N // 5, N // 5)) * 255).astype(np.uint8)).resize((N, N), Image.BICUBIC).filter(ImageFilter.GaussianBlur(1.2))).astype(np.float32) / 255.0
galv = np.array((0.64, 0.66, 0.68))[None, None] * (0.93 + 0.1 * span[..., None]) * (0.9 + 0.12 * wear)
galv = galv * (1 - 0.12 * pits) + np.array((0.52, 0.49, 0.44))[None, None] * (0.12 * pits)
save("galv", galv)

# Bristles: fine hairs running up the picture, each column its own shade, a little wavy.
cols = rng.random(N).astype(np.float32)
hair = np.zeros((N, N), np.float32)
y = np.arange(N)
for x in range(N):
    shift = (np.sin(y / 37.0 + cols[x] * 40) * 1.6).astype(int)
    hair[y, (x + shift) % N] = cols[x]
hair = np.asarray(Image.fromarray((hair * 255).astype(np.uint8)).filter(ImageFilter.GaussianBlur(0.5))).astype(np.float32) / 255.0
save("bristle", tint(hair, (0.03, 0.02, 0.015), (0.36, 0.27, 0.17), 1.3))

# Kraft paper: even brown, its fibers, a faint laid line, soft handling marks and a few sharp creases.
shade = blur_noise(200, 2)
fiber = rng.random((N, N)).astype(np.float32)
fiber = np.asarray(Image.fromarray((fiber * 255).astype(np.uint8)).filter(ImageFilter.GaussianBlur(0.6))).astype(np.float32) / 255.0
lines = (np.sin(np.arange(N) / 1.6)[None, :] * 0.5 + 0.5) * 0.025
fold = np.zeros((N, N), np.float32)
yy0, xx0 = np.mgrid[0:N, 0:N].astype(np.float32)
for _ in range(7):
    ang, off = rng.uniform(0, np.pi), rng.uniform(0, N)
    dist = np.abs((xx0 * np.cos(ang) + yy0 * np.sin(ang)) % N - off)
    fold += np.exp(-(dist / 1.3) ** 2) * rng.uniform(0.4, 1.0)
paper = np.array((0.66, 0.5, 0.33))[None, None] * (0.9 + 0.1 * shade[..., None] + lines[..., None] + (fiber[..., None] - 0.5) * 0.09 - 0.1 * np.clip(fold, 0, 1)[..., None])
save("paper", paper)

# Baling twine: twisted strands, running up the picture.
yy, xx = np.mgrid[0:N, 0:N].astype(np.float32)
twist = np.sin((xx * 3.0 + yy) / N * 2 * np.pi * 8) * 0.5 + 0.5
save("twine", tint(twist * 0.7 + rng.random((N, N)).astype(np.float32) * 0.3, (0.5, 0.22, 0.05), (0.95, 0.6, 0.25), 1.2))
