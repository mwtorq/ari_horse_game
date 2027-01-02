"""The bicycles people ride in the city's streets (B2392): the bicycle of the bike racks (build_curb_kit.py beside this file) taken apart so
that its wheels and its crank can turn, without its kickstand and with the chain on the right.

    python3 -I unity/Tools/city/build_ride_bike.py [texture size] [samples]        (Blender's bpy module; about half a minute)

Writes unity/Assets/CityLife/Art/Ride_Bike.fbx (Ride_Frame, Ride_Wheel, Ride_Crank, and Ride_Far all in one; front toward +z, wheels
on y = 0; the wheel and the crank about their own axles) and Ride_Bike_col.jpg. Materials by name: Ride_Bike, and Curb_Paint for the
painted tubes. CityCyclist.cs holds the same places of the axles, the saddle, the pedals and the grips. CURB_OUT=dir writes a trial copy.
"""
import os
import sys
HERE = os.path.dirname(os.path.abspath(__file__))
SRC = open(HERE + '/build_curb_kit.py', encoding='utf-8').read()
cut = lambda a, b: SRC[SRC.index(a):SRC.index(b)]
exec(compile(SRC[:SRC.index('# ------------------------------------------------------------------ the planter')], 'build_curb_kit.py', 'exec'))
SPOT, CARD = {'Bike': 0.0, 'Far': 4.0}, []
exec(compile(cut('# ------------------------------------------------------------------ the bicycle', "at = SPOT['Bike']"), 'build_curb_kit.py', 'exec'))

at = 0.0; bike(True); near = list(made)
at = 4.0; bike(False)
mid = lambda o: sum((Vector(c) for c in o.bound_box), Vector()) / 8            # Blender's axes: -x along the bicycle, z up
PART = {}
for k, o in enumerate(made):
    c, m = mid(o), o.data.materials[0].name
    part = 'Far'
    if k < len(near):
        low = min(v.co.z for v in o.data.vertices)
        # each wheel comes first as tire, rim, axle, hub and 28 spokes, and then its fender
        part = 'Wheel' if k < 32 else 'Drop' if 33 <= k < 65 else 'Frame'
        if k > 65 and m in ('steel', 'black') and math.hypot(-c.x - BB[0], c.z - BB[1]) < 0.2 and low > 0.05: part = 'Crank'
        if m == 'black' and low < 0.05: part = 'Drop'                          # the kickstand
    elif m == 'black' and min(v.co.z for v in o.data.vertices) < 0.05: part = 'Drop'
    PART[o.name] = part
    a = o.data.attributes.new('part', 'INT', 'FACE')
    for v in a.data: v.value = ('Drop', 'Frame', 'Wheel', 'Crank', 'Far').index(part)
print('RESULT parts', {p: sum(1 for v in PART.values() if v == p) for p in set(PART.values())}, 'axles', RH, FH, 'crank', BB)
exec(compile(cut('# ------------------------------------------------------------------ one mesh for all but the sprigs', '# ------------------------------------------------------------------ one object each').replace('Curb_Kit', 'Ride_Bike'), 'build_curb_kit.py', 'exec'))

one = bpy.data.materials.new('Ride_Bike')
paint_slot = [i for i, m in enumerate(kit.data.materials) if m.name == 'Curb_Paint']
objs = []
for k, (name, axle) in enumerate((('Frame', (0, 0)), ('Wheel', RH), ('Crank', BB), ('Far', (4.0, 0))), 1):
    me = kit.data.copy(); me.name = 'Ride_' + name
    bm = bmesh.new(); bm.from_mesh(me); tag = bm.faces.layers.int['part']
    bmesh.ops.delete(bm, geom=[f for f in bm.faces if f[tag] != k], context='FACES')
    for f in bm.faces: f.material_index = 1 if f.material_index in paint_slot else 0
    for v in bm.verts:                                                         # along +x in Unity's axes becomes along +z, and its left its right
        x, y, z = -v.co.x - axle[0], v.co.z - axle[1], -v.co.y
        v.co = U(z, y, x)
    bmesh.ops.reverse_faces(bm, faces=bm.faces)
    bm.to_mesh(me); bm.free(); me.attributes.remove(me.attributes['part'])
    slots = [p.material_index for p in me.polygons]
    me.materials.clear(); me.materials.append(one)
    if max(slots) > 0: me.materials.append(M['paint'])
    for p, s in zip(me.polygons, slots): p.material_index = s
    o = bpy.data.objects.new('Ride_' + name, me); sc.collection.objects.link(o); objs.append(o)
    print('RESULT', o.name, sum(len(p.vertices) - 2 for p in me.polygons), 'triangles', [round(v, 2) for v in o.dimensions])
bpy.ops.object.select_all(action='DESELECT')
for o in objs: o.select_set(True)
bpy.ops.export_scene.fbx(filepath=OUT + '/Ride_Bike.fbx', use_selection=True, axis_forward='-Z', axis_up='Y', bake_space_transform=True,
                         object_types={'MESH'}, mesh_smooth_type='FACE', add_leaf_bones=False, bake_anim=False)
