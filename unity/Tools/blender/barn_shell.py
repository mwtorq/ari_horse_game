"""The outside of the barn models (B1984): the ribs of the metal roofs run down the slope, as rain needs them to, and not
along it; the roofs' cut edges are plain metal, not a row of colored squares; and trim boards that lay in one plane with
another no longer share a surface, which flickers.

    python3 -I Tools/blender/barn_shell.py Assets/Ranch/Art        sets it right in the barn and wing models as they are

build_env.py, build_barn_wing.py and build_rundown.py call shell() themselves. A second run changes nothing.
"""
import os, sys

TILE = 2.0                  # meters to the picture: fifteen ribs
PLAIN = 31 / 1024           # a place between two ribs, where the metal is flat


def roof(bm, uv, mats):
    from mathutils import Vector
    up, count = Vector((0, 0, 1)), 0
    for f in bm.faces:
        if f.material_index not in mats:
            continue
        n = f.normal
        P = [l.vert.co for l in f.loops]
        flat = Vector((n.x, n.y, 0))
        if flat.length < .02:
            along = Vector((1, 0, 0))
        else:
            along = up.cross(flat).normalized()
        k = 0 if abs(along.x) > abs(along.y) else 1
        if along[k] < 0:
            along = -along
        hill = n.cross(along).normalized()
        if hill.z < 0:
            hill = -hill
        a, h = [p.dot(along) for p in P], [p.dot(hill) for p in P]
        la, lh = max(a) - min(a), max(h) - min(h)
        count += 1
        if min(la, lh) < .17 < max(la, lh) or abs(n.z) < .2:     # a cut edge
            long = a if la > lh else h
            for l, v in zip(f.loops, long):
                l[uv].uv = (PLAIN, v / TILE)
        else:
            for l, u, v in zip(f.loops, a, h):
                l[uv].uv = (u / TILE, v / TILE)
    return count


def trim(bm, mats, islands):
    """Moves one board of every pair whose faces lie in one plane and overlap, 3 mm out from the other."""
    parts = []
    for part in islands(bm):
        if part[0].material_index not in mats:
            continue
        vs = list({v for f in part for v in f.verts})
        parts.append([vs, [min(v.co[i] for v in vs) for i in range(3)], [max(v.co[i] for v in vs) for i in range(3)]])
    moved = 0
    for _ in range(6):
        again = False
        for i, (vs, lo, hi) in enumerate(parts):
            for _, lo2, hi2 in parts[:i]:
                over = [min(hi[k], hi2[k]) - max(lo[k], lo2[k]) for k in range(3)]
                if min(over) <= .004:
                    continue
                for k in (0, 1):
                    if hi[k] - lo[k] > .1 or hi2[k] - lo2[k] > .1:
                        continue
                    out = 1 if lo[k] + hi[k] > 0 else -1
                    if abs((hi if out > 0 else lo)[k] - (hi2 if out > 0 else lo2)[k]) < .0015:
                        for v in vs:
                            v.co[k] += out * .003
                        lo[k] += out * .003
                        hi[k] += out * .003
                        moved += 1
                        again = True
        if not again:
            break
    return moved


def shell(ob):
    import bmesh
    from stall_boards import islands
    names = [m.name.split(".")[0] for m in ob.data.materials]
    bm = bmesh.new()
    bm.from_mesh(ob.data)
    bm.normal_update()
    done = (roof(bm, bm.loops.layers.uv.active, {i for i, n in enumerate(names) if n in ("roof_metal", "roof_rust")}),
            trim(bm, {i for i, n in enumerate(names) if n in ("trim_white", "trim_worn")}, islands))
    bm.to_mesh(ob.data)
    bm.free()
    return done


if __name__ == "__main__":
    sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
    import stall_boards
    stall_boards.relay(os.path.abspath(sys.argv[1]), shell, "roof faces %d, trim boards moved %d", stall_boards.BARNS)
