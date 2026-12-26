"""How much room does each landmark clerk have? The clerks of landmark_staff.json against the models alone (B1629).

Eight clerks stood in a desk chair or against a counter, which Unity's PlacementCheck lets pass (it allows for a clerk
at a counter). This prints every clerk whose feet miss the floor by over 12 cm (the placer settles smaller gaps) or who has under 0.15 m of room between
knee and head, and exits 1.

Run from unity/:  /tmp/bpyenv/bin/python -I Tools/people/staff_check.py -- Assets/World/Art/Models/Town/Lm*.fbx
"""
import json
import os
import sys

import bpy  # noqa: F401  (gives mathutils)
from mathutils import Vector

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, "..", "world"))
import enter_check  # noqa: E402

STAFF = os.path.join(HERE, "..", "..", "Assets", "People", "Data", "landmark_staff.json")
ROOM, HEIGHTS = 0.15, (0.45, 0.7, 1.0, 1.3, 1.6)


def main():
    staff, bad = json.load(open(STAFF))["staff"], 0
    for path in sys.argv[sys.argv.index("--") + 1:]:
        name = path.split("/")[-1][:-4]
        mine = [s for s in staff if s["m"] == name]
        if not mine:
            continue
        tree = enter_check.load(path)[1]
        for s in mine:
            x, y, z = -s["x"], -s["z"], s["y"]                    # Unity local -> Blender
            hit = tree.ray_cast(Vector((x, y, z + 0.5)), enter_check.DOWN, 3.0)[0]
            gap = (hit.z if hit else 0.0) - z
            room = min((tree.find_nearest(Vector((x, y, z + h)), 1.0)[3] for h in HEIGHTS), key=lambda d: 1.0 if d is None else d)
            room = 1.0 if room is None else room
            if abs(gap) > 0.12 or room < ROOM:
                bad += 1
                print("staff check %s: FAIL clerk at (%.2f, %.2f): floor %+.2f m, room %.2f m" % (name, x, y, gap, room), flush=True)
        print("staff check %s: %d clerks looked at" % (name, len(mine)), flush=True)
    sys.exit(1 if bad else 0)


if __name__ == "__main__":
    main()
