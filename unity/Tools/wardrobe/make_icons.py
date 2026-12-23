"""Garment icons for the clothing shop cards (B432): white, softly shaded shapes that the shop tints with
each piece's color. Drawn here, no outside art.

  python3 -I make_icons.py <unity/Assets>

Writes Rider/Resources/Wardrobe/icon_{tee,shirt,sweater,coat,pants,boots,helmet,western,nohat}.png (256 px, RGBA).
"""
import os, sys
from PIL import Image, ImageDraw, ImageFilter

OUT = os.path.join(sys.argv[1], 'Rider', 'Resources', 'Wardrobe'); os.makedirs(OUT, exist_ok=True)
S = 1024


def canvas():
    return Image.new('L', (S, S), 0), Image.new('L', (S, S), 255)


def finish(mask, shade, name):
    mask = mask.filter(ImageFilter.GaussianBlur(3))
    shade = shade.filter(ImageFilter.GaussianBlur(5))
    # a soft light from the upper left, so the shape reads as cloth and not a flat cutout
    grad = Image.linear_gradient('L').resize((S, S)).point(lambda v: 255 - v * 0.22)
    lum = Image.composite(Image.eval(shade, lambda v: v), Image.new('L', (S, S), 255), mask)
    lum = Image.fromarray(__import__('numpy').minimum(__import__('numpy').asarray(lum), __import__('numpy').asarray(grad)))
    img = Image.merge('RGBA', (lum, lum, lum, mask)).resize((256, 256), Image.LANCZOS)
    img.save(os.path.join(OUT, f'icon_{name}.png'))


def top(name, sleeve_to, collar, placket=False, lapels=False, ribs=False, hem=820):
    m, sh = canvas(); d, ds = ImageDraw.Draw(m), ImageDraw.Draw(sh)
    body = [(330, 200), (430, 160), (594, 160), (694, 200), (720, hem), (304, hem)]
    d.polygon(body, fill=255)
    for sx in (1, -1):
        c = 512
        if sleeve_to < 500:   # short sleeve
            pts = [(c + sx * 160, 196), (c + sx * 330, 300), (c + sx * 290, 430), (c + sx * 196, 380)]
        else:                 # long sleeve
            pts = [(c + sx * 160, 196), (c + sx * 320, 290), (c + sx * 372, sleeve_to), (c + sx * 286, sleeve_to + 14), (c + sx * 206, 400)]
        d.polygon(pts, fill=255)
        ds.line([(c + sx * 200, 250), (c + sx * 210, hem - 30)], fill=205, width=10)      # sleeve seam shadow
    if collar == 'crew':
        d.pieslice([430, 96, 594, 240], 0, 180, fill=0)
        ds.arc([418, 90, 606, 256], 0, 180, fill=190, width=16)
    elif collar == 'shirt':
        d.polygon([(430, 160), (512, 250), (594, 160)], fill=0)
        for sx in (1, -1):
            ds.polygon([(512 + sx * 82, 160), (512 + sx * 6, 252), (512 + sx * 96, 262)], fill=225)
            ds.line([(512 + sx * 82, 160), (512 + sx * 96, 262), (512 + sx * 6, 252)], fill=170, width=8)
    if placket:
        ds.line([(512, 252), (512, hem - 12)], fill=185, width=8)
        for y in range(320, hem - 40, 96): ds.ellipse([500, y, 524, y + 24], fill=150)
    if lapels:
        d.polygon([(446, 160), (512, 330), (578, 160)], fill=0)
        for sx in (1, -1):
            ds.polygon([(512 + sx * 66, 160), (512 + sx * 150, 250), (512 + sx * 60, 430), (512, 330)], fill=215)
            ds.line([(512 + sx * 150, 250), (512 + sx * 60, 430), (512, 330)], fill=160, width=8)
        ds.line([(512, 330), (512, hem - 12)], fill=170, width=9)
        for y in (470, 580): ds.ellipse([528, y, 556, y + 28], fill=140)
        for sx in (1, -1): ds.line([(512 + sx * 70, 640), (512 + sx * 170, 640)], fill=175, width=8)   # pocket flaps
    if ribs:
        for x in range(350, 690, 34): ds.line([(x, 270), (x, hem - 60)], fill=228, width=7)
        ds.rectangle([304, hem - 50, 720, hem], fill=215)
    finish(m, sh, name)


def pants(name):
    m, sh = canvas(); d, ds = ImageDraw.Draw(m), ImageDraw.Draw(sh)
    d.polygon([(340, 130), (684, 130), (712, 880), (560, 880), (512, 380), (464, 880), (312, 880)], fill=255)
    ds.rectangle([340, 130, 684, 176], fill=205)                       # waistband
    ds.line([(512, 176), (512, 380)], fill=180, width=9)
    for sx in (1, -1):
        ds.arc([512 + sx * 150 - 70, 150, 512 + sx * 150 + 70, 290], 180 if sx > 0 else 270, 270 if sx > 0 else 360, fill=185, width=8)
        ds.line([(512 + sx * 150, 300), (512 + sx * 128, 860)], fill=225, width=8)
    finish(m, sh, name)


def boots(name):
    m, sh = canvas(); d, ds = ImageDraw.Draw(m), ImageDraw.Draw(sh)
    for ox in (0, 300):
        x = 190 + ox
        d.polygon([(x + 60, 150), (x + 220, 150), (x + 226, 620), (x + 330, 700), (x + 340, 800), (x + 40, 800), (x + 52, 600)], fill=255)
        ds.rectangle([x + 40, 770, x + 340, 800], fill=120)            # sole
        ds.rectangle([x + 40, 740, x + 110, 800], fill=110)            # heel
        ds.line([(x + 60, 196), (x + 220, 196)], fill=190, width=9)    # top band
        ds.line([(x + 52, 600), (x + 226, 620)], fill=195, width=8)    # ankle crease
        ds.line([(x + 140, 210), (x + 140, 590)], fill=225, width=7)
    finish(m, sh, name)


def helmet(name):
    m, sh = canvas(); d, ds = ImageDraw.Draw(m), ImageDraw.Draw(sh)
    d.chord([200, 190, 824, 830], 180, 360, fill=255)                 # the dome
    d.rectangle([200, 500, 824, 560], fill=255)
    d.polygon([(560, 520), (900, 560), (880, 600), (560, 590)], fill=255)   # the peak, to the right
    ds.polygon([(560, 520), (900, 560), (880, 600), (560, 590)], fill=60)
    ds.rectangle([200, 540, 824, 560], fill=70)                      # rim
    ds.arc([260, 250, 764, 770], 200, 300, fill=235, width=22)        # a soft highlight
    ds.line([(240, 560), (330, 760), (420, 800)], fill=40, width=14)  # harness
    d.line([(240, 560), (330, 760), (420, 800)], fill=255, width=14)
    finish(m, sh, name)


def western(name):
    m, sh = canvas(); d, ds = ImageDraw.Draw(m), ImageDraw.Draw(sh)
    d.ellipse([90, 520, 934, 700], fill=255)                          # brim
    d.polygon([(310, 610), (340, 300), (430, 250), (512, 290), (594, 250), (684, 300), (714, 610)], fill=255)   # crown, creased
    ds.ellipse([90, 520, 934, 700], fill=215)
    ds.polygon([(310, 610), (340, 300), (430, 250), (512, 290), (594, 250), (684, 300), (714, 610)], fill=245)
    ds.rectangle([318, 520, 706, 585], fill=70)                       # band
    ds.line([(512, 300), (512, 470)], fill=210, width=10)             # crease
    for sx in (1, -1): ds.arc([512 + sx * 300 - 140, 470, 512 + sx * 300 + 140, 640], 0, 360, fill=200, width=6)
    finish(m, sh, name)


def nohat(name):
    m, sh = canvas(); d, ds = ImageDraw.Draw(m), ImageDraw.Draw(sh)
    d.ellipse([292, 200, 732, 700], fill=255)                         # a head, bare
    d.rectangle([432, 650, 592, 860], fill=255)
    d.line([(220, 860), (804, 160)], fill=255, width=60)              # struck through
    ds.line([(220, 860), (804, 160)], fill=110, width=60)
    finish(m, sh, name)


top('tee', 430, 'crew')
top('sweater', 760, 'crew', ribs=True)
top('shirt', 760, 'shirt', placket=True)
top('coat', 770, 'none', lapels=True, hem=860)
pants('pants')
boots('boots')
helmet('helmet')
western('western')
nohat('nohat')
print('RESULT icons', len(os.listdir(OUT)))
