"""A post for every length of country fence that starts without one (B2346). A FenceRail is a post with the rails after it, so each
length ends on the next one's post; beside the way into a paddock there is no next one, and three rails ended in the air.
Safe to run twice: python3 -I fence_ends.py <Assets/World/Data>
"""
import json, math, os, sys

path = os.path.join(sys.argv[1], "props.json")
data = json.load(open(path, encoding="utf-8"))
props = [p for p in data["props"] if p["m"] != "FenceRailPost"]
rails = [p for p in props if p["m"] == "FenceRail"]


def ends(p):
    """Where its post stands and where its rails stop (the post is at the model's +x end in Unity)."""
    a, half = math.radians(p["r"]), 1.5 * p["s"][0]
    dx, dz = math.cos(a) * half, -math.sin(a) * half
    return (p["x"] + dx, p["z"] + dz), (p["x"] - dx, p["z"] - dz)


posts = [ends(p)[0] for p in rails]
new = []
for p in rails:
    x, z = ends(p)[1]
    if any(abs(q[0] - x) < 0.3 and abs(q[1] - z) < 0.3 for q in posts):
        continue
    new.append({"m": "FenceRailPost", "x": round(x, 3), "y": p["y"], "z": round(z, 3), "r": p["r"], "s": [1.0, 1.0, 1.0], "col": 1, "c": -1})
data["props"] = props + new
json.dump(data, open(path, "w", encoding="utf-8"))
print("fence ends:", len(new), "posts beside", len(rails), "lengths of rail")
