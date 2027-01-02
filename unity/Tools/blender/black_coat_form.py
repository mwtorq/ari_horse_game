"""Black coats with form (B1984, build 3748: the city rider's black horse read as a flat black cut-out).

The black coat pictures were one even tone, about 24 of 255 with a spread of 10 to 28. So dark and so even, a black
horse showed no shoulder, barrel or croup in any light, and in the shade of a city block it was a black hole. A
black horse in life is dark charcoal: lighter and a little cool along the top line where the coat faces the sky,
deep and a little brown under the belly and inside the legs, jet on the lower legs.

This repaints the black hair of each black coat picture in place (white markings, pink skin and hooves stay):
the tone comes from how far each texel faces the sky and how high on the horse it is (bake_coat_shape.py), times the
picture's own fine detail. The result does not depend on how dark the picture was before, so running it again
changes almost nothing.

    python3 -I Tools/blender/black_coat_form.py            (run from unity/)

The black pinto (horse_coat_piebald.jpg) is left as it is: the shaded parts of its white hair are as dark as black
hair here and broke up into speckles, and its white breaks up the black anyway.

Run it again after coat_variants.py, breed_coats.py or traveler_marks.py rewrite a black coat, and coat_lift.py after it.
"""
import os, sys

import numpy as np
from PIL import Image, ImageFilter

HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE)
ROOT = os.path.abspath(os.path.join(HERE, "..", ".."))
RANCH = os.path.join(ROOT, "Assets", "Ranch", "Art", "Textures")
BREEDS = os.path.join(ROOT, "Assets", "Breeds", "Art", "Textures")

NEUTRAL = (1.00, 0.965, 0.95)          # soft black: a trace of brown, as black hair has
# picture, model whose layout it has, depth (1 = soft black, lower = jet), hue
COATS = [
    (os.path.join(RANCH, "horse_coat_black.jpg"), "paint", 0.88, NEUTRAL),
    (os.path.join(RANCH, "akhal_coat_black.jpg"), "akhal", 0.88, NEUTRAL),
    (os.path.join(BREEDS, "horse_coat_traveler_black_star.jpg"), "paint", 0.88, NEUTRAL),
    (os.path.join(BREEDS, "horse_coat_saddlebred_black.jpg"), "paint", 0.88, NEUTRAL),
    (os.path.join(BREEDS, "horse_coat_arabian_black.jpg"), "paint", 0.88, (0.97, 0.98, 1.00)),
    (os.path.join(BREEDS, "horse_coat_morgan_paint_black.jpg"), "paint", 0.88, NEUTRAL),
    (os.path.join(BREEDS, "horse_coat_friesian_black.jpg"), "paint", 0.80, (0.97, 0.98, 1.00)),      # jet black
    (os.path.join(BREEDS, "horse_coat_clydesdale_black.jpg"), "paint", 0.88, NEUTRAL),
    (os.path.join(BREEDS, "horse_coat_shire_black.jpg"), "paint", 0.88, NEUTRAL),
    (os.path.join(BREEDS, "horse_coat_percheron_black.jpg"), "paint", 0.88, NEUTRAL),
    (os.path.join(BREEDS, "horse_coat_mustang_black.jpg"), "paint", 0.88, (1.00, 0.94, 0.90)),        # sun-faded
    (os.path.join(BREEDS, "horse_coat_shetlandpony_black.jpg"), "paint", 0.88, (1.00, 0.93, 0.88)),
    (os.path.join(BREEDS, "horse_coat_akhalteke_black.jpg"), "paint", 0.88, NEUTRAL),
    (os.path.join(BREEDS, "horse_coat_tennesseewalkinghorse_black.jpg"), "paint", 0.88, NEUTRAL),
]
# Tone (of 1) facing the ground, sideways, the sky, before the hollows darken it. The game's tone curve deepens dark
# colors again (the old 0.095 showed as 12 of 255 in the shade), so these sit above a measured black coat's own
# darkness; a dark bay is 0.21. Third pass (the second read at 80%): checked beside a gray horse, set so the gray shows
# as it does in build 3713's still, the flanks were still a cut-out, so the top line and muscles are lighter.
# Fourth pass (build 3765, the city rider up close): the lighter top line read as gray plastic, as it was soft light
# painted on with no hair in it. The coat is darker and its muscles calmer, and the light is broken up by hair().
UNDER, SIDE, TOP = 0.115, 0.180, 0.275
# Build 3766: at full strength the strokes read as brush marks on the police horse's croup and neck.
HAIR = 0.5


def step(x, lo, hi):
    t = np.clip((x - lo) / (hi - lo), 0, 1)
    return t * t * (3 - 2 * t)


def hair(n):
    """Fine strokes along the lie of the coat (about 1 around 0.8 to 1.25): nose to tail over the body, down the legs and
    face, each lock a little off its neighbor. The same strokes every run, so a picture that has them can lose them again."""
    rng = np.random.default_rng(3765)

    def smooth(x, sy, sx):
        for axis, s in ((0, sy), (1, sx)):
            f = np.fft.fft(x, axis=axis)
            w = np.exp(-2 * (np.pi * np.fft.fftfreq(n) * s) ** 2)
            x = np.real(np.fft.ifft(f * (w[:, None] if axis == 0 else w[None, :]), axis=axis))
        return x / x.std()
    wave = smooth(rng.normal(size=(n, n)), n / 24, n / 24) * n / 150   # locks: how far a stroke wanders sideways
    y, x = np.mgrid[0:n, 0:n]
    fine, lock = smooth(rng.normal(size=(n, n)), 0.55, n / 110), smooth(rng.normal(size=(n, n)), n / 400, n / 45)
    along = (0.7 * fine + 0.45 * lock)
    flow = along[(y + wave).astype(int) % n, x]                        # strokes that run across the picture
    down = along.T[y, (x + wave).astype(int) % n]                      # and down it
    face = ((x > n * 0.68) & (y < n * 0.31)) | ((x > n * 0.845) & (y >= n * 0.31))
    f = np.asarray(Image.fromarray(np.uint8(face * 255)).filter(ImageFilter.GaussianBlur(n / 120)), np.float32) / 255.0
    return np.clip(1 + 0.13 * (flow * (1 - f) + down * f), 0.68, 1.42).astype(np.float32)


def form(path, model, depth, hue):
    im = Image.open(path).convert("RGB")
    n = im.size[0]
    a = was = np.asarray(im, np.float32) / 255.0
    strokes = hair(n)
    note = im.info.get("comment", b"").split(b"+")[0]        # "+lift": coat_lift.py ran on it
    if note in (b"hair", b"hair2"):
        a = a / (strokes if note == b"hair" else 1 + HAIR * (strokes - 1))[..., None]
    strokes = 1 + HAIR * (strokes - 1)
    v, lo = a.max(-1), a.min(-1)
    up = np.asarray(Image.open(os.path.join(HERE, "data", model + "_coat_up.png")).convert("L").resize((n, n), Image.BILINEAR), np.float32) / 255.0
    hg = np.asarray(Image.open(os.path.join(HERE, "data", model + "_coat_height.png")).convert("L").resize((n, n), Image.BILINEAR), np.float32) / 255.0
    # Texels beside the coat's islands (the picture's padding, which the game blends in along every seam) take the
    # values of the coat next to them, so no dark line follows a seam.
    cov = (hg > 0).astype(np.float32)
    den = np.asarray(Image.fromarray(np.uint8(cov * 255)).filter(ImageFilter.GaussianBlur(n / 50)), np.float32) / 255.0
    def spread(x, none):
        num = np.asarray(Image.fromarray(np.uint8(x * cov * 255)).filter(ImageFilter.GaussianBlur(n / 50)), np.float32) / 255.0
        return np.where(cov > 0, x, np.where(den > 0.02, num / np.maximum(den, 0.02), none))
    up, hg = spread(up, 0.5), spread(hg, 0.5)
    # black hair: dark, and not the red-brown of a bay patch or the pink of bare skin (a pinto's shaded white hair
    # goes down to about 0.45 and is left out; black hair repainted here stays at 0.42 or under)
    black = (1 - step(v, 0.42, 0.54)) * (1 - step(v - lo, 0.16, 0.30))
    # the picture's own fine detail (hair grain, creases), whatever its level
    # (half of it, from a lightly smoothed copy: at 10 to 25 of 255 the picture's compression noise is as big as its grain)
    fine = np.asarray(Image.fromarray(np.uint8(v * 255)).filter(ImageFilter.GaussianBlur(n / 800)), np.float32) / 255.0
    soft = np.asarray(Image.fromarray(np.uint8(v * 255)).filter(ImageFilter.GaussianBlur(n / 128)), np.float32) / 255.0
    detail = np.clip(1 + 0.5 * (fine / np.maximum(soft, 0.03) - 1), 0.86, 1.12)
    tone = UNDER + (SIDE - UNDER) * step(up, 0.18, 0.52) + (TOP - SIDE) * step(up, 0.52, 0.92)
    tone *= 0.84 + 0.16 * step(hg, 0.04, 0.38)                      # lower legs stay jet
    # Second pass (the first read at 75%: lighter, but still little shape). The horse's own shape is baked in
    # (bake_coat_shape.py): the hollows under the belly, between the legs, behind the elbow and under the jaw go
    # deep, and the muscles round, lighter on each bulge and darker in each crease, as a groomed black coat shows them.
    def data(kind, none):
        f = os.path.join(HERE, "data", model + "_coat_" + kind + ".png")
        if not os.path.exists(f):
            return np.full((n, n), none, np.float32)
        return spread(np.asarray(Image.open(f).convert("L").resize((n, n), Image.BILINEAR), np.float32) / 255.0, none)
    ao = np.clip(data("ao", 0.85) / 0.88, 0, 1)
    tone *= 0.50 + 0.50 * ao ** 0.9
    curve = data("curve", 0.65)
    curve = np.asarray(Image.fromarray(np.uint8(curve * 255)).filter(ImageFilter.GaussianBlur(n / 300)), np.float32) / 255.0
    tone *= np.clip(1 + 1.7 * (curve - 0.65), 0.66, 1.26)
    tone = np.minimum(tone * depth * detail, 0.42)
    # cool where the coat faces the sky (black hair throws back the sky), a little brown underneath
    cool = step(up, 0.55, 0.95)[..., None]
    warm = (1 - step(up, 0.15, 0.50))[..., None]
    tint = np.array(hue, np.float32) * (1 + cool * np.array([-0.03, 0.0, 0.05], np.float32) + warm * np.array([0.06, 0.0, -0.06], np.float32))
    new = tone[..., None] * tint
    k = black[..., None]
    out = (was * (1 - k) + new * k * strokes[..., None])
    if model == "paint":
        # The legs and the head meet the body without a step (coat_life.py).
        import coat_life
        coat_life.maps(n)
        out = coat_life.even_joins(np.clip(out, 0, 1).astype(np.float32), (1 - black).astype(np.float32), np.zeros((n, n), bool))
    Image.fromarray(np.uint8(np.clip(out, 0, 1) * 255 + 0.5)).save(path, quality=92, comment=b"hair2")
    m = (black > 0.9) & (cov > 0)
    print("RESULT black coat %-46s hair %3.0f%%  tone %.0f to %.0f (middle %.0f)" % (
        os.path.basename(path), 100 * m.mean(), *(255 * np.percentile(out.max(-1)[m], [5, 95])), 255 * np.median(out.max(-1)[m])))


if __name__ == "__main__":
    for coat in COATS:
        if os.path.exists(coat[0]):
            form(*coat)
        else:
            print("missing", coat[0])
