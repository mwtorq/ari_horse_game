"""Makes the mown lawn picture for the stadium pitch and the university quad (B1535), and the sun-dried
grass of the zoo's savanna and prairie yards (B1545), from the world's own grass picture.

Run from unity/:  python -I Tools/world/make_lawn.py
The world picture is bright and keeps a height in its alpha, so this drops the alpha and settles the color to a dry, matte turf."""
import numpy as np
from PIL import Image

SRC = "Assets/World/Art/Textures/world_grass_diff.png"
OUT = "Assets/World/Art/Textures/Town/town_%s_diff.jpg"

a = np.asarray(Image.open(SRC).convert("RGB"), np.float32) / 255.0
grey = a @ np.array([0.3, 0.59, 0.11], np.float32)
detail = grey / grey.mean()
own = a / a.reshape(-1, 3).mean(0)                                  # the picture's own color changes, kept at a third
for name, turf in (("lawn", (0.42, 0.46, 0.23)), ("savanna", (0.60, 0.51, 0.31))):       # matte, slightly dry; and sun-dried
    out = np.array(turf, np.float32) * detail[..., None] ** 0.8 * (0.67 + 0.33 * own)
    Image.fromarray((np.clip(out, 0, 1) * 255).astype(np.uint8)).save(OUT % name, quality=88)
