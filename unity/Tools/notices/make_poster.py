# Makes Assets/Ranch/Art/Textures/notice_poster_diff.png (B235). Usage: python3 -I make_poster.py <out.png>
import os, sys, random, math
from PIL import Image, ImageDraw, ImageFont, ImageFilter
out = sys.argv[1]
W, H = 512, 680
random.seed(7)
img = Image.new("RGB", (W, H), (226, 214, 186))
px = img.load()
for y in range(H):
    for x in range(W):
        n = random.randint(-7, 7)
        edge = min(x, y, W - 1 - x, H - 1 - y)
        a = max(0, 18 - edge) * 1.4
        r, g, b = px[x, y]
        px[x, y] = (int(r + n - a), int(g + n - a * 1.1), int(b + n - a * 1.5))
# soft stains
st = Image.new("L", (W, H), 0); d = ImageDraw.Draw(st)
for _ in range(6):
    cx, cy, rr = random.randint(0, W), random.randint(0, H), random.randint(30, 90)
    d.ellipse((cx - rr, cy - rr, cx + rr, cy + rr), fill=random.randint(10, 22))
st = st.filter(ImageFilter.GaussianBlur(25))
img = Image.composite(Image.new("RGB", (W, H), (178, 150, 104)), img, st)
d = ImageDraw.Draw(img)
ink = (38, 30, 24)
red = (128, 26, 22)
serif = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "Assets", "Fonts", "Resources", "GameFont", "Signika-Bold.ttf")   # the game font (B700)
f1 = ImageFont.truetype(serif, 50); f2 = ImageFont.truetype(serif, 30); f3 = ImageFont.truetype(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "Assets", "Fonts", "Resources", "GameFont", "Signika-Regular.ttf"), 21)
d.rectangle((22, 22, W - 23, H - 23), outline=ink, width=3)
d.rectangle((30, 30, W - 31, H - 31), outline=ink, width=1)
def ctext(y, t, f, c):
    w = d.textlength(t, font=f); d.text(((W - w) / 2, y), t, font=f, fill=c)
ctext(48, "TOWN", f2, ink)
ctext(84, "CHAMPIONSHIP", f1, red)
# rosette
cx, cy = W // 2, 225
for i in range(28):
    a = i / 28 * math.tau
    d.polygon([(cx + 62 * math.cos(a - .12), cy + 62 * math.sin(a - .12)), (cx + 62 * math.cos(a + .12), cy + 62 * math.sin(a + .12)), (cx, cy)], fill=(30, 52, 120))
d.ellipse((cx - 44, cy - 44, cx + 44, cy + 44), fill=(228, 196, 110), outline=ink, width=2)
d.ellipse((cx - 36, cy - 36, cx + 36, cy + 36), outline=ink, width=1)
ctext(cy - 16, "1st", f2, ink)
d.polygon([(cx - 30, cy + 50), (cx - 6, cy + 55), (cx - 26, cy + 130), (cx - 38, cy + 116), (cx - 52, cy + 126)], fill=(30, 52, 120))
d.polygon([(cx + 30, cy + 50), (cx + 6, cy + 55), (cx + 26, cy + 130), (cx + 38, cy + 116), (cx + 52, cy + 126)], fill=(30, 52, 120))
d.line((60, 385, W - 60, 385), fill=ink, width=2)
ctext(H - 62, "All riders welcome. Enter at the venue.", f3, ink)
img = img.filter(ImageFilter.GaussianBlur(0.4))
img.save(out)
