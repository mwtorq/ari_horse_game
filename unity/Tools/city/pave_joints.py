"""City sidewalk paving slabs (B2047): cut joints into the city paving texture, so the sidewalks read as 1.33 m slabs with
dark joints, a little grime along them and each slab a slightly different shade, instead of one large even gray sheet.

    python3 -I unity/Tools/city/pave_joints.py        (from the repository root; a few seconds)

Reads the untouched Poly Haven copies (concrete_pavement, CC0) from git at SOURCE_REV and writes
unity/Assets/World/Art/Textures/Town/city_pave_diff.jpg and city_pave_nor.jpg (OpenGL normal map). The texture tiles
every 4 m (WorldTown's c_pave), so three slabs a side fit it exactly and the joints line up across tiles. Texture only:
no extra geometry. Rerunning is safe: it always starts from SOURCE_REV.
"""
import io
import os
import random
import subprocess
import numpy as np
from PIL import Image, ImageFilter

SOURCE_REV = "5b2cb2ed07"
HERE = os.path.dirname(os.path.abspath(__file__))
REPO = os.path.normpath(HERE + "/../../..")
REL = "unity/Assets/World/Art/Textures/Town/"


def source(name):
    data = subprocess.run(["git", "-C", REPO, "show", f"{SOURCE_REV}:{REL}{name}"], check=True, capture_output=True).stdout
    return Image.open(io.BytesIO(data)).convert("RGB")


diff = np.asarray(source("city_pave_diff.jpg"), np.float32) / 255.0
nor = np.asarray(source("city_pave_nor.jpg"), np.float32) / 255.0
N = diff.shape[0]
SLABS = 3
cell = N / SLABS
yy, xx = np.mgrid[0:N, 0:N].astype(np.float32)
# distance to the nearest joint, in pixels (256 px to the meter)
# the photo's own faint joints fall half a slab in from the edges: darken those, not new ones beside them
dx = np.abs(((xx + 0.5 + cell / 2) % cell) - cell / 2)
dy = np.abs(((yy + 0.5 + cell / 2) % cell) - cell / 2)
edge = np.minimum(cell / 2 - dx, cell / 2 - dy)
# one shade per slab, and the joint lines a touch uneven
rnd = random.Random(2046)
shade = np.ones((N, N), np.float32)
for i in range(SLABS):
    for j in range(SLABS):
        k = rnd.uniform(0.93, 1.07)
        shade[np.floor(((yy + cell / 2) % N) / cell).astype(int) * 0 + ((np.floor(((yy + cell / 2) % N) / cell) == j) & (np.floor(((xx + cell / 2) % N) / cell) == i))] = k
wobble = np.asarray(Image.fromarray((np.random.default_rng(2046).random((N // 16, N // 16)) * 255).astype(np.uint8)).resize((N, N), Image.BICUBIC), np.float32) / 255.0
e = edge + (wobble - 0.5) * 1.6
joint = np.clip(1.0 - (e - 1.2) / 1.4, 0, 1)                     # the joint itself, about 1 cm wide
grime = np.clip(1.0 - e / 12.0, 0, 1) ** 2                        # darker within about 5 cm of it
col = diff * shade[..., None]
col = col * (1 - 0.18 * grime)[..., None]
col = col * (1 - joint)[..., None] + (col * 0.45) * joint[..., None]
Image.fromarray((np.clip(col, 0, 1) * 255 + 0.5).astype(np.uint8)).save(os.path.join(REPO, REL, "city_pave_diff.jpg"), quality=92)
# the joint as a groove: height falls into it, and its slope tilts the normal
h = np.asarray(Image.fromarray((np.clip(1 - joint * 0.9 - grime * 0.05, 0, 1) * 255).astype(np.uint8)).filter(ImageFilter.GaussianBlur(1.2)), np.float32) / 255.0
gx = np.roll(h, -1, 1) - np.roll(h, 1, 1)
gy = np.roll(h, -1, 0) - np.roll(h, 1, 0)
n = nor * 2 - 1
n[..., 0] -= gx * 2.5
n[..., 1] += gy * 2.5                                             # OpenGL: green is up the texture, image rows run down
n /= np.linalg.norm(n, axis=-1, keepdims=True)
Image.fromarray((np.clip(n * 0.5 + 0.5, 0, 1) * 255 + 0.5).astype(np.uint8)).save(os.path.join(REPO, REL, "city_pave_nor.jpg"), quality=95)
print("RESULT", N, "px,", SLABS, "slabs a side")
