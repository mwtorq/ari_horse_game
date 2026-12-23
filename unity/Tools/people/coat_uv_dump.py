"""Show coat details (B434), step 1: dump the Shirt_Button triangles of both riders: 3D corners, normals, UVs.

  <bpy python> -I coat_uv_dump.py <unity/Assets> <out.pkl>
"""
import bpy, sys, pickle
A, OUT = sys.argv[-2], sys.argv[-1]
out = {}
for tag in 'FM':
    bpy.ops.wm.read_factory_settings(use_empty=True)
    bpy.ops.import_scene.fbx(filepath=f'{A}/People/Art/Models/Rider_{tag}.fbx')
    o = bpy.data.objects['Shirt_Button']; me = o.data; mw = o.matrix_world
    me.calc_loop_triangles()
    uv = me.uv_layers.active.data
    tris = []
    for t in me.loop_triangles:
        P = [(mw @ me.vertices[me.loops[li].vertex_index].co)[:] for li in t.loops]
        U = [tuple(uv[li].uv) for li in t.loops]
        N = (mw.to_3x3() @ t.normal).normalized()[:]
        tris.append((P, N, U))
    out[tag] = tris
    print('RESULT', tag, len(tris))
pickle.dump(out, open(OUT, 'wb'))
