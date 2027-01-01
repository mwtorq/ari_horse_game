"""Repainted body textures for the parked cars and pickups in town and the city (B521).

The SUV (Assets/Opening/Art/Textures/Car_Body_col.png) and the pickup (Assets/Trailer/Resources/Trailer/
Truck_Body_col.png) are from "Generic passenger car pack" by Comrade1280 (CC-BY 4.0, see THIRD_PARTY_NOTICES.md).
This keeps their shading and swaps only the paint: pixels close to the paint hue take the new color scaled by their
brightness against the paint's own. Trim, tires, glass and chrome (gray and black pixels) are left alone.

The model's pictures have the shade of an old light baked in: a car's sides come at 40% of its paint, so a yellow cab was
brown from the sidewalk and every car looked unlit. B2141 lifts that shade (the seams and gaps stay dark) and lays road
dust on the lower body, up the wheel arches and behind the wheels, by the height of each point over the road
(vehicle_heights.npz, from Tools/city/build_car_drivers.py).

Run from unity/: python3 -I Tools/world/repaint_vehicles.py
Writes Assets/World/Art/Textures/Vehicles/<Car|Truck>_Body_<paint>.png.
"""
import os
import numpy as np
from PIL import Image
from scipy.ndimage import gaussian_filter

OUT = "Assets/World/Art/Textures/Vehicles"
SRC = {"Car": ("Assets/Opening/Art/Textures/Car_Body_col.png", (136, 160, 144)),
       "Truck": ("Assets/Trailer/Resources/Trailer/Truck_Body_col.png", (158, 53, 46))}
PAINTS = {"Car": {"silver": (150, 153, 158), "white": (205, 205, 200), "navy": (34, 46, 72), "maroon": (92, 30, 34),
                  "black": (28, 29, 31), "tan": (150, 132, 104), "sage": (136, 160, 144),
                  "taxi": (214, 168, 34)},   # city cabs (B1055)
          "Truck": {"white": (210, 210, 204), "navy": (36, 50, 78), "forest": (44, 66, 50), "tan": (160, 140, 104),
                    "gray": (96, 99, 102), "red": (158, 53, 46)}}
WHEELS = {"Car": (1.365, -1.365), "Truck": (1.595, -1.595)}     # where the wheels stand along the car


def mask_for(kind, a):
    r, g, b = a[..., 0], a[..., 1], a[..., 2]
    if kind == "Truck":                        # red paint
        return np.clip((r - np.maximum(g, b) * 1.25) / 30.0, 0, 1)
    # sage-green paint: green a little above red and blue
    return np.clip((g - np.maximum(r, b) * 1.03) / 6.0, 0, 1) * np.clip((g - 18) / 20.0, 0, 1)


def noise(size, n=1024):
    rng = np.random.default_rng(2141 + size)
    a = gaussian_filter(rng.standard_normal((n, n)), size)
    return ((a - a.mean()) / a.std()).astype(np.float32)


def smooth(a, b, x):
    t = np.clip((x - a) / (b - a), 0, 1)
    return t * t * (3 - 2 * t)


def dust(kind, shape, h=None):
    """How much road dust lies on each point of the body picture, 0 to 1."""
    if h is None:
        h = np.load(os.path.join(os.path.dirname(os.path.abspath(__file__)), "vehicle_heights.npz"))[kind]
    z = np.asarray(Image.fromarray(h[..., 0]).resize(shape[::-1], Image.BILINEAR)).astype(np.float32) / 100
    y = np.asarray(Image.fromarray(h[..., 1]).resize(shape[::-1], Image.BILINEAR)).astype(np.float32) / 40 - 3
    blotch, grain = noise(22, shape[0]), noise(2, shape[0])
    d = 0.55 * smooth(0.80, 0.22, z + 0.05 * blotch)
    for w in WHEELS[kind]:                                                 # thrown up behind each wheel
        d = np.maximum(d, 0.75 * smooth(0.62, 0.15, np.hypot((y - w + 0.42) / 1.1, (z - 0.42))) * smooth(0.95, 0.6, z))
    d = d + 0.07 * smooth(1.2, 0.8, z)                                     # a thin film all over the sides
    arch = np.asarray(Image.fromarray(h[..., 2]).resize(shape[::-1], Image.BILINEAR)).astype(np.float32) / 255
    return np.clip(d * (1 + 0.16 * blotch + 0.14 * grain), 0, 0.8)[..., None], arch[..., None]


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
            shade = np.minimum(lum / plum, 1.1)
            shade = (np.where(shade < 1, np.maximum(shade, 1e-4) ** 0.5, shade) * smooth(0.04, 0.26, shade))[..., None]
            new = np.clip(np.array(col, np.float32) * shade, 0, 255)
            out = rgb * (1 - m) + new * m
            d, arch = dust(kind, out.shape[:2])
            out = out * (1 - d) + np.array((126, 117, 104), np.float32) * d
            out = out * (1 - arch) + np.array((20, 19, 18), np.float32) * arch      # the wheel arches' liners
            res = np.concatenate([out, a[..., 3:]], axis=-1).astype(np.uint8)
            Image.fromarray(res, "RGBA").save(os.path.join(OUT, "%s_Body_%s.png" % (kind, name)))
            print(kind, name, "paint pixels %.0f%%" % (100 * float(m.mean())))


if __name__ == "__main__":
    main()
