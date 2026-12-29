"""Places added to a finished world, without moving anything that is already there.

make_world.py draws every tree, field and house from shared random streams, so one more farm in its lists would shuffle the
whole country. This step runs on the finished data instead and touches only the ground it needs: two more farms (B1919), and
two more shops on Wild Oaks' Main Street in place of two homes (B1920, B1921). make_world.py runs it last; a place that is
already in the data is left alone, so it can also be run by itself.

Run (from unity/):  python3 -I Tools/world/late_places.py Assets/World/Data
Then repaint the signs: build_town_art.py -- <polyhaven> Assets/World/Data Assets/World/Art --signs-only
"""
import json, math, os, sys, zlib
import numpy as np

OUT = sys.argv[1]
HALF, D, N, S = 4500.0, 600.0 / 256, 3841, 3840
FLOOR, HSCALE, LAYERS = -60.0, 700.0, 10
MEADOW, PATH = 1, 2
MI = 1609.344

# key, name, yard center, where its lane meets the road, silo or windmill, what the post at the junction points to: (name, place)
FARMS = [("farm_maxenne", "Maxenne's Farm", (-1690.0, 505.0), "Silo",
          [("Westport", "town_westport"), ("Wild Oaks", "town")]),
         ("farm_alexis", "Alexis's Farm", (212.0, 3432.0), "Windmill",
          [("Ranger Station", "ranger"), ("Fernhill", "town_fern")])]
# shop, name, lot on Main Street (meters east of the square, side)
SHOPS = [("Shop_Ethan", "Ethan's Farrier Shop", (36.0, -1)), ("Shop_Elise", "Elise's Bakery", (36.0, 1))]


def load(name):
    return zlib.decompress(open(os.path.join(OUT, name), "rb").read())


def save(name, arr):
    open(os.path.join(OUT, name), "wb").write(zlib.compress(np.ascontiguousarray(arr).tobytes(), 9))


def smoothstep(a, b, v):
    t = np.clip((v - a) / (b - a), 0.0, 1.0)
    return t * t * (3 - 2 * t)


def yaw_to(dx, dz):
    return math.degrees(math.atan2(dx, dz))


def local(c, yaw, lx, lz):
    a = math.radians(yaw)
    return c[0] + lx * math.cos(a) + lz * math.sin(a), c[1] - lx * math.sin(a) + lz * math.cos(a)


def on_segment(x, z, a, b):
    """How far (x, z) is from the line a-b, and how far along it (0..1)."""
    dx, dz = b[0] - a[0], b[1] - a[1]
    t = np.clip(((x - a[0]) * dx + (z - a[1]) * dz) / (dx * dx + dz * dz), 0, 1)
    return np.hypot(x - a[0] - t * dx, z - a[1] - t * dz), t


data = json.load(open(os.path.join(OUT, "props.json"), encoding="utf-8"))
world = json.load(open(os.path.join(OUT, "world.json"), encoding="utf-8"))
props, signs, P = data["props"], data["signs"], world["places"]
have = {m["name"] for m in data["mapPlaces"]} | {s["name"] for s in data["shops"]}
farms = [f for f in FARMS if f[1] not in have]
shops = [s for s in SHOPS if s[1] not in have]
if not farms and not shops:
    raise SystemExit("late places: all there already")

hq = np.cumsum(np.frombuffer(load("height.bin"), "<u2").reshape(N, N).astype(np.int64), axis=1) & 0xFFFF
h = hq / 65535.0 * HSCALE + FLOOR


def ground(x, z):
    fi, fj = (z + HALF) / D, (x + HALF) / D
    i, j = int(fi), int(fj)
    a, b = fi - i, fj - j
    return float(h[i, j] * (1 - a) * (1 - b) + h[i, j + 1] * (1 - a) * b + h[i + 1, j] * a * (1 - b) + h[i + 1, j + 1] * a * b)


def put(m, x, z, r=0.0, s=1.0, col=1, cell=-1, y=None, dy=0.0):
    sc = [s, s, s] if not isinstance(s, (list, tuple)) else list(s)
    props.append({"m": m, "x": round(x, 3), "y": round((ground(x, z) if y is None else y) + dy, 3), "z": round(z, 3),
                  "r": round(r % 360, 2), "s": [round(float(v), 4) for v in sc], "col": col, "c": cell})


def cell(text):
    if text not in signs:
        signs.append(text)
    return signs.index(text)


def miles(a, b):
    return "%.1f mi" % max(0.1, round(math.hypot(b[0] - a[0], b[1] - a[1]) * 1.12 / MI, 1))


def fence(a, b, gap=None):
    n = max(1, int(round(math.hypot(b[0] - a[0], b[1] - a[1]) / 3.0)))
    length = math.hypot(b[0] - a[0], b[1] - a[1])
    ux, uz = (b[0] - a[0]) / length, (b[1] - a[1]) / length
    for i in range(n):
        t = (i + 0.5) * length / n
        if not (gap and gap[0] <= t <= gap[1]):
            put("FenceRail", a[0] + ux * t, a[1] + uz * t, r=yaw_to(ux, uz) - 90.0, s=[length / n / 3.0, 1, 1])


if farms:
    splat = np.frombuffer(load("splat.bin"), np.uint8).reshape(S, S, LAYERS).copy()
    trees = np.frombuffer(load("trees.bin"), "<f4").reshape(-1, 5)
lanes = []
for key, name, c, tall, boards in farms:
    # the lane: straight out to the nearest road
    best = None
    for rd in world["roads"]:
        for a, b in zip(rd["pts"], rd["pts"][1:]):
            d_, t_ = on_segment(c[0], c[1], a, b)
            if best is None or d_ < best[0]:
                best = (float(d_), float(t_), a, b, rd["pts"])
    _d, t, a, b, _pts = best
    out = [round(a[0] + (b[0] - a[0]) * t, 1), round(a[1] + (b[1] - a[1]) * t, 1)]
    face = yaw_to(out[0] - c[0], out[1] - c[1])
    print(name, "lane %.0f m to the road at" % _d, out, "face %.0f" % face)
    # level ground, as the other farms have (70 m, easing out over 50), and the lane graded between the yard and the road
    reach = int(260 / D)
    ci, cj = int((c[1] + HALF) / D), int((c[0] + HALF) / D)
    I, J = np.mgrid[ci - reach:ci + reach, cj - reach:cj + reach]
    x, z = -HALF + J * D, -HALF + I * D
    d = np.hypot(x - c[0], z - c[1])
    old = h[I, J].copy()
    level = float(old[d < 45].mean())
    k = 1 - smoothstep(70, 120, d)
    new = old * (1 - k) + level * k
    dl, tl = on_segment(x, z, c, out)
    road_y = float(old[np.hypot(x - out[0], z - out[1]) < 4].mean())
    k = (1 - smoothstep(4.0, 16.0, dl)) * smoothstep(0.0, 14.0, (1 - tl) * _d)      # the road itself keeps its height
    along = level + (road_y - level) * smoothstep(75.0 / _d, 1.0, tl)
    new = new * (1 - k) + along * k
    h[I, J] = new
    print("  level %.1f m, road %.1f m, ground moved by up to %.1f m" % (level, road_y, float(np.abs(new - old).max())))
    # paint: mown yard, dirt lane
    I, J = np.mgrid[ci - reach:ci + reach, cj - reach:cj + reach]
    x, z = -HALF + (J + 0.5) * D, -HALF + (I + 0.5) * D
    w = splat[I, J].astype(np.float64) / 255
    dl, _t = on_segment(x, z, c, out)
    w[..., MEADOW] += (1 - smoothstep(42, 70, np.hypot(x - c[0], z - c[1]))) * 1.2
    w[..., PATH] += (1 - smoothstep(2.6, 4.6, dl)) * 6.0
    splat[I, J] = np.round(w / w.sum(-1, keepdims=True) * 255).astype(np.uint8)
    dl, _t = on_segment(trees[:, 0], trees[:, 1], c, out)
    keep = (np.hypot(trees[:, 0] - c[0], trees[:, 1] - c[1]) > 74) & (dl > 7)
    print("  trees cleared", int((~keep).sum()))
    trees = trees[keep]
    # what stands there: the same farm as the first four (make_world.py FARMS)
    put("ranch:House", *local(c, face, -16, 6), r=face + 195, col=2)
    put("ranch:Barn", *local(c, face, 18, -4), r=face - 90, col=2)
    put(tall, *local(c, face, 30, -16), r=face + 30)
    for k, (lx, lz) in enumerate([(9, -18), (12, -20), (10.5, -22.5)]):
        put("HayStack", *local(c, face, lx, lz), r=face + 40 * k)
    pc = local(c, face, -38, -24)
    cn = [local(pc, face, -20, -13), local(pc, face, 20, -13), local(pc, face, 20, 13), local(pc, face, -20, 13)]
    for i in range(4):
        fence(cn[i], cn[(i + 1) % 4], gap=(17, 23) if i == 2 else None)
    put("FarmSign", *local(c, face, 8, 34), r=face, cell=cell(name))
    # the post where the lane leaves the road
    px, pz = local(out, face, 6.5, -6.5)
    put("Signpost", px, pz, s=[1.5, 1.42, 1.5])
    ends = [a, b]
    for k, (to, place) in enumerate([(name, None)] + boards):
        dest = c if place is None else P[place]
        # toward the end of this stretch of road that lies nearer to the place
        aim = c if place is None else min(ends, key=lambda e: math.hypot(e[0] - dest[0], e[1] - dest[1]))
        put("SignBoard", px, pz, r=yaw_to(aim[0] - px, aim[1] - pz) - 90.0, s=2.0, col=0, dy=3.35 - 0.62 * k, cell=cell(to + "|" + miles((px, pz), dest)))
    P[key] = [c[0], c[1]]
    world["placeList"].append({"name": key, "x": c[0], "z": c[1]})
    world["roads"].append({"pts": [out, [c[0], c[1]]], "w": 1.8})
    data["roads"].append({"flat": [out[0], out[1], c[0], c[1]]})
    data["zones"].append({"x": c[0], "z": c[1], "r": 70.0})
    data["mapPlaces"].append({"name": name, "x": c[0], "z": c[1], "hidden": False})
    lanes.append((out, c))

T = P["town"]
rooms = {r["m"]: r for r in json.load(open(os.path.join(OUT, "shop_rooms.json")))["shops"]}
for model, name, (lx, side) in shops:
    x, z, face = T[0] + lx, T[1] + side * 12.5, 180.0 if side > 0 else 0.0
    base = next(p["y"] for p in props if p["m"] == "Shop_Gary")          # every Main Street building stands at one height
    walk = base + 0.15
    # the home that stood here, its fenced yard and the things on its front walk go
    gone = ("House", "PicketFence", "GardenBed", "FlowerPot", "Bench", "Mailbox", "TrashCan")
    n = len(props)
    props[:] = [p for p in props if not (p["m"].startswith(gone) and abs(p["x"] - x) < 5.6 and 3.9 < (p["z"] - T[1]) * side < 26.0)]
    print(name, "takes the place of", n - len(props), "pieces of a home; room", rooms[model]["w"], "x", rooms[model]["d"])
    put(model, x, z, r=face, col=5, y=base)
    put("ShopSignBig", *local((x, z), face, 0.0, 5.24), r=face, col=0, y=base + 4.78, cell=cell(name))
    dx, dz = local((x, z), face, 0.0, 6.5)
    data["shops"].append({"name": name, "x": round(dx, 2), "z": round(dz, 2), "y": round(base, 2), "face": face})
    out_ = 1.0 if lx > 0 else -1.0
    put("HitchRail", x - out_ * 3.4, T[1] + side * 4.25, y=walk)
    put("Planter", x + out_ * 3.6, T[1] + side * 5.5, y=walk)

if farms:
    q = np.round(np.clip((h - FLOOR) / HSCALE, 0, 1) * 65535).astype(np.int32)
    q[:, 1:] = np.diff(q, axis=1)
    save("height.bin", (q & 0xFFFF).astype("<u2"))
    save("splat.bin", splat)
    save("trees.bin", trees.astype("<f4"))
    world["treeCount"] = int(len(trees))
    json.dump(world, open(os.path.join(OUT, "world.json"), "w"), indent=1)
    from PIL import Image, ImageDraw
    path = os.path.join(OUT, "..", "Art", "Textures", "world_map.jpg")   # the map screen's painting
    im = Image.open(path).convert("RGB")
    k = im.size[0] / (2 * HALF)
    dr = ImageDraw.Draw(im)
    uv = lambda p: ((p[0] + HALF) * k, (HALF - p[1]) * k)
    for wide, ink in ((5, (112, 96, 70)), (3, (226, 204, 156))):
        for ln in lanes:
            dr.line([uv(p) for p in ln], fill=ink, width=wide)
    for _out, c in lanes:
        u, v = uv(c)
        dr.rectangle((u - 4, v - 3, u + 4, v + 3), fill=(150, 52, 40), outline=(60, 30, 24))
    im.save(path, quality=92)
json.dump(data, open(os.path.join(OUT, "props.json"), "w"))
print("late places: props", len(props), "signs", len(signs), "map places", len(data["mapPlaces"]))
