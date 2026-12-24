"""Hillside Chapel's window glass (B1021): pale "cathedral glass" diamonds in lead cames, a few amber, rose and
blue panes, and a border. One tile is 1 m (UVS "t_stained" 1.0). Writes Assets/World/Art/Textures/Town/stained_glass.png.
Run: python3 -I Tools/world/make_stained_glass.py"""
import random
from PIL import Image, ImageDraw, ImageFilter

N = 512
rng = random.Random(1021)
im = Image.new("RGB", (N, N))
d = ImageDraw.Draw(im)
pale = [(236, 228, 196), (228, 232, 214), (240, 222, 190), (224, 226, 220)]
colour = [(214, 150, 60), (190, 92, 92), (92, 120, 178), (120, 156, 104)]
S = N // 8                                                            # diamond half-width: 8 across the tile
for j in range(-1, 18):
    for i in range(-1, 10):
        cx, cy = i * 2 * S + (S if j % 2 else 0), j * S
        c = rng.choice(colour) if rng.random() < 0.1 else rng.choice(pale)
        c = tuple(max(0, min(255, v + rng.randint(-10, 10))) for v in c)
        d.polygon([(cx, cy - S), (cx + S, cy), (cx, cy + S), (cx - S, cy)], fill=c)
for k in range(-N + S, 2 * N, 2 * S):                                   # lead cames along both diagonals
    d.line([(k, 0), (k + N, N)], fill=(38, 36, 34), width=5)
    d.line([(k, N), (k + N, 0)], fill=(38, 36, 34), width=5)
im = im.filter(ImageFilter.GaussianBlur(0.6))
px = im.load()
for y in range(N):                                                    # a little seedy, uneven glass
    for x in range(0, N, 3):
        if rng.random() < 0.02:
            r, g, b = px[x, y]
            px[x, y] = (min(255, r + 18), min(255, g + 18), min(255, b + 18))
im.save("Assets/World/Art/Textures/Town/stained_glass.png")
print("stained_glass.png", im.size)
