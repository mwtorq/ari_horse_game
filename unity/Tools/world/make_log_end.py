"""The sawn end of a log: Textures/Town/log_end_diff.jpg (B1984; log ends were a disk of plank picture).

The picture is the disk itself, bark rim at the edge: growth rings that wander, darker heartwood, checks opening from the
middle as it dried, the saw's faint arcs, gray weathering. Drawn here, no source picture.

Run from unity/: python3 -I Tools/world/make_log_end.py
"""
import os
import numpy as np
from PIL import Image
from scipy.ndimage import gaussian_filter, map_coordinates

OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "Assets", "World", "Art", "Textures", "Town", "log_end_diff.jpg")
N = 512
rng = np.random.default_rng(5557)


def noise(s):
    g = gaussian_filter(rng.standard_normal((N, N)), s, mode="wrap")
    return g / g.std()


y, x = (np.mgrid[:N, :N] + .5) / N * 2 - 1
x, y = x - 0.05, y + 0.04                                                      # the heart is never quite in the middle
a = np.arctan2(y, x)
r = np.hypot(x, y)
wob = r * (1 + 0.035 * np.sin(2 * a + .6) + 0.02 * np.sin(3 * a + 2) + 0.012 * np.sin(7 * a)) + 0.006 * noise(26)
widths = np.cumsum(rng.uniform(0.55, 1.5, 60))                                 # good years and poor years
year = np.interp(np.clip(wob, 0, 1.2), np.concatenate([[0], widths / widths[41]]), np.arange(61))
ph = year % 1
late = np.clip((ph - 0.45) / 0.45, 0, 1) ** 2 * np.clip((1 - ph) / 0.08, 0, 1)   # each ring darkens slowly, then stops sharply
heart = np.clip((0.60 - wob + 0.02 * noise(18)) / 0.10, 0, 1)
pale, core, gray = (np.array(c, float) for c in ((186, 158, 116), (150, 108, 70), (132, 124, 112)))
col = pale * (1 - heart[..., None]) + core * heart[..., None]
col = col * (1 - 0.30 * late)[..., None]
fade = np.clip(0.42 + 0.13 * noise(40) + 0.10 * noise(9), 0.1, 0.85)[..., None]
col = col * (1 - fade) + gray * (1 - 0.34 * late)[..., None] * fade
jag = 0.012 * noise(5) + 0.006 * noise(2)
for k in range(13):                                                            # checks: thin splits along the rays, one of them deep
    at = np.pi * 2 * (k + rng.uniform(-0.35, 0.35)) / 13
    r0, r1, w = (0.0, 0.93, 0.015) if k == 4 else (rng.uniform(0.0, 0.5), 0, rng.uniform(0.003, 0.007))
    r1 = r1 or min(0.93, r0 + rng.uniform(0.18, 0.5))
    off = np.abs(np.angle(np.exp(1j * (a - at))) * r + jag * np.clip(r * 3, 0, 1))
    t = np.clip((r - r0) / (r1 - r0), 0, 1)
    half = w * np.minimum(1, 4 * t) * (1 - t) ** 0.6
    col *= 1 - 0.70 * (np.clip((half - off) / 0.004 + .5, 0, 1) * (r > r0) * (r < r1))[..., None]
arcs = np.sin((np.hypot(x + 2.6, y + 0.9)) * 150 + 1.2 * noise(20))
col *= (1 + 0.025 * arcs + 0.035 * noise(1) + 0.03 * noise(4))[..., None]
q = np.hypot((np.mgrid[:N, :N][1] + .5) / N * 2 - 1, (np.mgrid[:N, :N][0] + .5) / N * 2 - 1)
rim = np.clip((q - 0.925 - 0.012 * noise(8)) / 0.02, 0, 1)[..., None]           # bark around it
col = col * (1 - rim) + np.array((70, 56, 44)) * (1 + 0.25 * noise(2))[..., None] * rim
Image.fromarray(np.clip(col + .5, 0, 255).astype(np.uint8)).save(OUT, quality=90)
print("log_end_diff.jpg", col.reshape(-1, 3).mean(0).round())
