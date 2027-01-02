"""The Old Quarry's cut stone (B1984): town_quarry_diff.jpg and town_quarry_nor.jpg from Poly Haven's Quarry Wall 02 (CC0),
its brown turned to the gray of the quarry's own ground and lightened. By hand, with the folder of downloads:
python3 -I make_quarry_face.py <downloads> <Assets/World/Art/Textures/Town>
"""
import os, sys
import numpy as np
from PIL import Image, ImageFilter

SRC, OUT = sys.argv[1:3]
im = Image.open(os.path.join(SRC, "quarry_wall_02_diff.jpg")).convert("RGB")
a = np.asarray(im).astype(float)
wide = np.asarray(im.resize((64, 64), Image.BOX).filter(ImageFilter.GaussianBlur(6)).resize(im.size, Image.BICUBIC)).astype(float)
a = a * (0.35 + 0.65 * a.mean((0, 1)) / np.maximum(wide, 1))                # no broad light and dark fields: they would show as a pattern
gray = a.mean(2, keepdims=True)
a = gray + (a - gray) * 0.38                                                 # iron stain stays, as a tint
a = a / a.mean((0, 1)) * np.array((172.0, 168.0, 158.0))
m = a.mean()
a = m + (a - m) * 1.0
Image.fromarray(np.clip(a, 24, 245).astype(np.uint8)).resize((1024, 1024), Image.LANCZOS).save(os.path.join(OUT, "town_quarry_diff.jpg"), quality=88)
Image.open(os.path.join(SRC, "quarry_wall_02_nor.jpg")).convert("RGB").resize((1024, 1024), Image.LANCZOS).save(os.path.join(OUT, "town_quarry_nor.jpg"), quality=92)
