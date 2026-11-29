#!/usr/bin/env python3
"""Convert densify-generated Swift into HorseGame/DensifyData resources.

Extracts Soft* Look3D tips + GeometryKit soft-part materials into soft_tips.json.gz,
and RanchSCNWorld add*Washer helpers into ranch_washers.bin. Rewrites Look3D / Ranch /
GeometryKit Swift, deletes Soft*.swift, updates project.pbxproj.

See store internal/densify-data-format.md (formatVersion 1).
"""
from __future__ import annotations

import argparse
import gzip
import hashlib
import json
import re
import struct
import sys
from pathlib import Path

PART_KINDS = (
    "bloom",
    "stem",
    "leaf",
    "bee",
    "dew",
    "grass",
    "butterfly",
    "stone",
    "soil",
    "cloth",
    "base",
    "shadow",
)
PART_SUFFIX = {
    "bloom": "Bloom",
    "stem": "Stem",
    "leaf": "Leaf",
    "bee": "Bee",
    "dew": "Dew",
    "grass": "Grass",
    "butterfly": "Butterfly",
    "stone": "Stone",
    "soil": "Soil",
    "cloth": "Cloth",
    "base": "Base",
    "shadow": "Shadow",
}
LAYOUT_KEYS = {
    "blooms": "bloom",
    "stems": "stem",
    "leaves": "leaf",
    "bees": "bee",
    "dew": "dew",
    "grass": "grass",
    "butterfly": "butterfly",
    "stone": "stone",
    "soil": "soil",
    "cloth": "cloth",
    "base": "base",
    "shadow": "shadow",
}

WORLD_PLACES = [
    "house",
    "barn",
    "pasture",
    "washRack",
    "lawn",
    "townPlaza",
    "maryTreats",
    "garyTack",
    "rayBoutique",
    "markEquipment",
    "frankGarden",
    "rosaHorses",
    "juanBreeding",
    "jumpArena",
    "dressageArena",
    "barrelArena",
    "raceTrack",
    "wildMeadow",
    "beach",
    "forest",
    "orchard",
    "gardenPlots",
    "well",
]
PLACE_ALIASES = {
    "town": "town",
    "plaza": "plaza",
    "garden": "garden",
    "jumpCourse": "jumpCourse",
    "oliviaStable": "oliviaStable",
    "rosaStable": "rosaStable",
    "juanStable": "juanStable",
    "frankStable": "frankStable",
    "cave": "cave",
}
PLACE_IDS = {name: i for i, name in enumerate(WORLD_PLACES)}
for i, name in enumerate(
    [
        "town",
        "plaza",
        "garden",
        "jumpCourse",
        "oliviaStable",
        "rosaStable",
        "juanStable",
        "frankStable",
        "cave",
    ],
    start=len(WORLD_PLACES),
):
    PLACE_IDS[name] = i

PALETTE_IDS = {
    "stone": 0,
    "bark": 1,
    "ochre": 2,
    "dirt": 3,
    "terracotta": 4,
    "cream": 5,
    "sageDeep": 6,
    "woodLight": 7,
    "sage": 8,
    "meadow": 9,
    "wood": 10,
    "sand": 11,
    "rock": 12,
}
MAT_KINDS = {"satin": 1, "matte": 2, "wood": 3, "foliage": 4, "hay": 5}

SOFT_PART_FUNC_RE = re.compile(
    r"(?m)^    static func (soft\w+)"
    r"(Bloom|Stem|Leaf|Bee|Dew|Grass|Butterfly|Stone|Soil|Cloth|Base|Shadow)"
    r"\((?:index: Int = 0)?\) -> SCNNode \{\n(?P<body>.*?)\n    \}\n",
    re.S,
)
SOFT_FILE_RE = re.compile(
    r"enum HorseTalesSoft(\w+)Look3D \{(?P<body>.*)\n\}\n?\Z",
    re.S,
)


def _f32(x: float) -> bytes:
    return struct.pack("<f", float(x))


def parse_soft_part_body(body: str) -> dict:
    name_m = re.search(r'root\.name = "([^"]+)', body)
    rgba_m = re.search(
        r"UIColor\(red: ([0-9.]+), green: ([0-9.]+), blue: ([0-9.]+), alpha: ([0-9.]+)\)",
        body,
    )
    rough_m = re.search(r"roughness: ([0-9.]+)", body)
    radius_m = re.search(r"SCNSphere\(radius: ([0-9.]+)\)", body)
    scale_m = re.search(
        r"scale = SCNVector3\(([0-9.]+),\s*([0-9.]+),\s*([0-9.]+)\)", body
    )
    name = name_m.group(1) if name_m else "htPart"
    # strip -\(index) suffix in source name template
    name = re.sub(r"-\\?\(index\)$", "", name)
    name = name.replace("-\\(index)", "")
    if name.endswith("-"):
        name = name[:-1]
    # names look like htPebBloom-\(index) in source
    name = re.sub(r"-\\\(index\)$", "", name)
    if "\\" in name:
        name = name.split("-")[0] if "-" in name else name
    # Better: take literal between quotes before -\(
    if name_m:
        raw = name_m.group(1)
        name = raw.split("-\\(")[0].split("-(")[0]
        if name.endswith("-"):
            name = name[:-1]
    rgba = [0.5, 0.5, 0.5, 1.0]
    if rgba_m:
        rgba = [float(rgba_m.group(i)) for i in range(1, 5)]
    return {
        "name": name,
        "rgba": rgba,
        "roughness": float(rough_m.group(1)) if rough_m else 0.72,
        "radius": float(radius_m.group(1)) if radius_m else 0.05,
        "scale": [float(scale_m.group(i)) for i in range(1, 4)]
        if scale_m
        else [1.2, 0.55, 1.2],
    }


def index_geometry_soft_parts(geometry_path: Path) -> dict[str, dict]:
    text = geometry_path.read_text(encoding="utf-8", errors="replace")
    parts: dict[str, dict] = {}
    for m in SOFT_PART_FUNC_RE.finditer(text):
        base = m.group(1)  # softFoo
        kind = m.group(2).lower()
        key = f"{base}:{kind}"
        parts[key] = parse_soft_part_body(m.group("body"))
    return parts, text


def parse_layout_group(body: str, group_key: str, prefix: str) -> dict | None:
    # addXXXBlooms / htPREBlooms
    # Find function containing ht{prefix}{Group}
    group_name = group_key[0].upper() + group_key[1:]  # Blooms
    # prefix may be GFF or Blp
    pat = rf'group\.name = "ht{re.escape(prefix)}{group_name}"'
    m = re.search(pat, body)
    if not m:
        # try case-sensitive group from LAYOUT
        alt = {
            "blooms": "Blooms",
            "stems": "Stems",
            "leaves": "Leaves",
            "bees": "Bees",
            "dew": "Dew",
            "grass": "Grass",
            "butterfly": "Butterfly",
            "stone": "Stone",
            "soil": "Soil",
            "cloth": "Cloth",
            "base": "Base",
            "shadow": "Shadow",
        }[group_key]
        m = re.search(rf'group\.name = "ht{re.escape(prefix)}{alt}"', body)
    if not m:
        return None
    # take a window after group name
    window = body[m.start() : m.start() + 900]
    count_m = re.search(r"for i in 0\.\.<(\d+)", window)
    # single-node: no for loop — count 1, position without i
    if count_m:
        count = int(count_m.group(1))
        pos = re.search(
            r"SCNVector3\(p\.x \+ ([^,\n]+), ([^,\n]+), p\.z \+ ([^)\n]+)\)",
            window,
        )
    else:
        count = 1
        pos = re.search(
            r"SCNVector3\(p\.x \+ ([^,\n]+), ([^,\n]+), p\.z \+ ([^)\n]+)\)",
            window,
        )
    if not pos:
        return {
            "count": count,
            "y": 0.0,
            "ox0": 0.0,
            "oxStep": 0.0,
            "oz0": 0.0,
            "ozStep": 0.0,
            "cols": 4,
        }

    def eval_expr(expr: str, i: int = 0, cols: int = 4) -> float:
        e = expr.strip()
        e = e.replace("Float(i % 4)", str(float(i % cols)))
        e = e.replace("Float(i / 4)", str(float(i // cols)))
        e = e.replace("Float(i)", str(float(i)))
        # remove Float() wrappers around literals
        e = re.sub(r"Float\(([^)]+)\)", r"\1", e)
        try:
            return float(eval(e, {"__builtins__": {}}, {}))  # noqa: S307 — densify literals only
        except Exception:
            # fallback: first float in expr
            fm = re.search(r"-?[0-9.]+", e)
            return float(fm.group(0)) if fm else 0.0

    y = eval_expr(pos.group(2))
    # infer ox0/oxStep/oz0/ozStep from i=0 and i=1 when loop exists
    ox0 = eval_expr(pos.group(1), 0)
    oz0 = eval_expr(pos.group(3), 0)
    if count_m and count > 1:
        ox1 = eval_expr(pos.group(1), 1)
        oz1 = eval_expr(pos.group(3), 1)
        # cols=4 pattern uses % and /
        if "% 4" in pos.group(1) or "/ 4" in pos.group(3):
            ox_step = ox1 - ox0 if abs(ox1 - ox0) > 1e-6 else 0.12
            oz_step = eval_expr(pos.group(3), 4) - oz0 if count > 4 else 0.12
            cols = 4
        else:
            ox_step = ox1 - ox0
            oz_step = oz1 - oz0
            cols = max(count, 1)
    else:
        ox_step = 0.0
        oz_step = 0.0
        cols = 1
    return {
        "count": count,
        "y": y,
        "ox0": ox0,
        "oxStep": ox_step,
        "oz0": oz0,
        "ozStep": oz_step,
        "cols": cols,
    }


def parse_soft_file(path: Path, geo_parts: dict[str, dict]) -> dict:
    text = path.read_text(encoding="utf-8", errors="replace")
    m = SOFT_FILE_RE.search(text)
    if not m:
        raise ValueError(f"cannot parse Soft enum in {path}")
    tip_id = m.group(1)
    body = m.group("body")
    place_m = re.search(r"WorldCoords3D\.place\(\.(\w+)\)", body)
    if not place_m:
        raise ValueError(f"no place in {path}")
    place = place_m.group(1)
    # prefix from htXXXBlooms
    pref_m = re.search(r'withName: "ht([A-Za-z0-9]+)Blooms"', body)
    if not pref_m:
        pref_m = re.search(r'group\.name = "ht([A-Za-z0-9]+)Blooms"', body)
    prefix = pref_m.group(1) if pref_m else tip_id[:3]
    geo_m = re.search(r"GeometryKit3D\.(soft\w+)Bloom", body)
    geo_base = geo_m.group(1) if geo_m else f"soft{tip_id}"
    parts = {}
    for kind, suffix in PART_SUFFIX.items():
        key = f"{geo_base}:{kind}"
        if key in geo_parts:
            parts[kind] = geo_parts[key]
        else:
            # try soft{tip_id}
            alt = f"soft{tip_id}:{kind}"
            parts[kind] = geo_parts.get(
                alt,
                {
                    "name": f"ht{prefix}{suffix}",
                    "rgba": [0.5, 0.45, 0.35, 1.0],
                    "roughness": 0.72,
                    "radius": 0.05,
                    "scale": [1.2, 0.55, 1.2],
                },
            )
    layout = {}
    for gkey in LAYOUT_KEYS:
        lay = parse_layout_group(body, gkey, prefix)
        if lay:
            layout[gkey] = lay
        else:
            # defaults matching Soft template
            defaults = {
                "blooms": {
                    "count": 8,
                    "y": 0.38,
                    "ox0": -0.35,
                    "oxStep": 0.12,
                    "oz0": 0.62,
                    "ozStep": 0.12,
                    "cols": 4,
                },
                "stems": {
                    "count": 8,
                    "y": 0.19,
                    "ox0": -0.35,
                    "oxStep": 0.12,
                    "oz0": 0.62,
                    "ozStep": 0.12,
                    "cols": 4,
                },
                "leaves": {
                    "count": 5,
                    "y": 0.41,
                    "ox0": -0.4,
                    "oxStep": 0.12,
                    "oz0": 0.57,
                    "ozStep": 0.0,
                    "cols": 5,
                },
                "bees": {
                    "count": 3,
                    "y": 0.48,
                    "ox0": -0.25,
                    "oxStep": 0.12,
                    "oz0": 0.72,
                    "ozStep": 0.0,
                    "cols": 3,
                },
                "dew": {
                    "count": 4,
                    "y": 0.2,
                    "ox0": -0.3,
                    "oxStep": 0.08,
                    "oz0": 0.67,
                    "ozStep": 0.0,
                    "cols": 4,
                },
                "grass": {
                    "count": 5,
                    "y": 0.4,
                    "ox0": -0.45,
                    "oxStep": 0.1,
                    "oz0": 0.52,
                    "ozStep": 0.0,
                    "cols": 5,
                },
                "butterfly": {
                    "count": 2,
                    "y": 0.54,
                    "ox0": -0.2,
                    "oxStep": 0.2,
                    "oz0": 0.77,
                    "ozStep": 0.0,
                    "cols": 2,
                },
                "stone": {
                    "count": 3,
                    "y": 0.05,
                    "ox0": -0.5,
                    "oxStep": 0.18,
                    "oz0": 0.77,
                    "ozStep": 0.0,
                    "cols": 3,
                },
                "soil": {
                    "count": 1,
                    "y": 0.03,
                    "ox0": -0.2,
                    "oxStep": 0.0,
                    "oz0": 0.67,
                    "ozStep": 0.0,
                    "cols": 1,
                },
                "cloth": {
                    "count": 1,
                    "y": 0.04,
                    "ox0": -0.2,
                    "oxStep": 0.0,
                    "oz0": 0.67,
                    "ozStep": 0.0,
                    "cols": 1,
                },
                "base": {
                    "count": 1,
                    "y": 0.01,
                    "ox0": -0.2,
                    "oxStep": 0.0,
                    "oz0": 0.67,
                    "ozStep": 0.0,
                    "cols": 1,
                },
                "shadow": {
                    "count": 1,
                    "y": 0.005,
                    "ox0": -0.2,
                    "oxStep": 0.0,
                    "oz0": 0.67,
                    "ozStep": 0.0,
                    "cols": 1,
                },
            }
            layout[gkey] = defaults[gkey]
    return {
        "id": tip_id,
        "place": place,
        "prefix": prefix,
        "parts": parts,
        "layout": layout,
    }


def strip_geometry_soft_parts(text: str) -> str:
    """Remove densify soft*Part factories and trailing Soft MARK sections."""
    m = re.search(
        r"(?m)^    static func soft\w+"
        r"(?:Bloom|Stem|Leaf|Bee|Dew|Grass|Butterfly|Stone|Soil|Cloth|Base|Shadow)\(",
        text,
    )
    if not m:
        return text
    head = text[: m.start()].rstrip()
    # Drop a trailing incomplete MARK comment if present
    head = re.sub(r"(?m)\n    // MARK: - Soft\w*\s*$", "", head)
    if not head.endswith("}"):
        head += "\n}"
    return head + "\n"


def pack_washer_record(
    place: str,
    mat_kind: str,
    palette: str,
    casts_shadow: bool,
    roughness: float,
    metalness: float,
    ring: float,
    pipe: float,
    ox: float,
    oy: float,
    oz: float,
) -> bytes:
    pid = PLACE_IDS.get(place)
    if pid is None:
        raise ValueError(f"unknown place {place}")
    mk = MAT_KINDS.get(mat_kind, 1)
    pal = PALETTE_IDS.get(palette, 0)
    flags = 1 if casts_shadow else 0
    return struct.pack(
        "<BBBBfffffff",
        pid,
        mk,
        pal,
        flags,
        roughness,
        metalness,
        ring,
        pipe,
        ox,
        oy,
        oz,
    )


def _eval_f(expr: str, i: int = 0) -> float:
    """Evaluate densify offset expressions like `1.4 - Float(i) * 0.12`."""
    e = expr.strip()
    e = e.replace("Float(i)", str(float(i)))
    e = re.sub(r"Float\(([^)]+)\)", r"\1", e)
    # bare loop vars already substituted by caller when needed
    try:
        return float(eval(e, {"__builtins__": {}}, {"i": float(i)}))  # noqa: S307
    except Exception:
        m = re.search(r"-?[0-9.]+", e)
        return float(m.group(0)) if m else 0.0


def parse_washer_func(name: str, body: str) -> list[tuple]:
    """Return one template tuple per instance (place filled at call site)."""
    full = re.search(
        r"Materials3D\.(satin|matte|wood|foliage|hay)\(RanchPalette\.(\w+)"
        r"(?:,\s*roughness:\s*([0-9.]+))?(?:,\s*metalness:\s*([0-9.]+))?\)",
        body,
    )
    if not full:
        return []
    mat_kind, palette = full.group(1), full.group(2)
    roughness = float(full.group(3)) if full.group(3) else 0.5
    metalness = float(full.group(4)) if full.group(4) else 0.0

    torus = re.search(
        r"SCNTorus\(ringRadius:\s*([0-9.]+),\s*pipeRadius:\s*([0-9.]+)\)", body
    )
    sphere = re.search(r"SCNSphere\(radius:\s*([0-9.]+)\)", body)
    if torus:
        ring, pipe = float(torus.group(1)), float(torus.group(2))
    elif sphere:
        ring, pipe = float(sphere.group(1)), 0.0
    else:
        ring, pipe = 0.03, 0.006

    casts = "castsShadow = true" in body

    def rec(ox: float, oy: float, oz: float) -> tuple:
        return (
            "__PLACE__",
            mat_kind,
            palette,
            casts,
            roughness,
            metalness,
            ring,
            pipe,
            ox,
            oy,
            oz,
        )

    import math

    def eval_ang(expr: str, i: int, ang: float) -> float:
        e = expr.strip()
        e = e.replace("Float(i)", str(float(i)))
        e = e.replace("cos(ang)", str(math.cos(ang)))
        e = e.replace("sin(ang)", str(math.sin(ang)))
        e = re.sub(r"Float\(([^)]+)\)", r"\1", e)
        try:
            return float(
                eval(e, {"__builtins__": {}}, {"i": float(i), "ang": ang, "pi": math.pi})
            )
        except Exception:
            m2 = re.search(r"-?[0-9.]+", e)
            return float(m2.group(0)) if m2 else 0.0

    def ang_for(i: int, body_src: str) -> float:
        # let ang = Float(i) * (.pi * 2 / 3) + 0.27
        am = re.search(
            r"let ang = Float\(i\) \* \(\.pi \* ([0-9.]+) / ([0-9.]+)\) \+ ([0-9.]+)",
            body_src,
        )
        if am:
            return float(i) * (math.pi * float(am.group(1)) / float(am.group(2))) + float(
                am.group(3)
            )
        am = re.search(
            r"let ang = Float\(i\) \* \(\.pi \* 2 / (\d+)\) \+ ([0-9.]+)", body_src
        )
        if am:
            return float(i) * (math.pi * 2 / float(am.group(1))) + float(am.group(2))
        return float(i) * (math.pi * 2 / 3)

    # Normalize doubled densify braces for matching
    body_n = body.replace("{{", "{").replace("}}", "}")

    # for x in [a, b] as [Float]
    m = re.search(
        r"for x in \[([^\]]+)\][^\n]*\{.*?SCNVector3\(x,\s*([^,\n]+),\s*([^)\n]+)\)",
        body_n,
        re.S,
    )
    if m:
        xs = [float(x.strip()) for x in m.group(1).split(",")]
        oy, oz = _eval_f(m.group(2)), _eval_f(m.group(3))
        return [rec(x, oy, oz) for x in xs]

    m = re.search(
        r"for y in \[([^\]]+)\][^\n]*\{.*?SCNVector3\(([^,\n]+),\s*y,\s*([^)\n]+)\)",
        body_n,
        re.S,
    )
    if m:
        ys = [float(y.strip()) for y in m.group(1).split(",")]
        ox, oz = _eval_f(m.group(2)), _eval_f(m.group(3))
        return [rec(ox, y, oz) for y in ys]

    m = re.search(
        r"for z in \[([^\]]+)\][^\n]*\{.*?SCNVector3\(([^,\n]+),\s*([^,\n]+),\s*z\)",
        body_n,
        re.S,
    )
    if m:
        zs = [float(z.strip()) for z in m.group(1).split(",")]
        ox, oy = _eval_f(m.group(2)), _eval_f(m.group(3))
        return [rec(ox, oy, z) for z in zs]

    # for i in 0..<N with optional ang/cos/sin
    m = re.search(
        r"for i in 0\.\.<(\d+)\s*\{.*?SCNVector3\(([^,\n]+),\s*([^,\n]+),\s*([^)\n]+)\)",
        body_n,
        re.S,
    )
    if m:
        n = int(m.group(1))
        ex, ey, ez = m.group(2), m.group(3), m.group(4)
        out = []
        for i in range(n):
            ang = ang_for(i, body_n)
            out.append(rec(eval_ang(ex, i, ang), eval_ang(ey, i, ang), eval_ang(ez, i, ang)))
        return out

    pos = re.search(
        r"position = p \+ SCNVector3\(([^,\n]+),\s*([^,\n]+),\s*([^)\n]+)\)", body_n
    )
    if not pos:
        return []
    return [rec(_eval_f(pos.group(1)), _eval_f(pos.group(2)), _eval_f(pos.group(3)))]


def extract_washers(ranch_path: Path) -> tuple[list[bytes], str]:
    text = ranch_path.read_text(encoding="utf-8", errors="replace")
    # Map func name -> templates (without place)
    func_templates: dict[str, list[tuple]] = {}
    # Densify often emits doubled braces `{{` / `}}` in generated Swift.
    for m in re.finditer(
        r"(?m)^    private static func (add\w*Washer\w*)\(to root: SCNNode, at p: SCNVector3\) \{\{?\n(?P<body>.*?)\n    \}\}?\n",
        text,
        re.S,
    ):
        name = m.group(1)
        func_templates[name] = parse_washer_func(name, m.group("body"))

    lines = text.splitlines(True)
    # build starts at first `static func build(` and ends at next top-level-ish
    # `private static func` / `static func` at same indent after depth returns to 0
    build_start = None
    for i, line in enumerate(lines):
        if re.match(r"    static func build\(", line):
            build_start = i
            break
    if build_start is None:
        raise SystemExit("could not locate RanchSCNWorld.build")
    # find opening brace line
    j = build_start
    while j < len(lines) and "{" not in lines[j]:
        j += 1
    depth = 0
    build_end = None
    for k in range(j, len(lines)):
        depth += lines[k].count("{") - lines[k].count("}")
        if depth == 0 and k > j:
            build_end = k
            break
    if build_end is None:
        raise SystemExit("could not find end of RanchSCNWorld.build")

    records: list[bytes] = []
    call_re = re.compile(
        r"^\s+(add\w*Washer\w*)\(to: root, at: WorldCoords3D\.place\(\.(\w+)\)\)\s*$"
    )
    missing = 0
    new_build: list[str] = []
    inserted = False
    for line in lines[build_start : build_end + 1]:
        cm = call_re.match(line)
        if cm:
            fname, place = cm.group(1), cm.group(2)
            tmpls = func_templates.get(fname)
            if not tmpls:
                missing += 1
                continue
            for t in tmpls:
                _ph, mat_kind, palette, casts, roughness, metalness, ring, pipe, ox, oy, oz = t
                try:
                    records.append(
                        pack_washer_record(
                            place,
                            mat_kind,
                            palette,
                            casts,
                            roughness,
                            metalness,
                            ring,
                            pipe,
                            ox,
                            oy,
                            oz,
                        )
                    )
                except ValueError:
                    missing += 1
            continue
        if (not inserted) and re.match(r"^\s+addLushVegetation\(to: root\)\s*$", line):
            new_build.append("        DensifyRanchRuntime.applyWashers(to: root)\n")
            inserted = True
        new_build.append(line)
    if not inserted:
        # before closing brace of build
        if new_build and new_build[-1].strip() == "}":
            new_build.insert(
                -1, "        DensifyRanchRuntime.applyWashers(to: root)\n"
            )
            inserted = True
    print(
        f"washer records={len(records)} funcs={len(func_templates)} "
        f"missing={missing} apply_inserted={inserted}"
    )

    new_text_lines = lines[:build_start] + new_build + lines[build_end + 1 :]
    new_text = "".join(new_text_lines)
    new_text = re.sub(
        r"(?m)^    ///[^\n]*\n    private static func add\w*Washer\w*\(to root: SCNNode, at p: SCNVector3\) \{\{?\n(?:.*?\n)*?    \}\}?\n\n?",
        "",
        new_text,
    )
    new_text = re.sub(
        r"(?m)^    private static func add\w*Washer\w*\(to root: SCNNode, at p: SCNVector3\) \{\{?\n(?:.*?\n)*?    \}\}?\n\n?",
        "",
        new_text,
    )
    return records, new_text


def rewrite_look3d(look_path: Path) -> None:
    """Remove every HorseTalesSoft*applyAll call (not necessarily contiguous)."""
    lines = look_path.read_text(encoding="utf-8").splitlines(True)
    out = []
    inserted = False
    soft_re = re.compile(r"HorseTalesSoft\w+Look3D\.applyAll")
    for line in lines:
        if soft_re.search(line):
            if not inserted:
                # Keep indent from the Soft call line
                indent = re.match(r"^(\s*)", line).group(1)
                out.append(f"{indent}DensifySoftRuntime.applyAll(on: ranchRoot)\n")
                inserted = True
            continue
        out.append(line)
    if not inserted:
        raise SystemExit("Look3D: no Soft applyAll lines found to replace")
    look_path.write_text("".join(out), encoding="utf-8")


def update_pbxproj(pbx_path: Path) -> None:
    text = pbx_path.read_text(encoding="utf-8")
    # Drop any line mentioning HorseTalesSoft
    lines = text.splitlines(True)
    kept = [l for l in lines if "HorseTalesSoft" not in l]
    text = "".join(kept)
    # Add DensifyData folder resource if missing
    if "DensifyData" not in text:
        file_ref = (
            "\t\tA200000000000000000000D1 /* DensifyData */ = "
            '{isa = PBXFileReference; lastKnownFileType = folder; path = DensifyData; '
            'sourceTree = "<group>"; };\n'
        )
        build_file = (
            "\t\tA100000000000000000000D1 /* DensifyData in Resources */ = "
            "{isa = PBXBuildFile; fileRef = A200000000000000000000D1 /* DensifyData */; };\n"
        )
        # insert after Models file ref / build file
        text = text.replace(
            "\t\tA20000000000000000000028 /* Models */ = "
            '{isa = PBXFileReference; lastKnownFileType = folder; path = Models; '
            'sourceTree = "<group>"; };\n',
            "\t\tA20000000000000000000028 /* Models */ = "
            '{isa = PBXFileReference; lastKnownFileType = folder; path = Models; '
            'sourceTree = "<group>"; };\n' + file_ref,
        )
        text = text.replace(
            "\t\tA10000000000000000000028 /* Models in Resources */ = "
            "{isa = PBXBuildFile; fileRef = A20000000000000000000028 /* Models */; };\n",
            "\t\tA10000000000000000000028 /* Models in Resources */ = "
            "{isa = PBXBuildFile; fileRef = A20000000000000000000028 /* Models */; };\n"
            + build_file,
        )
        text = text.replace(
            "\t\t\t\tA20000000000000000000028 /* Models */,\n",
            "\t\t\t\tA20000000000000000000028 /* Models */,\n"
            "\t\t\t\tA200000000000000000000D1 /* DensifyData */,\n",
        )
        text = text.replace(
            "\t\t\t\tA10000000000000000000028 /* Models in Resources */,\n",
            "\t\t\t\tA10000000000000000000028 /* Models in Resources */,\n"
            "\t\t\t\tA100000000000000000000D1 /* DensifyData in Resources */,\n",
        )
        # Add new Swift loader files to Sources — DensifySoftRuntime / DensifyRanchRuntime
        for stem, fid in (
            ("DensifySoftRuntime.swift", "E1"),
            ("DensifyRanchRuntime.swift", "E2"),
        ):
            if stem in text:
                continue
            fr = (
                f"\t\tA200000000000000000000{fid} /* {stem} */ = "
                f'{{isa = PBXFileReference; lastKnownFileType = sourcecode.swift; path = {stem}; '
                f'sourceTree = "<group>"; }};\n'
            )
            bf = (
                f"\t\tA100000000000000000000{fid} /* {stem} in Sources */ = "
                f"{{isa = PBXBuildFile; fileRef = A200000000000000000000{fid} /* {stem} */; }};\n"
            )
            text = text.replace(
                "\t\tA20000000000000000000001 /* HorseGameApp.swift */ = "
                '{isa = PBXFileReference; lastKnownFileType = sourcecode.swift; path = HorseGameApp.swift; '
                'sourceTree = "<group>"; };\n',
                "\t\tA20000000000000000000001 /* HorseGameApp.swift */ = "
                '{isa = PBXFileReference; lastKnownFileType = sourcecode.swift; path = HorseGameApp.swift; '
                'sourceTree = "<group>"; };\n' + fr,
            )
            text = text.replace(
                "\t\tA10000000000000000000001 /* HorseGameApp.swift in Sources */ = "
                "{isa = PBXBuildFile; fileRef = A20000000000000000000001 /* HorseGameApp.swift */; };\n",
                "\t\tA10000000000000000000001 /* HorseGameApp.swift in Sources */ = "
                "{isa = PBXBuildFile; fileRef = A20000000000000000000001 /* HorseGameApp.swift */; };\n"
                + bf,
            )
            text = text.replace(
                "\t\t\t\tA20000000000000000000001 /* HorseGameApp.swift */,\n",
                "\t\t\t\tA20000000000000000000001 /* HorseGameApp.swift */,\n"
                f"\t\t\t\tA200000000000000000000{fid} /* {stem} */,\n",
            )
            text = text.replace(
                "\t\t\t\tA10000000000000000000001 /* HorseGameApp.swift in Sources */,\n",
                "\t\t\t\tA10000000000000000000001 /* HorseGameApp.swift in Sources */,\n"
                f"\t\t\t\tA100000000000000000000{fid} /* {stem} in Sources */,\n",
            )
    pbx_path.write_text(text, encoding="utf-8")


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--repo", type=Path, default=Path("."))
    ap.add_argument("--out", type=Path, default=None)
    ap.add_argument(
        "--stream",
        default="ht",
        choices=("ht", "worldmap", "opening", "htart"),
        help="Densify stream shard id (workers never share unsharded paths)",
    )
    ap.add_argument(
        "--skip-soft-extract",
        action="store_true",
        help="Reuse existing soft_tips.<stream>.json; still delete Soft*.swift after rewrite",
    )
    args = ap.parse_args()
    repo = args.repo.resolve()
    out = (args.out or (repo / "HorseGame" / "DensifyData")).resolve()
    out.mkdir(parents=True, exist_ok=True)
    stream = args.stream

    geo_path = repo / "HorseGame" / "GeometryKit3D.swift"
    ranch_path = repo / "HorseGame" / "RanchSCNWorld.swift"
    look_path = repo / "HorseGame" / "HorseTalesLook3D.swift"
    soft_files = sorted((repo / "HorseGame").glob("HorseTalesSoft*Look3D.swift"))
    print(f"soft files: {len(soft_files)}")

    soft_path = out / f"soft_tips.{stream}.json"
    soft_gz = out / f"soft_tips.{stream}.json.gz"
    if args.skip_soft_extract and soft_path.exists():
        soft_json = soft_path.read_bytes()
        tips = json.loads(soft_json)
        print(f"reusing {soft_path} ({len(tips)} tips)")
        geo_text = geo_path.read_text(encoding="utf-8", errors="replace")
    else:
        print("indexing GeometryKit soft parts…")
        geo_parts, geo_text = index_geometry_soft_parts(geo_path)
        print(f"geo soft parts: {len(geo_parts)}")

        tips = []
        for i, p in enumerate(soft_files):
            if i % 1000 == 0:
                print(f"  soft {i}/{len(soft_files)}")
            tips.append(parse_soft_file(p, geo_parts))
        soft_json = json.dumps(tips, separators=(",", ":")).encode("utf-8")
        soft_path.write_bytes(soft_json)
        with gzip.open(soft_gz, "wb", compresslevel=9) as f:
            f.write(soft_json)
        print(
            f"wrote {soft_path} ({soft_path.stat().st_size} bytes) + gz "
            f"({soft_gz.stat().st_size} bytes), {len(tips)} tips [stream={stream}]"
        )

    print("extracting ranch washers…")
    records, new_ranch = extract_washers(ranch_path)
    bin_path = out / f"ranch_washers.{stream}.bin"
    header = b"HTDW" + struct.pack("<HI", 1, len(records))
    bin_path.write_bytes(header + b"".join(records))
    print(f"wrote {bin_path} ({bin_path.stat().st_size} bytes)")

    print("rewriting GeometryKit…")
    geo_path.write_text(strip_geometry_soft_parts(geo_text), encoding="utf-8")
    print("rewriting RanchSCNWorld…")
    ranch_path.write_text(new_ranch, encoding="utf-8")
    print("rewriting Look3D Soft call sites…")
    rewrite_look3d(look_path)

    print("deleting Soft*.swift…")
    for p in soft_files:
        p.unlink()

    print("updating pbxproj…")
    update_pbxproj(repo / "HorseGame.xcodeproj" / "project.pbxproj")

    # Workers / migration must NOT hand-merge a shared manifest.json.
    # Optional package-time scan can generate one; skip by default.
    print(
        f"shard summary stream={stream} softTips={len(tips)} "
        f"washers={len(records)} (no manifest.json written)"
    )

    # size report
    for label, path in (
        ("GeometryKit3D.swift", geo_path),
        ("RanchSCNWorld.swift", ranch_path),
        ("HorseTalesLook3D.swift", look_path),
    ):
        print(f"size {label}: {path.stat().st_size} bytes, lines~{path.read_text().count(chr(10))}")
    soft_left = list((repo / "HorseGame").glob("HorseTalesSoft*Look3D.swift"))
    print(f"soft swift remaining: {len(soft_left)}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
