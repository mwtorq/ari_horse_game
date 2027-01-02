"""Black legs, muzzles and black coats with shape in true color (B1984). The black points of the bays, buckskins and duns
were painted at about 12 of 255. While the stills were drawn in gamma that passed; devices, and the stills since build 3769,
draw in linear color, where it is a third of a percent of the light: the legs of a bay were flat black cut-outs. Real black
hair gives back three or four percent. This lifts the dark end of each coat picture, more the darker it is, and leaves
everything from a dark bay's brown up as it is. Order and grain stay: what was darker is still darker.

    python3 -I Tools/blender/coat_lift.py [picture ...]      (run from unity/, last, after paint_hooves.py)

A picture that has it carries "+lift" at the end of its note and is skipped."""
import glob, os, sys
import numpy as np
from PIL import Image

LIFT, WIDTH = 0.105, 0.20                  # how far black comes up, and how far up the scale that reaches
ALL_BLACK = 0.07                           # on a horse black all over (it has its form from black_coat_form.py): at the full lift it read as gray
BROWN = np.array([1.0, 0.93, 0.88], np.float32)      # black hair is a very dark brown


def lift(path):
    im = Image.open(path); note = im.info.get("comment", b"")
    if note.endswith(b"+lift"): return False
    a = np.asarray(im.convert("RGB"), np.float32) / 255
    v = a.max(-1)
    if (v < 0.25).mean() < 0.03: return False           # a pale coat with no black on it
    up = ALL_BLACK if (v < 0.35).mean() > 0.6 and np.median(v) < 0.16 else LIFT
    a = a + (up * np.exp(-(v / WIDTH) ** 2))[..., None] * BROWN
    Image.fromarray(np.uint8(np.clip(a, 0, 1) * 255 + .5)).save(path, quality=92, comment=note + b"+lift")
    print("RESULT %-52s %.3f darkest twentieth %3.0f to %3.0f" % (os.path.basename(path), up, 255 * np.percentile(v, 5), 255 * np.percentile(a.max(-1), 5)))
    return True


if __name__ == "__main__":
    at = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "Assets")
    for p in sys.argv[1:] or sorted(glob.glob(at + "/Ranch/Art/Textures/horse_coat_*.jpg") + glob.glob(at + "/Ranch/Art/Textures/akhal_coat_*.jpg") + glob.glob(at + "/Breeds/Art/Textures/horse_coat_*.jpg")):
        if not p.endswith("_nor.jpg"): lift(p)
