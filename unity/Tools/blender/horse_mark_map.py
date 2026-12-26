"""Bakes where every spot of the horse coat texture sits on the horse, so a foal's own white markings can be
painted at run time (B1532; Assets/Backlog/Resources/Backlog/FoalCoat.shader, Scripts/FoalMarks.cs).

usage, from unity/: python3 -I Tools/blender/horse_mark_map.py [preview.npz]

Writes Assets/Backlog/Resources/Backlog/horse_mark_map.bytes: 512 x 512 half floats, RGBA, bottom row first.
R, G, B: place on the standing horse in meters (left, forward, up from the ground). A: 0 body, 1 to 4 the left fore,
right fore, left hind and right hind leg below elbow and stifle, 5 the front of the face, 6 the rest of the head.
Prints the face line (forehead to nostrils) that FoalMarks uses.
"""
import os
import sys

import bpy
import numpy as np
from scipy import ndimage

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
from breed_rigs import RIGS

R = RIGS["PaintHorse"]
N = 512
OUT = os.path.join(HERE, "../../Assets/Backlog/Resources/Backlog/horse_mark_map.bytes")

bpy.ops.wm.read_factory_settings(use_empty=True)
bpy.ops.import_scene.fbx(filepath=os.path.join(HERE, "../../Assets/Ranch/Art/Models/PaintHorse.fbx"))
arm = next(o for o in bpy.data.objects if o.type == "ARMATURE")
coat = max((o for o in bpy.data.objects if o.type == "MESH" and o.data.materials and o.data.materials[0] and "coat" in o.data.materials[0].name), key=lambda o: len(o.data.vertices))
me = coat.data
M = np.array(coat.matrix_world)
co = np.array([v.co[:] for v in me.vertices]) @ M[:3, :3].T + M[:3, 3]
nor = np.array([v.normal[:] for v in me.vertices]) @ M[:3, :3].T
nor /= np.linalg.norm(nor, axis=1)[:, None]
names = {g.index: g.name for g in coat.vertex_groups}


def weight(keys):
    w = np.zeros(len(co))
    for v in me.vertices:
        for g in v.groups:
            if any(k in names[g.group] for k in keys):
                w[v.index] += g.weight
    return w


def head_of(key):
    return next(np.array((arm.matrix_world @ b.head_local)[:]) for b in arm.data.bones if key in b.name)


ground = co[:, 2].min()
part = np.zeros(len(co))
for i, leg in enumerate(("LF", "RF", "LH", "RH")):
    part[weight(R["leg_parts"][leg]) > 0.5] = i + 1
top = (head_of(R["eyes"][0]) + head_of(R["eyes"][1])) / 2 + [0, 0, 0.06]
bot = (head_of(R["nostrils"][0]) + head_of(R["nostrils"][1])) / 2
face = weight(R["head_parts"]) > 0.3
head = weight(R["head_parts"] + ("Jaw", "Lip", "_Ear_", "Eyelid")) > 0.3
front = nor[:, 2] * 0.5 - nor[:, 1] > -0.2
part[head] = 6
part[face & front] = 5

# Blender's horse faces -Y; the map's axes are left, forward, up from the ground.
pos = np.stack([co[:, 0], -co[:, 1], co[:, 2] - ground], 1)
axis = lambda p: (p[0], -p[1], p[2] - ground)
print("RESULT face top", np.round(axis(top), 4), "nostrils", np.round(axis(bot), 4))

img = np.zeros((N, N, 4))
hit = np.zeros((N, N), bool)
uvs = me.uv_layers[0].data
me.calc_loop_triangles()
for tri in me.loop_triangles:
    v = list(tri.vertices)
    p = np.array([uvs[l].uv[:] for l in tri.loops]) * N - 0.5
    lo = np.maximum(np.floor(p.min(0)).astype(int) - 1, 0)
    hi = np.minimum(np.ceil(p.max(0)).astype(int) + 1, N - 1)
    if (hi < lo).any():
        continue
    x, y = np.meshgrid(np.arange(lo[0], hi[0] + 1), np.arange(lo[1], hi[1] + 1))
    a, b, c = p
    det = (b[1] - c[1]) * (a[0] - c[0]) + (c[0] - b[0]) * (a[1] - c[1])
    if abs(det) < 1e-9:
        continue
    w0 = ((b[1] - c[1]) * (x - c[0]) + (c[0] - b[0]) * (y - c[1])) / det
    w1 = ((c[1] - a[1]) * (x - c[0]) + (a[0] - c[0]) * (y - c[1])) / det
    w = np.stack([w0, w1, 1 - w0 - w1], -1)
    ok = (w > -0.02).all(-1)
    if not ok.any():
        continue
    yy, xx = y[ok], x[ok]
    img[yy, xx, :3] = w[ok] @ pos[v]
    img[yy, xx, 3] = part[np.array(v)[w[ok].argmax(-1)]]
    hit[yy, xx] = True
# The gaps between the pieces take the nearest piece's place, so nothing bleeds at the seams.
near = ndimage.distance_transform_edt(~hit, return_distances=False, return_indices=True)
img = img[near[0], near[1]]
os.makedirs(os.path.dirname(OUT), exist_ok=True)
img.astype("<f2").tofile(OUT)
print("RESULT mark map", N, f"{hit.mean():.0%} covered", "parts", np.bincount(img[..., 3].astype(int).ravel()))
if len(sys.argv) > 1 and sys.argv[-1].endswith(".npz"):
    np.savez(sys.argv[-1], img=img)
