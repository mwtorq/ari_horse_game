"""Sets the waste rock of the Old Quarry (QuarryRubble, B2333) down so that every stone of a heap rests on the ground: a heap is
6 m wide, and at a bench's edge half of it hung in the air. Turns a heap first, then sinks it a little, then moves it a
few meters. A heap that already rests is left alone. Run after anything that changes the quarry's land:

  python3 settle_rubble.py            (from unity/, with Blender's bpy; changes Assets/World/Data/props.json)
"""
import json, math, zlib
import bpy, bmesh
import numpy as np

bpy.ops.wm.read_factory_settings(use_empty=True)
bpy.ops.import_scene.fbx(filepath="Assets/World/Art/Models/Town/QuarryRubble.fbx")
ob = [o for o in bpy.data.objects if o.type == "MESH"][0]
bm = bmesh.new()
bm.from_mesh(ob.data)
bm.transform(ob.matrix_world)
bmesh.ops.remove_doubles(bm, verts=bm.verts, dist=1e-5)
seen, stones = set(), []
for v in bm.verts:
    todo, one = [v], []
    while todo:
        a = todo.pop()
        if a in seen:
            continue
        seen.add(a)
        one.append((-a.co.x, a.co.z, -a.co.y))                      # Blender's axes to Unity's
        todo += [e.other_vert(a) for e in a.link_edges]
    if one:
        stones.append(np.array(one))
N = 3841
raw = zlib.decompress(open("Assets/World/Data/height.bin", "rb").read())
H = -60 + (np.cumsum(np.frombuffer(raw, "<u2").reshape(N, N).astype(np.int64), 1) & 0xFFFF) / 65535.0 * 700


def ground(x, z):
    u, v = (np.asarray(x) + 4500) / 9000 * (N - 1), (np.asarray(z) + 4500) / 9000 * (N - 1)
    i, j = u.astype(int), v.astype(int)
    f, g = u - i, v - j
    return (H[j, i] * (1 - f) + H[j, i + 1] * f) * (1 - g) + (H[j + 1, i] * (1 - f) + H[j + 1, i + 1] * f) * g


def gap(x, y, z, r, s):
    """How far the worst stone's lowest corner is over the ground (m)."""
    a = math.radians(r)
    return max(float((y + q[:, 1] * s - ground(x + s * (q[:, 0] * math.cos(a) + q[:, 2] * math.sin(a)), z + s * (q[:, 2] * math.cos(a) - q[:, 0] * math.sin(a)))).min())
               for q in stones)


path = "Assets/World/Data/props.json"
text = open(path).read()
data = json.loads(text)
others = [(p["x"], p["z"]) for p in data["props"] if p["m"] != "QuarryRubble" and math.hypot(p["x"] - 1700, p["z"] - 3710) < 200]
for p in data["props"]:
    if p["m"] != "QuarryRubble":
        continue
    s = p["s"][0]
    was = gap(p["x"], p["y"], p["z"], p["r"], s)
    if was <= -0.02:
        continue
    best = None
    for far in (0, 1.5, 3, 4.5, 6, 8):
        for way in range(0, 360, 30) if far else (0,):
            x, z = p["x"] + far * math.cos(math.radians(way)), p["z"] + far * math.sin(math.radians(way))
            if far and min(math.hypot(x - a, z - b) for a, b in others) < 1.3 * s + 2:
                continue
            g0 = float(ground(x, z))
            for turn in range(0, 360, 20):
                for sink in (0.25, 0.35, 0.45, 0.55):
                    over = gap(x, g0 - sink, z, p["r"] + turn, s)
                    cost = far + 4 * (sink - 0.25) + 20 * max(0.0, over + 0.02)
                    if best is None or cost < best[0]:
                        best = (cost, x, g0 - sink, z, (p["r"] + turn) % 360, over, far)
        if best and best[5] <= -0.02:
            break
    p["x"], p["y"], p["z"], p["r"] = round(best[1], 3), round(best[2], 3), round(best[3], 3), round(best[4], 2)
    print("heap at %.0f, %.0f: %.2f m over the ground, now %.2f, moved %.1f m" % (p["x"], p["z"], was, best[5], best[6]))
open(path, "w").write(json.dumps(data) + ("\n" if text.endswith("\n") else ""))
