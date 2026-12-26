"""Button skins for A Horse Chapter (B702): 9-slice textures, one set per style, each with normal, pressed and
disabled states. Usage: python3 -I make_buttons.py <out_dir> [style ...]   (styles: leather, wood, sign)
Writes <out_dir>/btn_<style>_<h>_{normal,pressed,disabled}.png at heights 24, 32, 48, 64, 96 and 128 (width 2 x height); the
9-slice border is 3/8 of the height. The game picks the size that suits the screen (GameSkin.cs), since IMGUI draws
slice borders at texture pixel size."""
import os, sys, random
from PIL import Image, ImageDraw, ImageFilter, ImageChops

W, H, R, S = 256, 128, 44, 1.0   # texture size, corner radius and scale (set per size by setsize)
BORDER = 48
SIZES = (24, 32, 48, 64, 96, 128)


def setsize(h):
    global W, H, R, S, BORDER
    S = h / 128.0
    W, H, R, BORDER = h * 2, h, int(round(44 * S)), int(round(48 * S))


def mask(inset=0, r=R):
    m = Image.new("L", (W * 4, H * 4), 0)
    ImageDraw.Draw(m).rounded_rectangle((inset * 4, inset * 4, (W - inset) * 4 - 1, (H - inset) * 4 - 1), r * 4, fill=255)
    return m.resize((W, H), Image.LANCZOS)


def noise(seed, amp, blur, stretch=1):
    rnd = random.Random(seed)
    n = Image.new("L", (W // stretch if stretch > 1 else W, H), 128)
    px = n.load()
    for y in range(n.height):
        for x in range(n.width):
            px[x, y] = max(0, min(255, 128 + int(rnd.gauss(0, amp))))
    if stretch > 1:
        n = n.resize((W, H), Image.BICUBIC)
    return n.filter(ImageFilter.GaussianBlur(blur))


def shade(base, top, bottom):
    """A vertical light-to-dark wash multiplied over the base color."""
    g = Image.new("RGB", (W, H))
    d = ImageDraw.Draw(g)
    for y in range(H):
        t = y / (H - 1)
        d.line((0, y, W, y), fill=tuple(int(top[i] * (1 - t) + bottom[i] * t) for i in range(3)))
    return ImageChops.multiply(base, g)


def tint(n, color, strength):
    """Color plus grain: n is a gray noise image around 128."""
    out = Image.new("RGB", (W, H), color)
    px, npx = out.load(), n.load()
    for y in range(H):
        for x in range(W):
            k = (npx[x, y] - 128) * strength
            px[x, y] = tuple(max(0, min(255, int(c + k))) for c in color)
    return out


def stitches(img, inset, color, dash=9, gap=6, width=3):
    inset, dash, gap, width = max(3, round(inset * S)), max(3, round(dash * S)), max(2, round(gap * S)), max(1, round(width * S))
    """Dashed stitching that follows the rounded outline."""
    m = Image.new("L", (W * 4, H * 4), 0)
    ImageDraw.Draw(m).rounded_rectangle((inset * 4, inset * 4, (W - inset) * 4, (H - inset) * 4), (R - inset) * 4, outline=255, width=width * 4)
    m = m.resize((W, H), Image.LANCZOS)
    # break the line into dashes along x and y
    dm = Image.new("L", (W, H), 0)
    d = ImageDraw.Draw(dm)
    step = dash + gap
    for x in range(0, W, step):
        d.rectangle((x, 0, x + dash - 1, H), fill=255)
    for y in range(0, H, step):
        d.rectangle((0, y, W, y + dash - 1), fill=255)
    m = ImageChops.multiply(m, dm)
    img.paste(Image.new("RGB", (W, H), color), (0, 0), m)


def leather(state):
    base = (150, 92, 52) if state != "pressed" else (118, 70, 38)
    if state == "disabled":
        base = (128, 112, 100)
    img = tint(noise(5, 26, 0.9), base, 0.35)
    img = shade(img, (255, 236, 214), (196, 170, 150)) if state != "pressed" else shade(img, (200, 178, 160), (240, 222, 204))
    stitches(img, 12, (238, 222, 186) if state != "disabled" else (190, 182, 172))
    edge = mask(0, R)     # not the default radius, which stays at the 128 size and gave the smaller sizes pointed ends
    inner = mask(max(2, round(4 * S)), R - max(2, round(4 * S)))
    rim = ImageChops.subtract(edge, inner)
    img.paste(Image.new("RGB", (W, H), (70, 40, 22)), (0, 0), rim)
    return img, edge


def wood(state):
    base = (196, 150, 96) if state != "pressed" else (164, 120, 72)
    if state == "disabled":
        base = (170, 158, 140)
    grain = noise(9, 40, 0.6, stretch=16)
    img = tint(grain, base, 0.25)
    img = shade(img, (255, 248, 236), (214, 190, 166)) if state != "pressed" else shade(img, (214, 196, 176), (248, 236, 220))
    edge = mask(0, H // 2)
    inner = mask(5, H // 2 - 5)
    rim = ImageChops.subtract(edge, inner)
    img.paste(Image.new("RGB", (W, H), (92, 56, 30)), (0, 0), rim)
    hi = ImageChops.subtract(mask(6, H // 2 - 6), mask(9, H // 2 - 9).transform((W, H), Image.AFFINE, (1, 0, 0, 0, 1, -3)))
    img.paste(Image.new("RGB", (W, H), (250, 226, 186)), (0, 0), hi.point(lambda v: v // 2))
    return img, edge


def sign(state):
    base = (30, 78, 52) if state != "pressed" else (22, 58, 38)
    if state == "disabled":
        base = (90, 100, 94)
    img = tint(noise(3, 14, 0.8), base, 0.3)
    img = shade(img, (255, 255, 255), (214, 222, 216)) if state != "pressed" else shade(img, (210, 216, 212), (255, 255, 255))
    edge = mask(0, 30)
    cream = (244, 234, 206) if state != "disabled" else (196, 196, 186)
    ring = ImageChops.subtract(mask(7, 24), mask(11, 20))
    img.paste(Image.new("RGB", (W, H), cream), (0, 0), ring)
    rim = ImageChops.subtract(edge, mask(3, 27))
    img.paste(Image.new("RGB", (W, H), (16, 40, 26)), (0, 0), rim)
    return img, edge


STYLES = {"leather": leather, "wood": wood, "sign": sign}
# Text color on each style (normal, disabled); the Unity skin reads these.
TEXT = {"leather": ((252, 244, 228), (214, 208, 200)), "wood": ((52, 30, 14), (96, 88, 80)), "sign": ((250, 244, 224), (214, 214, 206))}


def make(style, state):
    img, a = STYLES[style](state)
    img = img.convert("RGBA")
    img.putalpha(a)
    return img


if __name__ == "__main__":
    out = sys.argv[1]
    os.makedirs(out, exist_ok=True)
    for h in SIZES:
        setsize(h)
        for s in (sys.argv[2:] or STYLES):
            for st in ("normal", "pressed"):      # IMGUI dims a disabled button itself; "disabled" is for previews
                make(s, st).save(os.path.join(out, f"btn_{s}_{h}_{st}.png"))
