"""Split, dried cod for the harbors' racks (one picture, one fish): opened flat along its back, skin side cut, pale straw-colored
flesh with the line of the backbone, the rows of muscle slanting away from it, and a browner, salt-crusted edge. It stood as
brown boards before. The tail is at the top of the picture. Writes town_driedfish_diff.jpg.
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


y, x = np.mgrid[0:N, 0:N] / (N - 1.0)
u = (x - 0.5) * 2                                                    # -1 to 1 across the opened fish
wob = 0.02 * noise(4, 4)
rows = np.sin((y * 20 + 2.4 * np.abs(u) + wob * 6) * np.pi)           # the muscle's bands, a V down each side
flesh = np.array([0.80, 0.69, 0.47]) * (1 + 0.045 * rows + 0.05 * noise(7, 5) + 0.03 * noise(60, 60))[..., None]
amber = np.clip(0.28 + 0.20 * noise(4, 3) + 0.35 * np.abs(u) ** 3, 0, 0.8)[..., None]
c = flesh * (1 - amber) + np.array([0.58, 0.40, 0.20]) * amber
spine = np.exp(-((u + 0.25 * wob) / 0.035) ** 2)[..., None]
c = c * (1 - 0.55 * spine) + np.array([0.42, 0.27, 0.15]) * 0.55 * spine
blood = (np.exp(-((u) / 0.10) ** 2) * np.clip((y - 0.45) * 2, 0, 1) * 0.35)[..., None]
c = c * (1 - blood) + np.array([0.40, 0.20, 0.12]) * blood
edge = np.clip((np.abs(u) - 0.86 + 0.05 * noise(9, 9)) / 0.14, 0, 1)[..., None]
c = c * (1 - 0.6 * edge) + np.array([0.36, 0.27, 0.17]) * 0.6 * edge
salt = np.clip(noise(90, 90) * 0.5 - 0.9, 0, 0.5)[..., None]
c = c * (1 - salt) + np.array([0.90, 0.86, 0.76]) * salt
tail = np.clip((0.16 - y) / 0.10, 0, 1)[..., None]
c = c * (1 - 0.6 * tail) + np.array([0.40, 0.30, 0.19]) * (1 + 0.25 * np.sin(u * 40))[..., None] * 0.6 * tail
Image.fromarray((np.clip(c, 0, 1) * 255).astype(np.uint8)).save("Assets/World/Art/Textures/Town/town_driedfish_diff.jpg", quality=90)
