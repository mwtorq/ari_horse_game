"""White coats as white horse hair (B1984, build 3769). The white of the ranch Paint came from the model at 130 of 255, a
gray with a touch of lilac, and the grays and the Lipizzaner had the same lilac; the other pintos were at 229, which is one
flat patch in the sun. White hair gives back about half of the light, which is 190 to 200 here. This brings all of them to one
warm white and keeps the strokes and hollows; black, brown, gray socks, hooves, the eye and the mouth stay. A finished picture
carries "+white" in its note and is skipped. Run after coat_joins.py and before coat_nostrils.py, from unity/:
python3 Tools/blender/coat_white.py"""
import os, sys
import numpy as np
from PIL import Image
from scipy import ndimage as nd

HERE = os.path.dirname(os.path.abspath(__file__))
WARM = np.array([1.016, .998, .958], np.float32)            # the other pintos' white
R, B = "Assets/Ranch/Art/Textures/horse_coat_", "Assets/Breeds/Art/Textures/horse_coat_"
COATS = {R + "diff.jpg": (.745, .17),                       # picture: the white to reach, darkest gray that counts as white
         B + "lipizzaner_white.jpg": (.765, .42), B + "gray.jpg": (.745, .42), B + "arabian_gray.jpg": (.74, .40)}
COATS.update({B + k + ".jpg": (.775, .62) for k in (        # so white that it was one flat patch in the sun
    "appaloosa_bayblanket", "appaloosa_blanket", "pinto_falabella", "pinto_mustang", "pinto_paint", "pinto_saddlebred",
    "pinto_shetlandpony", "pinto_tennesseewalkinghorse", "pinto_icelandic")})


def step(x, a, b):
    t = np.clip((x - a) / (b - a), 0, 1); return t * t * (3 - 2 * t)


def main(only):
    for p, (goal, low) in COATS.items():
        if only and os.path.basename(p) not in only: continue
        im = Image.open(p); note = im.info.get("comment", b"")
        if b"+white" in note: continue
        a = np.asarray(im.convert("RGB"), np.float32) / 255; n = a.shape[0]
        ins = np.asarray(Image.open(os.path.join(HERE, "data", "paint_coat_seams.png")).resize((n, n), Image.BILINEAR)) > 200
        v = a.mean(2); s = (a.max(2) - a.min(2)) / np.maximum(a.max(2), .02)
        # Judged on a slightly blurred picture, so single hairs of a marking's edge do not turn into white specks.
        bv, bs = nd.gaussian_filter(v, n / 900), nd.gaussian_filter(s, n / 900)
        white = step(bv, low - .10, low + .08) * (1 - step(bs, .16, .30))
        yy, xx = np.mgrid[0:n, 0:n] / n
        if "coat_diff" in p:
            # Its white runs down to 60 in the hollows, as dark as its gray socks; so those are told apart by place.
            legs = (yy < .172) & (xx > .09) & (xx < .705) | (xx > .835) & (yy > .39) | (xx < .085) & (yy > .755) | (xx > .72) & (yy > .88)
            white[legs & ~((xx > .342) & (xx < .37) & (yy > .12))] = 0
            # A sheen on the black around the eye or the legs is as gray as a hollow in the white, but no white is next to it.
            lab, _ = nd.label(white > .05); held = np.unique(lab[(bv > .42) & (white > .5)])
            white[~np.isin(lab, held[held > 0])] = 0
        white = nd.gaussian_filter(white, n / 1200)
        mid = np.median(v[ins & (white > .9)])
        new = goal * (np.maximum(v, .02) / mid) ** (.62 if "coat_diff" in p else 1 if low > .6 else .85)
        new = new[..., None] * (.35 * a / np.maximum(v, .02)[..., None] + .65) * WARM
        # A marking's edge goes from brown to white in one go: half-white points take the white's own tone, not a dark ring.
        out = a * (1 - white[..., None]) + np.clip(new, 0, .97) * white[..., None]
        if "--try" in sys.argv: p = "/tmp/fo/" + os.path.basename(p)
        Image.fromarray((out * 255 + .5).astype(np.uint8)).save(p, quality=93, comment=note + b"+white")
        print(os.path.basename(p), "white %.0f -> %.0f of 255, %.0f%% of the coat" % (mid * 255, np.median(out.mean(2)[ins & (white > .9)]) * 255, 100 * (white > .5)[ins].mean()))


if __name__ == "__main__":
    main([x for x in sys.argv[1:] if x != "--try"])
