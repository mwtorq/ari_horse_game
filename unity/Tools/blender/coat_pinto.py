"""The black and white pinto, and the Gypsy Vanner's two coats with white legs (B1984).
horse_coat_piebald.jpg was made from the brown and white one by its brightness, so the shaded parts of the white hair
turned black in smudges. Here the white comes whole from horse_coat_diff.jpg and the black from horse_coat_black.jpg.
Gypsy Vanners are white from below the knee and hock down, feathering and hooves too: those come from the Clydesdale's
finished legs. Starts from finished pictures, so run it last, after coat_soles.py, from unity/:
python3 Tools/blender/coat_pinto.py"""
import os
import numpy as np
from PIL import Image
from scipy import ndimage as nd

HERE = os.path.dirname(os.path.abspath(__file__))
RANCH, BREEDS = "Assets/Ranch/Art/Textures/horse_coat_", "Assets/Breeds/Art/Textures/horse_coat_"
N = 1024
LEGS = ((0, 0, 360, 208), (348, 10, 712, 222), (862, 400, 1024, 713), (862, 711, 1024, 1024))


def step(x, a, b):
    t = np.clip((x - a) / (b - a), 0, 1); return t * t * (3 - 2 * t)


def read(p): return np.asarray(Image.open(p).convert("RGB").resize((N, N), Image.LANCZOS), np.float32)


def spread(a, ok):
    """The colors of the places that are ok, carried softly over the rest."""
    i = nd.distance_transform_edt(~ok, return_distances=False, return_indices=True)
    return np.where(ok[..., None], a, nd.gaussian_filter(a[i[0], i[1]], (2, 2, 0)))


def save(a, name, note):
    Image.fromarray((a + .5).clip(0, 255).astype(np.uint8)).save(name, quality=93, comment=note); print(name)


def main():
    brown, black = read(RANCH + "diff.jpg"), read(RANCH + "black.jpg")
    yy, xx = np.mgrid[0:N, 0:N]; leg = np.zeros((N, N), bool)
    for x0, y0, x1, y1 in LEGS: leg[y0:y1, x0:x1] = True
    sole = (xx < 82) & (yy > 776)
    L = brown.mean(2); sat = (brown.max(2) - brown.min(2)) / np.maximum(brown.max(2), 1)
    w = np.maximum(step(L, 95, 150), step(L, 74, 108) * (1 - step(sat, .17, .27)))      # white hair in deep shade is dark, but never brown
    w = np.where(leg, step(L, 150, 185), np.maximum(w, nd.gaussian_filter(nd.grey_closing(w, 9), .7))); w[sole] = 0
    pale = spread(brown, w > .97)
    pie = black * (1 - w[..., None]) + pale * w[..., None]
    mouth = (xx > 872) & (yy > 262) & (yy < 402)                       # gums and teeth
    pie = np.where(mouth[..., None], brown, pie)
    save(pie, RANCH + "piebald.jpg", b"life+lift+even+white+nose+soles+pinto")

    m = np.load(os.path.join(HERE, "data", "paint_coat_legs.npz"))
    high = nd.zoom(m["high"].astype(np.float32), .5, order=1) / 1000; on = m["leg"][::2, ::2] > 0
    for base, legs, out in ((brown, "clydesdale_bay", "pinto_gypsyvanner"), (pie, "clydesdale_bay", "pinto_gypsyvanner_black")):
        c = read(BREEDS + legs + ".jpg"); L = c.mean(2); sat = (c.max(2) - c.min(2)) / np.maximum(c.max(2), 1)
        v = step(L, 95, 165) * (1 - step(sat, .30, .45))
        low = on & (high < .2); v = np.where(on, np.where(low, 1, v), 0) * leg * (1 - step(high, .55, .6)); v[leg & ~on] = nd.grey_dilation(v, 5)[leg & ~on]
        v[sole] = 1
        white = spread(c, (v > .97)); a = base * (1 - v[..., None]) + white * v[..., None]
        save(a, BREEDS + out + ".jpg", b"life+lift+even+white+nose+socks+soles+pinto")


if __name__ == "__main__":
    main()
