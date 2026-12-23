# Makes the two old notices on the town board (B235). Usage: python3 -I make_old_notices.py <out.png> <0 hay | 1 lost>
import os, sys, random
from PIL import Image, ImageDraw, ImageFont, ImageFilter
out, which = sys.argv[1], int(sys.argv[2])
W, H = 256, 340
random.seed(11 + which)
base = [(214, 204, 176), (222, 214, 196)][which]
img = Image.new("RGB", (W, H), base); px = img.load()
for y in range(H):
    for x in range(W):
        n = random.randint(-8, 8); e = min(x, y, W-1-x, H-1-y); a = max(0, 12-e)*1.6
        r, g, b = px[x, y]; px[x, y] = (int(r+n-a), int(g+n-a*1.1), int(b+n-a*1.6))
d = ImageDraw.Draw(img); ink = (44, 36, 30)
B = ImageFont.truetype(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "Assets", "Fonts", "Resources", "GameFont", "Signika-Bold.ttf"), 36)   # the game font (B700)
R = ImageFont.truetype(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "Assets", "Fonts", "Resources", "GameFont", "Signika-Regular.ttf"), 21)
def c(y, t, f, col=ink):
    w = d.textlength(t, font=f); d.text(((W-w)/2, y), t, font=f, fill=col)
if which == 0:
    c(30, "HAY", B); c(70, "FOR SALE", B)
    d.line((40, 122, W-40, 122), fill=ink, width=2)
    for i, t in enumerate(["Square bales", "Dry, clean, sweet", "Ask at", "Frank's Garden", "Center"]): c(140 + i*30, t, R)
else:
    c(30, "LOST", B, (120, 30, 26))
    for i, t in enumerate(["Brown leather", "halter, brass", "buckle. Last seen", "by the barrel pen.", "Reward offered.", "Ask at Gary's"]): c(90 + i*30, t, R)
img = img.filter(ImageFilter.GaussianBlur(0.5)); img.save(out)
