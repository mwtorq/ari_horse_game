"""Fail the build when a script makes its object only once at the start and doesn't keep it (B1736).

The game starts in a small loading scene (Ranch/Scripts/RanchBootLoader.cs) and then swaps in the world, and it loads the world
again when a profile is picked. An object made by a RuntimeInitializeOnLoadMethod is gone after that swap unless it is kept with
DontDestroyOnLoad or made again on SceneManager.sceneLoaded. ClosedDoors was neither, so every shop stayed open at night on real
devices although every check in the editor passed.

Run: python3 -I unity/Tools/ci/scene_life_check.py unity
"""
import os
import re
import sys


def body(src, at):
    """The text of the method whose attribute ends at this position."""
    start = src.find("{", at)
    arrow = src.find("=>", at)
    if arrow != -1 and (start == -1 or arrow < start):
        return src[arrow:src.find(";", arrow)]
    depth = 0
    for i in range(start, len(src)):
        depth += (src[i] == "{") - (src[i] == "}")
        if depth == 0:
            return src[start:i]
    return src[start:]


def main():
    root = os.path.join(sys.argv[1] if len(sys.argv) > 1 else "unity", "Assets")
    seen, bad = 0, []
    for folder, _, files in os.walk(root):
        if "Editor" in folder.split(os.sep):
            continue
        for name in files:
            if not name.endswith(".cs"):
                continue
            path = os.path.join(folder, name)
            src = re.sub(r"//[^\n]*", "", open(path, encoding="utf-8-sig").read())
            for m in re.finditer(r"\[(?:UnityEngine\.)?RuntimeInitializeOnLoadMethod[^\]]*\]", src):
                seen += 1
                text = body(src, m.end())
                makes = "new GameObject" in text or "AddComponent" in text
                if makes and "DontDestroyOnLoad" not in src and "sceneLoaded" not in src:
                    bad.append(os.path.relpath(path, root))
    print(f"scene life check: {seen} start-up methods, {len(bad)} lost with the loading scene")
    for b in bad:
        print(f"  FAIL {b}: keep its object with DontDestroyOnLoad, or make it on SceneManager.sceneLoaded")
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main())
