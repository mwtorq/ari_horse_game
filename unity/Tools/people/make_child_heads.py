"""Other hair for the children of the background cast, and headscarves to match (B2455). There are four children's bodies, and up to
five of the same one play or walk close together: their clothes differed (v1, v2) but every boy had the same dark hair, every girl
with pigtails the same blond, and every headscarf was the same wine red. This dyes the hair or the scarf in the head's picture and
keeps its strands and folds, the skin, the eyes and the hair ties. Adds v1 and v2 to people_manifest.json and people_unity.json.
Run from unity/: python3 -I Tools/people/make_child_heads.py [folder to write the pictures to, for a trial]
"""
import json
import os
import sys

import numpy as np
from PIL import Image, ImageDraw
from scipy.ndimage import gaussian_filter

P = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "Assets", "People")
T = os.path.join(P, "Art", "Textures")
OUT = sys.argv[1] if len(sys.argv) > 1 else T


def read(name):
    return np.asarray(Image.open(os.path.join(T, name)).convert("RGB"), np.float32) / 255


def step(a, b, x):
    t = np.clip((x - a) / (b - a), 0, 1)
    return t * t * (3 - 2 * t)


def area(size, *shapes, edge=4):
    """1 inside the given outlines (in parts of 1024), with a soft edge."""
    m = Image.new("L", (1024, 1024), 0)
    d = ImageDraw.Draw(m)
    for s in shapes:
        d.polygon([tuple(q) for q in s], fill=255)
    return gaussian_filter(np.asarray(m.resize((size, size)), np.float32) / 255, edge * size / 1024)


def dye(a, mask, color, soft=0.85, most=1.9):
    """Gives the masked part this middle color; the light and dark of its strands stay (soft < 1 evens them out a little)."""
    light = a @ np.array([0.3, 0.59, 0.11], np.float32)
    mid = np.median(light[mask > 0.9])
    new = np.array(color, np.float32) / 255 * np.minimum((light / mid) ** soft, most)[..., None]
    m = mask[..., None]
    return np.clip(a * (1 - m) + new * m, 0, 1)


def save(a, name):
    Image.fromarray((a * 255).round().astype(np.uint8)).save(os.path.join(OUT, name), quality=92)


made = {}


def looks(model, body, mask, a, *colors, **how):
    for k, c in enumerate(colors, 1):
        name = f"RB_{body}_head_v{k}_col.jpg"
        save(dye(a, mask, c, **how), name)
        made.setdefault((model, body + "_head"), {})[f"v{k}"] = name


# The boy: nearly black hair. Light brown, and reddish brown. Dark and above the collar, less the eyes, nostrils and lips.
a = read("RB_cm001_head_col.jpg")
n = a.shape[0]
light = gaussian_filter(a @ np.array([0.3, 0.59, 0.11], np.float32), 1.2)
top = area(n, [(0, 0), (1024, 0), (1024, 500), (800, 500), (690, 340), (640, 245), (384, 245), (330, 340), (215, 500), (0, 500)])
looks("RB_Male_Child_01", "cm001", top * (1 - step(0.17, 0.33, light)) * step(0.0, 0.02, light), a, (88, 64, 43), (76, 41, 27), soft=0.72, most=1.75)

# The girl with pigtails: blond. Dark brown, and auburn. Her skin is nearly the hair's color, so the hairline is drawn here.
a = read("RB_cf001_head_col.jpg")
n = a.shape[0]
b = np.stack([gaussian_filter(a[..., k], 3.0) for k in range(3)], -1)
W = 1024 / 600
hair = area(n, [(x * W, y * W) for x, y in ((0, 0), (600, 0), (600, 232), (540, 238), (482, 226), (478, 190), (448, 176), (424, 182), (404, 160), (392, 132), (366, 102),
                                            (336, 78), (300, 64), (262, 84), (236, 112), (216, 142), (190, 164), (168, 182), (140, 178), (122, 196), (118, 226), (60, 238), (0, 232))], edge=11)
tie = step(0.64, 0.74, b[..., 2] / (b[..., 0] + 0.02)) * step(0.3, 0.45, b[..., 0]) * area(n, [(0, 150), (80, 150), (80, 270), (0, 270)], [(944, 150), (1024, 150), (1024, 270), (944, 270)])
tails = area(n, [(569, 938), (571, 900), (575, 870), (588, 830), (608, 796), (645, 770), (690, 738), (735, 702), (790, 684), (825, 684), (845, 695), (860, 700), (880, 678), (930, 648), (975, 636),
                 (1012, 652), (1024, 660), (1024, 860), (985, 915), (906, 980), (880, 955), (850, 905), (825, 854), (790, 872), (745, 925), (720, 938)], edge=2)
tie = step(0.64, 0.74, b[..., 2] / (b[..., 0] + 0.02)) * step(0.3, 0.45, b[..., 0])
looks("RB_Female_Child_01", "cf001", np.maximum(hair * (1 - tie), tails) * step(0.02, 0.06, b.max(-1)), a, (74, 52, 37), (98, 57, 36), soft=1.0)

# The girl in a headscarf: wine red, worn with a green, a brown and a sand tunic. Slate blue with the brown, cream with the sand.
a = read("RB_cf011_head_col.jpg")
b = np.stack([gaussian_filter(a[..., k], 3.0) for k in range(3)], -1)
n = a.shape[0]
inside = area(n, [(0, 650), (46, 614), (101, 648), (142, 742), (161, 762), (172, 811), (225, 850), (339, 896), (334, 965), (318, 1024), (0, 1024)], edge=2)      # the mouth and the eyes
wine = step(-0.10, 0.02, (b[..., 2] - b[..., 1]) / (b[..., 0] + 0.02)) * step(0.03, 0.10, b[..., 0]) * (1 - inside)
wine *= 1 - area(n, [(360, 230), (640, 230), (640, 440), (360, 440)])
looks("RB_Female_Child_02", "cf011", wine, a, (56, 68, 86), (150, 134, 115), soft=0.9)

if OUT == T:
    for file, unity in (("people_manifest.json", False), ("people_unity.json", True)):
        path = os.path.join(P, "Data", file)
        text = open(path).read()
        d = json.loads(text)
        for (model, name), v in made.items():
            if unity:
                next(m for m in d["materials"] if m["model"] == model and m["name"] == name)["variants"] = [{"id": k, "baseMap": f} for k, f in v.items()]
            else:
                d["materials"][model][name]["variants"] = v
        lead = len(text.split("\n")[1]) - len(text.split("\n")[1].lstrip()) if "\n" in text.strip() else None
        open(path, "w").write(json.dumps(d, indent=lead) + ("\n" if text.endswith("\n") else ""))
print("made", sum(len(v) for v in made.values()))
