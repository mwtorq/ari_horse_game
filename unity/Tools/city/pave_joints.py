"""City sidewalks of poured concrete (B2047, redone in B2143): 1.33 m squares with a broom finish, the smooth band a mason's
edging tool leaves around each square, and a narrow worn joint. They were speckled stone slabs with chips the size of a
coin and black joints 3 cm wide, which drew a hard grid over every city view.

    python3 -I unity/Tools/city/pave_joints.py <folder with brushed_concrete_03_ and concrete_floor_02_ diff.jpg and nor_gl.jpg, 2k>

The photos are brushed_concrete_03 and concrete_floor_02 from Poly Haven (CC0). Writes city_pave_diff.jpg and city_pave_nor.jpg
(OpenGL normal map) in unity/Assets/World/Art/Textures/Town. The picture covers 4 m (WorldTown's c_pave), three squares a
side, with the joints where they always were, so they line up across tiles and with the wear drawn over them.
Then remake the bright look's copy: paint_textures.rich on city_pave_diff.jpg.
"""
import os
import sys
import numpy as np
from PIL import Image
from scipy.ndimage import gaussian_filter

SRC = sys.argv[1]
TOWN = os.path.join(os.path.dirname(os.path.abspath(__file__)), "../../Assets/World/Art/Textures/Town/")
N, M = 2048, 1024                         # 4 m, and the 2 m each photo covers
MEAN = np.array((143, 135, 124), np.float32) / 255
rng = np.random.default_rng(2143)


def photo(name):
    im = Image.open(os.path.join(SRC, name)).convert("RGB").resize((M, M), Image.LANCZOS)
    return np.asarray(im, np.float32) / 255


def noise(s):
    a = gaussian_filter(rng.standard_normal((N, N)), s, mode="wrap")
    return ((a - a.mean()) / a.std()).astype(np.float32)


def smooth(a, b, x):
    t = np.clip((x - a) / (b - a), 0, 1)
    return t * t * (3 - 2 * t)


broom, bump = photo("brushed_concrete_03_diff.jpg").mean(2), photo("brushed_concrete_03_nor_gl.jpg") * 2 - 1
broom = broom - gaussian_filter(broom, 50, mode="wrap")
stain = photo("concrete_floor_02_diff.jpg").mean(2)
stain = gaussian_filter(stain, 3, mode="wrap") - gaussian_filter(stain, 120, mode="wrap")
cell = N / 3
yy, xx = np.mgrid[0:N, 0:N].astype(np.float32)
u, v = (xx + 0.5 + cell / 2) % N, (yy + 0.5 + cell / 2) % N                 # joints fall half a square in from the picture's edges
ci, cj = np.minimum((u / cell).astype(int), 2), np.minimum((v / cell).astype(int), 2)
# every square is poured and broomed by itself: its own part of the photos, its own shade
tone, lines, blot, nx, ny = (np.zeros((N, N), np.float32) for _ in range(5))
for i in range(3):
    for j in range(3):
        here = (ci == i) & (cj == j)
        oy, ox = rng.integers(0, M, 2)
        iy, ix = (yy[here].astype(int) + oy) % M, (xx[here].astype(int) + ox) % M
        flip = rng.random() < 0.5                                         # pulled from the other side
        if flip:
            ix = M - 1 - ix
        lines[here], blot[here] = broom[iy, ix], stain[(iy + 300) % M, ix]
        nx[here], ny[here] = bump[iy, ix, 0] * (-1 if flip else 1), bump[iy, ix, 1]
        tone[here] = rng.uniform(-0.05, 0.05)
d = np.minimum(np.minimum(u % cell, cell - u % cell), np.minimum(v % cell, cell - v % cell)) / (N / 4)        # meters to the joint
d = d + 0.0012 * noise(5) + 0.0008 * noise(18)
band = smooth(0.062, 0.050, d) * smooth(0.004, 0.010, d)                       # the edging tool's smooth band
joint = smooth(0.0075, 0.0035, d)
chip = smooth(1.9, 2.4, noise(5)) * smooth(0.022, 0.006, d)                       # corners and edges knocked off here and there
dirt = smooth(0.05, 0.0, d) * (0.6 + 0.4 * np.clip(noise(40), -1, 1))
grain = noise(1.0) * 0.5 + noise(2.2) * 0.5
g = 1 + tone + 1.15 * lines * (1 - 0.85 * band) / 0.45 * 0.55 + 0.20 * blot + 0.022 * noise(60) + 0.02 * noise(16) + 0.016 * grain
g = g * (1 + 0.035 * band) * (1 - 0.10 * dirt) * (1 - 0.16 * chip)
pores = smooth(2.9, 3.4, noise(1.6))
g = g * (1 - 0.3 * pores)
g = g * (1 - joint) + 0.50 * joint
g /= g.mean()
warm = 1 + np.stack([0.010 * noise(90), np.zeros((N, N), np.float32), -0.012 * noise(90)], -1)
col = MEAN * g[..., None] * warm
col = col * (1 - 0.35 * joint[..., None]) + np.array((0.20, 0.18, 0.15), np.float32) * 0.35 * joint[..., None]      # earth in the joint
Image.fromarray((np.clip(col, 0, 1) * 255 + 0.5).astype(np.uint8)).save(TOWN + "city_pave_diff.jpg", quality=90)
# relief: the broom's lines, and the joint as a shallow rounded groove
h = gaussian_filter(-3.0 * joint - 1.2 * smooth(0.014, 0.0, d) - 1.0 * chip - 0.5 * pores, 1.0, mode="wrap")
gx, gy = (np.roll(h, -1, 1) - np.roll(h, 1, 1)) / 2, (np.roll(h, -1, 0) - np.roll(h, 1, 0)) / 2
n = np.stack([nx * 0.8 * (1 - 0.85 * band) - gx, ny * 0.8 * (1 - 0.85 * band) + gy, np.ones((N, N), np.float32)], -1)      # green is up, rows run down
n /= np.linalg.norm(n, axis=-1, keepdims=True)
im = Image.fromarray((np.clip(n * 0.5 + 0.5, 0, 1) * 255 + 0.5).astype(np.uint8))
im.resize((1024, 1024), Image.LANCZOS).save(TOWN + "city_pave_nor.jpg", quality=92)
print("city_pave", (col.mean((0, 1)) * 255).round(1), "spread %.3f" % g.std())
