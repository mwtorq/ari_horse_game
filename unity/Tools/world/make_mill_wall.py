"""The wall of the three old windmills and the cloth on their sails (B1984, build 3765: the towers were smooth gray cones and
the sails flat white boards). One picture goes once around a tower and once up it: whitewash over fieldstone, fallen away
in patches, with rain streaks under the eaves and the windows and a splash line at the foot.
Writes Textures/Town/mill_wall_diff.jpg, mill_wall_nor.jpg and sail_cloth_diff.jpg from the town's own pictures.
Run from unity/: python3 -I Tools/world/make_mill_wall.py
"""
import numpy as np
from PIL import Image
from scipy import ndimage

T = "Assets/World/Art/Textures/Town/"
W, H = 2048, 1152                                      # 20 m around, 12 m up
rng = np.random.default_rng(3765)


def lin(name, w, h, px):
    """A tiling town picture laid over w x h pixels at px pixels to a repeat, 0 to 1."""
    a = np.asarray(Image.open(T + name).convert("RGB").resize((px, px), Image.LANCZOS)).astype(np.float32) / 255
    return np.tile(a, (h // px + 1, w // px + 1, 1))[:h, :w]


def noise(s, sy=None):
    n = ndimage.gaussian_filter(rng.standard_normal((H, W)), (sy or s, s), mode=("nearest", "wrap"))
    return n / n.std()


stone = lin("town_stone_diff.jpg", W, H, 256)
coat = lin("town_adobe_diff.jpg", W, H, 512)
coat = coat.mean(-1, keepdims=True) / coat.mean()
y = np.linspace(1, 0, H)[:, None]                       # 0 at the foot, 1 under the cap
bare = noise(46) * 0.6 + noise(14) * 0.35 + noise(4) * 0.16 + 1.5 * np.clip((0.16 - y) / 0.16, 0, 1) + 0.5 * np.clip((y - 0.93) / 0.07, 0, 1)
bare = np.clip((bare - 1.28) / 0.10, 0, 1)
bare = ndimage.gaussian_filter(bare, 0.8, mode=("nearest", "wrap"))
wash = np.array([0.90, 0.875, 0.815]) * (0.86 + 0.14 * coat) * (1 + 0.030 * noise(30)[..., None] + 0.014 * noise(3)[..., None])
# rain streaks: fine upright stains, strongest under the eaves and where the mill's six windows are
streak = np.clip(noise(5, 190) * 0.5 + noise(2, 120) * 0.35 - 0.25, 0, 2.2) * (0.35 + 0.65 * np.clip((y - 0.45) / 0.5, 0, 1))
x = (np.arange(W) + 0.5) / W
for k in range(3):
    for top in (0.385, 0.67):                          # the sills' heights
        cx = ((30 + 120 * k) / 360.0) % 1.0
        dx = np.abs((x - cx + 0.5) % 1.0 - 0.5) * 20.0
        for off in (-0.42, 0.42):
            near = np.exp(-((np.abs((x - cx + 0.5) % 1.0 - 0.5) * 0 + ((x - cx + 0.5) % 1.0 - 0.5) * 20.0 - off) / 0.11) ** 2)
            streak += 1.5 * near * np.clip((top - y) * 12, 0, 1) * np.exp(-np.clip(top - y, 0, 1) * 9) * (1 + 0.3 * noise(3, 40))
wash *= 1 - np.clip(streak, 0, 2.5)[..., None] * np.array([0.075, 0.085, 0.10])
foot = np.clip((0.20 - y + 0.02 * noise(40)) / 0.20, 0, 1) ** 1.4
wash = wash * (1 - foot[..., None] * np.array([0.26, 0.24, 0.34]))
moss = np.clip(noise(20) - 0.9, 0, 1) * foot
wash = wash * (1 - moss[..., None] * np.array([0.20, 0.10, 0.26]))
edge = np.clip(ndimage.gaussian_filter(bare, 5, mode=("nearest", "wrap")) - bare, 0, 1) * 1.1   # the coat's broken edge shades the stone beside it
crack = np.abs(noise(26) + 0.35 * noise(7))
crack = np.clip(1 - crack / 0.022, 0, 1) * np.clip(noise(70) - 0.5, 0, 1)
wash *= 1 - 0.38 * crack[..., None]
rough = (0.65 * stone.mean(-1, keepdims=True) + 0.35 * stone) / stone.mean() * np.array([0.50, 0.475, 0.43])
b = bare[..., None]
out = wash * (1 - b) + rough * (1 - 0.35 * edge[..., None]) * b
out = out * (1 - 0.25 * np.clip(edge, 0, 1)[..., None] * (1 - b))
Image.fromarray((out.clip(0, 1) * 255).round().astype(np.uint8)).save(T + "mill_wall_diff.jpg", quality=88)
h = (1 - bare) * 3.0 + ndimage.gaussian_filter(stone.mean(-1), 1.2, mode="wrap") * 7.0 * bare + noise(6) * 0.22 * (1 - bare) + noise(2) * 0.10 - crack * 0.8
h = ndimage.zoom(h, 0.5, order=1)
gx = (np.roll(h, -1, 1) - np.roll(h, 1, 1)) * 0.5
gy = np.gradient(h, axis=0)
n = np.stack([-gx, gy, np.ones_like(h)], -1)
n /= np.linalg.norm(n, axis=-1, keepdims=True)
Image.fromarray(((n * 0.5 + 0.5) * 255).round().astype(np.uint8)).save(T + "mill_wall_nor.jpg", quality=92)

# old sailcloth: cream, grayed along its folds, two seams
S = 512
def tile(s, sy=None):
    q = ndimage.gaussian_filter(rng.standard_normal((S, S)), (sy or s, s), mode="wrap")
    return q / q.std()
c = np.array([0.84, 0.80, 0.69]) * (1 + 0.045 * tile(40)[..., None] + 0.03 * tile(9)[..., None] + 0.018 * tile(1, 3)[..., None])
spots = np.clip(tile(24) - 1.0, 0, 1.5)
c *= 1 - spots[..., None] * np.array([0.13, 0.15, 0.20])
c *= 1 - np.clip(tile(3, 70) - 0.9, 0, 1.5)[..., None] * 0.09
for s in (S // 4, 3 * S // 4):
    c[:, s:s + 2] *= 0.72
    c[:, s + 2:s + 9] *= 1.03
Image.fromarray((c.clip(0, 1) * 255).round().astype(np.uint8)).save(T + "sail_cloth_diff.jpg", quality=88)
