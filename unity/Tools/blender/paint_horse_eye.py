"""The horse's eye (B1984): a dark brown iris with a level oval pupil, a dark rim, shade under the upper lid and a dark corner
toward the nose, where the eyeball comes through the lid. It was one near-black color that mirrored the sky like a steel ball.
Both eyes use the same small patch of the layout, u 0.908 to 0.990 and v 0.135 to 0.217, so the picture repeats 12 times
(materials.json, tile) and holds just that patch. The second picture holds the sky back under the lids (occlusion).

    python3 -I Tools/blender/paint_horse_eye.py      (run from unity/)
"""
import os
import numpy as np
from PIL import Image

TILE, SIZE, U0, V0 = 12, 256, 0.9077, 0.1353
MID = np.array([0.9637, 0.1787])                              # the middle of what shows between the lids
AXES = np.array([[-0.00133, -0.00143], [0.00144, -0.00161]])  # the step in the layout for 1.13 mm toward the nose, and for 1.13 mm up


def smooth(a, b, x): x = np.clip((x - a) / (b - a), 0, 1); return x * x * (3 - 2 * x)


def paint():
    y, x = np.mgrid[0:SIZE, 0:SIZE]; fu = (x + .5) / SIZE; fv = 1 - (y + .5) / SIZE
    def unwrap(f, lo): a = (np.floor(lo * TILE) + f) / TILE; return np.where(a < lo, a + 1 / TILE, a)
    uv = np.stack([unwrap(fu, U0), unwrap(fv, V0)], -1) - MID
    at = uv @ np.linalg.inv(AXES); nose, up = at[..., 0], at[..., 1]
    r = np.hypot(nose / 19.5, up / 17.5); turn = np.arctan2(up, nose)
    rng = np.random.default_rng(3); fiber = sum(rng.uniform(.4, 1) * np.sin(k * turn + rng.uniform(0, 6.28) + 1.5 * r) for k in (11, 17, 29, 41, 53)) / 5
    iris = np.array([.020, .009, .0044]) * (1 + .30 * fiber * smooth(.35, .6, r) + .9 * smooth(4, -13, up))[..., None]
    iris = iris * (1 - .80 * smooth(.74, 1.0, r))[..., None]
    hole = np.hypot(nose / 10.5, (up - .5) / 5.6); hole = smooth(1.12, .88, hole)[..., None]
    c = iris * (1 - hole) + np.array([.0035, .0030, .0032]) * hole
    white = smooth(1.0, 1.08, r)[..., None]; c = c * (1 - white) + np.array([.016, .010, .0075]) * white
    flesh = smooth(15.5, 18, nose)[..., None]; c = c * (1 - flesh) + np.array([.045, .030, .024]) * flesh
    c = c * (1 - .72 * smooth(2, 14, up))[..., None]
    sky = (.55 - .40 * smooth(-2, 10, up)) * (1 - .85 * flesh[..., 0]) * (1 - .5 * white[..., 0])
    s = np.where(c < .0031308, 12.92 * c, 1.055 * np.maximum(c, 1e-9) ** (1 / 2.4) - .055)
    return np.uint8(np.clip(s, 0, 1) * 255 + .5), np.uint8(np.clip(sky, 0, 1) * 255 + .5)


if __name__ == "__main__":
    out = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "Assets", "Ranch", "Art", "Textures")
    a, b = paint()
    Image.fromarray(a).save(os.path.join(out, "horse_eye_diff.jpg"), quality=92)
    Image.fromarray(b).convert("RGB").save(os.path.join(out, "horse_eye_ao.jpg"), quality=90)
