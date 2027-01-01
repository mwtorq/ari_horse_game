"""A braided rag rug and a pelt's fur for the log cabins (B1984: the rug was painted rings and the pelts were brown boards).
The rug picture holds 12 braids, the middle of the rug at the top, each plaited from rag strips of its own colors; it
repeats along the braid. Writes rag_rug_diff.jpg, rag_rug_nor.jpg, fur_diff.jpg and fur_nor.jpg:
python3 -I make_cloth_goods.py <Assets/World/Art>
"""
import os, sys
import numpy as np
from PIL import Image

rng = np.random.default_rng(1984)
tex = os.path.join(sys.argv[1], "Textures", "Town")


def soft(h, w, su, sv):
    f = np.fft.fft2(rng.standard_normal((h, w)))
    f *= np.exp(-2 * (np.pi * np.fft.fftfreq(w)[None, :] * su) ** 2) * np.exp(-2 * (np.pi * np.fft.fftfreq(h)[:, None] * sv) ** 2)
    n = np.real(np.fft.ifft2(f))
    return (n - n.mean()) / n.std()


def save(name, rgb, H, deep):
    Image.fromarray(np.round(np.clip(rgb, 0, 1) * 255).astype(np.uint8)).save(os.path.join(tex, name + "_diff.jpg"), quality=91)
    dx, dy = (np.roll(H, -1, 1) - np.roll(H, 1, 1)) * deep, (np.roll(H, -1, 0) - np.roll(H, 1, 0)) * deep
    n = np.dstack([-dx, dy, np.ones_like(dx)])
    n /= np.linalg.norm(n, axis=-1, keepdims=True)
    Image.fromarray(np.round((n * 0.5 + 0.5) * 255).astype(np.uint8)).save(os.path.join(tex, name + "_nor.jpg"), quality=92)


# the rug
ROWS, RH, W = 12, 42, 1024
H_ = ROWS * RH
red, rust, navy, slate, cream, oat, moss, umber = [np.array(c) / 255 for c in (
    (120, 44, 38), (142, 84, 52), (44, 56, 82), (92, 104, 116), (196, 184, 156), (164, 142, 106), (82, 88, 58), (84, 62, 46))]
rows = [(red, umber, oat), (red, rust, oat), (cream, oat, slate), (navy, slate, cream), (navy, slate, navy), (oat, cream, moss),
        (moss, umber, oat), (red, rust, cream), (red, umber, red), (cream, oat, slate), (navy, slate, umber), (navy, umber, navy)]
y, x = np.mgrid[0:H_, 0:W].astype(float)
row = (y // RH).astype(int)
t = (y % RH + 0.5) / RH                                            # across one braid
L = W / 24.0                                                      # one strand's length along the braid
best, pick = np.full((H_, W), -1.0), np.zeros((H_, W), int)
for half in (0, 1):                                              # two lines of slanted loops, half a step apart
    c, s = (0.29, 1) if half == 0 else (0.71, -1)
    for k in (-1, 0, 1):
        q = (x / L + 0.5 * half + s * (t - c) * 0.95 + row * 0.37) 
        i = np.floor(q) + k
        du, dv = (q - i - 0.5) / 0.62, (t - c) / 0.33
        h = np.sqrt(np.clip(1 - du ** 2 - dv ** 2, 0, None))
        m = h > best
        best[m], pick[m] = h[m], ((i.astype(int) + 2 * half) % 3)[m]
h = np.clip(best, 0, 1)
col = np.zeros((H_, W, 3))
for r in range(ROWS):
    for k in range(3):
        col[(row == r) & (pick == k)] = rows[r][k]
thread = soft(H_, W, 2.5, 0.6)
fold = soft(H_, W, 5, 2)
blotch = soft(H_, W, 26, 7)
tone = (0.38 + 0.66 * h ** 0.6) * (1 + 0.07 * thread + 0.08 * fold + 0.10 * blotch)
col = col * 0.93 + col.mean(-1, keepdims=True) * 0.07
save("rag_rug", col * tone[..., None], h + 0.06 * fold * h + 0.03 * thread, 6.0)

# fur, lying down the picture; the game's tint gives each animal its color
N = 512
yy, xx = np.mgrid[0:N, 0:N]
bend = (soft(N, N, 40, 40) * 9).round().astype(int)                 # the hair parts and sways
hair = sum(a * soft(N, N, su, sv) for a, su, sv in ((0.6, 0.8, 11), (0.45, 1.6, 18), (0.3, 0.6, 6)))
hair = hair[yy, (xx + bend) % N]
lock = soft(N, N, 6, 20)[yy, (xx + bend) % N]
big = soft(N, N, 55, 70)
v = np.clip(0.60 + 0.085 * hair + 0.07 * lock + 0.07 * big, 0.12, 1)
rgb = v[..., None] * np.array([1.0, 0.95, 0.88]) + np.clip(hair - 1.1, 0, 1)[..., None] * 0.14
save("fur", rgb, 0.5 * hair / 3 + 0.5 * lock / 3, 3.0)
print("cloth goods: rug %d x %d, fur %d" % (W, H_, N))
