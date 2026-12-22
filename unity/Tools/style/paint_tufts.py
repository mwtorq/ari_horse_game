"""Style copy of the grass and wildflower tuft atlas (B447): broader, softer blades that are lighter toward the tips
and deeper at the base, and stronger flower colors. Same size, layout and name, so Style.StyleLook swaps it in by
name while the style is on.

Run from unity/: python3 -I Tools/style/paint_tufts.py Assets/Ranch/Art/Textures/ground_tuft_atlas.png Assets/Style/Resources/Style/Tex
"""
import os, sys
import numpy as np
from PIL import Image, ImageFilter

src, out_dir = sys.argv[1], sys.argv[2]
im = Image.open(src).convert("RGBA")
w, h = im.size
a = np.asarray(im, np.float32) / 255.0
rgb, alpha = a[..., :3], a[..., 3]

# Spread each blade's color into the clear pixels round it, then widen the blades by about a pixel and a half.
pre = Image.fromarray((np.clip(rgb * alpha[..., None], 0, 1) * 255).astype(np.uint8))
al = Image.fromarray((alpha * 255).astype(np.uint8))
pre_b = np.asarray(pre.filter(ImageFilter.GaussianBlur(2.2)), np.float32) / 255.0
al_b = np.asarray(al.filter(ImageFilter.GaussianBlur(2.2)), np.float32) / 255.0
spread = pre_b / np.maximum(al_b[..., None], 1e-3)
solid = alpha[..., None]
color = rgb * solid + spread * (1 - solid)
wide = np.asarray(al.filter(ImageFilter.MaxFilter(3)).filter(ImageFilter.GaussianBlur(0.7)), np.float32) / 255.0
alpha2 = np.clip(np.maximum(alpha, wide * 1.15), 0, 1)

# Blades (greens) go lighter and a little yellower toward the tips and deeper at the base; flowers keep their own
# color and get stronger. Two rows of tiles, each row's base at its bottom edge.
rows = 2
v = 1.0 - (np.arange(h) % (h // rows)) / float(h // rows - 1)          # 0 at the base of a row, 1 at its top
v = v[:, None, None]
mx, mn = color.max(-1, keepdims=True), color.min(-1, keepdims=True)
is_green = ((color[..., 1:2] >= color[..., 0:1]) & (color[..., 1:2] > color[..., 2:3])).astype(np.float32)
tip = np.array([1.22, 1.20, 0.92], np.float32)
base = np.array([0.80, 0.96, 0.80], np.float32)
grass = color * (base + (tip - base) * v ** 0.8)
gray = color.mean(-1, keepdims=True)
flower = gray + (color - gray) * 1.3
color = np.clip(grass * is_green + flower * (1 - is_green), 0, 1)

out = np.dstack([color, alpha2[..., None]])
os.makedirs(out_dir, exist_ok=True)
dst = os.path.join(out_dir, os.path.basename(src))
Image.fromarray((out * 255 + 0.5).astype(np.uint8), "RGBA").save(dst)
print("made ->", dst)
