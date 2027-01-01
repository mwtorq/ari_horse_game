"""The glass of the city bus shelters (B2235).

    python3 -I Tools/city/make_shelter_glass.py        (from unity/, about a second)

The panels were one even milky sheet. This picture makes them glass: nearly clear, with the sky and the buildings across the
street caught in it at a slant, thick green edges, the two rows of white dots that keep people from walking into it, and
dust, splashes and smears low down. Its clearness is in the alpha. The back wall (3.84 x 1.9 m) has the upper half of the
1024 x 1024 sheet, an end (1.15 x 1.9 m) the left 310 pixels of the lower half: CityLifeBuild.ShelterGlass has the same numbers.
Writes Assets/CityLife/Art/Shelter_Glass.png.
"""
import numpy as np
from PIL import Image, ImageDraw

r = np.random.default_rng(2235)


def noise(w, h, size):
    a = r.random((h // size + 3, w // size + 3)).astype(np.float32)
    return np.asarray(Image.fromarray((a * 255).astype(np.uint8)).resize((w, h), Image.BICUBIC), np.float32) / 255


def panel(w, h, slant, seed):
    y, x = np.mgrid[0:h, 0:w].astype(np.float32); t = (x + slant * y) / 267                 # 267 pixels to the meter
    v = y / h
    col = np.zeros((h, w, 3), np.float32) + np.array([176, 198, 196], np.float32); al = np.full((h, w), 0.075, np.float32)

    def lay(c, a):
        nonlocal col, al
        a = np.clip(a, 0, 1); out = al + a - al * a
        col = (col * (al * (1 - a))[..., None] + np.array(c, np.float32) * a[..., None]) / np.maximum(out, 1e-4)[..., None]; al = out
    soft = noise(w, h, 70)
    for at, wide, much in ((0.45, 0.20, 0.17), (0.82, 0.06, 0.13), (2.35, 0.34, 0.15), (2.95, 0.07, 0.12), (4.15, 0.16, 0.12)):
        edge = np.clip((wide - np.abs(t - at - seed)) / 0.05, 0, 1)
        lay((230, 239, 248), 1.7 * much * edge * (0.55 + 0.6 * soft) * (1.15 - 0.75 * v))                                             # sky, in slanting bands
    lay((206, 220, 232), 0.13 * np.clip(1 - v * 1.9, 0, 1) ** 1.5)
    lay((74, 80, 78), 0.12 * np.clip((v - 0.30) * 3, 0, 1) * np.clip((0.78 - v) * 4, 0, 1) * (noise(w, h, 52) > 0.5) * noise(w, h, 90))      # dark fronts over the way
    grime = noise(w, h, 9) * 0.5 + noise(w, h, 34) * 0.5
    lay((150, 142, 126), 0.34 * np.clip((v - 0.74) / 0.26, 0, 1) ** 1.6 * (0.35 + 0.9 * grime))                                  # splashed from the walk
    run = np.repeat(noise(w, 4, 5)[:1], h, 0); lay((196, 198, 190), 0.07 * np.clip((run - 0.70) * 4, 0, 1) * np.clip((noise(w, h, 120) - 0.35) * 2.5, 0, 1))         # rain marks
    lay((206, 208, 204), 0.10 * np.clip((noise(w, h, 40) - 0.62) * 4, 0, 1) * np.clip(1 - np.abs(v - 0.55) / 0.22, 0, 1) * (0.4 + noise(w, h, 6)))      # where hands and shoulders rubbed it
    im = Image.new('L', (w * 4, h * 4), 0); d = ImageDraw.Draw(im)
    for row, yy in enumerate((0.405, 0.435)):
        for k in range(w // 14 + 1): X, Y, R = (k * 14 + 7 * row) * 4, yy * h * 4, 13; d.ellipse((X - R, Y - R, X + R, Y + R), fill=255)
    lay((236, 238, 236), np.asarray(im.resize((w, h), Image.LANCZOS), np.float32) / 255 * 0.82)
    rim = np.minimum(np.minimum(x, w - 1 - x), np.minimum(y, h - 1 - y)); lay((70, 108, 94), 0.72 * np.clip((3.2 - rim) / 1.6, 0, 1))          # the cut edge
    return np.dstack([col, al * 255]).clip(0, 255).astype(np.uint8)


sheet = np.zeros((1024, 1024, 4), np.uint8)
sheet[:512] = panel(1024, 512, 0.62, 0.0); sheet[512:, :310] = panel(310, 512, 0.62, -0.25)
Image.fromarray(sheet).save('Assets/CityLife/Art/Shelter_Glass.png', optimize=True)
