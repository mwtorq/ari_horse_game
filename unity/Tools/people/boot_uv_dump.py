"""Riding boot details (B434), step 1: dump the boot foot and shaft faces (center, normal, UVs) of both riders.

  <bpy python> -I boot_uv_dump.py <unity/Assets> <out.pkl>
"""
import bpy, sys, pickle
A, OUT = sys.argv[-2], sys.argv[-1]
out = {}
for tag in 'FM':
    bpy.ops.wm.read_factory_settings(use_empty=True)
    bpy.ops.import_scene.fbx(filepath=f'{A}/People/Art/Models/Rider_{tag}.fbx')
    for name in ('Shoes_Western', 'Shoes_WesternShaft'):
        o = bpy.data.objects[name]; me = o.data; mw = o.matrix_world; uv = me.uv_layers.active.data
        out[(tag, name)] = [((mw @ p.center)[:], (mw.to_3x3() @ p.normal).normalized()[:], [tuple(uv[li].uv) for li in p.loop_indices])
                            for p in me.polygons]
pickle.dump(out, open(OUT, 'wb'))
