"""The city bus's route sign: 128 by 16 amber lamps, as a real bus has them (B2462). It was 256 by 32, so fine that the words read as printed.

    python3 -I unity/Tools/city/bus_led.py        draws it again into Bus_Windows.jpg and Bus_Windows_Day.jpg
build_bus_windows.py calls sign() for the same picture."""
import os
import numpy as np
from PIL import Image, ImageDraw, ImageFilter, ImageFont

ASSETS = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', 'Assets')
SIGN = (1024, 768, 1024, 128)
WORDS = '12  City Loop'


def sign(words=WORDS):
    _, _, w, h = SIGN
    p, big = 8, 4                                                          # pixels between lamps, and how much larger it is drawn
    cols, rows = w // p, h // p
    font = ImageFont.truetype(f'{ASSETS}/Fonts/Resources/GameFont/Signika-Bold.ttf', 15)
    line = Image.new('L', (cols, rows), 0)                                 # letter by letter, two dark columns between them
    at, base = 0, 12
    for c in words:
        one = Image.new('L', (24, rows), 0)
        d = ImageDraw.Draw(one)
        d.fontmode = '1'                                                   # a lamp is on or off
        d.text((4, base), c, font=font, fill=255, anchor='ls')
        box = one.getbbox()
        if box is None:
            at += 4
            continue
        line.paste(one.crop((box[0], 0, box[2], rows)), (at, 0))
        at += box[2] - box[0] + 2
    led = Image.new('L', (cols, rows), 0)
    led.paste(line.crop((0, 0, at - 2, rows)), ((cols - at + 2) // 2, 0))
    im = Image.new('RGB', (w * big, h * big), (9, 8, 7))
    lit = Image.new('L', im.size, 0)
    di, dl = ImageDraw.Draw(im), ImageDraw.Draw(lit)
    for j in range(rows):
        for i in range(cols):
            x, y = (i + 0.5) * p * big, (j + 0.5) * p * big
            on = led.getpixel((i, j)) > 0
            r = (3.3 if on else 2.3) * big
            di.ellipse((x - r, y - r, x + r, y + r), fill=(255, 158, 30) if on else (30, 23, 15))
            if on:
                r = 1.5 * big
                di.ellipse((x - r, y - r, x + r, y + r), fill=(255, 206, 104))      # the lamp's hot middle
                dl.rectangle((x - p * big / 2, y - p * big / 2, x + p * big / 2, y + p * big / 2), fill=255)
    im = np.asarray(im.resize((w, h), Image.LANCZOS), np.float32)
    glow = np.asarray(lit.resize((w, h), Image.BOX).filter(ImageFilter.GaussianBlur(5)), np.float32)[..., None] / 255
    return Image.fromarray(np.clip(im + glow * np.array((92, 44, 6), np.float32) * (1 - im / 255), 0, 255).astype(np.uint8))


if __name__ == '__main__':
    for name in ('Bus_Windows.jpg', 'Bus_Windows_Day.jpg'):
        path = f'{ASSETS}/CityLife/Art/{name}'
        im = Image.open(path).convert('RGB')
        im.paste(sign(), SIGN[:2])
        im.save(path, quality=92, subsampling=0)
