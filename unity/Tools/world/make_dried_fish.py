"""Dried cod for the harbors' racks (one picture, one fish): its skin laid out once around, back in the middle of neither edge but at
both (u = 0 and 1), belly at u = 0.5, tail at the top. Dull gray-gold skin with brown mottling, the pale line along each flank, fine
wrinkles from drying, and down the belly the cut with amber flesh inside. The top eighth is fin rays, the last strip the cut neck.
(B2489: it stood as brown boards, then as opened sheets that read as wooden paddles.) Writes town_driedfish_diff.jpg.
Run from unity/:  python3 -I Tools/world/make_dried_fish.py
"""
import numpy as np
from PIL import Image

N = 512
rng = np.random.default_rng(2486)
f = np.fft.fftfreq(N) * N


def noise(ax, ay):
    v = np.fft.ifft2(np.fft.fft2(rng.standard_normal((N, N))) * np.exp(-0.5 * ((f[None] / ax) ** 2 + (f[:, None] / ay) ** 2))).real
    return v / v.std()


def mix(c, col, a):
    a = np.clip(a, 0, 1)[..., None]
    return c * (1 - a) + np.array(col) * a


y, x = np.mgrid[0:N, 0:N] / (N - 1.0)
d = np.minimum(x, 1 - x) * 2                                         # 0 on the back, 1 on the belly
w = d + 0.05 * noise(5, 5)
c = np.ones((N, N, 3)) * np.array([0.50, 0.44, 0.31])
c = mix(c, (0.25, 0.235, 0.185), 1 - w / 0.42)                       # dark along the back
c = mix(c, (0.66, 0.60, 0.46), (w - 0.52) / 0.35)                    # pale toward the belly
spots = np.clip(noise(26, 20) * 0.6 + noise(50, 40) * 0.35 - 0.35, 0, 1) * np.clip(1.25 - w * 1.2, 0, 1)
c = mix(c, (0.27, 0.22, 0.14), spots * 0.75)
c *= (1 + 0.055 * noise(60, 5) + 0.05 * noise(110, 110) + 0.05 * noise(6, 4))[..., None]       # wrinkles along the body, grain, stains
line = 0.40 - 0.07 * np.exp(-((y - 0.95) / 0.3) ** 2)                # the line along the flank, bent up toward the head
c = mix(c, (0.74, 0.69, 0.55), np.exp(-((d - line) / 0.016) ** 2) * 0.75)
gold = np.clip(noise(3, 4) * 0.3 + 0.1, 0, 0.45)
c = mix(c, (0.62, 0.45, 0.20), gold * 0.6)                           # oil that has yellowed in the sun
cut = np.clip((d - 0.90 + 0.012 * noise(4, 14)) / 0.025, 0, 1) * np.clip((y - 0.33) / 0.05, 0, 1)
inside = np.array([0.56, 0.36, 0.19]) * (1 + 0.12 * noise(18, 40))[..., None]
c = c * (1 - cut[..., None]) + inside * cut[..., None]
c = mix(c, (0.22, 0.10, 0.06), np.exp(-((d - 1.0) / 0.03) ** 2) * cut * 0.8)
lip = np.exp(-((d - 0.895) / 0.014) ** 2) * np.clip((y - 0.33) / 0.05, 0, 1)
c = mix(c, (0.80, 0.72, 0.54), lip * 0.6)
fin = np.clip((0.135 - y) / 0.012, 0, 1)
rays = np.array([0.36, 0.31, 0.21]) * (1 + 0.28 * np.sin(x * 2 * np.pi * 34 + 0.5 * noise(6, 3)) + 0.06 * noise(60, 20))[..., None]
c = c * (1 - fin[..., None]) + rays * fin[..., None]
neck = np.clip((y - 0.955) / 0.01, 0, 1)
c = c * (1 - neck[..., None]) + (np.array([0.45, 0.25, 0.14]) * (1 + 0.16 * noise(40, 40))[..., None]) * neck[..., None]
Image.fromarray((np.clip(c, 0, 1) * 255).astype(np.uint8)).save("Assets/World/Art/Textures/Town/town_driedfish_diff.jpg", quality=90)
