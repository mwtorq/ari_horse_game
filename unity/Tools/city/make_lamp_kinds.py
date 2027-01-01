"""Lamp kinds mask for the city cars' brake lamps and turn signals (B2058, B2060).

The car and truck models share one lamp atlas (Car_Optics_col.jpg and Truck_Optics_col.jpg are the same picture):
red tail lenses, amber turn lenses and white headlamps side by side. Telling them apart texel by texel fails,
because the amber lenses are deep orange in their shadows and read as red, so this finds each lens as a whole
(the lit shapes on the black atlas), classes it by the median hue of its colored texels and paints it into
Assets/CityLife/Art/Lamp_Kinds.png: red lenses in the red channel, amber lenses in the green channel.
CityLife/BrakeGlow lights only the red lenses for the brakes and only the amber ones for the turn signals.

It also writes Assets/CityLife/Data/lamp_spots.json: a point well inside the biggest red lens and the biggest amber
lens (u, v), which the city bus's brake lamps and turn signals use as their color (its model has no lamp atlas).

Run by hand (needs numpy, pillow and scipy), then commit the picture and the spots:
    python3 Tools/city/make_lamp_kinds.py
"""
import os
import sys

import numpy as np
from PIL import Image
from scipy import ndimage

HERE = os.path.dirname(os.path.abspath(__file__))
ASSETS = os.path.normpath(os.path.join(HERE, "..", "..", "Assets"))
ATLAS = os.path.join(ASSETS, "Opening", "Art", "Textures", "Car_Optics_col.jpg")
OUT = os.path.join(ASSETS, "CityLife", "Art", "Lamp_Kinds.png")
SPOTS = os.path.join(ASSETS, "CityLife", "Data", "lamp_spots.json")
SIZE = 256


def main():
    t = np.asarray(Image.open(ATLAS).convert("RGB")).astype(float) / 255
    r, g, b = t[..., 0], t[..., 1], t[..., 2]
    mx, mn = t.max(-1), t.min(-1)
    sat = (mx - mn) / np.maximum(mx, 1e-3)
    d = np.maximum(mx - mn, 1e-6)
    hue = np.where(mx == r, (60 * ((g - b) / d)) % 360, np.where(mx == g, 60 * ((b - r) / d) + 120, 60 * ((r - g) / d) + 240))
    hue = np.where(hue > 180, hue - 360, hue)
    lab, n = ndimage.label(ndimage.binary_opening(mx > 0.1, iterations=2))
    kinds = np.zeros(t.shape[:2] + (3,))
    found = {"red": 0, "amber": 0, "white": 0}
    best = {}                                            # the biggest lens of each kind: (size, u, v) of its middle
    for i in range(1, n + 1):
        lens = ndimage.binary_fill_holes(lab == i)
        if lens.sum() < 500:
            continue
        colored = lens & (sat > 0.4) & (mx > 0.15)
        if colored.sum() < 0.5 * lens.sum():
            found["white"] += 1
            continue
        h = float(np.median(hue[colored]))
        kind = "amber" if 8 <= h <= 50 else "red" if -30 <= h < 8 else "white"
        found[kind] += 1
        if kind != "white":
            kinds[ndimage.binary_dilation(lens, iterations=1), 0 if kind == "red" else 1] = 1
            # the texel deepest inside the lens's colored part: a spot of plain lens color for the bus's lamps (B2083)
            deep = ndimage.distance_transform_edt(ndimage.binary_erosion(colored, iterations=2))
            y, x = np.unravel_index(int(np.argmax(deep)), deep.shape)
            if kind not in best or deep[y, x] > best[kind][0]:
                best[kind] = (float(deep[y, x]), (x + 0.5) / t.shape[1], 1 - (y + 0.5) / t.shape[0])
    if found["red"] < 1 or found["amber"] < 1:
        sys.exit("lamp kinds: found %s, expected red and amber lenses" % found)
    img = Image.fromarray((kinds * 255).astype(np.uint8)).resize((SIZE, SIZE), Image.BILINEAR)
    os.makedirs(os.path.dirname(OUT), exist_ok=True)
    img.save(OUT)
    import json
    with open(SPOTS, "w") as f:
        json.dump({k: [round(best[k][1], 4), round(best[k][2], 4)] for k in ("red", "amber")}, f)
        f.write("\n")
    print("lamp spots: red at %.3f, %.3f (%.0f px deep), amber at %.3f, %.3f (%.0f px deep)" % (best["red"][1], best["red"][2], best["red"][0], best["amber"][1], best["amber"][2], best["amber"][0]))
    print("lamp kinds: %d red, %d amber, %d white lenses -> %s" % (found["red"], found["amber"], found["white"], os.path.relpath(OUT, ASSETS)))


if __name__ == "__main__":
    main()
