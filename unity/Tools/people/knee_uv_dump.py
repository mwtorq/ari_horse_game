"""Step 1 of the breeches knee patches (B434): dump the Pants_Jods faces (center, normal, UVs) of both riders.

  <bpy python> -I knee_uv_dump.py <unity/Assets> <out.pkl>
"""
import bpy, sys, pickle
A, OUT = sys.argv[-2], sys.argv[-1]
out = {}
for tag in 'FM':
    bpy.ops.wm.read_factory_settings(use_empty=True)
    bpy.ops.import_scene.fbx(filepath=f'{A}/People/Art/Models/Rider_{tag}.fbx')
    o = bpy.data.objects['Pants_Jods']; me = o.data; mw = o.matrix_world
    uv = me.uv_layers.active.data
    polys = []
    for p in me.polygons:
        c = mw @ p.center; n = (mw.to_3x3() @ p.normal).normalized()
        polys.append(((c.x, c.y, c.z), (n.x, n.y, n.z), [tuple(uv[li].uv) for li in p.loop_indices]))
    zs = [v.co.z for v in me.vertices]
    out[tag] = (polys, (min(zs), max(zs)))
pickle.dump(out, open(OUT, 'wb'))
