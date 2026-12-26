"""One labeled picture of every breed and the mer-horses, from the [shots: lineup] stills (B1515).

    python3 lineup_sheet.py <folder with lineup-*.png> <breeds.json> <out.jpg>

Each horse is cut out exactly from its -black and -white stills, then set on one plain background.
All stills share one camera distance, so the sizes in the picture are true to each other.
"""
import json
import os
import sys

import numpy as np
from PIL import Image, ImageDraw, ImageFilter, ImageFont

COLS, CELL_W, CELL_H, LABEL = 6, 640, 610, 66
PX_SCALE = 0.62           # still pixels to sheet pixels, the same for every horse
BG_TOP, BG_BOTTOM = (190, 184, 172), (160, 152, 138)
FONT = os.path.join(os.path.dirname(os.path.abspath(__file__)), '../../Assets/Fonts/Resources/GameFont/Signika-Bold.ttf')
MER = [('Mer-horse (sea-green)', 'mer-horse-sea-green'), ('Mer-horse (silver-blue)', 'mer-horse-silver-blue'),
       ('Mer-horse (pearl)', 'mer-horse-pearl')]


def cutout(folder, key):
    def load(suffix):
        return np.asarray(Image.open(os.path.join(folder, f'lineup-{key}{suffix}.png')).convert('RGB'), np.float32) / 255

    # The edge is blended in linear light, so take the difference there.
    black, white = load('-black') ** 2.2, load('-white') ** 2.2
    alpha = np.clip(1 - (white - black).mean(2), 0, 1)
    alpha[alpha < 0.02] = 0
    color = load('')
    # Edge pixels hold some of the gray backdrop: take it out.
    back = color[2, 2]
    a = np.clip(alpha, 0.05, 1)[..., None]
    color = np.clip((color - back * (1 - a)) / a, 0, 1)
    out = Image.fromarray((np.dstack([color, alpha]) * 255).astype(np.uint8), 'RGBA')
    return out.crop(out.getchannel('A').point(lambda v: 255 if v > 20 else 0).getbbox())


def main(folder, breeds, out):
    tiles = [(b['name'], b['name'].lower().replace(' ', '')) for b in json.load(open(breeds))['breeds'] if not b.get('starterOnly')]
    tiles.sort()
    tiles += MER
    rows = -(-len(tiles) // COLS)
    head = 130
    w, h = COLS * CELL_W, head + rows * (CELL_H + LABEL) + 30
    ramp = np.linspace(0, 1, h)[:, None, None]
    sheet = Image.fromarray(np.broadcast_to(np.array(BG_TOP) * (1 - ramp) + np.array(BG_BOTTOM) * ramp, (h, w, 3)).astype(np.uint8))
    draw = ImageDraw.Draw(sheet)
    draw.text((w // 2, head // 2 + 8), f'A Horse Chapter: all {len(tiles) - len(MER)} horse breeds and the mer-horses',
              font=ImageFont.truetype(FONT, 58), fill=(58, 44, 32), anchor='mm')
    font = ImageFont.truetype(FONT, 32)
    last = len(tiles) % COLS
    for i, (name, key) in enumerate(tiles):
        r, c = divmod(i, COLS)
        shift = (COLS - last) * CELL_W // 2 if last and r == rows - 1 else 0
        cx, ground = c * CELL_W + CELL_W // 2 + shift, head + r * (CELL_H + LABEL) + CELL_H - 14
        im = cutout(folder, key)
        im = im.resize((round(im.width * PX_SCALE), round(im.height * PX_SCALE)), Image.LANCZOS)
        shadow = Image.new('L', (CELL_W, 120), 0)
        ImageDraw.Draw(shadow).ellipse((CELL_W / 2 - im.width * 0.42, 42, CELL_W / 2 + im.width * 0.42, 76), fill=105)
        shadow = shadow.filter(ImageFilter.GaussianBlur(13))
        sheet.paste((70, 58, 44), (cx - CELL_W // 2, ground - 70), shadow)
        sheet.paste(im, (cx - im.width // 2, ground - im.height), im)
        draw.text((cx, ground + 38), name, font=font, fill=(58, 44, 32), anchor='mm')
    sheet.save(out, quality=92)
    print(out, sheet.size, len(tiles))


if __name__ == '__main__':
    main(*sys.argv[1:4])
