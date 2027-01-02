"""The checkered stone floor of the city halls, the diner and some shops (B2567).

The old picture was sixteen blurry squares in eight colors (green, navy, plum, pink), which read as felt. This draws
honed stone: cream limestone and soft black marble, each tile cut from its own part of the vein pattern, with a thin
grout line, a slightly rounded edge and the dulling of feet. It is 4 x 4 tiles and tiles without a seam.

Run from unity/:  python3 -I Tools/world/make_floor_tex.py
Writes Assets/World/Art/Textures/Town/town_floor_check_diff.jpg.
"""
import numpy as np
from PIL import Image

OUT = "Assets/World/Art/Textures/Town/town_floor_check_diff.jpg"
N, T = 1024, 4


def noise(n, f, rng):
    """Seamless noise, 0 mean and unit spread, with detail down to about f cycles across."""
    k = np.fft.fftfreq(n) * n
    filt = np.exp(-(k[:, None] ** 2 + k[None, :] ** 2) / f ** 2)
    o = np.real(np.fft.ifft2(np.fft.fft2(rng.standard_normal((n, n))) * filt))
    return (o - o.mean()) / o.std()


def veins(n, f, rng, thin):
    """Thin wandering lines: where a bent noise crosses zero, fading in and out along their length."""
    a = noise(n, f, rng) + 0.35 * noise(n, f * 4, rng) + 0.12 * noise(n, f * 12, rng)
    return np.exp(-(a / thin) ** 2) * np.clip(0.5 + 0.55 * noise(n, f, rng), 0, 1)


def main():
    rng = np.random.default_rng(2567)
    M = 1024
    fine = noise(M, 260, rng)
    cloud = noise(M, 7, rng) + 0.5 * noise(M, 20, rng)
    v1, v2 = veins(M, 5, rng, 0.05), veins(M, 9, rng, 0.03)
    cream = np.array([214, 205, 187.0]) + cloud[..., None] * np.array([7, 7.5, 9]) + fine[..., None] * 2.2
    cream += v1[..., None] * np.array([-34, -42, -52]) + v2[..., None] * np.array([-16, -20, -24])
    black = np.array([58, 57, 56.0]) + cloud[..., None] * np.array([5, 5, 5]) + fine[..., None] * 2.0
    black += v1[..., None] * np.array([58, 56, 53]) + v2[..., None] * np.array([34, 33, 31])
    s = N // T
    yy, xx = np.mgrid[0:s, 0:s]
    edge = np.minimum(np.minimum(xx, s - 1 - xx), np.minimum(yy, s - 1 - yy)).astype(float)
    grout = np.clip((2.6 - edge) / 1.2, 0, 1)[..., None]
    ease = np.clip((9 - edge) / 7, 0, 1)[..., None]                       # the eased edge, a little darker
    im = np.zeros((N, N, 3))
    for j in range(T):
        for i in range(T):
            src = cream if (i + j) % 2 == 0 else black
            oy, ox = rng.integers(0, M, 2)
            p = np.roll(src, (-oy, -ox), (0, 1))[:s, :s]
            p = np.rot90(p, rng.integers(4))
            p = p * (1 + rng.normal(0, 0.022)) + rng.normal(0, 0.5, 3)
            p = p * (1 - 0.10 * ease)
            im[j * s:(j + 1) * s, i * s:(i + 1) * s] = p * (1 - grout) + np.array([126, 119, 108]) * grout
    wear = noise(N, 5, rng)[..., None]                                    # feet: the black goes grayer, the cream dirtier
    gray = np.array([132, 127, 118.0])
    im = im + (gray - im) * np.clip(0.055 + 0.03 * wear, 0, 0.14)
    Image.fromarray(np.clip(im + rng.normal(0, 1.0, im.shape), 0, 255).astype(np.uint8)).save(OUT, quality=90)
    print("wrote", OUT, im.mean((0, 1)).round(1))


if __name__ == "__main__":
    main()
