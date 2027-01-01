"""The yellow raised-dot pad on the city's curb ramps and the worn paint of its center lines (B2172).

    python3 -I Tools/city/make_curb_pad.py          (from unity/; a few seconds)

Writes Assets/CityLife/Art/Curb_Pad.jpg (512 x 312: a pad 1 m by 61 cm, domes 6 cm apart, its light from the upper left
painted in, scuffed and dirty) and Assets/World/Art/Textures/Town/city_line_diff.jpg (1024: 4 m of road marking paint,
tiling, worn through to the asphalt in spots and grayed by tires).
"""
import numpy as np
from PIL import Image
from scipy.ndimage import gaussian_filter

rng = np.random.default_rng(2172)


def noise(shape, s):
    a = gaussian_filter(rng.standard_normal(shape), s, mode="wrap")
    return (a - a.mean()) / a.std()


def smooth(a, b, x):
    t = np.clip((x - a) / (b - a), 0, 1)
    return t * t * (3 - 2 * t)


def pad():
    w, h, ss = 512, 312, 3
    y, x = np.mgrid[0:h * ss, 0:w * ss].astype(np.float32) / (w * ss)              # meters
    p = 0.061
    cx, cy = (x / p) % 1 - 0.5, (y / p) % 1 - 0.5
    d = np.hypot(cx, cy) * p
    dome = 1 - smooth(0.007, 0.0125, d)
    gy, gx = np.gradient(dome)
    light = np.clip(-(gx + gy) * 9, -0.5, 0.5)                                     # lit from the upper left
    light -= 0.22 * (smooth(0.019, 0.011, np.hypot(cx * p - 0.005, cy * p - 0.005)) * (1 - dome))
    shape = x.shape
    dirt = smooth(-0.3, 1.8, noise(shape, 40) + 0.5 * noise(shape, 9)) * (1 - 0.55 * dome)
    col = np.array((196, 150, 38), np.float32) * (1 + 0.05 * noise(shape, 5)[..., None]) * (1 + light[..., None])
    scuff = dome * smooth(0.2, 1.6, noise(shape, 12))                              # the domes' tops rub pale
    col = col * (1 - 0.35 * scuff[..., None]) + np.array((190, 176, 140), np.float32) * 0.35 * scuff[..., None]
    col = col * (1 - 0.32 * dirt[..., None]) + np.array((96, 84, 64), np.float32) * 0.32 * dirt[..., None]
    edge = np.minimum(np.minimum(x, 1 - x), np.minimum(y, h / w - y))
    col *= (0.55 + 0.45 * smooth(0.0, 0.008, edge))[..., None]
    im = Image.fromarray(np.clip(col, 0, 255).astype(np.uint8)).resize((w, h), Image.LANCZOS)
    im.save("Assets/CityLife/Art/Curb_Pad.jpg", quality=92)


def line():
    n = 1024
    s = (n, n)
    grain, mid, big = noise(s, 1.1), noise(s, 7), noise(s, 45)
    col = np.array((214, 160, 34), np.float32) * (1 + 0.05 * grain + 0.05 * mid + 0.05 * big)[..., None]
    gray = np.clip(0.14 + 0.1 * big + 0.05 * mid, 0, 0.4)[..., None]                # road film
    col = col * (1 - gray) + np.array((104, 98, 84), np.float32) * gray
    gone = smooth(1.5, 2.0, 0.8 * mid + 0.75 * big + 0.55 * grain)[..., None]    # paint gone off the stones
    crack = smooth(0.06, 0.0, abs(noise(s, 16)))[..., None] * smooth(0.3, 1.2, noise(s, 60))[..., None]
    gone = np.maximum(gone, 0.8 * crack)
    col = col * (1 - gone) + np.array((74, 74, 75), np.float32) * (1 + 0.12 * grain[..., None]) * gone
    Image.fromarray(np.clip(col, 0, 255).astype(np.uint8)).save("Assets/World/Art/Textures/Town/city_line_diff.jpg", quality=90)
    print("line: average", col.reshape(-1, 3).mean(0).round(), "worn through %.0f%%" % (100 * gone.mean()))


pad()
line()
