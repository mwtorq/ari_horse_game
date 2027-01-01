"""The caves' dripstone (B1984, build 3766: columns and stalactites wore the walls' bedded rock, which drew rings around
them like a stack of barrels). Textures/Town/town_dripstone_diff.jpg and town_dripstone_nor.jpg: calcite that ran down in
sheets and ribs, rust-brown in the hollows, with fine wrinkles across. One repeat is about 0.8 m around by 2 m up and it
joins itself on all sides. Drawn here, no downloads.

Run from unity/: python3 -I Tools/world/make_dripstone.py
"""
import os
import numpy as np
from PIL import Image
from scipy.ndimage import gaussian_filter

OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "Assets", "World", "Art", "Textures", "Town")
H, W = 1024, 512
rng = np.random.default_rng(672)


def noise(sy, sx):
    g = gaussian_filter(rng.standard_normal((H, W)), (sy, sx), mode="wrap")
    return g / g.std()


def slide(a, by):
    """Each row moved sideways a little, so the ribs wander as running water does."""
    x = np.arange(W)
    return np.stack([np.interp(x + by[j], np.arange(-W, 2 * W), np.tile(a[j], 3)) for j in range(H)])


wander = gaussian_filter(rng.standard_normal(H), 70, mode="wrap")
wander = wander / wander.std() * 4
ribs = slide(0.7 * noise(110, 15) + 0.6 * noise(45, 6) + 0.35 * noise(16, 2.5) + 0.3 * noise(9, 9), wander)
folds = noise(3, 26) * np.clip(0.6 + 0.5 * noise(60, 40), 0, 1.4)            # the small terraces a slow film leaves
grain = noise(0.8, 0.8)
rock = np.asarray(Image.open(os.path.join(OUT, "cave_rock_diff.jpg")).convert("L").resize((W, W), Image.LANCZOS), float)
rock = np.vstack([rock, np.roll(rock, 190, 1)])                              # the cave's own stone shows in the fine grain
rock = rock / gaussian_filter(rock, 9, mode="wrap") - 1
rock = np.clip(rock / rock.std(), -2.5, 2.5)
height = ribs + 0.16 * folds + 0.05 * grain + 0.16 * rock

low = np.clip(0.42 - 0.3 * ribs, 0, 1)[..., None]                            # how deep in a hollow
pale, rust, dirt = np.array((168., 152., 128.)), np.array((124., 101., 76.)), np.array((98., 84., 68.))
c = pale * (1 - low) + rust * low
stain = np.clip(0.55 * slide(noise(170, 24), wander) - 0.25, 0, 0.8)[..., None]
c = c * (1 - stain) + dirt * stain
c *= (1 + 0.045 * folds + 0.03 * grain + 0.09 * rock + 0.06 * noise(30, 20))[..., None]
Image.fromarray(np.clip(c, 0, 255).astype(np.uint8)).save(os.path.join(OUT, "town_dripstone_diff.jpg"), quality=90)

h = height * 3.2
gx = (np.roll(h, -1, 1) - np.roll(h, 1, 1)) / 2
gy = (np.roll(h, 1, 0) - np.roll(h, -1, 0)) / 2                               # green up, as the other normal maps
n = np.dstack([-gx, -gy, np.ones_like(h)])
n /= np.linalg.norm(n, axis=2, keepdims=True)
Image.fromarray(((n * .5 + .5) * 255 + .5).astype(np.uint8)).save(os.path.join(OUT, "town_dripstone_nor.jpg"), quality=92)
print("dripstone", c.reshape(-1, 3).mean(0).round())
