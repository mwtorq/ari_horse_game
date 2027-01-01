"""The red rock models' own picture, red_sandstone_diff.jpg (B1984): the caves' bedded cliff (Poly Haven cliff_side, CC0),
turned to the red of the canyon's ground.

The models wore rock_face_01's picture, which is a scan's sheet of separate pieces with smeared color between them and
not a repeating picture, so big faces showed fans of stripes (build 3756, world-new-canyon-shade).  This one repeats
cleanly and its beds lie level.  python3 -I make_red_sandstone.py <Assets/World/Art/Textures>
"""
import os, sys
import numpy as np
from PIL import Image

TEX = sys.argv[1]
lin = lambda p: (np.asarray(Image.open(p).convert("RGB"), float) / 255) ** 2.2
a = lin(os.path.join(TEX, "Town", "cave_wall_diff.jpg"))
ground = lin(os.path.join(TEX, "world_redrock_diff.png")).mean((0, 1))
want = ground * np.array([1.12, 1.45, 1.5])                         # a little lighter and paler than the ground: clean rock, not dust
gray = (a / a.mean((0, 1))).mean(-1, keepdims=True)                 # its light and dark, with half of its own change of hue
own = a / a.mean((0, 1))
out = np.clip((0.5 * gray + 0.5 * own) * want, 0, 1)
Image.fromarray(np.uint8(np.round(out ** (1 / 2.2) * 255))).save(os.path.join(TEX, "Town", "red_sandstone_diff.jpg"), quality=92)
print("red sandstone: mean", (out.mean((0, 1)) ** (1 / 2.2) * 255).round())
