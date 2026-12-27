"""Fail the build when a road sign, street sign or signpost stands on a building's porch, boardwalk or steps, or in its walls (B1773).

User, Dec 27, 2026, with a picture of a YIELD sign in the middle of the boardwalk at Ray's Clothing: "Yield sign in sidewalk".
Every sign's post is tested against the collider boxes (World/Data/colliders.json) of every building near it, which include the
boardwalk in front of a shop, with room beside it.

Run: python3 -I unity/Tools/world/sign_spot_check.py unity
"""
import json
import math
import os
import sys

SIGNS = ("RoadSign", "StreetSign", "Signpost")
ROOM = 0.2          # meters clear around a post
REACH = 45.0


def main():
    data = os.path.join(sys.argv[1] if len(sys.argv) > 1 else "unity", "Assets", "World", "Data")
    props = json.load(open(os.path.join(data, "props.json"), encoding="utf-8"))["props"]
    boxes = {s["m"]: s["b"] for s in json.load(open(os.path.join(data, "colliders.json"), encoding="utf-8"))["models"]}
    signs = [p for p in props if p["m"].startswith(SIGNS)]
    solid = [p for p in props if p["m"] in boxes and not p["m"].startswith(SIGNS)]
    bad = []
    for s in signs:
        for p in solid:
            dx, dz = s["x"] - p["x"], s["z"] - p["z"]
            if dx * dx + dz * dz > REACH * REACH:
                continue
            t = math.radians(p["r"])
            sx, sy, sz = p.get("s") or (1.0, 1.0, 1.0)
            x = (dx * math.cos(t) - dz * math.sin(t)) / sx
            z = (dx * math.sin(t) + dz * math.cos(t)) / sz
            y = (s["y"] - p["y"]) / sy
            b = boxes[p["m"]]
            for i in range(0, len(b) - 5, 6):
                cx, cy, cz, w, h, d = b[i:i + 6]
                if abs(x - cx) < w / 2 + ROOM and abs(z - cz) < d / 2 + ROOM and cy - h / 2 < y + 2.0 and cy + h / 2 > y - 0.3:
                    bad.append(f"{s['m']} at ({s['x']}, {s['z']}) stands on or in {p['m']} at ({p['x']}, {p['z']})")
                    break
    print(f"sign spot check: {len(signs)} signs, {len(bad)} on a porch, boardwalk or wall")
    for b in bad:
        print("  FAIL", b)
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main())
