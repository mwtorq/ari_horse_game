"""Rebuilds the three ground tufts (GrassLawn, GrassTall, Wildflowers) alone, with the code of build_env.py.

Run from unity/ with Blender's bpy: python -I Tools/blender/build_tufts.py -- Assets/Ranch/Art/Models      (a second)
"""
import math, os, random, sys
import bpy  # noqa: F401  (before bmesh, which comes with it)
import bmesh
from mathutils import Vector

HERE = os.path.dirname(os.path.abspath(__file__))
_src = open(os.path.join(HERE, "build_env.py")).read()
_env = {"bpy": bpy, "bmesh": bmesh, "math": math, "os": os, "random": random, "Vector": Vector, "MODELS": sys.argv[sys.argv.index("--") + 1]}


def clear():
    for o in list(bpy.data.objects):
        bpy.data.objects.remove(o, do_unlink=True)


_env["clear"] = clear
exec(compile(_src[_src.index("\nclass Raw"):_src.index("\n#          name ")], "build_env.py", "exec"), _env)
for line in _src.splitlines():
    if line.startswith("make_tuft("):
        exec(line, _env)
