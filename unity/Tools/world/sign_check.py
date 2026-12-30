"""Sign legibility check (B1425, user Dec 24: "make sure all fonts/signs are actually legible with their
colors/font. Union Station is not legible").

Pure Python (Pillow only), so it runs in CI without Blender:

    python3 -I unity/Tools/world/sign_check.py unity

It fails (exit 1) when
- a painted shop or trade board look (sign_styles, shop_goods.TRADE_LOOKS) puts letters on paint with too little
  contrast,
- a landmark's lettering (Assets/World/Data/sign_report.json, written by build_landmarks.py) has too little contrast
  with the board behind it, has no board behind it, or was built facing into its board (mirrored, B1425: the
  hospital's RECEPTION read backwards).

Contrast is the WCAG ratio of the two colors' relative luminance; signs are large text, so the bar is 3.0, and the
painted boards (letters drawn in the texture) must reach 4.5.
"""
import json
import os
import re
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
MIN_LANDMARK = 3.0
MIN_BOARD = 4.5
MIN_HGT = 0.2                   # B1426: landmark letters at least this tall (small window plates were unreadable)
SKY = (0.62, 0.74, 0.88)        # free-standing letters (on a roof frame) are read against the sky


def _lin(c):
    c = c / 255.0 if c > 1.0 else c
    return c / 12.92 if c <= 0.04045 else ((c + 0.055) / 1.055) ** 2.4


def luminance(rgb):
    r, g, b = (_lin(float(v)) for v in rgb[:3])
    return 0.2126 * r + 0.7152 * g + 0.0722 * b


def contrast(a, b):
    la, lb = luminance(a), luminance(b)
    hi, lo = max(la, lb), min(la, lb)
    return (hi + 0.05) / (lo + 0.05)


_SPEC = re.compile(r'\{\s*"([a-zA-Z0-9_]+)",\s*new Spec\(([^,]+),\s*([^,]+),\s*(C\(([^)]*)\)|Color\.white|new Color\(([^)]*)\))')


def material_colors(unity_root):
    """Albedo of each town material (key -> 0..1 RGB), from WorldTown.cs Specs: the tint, times the mean color of
    its texture when it has one."""
    src = open(os.path.join(unity_root, "Assets", "World", "Editor", "WorldTown.cs")).read()
    tex_dir = os.path.join(unity_root, "Assets", "World", "Art", "Textures", "Town")
    out = {}
    for mt in _SPEC.finditer(src):
        key, tex = mt.group(1), mt.group(2).strip()
        args = mt.group(5) or mt.group(6)
        tint = [1.0, 1.0, 1.0] if args is None else [float(v.strip().rstrip("f")) for v in args.split(",")[:3]]
        tm = re.match(r'Tex \+ "([^"]+)"', tex)
        if tm:
            path = os.path.join(tex_dir, tm.group(1))
            try:
                from PIL import Image
                im = Image.open(path).convert("RGB").resize((16, 16))
                px = im.tobytes()
                mean = [sum(px[k::3]) / (len(px) // 3) / 255.0 for k in range(3)]
                tint = [t * m for t, m in zip(tint, mean)]
            except Exception:
                pass
        out[key] = tint
    return out


def board_failures():
    """Every look sign_styles can give a shop board, and every trade board look, checked letter paint against the
    board paint."""
    sys.path.insert(0, HERE)
    import sign_styles as ss
    bad = []
    trades = {t for _, t in ss.TRADES} | {"general"}
    for trade in sorted(trades):
        for lk in ss._looks(trade):
            ink = ss._ink(lk.get("ink", "cream")) or (214, 168, 70)          # gold leaf
            p = lk["paint"]
            paint = p if isinstance(p, tuple) else ss.PAINT.get(p, (128, 128, 128))
            c = contrast(ink, paint)
            if c < MIN_BOARD:
                bad.append(f"shop board {trade}: {lk['font']} {lk.get('ink')} on {lk['paint']} contrast {c:.1f}")
    # the painted trade boards over the shelves (shop_goods.TRADE_LOOKS); shop_goods imports Blender modules at the
    # top, so stand-ins are enough to read its tables
    import types
    for n in ("bpy", "bmesh", "mathutils"):
        sys.modules.setdefault(n, types.ModuleType(n))
    sys.modules["mathutils"].Vector = getattr(sys.modules["mathutils"], "Vector", object)
    sys.modules["mathutils"].Matrix = getattr(sys.modules["mathutils"], "Matrix", object)
    import shop_goods as sg
    for nm in sorted(sg.TRADE_SIGNS):
        lk = sg._trade_look(nm)
        ink = ss._ink(lk.get("ink")) or (214, 168, 70)
        p = lk["paint"]
        paint = p if isinstance(p, tuple) else ss.PAINT.get(p, (128, 128, 128))
        c = contrast(ink, paint)
        if c < MIN_BOARD:
            bad.append(f"trade board {nm}: {lk['font']} {lk.get('ink')} on {lk['paint']} contrast {c:.1f}")
    return bad


def landmark_failures(unity_root):
    path = os.path.join(unity_root, "Assets", "World", "Data", "sign_report.json")
    if not os.path.exists(path):
        return ["no Assets/World/Data/sign_report.json (run Tools/world/build_landmarks.py)"]
    bad = []
    # Worked out again here from the paints and textures (B1540): the report's own numbers came from the machine that
    # built the model, and one without the textures took wood for white and lettered it in black.
    cols = material_colors(unity_root)
    for e in json.load(open(path)).get("signs", []):
        ink, back = cols.get("sl_gold" if e["ink"] == "g_gold" else e["ink"]), cols.get(e.get("back")) if e.get("back") else SKY
        if ink is not None and back is not None:
            e["contrast"] = contrast(ink, back)
        where = f"{e['model']} \"{e['text']}\""
        if e.get("hgt", 1.0) < MIN_HGT:
            bad.append(f"{where}: letters {e['hgt']} m tall, under {MIN_HGT} m (too small to read across a hall)")
        if e.get("blocked"):
            bad.append(f"{where}: a roof, beam or post cuts through the letters (B1425)")
        if e.get("contrast", 0) < MIN_LANDMARK:
            bad.append(f"{where}: {e['ink']} on {e.get('back') or 'the sky'} contrast {e['contrast']:.1f}")
    return bad


def spelling_failures(unity_root):
    """B1925 (user: "Proper apostrophes", "Alexis\u2019 Farm, for example"): no painted sign or landmark lettering has a
    straight apostrophe or an extra s after a name that ends in s, and every sign font can draw the curly one."""
    sys.path.insert(0, HERE)
    import sign_styles as ss
    from PIL import ImageFont
    data = os.path.join(unity_root, "Assets", "World", "Data")
    painted = [ss.spell(t.lstrip("@").partition("|")[0]) for t in json.load(open(os.path.join(data, "sign_sheet.json"), encoding="utf-8"))]
    report = os.path.join(data, "sign_report.json")
    if os.path.exists(report):
        painted += [e["text"] for e in json.load(open(report)).get("signs", [])]
    bad = [f"\"{t}\": needs a curly apostrophe, and no s after a name ending in s (sign_styles.spell)" for t in painted
           if "'" in t or re.search("[sS]\u2019[sS]\\b", t)]
    here = os.path.join(unity_root, "Assets", "Fonts", "Resources", "GameFont", "Signika-Bold.ttf")
    for path in [ss.font_path(k) for k in ss.FONTS] + [here]:
        f = ImageFont.truetype(path, 60)
        shape = [bytes(f.getmask(c)) for c in ("\u2019", "\uffff")]
        if shape[0] == shape[1] or not any(shape[0]):
            bad.append(f"{os.path.basename(path)} has no curly apostrophe")
    return bad


def retired_failures():
    """B1960 (user: "Sign", GROCERIES read as "GROCERIEJ"): no builder letters a board, a card or a landmark in a face
    that misreads (sign_styles.RETIRED), and no face stands in for itself or for another retired face."""
    sys.path.insert(0, HERE)
    import sign_styles as ss
    bad = [f"sign_styles.RETIRED: {k} is replaced by {v}, which is not a face in use" for k, v in ss.RETIRED.items()
           if v not in ss.FONTS or v in ss.RETIRED]
    for name in sorted(os.listdir(HERE)):
        if not name.endswith(".py") or name in ("sign_styles.py", "sign_check.py"):
            continue
        src = open(os.path.join(HERE, name), encoding="utf-8").read()
        bad += [f"{name} letters a sign in \"{k}\", a face that misreads (use another; see sign_styles.RETIRED)"
                for k in ss.RETIRED if f'"{k}"' in src]
    return bad


def main():
    root = sys.argv[1] if len(sys.argv) > 1 else os.path.join(HERE, "..", "..")
    bad = board_failures() + landmark_failures(root) + spelling_failures(root) + retired_failures()
    for b in bad:
        print("SIGN", b)
    n = 0
    p = os.path.join(root, "Assets", "World", "Data", "sign_report.json")
    if os.path.exists(p):
        n = len(json.load(open(p)).get("signs", []))
    print(f"sign check: {len(bad)} problem(s); {n} landmark signs and every shop board look checked")
    sys.exit(1 if bad else 0)


if __name__ == "__main__":
    main()
