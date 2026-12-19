"""Light, lived-in wear for the inside of the ranch house: see-through procedural decal textures
(the user asked for a house that "was being lived in", so no broken plaster, cobwebs or peeling paper).

Run: python3 -I build_house_decals.py <unity_art_dir>
Writes House/Textures/decal_*.png (RGBA):
  decal_stain    a brown water stain with a darker tide line (ceilings, under windows)
  decal_grime    soft dirt and soot (corners, along the floor, over the fireplace)
"""
import math, os, random, sys
import numpy as np
from PIL import Image, ImageDraw, ImageFilter

ART = sys.argv[1]
TEX = os.path.join(ART, "House", "Textures")
rng = np.random.default_rng(11)
random.seed(11)
S = 512


def noise(size, scale, octaves=4, seed=0):
    r = np.random.default_rng(seed)
    out = np.zeros((size, size), np.float32)
    amp, tot = 1.0, 0.0
    for o in range(octaves):
        n = max(2, int(size / scale * 2 ** o))
        small = r.random((n, n)).astype(np.float32)
        big = np.asarray(Image.fromarray((small * 255).astype(np.uint8)).resize((size, size), Image.BICUBIC), np.float32) / 255
        out += big * amp
        tot += amp
        amp *= 0.5
    return out / tot


def radial(size, power=1.0):
    y, x = np.mgrid[0:size, 0:size].astype(np.float32)
    d = np.hypot(x - size / 2, y - size / 2) / (size / 2)
    return np.clip(1 - d, 0, 1) ** power


def save(name, rgb, alpha):
    a = (np.clip(alpha, 0, 1) * 255).astype(np.uint8)
    img = Image.fromarray(np.dstack([np.clip(rgb, 0, 255).astype(np.uint8), a]), "RGBA")
    img.save(os.path.join(TEX, name + ".png"))
    print("RESULT decal", name)


# water stain: pale brown wash with a darker tide line
n = noise(S, 48, seed=2)
d = radial(S, 1.0) + (n - 0.5) * 0.5
wash = np.clip((d - 0.15) * 2.0, 0, 1)
tide = np.exp(-((d - 0.17) / 0.035) ** 2)
inner = np.exp(-((d - 0.42) / 0.03) ** 2) * 0.5
alpha = wash * 0.42 + tide * 0.7 + inner * 0.4
col = np.dstack([np.full((S, S), 128.0), np.full((S, S), 96.0), np.full((S, S), 60.0)]) * (0.9 + 0.2 * n[..., None])
save("decal_stain", col, alpha * (radial(S, 0.3) > 0.01))

# grime / soot: soft dark cloud, darker in the middle
n = noise(S, 40, seed=3)
alpha = np.clip(radial(S, 1.6) * 1.4 * (0.55 + 0.6 * n), 0, 0.85)
col = np.dstack([np.full((S, S), 38.0), np.full((S, S), 32.0), np.full((S, S), 26.0)])
save("decal_grime", col, alpha)
