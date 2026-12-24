"""Paints the travelers' saddlebag leather (Assets/Travelers/Art/pack_leather.png): a light, nearly gray
grain so the per-traveler leather color tints it, worn and darker patches, scuffs, and stitch lines just
inside the edges of the soft-box mesh (Travelers/Scripts/SoftShapes.cs: u runs around the bag, the box's
corners are at u = 1/8, 3/8, 5/8, 7/8; v runs bottom to top with the edges at v = 1/4 and 3/4).
Run from unity/: python3 -I Tools/travelers/pack_leather.py Assets/Travelers/Art/pack_leather.png"""
import sys
import numpy as np
from PIL import Image, ImageFilter

N = 512
rng = np.random.default_rng(790)

def noise(scale, octaves=4):
    out = np.zeros((N, N), np.float32)
    amp, tot = 1.0, 0.0
    for o in range(octaves):
        s = max(2, int(N / scale * 2 ** o))
        small = rng.random((s, s)).astype(np.float32)
        big = np.asarray(Image.fromarray((small * 255).astype(np.uint8)).resize((N, N), Image.BICUBIC), np.float32) / 255
        out += big * amp
        tot += amp
        amp *= 0.5
    return out / tot

grain = noise(6, 3)                    # fine pebbled grain
mottle = noise(96, 3)                  # broad worn patches
v = 0.86 + 0.10 * (grain - 0.5) + 0.16 * (mottle - 0.5)
# scuffs: short light streaks
img = Image.fromarray(np.clip(v * 255, 0, 255).astype(np.uint8))
sc = Image.new("L", (N, N), 0)
from PIL import ImageDraw
d = ImageDraw.Draw(sc)
for _ in range(40):
    x, y = rng.integers(0, N, 2)
    ang = rng.random() * np.pi
    ln = rng.integers(8, 30)
    d.line([(x, y), (x + ln * np.cos(ang), y + ln * np.sin(ang))], fill=int(rng.integers(20, 55)), width=1)
sc = sc.filter(ImageFilter.GaussianBlur(0.8))
a = np.asarray(img, np.float32) + np.asarray(sc, np.float32)
# stitches: dashed light thread with a dark needle-hole groove beside it
def hline(yf):
    y = int(yf * N)
    a[y + 2:y + 4, :] *= 0.93
    for x in range(0, N, 8):
        a[y - 1:y + 2, x:x + 5] = 250
def vline(xf):
    x = int(xf * N)
    a[:, x + 2:x + 4] *= 0.93
    for y in range(0, N, 8):
        a[y:y + 5, x - 1:x + 2] = 250
for c in (0.125, 0.375, 0.625, 0.875):
    vline(c - 0.022); vline(c + 0.022)
for c in (0.25, 0.75):
    hline(c - 0.03); hline(c + 0.03)
Image.fromarray(np.clip(a, 0, 255).astype(np.uint8)).convert("RGB").save(sys.argv[1])
print("wrote", sys.argv[1])
