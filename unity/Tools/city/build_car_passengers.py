"""The people who ride along in the city's cars (B2510): every car had its driver alone in it.

The four people of build_car_drivers.py sit beside the driver, hands in their laps, one looking ahead, one at the driver, two out
of the window, and two of the game's children sit on a raised seat. All are made in the front passenger seat of the SUV;
CityLifeBuild moves them to the seat they get in each car. Only what shows over the sills is kept.

    /tmp/bv/bin/python -I unity/Tools/city/build_car_passengers.py        (about 15 seconds; needs Blender's bpy)

Writes unity/Assets/CityLife/Art/Car_Passengers.fbx (Rider_<Name>_body, _head, _opacity).
"""
import os, sys
import bpy
from mathutils import Matrix, Vector
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import build_car_drivers as cars

# name: how far the body turns, the head turns with it (degrees toward the driver), lean back, hips up and back (m)
WHO = {"Male_Adult_09": (0, -34, -10, 0, 0), "Female_Adult_15": (10, 30, -8, -0.02, 0.02), "Male_Adult_17": (0, 5, -12, 0, 0), "Female_Adult_02": (-4, -40, -9, -0.02, 0.02),
       "Female_Child_01": (-6, -38, -6, 0.09, 0.03), "Male_Child_02": (4, 16, -5, 0.09, 0.03)}


def rider(name):
    turn, look, lean, up, back = WHO[name]
    child = "Child" in name
    b = cars.Body(name)
    seat = 0.70 if child else 0.64 if name.startswith("Male") else 0.755
    hip = Vector((-0.42, back - (0 if child or name.startswith("Male") else 0.075), seat + up))
    b.move(Matrix.Translation(hip - (b.pos("L Thigh") + b.pos("R Thigh")) / 2))
    b.turn("Spine", cars.rotation(cars.LEFT, lean))
    b.turn("Spine1", cars.rotation(cars.UP, turn))
    b.turn("Neck", cars.rotation(cars.UP, look * 0.4))
    b.turn("Head", cars.rotation(cars.LEFT, -lean * 0.7) @ cars.rotation(cars.UP, look * 0.6))
    for left in (True, False):
        sd = 1 if left else -1
        q = "L " if left else "R "
        b.ik(q + "UpperArm", q + "Forearm", q + "Hand", hip + Vector((sd * 0.09, -0.24, 0.13)), cars.UP * -1 + cars.LEFT * (sd * 0.5) - cars.FWD * 0.5)
    return cars.show(b, "Rider_" + name, {"body": 500, "head": 900, "opacity": 500})


def main():
    bpy.ops.wm.read_factory_settings(use_empty=True)
    out = []
    for n in WHO:
        out += rider(n)
    bpy.ops.object.select_all(action="DESELECT")
    for o in out:
        o.select_set(True)
    bpy.ops.export_scene.fbx(filepath=cars.A + "CityLife/Art/Car_Passengers.fbx", use_selection=True, object_types={"MESH"}, axis_forward="-Z", axis_up="Y",
                             bake_space_transform=True, mesh_smooth_type="FACE", add_leaf_bones=False, bake_anim=False)


if __name__ == "__main__":
    main()
