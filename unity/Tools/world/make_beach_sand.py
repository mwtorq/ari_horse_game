"""The beaches' sand (B1984): world_beach_diff.png and world_beach_nor.jpg, 1024 px for 5 m of ground.

The picture before was an aerial photo of 15 m of stony coast laid at 5 m, so from a rider's height Driftwood Cove stood on
chalky rubble. This one is trodden dry sand at its true size: Poly Haven's "Playground Sand" (CC0), its leaves taken out,
laid in overlapping patches so its two meters do not repeat as a square, with a few shell chips and pebbles pressed in.
The average color is kept as it was, so a beach is as light as before.

python3 -I Tools/world/make_beach_sand.py <playground_sand_diff.jpg> <playground_sand_nor_gl.jpg>   (run from unity/)"""
import sys

import numpy as np
from PIL import Image, ImageFilter, PngImagePlugin

T, N, SPAN, REAL = "Assets/World/Art/Textures/world_beach_", 1024, 5.0, 2.07
rng = np.random.default_rng(1984)
size = round(N * REAL / SPAN)
old = Image.open(T + "diff.png")
keep = np.asarray(old.convert("RGBA"), float)
mean = keep[..., :3].reshape(-1, 3).mean(0)

raw = Image.open(sys.argv[1]).convert("RGB")
big = np.asarray(raw, float)
smooth = np.asarray(raw.filter(ImageFilter.MedianFilter(5)).resize((256, 256)).filter(ImageFilter.MedianFilter(13)).resize(raw.size, Image.BICUBIC), float)
odd = (np.abs(big - smooth).max(-1) > 34) | (np.ptp(big, axis=-1) > np.ptp(smooth, axis=-1) + 16)      # leaves, twigs and litter
odd = np.asarray(Image.fromarray((odd * 255).astype(np.uint8)).filter(ImageFilter.MaxFilter(9)).filter(ImageFilter.GaussianBlur(3)), float)[..., None] / 255
grain = big - np.asarray(raw.filter(ImageFilter.GaussianBlur(3)), float)
fill = smooth + np.roll(grain, (raw.size[1] // 3, raw.size[0] // 5), (0, 1)) * (1 - np.roll(odd, (raw.size[1] // 3, raw.size[0] // 5), (0, 1)))
sand = np.asarray(Image.fromarray((big * (1 - odd) + fill * odd).clip(0, 255).astype(np.uint8)).resize((size, size), Image.LANCZOS), float)
nor = np.asarray(Image.open(sys.argv[2]).convert("RGB").resize((size, size), Image.LANCZOS), float) / 127.5 - 1
flat = np.asarray(Image.fromarray((odd[..., 0] * 255).astype(np.uint8)).resize((size, size)), float)[..., None] / 255
nor = nor * (1 - flat) + np.array([0, 0, 1.0]) * flat


def noise(cells):
    """Smooth noise that repeats with the tile."""
    g = np.tile(rng.normal(size=(cells, cells)), (3, 3))
    im = Image.fromarray(g.astype(np.float32)).resize((3 * N, 3 * N), Image.BICUBIC)
    return np.asarray(im)[N:2 * N, N:2 * N]


yy, xx = np.mgrid[:N, :N]
pick = np.stack([noise(7) + 0.35 * noise(19) for _ in range(6)])
w = np.exp(9 * (pick - pick.max(0)))
w /= w.sum(0)
out, bump = np.zeros((N, N, 3)), np.zeros((N, N, 3))
for k in range(6):
    dy, dx = rng.integers(0, size, 2)
    fx, fy = (1, -1)[k % 2], (1, -1)[k // 2 % 2]                              # mirrored patches: no two look alike
    u, v = (fx * (xx + dx)) % size, (fy * (yy + dy)) % size
    out += w[k][..., None] * sand[v, u]
    bump += w[k][..., None] * nor[v, u] * np.array([fx, fy, 1.0])
# close the tile: its rim is laid over with the same sand taken half a tile away
for a in (0, 1):
    d = (xx if a else yy)
    t = np.clip(np.minimum(d, N - 1 - d) / 80.0 + 0.25 * noise(23), 0, 1)
    t = np.where(np.minimum(d, N - 1 - d) < 6, 0, t)[..., None]
    t = t * t * (3 - 2 * t)
    out, bump = out * t + np.roll(out, N // 2, a) * (1 - t), bump * t + np.roll(bump, N // 2, a) * (1 - t)

big = np.asarray(Image.fromarray(np.tile(out, (3, 3, 1)).clip(0, 255).astype(np.uint8)).filter(ImageFilter.GaussianBlur(28)), float)[N:2 * N, N:2 * N]
out = big.mean((0, 1)) + (big - big.mean((0, 1))) * 0.25 + (out - big) * 1.9     # no blotches that would repeat every 5 m; the trodden relief reads
# loose, wind-laid grain between the treads, and the small pocks that dry sand keeps, lit from the upper left in the relief too
pocks = sum(noise(c) * a for c, a in ((90, 0.5), (150, 0.8), (260, 0.8), (400, 0.5)))
out *= 1 + (pocks * 0.022 + rng.normal(size=(N, N)) * 0.022)[..., None]
gy, gx = (np.roll(pocks, -1, 0) - np.roll(pocks, 1, 0)), (np.roll(pocks, -1, 1) - np.roll(pocks, 1, 1))
bump[..., :2] = bump[..., :2] * 1.6 + np.stack([-gx, gy], -1) * 0.075
chips = np.zeros((N, N))
for k in range(420):                                                          # shell chips and pebbles, 4 to 16 mm across
    cx, cy, r, sq, an = rng.uniform(0, N), rng.uniform(0, N), rng.uniform(0.5, 1.7) * (1.5 if k % 23 == 0 else 1), rng.uniform(0.45, 1), rng.uniform(0, 3.14)
    x0, y0 = np.arange(int(cx) - 5, int(cx) + 6), np.arange(int(cy) - 5, int(cy) + 6)
    gx, gy = np.meshgrid(x0 - cx, y0 - cy)
    a, b = gx * np.cos(an) + gy * np.sin(an), (gy * np.cos(an) - gx * np.sin(an)) / sq
    m = np.clip(r - np.hypot(a, b) + 0.5, 0, 1)[..., None]
    tone = out.mean((0, 1)) * (rng.uniform(1.18, 1.38) if k % 3 else rng.uniform(0.45, 0.7))
    iy, ix = np.ix_(y0 % N, x0 % N)
    out[iy, ix] = out[iy, ix] * (1 - m) + tone * m
have = out.reshape(-1, 3).mean(0)
out = mean + (out - have) * (mean / have)
for _ in range(4):
    out = np.clip(out, 0, 255)
    out *= mean / out.reshape(-1, 3).mean(0)
keep[..., :3] = np.clip(out, 0, 255)
note = PngImagePlugin.PngInfo()
note.add_text("flat", "1")                                                    # already evened out: flatten_ground_tiles.py leaves it alone
Image.fromarray(np.rint(keep).astype(np.uint8), "RGBA").save(T + "diff.png", pnginfo=note, optimize=True)
bump /= np.linalg.norm(bump, axis=-1, keepdims=True)
Image.fromarray(np.rint((bump + 1) * 127.5).astype(np.uint8)).save(T + "nor.jpg", quality=92)
print("beach sand: mean", mean.round(), "spread", out.std((0, 1)).round(1), "normal tilt", np.abs(bump[..., :2]).mean().round(3))
