"""White face and leg markings for the travelers' horses (Travelers, B790), painted into copies of four plain coats.

    python3 -I Tools/blender/traveler_marks.py            (run from unity/; needs numpy and Pillow, no Blender)

The marks are not drawn by hand: they are lifted from the breed coats that breed_markings.py already painted on the
PaintHorse UV layout (each one compared with the plain coat it started from), so each star, strip, blaze, sock and
stocking sits exactly where that script put it on the real mesh, with the same soft edge. They are then blended into
the new coat the way breed_markings.py blends them (white that keeps the fine hair detail of the coat under it).
Outputs go to Assets/Breeds/Art/Textures/horse_coat_traveler_*.jpg, 1024 px like the other coat variants.
"""
import os
import numpy as np
from PIL import Image, ImageFilter

ROOT = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", ".."))
RANCH = os.path.join(ROOT, "Assets", "Ranch", "Art", "Textures")
BREED = os.path.join(ROOT, "Assets", "Breeds", "Art", "Textures")
WHITE = np.array([236, 230, 218], float)          # breed_markings.py's white

# Regions of the PaintHorse coat UV (1024 px; x0, y0, x1, y1), read from the breed coats' marks.
FACE = [(770, 20, 940, 245), (525, 185, 600, 245), (945, 315, 1024, 405)]   # face front, and the two muzzle pieces
LEGS = {"LF": (850, 800, 1024, 1024), "RF": (850, 400, 1024, 625), "LH": (100, 20, 400, 185), "RH": (480, 30, 700, 185)}


def load(path):
    return np.asarray(Image.open(path).convert("RGB"), float)


def lifted(source, marked, boxes):
    """How white each texel of `marked` is against its plain `source` coat (0..1), kept inside the boxes."""
    a, b = load(os.path.join(RANCH, source)), load(os.path.join(BREED, marked))
    den = WHITE - a
    ok = np.abs(den) > 30
    r = np.where(ok, (b - a) / np.where(ok, den, 1.0), 0.0)
    m = np.clip((r.sum(2) / np.maximum(ok.sum(2), 1) - 0.08) / 0.84, 0, 1)
    keep = np.zeros(m.shape, bool)
    for x0, y0, x1, y1 in boxes:
        keep[y0:y1, x0:x1] = True
    return np.where(keep, m, 0.0)


# The marks, each lifted from one breed coat (its breeds.json "mark" entry says what was painted there).
def star():      return lifted("horse_coat_bay.jpg", "horse_coat_arabian_bay.jpg", FACE)              # star 0.035
def strip():     return lifted("horse_coat_black.jpg", "horse_coat_saddlebred_black.jpg", FACE)       # stripe 0.04
def blaze():     return lifted("horse_coat_chestnut.jpg", "horse_coat_shetlandpony_chestnut.jpg", FACE)  # blaze 0.03
def snip():      return lifted("horse_coat_chestnut.jpg", "horse_coat_arabian_chestnut.jpg", FACE)    # snip 0.04
def sock(leg):
    # Socks a hand or so above the hoof (0.15 to 0.16 m), one source per leg.
    src = {"LF": ("horse_coat_chestnut.jpg", "horse_coat_thoroughbred_chestnut.jpg"),
           "RF": ("horse_coat_chestnut.jpg", "horse_coat_arabian_chestnut.jpg"),
           "LH": ("horse_coat_black.jpg", "horse_coat_tennesseewalkinghorse_black.jpg"),
           "RH": ("horse_coat_black.jpg", "horse_coat_tennesseewalkinghorse_black.jpg")}[leg]
    return lifted(src[0], src[1], [LEGS[leg]])
def stocking(leg):
    # Stockings to the knee or hock (0.42 to 0.48 m).
    return lifted("horse_coat_chestnut.jpg", "horse_coat_saddlebred_chestnut.jpg", [LEGS[leg]])


def blend(base, m, keep_shade=0.6):
    """breed_markings.py blend(): white over the coat, keeping only its fine hair detail."""
    g = Image.fromarray(base.mean(axis=2).astype(np.uint8))
    lum = np.asarray(g, float) + 1
    low = np.asarray(g.filter(ImageFilter.GaussianBlur(12)), float) + 1
    shade = np.clip(lum / low, 0.75, 1.25)[..., None]
    tgt = WHITE[None, None, :] * (shade ** keep_shade)
    # a touch more softness at the edge than the source marks, so a mark never reads as cut out
    soft = np.asarray(Image.fromarray((m * 255).astype(np.uint8)).filter(ImageFilter.GaussianBlur(1.2)), float) / 255
    m = np.maximum(m * 0.85, soft)[..., None]
    return np.clip(base * (1 - m) + tgt * m, 0, 255).astype(np.uint8)


# Four coats the travelers' breeds share and that had no white in them yet, each with marks real horses of that
# color often wear. Out name -> (plain coat, folder, marks).
VARIANTS = {
    "horse_coat_traveler_bay_star.jpg": ("horse_coat_bay_points.jpg", BREED, lambda: [star(), strip(), sock("LH"), sock("RH")]),
    "horse_coat_traveler_palomino_blaze.jpg": ("horse_coat_palomino.jpg", RANCH, lambda: [blaze(), sock("RF"), stocking("LH")]),
    "horse_coat_traveler_black_star.jpg": ("horse_coat_black.jpg", RANCH, lambda: [star(), sock("RH")]),
    "horse_coat_traveler_haflinger_blaze.jpg": ("horse_coat_haflinger_chestnut.jpg", BREED, lambda: [blaze(), snip()]),
}

if __name__ == "__main__":
    for out, (src, folder, marks) in VARIANTS.items():
        base = load(os.path.join(folder, src))
        m = np.zeros(base.shape[:2])
        for part in marks():
            m = np.maximum(m, part)
        Image.fromarray(blend(base, m)).save(os.path.join(BREED, out), quality=90)
        print("RESULT", out, "from", src, "white texels", int((m > 0.5).sum()))
