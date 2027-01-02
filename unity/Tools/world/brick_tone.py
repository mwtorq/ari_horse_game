"""The towns' and shops' brick in the red-brown of real fired brick (B2360): the photo is an orange brick, and in true color
its sunny walls looked like orange plastic. Each picture's average moves to the color written here, every brick with it, so a
second run changes nothing. The bright look's copy comes from Tools/style/real_grain.py, run after this.
Run from unity/:  python3 -I Tools/world/brick_tone.py"""
import numpy as np
from PIL import Image

TOWN = "Assets/World/Art/Textures/Town/"
for name, want in (("town_brick_diff.jpg", (156, 110, 88)), ("town_brick_worn_diff.jpg", None)):
    a = np.asarray(Image.open(TOWN + name).convert("RGB"), np.float32)
    mean = a.reshape(-1, 3).mean(0)
    if want is None:                                        # the worn copy: as bright as it was, in the new brick's color
        want = np.array((156, 110, 88), np.float32) * (mean.sum() / 354)
    if np.abs(mean - want).max() < 2.5:
        print(name, "has its color already")
        continue
    for _ in range(4):
        a = (a * (np.asarray(want, np.float32) / a.reshape(-1, 3).mean(0))).clip(0, 255)
        a[..., 2] = np.minimum(a[..., 2], a[..., 1] * 0.94)          # the mortar stays a warm gray
    Image.fromarray((a + 0.5).astype(np.uint8)).save(TOWN + name, quality=92)
    print(name, mean.round(), "to", np.round(want))
