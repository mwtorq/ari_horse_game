"""Bare winter trees and grass for both looks (B1984).

Build 3756's winter stills showed trees still full of brown leaves, far trees as confetti of white, black and brown flecks,
and grass tufts as a criss-cross of thin lines on the snow, because each blade was cut off at half its height.
  world_impostor_winter_atlas.png  the far trees, redrawn as bare branches that fill each tree's own crown (pines untouched)
  leaf_winter_atlas.png            the near trees' sprays: the bare twigs of the bright look's picture of the same name
  ground_tuft_winter_atlas.png     a few whole dry stems a tuft, in both looks, so the snow shows between them
Run from unity/:  python3 -I Tools/seasons/bare_trees.py [far] [near] [tufts]"""
import sys

import numpy as np
from PIL import Image, ImageDraw, ImageFilter, PngImagePlugin

SEASONS, BRIGHT = "Assets/Rider/Resources/Seasons/", "Assets/Style/Resources/Style/Tex/"
DO = sys.argv[1:] or ["far", "near", "tufts"]


def grow(points, root, balance):
    """Joins points to a tree: each to the earlier one with the shortest way back to the root, as real branches run."""
    order = np.argsort(((points - root) ** 2).sum(1))
    nodes, way, parent = [np.array(root, float)], [0.0], [-1]
    for i in order:
        d = np.sqrt(((np.array(nodes) - points[i]) ** 2).sum(1))
        j = int(np.argmin(d + balance * np.array(way)))
        nodes.append(points[i].astype(float)); way.append(way[j] + d[j]); parent.append(j)
    load = np.ones(len(nodes))
    for k in range(len(nodes) - 1, 0, -1):
        load[parent[k]] += load[k]
    return np.array(nodes), parent, load


def draw_tree(size, crown, root, rng, trunk, tips=2600, k=3):
    """A bare tree in a size x size cell, filling the crown mask from root; trunk is the widest branch in pixels."""
    ys, xs = np.nonzero(crown)
    pick = rng.choice(len(xs), tips, replace=False)
    pts = np.stack([xs[pick], ys[pick]], 1) + rng.uniform(-0.5, 0.5, (tips, 2))
    nodes, parent, load = grow(pts, np.array(root, float), 0.45)
    sheet = Image.new("RGBA", (size * k, size * k), (98, 88, 80, 0))
    d = ImageDraw.Draw(sheet)
    for i in np.argsort(load[1:]) + 1:
        a, b = nodes[parent[i]], nodes[i]
        w = max(1.45, trunk * (load[i] / load[1:].max()) ** 0.52)
        mid = (a + b) / 2 + rng.normal(0, 0.06, 2) * np.hypot(*(b - a))
        tone = rng.uniform(0.86, 1.14)
        fine = np.clip((w - 1.2) / 5, 0, 1)
        c = (np.array([112, 101, 93]) * (1 - fine) + np.array([104, 95, 86]) * fine) * tone
        line = [tuple(a * k), tuple(mid * k), tuple(b * k)]
        d.line(line, fill=tuple(int(v) for v in c) + (255,), width=max(1, int(round(w * k))), joint="curve")
        if w > 2.2 and abs(b[0] - a[0]) > abs(b[1] - a[1]) * 0.7:      # snow along the top of a branch that runs level
            up = [(x, y - w * k * 0.35) for x, y in line]
            d.line(up, fill=(214, 220, 228, 255), width=max(1, int(w * k * 0.3)))
    return np.asarray(sheet.resize((size, size), Image.LANCZOS), float)


def crown_of(alpha):
    """The crown's outline: its flecks joined to one shape, a little ragged."""
    im = Image.fromarray(((alpha > 100) * 255).astype(np.uint8))
    return np.asarray(im.filter(ImageFilter.MaxFilter(15)).filter(ImageFilter.GaussianBlur(7)), float) > 140


if "far" in DO:
    path = SEASONS + "world_impostor_winter_atlas.png"
    sheet = np.asarray(Image.open(path).convert("RGBA"), float).copy()
    s = sheet.shape[0] // 4
    summer = np.asarray(Image.open("Assets/World/Art/Textures/world_impostor_atlas.png").convert("RGBA").resize((sheet.shape[1], sheet.shape[0])), float)
    for r in range(4):
        for c in range(4):
            if r % 2 == 1 and c in (1, 2):
                continue                                              # the pines keep their needles
            rng = np.random.default_rng(100 * r + c)
            full = summer[r * s:r * s + s, c * s:c * s + s]
            a, rgb = full[..., 3], full[..., :3]
            if r < 2:                                                 # from the side: the trunk stays, branches rise from its top
                wood = (a > 100) & (rgb[..., 0] > rgb[..., 1] * 0.98)
                rows = np.nonzero(a.max(1) > 100)[0]
                width = (a > 100).sum(1)
                foot = rows[-1]
                top = foot
                while top > rows[0] and width[top] < width[foot - 4] * 1.9:
                    top -= 1                                          # where the crown begins
                xs = np.nonzero(a[foot - 4] > 100)[0]
                mid = xs.mean()
                mask = crown_of(np.where(np.arange(s)[:, None] < top, a, 0))
                cell = draw_tree(s, mask, (mid, top + 4), rng, max(6, len(xs) * 0.55))
                old = sheet[r * s:r * s + s, c * s:c * s + s].copy()
                keep = np.zeros((s, s), bool); keep[top - 2:foot + 1] = True
                keep &= (a > 100) & (np.abs(np.arange(s)[None] - mid) < len(xs) * 0.75)
                bark = np.stack([full[..., i] for i in range(4)], 2)
                lum = rgb.mean(2, keepdims=True)
                bark[..., :3] = lum / max(lum[keep].mean(), 1) * np.array([107, 98, 88])          # with the lighter bark (B2396)
                cell[keep] = bark[keep]
                cell[keep, 3] = 255
            else:                                                     # from above
                mask = crown_of(a)
                yy, xx = np.nonzero(mask)
                cell = draw_tree(s, mask, (xx.mean(), yy.mean()), rng, 11)
            # Clear pixels take the twigs' color, so smaller copies of the picture have no pale rim.
            on = cell[..., 3] > 30
            cell[~on, :3] = (104, 94, 87)
            # Build 3766: in the far woods' small copies the twigs were kept or dropped pixel by pixel, and the crowns broke into
            # flecks. A faint veil fills the crown, under the far trees' cut-off (0.42 near, 0.28 in the smallest copies, in
            # VistaTree.shader), in the pale gray of sky and snow seen between twigs: unseen close up, and a soft gray-brown
            # crown from far off. "Preserve coverage" must stay off for this picture (RiderImportRules).
            near = np.asarray(Image.fromarray(((cell[..., 3] > 100) * 255).astype(np.uint8)).filter(ImageFilter.GaussianBlur(7)), float) / 255
            veil = 0.31 * np.clip(near / 0.10, 0, 1) ** 1.5 * 255
            between = (cell[..., 3] < veil)
            cell[between, :3] = (168, 163, 162)
            cell[between, 3] = veil[between]
            sheet[r * s:r * s + s, c * s:c * s + s] = np.clip(cell, 0, 255)
            print("far", r, c, "cover of the crown", round(float((cell[..., 3] > 100)[mask].mean()), 2))
    Image.fromarray(np.round(sheet).astype(np.uint8), "RGBA").save(path, optimize=True)

if "near" in DO:
    im = Image.open(BRIGHT + "leaf_winter_atlas.png").convert("RGBA")
    im.save(SEASONS + "leaf_winter_atlas.png", optimize=True)
    print("near", im.size)

if "tufts" in DO:
    rng = np.random.default_rng(7)
    W, H, k = 256, 256, 4
    sheet = Image.new("RGBA", (1024 * k, 512 * k), (150, 130, 92, 0))
    d = ImageDraw.Draw(sheet)
    # A tuft's cards are wider than they are tall, so the picture is stretched sideways on them: drawn as they should look,
    # the stems came out as sticks lying on the snow (build 3765). Each cell is drawn squeezed by its card's shape: cells 0
    # and 1 go on the short lawn tufts, 2 and 3 on the tall ones, 4 to 7 on the wildflowers (make_tuft in build_env.py).
    for cell in range(8):
        x0, foot, wide = cell % 4 * W, (cell // 4 + 1) * H, (3.6, 3.6, 2.0, 2.0, 1.5, 1.5, 1.5, 1.5)[cell]
        feet = np.linspace(0.16, 0.84, 5 if wide > 3 else 3 if wide > 1.8 else 2) * W + rng.normal(0, 7, 5 if wide > 3 else 3 if wide > 1.8 else 2)
        for _ in range(38 if wide > 3 else 30 if wide > 1.8 else 24):
            base = feet[rng.integers(len(feet))]
            x, h, lean = x0 + base + rng.normal(0, 20 / wide), rng.uniform(0.3, 0.94) * H * (1 if rng.random() < 0.4 else 0.6), rng.normal(0, 0.3)
            t = np.linspace(0, 1, 9)
            reach = (x0 + W - 8 - x) if lean > 0 else (x - x0 - 8)          # a stem that would leave its cell stands straighter
            lean = np.sign(lean) * min(abs(lean), reach / h * wide)
            xs = x + lean * h * t ** 1.7 / wide
            ys = foot - h * (t - 0.18 * abs(lean) * t ** 2)
            c = np.array([(172, 150, 104), (150, 128, 84), (184, 166, 124)][rng.integers(3)]) * rng.uniform(0.85, 1.05)
            for j in range(8):
                w0, w1 = (max(1.6, k * 2.1 * (1 - 0.72 * q) / wide ** 0.8) for q in (t[j], t[j + 1]))
                d.polygon([(xs[j] * k - w0, ys[j] * k), (xs[j] * k + w0, ys[j] * k), (xs[j + 1] * k + w1, ys[j + 1] * k - 1), (xs[j + 1] * k - w1, ys[j + 1] * k - 1)],
                          fill=tuple(int(v) for v in c * (0.82 + 0.2 * t[j])) + (255,))
            if rng.random() < 0.22:                                   # a seed head
                for j in range(7):
                    u, v = xs[-1] + rng.normal(0, 3) / wide, ys[-1] + j * 3.2
                    d.ellipse([(u - 2.4 / wide) * k, (v - 3) * k, (u + 2.4 / wide) * k, (v + 3) * k], fill=tuple(int(q) for q in c * 0.9) + (255,))
    im = sheet.resize((1024, 512), Image.LANCZOS)
    a = np.asarray(im).copy()
    # Behind the stems is snow, not straw (B1984, build 3766): a small copy of a tuft runs its stems together, and with straw
    # between them each tuft became a solid brown wedge, row on row. Now it pales into the snow as it shrinks.
    thin = (a[..., 3] / 255.0)[..., None]
    solid = np.where(thin > 0.35, 1.0, thin / 0.35)
    a[..., :3] = a[..., :3] * solid + np.array((214, 220, 232)) * (1 - solid)
    im = Image.fromarray(a, "RGBA")
    for folder in (SEASONS, BRIGHT):
        mark = PngImagePlugin.PngInfo()
        mark.add_text("fan", "1")                                     # drawn from its own feet: Tools/style/fan_tufts.py leaves it alone
        im.save(folder + "ground_tuft_winter_atlas.png", optimize=True, pnginfo=mark)
    print("tufts cover", round(float((a[..., 3] > 120).mean()), 3))
