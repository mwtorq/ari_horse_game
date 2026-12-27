"""Fail the build when a city landmark has no closing time and isn't on the open-all-night list (B1736).

User, Dec 24 and 26, 2026: "shops that are closed cannot be entered", "when ALL stores/shops/businesses/etc. are CLOSED for
the day, can they be entered still?". Economy/Scripts/ShopHours.cs holds the hours (Places) and the few places that never
close on purpose (NeverCloses); ClosedDoors.cs keeps the player out of the rest. The Market Hall, the Lantern District and the
Carousel were in neither, so they stood open all night. Every landmark placed in the world must be in one of the two, and
every shop door must belong to a shop whose hours the keeper keeps too.

Run: python3 -I unity/Tools/world/closed_hours_check.py unity
"""
import json
import os
import re
import sys


def main():
    root = sys.argv[1] if len(sys.argv) > 1 else "unity"
    src = open(os.path.join(root, "Assets", "Economy", "Scripts", "ShopHours.cs"), encoding="utf-8").read()
    props = json.load(open(os.path.join(root, "Assets", "World", "Data", "props.json"), encoding="utf-8"))
    places = set(re.findall(r'\{ "(\w+)", \("', src))
    never = set(re.findall(r'"(\w+)"', src.split("NeverCloses =", 1)[1].split("};", 1)[0]))
    owners = set(re.findall(r'"(\w+)"', src.split("Owners =", 1)[1].split("};", 1)[0]))
    counters = set(re.findall(r'"([^"]+)", \(', src.split("Counters =", 1)[1].split("};", 1)[0]))
    landmarks = {p["m"] for p in props["props"] if p["m"].startswith(("Lm", "LM_"))}
    bad = [f"{m} has no opening hours (add it to Places or NeverCloses in ShopHours.cs)" for m in sorted(landmarks - places - never)]
    bad += [f"{m} is both in Places and in NeverCloses" for m in sorted(places & never)]
    bad += [f"{s['name']}'s keeper isn't in Owners, so the shop and the keeper keep different hours" for s in props["shops"]
            if s["name"].split("'")[0] not in owners and s["name"] not in counters]
    print(f"closed hours check: {len(landmarks)} landmarks and {len(props['shops'])} shops, {len(bad)} without hours")
    for b in bad:
        print("  FAIL", b)
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main())
