"""Number boards and start and finish flags for the show jumping course (user, Dec 25, 2026: "jumping course
arrangement should be more logical"; backlog B1578).

Run from unity/ (Blender's bpy module):
  python -I Tools/world/build_jump_course.py -- /tmp/none Assets/World/Data Assets/World/Art
Writes JumpNumber1 to JumpNumber6, JumpStart and JumpFinish (.fbx) to Assets/World/Art/Models/Town. make_world.py
places them beside the fences of the jump ring. Reuses the mesh tools of build_town_art.py (loaded through
build_landmarks.py without running their mains).

Blender front = -y (Unity +Z), the side the rider comes from. As in the show ring, the red flag is on the rider's right
and the white one on the left. Seen from the front, the right hand is Blender +x.
"""
import math, os
import bpy
from mathutils import Matrix, Vector

HERE = os.path.dirname(os.path.abspath(__file__))
_src = open(os.path.join(HERE, "build_landmarks.py")).read()
_src = _src[:_src.rindex("\nmain()")]
L = {"__file__": os.path.join(HERE, "build_landmarks.py"), "__name__": "build_landmarks"}
exec(compile(_src, "build_landmarks.py", "exec"), L)
Mesh, export, clear = L["_ns"]["Mesh"], L["_ns"]["export"], L["_ns"]["clear"]
FONT = os.path.join(HERE, "..", "..", "Assets", "Fonts", "Resources", "GameFont", "Signika-Bold.ttf")   # the game's font (B700)


def lettering(m, words, x, y, z, height, mat, back=False):
    """Raised letters centered on (x, z) on a board whose face is at y; back = on the far side, reading from there."""
    cu = bpy.data.curves.new("words", 'FONT')
    cu.body, cu.font, cu.align_x, cu.extrude, cu.resolution_u = words, bpy.data.fonts.load(FONT), 'CENTER', 0.004, 2
    ob = bpy.data.objects.new("words", cu)
    bpy.context.scene.collection.objects.link(ob)
    bpy.context.view_layer.update()
    me = ob.evaluated_get(bpy.context.evaluated_depsgraph_get()).to_mesh()
    zs, xs = [v.co.y for v in me.vertices], [v.co.x for v in me.vertices]
    k = height / (max(zs) - min(zs))
    mid = ((max(xs) + min(xs)) / 2, (max(zs) + min(zs)) / 2)
    turn = Matrix.Translation((x, y, z)) @ Matrix.Rotation(math.pi if back else 0.0, 4, 'Z') @ Matrix.Rotation(math.pi / 2, 4, 'X')
    vs = [m.bm.verts.new(turn @ Vector(((v.co.x - mid[0]) * k, (v.co.y - mid[1]) * k, v.co.z))) for v in me.vertices]
    faces = []
    for p in me.polygons:
        try:
            faces.append(m.bm.faces.new([vs[i] for i in p.vertices]))
        except ValueError:                                  # the same face twice in the font's own outline
            pass
    m._tag(faces, mat)
    bpy.data.objects.remove(ob)


def number_board(n):
    """A white board with a black number, knee to waist high, on two feet; both sides read."""
    m = Mesh("JumpNumber%d" % n)
    for x in (-0.24, 0.24):
        m.box("t_white", (x, 0, 0.42), (0.06, 0.06, 0.84))
        m.box("t_white", (x, 0, 0.03), (0.08, 0.5, 0.06))
    m.box("t_iron", (0, 0, 0.62), (0.66, 0.035, 0.66))       # a thin black edge round the board
    m.box("t_white", (0, 0, 0.62), (0.6, 0.05, 0.6))
    lettering(m, str(n), 0, -0.026, 0.62, 0.42, "t_iron")
    lettering(m, str(n), 0, 0.026, 0.62, 0.42, "t_iron", back=True)
    return m.finish()


def flags(name, words):
    """Two flagged poles 5.4 m apart with a word board at the foot of the right one."""
    m = Mesh(name)
    for x, cloth in ((2.7, "t_red"), (-2.7, "t_white")):
        m.cyl("t_white", (x, 0, 0), 0.03, 2.3, sides=10)
        m.cyl("t_iron", (x, 0, 0), 0.16, 0.05, sides=14)
        # the cloth hangs outward from the pole in a soft fold: five upright strips, each turned a little
        out = 1 if x > 0 else -1
        at, w = Vector((x + out * 0.03, 0, 0)), 0.11
        for i in range(5):
            a = 0.38 * math.sin(i * 1.5)
            step = Vector((out * w * math.cos(a), w * math.sin(a), 0))
            c = at + step / 2
            m.box(cloth, (c.x, c.y, 2.05 - i * 0.012), (w + 0.012, 0.012, 0.4), rot=(0, 0, math.atan2(step.y, step.x)))
            at += step
    m.box("t_iron", (3.75, 0, 0.62), (1.26, 0.035, 0.5))
    m.box("t_white", (3.75, 0, 0.62), (1.2, 0.05, 0.44))
    for x in (3.3, 4.2):
        m.box("t_white", (x, 0, 0.21), (0.06, 0.06, 0.42))
        m.box("t_white", (x, 0, 0.03), (0.08, 0.5, 0.06))
    lettering(m, words, 3.75, -0.026, 0.62, 0.24, "t_iron")
    lettering(m, words, 3.75, 0.026, 0.62, 0.24, "t_iron", back=True)
    return m.finish()


for n in range(1, 7):
    clear()
    export([number_board(n)], "JumpNumber%d" % n)
clear()
export([flags("JumpStart", "START")], "JumpStart")
clear()
export([flags("JumpFinish", "FINISH")], "JumpFinish")
