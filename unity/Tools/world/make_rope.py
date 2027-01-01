"""Laid rope (B1984, build 3765: the lake pier's rails were square tan bars). Three strands twisted around each other, each
of fine fibers lying against the twist. The picture goes once around the rope and repeats along it.
Writes rope_diff.jpg and rope_nor.jpg: python3 -I make_rope.py <Assets/World/Art>
"""
import os, sys
import numpy as np
from PIL import Image

N = 256
v, u = np.mgrid[0:N, 0:N] / N                                     # u around, v along
rng = np.random.default_rng(3765)


def soft(su, sv, turn=0):
    """Repeating noise drawn out su by sv pixels; turn slides each row sideways by whole turns over the tile."""
    f = np.fft.fft2(rng.standard_normal((N, N)))
    k = np.fft.fftfreq(N)
    f *= np.exp(-2 * (np.pi * k[None, :] * su) ** 2) * np.exp(-2 * (np.pi * k[:, None] * sv) ** 2)
    n = np.real(np.fft.ifft2(f))
    if turn:
        n = np.stack([np.roll(row, int(round(turn * i))) for i, row in enumerate(n)])
    return (n - n.mean()) / n.std()


p = (3 * u + 3 * v) % 1.0                                         # across one strand, 0 to 1
t = 2 * p - 1
h = np.sqrt(np.clip(1 - (0.97 * t) ** 2, 0, 1))                   # a round strand, a deep groove between
yarn = 0.5 + 0.5 * np.cos(2 * np.pi * (9 * u - 2 * v))              # the strand's own yarns, lying the other way
fiber = soft(0.9, 9.0) * 0.6 + soft(0.7, 4.0, 1) * 0.5
H = h + 0.05 * yarn * h + 0.035 * fiber * h
tone = 0.34 + 0.66 * np.clip(h, 0, 1) ** 0.7
tone = tone * (0.93 + 0.09 * yarn) * (1 + 0.075 * fiber) * (1 + 0.05 * soft(22, 30))
rgb = tone[..., None] * np.array([0.64, 0.53, 0.37]) * (1 + 0.03 * soft(14, 20)[..., None] * np.array([1, 0, -1.4]))
out = np.clip(rgb, 0, 1) * 255
tex = os.path.join(sys.argv[1], "Textures", "Town")
Image.fromarray(np.round(out).astype(np.uint8)).save(os.path.join(tex, "rope_diff.jpg"), quality=92)
dx = (np.roll(H, -1, 1) - np.roll(H, 1, 1)) * 9.0
dy = (np.roll(H, -1, 0) - np.roll(H, 1, 0)) * 9.0
n = np.dstack([-dx, dy, np.ones_like(dx)])                        # rows run down the picture, v runs up
n /= np.linalg.norm(n, axis=-1, keepdims=True)
Image.fromarray(np.round((n * 0.5 + 0.5) * 255).astype(np.uint8)).save(os.path.join(tex, "rope_nor.jpg"), quality=94)
print("rope: two %d-pixel pictures" % N)
