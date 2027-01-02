"""Wheel tracks, hoof prints and footprints on the small towns' dirt streets (B2099). The streets were one even sheet of dirt
from end to end; a street people drive, ride and walk on is worn in lines along it. Writes two things:
  Assets/World/Art/Textures/street_wear.png   the wear, drawn over the ground as darker and lighter (middle gray = no change)
  Assets/World/Data/town_streets.json         where it lies: the middle line of each town's dirt street, from make_world.py's plan
WorldStreetWear.cs lays a strip along each line. Run from unity/: python3 -I Tools/world/street_wear.py
Left half of the picture (u 0 to 0.5): a street strip, 6.4 m across and 16 m along, repeating along v. Right half (0.5 to 1):
a trail of footprints, 1.2 m across and 16 m along, for the snow of Winter Village.
"""
import ast, json, math, os, re
import numpy as np
from PIL import Image
from scipy.ndimage import gaussian_filter

HERE = os.path.dirname(os.path.abspath(__file__))
ASSETS = os.path.join(HERE, "..", "..", "Assets")
W, H = 512, 2048                     # each half; H is 16 m
STREET, TRAIL, ALONG = 6.4, 1.2, 16.0


def noise(rng, h, w, sy, sx):
    """Noise, mean 0 and spread 1, that repeats along y; sy, sx = blur in pixels."""
    a = gaussian_filter(rng.standard_normal((h, w)), (sy, sx), mode=("wrap", "nearest"))
    return (a - a.mean()) / a.std()


def stamp(out, y, x, ry, rx, turn, depth, rim):
    """A print: an oval pressed in, with a low rim of pushed-up earth; y wraps. Sizes in pixels."""
    r = int(max(ry, rx) * 2.2) + 2
    yy, xx = np.mgrid[-r:r + 1, -r:r + 1].astype(float)
    c, s = math.cos(turn), math.sin(turn)
    d = np.hypot((yy * c + xx * s) / ry, (-yy * s + xx * c) / rx)
    p = -depth * np.clip(1.15 - d, 0, 1) ** 0.6 * (d < 1.15) + rim * np.exp(-((d - 1.35) / 0.22) ** 2)
    ys = (int(round(y)) + np.arange(-r, r + 1)) % out.shape[0]
    xs = int(round(x)) + np.arange(-r, r + 1)
    ok = (xs >= 0) & (xs < out.shape[1])
    out[np.ix_(ys, xs[ok])] += p[:, ok]


def street():
    rng = np.random.default_rng(2099)
    px, py = W / STREET, H / ALONG                                        # pixels per meter across and along
    v = (np.arange(W) + 0.5) / px - STREET / 2
    t = np.arange(H) / H * 2 * math.pi
    out = np.zeros((H, W))
    grain = noise(rng, H, W, 5, 2)
    patch = noise(rng, H, W, 90, 22)
    crumb = noise(rng, H, W, 9, 5)
    fray = noise(rng, H, W, 22, 9)
    drift = noise(rng, H, 1, 260, 0)                                      # where a driver steered a little to one side: long, easy bends
    faint = np.clip(0.72 + 0.34 * noise(rng, H, 1, 150, 0), 0.15, 1.1)    # whole stretches scuffed out
    # Wheel tracks: one well-worn pair a car's width apart, and a fainter pair where others pulled to the side.
    for off, deep, w, a1, a2 in ((0.0, 0.155, 0.17, 0.10, 0.015), (1.15, 0.075, 0.16, 0.16, 0.02), (-0.95, 0.06, 0.15, 0.13, 0.015)):
        mid = off + a1 * np.sin(t + off * 2) + a2 * np.sin(3 * t + off) + 0.03 * drift[:, 0]
        for side in (-0.78, 0.78):
            d = (v[None, :] - (mid + side)[:, None] + 0.010 * fray + 0.016 * crumb) / w           # crumbling edges; the track itself runs on smoothly (B1984: it wriggled like a crack)
            worn = faint * np.clip(0.66 + 0.26 * patch + 0.16 * crumb, 0.12, 1.15)                       # deep here, nearly gone there
            out -= deep * worn * np.exp(-np.abs(d) ** 2.6)
            out += deep * 0.34 * worn * np.exp(-((np.abs(d) - 1.6) / 0.45) ** 2)                 # earth pushed up beside the track
        if off == 0.0:
            out += 0.05 * np.exp(-((v[None, :] - mid[:, None]) / 0.42) ** 2)                     # the dusty crown between
    # Horses keep to the sides: trails of hoof prints, two by two.
    for base, sway in ((-2.15, 0.16), (2.05, 0.2), (1.35, 0.25)):
        y, k = rng.uniform(0, 40), 0
        while y < H:
            x = base + sway * math.sin(y / H * 2 * math.pi * 2 + base) + (0.13 if k % 2 else -0.13) + rng.normal(0, 0.03)
            size = rng.uniform(0.92, 1.1)
            stamp(out, y, (x + STREET / 2) * px, 0.072 * py * size, 0.06 * px * size, rng.normal(0, 0.2), rng.uniform(0.10, 0.19), 0.05)
            y += rng.uniform(0.34, 0.52) * py
            k += 1
    # Boots, scattered.
    for _ in range(90):
        stamp(out, rng.uniform(0, H), (rng.normal(0, 1.5) + STREET / 2) * px, 0.12 * py, 0.045 * px, rng.normal(0, 0.45), rng.uniform(0.02, 0.05), 0.012)
    out += 0.022 * grain + 0.02 * crumb + 0.022 * patch
    edge = np.clip((STREET / 2 - np.abs(v)) / 1.1, 0, 1)
    return out * (edge * edge * (3 - 2 * edge))[None, :]


def trail():
    rng = np.random.default_rng(2100)
    px, py = W / TRAIL, H / ALONG
    v = (np.arange(W) + 0.5) / px - TRAIL / 2
    out = -0.05 * np.exp(-(v / 0.27) ** 4)[None, :] * (0.8 + 0.2 * np.clip(noise(rng, H, W, 60, 60), -1, 1))     # the snow packed down a little
    y, k = 0.0, 0
    step = H / 24
    while k < 24:
        side = -1 if k % 2 else 1
        for lane in (0, 1):                                                # out and back
            yy = k * step + (0.45 * step if lane else 0) + rng.normal(0, 4)
            xx = side * 0.09 + (0.13 if lane else -0.12) + rng.normal(0, 0.015)
            stamp(out, yy, (xx + TRAIL / 2) * px, 0.145 * py, 0.052 * px, side * 0.1 + rng.normal(0, 0.06), rng.uniform(0.18, 0.27), 0.05)
        k += 1
    edge = np.clip((TRAIL / 2 - np.abs(v)) / 0.2, 0, 1)
    return out * edge[None, :]


def literal(src, name):
    """The dictionary NAME = {...} out of make_world.py, without running it."""
    for node in ast.parse(src).body:
        if isinstance(node, ast.Assign) and any(isinstance(t, ast.Name) and t.id == name for t in node.targets):
            try:
                return ast.literal_eval(node.value)
            except ValueError:
                continue
    raise SystemExit(name + " not found in make_world.py")


def streets():
    src = open(os.path.join(HERE, "make_world.py"), encoding="utf-8").read()
    plan, sides = literal_plan(src), literal(src, "TOWN_CENTRE")
    sides["town_westport"], sides["village_winter"] = "square", "winter"
    world = json.load(open(os.path.join(ASSETS, "World/Data/world.json")))
    props = json.load(open(os.path.join(ASSETS, "World/Data/props.json")))["props"]
    P = {p["name"]: (p["x"], p["z"]) for p in world["placeList"]}
    came = {"village_winter": tuple(float(q) for q in re.search(r'TOWN_IN\["village_winter"\] = \(([-\d.]+), ([-\d.]+)\)', src).groups())}
    for road in world["roads"]:
        a, b = road["pts"][0], road["pts"][-1]
        for key in plan:
            if len(road["pts"]) == 2 and math.hypot(b[0] - P[key][0], b[1] - P[key][1]) < 0.5:
                came[key] = (a[0], a[1])
    out = []
    for key, (side, homes, shops, kind) in plan.items():
        if key not in came:
            raise SystemExit("no road into " + key)
        x, z = P[key]
        a = math.atan2(z - came[key][1], x - came[key][0])
        au, av = (math.cos(a), math.sin(a)), (-math.sin(a) * side, math.cos(a) * side)
        at = lambda u, v: [round(x + u * au[0] + v * av[0], 2), round(z + u * au[1] + v * av[1], 2)]
        lines = []
        end = {"end": 42.0, "sea": 90.0, "": 50.0 if key == "town_rail" else 43.0, "side": 43.0}[kind]
        if sides[key] == "square":                                         # paved: dirt only up to where the asphalt starts
            us = [(q["x"] - x) * au[0] + (q["z"] - z) * au[1] for q in props if q["m"].startswith("TownStreetEnd") and math.hypot(q["x"] - x, q["z"] - z) < 75]
            if not us:
                continue
            end = min(us) - 2.0
        if end - -64.0 > 6:
            lines.append({"from": at(-64.0, 0), "to": at(end, 0), "snow": False})
        if kind == "side" and sides[key] != "square":
            lines.append({"from": at(22.0, -3.0), "to": at(22.0, -42.0), "snow": False})
        if key == "village_winter":                                        # footprints through the snow, from house to house and off to the woods
            for (u0, v0), (u1, v1) in (((-44, 5.5), (-29, 19)), ((-33, -6), (-56, -24)), ((14, 19.5), (38, 30)), ((28, 6), (46, 24)), ((-40, -5), (-44, -34)), ((7.6, -6), (7.4, -36))):
                lines.append({"from": at(u0, v0), "to": at(u1, v1), "snow": True})
        out.append({"town": key, "lines": lines})
    # The desert village's streets are earth laid on the sand (the DesertStreet pieces): their lines carry the height of its top.
    lines, by = [], {}
    for p in props:
        if p["m"] in ("DesertStreet", "DesertStreetX"):
            by.setdefault(round(p["r"] % 180), []).append(p)
    main = max(by.values(), key=len)
    for ps in by.values():
        r = math.radians(ps[0]["r"])
        ax = (math.cos(r), -math.sin(r))                                  # the piece's own x on the map
        mx, mz = sum(p["x"] for p in main) / len(main), sum(p["z"] for p in main) / len(main)
        us = sorted((p["x"] - mx) * ax[0] + (p["z"] - mz) * ax[1] for p in ps)
        cx, cz = ps[0]["x"] - ((ps[0]["x"] - mx) * ax[0] + (ps[0]["z"] - mz) * ax[1]) * ax[0], ps[0]["z"] - ((ps[0]["x"] - mx) * ax[0] + (ps[0]["z"] - mz) * ax[1]) * ax[1]
        runs = [us] if ps is main else [[u for u in us if u < 0], [u for u in us if u > 0]]
        for run in runs:
            a, b = run[0] - 5.0, run[-1] + 5.0
            lines.append({"from": [round(cx + a * ax[0], 2), round(cz + a * ax[1], 2)], "to": [round(cx + b * ax[0], 2), round(cz + b * ax[1], 2)], "snow": False, "y": round(ps[0]["y"] + 0.045, 3)})
    out.append({"town": "village_desert", "lines": lines})
    return out


def literal_plan(src):
    i = src.index("TOWN_PLAN = {")
    return ast.literal_eval(src[i + len("TOWN_PLAN = "):src.index("\n}\n", i) + 2])


if __name__ == "__main__":
    both = np.concatenate([street(), trail()], 1)
    im = Image.fromarray(np.clip(np.round(128 + both * 255), 0, 255).astype(np.uint8), "L")
    im.save(os.path.join(ASSETS, "World/Art/Textures/street_wear.png"), optimize=True)
    made = streets()
    with open(os.path.join(ASSETS, "World/Data/town_streets.json"), "w", encoding="utf-8") as f:
        json.dump({"streets": made}, f, indent=1)
        f.write("\n")
    print("street_wear.png", im.size, "range", both.min().round(2), both.max().round(2))
    for s in made:
        print(s["town"], [(l["from"], l["to"], "snow" if l["snow"] else "dirt") for l in s["lines"]][:3])
