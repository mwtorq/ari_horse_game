"""Light copies of the parked car and pickup for places that show many at once (the City Parking Garage, B1533).

The full SUV (Assets/Opening/Art/Models/Car.fbx) and pickup (Assets/Trailer/Resources/Trailer/Truck.fbx) have about
8,000 triangles each. This joins each one into a single mesh and thins it to about 2,000, keeping its materials and
texture coordinates, for the levels of detail that WorldTown.AddCars sets up. Both come from "Generic passenger car
pack" by Comrade1280 (CC-BY 4.0, see THIRD_PARTY_NOTICES.md).

Run from unity/:  python -I Tools/world/build_vehicle_lods.py
"""
import bpy

SRC = {"CarLow": "Assets/Opening/Art/Models/Car.fbx", "TruckLow": "Assets/Trailer/Resources/Trailer/Truck.fbx"}
OUT = "Assets/World/Art/Models/Vehicles/"
KEEP = {"Body": 0.22, "Wheel": 0.3, "Glass": 0.4}                    # share of the triangles kept, by part

for name, path in SRC.items():
    bpy.ops.wm.read_factory_settings(use_empty=True)
    bpy.ops.import_scene.fbx(filepath=path)
    parts = [o for o in bpy.data.objects if o.type == 'MESH']
    for o in parts:
        o.select_set(True)
        ratio = next(r for k, r in KEEP.items() if k in o.name)
        bpy.context.view_layer.objects.active = o
        bpy.ops.object.mode_set(mode='EDIT')                       # sew split edges first, or the thinning tears them open
        bpy.ops.mesh.select_all(action='SELECT')
        bpy.ops.mesh.remove_doubles(threshold=0.0008)
        bpy.ops.object.mode_set(mode='OBJECT')
        mod = o.modifiers.new("thin", 'DECIMATE')
        mod.ratio = ratio
        bpy.ops.object.modifier_apply(modifier=mod.name)
    bpy.ops.object.parent_clear(type='CLEAR_KEEP_TRANSFORM')
    bpy.ops.object.transform_apply(location=True, rotation=True, scale=True)
    bpy.ops.object.join()
    ob = bpy.context.view_layer.objects.active
    ob.name = ob.data.name = name
    bpy.ops.export_scene.fbx(filepath=OUT + name + ".fbx", use_selection=True, apply_scale_options='FBX_SCALE_ALL',
                             bake_space_transform=True, object_types={'MESH'}, mesh_smooth_type='FACE', path_mode='STRIP',
                             embed_textures=False, add_leaf_bones=False, bake_anim=False)
    print("RESULT", name, sum(len(p.vertices) - 2 for p in ob.data.polygons), [round(v, 2) for v in ob.dimensions])
