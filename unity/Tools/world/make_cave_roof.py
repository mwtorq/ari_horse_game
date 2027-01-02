"""The underside of a rock bed for cave roofs (B1984, build 3770). The wall's picture is all level beds: laid flat on a roof
they ran across the passage as rings, and every facet of the roof broke them into zigzags. This is bare rock with no beds,
Poly Haven rock_boulder_dry (CC0, already in the game), brought to the color and contrast of each wall's own picture, with the
water-worn hollows deepened. World/CaveRock shows it on every face that looks down or up.
python3 -I make_cave_roof.py <Assets/World/Art/Textures/Town>"""
import os, sys
import numpy as np
from PIL import Image, ImageFilter

T = sys.argv[1]
src = Image.open(os.path.join(T, "rock_boulder_dry_diff.jpg")).convert("RGB")
a = np.asarray(src, float)
big = Image.new("RGB", (3 * src.width, 3 * src.height))
for i in range(9):
    big.paste(src, (src.width * (i % 3), src.height * (i // 3)))
soft = np.asarray(big.filter(ImageFilter.GaussianBlur(90)).crop((src.width, src.height, 2 * src.width, 2 * src.height)), float)
fine = a - soft
flat = a.mean((0, 1)) + 0.55 * (soft - soft.mean((0, 1))) + 1.25 * fine          # less of its big blotches, more of its grain
gray = flat.mean(-1, keepdims=True)
for wall, roof in (("cave_rock_diff.jpg", "cave_roof_diff.jpg"), ("quarry_wall_diff.jpg", "quarry_roof_diff.jpg")):
    w = np.asarray(Image.open(os.path.join(T, wall)).convert("RGB"), float)
    m = w.mean((0, 1))
    k = (gray - gray.mean()) / gray.std()
    hue = (flat - gray) - (flat - gray).mean((0, 1))
    out = m * (0.96 + 0.2 * k) + 0.7 * hue
    Image.fromarray(np.clip(out, 0, 255).astype(np.uint8)).save(os.path.join(T, roof), quality=90)
    print(roof, out.mean((0, 1)).round(), out.std((0, 1)).round())
