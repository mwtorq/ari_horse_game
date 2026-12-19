"""Builds the breed coat textures (white markings, Appaloosa spots) listed in Assets/Breeds/Resources/Breeds/breeds.json
into Assets/Breeds/Art/Textures. Needs Blender's Python (bpy), numpy, scipy and Pillow.

    python3 Tools/blender/breed_coats.py            (run from unity/)

Each coat with a "mark" entry starts from the Ranch coat texture named in "source" and is written to "texture".
"""
import json, os, subprocess, sys
HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, "..", ".."))
ART = os.path.join(ROOT, "Assets", "Ranch", "Art")
B = json.load(open(os.path.join(ROOT, "Assets", "Breeds", "Resources", "Breeds", "breeds.json")))
for b in B["breeds"]:
    for c in b["coats"]:
        if not c.get("mark"): continue
        dst = os.path.join(ROOT, "Assets", c["texture"])
        os.makedirs(os.path.dirname(dst), exist_ok=True)
        r = subprocess.run([sys.executable, os.path.join(HERE, "breed_markings.py"), os.path.join(ART, "Models", b["model"] + ".fbx"),
                            os.path.join(ART, "Textures", c["source"]), dst, json.dumps(c["mark"])], capture_output=True, text=True)
        print(b["name"], c["name"], [l for l in r.stdout.splitlines() if l.startswith("RESULT")] or r.stderr[-600:])
