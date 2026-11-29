#!/usr/bin/env bash
# Fail the build if SwiftUI/SpriteKit UI literals look corrupted (B10-style
# runaway font/tracking that blew Metal past the sim 8192 texture limit).
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

python3 - <<'PY'
from pathlib import Path
import re
import sys

THRESH = {
    "font": 200,
    "tracking": 50,
    "frame": 10000,
    "padding": 10000,
    "scale": 100,
    "scn_scale": 50,
    "scn_position": 50000,
}

rules = [
    ("font", re.compile(
        r"(?:\.font\(\s*\.system\(\s*size:\s*"
        r"|\.font\(\s*\.custom\(\s*\"[^\"]+\"\s*,\s*size:\s*"
        r"|UIFont\.systemFont\(\s*ofSize:\s*"
        r"|\.font\s*=\s*UIFont\.systemFont\(ofSize:\s*"
        r")"
        r"([0-9]+(?:\.[0-9]+)?)"
    )),
    ("tracking", re.compile(r"\.(?:tracking|kerning)\(\s*(-?[0-9]+(?:\.[0-9]+)?)\s*\)")),
    ("frame", re.compile(
        r"\.frame\([^;\n]*?(?:width|height|minWidth|maxWidth|minHeight|maxHeight):\s*"
        r"(-?[0-9]+(?:\.[0-9]+)?)"
    )),
    ("padding", re.compile(r"\.padding\(\s*(?:\.[a-zA-Z]+,\s*)?(-?[0-9]+(?:\.[0-9]+)?)\s*\)")),
    ("scale", re.compile(r"\.scaleEffect\(\s*(-?[0-9]+(?:\.[0-9]+)?)")),
    # SceneKit literal scale / position (densify runaway / wing-stretch guards)
    ("scn_scale", re.compile(
        r"SCNVector3\(\s*(-?[0-9]+(?:\.[0-9]+)?)\s*,\s*(-?[0-9]+(?:\.[0-9]+)?)\s*,\s*(-?[0-9]+(?:\.[0-9]+)?)\s*\)"
        r".*scale|\.scale\s*=\s*SCNVector3\(\s*(-?[0-9]+(?:\.[0-9]+)?)\s*,\s*(-?[0-9]+(?:\.[0-9]+)?)\s*,\s*(-?[0-9]+(?:\.[0-9]+)?)"
    )),
    ("scn_position", re.compile(
        r"\.position\s*=\s*SCNVector3\(\s*(-?[0-9]+(?:\.[0-9]+)?)\s*,\s*(-?[0-9]+(?:\.[0-9]+)?)\s*,\s*(-?[0-9]+(?:\.[0-9]+)?)"
    )),
]


# Densify-touched UI hosts + general SwiftUI/SpriteKit surfaces.
globs = [
    "HorseGame/*View*.swift",
    "HorseGame/*Scene*.swift",
    "HorseGame/*HUD*.swift",
    "HorseGame/GameFlowViews.swift",
    "HorseGame/HorseGameApp.swift",
    "HorseGame/ImmersiveGameController.swift",
    "HorseGame/OpeningScene3D.swift",
    "HorseGame/PainterlySprites.swift",
    "HorseGame/TextureFactory.swift",
    "HorseGame/HorseNode.swift",
    "HorseGame/RiderNode.swift",
    "HorseGame/RanchWorld.swift",
    "HorseGame/PastureWorld.swift",
    "HorseGame/TouchControlsNode.swift",
    "HorseGame/Densify*.swift",
    "HorseGame/WorldMap*.swift",
    "HorseGame/Horse3DNode.swift",
    "HorseGame/Rider3DNode.swift",
    "HorseGame/HorseTalesLook3D.swift",
    "HorseGame/HorseTalesRiderLook3D.swift",
    "HorseGame/RanchSCNWorld.swift",
    "HorseGame/GeometryKit3D.swift",
]


files = []
seen = set()
for g in globs:
    for p in Path(".").glob(g):
        if p.is_file() and p not in seen:
            seen.add(p)
            files.append(p)

hits = []
for path in sorted(files):
    for lineno, line in enumerate(path.read_text(errors="replace").splitlines(), 1):
        stripped = line.strip()
        if stripped.startswith("//"):
            continue
        for kind, rx in rules:
            for m in rx.finditer(line):
                nums = [float(g) for g in m.groups() if g is not None]
                if not nums:
                    continue
                if kind.startswith("scn_"):
                    bad = [v for v in nums if abs(v) > THRESH[kind]]
                    if bad:
                        hits.append(f"{path}:{lineno}: {kind}={bad}  {stripped[:160]}")
                else:
                    val = nums[0]
                    if abs(val) > THRESH[kind]:
                        hits.append(f"{path}:{lineno}: {kind}={val}  {stripped[:160]}")

if hits:
    print("assert-ui-literals-sane: FAIL — runaway UI literals:", file=sys.stderr)
    for h in hits:
        print(f"  {h}", file=sys.stderr)
    print(
        "Thresholds: font>200, tracking/kerning>50, frame/padding>10000, scaleEffect>100",
        file=sys.stderr,
    )
    sys.exit(1)

print(f"assert-ui-literals-sane: OK ({len(files)} files)")
PY
