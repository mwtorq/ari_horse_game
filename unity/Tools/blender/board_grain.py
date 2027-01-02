"""Wood grain that runs along each board of the ranch fences (B2389).

The fence pictures were laid by which way a face points, with the grain always level: rails were right, but every post, picket
and gate upright showed its grain across, in short bands, and read as a stack of cut stones (build 3769, style-yard, season-yard-winter).
grain(mesh) lays the picture piece by piece: lengthwise down the piece's longest side, across it from groove to groove of one
board of the picture, and each piece starts at its own place, so no two boards match. build_env.py and build_rundown.py call it.

Run on models already built (from unity/):  python3.11 Tools/blender/board_grain.py FenceBoard FencePost ...
"""
import bpy, os, random, sys
import numpy as np

WOOD = ("fence_white", "fence_worn")
TILE = 1.5                       # meters of wood to one picture
BOARDS, PITCH = 20, 24 / 500     # boards side by side in paint_white_diff.jpg and fence_worn_diff.jpg, and how far apart


def grain(me):
    ids = {i for i, m in enumerate(me.materials) if m and m.name.split(".")[0] in WOOD}
    if not ids:
        return 0
    up = list(range(len(me.vertices)))

    def root(i):
        while up[i] != i:
            up[i] = up[up[i]]
            i = up[i]
        return i
    for e in me.edges:
        up[root(e.vertices[0])] = root(e.vertices[1])
    parts = {}
    for p in me.polygons:
        if p.material_index in ids:
            parts.setdefault(root(p.vertices[0]), []).append(p)
    co = np.array([v.co for v in me.vertices])
    uv = me.uv_layers.active.data
    rng = random.Random(7)
    for key in sorted(parts, key=lambda k: min(p.index for p in parts[k])):
        faces = parts[key]
        pts = co[sorted({i for p in faces for i in p.vertices})]
        mid = pts.mean(0)
        edges = [co[a] - co[b] for p in faces for a, b in zip(p.vertices, list(p.vertices[1:]) + [p.vertices[0]])]
        long = max(edges, key=lambda e: e @ e)
        long = long / np.linalg.norm(long)
        start, side = rng.random(), 0
        for p in faces:
            n = np.array(p.normal)
            across = np.cross(n, long)
            if np.linalg.norm(across) < 0.5:                     # the sawn end
                across = np.cross(n, (0.0, 1.0, 0.3))
                lengthwise = np.cross(across, n)
            else:
                lengthwise = long
            across = across / np.linalg.norm(across)
            a = [(co[i] - mid) @ across for i in p.vertices]
            lo, hi = min(a), max(a)
            board = rng.randrange(1, BOARDS)
            for li, i, t in zip(p.loop_indices, p.vertices, a):
                t = (t - lo) / max(hi - lo, 1e-6)
                uv[li].uv = ((board + 0.12 + 0.78 * t) * PITCH, start + ((co[i] - mid) @ lengthwise) / TILE)
    return len(parts)


if __name__ == "__main__":
    M = os.path.join(os.path.dirname(os.path.abspath(__file__)), "../../Assets/Ranch/Art/Models/")
    for name in sys.argv[1:]:
        bpy.ops.wm.read_factory_settings(use_empty=True)
        bpy.ops.import_scene.fbx(filepath=M + name + ".fbx")
        obs = [o for o in bpy.data.objects if o.type == "MESH"]
        for o in obs:
            w = o.matrix_world.copy()
            o.parent = None
            o.data.transform(w)
            o.matrix_world.identity()
        size = [tuple(round(x, 3) for x in o.dimensions) for o in obs]
        n = sum(grain(o.data) for o in obs)
        bpy.ops.object.select_all(action="DESELECT")
        for o in obs:
            o.select_set(True)
        bpy.context.view_layer.objects.active = obs[0]
        bpy.ops.export_scene.fbx(filepath=M + name + ".fbx", use_selection=True, apply_scale_options="FBX_SCALE_ALL", bake_space_transform=True,
                                 object_types={"MESH"}, mesh_smooth_type="FACE", use_mesh_modifiers=True, path_mode="STRIP",
                                 embed_textures=False, add_leaf_bones=False)
        print("RESULT grain", name, n, "pieces", [o.name for o in obs], size)
