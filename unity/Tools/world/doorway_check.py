"""Fail the build when something stands in a landmark doorway (B1452).

User, Dec 25, 2026 (City Museum, device photos): "Picture or something blocking doorway", "From front and back".
Tools/world/build_landmarks.py records every doorway cut in a landmark's walls and, after building each model,
lists any face inside a doorway's walk-through box in Assets/World/Data/doorway_report.json. This check fails on
any entry there, so a painting, rail, case or other prop can't be left across a doorway again.

Run: python3 -I unity/Tools/world/doorway_check.py unity
"""
import json
import os
import sys


def main():
    root = sys.argv[1] if len(sys.argv) > 1 else "unity"
    path = os.path.join(root, "Assets", "World", "Data", "doorway_report.json")
    if not os.path.exists(path):
        print("doorway check: no report at", path)
        return 1
    rep = json.load(open(path))
    bad = rep.get("blocked", [])
    print(f"doorway check: {len(rep.get('checked', []))} landmark models checked, {len(bad)} blocked doorways")
    for e in bad:
        ax, g, w, z0 = e["door"]
        print(f"  FAIL {e['model']}: the {e['width']} m doorway at {'x' if ax == 'x' else 'y'} {g} in the wall at"
              f" {'y' if ax == 'x' else 'x'} {w} is blocked by {e['blocker']} at {e['at']}")
    for e in rep.get("pending", []):
        ax, g, w, z0 = e["door"]
        print(f"  WARN (pending, another thread's model) {e['model']}: doorway at {ax} {g}, wall {w}: {e['blocker']} at {e['at']}")
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main())
