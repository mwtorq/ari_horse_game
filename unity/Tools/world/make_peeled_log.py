"""Weathered peeled logs (B2512): the log cabin's logs were drawn with the town's floor boards, joints and all.

Takes the grain between the joints of town_wood_gray (Poly Haven's old_planks_02, CC0), lays the strips side by side with soft
edges so no joint shows, warms it to the honey gray of an old cabin wall, and draws the long drying cracks a log opens.
The picture is 2.4 m of log (sideways) by once around it, and repeats both ways.  Writes town_peeled_log_diff.jpg and _nor.jpg.
Run from unity/:  python3 -I Tools/world/make_peeled_log.py
"""
import numpy as np
from PIL import Image

T, N = "Assets/World/Art/Textures/Town/", 1024
d = np.asarray(Image.open(T + "town_wood_gray_diff.jpg").convert("RGB"), np.float32) / 255
n = np.asarray(Image.open(T + "town_wood_gray_nor.jpg").convert("RGB"), np.float32) / 127.5 - 1
rng = np.random.default_rng(8)
tops = [(k, k + 126) for k in (276, 422, 566, 712, 866)]                   # clear wood between two joints
H, SOFT = 126, 40
col, nor, wt = np.zeros((N, N, 3), np.float32), np.zeros((N, N, 3), np.float32), np.zeros((N, 1, 1), np.float32)
rows = 12
for k in range(rows):
    y0, y1 = tops[(k * 3 + k // 5) % 5]
    s, t = d[y0:y1], n[y0:y1]
    s = s / s.mean((0, 1)) * d.mean((0, 1)) * (1 + 0.05 * rng.normal())
    roll = int(rng.integers(0, N))
    s, t = np.roll(s, roll, 1), np.roll(t, roll, 1)
    if k % 2:
        s, t = s[::-1], t[::-1] * np.array([1, -1, 1], np.float32)
    w = np.clip(np.minimum(np.arange(H) + 1, H - np.arange(H)) / SOFT, 0, 1)[:, None, None]
    at = (int(k * N / rows) + np.arange(H)) % N
    np.add.at(col, at, s * w); np.add.at(nor, at, t * w); np.add.at(wt, at, w)
col, nor = col / wt, nor / wt


def soft(shape, sy, sx):                                                        # smooth noise that repeats
    f = np.fft.rfft2(rng.normal(size=shape))
    fy, fx = np.fft.fftfreq(shape[0])[:, None], np.fft.rfftfreq(shape[1])[None]
    g = np.fft.irfft2(f * np.exp(-2 * (np.pi ** 2) * ((fy * sy) ** 2 + (fx * sx) ** 2)), shape)
    return (g / g.std()).astype(np.float32)


lum = col.mean(2, keepdims=True)
col = lum * np.array([1.20, 1.0, 0.79], np.float32) * (1 + 0.55 * (lum / lum.mean() - 1))   # warmer, the grain a little stronger
age = np.clip(0.5 + 0.3 * soft((N, N), 60, 160), 0, 1)[..., None]                  # silver where the sun gets at it, browner elsewhere
col = col * (1 - age) * np.array([0.92, 0.84, 0.76], np.float32) + col * age * np.array([1.06, 1.07, 1.10], np.float32)
deep = np.zeros((N, N), np.float32)
yy = np.arange(N)
for _ in range(15):                                                             # drying cracks: long, thin, wandering with the grain
    L, x0, y0 = int(rng.integers(160, 620)), int(rng.integers(0, N)), float(rng.uniform(0, N))
    wide, drift = float(rng.uniform(1.2, 3.4)), float(rng.normal(0, 0.012))
    ph, am = rng.uniform(0, 6.28, 3), rng.uniform(0.6, 2.6, 3)
    for i in range(L):
        y = y0 + drift * i + am[0] * np.sin(i / 71 + ph[0]) + am[1] * np.sin(i / 23 + ph[1]) + 0.3 * am[2] * np.sin(i / 7 + ph[2])
        w = wide * min(1, i / 50, (L - i) / 70) + 0.15
        q = np.abs((yy - y + N / 2) % N - N / 2)
        x = (x0 + i) % N
        deep[:, x] = np.maximum(deep[:, x], np.clip(w - q + 0.5, 0, 1) * min(1, w))
col *= 1 - 0.74 * deep[..., None]
slope = (np.roll(deep, -1, 0) - np.roll(deep, 1, 0)) * 0.9
nor[..., 1] += slope
nor /= np.linalg.norm(nor, axis=2, keepdims=True)
col = np.clip(col, 0, 1)
Image.fromarray((col * 255 + 0.5).astype(np.uint8)).save(T + "town_peeled_log_diff.jpg", quality=88)
Image.fromarray(np.clip((nor + 1) * 127.5 + 0.5, 0, 255).astype(np.uint8)).save(T + "town_peeled_log_nor.jpg", quality=86)
print("mean", (col.mean((0, 1)) * 255).round())
