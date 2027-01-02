"""The hollows of a horse as a shade map for its coat material (B1984). In open shade URP Lit lays the same flat sky color
over every slanting edge, so the folds of a brown horse's flank, chest and elbow showed a gray film (build 3770's farrier
still). With this map the folds stay dark. Only real hollows darken; open hide stays as it is. From unity/:
python3 Tools/blender/coat_shade_map.py   (reads the bakes of bake_coat_shape.py in Tools/blender/data)"""
import os
import numpy as np
from PIL import Image
from scipy import ndimage as nd

HERE = os.path.dirname(os.path.abspath(__file__))
for model, name in (("paint", "horse_coat_ao"), ("akhal", "akhal_coat_ao")):
    a = np.asarray(Image.open(os.path.join(HERE, "data", model + "_coat_ao.png")).convert("L"), np.float32)
    i = nd.distance_transform_edt(nd.binary_dilation(a < 6, iterations=1), return_distances=False, return_indices=True)      # no texel baked there
    a = nd.gaussian_filter(a[i[0], i[1]], 2.5)
    t = np.clip((a - 25) / 110, 0, 1); a = .42 + .58 * t * t * (3 - 2 * t)
    if model == "paint":                                    # the inside of a nostril sees no sky, and the lashes take their color there
        deep = Image.open(os.path.join(HERE, "data", "paint_coat_nostrils.png")).convert("L"); full = Image.new("L", (4096, 4096)); full.paste(deep, (3200, 60))
        d = nd.maximum_filter(np.asarray(full.resize(a.shape[::-1], Image.BOX), np.float32), 3) / 183; d = np.clip((d - .25) / .5, 0, 1); a = a * (1 - .92 * d)
    p = "Assets/Ranch/Art/Textures/%s.png" % name
    Image.fromarray((a * 255 + .5).astype(np.uint8)).save(p, optimize=True); print(p, "mean %.2f" % a.mean(), "below .6: %.0f%%" % (100 * (a < .6).mean()))
