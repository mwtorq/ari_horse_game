"""The signs inside the city bus (B1672): ad cards over the windows, a route map, the amber sign up front, door notices.

    python3 -I unity/Tools/city/bus_signs.py        writes unity/Assets/CityLife/Art/bus_signs.png (1024 x 1024)

build_bus_inside.py reads the same boxes (CARDS) for its texture coordinates.
"""
import os
from PIL import Image, ImageDraw, ImageFont

HERE = os.path.dirname(os.path.abspath(__file__))
ASSETS = os.path.normpath(HERE + '/../../Assets')
# name: x, y, width, height in pixels from the top left
CARDS = {'market': (0, 0, 512, 192), 'theater': (512, 0, 512, 192), 'feed': (0, 192, 512, 192), 'vet': (512, 192, 512, 192),
         'map': (0, 384, 1024, 224), 'sign': (0, 608, 768, 128), 'exit': (768, 608, 256, 128), 'hold': (0, 736, 256, 256), 'seats': (256, 736, 512, 128)}


def font(size, bold=True):
    return ImageFont.truetype(f"{ASSETS}/Fonts/Resources/GameFont/Signika-{'Bold' if bold else 'Regular'}.ttf", size)


def words(d, box, text, size, fill, bold=True, dy=0.0):
    x, y, w, h = box
    d.text((x + w / 2, y + h / 2 + dy), text, font=font(size, bold), fill=fill, anchor='mm')


def horse(im, box, color, flip=False):
    """The jumping horse of the riders' tee, in one ink."""
    x, y, w, h = box
    a = Image.open(f'{ASSETS}/People/Art/Textures/' + PRINT).convert('RGBA').getchannel('A')
    a = a.crop(a.getbbox())
    if flip: a = a.transpose(Image.FLIP_LEFT_RIGHT)
    k = min(w / a.width, h / a.height)
    a = a.resize((max(1, int(a.width * k)), max(1, int(a.height * k))), Image.LANCZOS)
    im.paste(Image.new('RGB', a.size, color), (int(x + (w - a.width) / 2), int(y + (h - a.height) / 2)), a)


PRINT = 'Print_RearingHorse_col.png'


def main():
    im = Image.new('RGB', (1024, 1024), (214, 212, 205))
    d = ImageDraw.Draw(im)

    def card(name, back, edge):
        x, y, w, h = CARDS[name]
        d.rectangle((x, y, x + w - 1, y + h - 1), fill=edge)
        d.rounded_rectangle((x + 8, y + 8, x + w - 9, y + h - 9), 10, fill=back)
        return x, y, w, h
    x, y, w, h = card('market', (150, 34, 26), (236, 226, 204))
    horse(im, (x + 24, y + 26, 170, h - 52), (240, 226, 196))
    words(d, (x + 190, y, w - 205, h), 'City Horse Market', 36, (248, 238, 214), dy=-26)
    words(d, (x + 190, y, w - 205, h), 'Horses for every rider', 25, (248, 238, 214), False, 22)
    x, y, w, h = card('theater', (32, 26, 58), (206, 170, 84))
    words(d, (x, y, w, h), 'Grand Theater', 58, (240, 206, 118), dy=-26)
    words(d, (x, y, w, h), 'Horses on stage tonight', 30, (232, 226, 240), False, 36)
    x, y, w, h = card('feed', (226, 190, 96), (92, 62, 30))
    words(d, (x, y, w, h), "Ida's Horse Feed", 50, (70, 44, 20), dy=-26)
    words(d, (x, y, w, h), 'Hay, oats and good company', 28, (70, 44, 20), False, 34)
    x, y, w, h = card('vet', (52, 112, 104), (232, 238, 230))
    words(d, (x, y, w, h), "Vera's Vet Clinic", 50, (240, 246, 238), dy=-26)
    words(d, (x, y, w, h), 'Happy horses start here', 28, (240, 246, 238), False, 34)
    x, y, w, h = card('map', (240, 238, 230), (60, 74, 104))
    words(d, (x, y, w, 60), 'City bus', 34, (40, 52, 84), dy=6)
    stops = ['Union Station', 'City Museum', 'Library', 'Central Park', 'Grand Theater', 'Horse Market']
    for k, (c, off) in enumerate((((170, 40, 32), 0), ((40, 92, 160), 1))):
        yy = y + 104 + k * 14
        d.line((x + 70, yy, x + w - 70, yy), fill=c, width=9)
    for i, s in enumerate(stops):
        xx = x + 90 + i * (w - 180) / (len(stops) - 1)
        d.ellipse((xx - 15, y + 96, xx + 15, y + 126), fill=(250, 250, 246), outline=(40, 44, 54), width=5)
        d.text((xx, y + 158), s, font=font(23), fill=(40, 44, 54), anchor='mm')
    x, y, w, h = CARDS['sign']
    d.rectangle((x, y, x + w, y + h), fill=(14, 13, 12))
    led = Image.new('L', (192, 32), 0)
    ImageDraw.Draw(led).text((96, 17), 'Welcome aboard', font=font(24), fill=255, anchor='mm')
    for j in range(32):
        for i in range(192):
            v = led.getpixel((i, j))
            c = (255, 168, 40) if v > 110 else (44, 30, 14)
            d.ellipse((x + i * 4, y + j * 4, x + i * 4 + 2, y + j * 4 + 2), fill=c)
    x, y, w, h = card('exit', (28, 104, 62), (232, 236, 230))
    words(d, (x, y, w, h), 'Way out', 48, (244, 248, 240))
    x, y, w, h = card('hold', (40, 74, 140), (236, 236, 230))
    d.arc((x + 88, y + 34, x + 168, y + 134), 0, 360, fill=(250, 250, 244), width=13)
    d.rectangle((x + 122, y + 12, x + 134, y + 40), fill=(250, 250, 244))
    words(d, (x, y + 140, w, 50), 'Please', 34, (250, 250, 244))
    words(d, (x, y + 180, w, 50), 'hold on', 34, (250, 250, 244))
    x, y, w, h = card('seats', (40, 74, 140), (236, 236, 230))
    words(d, (x, y, w, h), 'Give up this seat if', 32, (250, 250, 244), False, -20)
    words(d, (x, y, w, h), 'someone needs it more', 32, (250, 250, 244), False, 20)
    im.save(f'{ASSETS}/CityLife/Art/bus_signs.png')


if __name__ == '__main__': main()
