"""The everyday look's beach sand (B1984, build 3756: the beaches came out pale olive under the sun). Sets the picture's
average to a warm pale beige and keeps every grain; a second run changes nothing. Run from unity/:
python3 -I Tools/style/beach_tone.py"""
import numpy as np
from PIL import Image, PngImagePlugin

FILE, MEAN = "Assets/World/Art/Textures/world_beach_diff.png", np.array((208.0, 187.0, 158.0))
image = Image.open(FILE)
px = np.asarray(image.convert("RGBA"), float).copy()
have = px[..., :3].reshape(-1, 3).mean(0)
if np.abs(have - MEAN).max() < 1.5:
    print("beach tone: already set")
else:
    for _ in range(4):
        px[..., :3] = np.clip(px[..., :3] * (MEAN / px[..., :3].reshape(-1, 3).mean(0)), 0, 255)
    note = PngImagePlugin.PngInfo()
    for k, v in image.info.items():
        if isinstance(v, str):
            note.add_text(k, v)
    Image.fromarray(np.rint(px).astype(np.uint8), "RGBA").save(FILE, pnginfo=note, optimize=True)
    print("beach tone:", have.round(), "to", px[..., :3].reshape(-1, 3).mean(0).round())
