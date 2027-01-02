"""The City Zoo's wall banners and the domes' old copper (B2464), both drawn here, no photographs.
  python3.11 Tools/world/make_zoo_banners.py <folder of zoo animal pictures>   (run from unity/)
The animal pictures (zb_zebra.png, zb_bison.png, zb_penguin.png, zb_macaw.png, 700 x 700, see-through) are our own models, Zebra.fbx,
Bison.fbx and ZooBirds.fbx, drawn from the side with Blender. Writes town_zoo_diff.jpg and town_verdigris_diff.jpg."""
import os, sys
import numpy as np
from PIL import Image, ImageDraw, ImageFilter
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import sign_styles

TEX = "Assets/World/Art/Textures/Town/"
W, H = 512, 666                         # a banner is 2.0 x 2.6 m


def soft(shape, size, rng):
    """Cloudy noise, -1 to 1, that meets itself at the edges."""
    h, w = shape
    a = rng.random((max(1, h // size[1]), max(1, w // size[0])))
    im = Image.fromarray((np.tile(a, (3, 3)) * 255).astype(np.uint8)).resize((w * 3, h * 3), Image.BICUBIC)
    return np.asarray(im, float)[h:2 * h, w:2 * w] / 127.5 - 1


def banner(src, name, sky, sun, hill, ground, ink, s=0.9, y=0.5):
    im = Image.new("RGB", (W, H), sky)
    d = ImageDraw.Draw(im)
    d.ellipse((W * 0.5 - 190, 110, W * 0.5 + 190, 490), fill=sun)
    d.polygon([(0, 440), (110, 385), (230, 425), (360, 370), (512, 430), (512, 666), (0, 666)], fill=hill)
    d.polygon([(0, 505), (200, 480), (512, 515), (512, 666), (0, 666)], fill=ground)
    a = Image.open(os.path.join(sys.argv[1], "zb_%s.png" % src)).convert("RGBA")
    a = a.crop(a.getchannel("A").getbbox())
    k = min(W * s / a.width, 400 / a.height)
    a = a.resize((round(a.width * k), round(a.height * k)), Image.LANCZOS)
    x0, y0 = (W - a.width) // 2, 545 - a.height
    d.ellipse((W / 2 - a.width * 0.42, 528, W / 2 + a.width * 0.42, 560), fill=tuple(int(c * 0.72) for c in ground))
    im.paste(a, (x0, y0), a.getchannel("A"))
    f = sign_styles.font("ranchers", 72)
    d.rectangle((0, 578, W, H), fill=ink)
    while d.textlength(name, font=f) > W - 60:
        f = f.font_variant(size=f.size - 4)
    d.text((W / 2, 616), name, font=f, fill=(246, 236, 208), anchor="mm")
    d.rectangle((9, 9, W - 10, H - 10), outline=(246, 236, 208), width=7)
    im = im.filter(ImageFilter.GaussianBlur(0.6))
    p = np.asarray(im, float)
    rng = np.random.default_rng(len(name))
    p = p * 0.94 + 9 + 5 * soft((H, W), (90, 130), rng)[..., None] + rng.normal(0, 2.2, (H, W, 1))       # a print a few summers old
    return Image.fromarray(np.clip(p, 0, 255).astype(np.uint8)).resize((512, 512), Image.LANCZOS)


def verdigris():
    """Copper after fifty years of rain: gray green, paler where water runs down, browner where it stays dry."""
    n, rng = 1024, np.random.default_rng(7)
    runs = soft((n, n), (10, 400), rng) * 0.6 + soft((n, n), (30, 512), rng) * 0.5
    blot = soft((n, n), (128, 128), rng) * 0.6 + soft((n, n), (40, 40), rng) * 0.35 + soft((n, n), (8, 8), rng) * 0.16
    base = np.array([122, 156, 142.0])
    p = base + runs[..., None] * np.array([17, 15, 15.0]) + blot[..., None] * np.array([13, 11, 11.0])
    brown = np.clip(soft((n, n), (64, 128), rng) * 1.3 - 0.55, 0, 1)[..., None] * 0.55
    p = p * (1 - brown) + np.array([104, 92, 74.0]) * brown
    p += rng.normal(0, 3.0, (n, n, 1))
    return Image.fromarray(np.clip(p, 0, 255).astype(np.uint8))


if __name__ == "__main__":
    A = Image.new("RGB", (2048, 512))
    for i, b in enumerate((("zebra", "ZEBRAS", (232, 176, 96), (246, 214, 142), (186, 122, 66), (160, 116, 62), (92, 44, 26)),
                           ("penguin", "PENGUINS", (126, 176, 196), (214, 232, 234), (168, 200, 212), (222, 232, 232), (28, 58, 84), 0.9),
                           ("macaw", "MACAWS", (150, 184, 132), (230, 224, 160), (62, 108, 70), (46, 84, 54), (26, 62, 42)),
                           ("bison", "BISON", (196, 190, 168), (232, 220, 184), (134, 138, 96), (172, 156, 94), (78, 46, 28)))):
        A.paste(banner(*b), (512 * i, 0))
    A.save(TEX + "town_zoo_diff.jpg", quality=90)
    verdigris().save(TEX + "town_verdigris_diff.jpg", quality=88)
