"""Repainted body textures for the parked cars and pickups in town and the city (B521).

The SUV (Assets/Opening/Art/Textures/Car_Body_col.png) and the pickup (Assets/Trailer/Resources/Trailer/
Truck_Body_col.png) are from "Generic passenger car pack" by Comrade1280 (CC-BY 4.0, see THIRD_PARTY_NOTICES.md).
This keeps their shading and swaps only the paint: pixels close to the paint hue take the new color scaled by their
brightness against the paint's own. Trim, tires, glass and chrome (gray and black pixels) are left alone.

Run from unity/: python3 -I Tools/world/repaint_vehicles.py
Writes Assets/World/Art/Textures/Vehicles/<Car|Truck>_Body_<paint>.png.
"""
import os
import numpy as np
from PIL import Image

OUT = "Assets/World/Art/Textures/Vehicles"
SRC = {"Car": ("Assets/Opening/Art/Textures/Car_Body_col.png", (136, 160, 144)),
       "Truck": ("Assets/Trailer/Resources/Trailer/Truck_Body_col.png", (158, 53, 46))}
PAINTS = {"Car": {"silver": (150, 153, 158), "white": (205, 205, 200), "navy": (34, 46, 72), "maroon": (92, 30, 34),
                  "black": (28, 29, 31), "tan": (150, 132, 104),
                  "taxi": (214, 168, 34)},   # city cabs (B1055)
          "Truck": {"white": (210, 210, 204), "navy": (36, 50, 78), "forest": (44, 66, 50), "tan": (160, 140, 104),
                    "gray": (96, 99, 102)}}


def mask_for(kind, a):
    r, g, b = a[..., 0], a[..., 1], a[..., 2]
    if kind == "Truck":                        # red paint
        return np.clip((r - np.maximum(g, b) * 1.25) / 30.0, 0, 1)
    # sage-green paint: green a little above red and blue
    return np.clip((g - np.maximum(r, b) * 1.03) / 6.0, 0, 1) * np.clip((g - 18) / 20.0, 0, 1)


def main():
    os.makedirs(OUT, exist_ok=True)
    for kind, (path, paint) in SRC.items():
        im = Image.open(path).convert("RGBA")
        a = np.asarray(im).astype(np.float32)
        rgb = a[..., :3]
        lum = rgb @ np.array([0.299, 0.587, 0.114], np.float32)
        plum = float(np.dot(paint, [0.299, 0.587, 0.114]))
        m = mask_for(kind, rgb)[..., None]
        for name, col in PAINTS[kind].items():
            shade = (lum / plum)[..., None]
            new = np.clip(np.array(col, np.float32) * shade, 0, 255)
            out = rgb * (1 - m) + new * m
            res = np.concatenate([out, a[..., 3:]], axis=-1).astype(np.uint8)
            Image.fromarray(res, "RGBA").save(os.path.join(OUT, "%s_Body_%s.png" % (kind, name)))
            print(kind, name, "paint pixels %.0f%%" % (100 * float(m.mean())))


if __name__ == "__main__":
    main()
