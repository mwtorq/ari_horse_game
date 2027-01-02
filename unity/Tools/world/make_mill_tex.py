"""The sawmill's own pictures (B2481): fresh-sawn pine boards, which drew the same orange floorboards as everything else, and the
steel plate of its big circular saw, which was one flat gray. The boards are town_wood_gray_diff.jpg's (make_gray_planks.py, CC0) with
their grain and knots kept and the color of new pine; the saw plate is drawn here. Writes town_lumber_diff.jpg and town_saw_diff.jpg.
Run from unity/:  python3 -I Tools/world/make_mill_tex.py
"""
import numpy as np
from PIL import Image

T = "Assets/World/Art/Textures/Town/"
wood = np.asarray(Image.open(T + "town_wood_gray_diff.jpg").convert("RGB"), np.float32) / 255
N = wood.shape[0]
fy, fx = np.meshgrid(np.fft.fftfreq(N) * N, np.fft.fftfreq(N) * N, indexing="ij")


def soft(v, s):
    return np.fft.ifft2(np.fft.fft2(v) * np.exp(-0.5 * (2 * np.pi * s / N) ** 2 * (fx ** 2 + fy ** 2))).real.astype(np.float32)


rng = np.random.default_rng(2480)
lum = wood.mean(2)
g = np.clip((lum - soft(lum, 60)) / lum.std(), -3, 2)               # grain, knots and joints, without the weather's broad stains
g = np.where(g < 0, g, 0.6 * g)
k = np.hypot(fx / 3.0, fy / 170.0)                                   # the saw's faint marks across each board, and a slow change of color
marks = np.fft.ifft2(np.fft.fft2(rng.standard_normal((N, N))) * np.exp(-0.5 * (np.hypot(fx / 170.0, fy / 7.0)) ** 2)).real
tone = np.fft.ifft2(np.fft.fft2(rng.standard_normal((N, N))) * np.exp(-0.5 * k ** 2)).real
marks, tone = marks / marks.std(), tone / tone.std()
pale, deep = np.array([0.845, 0.700, 0.490]), np.array([0.56, 0.375, 0.205])
mix = np.clip(0.20 - 0.17 * g + 0.045 * tone, 0, 1)[..., None]
out = pale * (1 - mix) + deep * mix
out *= (1 + 0.018 * marks)[..., None]
Image.fromarray((np.clip(out, 0, 1) * 255).astype(np.uint8)).save(T + "town_lumber_diff.jpg", quality=90)
print("town_lumber_diff.jpg", (out.mean((0, 1)) * 255).round())

M = 512
y, x = np.mgrid[0:M, 0:M] / (M / 2.0) - 1 + 1.0 / M
r, a = np.hypot(x, y), np.arctan2(y, x)
rings = np.interp(r.ravel() * 300, np.arange(460), rng.standard_normal(460)).reshape(M, M)       # ground and polished in circles
blot = np.fft.ifft2(np.fft.fft2(rng.standard_normal((M, M))) * np.exp(-0.5 * (np.hypot(np.fft.fftfreq(M)[:, None] * M, np.fft.fftfreq(M)[None] * M) / 9.0) ** 2)).real
blot = blot / blot.std()
shine = 0.5 + 0.10 * np.cos(2 * a + 0.6) + 0.05 * np.cos(4 * a) + 0.035 * rings
rust = np.clip(0.62 - 1.05 * r + 0.16 * blot, 0, 0.8)                # the middle has gone brown; the rim is bright from use
pitch = np.clip((r - 0.80) * 6, 0, 1) * np.clip(0.35 + 0.3 * blot, 0, 0.55)       # pitch baked on behind the teeth
c = np.stack([shine, shine * 0.995, shine * 0.975], 2)
c = c * (1 - rust[..., None]) + np.array([0.30, 0.19, 0.12]) * rust[..., None]
c = c * (1 - pitch[..., None]) + np.array([0.23, 0.16, 0.10]) * pitch[..., None]
Image.fromarray((np.clip(c, 0, 1) * 255).astype(np.uint8)).save(T + "town_saw_diff.jpg", quality=90)
