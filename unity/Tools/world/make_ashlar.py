"""A tileable dressed-stone (ashlar) wall (B1466): pale sandstone blocks in courses with thin mortar joints, each
block a slightly different tone with fine grain, tooling and soft edge wear, written to
Textures/Town/town_ashlar_diff.png. The landmark builder maps it at 2.4 m a tile (four 0.6 m courses), for walls that
read as cut stone instead of flat plaster. Run: python3 -I Tools/world/make_ashlar.py (from unity/; numpy, pillow)."""
import os
import numpy as np
from PIL import Image

N = 1024
OUT = os.path.join(os.path.dirname(__file__), "..", "..", "Assets", "World", "Art", "Textures", "Town", "town_ashlar_diff.png")


def tile_noise(seed, base, oct=4):
    r = np.random.default_rng(seed)
    out = np.zeros((N, N), np.float32)
    amp, tot = 1.0, 0.0
    for o in range(oct):
        k = base * 2 ** o
        g = r.random((k, k)).astype(np.float32)
        big = Image.fromarray((np.tile(g, (3, 3)) * 255).astype(np.uint8)).resize((3 * N, 3 * N), Image.BICUBIC)
        out += np.asarray(big, np.float32)[N:2 * N, N:2 * N] / 255.0 * amp
        tot += amp
        amp *= 0.5
    return out / tot


def main():
    rng = np.random.default_rng(1466)
    y, x = np.mgrid[0:N, 0:N].astype(np.float32) / N
    courses = 4
    row = np.floor(y * courses).astype(int)
    fy = y * courses - row
    # blocks 0.9-1.5 m long (3 or 2 per 2.4 m tile row), joints offset per course
    tone = np.zeros((N, N), np.float32)
    jx = np.ones((N, N), np.float32)
    for r in range(courses):
        n = (2, 3, 2, 3)[r]
        off = rng.uniform(0, 1.0 / n)
        sel = row == r
        u = (x + off) % 1.0 * n
        b = np.floor(u).astype(int)
        fu = u - b
        tones = rng.uniform(-0.06, 0.06, n)
        tone[sel] = tones[b[sel]]
        jx[sel] = np.minimum(fu[sel], 1 - fu[sel]) / n           # distance to a vertical joint, in tile units
    jy = np.minimum(fy, 1 - fy) / courses
    joint = np.minimum(jx, jy)
    base = np.array((0.85, 0.75, 0.59), np.float32)            # B1469: warmer, it read gray in Unity
    grain = tile_noise(3, 32, 3)
    mott = tile_noise(9, 4, 4)
    v = 1.0 + tone + 0.10 * (grain - 0.5) + 0.12 * (mott - 0.5)
    tool = 0.5 + 0.5 * np.sin((x * 1.7 + y * 0.3) * 2 * np.pi * 140)          # faint tooling lines
    v *= 0.97 + 0.04 * tool
    edge = np.clip(joint / 0.006, 0, 1)                                         # worn arrises darken toward joints
    v *= 0.86 + 0.14 * edge
    img = base[None, None, :] * v[..., None]
    mortar = np.array((0.66, 0.62, 0.55), np.float32)
    img = np.where((joint < 0.0018)[..., None], mortar * (0.95 + 0.1 * grain[..., None]), img)
    Image.fromarray((np.clip(img, 0, 1) * 255 + 0.5).astype(np.uint8)).save(OUT)
    print("wrote", os.path.normpath(OUT))


if __name__ == "__main__":
    main()
