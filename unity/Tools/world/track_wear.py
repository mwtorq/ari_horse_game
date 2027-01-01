"""Harrowed footing for the training tracks and the training farm's rings (B2224). They were one even sheet of brown dirt.
Writes Assets/World/Art/Textures/track_wear.png: 8 m across and 16 m along, repeating both ways, drawn over the ground as
darker and lighter (middle gray = no change) by World/StreetWear. TrainingBuild.cs lays it. u 0 is the inside rail's side,
where horses keep to. Run from unity/: python3 Tools/world/track_wear.py
"""
import math, os, sys
import numpy as np
from PIL import Image
from scipy.ndimage import gaussian_filter

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from street_wear import stamp

W, H, ACROSS, ALONG = 512, 1024, 8.0, 16.0
OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "Assets/World/Art/Textures/track_wear.png")


def noise(rng, sy, sx):
    a = gaussian_filter(rng.standard_normal((H, W)), (sy, sx), mode="wrap")
    return (a - a.mean()) / a.std()


def prints(pic, x, y, size, depth, turn):
    """One hoof print, whole across the picture's left and right edges too."""
    wide = np.zeros((H, W * 3))
    stamp(wide, y, x + W, 0.075 * H / ALONG * size, 0.062 * W / ACROSS * size, turn, depth, 0.045)
    pic += wide[:, :W] + wide[:, W:2 * W] + wide[:, 2 * W:]


def main():
    rng = np.random.default_rng(2224)
    px, py = W / ACROSS, H / ALONG
    u = (np.arange(W) + 0.5) / W
    t = np.arange(H)[:, None] / H * 2 * math.pi
    patch, crumb, grain = noise(rng, 70, 40), noise(rng, 5, 5), noise(rng, 1.6, 1.3)
    # The harrow's tines: fine furrows side by side, wandering a little as the tractor does, blurred where it passed twice.
    wander = 0.16 * np.sin(t + 0.7) + 0.07 * np.sin(3 * t + 2.0)
    furrow = np.sin(2 * math.pi * (80 * u[None, :] + 10 * wander) + 0.55 * crumb)
    keep = np.clip(0.62 + 0.34 * patch, 0.15, 1.0)
    out = 0.055 * furrow * keep
    # where one pass meets the next, a low ridge of pushed-up dirt
    for mid in (0.02, 0.36, 0.69):
        d = (u[None, :] - mid - wander / 8 + 0.5) % 1 - 0.5
        out += 0.075 * np.exp(-(d / 0.007) ** 2) - 0.06 * np.exp(-((d - 0.013) / 0.008) ** 2)
    # Horses go round near the inside rail, a few farther out: each stride is four prints close together.
    for lane, count, deep in ((0.14, 4, 0.18), (0.25, 3, 0.16), (0.45, 2, 0.14), (0.72, 2, 0.12)):
        for _ in range(count):
            y, off = rng.uniform(0, 60), rng.normal(0, 0.025)
            strides = int(H // (3.1 * py))
            for k in range(strides):
                at = y + k * H / strides
                x = (lane + off + 0.012 * math.sin(at / H * 2 * math.pi * 2 + lane * 9)) * W
                for dx, dy in ((-0.12, 0.0), (0.10, 0.42), (-0.10, 0.95), (0.13, 1.45)):
                    prints(out, x + (dx + rng.normal(0, 0.03)) * px, at + (dy + rng.normal(0, 0.06)) * py, rng.uniform(0.9, 1.12),
                           deep * rng.uniform(0.7, 1.15), rng.normal(0, 0.16))
    inside = np.exp(-(((u - 0.19 + 0.5) % 1 - 0.5) / 0.14) ** 2)[None, :]           # looser and a little darker where they go
    out += -0.045 * inside * (0.8 + 0.3 * patch) + 0.03 * patch + 0.022 * crumb + 0.03 * grain
    out -= out.mean()
    Image.fromarray(np.clip(128 + out * 255, 0, 255).astype(np.uint8)).save(OUT, optimize=True)
    print("track_wear.png", os.path.getsize(OUT) // 1024, "KB, spread", (out * 255).std().round(1))


main()
