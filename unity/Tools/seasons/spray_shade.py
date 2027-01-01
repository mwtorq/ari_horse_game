"""Light and shade inside each leaf card, so a crown 30 to 150 m away still shows its twigs (B2280).

From about 40 m a 1.5 m leaf card is 20 to 30 pixels wide, and the small copy of its picture was one flat color with a ragged
edge: the trees behind the yard looked dabbed on with a brush (build 3766, style-yard). Two causes, both in the sheet:
- the four sprays differ more from each other than the leaves inside one do, so neighboring cards stood apart as daubs;
- inside a spray light and dark leaves lie side by side and average out.
Here the four sprays move closer to their common color, and whole twigs in each spray take sun or shade: patches about a
sixth of the card across, lighter toward the top of each patch, darker underneath. The sheet's average color stays.
The sheet carries a note, so a second run leaves it alone. Run it after the sheets' own makers:
  python3 -I Tools/seasons/spray_shade.py [sheet.png ...]      (from unity/; all leaf sheets by default)
The far trees' own pictures (bake_far_trees.py) keep their color and are too small to show it, so they need no new bake for this.
"""
import sys
import numpy as np
from PIL import Image
from PIL.PngImagePlugin import PngInfo

STYLE, SEASON = "Assets/Style/Resources/Style/Tex/", "Assets/Rider/Resources/Seasons/"
SHEETS = ["Assets/Ranch/Art/Textures/foliage_leaf_atlas.png", STYLE + "foliage_leaf_atlas.png",
          SEASON + "leaf_spring_atlas.png", SEASON + "leaf_fall_late_atlas.png", SEASON + "leaf_fall_red_atlas.png",
          SEASON + "world_leaf_autumn_atlas.png"]
TOGETHER = 0.55          # how far the four sprays move to one color
DEEP = 0.28              # how much lighter and darker the twigs get
CALM = 0.17              # the same for the yellow leaves, which turn to bright spots sooner


def smooth(r, n, cells):
    """A soft random field about 0, one bump per cell, spread about 1."""
    c = r.normal(0, 1, (cells + 3, cells + 3)).astype(np.float32)
    size = round(n * (cells + 3) / cells)
    f = np.asarray(Image.fromarray(c).resize((size, size), Image.BICUBIC))
    o = round(1.5 * n / cells)
    f = f[o:o + n, o:o + n]
    return (f - f.mean()) / f.std()


def shade(a, seed, deep):
    n = a.shape[0] // 2
    rgb, al = a[..., :3].copy(), a[..., 3:] / 255
    mean = (rgb * al).sum((0, 1)) / al.sum()
    for c in range(4):
        cut = np.s_[(c // 2) * n:(c // 2 + 1) * n, (c % 2) * n:(c % 2 + 1) * n]
        x, w = rgb[cut], al[cut]
        own = (x * w).sum((0, 1)) / max(w.sum(), 1)
        x = x * ((own + (mean - own) * TOGETHER) / np.maximum(own, 1))
        r = np.random.default_rng(seed + c)
        f = smooth(r, n, 6)
        up = np.roll(f, n // 14, 0) - np.roll(f, -n // 14, 0)                  # the field's own upper edges, as if lit from above
        f = 0.75 * f + 0.55 * up / up.std() + 0.35 * smooth(r, n, 12)
        f = np.tanh(f / np.sqrt((f ** 2).mean()) * 0.9)
        # shade is a little bluer, sun a little warmer
        rgb[cut] = x * (1 + deep * f)[..., None] * (1 + f[..., None] * np.array([0.05, 0.0, -0.06]))
    now = (rgb * al).sum((0, 1)) / al.sum()
    return np.dstack([np.clip(rgb * mean / now, 0, 255), a[..., 3]])


if __name__ == "__main__":
    for k, path in enumerate(sys.argv[1:] or SHEETS):
        im = Image.open(path)
        if im.info.get("sprays") == "shaded":
            print("already shaded:", path)
            continue
        a = np.asarray(im.convert("RGBA"), np.float32)
        note = PngInfo()
        note.add_text("sprays", "shaded")
        Image.fromarray(np.round(shade(a, 31, CALM if "late" in path or "autumn" in path else DEEP)).astype(np.uint8), "RGBA").save(path, optimize=True, pnginfo=note)
        print("shaded:", path)
