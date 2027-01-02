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
ribs = slide(0.8 * noise(190, 17) + 0.55 * noise(120, 7) + 0.25 * noise(60, 2.5) + 0.22 * noise(13, 11), wander)
folds = noise(3, 26) * np.clip(0.6 + 0.5 * noise(60, 40), 0, 1.4)            # the small terraces a slow film leaves
grain = noise(0.8, 0.8)
rock = np.asarray(Image.open(os.path.join(OUT, "rock_boulder_dry_diff.jpg")).convert("L").resize((W, W), Image.LANCZOS), float)
lap = np.linspace(0, 1, 64)[:, None]                                         # the two halves lie over each other by 64 rows at both joints: a hard line crossed every column
two = np.roll(rock, 190, 1)
ends = np.vstack([rock, rock[:64]]), np.vstack([two, two[:64]])
rock, two = ends[0][:W].copy(), ends[1][:W].copy()
rock[:64], two[:64] = (1 - lap) * ends[1][W:] + lap * ends[0][:64], (1 - lap) * ends[0][W:] + lap * ends[1][:64]
rock = np.vstack([rock, two])                              # an even stone for the fine grain: the walls' own has level beds, which drew it as woven sacking (build 3769)
rock = rock / gaussian_filter(rock, 14, mode="wrap") - 1
rock = np.clip(rock / rock.std(), -2.5, 2.5)
height = ribs + 0.07 * folds + 0.03 * grain + 0.12 * rock

low = np.clip(0.42 - 0.3 * ribs, 0, 1)[..., None]                            # how deep in a hollow
pale, rust, dirt = np.array((206., 196., 175.)), np.array((156., 131., 101.)), np.array((122., 109., 91.))
c = pale * (1 - low) + rust * low
stain = np.clip(0.55 * slide(noise(170, 24), wander) - 0.25, 0, 0.8)[..., None]
c = c * (1 - stain) + dirt * stain
c *= (1 + 0.02 * folds + 0.02 * grain + 0.085 * rock + 0.05 * noise(30, 20))[..., None]
Image.fromarray(np.clip(c, 0, 255).astype(np.uint8)).save(os.path.join(OUT, "town_dripstone_diff.jpg"), quality=90)

h = height * 3.2
gx = (np.roll(h, -1, 1) - np.roll(h, 1, 1)) / 2
gy = (np.roll(h, 1, 0) - np.roll(h, -1, 0)) / 2                               # green up, as the other normal maps
n = np.dstack([-gx, -gy, np.ones_like(h)])
n /= np.linalg.norm(n, axis=2, keepdims=True)
Image.fromarray(((n * .5 + .5) * 255 + .5).astype(np.uint8)).save(os.path.join(OUT, "town_dripstone_nor.jpg"), quality=92)
print("dripstone", c.reshape(-1, 3).mean(0).round())
