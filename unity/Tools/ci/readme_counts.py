#!/usr/bin/env python3
"""README counts come from the game's data (B811).

Reads the counts that the README states (breeds, city landmarks, small towns, homesteads, caves, city jobs,
days per season, movements in the set dressage test) from the files that define them, and fails when a number
in README.md says something else. A count the README no longer mentions only prints a warning.

Usage: python3 -I unity/Tools/ci/readme_counts.py <repo root>
"""
import json
import os
import re
import sys

WORDS = {w: i for i, w in enumerate(
    "zero one two three four five six seven eight nine ten eleven twelve thirteen fourteen fifteen sixteen "
    "seventeen eighteen nineteen".split())}
TENS = {"twenty": 20, "thirty": 30, "forty": 40, "fifty": 50, "sixty": 60, "seventy": 70, "eighty": 80, "ninety": 90}
NUM = r"(\d+|[A-Za-z]+(?:-[A-Za-z]+)?)"


def number(text):
    t = text.lower()
    if t.isdigit():
        return int(t)
    if t in WORDS:
        return WORDS[t]
    if t in TENS:
        return TENS[t]
    if "-" in t:
        a, b = t.split("-", 1)
        if a in TENS and b in WORDS:
            return TENS[a] + WORDS[b]
    return None


def read(root, *parts):
    with open(os.path.join(root, *parts), encoding="utf-8") as f:
        return f.read()


def block(src, start):
    """The text of a bracketed literal that starts at `start` (the first '[' or '{' after it)."""
    i = src.index(start)
    j = min(k for k in (src.find("[", i), src.find("{", i)) if k >= 0)
    depth = 0
    for k in range(j, len(src)):
        if src[k] in "[{(":
            depth += 1
        elif src[k] in "]})":
            depth -= 1
            if depth == 0:
                return src[j:k + 1]
    raise SystemExit("unclosed literal after " + start)


def counts(root):
    c = {}
    breeds = json.loads(read(root, "unity/Assets/Breeds/Resources/Breeds/breeds.json"))["breeds"]
    c["breeds"] = len(breeds)

    world = read(root, "unity/Tools/world/make_world.py")
    landmarks = re.findall(r'\("(?:Lm|LM_)\w+",\s*"[^"]+"', block(world, "\nLANDMARKS = ["))
    city_extra = re.findall(r'\("([^"]+)",', block(world, "\nCITY_LANDMARKS = ["))
    late = re.search(r"\nCITY_LANDMARKS \+= .*", world).group(0)
    city_extra += re.findall(r'\[\("([^"]+)",', late)
    # The 54 city landmarks on the World map (B760): the landmark models, Central Park, City Hall, City Arena,
    # Downtown, Old Town and the Bandshell, plus the City Market, City Horse Market and Grand Hotel.
    city_stores = [n for n in ("City Market", "City Horse Market", "Grand Hotel") if '"name": "%s"' % n in world]
    c["city landmarks"] = len(landmarks) + len(city_extra) + len(city_stores)

    places = [p["name"] for p in json.loads(read(root, "unity/Assets/World/Data/world.json"))["placeList"]]
    c["small towns"] = sum(1 for p in places if p.startswith("town_"))
    c["homesteads"] = sum(1 for p in places if p.startswith("home_"))
    # cave_gem is the Gem Mine's tunnels (B1454), on the map as the Gem Mine, not as a cave, and cave_quarry the Old
    # Quarry's gallery (B1679)
    c["side caves"] = sum(1 for p in places if p.startswith("cave_") and p not in ("cave_gem", "cave_quarry"))
    c["caves"] = c["side caves"] + places.count("cave")

    jobs = read(root, "unity/Assets/Jobs/Scripts/CityJobs.cs")
    c["city jobs"] = len(re.findall(r"new Job\s*\{", jobs))

    seasons = read(root, "unity/Assets/Ranch/Scripts/RanchClock.cs")
    c["days per season"] = int(re.search(r"DaysPerSeason\s*=\s*(\d+)", seasons).group(1))

    dressage = read(root, "unity/Assets/Backlog/Scripts/DressageShow.cs")
    c["set dressage test"] = int(re.search(r"SetMoves\s*=\s*(\d+)", dressage).group(1))
    return c


# What the README says, by count: each pattern's one group is the number.
CLAIMS = {
    "breeds": [r"There are %s breeds", r"\*\*%s breeds\*\*", r"%s breeds, all rideable"],
    "city landmarks": [r"%s landmarks to find"],
    "small towns": [r"%s small towns"],
    "homesteads": [r"%s homesteads", r"%s small farms along the far roads"],
    "side caves": [r"%s caves under the hills", r"the %s side caves"],
    "caves": [r"there are %s around the world", r"The %s caves have their own marker"],
    "city jobs": [r"lists %s jobs"],
    "days per season": [r"\b%s game days each\b"],
    "set dressage test": [r"ride %s movements"],
}


def main():
    root = sys.argv[1] if len(sys.argv) > 1 else "."
    readme = read(root, "README.md")
    have = counts(root)
    bad = 0
    for key, patterns in CLAIMS.items():
        seen = 0
        for pat in patterns:
            # Any run of spaces or a line break between words (README.md is one sentence per line, B812).
            for m in re.finditer((pat % NUM).replace(" ", r"\s+"), readme, re.IGNORECASE):
                said = number(m.group(1))
                if said is None:
                    continue
                seen += 1
                line = readme.count("\n", 0, m.start()) + 1
                if said != have[key]:
                    bad += 1
                    print("::error file=README.md,line=%d,title=README count is stale::README says \"%s\" but the "
                          "game has %d %s." % (line, m.group(0), have[key], key))
        status = "ok" if seen else "not mentioned"
        print("%-18s %3d  (%s, %d mention%s)" % (key, have[key], status, seen, "" if seen == 1 else "s"))
        if not seen:
            print("::warning title=README count not found::No README line states the number of %s (%d); "
                  "the check's pattern may need updating." % (key, have[key]))
    if bad:
        print("%d README count%s disagree%s with the game data. Fix README.md (or the pattern in "
              "unity/Tools/ci/readme_counts.py if the wording changed)." % (bad, "" if bad == 1 else "s",
                                                                          "s" if bad == 1 else ""))
        sys.exit(1)
    print("Every README count matches the game data.")


if __name__ == "__main__":
    main()
