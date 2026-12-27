"""Fail the build when the painted sign sheet is not the one the world's signs were numbered for (B1748).

Every name board and road sign shows one cell of town_sign_diff.png, by its number in props.json "signs". The Old Quarry's board
moved up that list without the sheet being painted again, so from there on each board showed its neighbor's name: the City Horse
Market's shop said Grand Hotel. build_town_art.py writes the names it painted to sign_sheet.json; the two lists must match.
Repaint with: build_town_art.py -- <polyhaven> Assets/World/Data Assets/World/Art --signs-only (from unity/).

Run: python3 -I unity/Tools/world/sign_sheet_check.py unity
"""
import json
import os
import sys


def main():
    data = os.path.join(sys.argv[1] if len(sys.argv) > 1 else "unity", "Assets", "World", "Data")
    want = json.load(open(os.path.join(data, "props.json"), encoding="utf-8"))["signs"]
    have = json.load(open(os.path.join(data, "sign_sheet.json"), encoding="utf-8"))
    bad = [(i, w, h) for i, (w, h) in enumerate(zip(want + [None] * len(have), have + [None] * len(want))) if w != h]
    print(f"sign sheet check: {len(want)} signs, {len(bad)} painted wrong")
    for i, w, h in bad[:12]:
        print(f"  FAIL sign {i} should say {w!r}, the sheet says {h!r}")
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main())
