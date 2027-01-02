"""Measures the necks of the dogs that city walkers have on a leash (B2379), for the table CityDogs.Necks: where a collar sits and
how far the coat is from its middle in 20 directions, in Unity's axes and the model's own space.

    python3 -I unity/Tools/city/dog_collars.py        (Blender's bpy module; a few seconds)

Long or deep coats (German Shepherd, Border Collie, Bernese) bury a collar and read wrong here, so the city has the other three.
"""
import math
import os
import bpy
import numpy as np

MODELS = os.path.normpath(os.path.dirname(os.path.abspath(__file__)) + '/../../Assets/Pets/Resources/Pets/Models/')
PARTS = 20
unity = lambda p: np.array((-p[0], p[2], -p[1]))
for name in ('corgi', 'dalmatian', 'jackrussell'):
    bpy.ops.wm.read_factory_settings(use_empty=True)
    bpy.ops.import_scene.fbx(filepath=f'{MODELS}/{name}_adult.fbx')
    rig = next(o for o in bpy.data.objects if o.type == 'ARMATURE')
    body = next(o for o in bpy.data.objects if o.type == 'MESH')
    low, high = (unity(rig.matrix_world @ p) for p in (rig.data.bones['Neck2'].head_local, rig.data.bones['Neck2'].tail_local))
    along = (high - low) / np.linalg.norm(high - low) + np.array((0, 0.45, -0.2))      # a collar hangs lower at the throat than at the nape
    mid = low + (high - low) * 0.45
    mid[0] = along[0] = 0
    along /= np.linalg.norm(along)
    right = np.array((1.0, 0, 0)); nape = np.cross(along, right); nape *= np.sign(nape[1])
    verts = np.array([unity(body.matrix_world @ v.co) for v in body.data.vertices])
    cut = []                                                                          # where the coat's edges cross the collar's plane
    for e in body.data.edges:
        p, q = verts[e.vertices[0]], verts[e.vertices[1]]
        d0, d1 = (p - mid) @ along, (q - mid) @ along
        if d0 * d1 < 0 and np.linalg.norm(p - mid) < 0.3: cut.append(p + (q - p) * d0 / (d0 - d1))
    cut = np.array(cut) - mid
    angle, far = np.arctan2(cut @ nape, cut @ right), np.hypot(cut @ nape, cut @ right)
    r = []
    for i in range(PARTS):
        near = np.abs((angle - 2 * math.pi * i / PARTS + math.pi) % (2 * math.pi) - math.pi) < math.pi / PARTS * 1.3
        r.append(far[near].max() if near.any() else 0)
    r = np.array(r)
    r = np.maximum(r, (np.roll(r, 1) + np.roll(r, -1)) / 2)
    r = (r + r[(PARTS // 2 - np.arange(PARTS)) % PARTS]) / 2                            # the same on both sides
    print(f'{name}: mid (0, {mid[1]:.3f}, {mid[2]:.3f}), along (0, {along[1]:.3f}, {along[2]:.3f}), r', ', '.join(f'{v:.3f}f' for v in r))
