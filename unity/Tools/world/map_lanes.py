"""Paints on the map screen's painting every road of props.json that it lacks (B1978).

The painting is drawn before the ranch's three lanes and the late farms' lanes are added,
so they were missing from the map.  Runs at the end of make_world.py, and paints only what
is not there yet: python3 -I map_lanes.py <Assets/World/Data>
"""
import json, math, os, sys
from PIL import Image, ImageDraw

OUT = sys.argv[1]
data = json.load(open(os.path.join(OUT, "props.json"), encoding="utf-8"))
HALF = float(data.get("half", 4500))
path = os.path.join(OUT, "..", "Art", "Textures", "world_map.jpg")
im = Image.open(path).convert("RGB")
W, H = im.size
k = W / (2 * HALF)
uv = lambda p: ((p[0] + HALF) * k, (HALF - p[1]) * k)


def is_road(px):
    r, g, b = px
    return r > 170 and g > 150 and b > 90 and r - b > 30 and abs(r - g) < 45


def covered(pts):
    """Share of the road, sampled every 8 m, that lies on painted road."""
    hit = tot = 0
    for a, b in zip(pts, pts[1:]):
        n = max(1, int(math.hypot(b[0] - a[0], b[1] - a[1]) / 8))
        for i in range(n + 1):
            u, v = uv((a[0] + (b[0] - a[0]) * i / n, a[1] + (b[1] - a[1]) * i / n))
            u, v = int(u), int(v)
            if not (1 <= u < W - 1 and 1 <= v < H - 1):
                continue
            tot += 1
            hit += any(is_road(im.getpixel((u + du, v + dv))) for du in (-1, 0, 1) for dv in (-1, 0, 1))
    return hit / tot if tot else 1.0


roads = [[(r["flat"][i], r["flat"][i + 1]) for i in range(0, len(r["flat"]), 2)] for r in data["roads"]]
todo = [p for p in roads if covered(p) < 0.6]
if not todo:
    raise SystemExit("map lanes: all %d roads are on the map" % len(roads))
dr = ImageDraw.Draw(im)
for wide, ink in ((5, (112, 96, 70)), (3, (226, 204, 156))):
    for p in todo:
        dr.line([uv(q) for q in p], fill=ink, width=wide, joint="curve")
im.save(path, quality=92)
print("map lanes: painted", len(todo), "of", len(roads), "roads")
