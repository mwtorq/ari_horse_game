"""Dried mud at the foot of the playground's posts (B2487): rain throws earth and bits of bark up the legs of the swings, the
slide's tower and the seesaw. The posts went into the wood chips as clean as they came from the paint shop.
The picture goes around a post (it repeats sideways) and from the chips up to 0.42 m, as CityPlayground.Mud lays it.

    python3 -I unity/Tools/city/make_play_mud.py        (about a second)

Writes unity/Assets/CityLife/Art/Play_Mud.png (color, and how much covers the paint).
"""
import os
import numpy as np
from PIL import Image
from scipy.ndimage import gaussian_filter

OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "../../Assets/CityLife/Art/Play_Mud.png")
W, H, HIGH = 512, 320, 0.42                                                  # 512 across is about 0.67 m
rng = np.random.default_rng(2487)
y = ((np.arange(H)[::-1] + 0.5) / H * HIGH)[:, None]


def noise(sx, sy):
    a = gaussian_filter(rng.standard_normal((H, W)), (sy, sx), mode=("reflect", "wrap"))
    return (a - a.mean()) / a.std()


def smooth(a, b, x):
    t = np.clip((x - a) / (b - a), 0, 1)
    return t * t * (3 - 2 * t)


# a film of dust, thick at the chips and gone by a hand's width up, with an uneven upper edge and runs where rain washed it
film = 0.78 * smooth(0.25, 0.0, y + 0.034 * noise(26, 10) + 0.016 * noise(5, 14)) ** 1.5 * (0.82 + 0.18 * noise(3, 2).clip(-1.5, 1.5))
# spatter: many small drops low down, fewer and smaller higher up, some with a short run under them
drops = np.zeros((H, W))
yy, xx = np.mgrid[0:H, 0:W].astype(float)
for _ in range(520):
    h = HIGH * 0.93 * rng.random() ** 1.9
    r = rng.uniform(0.7, 3.2) * (1 - 0.55 * h / HIGH)
    cx, cy = rng.uniform(0, W), H - h / HIGH * H
    dx = (xx - cx + W / 2) % W - W / 2
    d = np.hypot(dx, (yy - cy) / rng.uniform(1.0, 1.6))
    drops = np.maximum(drops, rng.uniform(0.5, 0.95) * np.clip(r + 0.6 - d, 0, 1))
cover = np.clip(1 - (1 - np.clip(film, 0, 1)) * (1 - drops * (0.75 + 0.25 * np.clip(noise(1.5, 1.5), -1, 1))), 0, 0.92)
cover[:6] = 0
tone = (1 + 0.10 * noise(1.2, 1.2) + 0.08 * noise(12, 12)) * (1 - 0.18 * drops)
rgb = np.array((114, 92, 68), float) * tone[..., None]
Image.fromarray(np.clip(np.dstack([rgb, cover * 255]), 0, 255).astype(np.uint8), "RGBA").save(OUT, optimize=True)
print("RESULT", OUT, "cover at the chips %.2f, at 0.2 m %.2f" % (cover[-20:].mean(), cover[H - int(0.2 / HIGH * H)].mean()))
