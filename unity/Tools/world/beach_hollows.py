"""Hollows in the beaches' sand (B1984): world_beach_diff.png and world_beach_nor.jpg again, after make_beach_sand.py.

The sand was right up close and flat as a carpet from a rider's height. A dry beach that people and horses cross is all soft
hollows and low ridges a hand deep: they go into the relief and, faintly, into the color (a hollow lies in a little shade).
The average color stays as it was. Every run starts from the two pictures of SOURCE_REV, so it can be tuned and run again.

python3 -I Tools/world/beach_hollows.py   (run from unity/; needs numpy and pillow)"""
import io
import subprocess

import numpy as np
from PIL import Image, PngImagePlugin

SOURCE_REV, T, N, SPAN = "3608fb5320828e180a050b24f03e1d9fdcc69558", "Assets/World/Art/Textures/world_beach_", 1024, 5.0
SCALE = 0.4                                                                   # the layer's normalScale (WorldBuilder.cs), made up for here
rng = np.random.default_rng(2027)
read = lambda f: Image.open(io.BytesIO(subprocess.run(["git", "show", f"{SOURCE_REV}:./{T}{f}"], capture_output=True, check=True).stdout))
color, relief = read("diff.png"), read("nor.jpg")
rgb = np.asarray(color.convert("RGBA"), float)
nor = np.asarray(relief.convert("RGB").resize((N, N), Image.LANCZOS), float) / 127.5 - 1

fy, fx = np.meshgrid(np.fft.fftfreq(N, SPAN / N), np.fft.fftfreq(N, SPAN / N), indexing="ij")
rate = np.hypot(fx, fy)                                                       # waves a meter


def soft(size):
    """Smooth noise about size meters wide that repeats with the tile, spread 1."""
    a = np.fft.ifft2(np.fft.fft2(rng.normal(size=(N, N))) * np.exp(-(rate * size) ** 2 * 2.2)).real
    return (a - a.mean()) / a.std()


yy, xx = np.mgrid[:N, :N] * (SPAN / N)
high = 0.010 * soft(0.9) + 0.0055 * soft(0.34) + 0.0016 * soft(0.1)           # meters
bend_x, bend_y = 0.035 * soft(0.25), 0.035 * soft(0.25)                       # no hollow is a clean oval
for k in range(64):                                                           # old steps, worn and half blown full
    cx, cy, a = rng.uniform(0, SPAN), rng.uniform(0, SPAN), rng.uniform(0, np.pi)
    dx = (xx + bend_x - cx + SPAN / 2) % SPAN - SPAN / 2
    dy = (yy + bend_y - cy + SPAN / 2) % SPAN - SPAN / 2
    along, across = dx * np.cos(a) + dy * np.sin(a), dy * np.cos(a) - dx * np.sin(a)
    r = np.hypot(along / rng.uniform(0.13, 0.19), across / rng.uniform(0.075, 0.12))
    deep = rng.uniform(0.008, 0.026)
    high += deep * (-np.exp(-r ** 2 * 1.3) + 0.42 * np.exp(-((r - 1.45) / 0.42) ** 2))      # the sand it pushed up stands round it

slope = lambda ax: (np.roll(high, -1, ax) - np.roll(high, 1, ax)) / (2 * SPAN / N)
gx, gy = slope(1) / SCALE, -slope(0) / SCALE                                  # rows run down the picture, v runs up
z = np.maximum(nor[..., 2], 0.2)
bump = np.dstack([nor[..., 0] / z - gx, nor[..., 1] / z - gy, np.ones((N, N))])
bump /= np.linalg.norm(bump, axis=-1, keepdims=True)

wide = np.fft.ifft2(np.fft.fft2(high) * np.exp(-(rate * 0.5) ** 2 * 2.2)).real
shade = 1 + np.clip((high - wide) / 0.02, -1, 1) * 0.085
out = rgb[..., :3] * shade[..., None]
out *= rgb[..., :3].reshape(-1, 3).mean(0) / out.reshape(-1, 3).mean(0)
note = PngImagePlugin.PngInfo()
note.add_text("flat", "1")                                                    # already evened out: flatten_ground_tiles.py leaves it alone
Image.fromarray(np.dstack([out.clip(0, 255), rgb[..., 3]]).round().astype(np.uint8), "RGBA").convert(color.mode).save(T + "diff.png", pnginfo=note, optimize=True)
Image.fromarray(((bump + 1) * 127.5).round().clip(0, 255).astype(np.uint8)).resize(relief.size, Image.LANCZOS).save(T + "nor.jpg", quality=92)
print("hollows: height", high.min().round(3), "to", high.max().round(3), "m, steepest", np.abs(gx * SCALE).max().round(2), "sizes", color.size, color.mode, relief.size)
