"""The people on the benches of the open stands at the Polo Field and the Rodeo Grounds (B1984).

Run from unity/ (Blender's bpy module):
  python -I Tools/world/make_stand_crowd.py
The same seated townsfolk, picture and material as the sale hall's stands (Tools/world/make_sale_crowd.py, whose code
this file borrows), on the upper four benches grandstand() of build_town_art.py builds. Writes
Assets/World/Art/Models/Town/StandCrowd.fbx in the grandstand model's own space, with two different crowds, a and b, so
the two stands side by side at the rodeo do not hold the same people. World.SaleCrowd shows them by day when you are near.
The Rocketbox models and textures are MIT licensed (Assets/People/Art/ROCKETBOX_LICENSE.md).
"""
import os
HERE = os.path.dirname(os.path.abspath(__file__))
exec(open(os.path.join(HERE, "make_sale_crowd.py")).read().rsplit("\nsale_main()", 1)[0])

PEOPLE_IN_ALL = 26


def planks():
    """The benches as grandstand() lays its sit points: 27 to a bench, 0.563 m apart, 0.85 m back and 0.5 m up each time.
    Two parties to a bench, one on each half, clear of the aisle stairs at the ends. The front bench stays empty: knees
    there would go through the rail boards."""
    step = 15.2 / 27
    return [([(c * step, 1.0 + k * 0.85 - 0.1) for c in half], 0.5 + k * 0.5 + 0.035, 0.0, k)
            for k in range(1, 5) for half in (range(-11, 0), range(1, 12))]


sale_main({"a": watchers(random.Random(1984)), "b": watchers(random.Random(2061))}, "stand", "StandCrowd", reach=lambda top: 0.5)
