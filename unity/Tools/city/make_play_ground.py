"""The bare earth of the playground (B2109): one see-through picture laid over the wood chips and the lawn round them.
It was a second surface poking through the chips and the grass, so the swings stood over a clean gray oval and the lawn
met the earth in a saw-toothed line. Now the earth thins out: into chips kicked back over it, and into the grass.
The picture covers 13.6 m (across) by 12 m, as CityPlayground.cs lays it; the places below are the ones in that file.

    python3 -I unity/Tools/city/make_play_ground.py        (a few seconds)

Writes unity/Assets/CityLife/Art/Play_Worn.png (color, and how much covers the ground).
"""
import os
import numpy as np
from PIL import Image
from scipy.ndimage import gaussian_filter

OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "../../Assets/CityLife/Art/Play_Worn.png")
N, WX, WZ = 1024, 13.6, 12.0
rng = np.random.default_rng(2109)
X, Z = np.meshgrid((np.arange(N) + 0.5) / N * WX - WX / 2, (np.arange(N) + 0.5) / N * WZ - WZ / 2)
PX = N / WX


def noise(size):
    """Even noise with lumps about size meters across, 0 mean, 1 spread."""
    a = gaussian_filter(rng.standard_normal((N, N)), size * PX / 2.2)
    return (a - a.mean()) / a.std()


def smooth(a, b, x):
    t = np.clip((x - a) / (b - a), 0, 1)
    return t * t * (3 - 2 * t)


big, mid, small, grit = noise(0.9), noise(0.28), noise(0.07), noise(0.03)
half_x, half_z = 5.62, 4.82
# the chips: worn through where feet drag and land (x, z, half width, half length, how bare)
bare = np.full((N, N), -1.0)
for x, z, hx, hz, k in ((-4.1, -0.45, 0.42, 0.95, 1.0), (-2.5, -0.45, 0.42, 0.95, 1.0), (-3.3, -0.3, 1.5, 0.75, 0.45),       # under the two swings
                        (2.8, 2.55, 0.62, 0.75, 1.0), (2.8, -2.35, 0.55, 0.45, 0.8),                                        # foot of the slide, foot of its ladder
                        (-1.2, 3.1, 0.42, 0.4, 0.75), (1.6, 3.1, 0.42, 0.4, 0.75)):                                        # the ends of the seesaw
    d = np.hypot((X - x) / hx, (Z - z) / hz)
    bare = np.maximum(bare, k * (1.55 - d))
edge = bare + 0.16 * mid + 0.13 * small + 0.10 * grit
inside = (np.abs(X) < 5.5) & (np.abs(Z) < 4.7)
chips = smooth(0.22, 1.05, edge + 0.10 * grit) * inside                     # a wide, grainy edge: earth thins out into the chips (B2136)
# the lawn: trodden away beside the timbers, thinning out over half a meter, with blades standing in it
out = np.maximum(np.abs(X) - half_x, np.abs(Z) - half_z)
reach = 0.30 + 0.10 * big
lawn = smooth(0.34, -0.10, out - reach + 0.10 * mid + 0.085 * small + 0.055 * grit) * (out > -0.12)
lawn *= smooth(0.0, 0.12, np.minimum(WX / 2 - np.abs(X), WZ / 2 - np.abs(Z)))
cover = np.clip(np.maximum(chips, lawn), 0, 1)
# packed earth: a dry crust, darker where it is damp and deep, with pebbles and bits of chip
tone = 1 + 0.045 * big + 0.06 * mid + 0.05 * small + 0.07 * grit
tone *= 1 - 0.16 * smooth(0.7, 1.5, bare)
rgb = np.array([0.475, 0.395, 0.295])[None, None] * tone[..., None]
stones = smooth(2.1, 2.5, noise(0.035))[..., None]
rgb = rgb * (1 - 0.7 * stones) + np.array([0.60, 0.56, 0.49]) * 0.7 * stones
stray = (smooth(1.55, 1.8, noise(0.05)) * inside * smooth(1.25, 0.5, bare))[..., None]
cover = cover * (1 - 0.85 * stray[..., 0])                               # chips lying on the earth show through as holes
a = np.concatenate([np.clip(rgb, 0, 1), cover[..., None]], -1)
# row 0 of a picture is its top; in the game v runs up from the bottom, with z
Image.fromarray((a * 255 + 0.5).astype(np.uint8), "RGBA").transpose(Image.FLIP_TOP_BOTTOM).save(OUT, optimize=True)
print("Play_Worn.png", round(float(cover.mean()), 3))
